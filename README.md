# skills-open

Skills for [Claude Code](https://claude.com/claude-code). A skill is a folder with a `SKILL.md` that Claude reads when a task fits it, or when you type `/<name>`.

## Install

```sh
git clone https://github.com/netchuu/skills-open.git
cd skills-open
./install.sh                  # everything except gstack
./install.sh gstack           # gstack, see below
./install.sh st cdreview      # or only some
```

It copies into `~/.claude/skills` and `~/.claude/agents` and never overwrites what you already have. Every installed skill adds its description to each session, so install what you will use. For one project only, copy a folder into that project's `.claude/skills/`.

Read a skill before you install it: skills can run commands.

## Skills

| Skill | What it does |
|---|---|
| [cdreview](skills/cdreview) | Reviews the current uncommitted changes for bugs, correctness and code quality with a fresh reviewer agent, then fixes and re-reviews until clean. |
| [clnrepo](skills/clnrepo) | Audits and cleans up a git repository. |
| [deep-review](skills/deep-review) | Thorough review of the current uncommitted changes with the deep-reviewer agent, whatever the size of the diff. |
| [dispatch](skills/dispatch) | Builds the repository's queue of GitHub issues labelled ready with parallel agents. |
| [docs](skills/docs) | Looks up current library or framework documentation through the Context7 MCP server. |
| [f](skills/f) | Implements a feature from a pasted task, ticket or feature request, then reviews and tests it. |
| [feature](skills/feature) | Takes a new feature from spec to tested code, contract first. |
| [food-log-line](skills/food-log-line) | When the user mentions food they ate or may eat, estimates calories and macros and gives a line ready to paste into a food tracking app, plus how it fits the day's targets if they set any. |
| [ios-ui-review](skills/ios-ui-review) | Reviews an iOS screen, flow or UI pull request on a Simulator and ranks what is broken (blocking, should-fix, note), with a criterion, a location and evidence for each finding. |
| [log-pains](skills/log-pains) | Finds real friction in the current session (rework, retries, manual workarounds) and adds the items the user confirms to their pain log. |
| [mem-save](skills/mem-save) | Saves one important decision, invariant, endpoint behaviour or gotcha to claude-mem's permanent cross-session memory. |
| [pain-decision-review](skills/pain-decision-review) | Decides which logged problem is worth pursuing at the end of a pain log (for example after 14 days). |
| [pain-weekly-review](skills/pain-weekly-review) | Weekly summary of a pain log, a running list of problems someone notices while looking for one worth solving. |
| [pipeline-retro](skills/pipeline-retro) | Checks how agent-built work went over a day or a week (review findings, send-backs, failed checks, tests that prove nothing, unused skills) and proposes a few small changes to rules and prompts. |
| [plant](skills/plant) | Writes an implementation plan detailed enough for another agent to execute with no other context, and changes no code. |
| [port-feature](skills/port-feature) | Brings a feature one platform's app already has to another (for example iOS to Android), with the same words users see, the same behaviour and tests. |
| [protocol-sync](skills/protocol-sync) | Brings a client app's models up to date with a newer version of a shared API or protocol (a pinned submodule, schema file or OpenAPI spec), with a decode test for every new fixture. |
| [realism-check](skills/realism-check) | Checklist to push a game environment, material, lighting or prop change toward photoreal quality while staying inside the frame budget. |
| [release](skills/release) | Releases a project from its main branch with the checks releases usually miss. |
| [skill-usage](skills/skill-usage) | Reports which skills were actually used, from Claude Code's past transcripts, and which never were, then says why a skill goes unused and what to change. |
| [socratic-tutor](skills/socratic-tutor) | Structured Socratic tutoring when the user explicitly asks to be taught, quizzed, or drilled to mastery on a topic: diagnostic placement, a skill map with levels 0-5, spaced review, and a final assessment. |
| [st](skills/st) | Stages only the files changed by the task worked on in this conversation, without committing. |
| [task](skills/task) | Turns plain-text requests into GitHub issues that agents can build from. |
| [test-backend](skills/test-backend) | Tests a backend API feature with the test suite and curl against the running local server or containers. |
| [test-feature](skills/test-feature) | Independent edge-case tests for a feature, written by an agent that didn't build it, from the spec rather than the code. |
| [test-ios](skills/test-ios) | Builds and runs an iOS app's unit tests on a Simulator, scheme by scheme, and reports the results. |
| [ue-research](skills/ue-research) | Focused web research before a technical decision in an Unreal Engine project, or before writing a system from scratch. |
| [umd](skills/umd) | Updates the project's project.md so it matches the code after the changes in this conversation. |
| [unslop-ios](skills/unslop-ios) | Finds why an iOS app looks vibe coded even when it is already clean and follows Apple's rules, then redesigns it with hierarchy, flat rows, one accent and its own character. |
| [up](skills/up) | Brings a project's Markdown docs up to date with what changed in the code, and commits them. |
| [v](skills/v) | Makes a general code change (fix, update, refactor), then reviews and tests it. |
| [whatshot](skills/whatshot) | Finds out why a Mac is hot or its fans are loud (load test, runaway app, or normal work). |
| [xtasks](skills/xtasks) | Completes several tasks one after another, each through plan, execute and review with separate subagents. |

`cdreview`, `deep-review` and `xtasks` use the two reviewers in [agents/](agents), which the installer also copies.

Some skills need a tool: `docs` the [Context7](https://github.com/upstash/context7) MCP server, `task`, `dispatch` and `pipeline-retro` the GitHub CLI, `mem-save` the [claude-mem](https://github.com/thedotmack/claude-mem) plugin, the iOS ones Xcode.

Most of these began as skills for one project and were rewritten to fit any. The rewritten versions have not all been run yet, `mem-save` in particular, so expect to adjust them.

## Skills by other people

Copied from their authors' repositories. Each folder has the original `LICENSE` and a `SOURCE.txt` with the origin, the commit and any change.

| Skill | From | License |
|---|---|---|
| [adaptive](third-party/adaptive) | [android/skills](https://github.com/android/skills) | Apache-2.0 |
| [android-cli](third-party/android-cli) | [android/skills](https://github.com/android/skills) | Apache-2.0 |
| [android-design-guidelines](third-party/android-design-guidelines) | [ehmo/platform-design-skills](https://github.com/ehmo/platform-design-skills) | MIT |
| [app-store-review](third-party/app-store-review) | [safaiyeh/app-store-review-skill](https://github.com/safaiyeh/app-store-review-skill) | MIT |
| [architecture](third-party/architecture) | [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | Apache-2.0 |
| [edge-to-edge](third-party/edge-to-edge) | [android/skills](https://github.com/android/skills) | Apache-2.0 |
| [ios-developer](third-party/ios-developer) | [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills) | code MIT, text CC-BY-4.0 |
| [ios-hig-design](third-party/ios-hig-design) | [wondelai/skills](https://github.com/wondelai/skills) | MIT |
| [jetpack-compose-performance](third-party/jetpack-compose-performance) | [android/skills](https://github.com/android/skills) | Apache-2.0 |
| [material-3](third-party/material-3) | [hamen/material-3-skill](https://github.com/hamen/material-3-skill) | MIT |
| [systematic-debugging](third-party/systematic-debugging) | [obra/superpowers](https://github.com/obra/superpowers) | MIT |
| [unslop-swiftui](third-party/unslop-swiftui) | [heydamir/unslop](https://github.com/heydamir/unslop) | CC-BY-4.0 |
| [unslop-ui](third-party/unslop-ui) | [heydamir/unslop](https://github.com/heydamir/unslop) | CC-BY-4.0 |
| [ux-writing](third-party/ux-writing) | [content-designer/ux-writing-skill](https://github.com/content-designer/ux-writing-skill) | MIT |
| 27 Unreal Engine skills (`ue-*`) | [quodsoler/unreal-engine-skills](https://github.com/quodsoler/unreal-engine-skills) | MIT |

### gstack

[third-party/gstack](third-party/gstack) is a full, unchanged copy of [garrytan/gstack](https://github.com/garrytan/gstack) (MIT): about 65 skills for planning, review, QA, shipping, design and iOS, such as `/review`, `/qa`, `/office-hours` and `/gstack-ship`. They share gstack's own tools, so they don't work as single folders.

`./install.sh gstack` copies it to `~/.claude/skills/gstack` and runs its setup with every skill turned on. It needs [Bun](https://bun.sh), downloads about 1 GB of dependencies plus a browser, and adds hooks to `~/.claude/settings.json`. For fewer skills, run `~/.claude/skills/gstack/setup --pack core` afterwards.

This copy doesn't update itself. Run `/gstack-upgrade` after installing, or clone gstack from its author, to get the newest version.

## Install these from their own source

These come with tools, updates or no clear license to copy, so get them from the author:

| What | Install |
|---|---|
| [Firecrawl](https://github.com/firecrawl/cli): web search, scraping and research skills | `npx -y firecrawl-cli@latest init -y --browser` |
| [REA](https://github.com/morluto/rea): reverse-engineering skill and MCP server | `npx rea-agents setup` |
| [Nia](https://github.com/nozomio-labs/nia-cli): code and docs search CLI with a skill | see its repository |
| [swift-ios-skills](https://github.com/dpearson2699/swift-ios-skills): SwiftUI animation, gestures and Liquid Glass (PolyForm Perimeter license) | `npx skills add dpearson2699/swift-ios-skills` |
| [unslop](https://github.com/theclaymethod/unslop): removes AI patterns from English prose | `npx skills add theclaymethod/unslop` |
| [shadcn/ui skill](https://github.com/shadcn-ui/ui/tree/main/skills/shadcn) | `npx skills add shadcn/ui` |
| [Tinkercad Circuits](https://github.com/netchuu/tinkercad-circuits-mcp): MCP server with a skill | see its repository |
| Vercel and Context7 plugins; Engineering plugin ([source](https://github.com/anthropics/knowledge-work-plugins)); Agent Debugging plugin ([source](https://github.com/grayskripko/marketing-skills)) | `/plugin` in Claude Code |

## License

[MIT](LICENSE) for `skills/` and `agents/`, except `skills/ios-ui-review`, which is adapted from [design.how](https://github.com/arla6ka/design.how) and carries its MIT notice. `third-party/` keeps each author's license.
