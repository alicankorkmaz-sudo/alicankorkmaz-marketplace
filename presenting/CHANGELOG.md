# Changelog

All notable changes to the `presenting` plugin are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [SemVer](https://semver.org). Tags: `presenting-vX.Y.Z`.

## [Unreleased]

## [0.3.1] - 2026-12-06

### Fixed
- `stage-craft`: shortened the skill description to fit the 1024-character limit of the Agent Skills format; hosts that enforce the limit would not load the skill.

## [0.3.0] - 2026-12-06

### Added
- `stage-craft` skill: takes a talk from a plan to the stage. It works in a `talk-studio` workspace (reading `FLOW.md`, `BRIEF.md` and `FACTS.md`) or from the speaker's own outline.
  - `PITCH.md`: title candidates in different patterns with what each promises, the abstract, a CFP section and a submissions log.
  - `DECK.md`: the deck's identity and a slide-by-slide storyboard. One statement per slide with highlighted words, optional support lines, a metaphor image, source lines, and marks for checkpoints, free-to-go slides and last exits.
  - `PITCH.md` also holds the announcement to post a week before and who the titles were tested on.
  - `DECK.md` also records the deck's form (slides, mind map, text editor, none), the screen, an *Assets* table with origin and licence, and a line per pass. New `answer` slide type for a punchline split over two slides.
  - `STAGE.md`: a one-page stage plan (opening and closing by heart, the clock, what to do when it goes wrong, the room, the hours before); below it the groundwork (one e-mail of questions for the organiser, a record of each rehearsal); and, afterwards, the speaker's own review, the critical view and changes for the next edition.
  - `SPEAKER.md` in the talks home: why the speaker speaks, stories, earlier decks, a swipe file, what works for them on the day (including their own rehearsal-to-stage ratio), one open exercise at a time, and lessons that carry across talks.
  - Session modes for rehearsal (at the slides, timed, without slides, in front of people), for the questions the room may ask, and for the speaker's own growth (nerves, where to start, what to practise).
- The source of the craft, in five files: `LEMIS-WAY.md` (the sources, how they are marked, where the course revises the 2016 slides) and `LEMIS-WAY-TALK.md`, `LEMIS-WAY-SLIDES.md`, `LEMIS-WAY-STAGE.md`, `LEMIS-WAY-SPEAKER.md`. Together they paraphrase all 112 lessons of Lemi Orhan Ergin's course *Lemi's Presentation Technique* with their numbers, levels and exercises, and keep his own marks: changed his mind, not always, others advise otherwise. What three of his 2025–2026 decks show and this plugin's reading stay apart from what he says.

### Changed
- `talk-studio` hands slides, title and delivery over to `stage-craft` once the flow is approved, and reads `SPEAKER.md` at the start of a session when the talks home has one.
- `talk-studio` follows the course's lessons on topic, research and shaping: intake asks what the speaker has lived on the topic and where that experience ends; research looks for the opposing side at every stakes level and reads the first authors of an idea; shaping starts from the one message, recorded in `BRIEF.md`; an AI-supplied story is a lead until its source is read; the opening carries no apology and references are checked against the room.

## [0.2.0] - 2026-12-02

### Changed
- Rewrote `talk-studio` and its format files around the receiver of each output (the speaker in chat, the speaker reading `FLOW.md`, the audience, whoever gets forwarded slides, the next session). Rules now carry their reason, so an agent can apply them to cases they don't name.
- Every claim now has one of three origins kept apart everywhere: found (graded), the speaker's own, or the agent's proposal.
- Inferred decisions are announced in chat and recorded with `Settled by`; they count once the speaker has seen them.
- Invented examples, scenarios and sample artefacts in `FLOW.md` are marked *Illustrative*.
- `FLOW.md` section blocks are the usual shape, not a quota: a block with nothing to carry is dropped, with one line saying why.
- A short signpost of where the talk goes is allowed at the start; the thesis is still said once, near the end.
- Slides must stand alone when forwarded: a source line on every data slide.
- `FACTS.md` rows for the speaker's own claims (`user`), and facts recalled from memory are graded `weak` with a verify entry.
- `SOURCES.md` gains an *Internal* section; README rewritten for someone deciding whether to install: when to use and skip it, a session walkthrough, and a sample flow section.


## [0.1.0] - 2026-11-18

### Added
- `talk-studio` skill: a stateful talk workspace (`BRIEF.md`, `SOURCES.md`, `research/`, `FACTS.md`, `DECISIONS.md`, `OPEN-QUESTIONS.md`, `FLOW.md`, `LOG.md`) with a format file for each.
- Modes inferred from the conversation: intake, research, ask (questions answered from the knowledge base with sources and confidence, never silently from memory), discuss and decide, shape (skeleton first, then `FLOW.md`), review, optional slides.
- Stakes levels (casual, standard, high-stakes) that set research depth, the evidence bar on stage and extra artefacts.
- Narrative principles for the flow document: one story opens and closes, the thesis is said once near the end, one rhythm per section, few numbers, background for every name, data on the slides, designed conversation, fair framing, planned cuts.
- Evidence grades (strong, medium, weak, contested) and confidentiality rules for internal material.
