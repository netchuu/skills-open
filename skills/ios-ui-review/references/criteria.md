# Review criteria for iOS screens

Adapted from `ui-review` in [design.how](https://github.com/arla6ka/design.how) (`skills/ui-review/references/criteria.md`),
with its browser checks swapped for Simulator captures at the default text size and AX5, and UI-test steps that
tap during motion. The original's license is at the end of this file.

## Severity

**blocking.** The user cannot finish the task, or is likely to lose data (typed text, a photo, a saved item) or
take an irreversible action without meaning to. A user who believes the task finished when it did not (a message that
looks sent and isn't) cannot finish.

**should-fix.** The user gets there but loses time to confusion or detours, or may end up with an outcome they did
not want.

**note.** A small inconsistency, or a pattern worth settling before other screens copy it.

When a finding could go either way, choose the milder level and say why in one sentence. The exception is shown
versus sent: when the screen shows one value while the server or another device receives another, it is `blocking`.

## Sorting

- Merge repeats into one finding with a count. When one finding's recovery lands in another, rank them together.
- Flag `system-caused` when the root is shared code (the design system, a shared motion file, a shared row or
  button style): it merges every screen it hits, and its fix goes there.
- Taste goes to Left out. A deliberate departure, or a problem no criterion covers, goes to For a person to decide.

## Criteria

1. **The purpose is clear on arrival.** The title, the main content and the primary action name the same task.
2. **One action leads.** The likeliest next step has the most visual weight, and no two actions compete for first.
3. **Visual order follows importance.** Squint at the screenshot and name the one element that still reads first.
   None is a finding.
4. **Related things sit together.** A label sits closer to its own control than to the next one.
5. **Labels name the result.** A button says what happens when it is used. Nothing needs a guess.
6. **The user knows where they are.** The tab, screen or step is visible, and so is the way back.
7. **The screen shows what is happening.** Connecting, sending, working, sent and failed look different, and
   feedback sits at its trigger. A failed send keeps the text and says so where it happened. An optimistic update
   that fails puts the change back and says so.
8. **Mistakes are hard to make and easy to fix.** Irreversible actions ask for confirmation. Reversible ones offer
   undo, and a confirmation on a reversible action is a note. Errors say what went wrong and what to do next, next
   to the cause, and keep what was entered.
9. **The task asks for no more than it needs.** A value the app already knows is filled in.
10. **It matches the rest of the app.** Things that look the same behave the same. A departure has a reason in code
    or the spec, or it is a finding. Optical misalignment and oversized symbols are findings here.
11. **Content holds up at the extremes.** The longest realistic names, long text, many items, missing values,
    an empty list. A name the user chose wraps and never truncates into nonsense.
12. **It works at every text size.** Nothing essential is cut off, overlapped or unreachable at the default size or
    at AX5, in light and dark mode. Evidence: screenshots at both sizes, scrolled to the end.
13. **It answers the hand.** Every press shows feedback at once. A drag tracks the finger. Nothing waits on an
    animation before taking the next input: a tap right after a swipe, while a sheet comes up or before a spring
    ends still works. Don't drop taps with a timer or by disabling hit testing for the length of an animation.
    Evidence is measured, never a screenshot: a UI-test step that taps during the motion, or a recording with the
    delay in milliseconds.

## Motion

For every changed or new animation, attach the film strip (SKILL.md → Motion) and say what it
shows: the squish and the spring back of a press, an overshoot, a slide that stalls, an effect that never
appears. The numbers show freezes and missing effects on a software-rendered Simulator, not smoothness.

## Edge cases

Mark each shown or not shown. A case not shown is a question for the builder, not a mistake.

Empty. Loading, and slow loading. Offline or the server down. A failed send. Partial data. Long and very
short content. The default text size and AX5. Light and dark. Reduce Motion on. The same action repeated quickly.
The keyboard up. First use and a returning user with lots of data. Content that updates while you look at it.
VoiceOver: every control has a name that starts with its visible text.

## What not to report

- Preferences no criterion supports.
- Rewritten copy. Flag the unclear text and say what is unclear.
- Code defects such as crashes or log noise. Mention them once under For a person to decide, unless the review is
  also a code review.
- Motion that uses the project's named preset correctly and still looks wrong. Hand it over with a recording.

## License of the original

MIT License

Copyright (c) 2026 Arlan Marat

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
