# Changelog

All notable changes to the `presenting` plugin are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [SemVer](https://semver.org). Tags: `presenting-vX.Y.Z`.

## [Unreleased]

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
