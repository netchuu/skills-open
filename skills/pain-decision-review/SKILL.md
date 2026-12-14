---
name: pain-decision-review
description: Decides which logged problem is worth pursuing at the end of a pain log (for example after 14 days). Ranks pains against four filters using evidence from conversations, and recommends one or "not yet". Use when the user types /pain-decision-review, or asks which problem to work on from their log.
argument-hint: "[where the log and the conversation notes are]"
---

# Which problem is worth pursuing?

Rank problems, not products: no product ideas or features. A shortlist that looks good on thin evidence is worse than "not enough evidence yet". Read the inputs, never change them.

**Inputs:** the pain log, notes from conversations with other people, any weekly reviews, and the user's constraints (time per week, who they can reach, where they can take payments). Ask for what is missing.

**Four filters**
1. They can reach 10 people with this problem this month.
2. They feel it themselves.
3. A first version can ship in about 2 weeks.
4. People already pay to solve it badly.

**Method**
1. **Group** rows that describe the same problem in different words.
2. **Qualify:** at least 3 filters, and confirmed by at least 2 other people. Don't lower this bar. If fewer than 3 pains qualify, list the closest ones with what each lacks.
3. **Rank** by confirmations from other people, then by what the workaround costs in money, hours and breakage. A workaround under about 30 minutes a week with no spending means it is likely solved well enough: rank it last.
4. **Recommend** one pain, or "not yet" with the one action that would settle it. End with a commitment test, not a build plan: people give time, data, a pre-order or payment. "I'd use it" doesn't count.

Use only numbers and quotes that are in the inputs.

**Output:** a table (pain, filters met, confirmations, workaround and cost, evidence), the near misses, the recommendation with its reason in two lines, and the next step.
