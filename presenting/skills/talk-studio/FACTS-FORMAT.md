# FACTS.md Format

**Who reads it:** you, first, whenever the speaker asks a question about the research, and `FLOW.md`, which may cite only what is here. The speaker reads it when they want to check what a claim rests on. Each row has to say, on its own, what the claim is, where it comes from and how far it can be trusted.

## Structure

```md
# Facts

| ID | Claim | Kind | Source | Confidence | Note | Used in |
|---|---|---|---|---|---|---|
| F001 | Experienced developers were 19% slower with AI tools while believing they were 20% faster (16 developers, 246 tasks) | number | [METR, 2025](url) | strong | research/0001 | FLOW §2, slide 3 |
| F002 | "For a model that can change the eval, the eval is no longer a judge." | quote | [Speaker, talk title](url) | strong | research/0005 | FLOW §3, slide 6 |
| F003 | An AI agent deleted a production database during a code freeze | incident | [Outlet](url) | contested | research/0007 | If asked |
| F004 | Our team's review time doubled after we adopted agents | user | speaker | — | research/0002 | FLOW §1 |

## Superseded
- F0xx → F0yy ({date}): {why: newer data, a correction}.
```

## Columns

- **ID:** `F` + three digits, never reused, so old references stay valid.
- **Claim:** one sentence, precise enough to put on a slide. Numbers carry their unit and population. A number without its population can be repeated in a way the study never supported.
- **Kind:** number · quote · incident · definition · finding · user (the speaker's own experience or claim).
- **Source:** the most primary source you reached, linked. If you only reached coverage, link that and say so in the note.
- **Confidence:** strong · medium · weak · contested (defined in the skill under *Truth*). For `user` rows, `—`, and the note says whether evidence supports or contradicts it.
- **Note:** the research note with the detail and caveats.
- **Used in:** where it appears in `FLOW.md`, or `If asked`, or empty.

## Rules

- **One fact per row.** Two numbers from one study are two rows, because they may be used, or doubted, separately.
- **Quotes verbatim,** in the original language. A translation goes in the note or the flow, next to the original.
- **Never change a claim's meaning in place.** Add a new row and move the old one to *Superseded*, so anyone who cited the old one can see what changed.
- **Nothing from memory without a mark.** A fact you recall but have not sourced gets `weak` and a verify entry in `OPEN-QUESTIONS.md`.
- **Keep *Used in* current** when `FLOW.md` changes. It is how the speaker sees which evidence carries which section.
