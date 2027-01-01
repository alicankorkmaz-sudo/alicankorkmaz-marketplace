# SKILL-MAP.md Format

`SKILL-MAP.md` starts with the few principles that govern the domain, then breaks the mission into the skills it is made of, with prerequisites and the user's current level on each, backed by evidence. It makes the zone of proximal development something you read off the map instead of guessing, and it shows the user the whole road and where they are on it.

## Template

```md
# Skill map: {Topic}

_Updated {YYYY-MM-DD} · Levels: unseen · knowledge · guided · independent · transfer_

## Governing principles
- **P1: {what to do, as an instruction}** — stops applying: {the situation where the user does something else instead, and what} · source: {RESOURCES.md entry}
- **P2: {…}** — stops applying: {…} · source: {…}

## Skills

| # | Skill | Principle | Needs | Mission | Level | Rung reached | Evidence |
|---|---|---|---|---|---|---|---|
| 1 | {skill, as a verb phrase} | P1 | — | {which "mastery looks like" bullet} | independent | bench | challenges/0004, LR-0006 |
| 2 | {skill} | P2 | 1 | {…} | guided | faded | challenges/0005 |
| 3 | {skill} | none | 1, 2 | {…} | unseen | — | — |

## Next (zone of proximal development)
- #{n} {skill} — {why now: prerequisites at independent, mission weight, what it unlocks}
```

## Levels

- **unseen** — not met yet.
- **knowledge** — can explain it; has seen a worked example.
- **guided** — solves it with a faded example, a hint or a knowledge block in front of them.
- **independent** — solves a challenge unaided, and, where the domain has one, at the bench or in the field.
- **transfer** — applies it unprompted in a new context, or uses it in real work outside the workspace.

## Rules

- **Two to four governing principles, first.** Each is one instruction that tells the user what to do and holds across the domain: "learn the other side's alternatives before you make an offer", not the fact behind it ("the side with better alternatives has more power"), not a topic ("bargaining power"), and not a rule for one skill.
- **Bounded.** *Stops applying* names a situation where the user does something else instead, because following the rule there goes wrong, doesn't help or misleads. "Learn the other side's alternatives before you make an offer" stops applying where the price is fixed by a tariff: there is nothing to negotiate. "Their alternatives can change during the talks" is only a caveat: the user still follows the rule. A reason, an example or a warning isn't a limit either. A safety rule gives way only to a stricter procedure, never to less care.
- **Sourced.** Every principle names the `RESOURCES.md` entry it comes from, never memory alone. If you couldn't open the source to check it, add `(unchecked)` after the source, say so when you show it, and check it when you can. One you can't source stays off the map and goes under *Gaps* in `RESOURCES.md`.
- **Every node links to exactly one principle, or says `none`.** The cell holds one ID defined above, never two: where several apply, pick the single best fit. A node that honestly rests on none (a safety rule, a convention to memorise) is fine; a forced link teaches something false.
- **Principles don't replace methods or practice.** Being able to state a principle raises no level; levels come from the skill's own evidence.
- **Show principles only after the diagnostic questions are answered**, and after any recall due that session. Seen earlier, they distort the baseline or give answers away.
- **Skills are verb phrases.** "Diagnose a dead series circuit with a multimeter", not "series circuits".
- **8–20 nodes.** Fewer hides the road; more is a syllabus. Group by the mission's *mastery looks like* bullets.
- **Needs are prerequisites.** A node is ready when everything it needs is at *independent* or above. Safety nodes are prerequisites of every hands-on node in their domain.
- **Evidence on every level above unseen.** A challenge file, a learning record or a recall result. A level without evidence is a guess, and guesses wreck the zone of proximal development.
- **Levels go down too.** Two recall misses in a row or a failed challenge on a node at *independent* drops it to *guided*, with the evidence.
- **Next names one to three nodes.** Ready, weighted by the mission, preferring nodes that unlock others. Session start reads this section.
- **Rung reached** is the highest challenge rung passed on that node: worked · faded · scenario · simulation · bench · field (see the ladder in `SKILL.md`).
- **Update at session close.** The map is rewritten in place; history lives in challenges and learning records.
- **Show it in six lines** when presenting it in conversation: where the user is, what's next, how far the mission is. When the principles are new to the user, put them first, one line each: the instruction, then its limit under a label of its own. A **map** HTML companion ([HTML-COMPANION-FORMAT.md](./HTML-COMPANION-FORMAT.md)) is worth writing once the map has more than about twelve nodes.
- **Missing in an older workspace?** Build it at session start from `MISSION.md`, `BASELINE.md`, the learning records and the challenges, show it in six lines and let the user correct it before writing.
- **No governing principles in an older map?** Keep using it. After that session's recall, add the section and the *Principle* column, show each in one line with its limit and let the user correct them. Levels, rungs and evidence stay as they are.
