# presenting

Two skills for one talk:

- **`talk-studio`** decides what the talk says. It helps you prepare a talk with research behind it, across as many sessions as it takes. You end up with a plan you can perform and a knowledge base you can question, where every claim says where it comes from and how far it can be trusted.
- **`stage-craft`** decides how the talk is announced, shown and delivered: a title and abstract, a slide-by-slide storyboard, a one-page plan for the stage, and the feedback that shapes the next edition. It also keeps a file about you as a speaker, with one exercise at a time. Its craft follows [Lemi Orhan Ergin](https://lemiorhanergin.com/presentation-technique/)'s presentation technique.

**Use `talk-studio`** for a talk, a meeting you lead, a workshop or a speech where the content needs evidence and the preparation spans more than one sitting.
**Use `stage-craft`** when the content exists (a `talk-studio` flow, or your own outline) and you need the title, the slides or the delivery, or when the question is about you as a speaker: nerves, where to start, what to practise.
**Skip both** for a single slide or a quick outline: just ask your agent directly. To learn a topic yourself, use the [`learning`](../learning) plugin.

## Install

```
/plugin marketplace add alicankorkmaz-sudo/alicankorkmaz-marketplace
/plugin install presenting@alicankorkmaz-marketplace
```

Then run `/presenting:talk-studio` in an empty directory (or a directory where you keep several talks) and say what the talk is and who it is for. When the flow is approved, or if you already have an outline, run `/presenting:stage-craft` in the same directory.

# talk-studio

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

# stage-craft

## What a session looks like

| You say | It does |
|---|---|
| "Find me a title" | Offers about five titles in different patterns, says what each promises, and writes the abstract once you pick. |
| "Turn the flow into slides" | Proposes whether the talk needs slides and in what form, how many, and a look for this talk (unlike your earlier decks). Shows the first chapter slide by slide, then writes the whole storyboard after you approve and tightens it with you in passes. |
| "How do I keep to 40 minutes?" | Marks checkpoints, one or two slides you can stretch or pass in a sentence, and last exits to the closing; writes your opening and closing word for word. |
| "What if the projector dies?" | Answers with a proposed preparation and response, then drafts the rest of the what-can-go-wrong table for you to confirm or change in one pass. |
| "I ran it, 47 minutes" | Adds the 20–25% a stage usually costs over a rehearsal (your own ratio once it is measured), sets the checkpoints from that, shortens before anything that matters, and removes slide text you no longer need. |
| "What will they ask me?" | Starts from the questions your research left open, asks which you least want to hear, and shapes an answer for each: your view, the story that carries it, one closing sentence. |
| "I gave the talk; here is what people said" | Asks for your own review and the critical view, records both, drafts the thank-you mail and the list of what could go back into an extended version, and keeps the lessons for your next talk. |
| "I freeze in front of people" | Answers from the lesson that fits, as one speaker's experience and not a law, and gives you one exercise for this week. |

## What you get

**A storyboard (`DECK.md`)**: every slide as one statement, before anyone opens a slide tool.

```md
### 14 · statement · checkpoint
**Statement:** We felt 20% faster and measured 19% slower.
**Highlight:** felt · measured
**Support:** METR, randomised trial, 16 experienced open-source developers, 2025. [F001]
**Visual:** Two bars, one above the line and one below.

### 15 · question · free-to-go
**Statement:** "Where would your own gap be biggest?"
```

**A stage plan (`STAGE.md`)** on one page: the first and last minute word for word, three to five checkpoints from your rehearsal, the slides you can stretch or pass, the sentence that takes you from any last exit to the closing, and a response you chose for each thing that can go wrong, down to giving the talk with no slides at all. Anything you have not confirmed yet stays marked *(proposed)*. Below the page sits the groundwork: one e-mail of questions for the organiser, and a record of each rehearsal. A casual talk gets a shorter plan and fewer slides. After the talk it takes your own review, the critical view and what changes in the next edition.

**A pitch (`PITCH.md`)**: the chosen title with the candidates you rejected and why, the abstract at the length the event asks for, the announcement to post a week before, and a log of submissions.

**A speaker file (`SPEAKER.md`)** above your talks: why you speak, the stories you have told, the looks you have already used, slides and speakers you admire, what works for you on the day (your own rehearsal-to-stage ratio, your kit, your habits), the exercise you are on, and lessons from earlier feedback.

## Where the craft comes from

Lemi Orhan Ergin teaches how he prepares and gives talks in a course, [Lemi's Presentation Technique](https://lemiorhanergin.com/presentation-technique/) (13 modules, 112 lessons, each with an exercise). He covered the same ground in a [2016 talk](https://speakerdeck.com/lemiorhan/lemis-way-about-preparing-and-presenting-talks), and his published decks show the rest.

[`LEMIS-WAY.md`](./skills/stage-craft/LEMIS-WAY.md) and the four files next to it hold a paraphrase of every lesson with its number, so a rule can be traced to its lesson and read there in his words. They keep apart what the course says, what only the 2016 slides say, what three of his recent decks do, and this plugin's own reading. They also keep his own marks: where he has changed his mind, where his talks do not always follow the principle, and where a book he quotes advises the opposite.

The skill takes his method, not his look or his habits. His first lesson is that this is what works for him and not a rule, so what he eats before a talk or whether he takes questions on stage is offered as his and left to you. `talk-studio` follows the course's lessons on topic, research and shaping. He was not involved in this plugin.
