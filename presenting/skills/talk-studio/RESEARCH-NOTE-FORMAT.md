# Research Note Format

**Who reads it:** the speaker, when they want the depth behind a short answer you gave in chat or behind a fact in `FACTS.md`, and the Q&A preparation. Often weeks later, without the conversation that produced it. The note has to answer its question on its own.

One note per research question, in `./research/NNNN-slug.md`.

## Structure

```md
# NNNN — {The question, as the speaker asked it}

**Date:** {YYYY-MM-DD} · **Asked by:** user | follow-up from NNNN
**Relevance:** spine | support | if-asked | out

## Short answer
{Three to five sentences: what the evidence says, and how strong it is.}

## Findings
- **{Source}** ({type, date}): {what it found or argued, with the number and its population}. → F0xx
- **{Source}** ({type, date}): {…} → F0yy

## Disagreements and limits
- {Where sources conflict, and why: different measures, populations, dates.}
- {Limits: vendor-run, self-reported, secondary only, not checked at the primary.}

## For the talk
- {How this could be used on stage, if at all: an opening, a slide, a "to be fair" line, a Q&A answer. Your proposal, so phrase it as one.}

## Open threads
- {What is still unknown or worth checking.} → OPEN-QUESTIONS
```

## Rules

- **The title is the speaker's question, in their words,** so they recognise the note later.
- **The short answer comes first.** A reader who only needs the conclusion stops there; one who needs the depth reads on.
- **Every finding links its source and its `FACTS.md` row.**
- **Disagreement is a finding.** Explain conflicting numbers instead of averaging them; an average is a number no source reported.
- **Relevance is a judgement, not a filter.** An `if-asked` note is sourced as carefully as a `spine` note; it just doesn't reach a slide.
- **The speaker's sources first.** When they bring a source, read it and record what it actually says before looking elsewhere.
