#!/bin/bash
# whatshot: read-only. Shows what is using the CPU, who started it, and a verdict.
# Never kills or changes anything; it only prints suggestions.
export LC_ALL=C

NORMAL='xcodebuild|Simulator|simctl|CoreSimulator|iosUITests|maestro|^bun$|^node$|swift|clang|cc1|^ld$|rustc|cargo|java|gradle|Xcode|^claude$|iTerm|Terminal'
SYSTEM='^mds|mds_stores|Xprotect|WindowServer|kernel_task|syspolicyd|fseventsd|opendirectoryd|backupd|photoanalysisd|mediaanalysisd|sysmond|trustd|corespotlight|^Creative Cloud'
LOADERS='^yes$|^stress$|^stress-ng$|^dd$'

secs() {
  local t=$1 d=0 h=0 m=0 s=0 a b c
  case $t in *-*) d=${t%%-*}; t=${t#*-};; esac
  IFS=: read -r a b c <<EOF
$t
EOF
  if [ -n "$c" ]; then h=$a; m=$b; s=$c; else m=$a; s=$b; fi
  echo $(( 10#$d*86400 + 10#$h*3600 + 10#$m*60 + 10#$s ))
}

pids=(); cpus=(); ets=(); names=(); ppids=()
while read -r pid ppid cpu et comm; do
  n=${comm##*/}
  case $n in ps|whatshot|head|sed|awk) continue;; esac
  pids+=("$pid"); ppids+=("$ppid"); cpus+=("${cpu%.*}"); ets+=("$et"); names+=("$n")
  [ ${#pids[@]} -ge 8 ] && break
done < <(ps -Ao pid=,ppid=,pcpu=,etime=,comm= -r)

echo "== Top CPU processes =="
printf '%-7s %-5s %-12s %s\n' PID CPU% RUNNING NAME
for i in "${!pids[@]}"; do
  printf '%-7s %-5s %-12s %s\n' "${pids[$i]}" "${cpus[$i]}" "${ets[$i]}" "${names[$i]}"
done

agg=$(ps -Ao pcpu=,comm= | awk '{c=$1; $1=""; n=$0; sub(/^ +/,"",n); sub(/.*\//,"",n); s[n]+=c; k[n]++} END{for(n in s) printf "%d %d %s\n", s[n], k[n], n}' | sort -rn | head -5)
echo
echo "== Total CPU by name (all instances added up) =="
printf '%s\n' "$agg" | while read -r a b n; do printf '%6s%%  x%-3s %s\n' "$a" "$b" "$n"; done
read -r asum acnt aname <<EOF
$(printf '%s\n' "$agg" | head -1)
EOF
agg_loader=""
if [ "${asum:-0}" -gt 100 ] && [ "${acnt:-0}" -ge 2 ] && printf '%s' "$aname" | grep -qE "$LOADERS"; then agg_loader=$aname; fi

echo
echo "== Who started the busy ones (>50% CPU) =="
seen=" "
script=""
for i in "${!pids[@]}"; do
  [ "${cpus[$i]}" -gt 50 ] || continue
  case "$seen" in *" ${names[$i]} "*) continue;; esac
  seen="$seen${names[$i]} "
  chain="${names[$i]}($((${pids[$i]})))"
  p=${ppids[$i]}; depth=0
  while [ "$p" -gt 1 ] && [ $depth -lt 6 ]; do
    line=$(ps -o ppid=,command= -p "$p" 2>/dev/null)
    [ -n "$line" ] || break
    read -r pp cmd <<EOF
$line
EOF
    [ -n "$pp" ] || break
    s=$(printf '%s' "$cmd" | grep -oE '[^ ]+\.(sh|py|js|ts)' | grep -v 'shell-snapshots' | head -1)
    [ -n "$s" ] && [ -z "$script" ] && script="$s"
    short=${cmd%% *}; short=${short##*/}
    chain="$chain <- $short($p)"
    p=$pp; depth=$((depth+1))
  done
  echo "  $chain"
done
[ "$seen" = " " ] && echo "  (nothing above 50%)"
[ -n "$script" ] && echo "  launching script: $script"

# ---- verdict ----
verdict="QUIET"; reason="No process above 50% CPU."
top_name=""; top_pid=""
for i in "${!pids[@]}"; do
  [ "${cpus[$i]}" -gt 50 ] && { top_name=${names[$i]}; top_pid=${pids[$i]}; break; }
done

if [ -n "$agg_loader" ]; then
  verdict="LOAD TEST"; reason="$acnt x $aname using $asum% CPU combined. Heat is expected."
  if ps -Ao command | grep -E "swift-test|xcodebuild|maestro|run-e2e" | grep -qv grep; then reason="$reason A test run is active, so this is probably its load."; fi
  top_name=$aname
elif [ -n "$top_name" ]; then
  # identical busy processes
  dup=""; for i in "${!pids[@]}"; do
    [ "${cpus[$i]}" -gt 50 ] || continue
    c=0; for j in "${!pids[@]}"; do
      [ "${names[$j]}" = "${names[$i]}" ] && [ "${cpus[$j]}" -gt 50 ] && c=$((c+1))
    done
    [ $c -ge 2 ] && dup=${names[$i]}
  done
  loader=""; for i in "${!pids[@]}"; do
    [ "${cpus[$i]}" -gt 50 ] && printf '%s' "${names[$i]}" | grep -qE "$LOADERS" && loader=${names[$i]}
  done
  if [ -n "$loader" ] || { [ -n "$dup" ] && ! printf '%s' "$dup" | grep -qE "$NORMAL|$SYSTEM"; } || { [ -n "$script" ] && case $script in /tmp/*|/private/tmp/*) true;; *) false;; esac; }; then
    verdict="LOAD TEST"; reason="Deliberate load: ${loader:-${dup:-a script in /tmp}}. Heat is expected."
  else
    for i in "${!pids[@]}"; do
      [ "${cpus[$i]}" -gt 90 ] || continue
      n=${names[$i]}
      printf '%s' "$n" | grep -qE "$NORMAL|$SYSTEM" && continue
      if [ "$(secs "${ets[$i]}")" -gt 120 ]; then
        verdict="RUNAWAY APP"; reason="$n (PID ${pids[$i]}) has been above 90% CPU for more than 2 minutes."
        top_name=$n; top_pid=${pids[$i]}; break
      fi
    done
    if [ "$verdict" = QUIET ]; then
      if printf '%s' "$top_name" | grep -qE "$NORMAL"; then verdict="NORMAL WORK"; reason="Build, test or simulator work. Hot, but it ends."
      elif printf '%s' "$top_name" | grep -qE "$SYSTEM"; then verdict="SYSTEM"; reason="macOS background task. Usually settles on its own."
      else verdict="BUSY (UNCLASSIFIED)"; reason="$top_name is busy, but not for long enough to call it a runaway."; fi
    fi
  fi
fi

echo
echo "== Thermal =="
therm=$(pmset -g therm 2>&1)
if printf '%s' "$therm" | grep -q 'No thermal warning'; then
  echo "No thermal warning recorded (macOS is not throttling)."
else
  printf '%s\n' "$therm" | sed '/^$/d' | head -4
fi
echo "Load average: $(sysctl -n vm.loadavg | tr -d '{}')"

echo
echo "== Verdict: $verdict =="
echo "$reason"
case $verdict in
  "LOAD TEST")   echo "Do: fans to full (if you use a fan control app) while it runs; avoid extra heavy work. Back to Automatic when it ends.";;
  "RUNAWAY APP") echo "Do: quit $top_name. Suggestion only (not run): kill $top_pid";;
  "NORMAL WORK") echo "Do: leave fans on Automatic unless core temps stay above 95C.";;
  *)             echo "Do: leave fans on Automatic.";;
esac
