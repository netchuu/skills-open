---
name: unslop-ios
description: Finds why an iOS app looks vibe coded even when it is already clean and follows Apple's rules, then redesigns it with hierarchy, flat rows, one accent and its own character. Use when the user says a screen looks vibe coded, generic, AI-made, boxy, flat or boring, shares a screenshot of an app they like, asks to "unslop" an iOS app, or wants a new visual direction. Includes a worked before and after from a habit and health tracker app. For platform correctness, like system components, Dynamic Type and VoiceOver, use unslop-swiftui as well.
---

# Unslop iOS

## The diagnosis

There are two kinds of slop.

1. **Loud slop**: purple gradients, glows, emoji, gradient text. `unslop-swiftui` covers it.
2. **Quiet slop**: what is left after the loud kind is gone. Tidy cards, one accent colour, SF Symbols, good
   spacing, and it still looks generated. This skill is about that.

The example used here, a tracker app with four tabs, had none of the loud kind. It looked vibe coded because **every thing on the screen got the same
treatment**: the same card, the same icon tile, the same bold title, the same coral. When everything is
decorated equally, nobody decided what matters, and people feel that as "a template".

> Quiet slop is missing decisions. Fix it by deciding what matters, then removing the decoration from the rest.

So the work is mostly removal. Don't answer it with new decoration.

## With unslop-swiftui

`unslop-swiftui` decides components and accessibility. This skill decides containers, hierarchy, accent and grouping. They
disagree in two places, a large title against a small centred one and the system tab bar against a custom one: those are
direction choices, so show the user and let them pick. Default to the system `TabView`. Flat rows don't need a `ScrollView` of
stacks: a plain `List` with hidden separators, a clear row background and zero insets gives the same look and keeps swipe actions.

## Test a screen first

Take real screenshots, top and scrolled, with realistic data. Then answer these from the picture, not the code.

| Test | How | Slop if |
|---|---|---|
| Squint | Blur the screenshot | You see a stack of equal rectangles and no first thing |
| Box count | Count containers: cards, tiles, chips, bars, filled buttons | Boxes sit inside boxes, or every section is a card |
| Accent jobs | List every meaning the accent has | More than 2 or 3 |
| Say it twice | Look for a word or number shown twice | Title repeated in a card, a percent next to its own bar and its own count |
| Remove it | Cover each element in turn | Nothing is lost without it |
| Swap the app | Imagine another app's text in the layout | It fits with no change |

## The twelve differences

Each is: the tell, why it reads as generated, what to do, and what it was in the example app. Exact
values are in [references/example.md](references/example.md).

### 1. Containers: the card is not the default
- **Tell:** every section sits in a rounded rectangle, and the page is a pile of them.
- **Why:** a card says "this is a separate object you can pick up". If everything is one, the word means nothing,
  and padding plus margin eats the width.
- **Do:** put content straight on the background. Group with space and a quiet label. Keep a card only for an object
  that stands alone, like a template, a photo or a thing you start. Never put a box in a box.
- **Example:** `.cardStyle()` was used 69 times in 30 files. After: two cards in the whole four-tab design, the things
  you write on the Goals tab.

### 2. Icons: no tile behind every symbol
- **Tell:** each row starts with a symbol in a tinted rounded square.
- **Why:** the tile is the heaviest thing in the row, so the eye reads a column of tiles instead of the words.
- **Do:** a bare line symbol, about 24 pt, secondary grey, in one fixed column. One stroke weight everywhere.
- **Example:** `IconTile`, 40 pt with a fill, on every row. After: bare symbols.

### 3. The leading column carries state
- **Tell:** the icon decorates, and the state sits elsewhere as a checkbox, a chip or a bar.
- **Why:** two marks per row, and the useful one is far from the title.
- **Do:** let the leading mark be the state: dotted ring = not started, partial ring = progress, filled check = done.
  Use a plain symbol only where there is no state.
- **Example:** Morning had a sunrise tile and an empty circle. After: one dotted ring. Steps went from a full-width bar to
  a small ring at 58%.

### 4. Accent: one or two jobs
- **Tell:** the brand colour is on links, bars, charts, checks, tabs, labels and buttons.
- **Why:** colour is the strongest pointer there is. Pointing at ten things is pointing at nothing.
- **Do:** allow the accent on the main action and on "this needs you". Charts, progress, done checks and the selected
  tab go neutral. Category colours stay only where the colour is the data.
- **Example:** coral had seven jobs on Today alone: selected tab, chat button, progress bars, checks, "Diary", the ring,
  the + buttons. After: one coral phrase. On the first screen of Body, coral went from 4.8% of the pixels to 0%; on
  Focus, from 6.0% to 2.4%, all of it the Start button.

### 5. Background: neutral, with small steps
- **Tell:** the whole interface is tinted to match the brand, like brown-black under coral.
- **Why:** background, card and accent melt into one hue, so the screen looks muddy and the accent loses its punch.
- **Do:** a near-neutral ground with only a trace of warmth or cold, and two or three surface steps close together. Use text
  brightness for hierarchy, not more surfaces.
- **Example:** `#110C0B` with `#1F1816` cards. After: `#0D0D0C`, `#1A1A18`.

### 6. Hierarchy: one thing is big
- **Tell:** every section title is the same bold white, every figure is medium.
- **Why:** equal loudness. The person has to read everything to find the answer.
- **Do:** pick the one thing the screen answers and make it 2 to 3 times the body size. Make section labels *quieter* than the
  content under them: regular or medium weight, grey, body size. Titles of rows are medium, not bold.
- **Example:** "Today", "Food", "Focus session" and "Screen time" were all white headings. After: grey labels, and the
  big things are `1,196 kcal left`, `2h 15m` and the coach's sentence.

### 7. Group by what the person does next
- **Tell:** sections mirror the database or the code: one card per feature.
- **Why:** done and not done are mixed, so people re-sort the list in their head each time.
- **Do:** group by state or next step, with a count: `To do · 3`, `Done · 2`, `So far`. Make finished things quieter and let
  groups fold.
- **Example:** five checks in a fixed order, under two bars. After: To do, Goals, Done, So far, Food.

### 8. Actions say what happens
- **Tell:** an empty circle, a chevron, or an unlabelled arrow on every row.
- **Why:** the person must guess what a tap does.
- **Do:** a small outlined pill with a verb that fits that row: `Log`, `Start`, `Take`. A chevron only where the row
  opens a screen. Put a control next to what it changes, and give it words.
- **Example:** two bare arrows in Body's top bar changed the week of charts further down. The user asked "what do they do,
  are they even useful?". After: beside `This week · 7–13 Dec`.

### 9. Copy: say it once, as a sentence
- **Tell:** labels, units and totals that repeat each other.
- **Why:** it reads like printed variables.
- **Do:** one title line and one grey line that adds something new. Join short facts with ` · `. Give the meaning,
  not the raw pair.
- **Example:** `Focus sessions 83%`, a bar, `completed 5 · abandoned 1 · total 6` became `5 of 6 finished this week` with
  83%. `5200 / 9000` became `5,200` and `3,800 to go`. "Today" was the screen's title and its first card's title.

### 10. One floating layer, designed as a set
- **Tell:** a tab bar, a chat button and an action button that overlap each other and the text.
- **Why:** each was added alone. Several filled circles compete.
- **Do:** design the bottom as one stack: the screen's main action above, the tab bar below, the same glass, the same
  side margins, with content fading out under it. At most one filled accent button on a screen. Put the most frequent
  action there, as an input when the action is "tell the app something".
- **Example:** two coral buttons stacked on Goals, one covering text. After: one coral action, a neutral chat button, and
  `What did you eat?` with a camera on Today.

### 11. Rhythm: space does the grouping
- **Tell:** 16 pt everywhere, between everything.
- **Why:** equal gaps give no grouping, so borders and cards get added to do that job.
- **Do:** use clearly different steps: 3 pt inside a row, 4 to 12 pt inside a group, 26 to 36 pt between groups. One left edge
  for labels and figures, one column for row text.
- **Example:** 16 pt between cards and 16 to 18 pt inside them. After: 20 pt edge, text column at 60 pt instead of about 86 pt.

### 12. Motion and type with a character
- **Tell:** default easing on everything, or none; default type with no choice behind it.
- **Why:** touch and letters are where an app feels made by someone.
- **Do:** choose a few motions and reuse them: press, selection, arrival, fold. Tie each to a touch or a change of state,
  never to a loop. Choose the typeface on purpose. The system font is a fine choice if you chose it. Check that a custom
  one covers every language in the app, and scale it with Dynamic Type.
- **Example:** row press, sliding tab lens, items moving from To do to Done, folding groups. Values are in the reference.

## How to run it

1. **Look.** Screenshot every main screen, top and bottom. If the user shared an app they like, write down what it *does* in
   the terms above, not what it looks like. Borrow principles. Don't copy another app's icons, marks, font or exact layout.
2. **Test.** Run the table. Grep the project for its repeated parts, like `cardStyle`, tile and accent uses, and count them.
   The biggest count is usually the diagnosis.
3. **Decide per screen:** the one question it answers, the one big thing, the one main action, the accent's jobs. Four lines.
4. **Pick a direction** from the dials below. Never reuse the example's look because it is here.
5. **Show it before touching app code.** A canvas or one preview with the real copy and data, for all main tabs together. Wait
   for approval.
6. **Remove, then build.** Change the shared parts first (card, tile, header, progress bar), then the screens. That fixes
   dozens of places at once. [references/components.swift](references/components.swift) has starting parts.
7. **Check** with the tests again, side by side with the old screenshots. Every old feature must still be reachable. List
   what moved.

The project's own rules win over this skill. If one blocks a change, name it and ask.

## Principle or style

The twelve differences are principles. Near-black, coral, round glass and a custom sans are one style. The same principles can give very
different apps. Move at least two dials away from the last app you made:

| Dial | Options |
|---|---|
| Ground | near-black, deep colour, white, light grey, paper only if the product is about reading |
| Density | one thing per screen, calm list, dense table |
| Hero | a figure, a sentence, a photo, a chart, a map, the real object |
| Type | system, humanist sans, serif titles, condensed figures, rounded |
| Shape | round and soft, small radii, square with hairlines |
| Grouping | space, hairlines, tone bands |
| Accent | one hue, black and white only, colour only from content |
| Signature | one detail from the product's own world |

Three directions that pass all twelve tests and look nothing like the example:
- **Journal:** light ground, serif sentences, one photo a day, hairlines, almost no figures.
- **Instrument:** dense rows, condensed figures, square corners, hairline grid, colour only for out of range.
- **Poster:** one huge figure on a solid colour per tab, everything else one swipe down.

## Mistakes to avoid

Made on the example redesign, or close calls:
- **Sideways shelves for a fixed short list.** Meals and body tools were cards in a horizontal scroll. The last ones were hidden
  and the user asked for vertical. Use a shelf only for optional browsing.
- **Keeping a control because the old app had it.** Ask what it changes and whether a newcomer would know.
- **Making every chart white.** Neutral is right, but full-white bars can outshout the figure. Step them down a tone, or
  brighten only the selected day.
- **Icon-only tabs.** They are calmer but harder to learn. Use them for few, obvious tabs, always with accessibility labels. Keep
  words for an app with new users.
- **Removing a label that carried meaning.** Grey can be too quiet: small text needs 4.5 to 1 contrast.
- **A header fade that dims the first line of content.** Check the top of every screen at rest.

## Done when

- [ ] Blurred, each screen has one clear first thing
- [ ] No box inside a box, and each remaining card is an object
- [ ] The accent has at most two jobs, and you can name them
- [ ] No word or number appears twice on a screen
- [ ] Section labels are quieter than their content
- [ ] Every control says or shows what it does, next to what it changes
- [ ] The bottom layer is one set with at most one filled accent button, and it covers no text at rest
- [ ] Nothing fixed hides off to the side
- [ ] Works at large text sizes, with VoiceOver and Reduce Motion (`unslop-swiftui` has the details)
- [ ] Every old feature is still reachable
- [ ] With another app's text in it, the design would feel wrong
