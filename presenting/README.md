# presenting

`talk-studio` helps you prepare a talk with research behind it, across as many sessions as it takes. You end up with a plan you can perform and a knowledge base you can question, where every claim says where it comes from and how far it can be trusted.

**Use it** for a talk, a meeting you lead, a workshop or a speech where the content needs evidence and the preparation spans more than one sitting.
**Skip it** for a single slide or a quick outline: just ask your agent directly. To learn a topic yourself, use the [`learning`](../learning) plugin.

## Install

```
/plugin marketplace add alicankorkmaz-sudo/alicankorkmaz-marketplace
/plugin install presenting@alicankorkmaz-marketplace
```

Then run `/presenting:talk-studio` in an empty directory (or a directory where you keep several talks) and say what the talk is and who it is for.

## What a session looks like

You never pick a mode; you just talk.

| You say | It does |
|---|---|
| "Prepare a 45-minute talk on AI code review for our dev team" | Asks a few questions, one at a time (audience, purpose, format, your own story with the topic), then reads the brief back to you in five lines. |
| "Look into whether AI makes developers faster" | Researches primary sources first, writes a note, and replies with the short answer, its confidence and the note's path. |
| "Which of our numbers are vendor data?" | Answers from the workspace with citations, and says so when the answer isn't there instead of guessing. |
| "No hands-on, let's make it a conversation" | Records the decision with your reason and tells you in one line what it recorded. |
| "Give me the structure" | Shows a short skeleton first; writes the flow document only after you approve it. |
| "Let's continue" (days later) | Reads the brief, decisions, open questions and log, and tells you in two sentences where things stand. |

## What you get

**A flow document (`FLOW.md`)**: the talk in performance order, in your voice. A section looks like this:

```md
## 2. The speed we feel (8–16 min)

**What we are doing:** Let the room notice that feeling faster and being faster can differ.

**Opening:** Show of hands: "Who finished something this week faster thanks to AI?"

**What is said:**
- Most of us would say yes, and so did the developers in this study.
- **METR:** an independent lab that evaluates AI capabilities. In a randomised trial, experienced
  open-source developers were 19% slower with AI tools while believing they were 20% faster. [F001]
- **To be fair:** 16 developers on their own large codebases; a narrow setting, not a general verdict.

**Slide 3, felt vs measured:** Two bars, "felt +20%" and "measured −19%". Source: METR, 2025.

**Conversation:** "Where would you expect your own gap to be biggest?" → note answers for section 4.

**Bridge:** "If the feeling can mislead us, what can we measure instead?"
```

Every number comes from the knowledge base with its ID, every name gets a line of background, and anything the agent made up (an example scenario, a sample artefact) is marked *Illustrative*, so you never retell an invented case as a real one. The document ends with an *If asked* table for research that didn't make the cut, the slide list and a plan for what to cut first if time runs short.

**A knowledge base** in plain Markdown files:

```
BRIEF.md            audience, purpose, format, stakes, constraints, your story
SOURCES.md          sources you brought and sources found, annotated and graded
research/NNNN-*.md  one note per research question
FACTS.md            every usable number, quote, incident, definition, with source and confidence
DECISIONS.md        what was settled, and why
OPEN-QUESTIONS.md   what to verify, research, or ask you
FLOW.md             the flow document
LOG.md              one entry per session
```

Evidence is graded **strong**, **medium**, **weak** or **contested**, and the grade decides how a claim may be said on stage: vendor numbers as a signal, disputed incidents as "reported".

## Stakes

Tell it how much is riding on the talk, or it will ask:

- **casual** (team chat, meetup): a few good sources, limits said aloud.
- **standard** (internal presentation, client demo): every claim on stage sourced; a Q&A table and a timing plan.
- **high-stakes** (conference, board, pitch): competing views and counter-evidence, headline claims checked at the primary source, rehearsal notes and an objection map.

## Internal material

A workspace can hold internal names and incidents. The skill keeps them out of search queries, asks before sending any content to an external service (slide generators, document connectors), and anonymises internal examples on slides.
