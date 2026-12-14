---
name: ios-ui-review
description: Reviews an iOS screen, flow or UI pull request on a Simulator and ranks what is broken (blocking, should-fix, note), with a criterion, a location and evidence for each finding. Use when the user types /ios-ui-review, or asks to check a screen or flow before shipping, whether it is ready or accessible, or why it "feels off" or "janky" on the phone. For making a screen cleaner, use unslop-swiftui.
---

# iOS UI review

Adapted from `ui-review` in design.how (MIT, see `references/criteria.md`). The screen on the Simulator is the
evidence. The code only supports it. Severity, the 13 criteria and the edge cases are in `references/criteria.md`.

## Steps

1. **Scope.** What the user names, else the screens the branch changed (`git diff --name-only origin/main`), else
   the app's main screens.
2. **Get a Simulator.** Use your own Simulator (create one with `xcrun simctl create`), never one another agent or
   session is using. Open each screen through the project's UI test tooling, a deep link, or seeded app state.
3. **Capture** each screen at the default text size and at AX5, in light and dark, in the states that matter
   (`xcrun simctl io <udid> screenshot`, `xcrun simctl ui <udid> appearance dark`,
   `xcrun simctl ui <udid> content_size accessibility-extra-extra-extra-large`). Keep the files in
   `$TMPDIR/ios-ui-review/`, never in the repo.
4. **Write the purpose** of each screen in one line. Mark it assumed when the user didn't give it.
5. **Probe** each screen: tap during motion (right after a swipe, while a sheet comes up, before a spring ends),
   Reduce Motion on, the keyboard up, offline, the same action repeated quickly, VoiceOver names
   (the accessibility tree or Accessibility Inspector). Each probe gets a measured result or a reason it did not run.
6. **Walk the criteria** on each capture. Cite each finding by number and name.
7. **Sort** every finding into `blocking`, `should-fix`, `note` or `dismissed`, with one line of reason. Dismiss
   nitpicks and "I would have done it differently". Within a bucket, put what loses the user's input first.
8. **Motion.** For every changed or new animation, record it (see Motion below) and attach the film strip.
9. **Walk the edge cases** and mark each shown or not shown.
10. **Write the verdict last.**

## Motion

For a PR that changes motion (a sheet, a transition, a press style), record the action with
`xcrun simctl io <udid> recordVideo motion.mp4`, cut it into frames (`ffmpeg -i motion.mp4 -vf fps=30 f%03d.png`),
tile 8 to 16 of them into one image, and say what it shows: squish and spring back, overshoot, a slide that jumps,
nothing moving at all, and any stall over 100 ms.

- A held press is identical frames by design, and a spinner counts as motion. Read numbers next to the strip.
- The Simulator renders in software. It shows freezes and missing effects, not smoothness; smoothness is measured on
  a device.

## Rules

- A finding has a criterion, a location you can find (the element by its accessibility id or label, its file and
  line, and the capture, as in `settings.menu (settings-ax5.png), SettingsView.swift:412`), the text size, and the
  evidence. A finding that rests on taste goes to Left out.
- Wrong: "The spacing feels tight." Right: "The label sits 24 pt from its own toggle and 8 pt from the next row
  (criterion 4, settings-default.png)."
- An inferred finding is written as the check that settles it. An inferred `blocking` finding makes the verdict
  `no, pending <the check>`.
- A claim that something works or is fixed names a command or capture from this session.
- A finding or a pass on criterion 13 from a screenshot is invalid. It needs a measured probe.
- Product decisions behind a fix go to For a person to decide.

## Output

The first line answers the question in plain words. The ship line follows: `Ready to ship: no. A tap right after
the push is lost (blocking 1, should-fix 2, 1 question for you).` Any `blocking` finding makes it `no`, an
inferred one `no, pending <the check>`, `should-fix` alone `yes, with fixes`, only notes `yes`.

Then, in order: what was reviewed (screens, text sizes, appearances, date, purpose given or assumed, gaps), the
findings by bucket (what was seen, where, criterion, why it matters here, evidence, and the fix as a check that
fails today), the edge cases not shown, the questions for the user, and what was dismissed or left out and why.
The last line reads `Coverage:` with the screens, text sizes, appearances and probes measured, then what was not.
