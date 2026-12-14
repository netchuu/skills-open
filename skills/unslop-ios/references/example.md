# Worked example, before and after

A personal tracker app with four tabs: Today, Goals, Body, Focus. The complaint was "our app looks vibe coded", with two
screenshots of an app its owner liked. Figures are sample data.

## What the liked app did

- Content sits on the background. Cards appear only for templates, which are things you pick.
- Rows: a state mark, a title, one grey line that fades out at the edge, and a time or a small pill.
- Section labels are grey with a count and a fold arrow, quieter than the rows.
- The title is small and centred. Content starts higher.
- Colour is almost absent: one filled button, one status word.
- The bottom is one glass set, with the main input or button above the tabs.

The last column names the difference in SKILL.md.

## Today

| Before | After | Difference |
|---|---|---|
| Large "Today", the date, then a card titled "Today" | Small "Today", and the date as the headline | 9 |
| Five rows, done and not done mixed | `To do · 3`, `Done · 2`, both fold | 7 |
| Icon tile left, empty circle right | Dotted ring left, verb pill right (`Log`, `Start`, `Take`) | 2, 3, 8 |
| Two full-width coral bars at the top | Rows under "So far" with small neutral rings | 3, 4 |
| `5200 / 9000` | `5,200` and `3,800 to go` | 9 |
| Coral calorie ring, coral bar and + per meal | `1,196 kcal left`, three thin neutral bars, plain meal rows with a grey + | 4, 6 |
| Goals card near the end | A row with one coral phrase, `Do it today` | 1, 4 |
| Food logged from a + inside the card | `What did you eat?` with a camera, above the tabs | 10 |

## Goals

| Before | After | Difference |
|---|---|---|
| A coral quote mark and "From your coach", then the note | The note is the largest text, its source one grey line below | 6 |
| Card, tile, level, title, text, chip, divider, "Why" row, chevron | Title, one status line, text, a small "Why" that unfolds | 1, 9 |
| Two coral buttons stacked, one over text | One coral `Now`, neutral chat button | 10 |
| A form, always open, with a field and a button | Two small cards that open | 1 |

## Body

| Before | After | Difference |
|---|---|---|
| Tools in a card with three tiles | Three plain rows, each with a useful grey line | 1, 2 |
| Two bare arrows in the top bar | Arrows beside `This week` and its dates | 8 |
| A card per metric, wide coral bars | Charts on the background, narrow neutral bars, faint for an unfinished day | 1, 4 |
| The average as small bold text | A large figure with a small grey `avg` | 6 |
| A coral bar per muscle group | A row with a ring: `Quads`, `4 of 8 sets` | 3 |

The tools first came as a horizontal shelf and went back to vertical rows after feedback.

## Focus

| Before | After | Difference |
|---|---|---|
| A card with a title, a sentence and a full-width coral button first | Screen time first, `Start session` floating above the tabs | 6, 10 |
| `83%`, a bar and `completed 5 · abandoned 1 · total 6` | One row: `5 of 6 finished this week`, 83% | 9 |
| App letters in coloured tiles, with a coloured bar each | A small category dot, the name, the minutes | 2 |
| Category colours in the chart | Kept, because here the colour is the data | 4 |
| "Over the 30m limit" in red with a triangle | Amber text under the app's name | 4 |

Keep a list of everything moved, merged or not drawn, so no feature is lost. New grey lines are where repeats creep in: run
the "say it twice" test again after adding them.

## Counts

The shared card style had 69 uses in 30 files, the icon tile 23 in 18, the progress bar 18 in 11, the accent colour 70 in 29.
Because these were shared parts, the sameness was everywhere, and the fix starts there too.

Share of coral pixels on the first screen:

| | Today | Goals | Body | Focus |
|---|---|---|---|---|
| Before | 2.1% | 2.4% | 4.8% | 6.0% |
| After | 0.1% | 1.8% | 0% | 2.4% |

## Values

| Role | Before | After |
|---|---|---|
| Background | `#110C0B` | `#0D0D0C` |
| Card | `#1F1816` | `#1A1A18` |
| Text 1 / 2 / 3 | white / `#F5ECE6` 66% / 38% | `#F4F2EE` / `#ABA89F` / `#8E8A82` |
| Accent | `#FF9D85` in seven roles | `#FF9D85` in two roles |
| Screen title | large title, bold | 19, semibold, centred |
| Section label | title 3, semibold, white | 17, medium, grey |
| Row title / line | 17 medium / 15 | 17 medium / 15 |
| Hero figure | 34 to 40, bold | 40 to 44, semibold |
| Side edge | 16, plus 16 to 18 in the card | 20 |
| Icon | 40 tile | 24, bare |
| Between groups | 16 | 26 to 36 |

## Motion

| Moment | Motion |
|---|---|
| Row press | Content to 0.98 in 120 ms, back on a spring (response 0.42, damping 0.72) |
| Glass press | 1.06 wide, 0.9 high in 180 ms, back on a spring (response 0.6, damping 0.42) |
| Tab change | One lens slides between tabs, content moves 24 pt and fades |
| Item changes group | Arrives from 12 pt above with a fade, the check pops once |
| Group folds | Height and opacity over 300 ms, the arrow turns |
| Bottom action changes | Short blur and rise, 340 ms |

With Reduce Motion, all of these become a fade.
