---
name: food-log-line
description: When the user mentions food they ate or may eat, estimates calories and macros and gives a line ready to paste into a food tracking app, plus how it fits the day's targets if they set any.
---

# Food log line

Use when the user says what they ate, are about to eat, or asks whether something fits their day.

1. **Amount.** If the weight is missing and matters, use a typical portion, say which one, and ask for the real weight. Don't stall on it.
2. **Estimate** kcal, protein, fat and carbs per item. Say they are estimates. Rescale when a photo or the user shows a larger or smaller portion.
3. **Targets.** Only if the user gave daily targets, or a connected tool has them with today's totals, say what remains after this item. Never invent targets.
4. If they asked "can I eat X", answer that first: yes, yes with a condition, or a better option, with one line why.
5. End with one line per item in a code block, drinks on their own line:

```
<Dish>, <amount>: <N> kcal, protein <N> g, fat <N> g, carbs <N> g
```

Example: `Chicken wrap, 300 g: 600 kcal, protein 35 g, fat 24 g, carbs 61 g`

- Round kcal to 10 and grams to whole numbers. Keep kcal consistent with the macros (4 per g protein and carbs, 9 per g fat).
- A range can go in the text; the line has one number.
- Prefer the label or the user's own saved entry over an estimate.
- This is not medical advice. With a medical condition, or signs of disordered eating, don't push targets; suggest a doctor or dietitian.
