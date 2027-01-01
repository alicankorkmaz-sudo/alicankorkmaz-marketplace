# Learning

One Claude Code plugin, two stateful learning skills for coding agents:

- **`fast-learning`**: the fast lane. You say what you want to be able to do; it places you, maps the topic and prunes it to the roughly 20% that carries roughly 80% of the outcome, teaches that core with learning-science shortcuts (skeleton first, analogy bridges, predict-first, worked examples), tests you from memory, spaces the retrieval across sessions and grades a Feynman explain-back after every lesson. No deadline: you set the pace.
- **`road-to-mastery`**: the depth lane. It takes you from your current level to mastery of any topic (a language, a framework, negotiation, strength training) through a disciplined loop: mission → diagnosis → skill map → a ladder from worked examples to real-world challenges at the bench and in the field → multi-approach expert feedback → elite mental models → spaced recall.

Both share one design: built on well-replicated findings about memory and understanding (retrieval, spacing, generation, worked examples, interleaving), stateful across sessions so you pick up where you left off, paced by you. Pick `fast-learning` when you want the essential core of a topic, working and retained. Pick `road-to-mastery` when you want the whole craft. Both can be used in the same session.

## Fast Learning vs. Road to Mastery

| | `fast-learning` | `road-to-mastery` |
|---|---|---|
| **Goal** | Be able to *do Y*: the essential core of a topic, working and retained | Mastery: field-ready expertise, validated outside the workspace |
| **Speed / depth from** | Pruning (Pareto map) + shortcuts ([SHORTCUTS.md](./skills/fast-learning/SHORTCUTS.md)) | A rung ladder per skill: worked → faded → scenario → simulation → bench → field |
| **Engine** | Direct instruction, seven-step lesson loop opening with a prediction | Adaptive challenge loop: knowledge block → challenge on the current rung → feedback triad |
| **Assessment** | Placement test first (6–10 items, stop at three misses); per-lesson checks; graded explain-back | Diagnosis of level *and thinking style*; meta-cognition prompt before every piece of feedback |
| **Plan** | `SYLLABUS.md`: Pareto map (core · support · field card · pruned) and ordered lessons | `SKILL-MAP.md`: 2–4 governing principles, then skills with prerequisites and evidence-backed levels; the zone of proximal development is read off it |
| **Retention** | `SRS.md` spaced-retrieval queue (six boxes, +2/+5/+12/+30 days), drilled at every session start | `RECALL.md`: every card's recall questions on the same six-box schedule, drilled at every session start |
| **Session shape** | SRS drill → 1–3 lessons by pace → card + due dates | Recall → knowledge block → challenge → attempt → feedback → calibrate |
| **Ending** | Graduation when every core concept survives SRS box 3, with an optional thing to build and person to teach; then hold with weekly drills or hand off to road-to-mastery | Phase 3 elite synthesis and a hand-off to a real-world community |

## Install

### Claude Code (plugin marketplace)

```
/plugin marketplace add alicankorkmaz-sudo/alicankorkmaz-marketplace
/plugin install learning@alicankorkmaz-marketplace
```

Then, in a directory you use as your learning home (e.g. `~/learning`):

```
/learning:fast-learning Deploy a FastAPI service to Fly.io with Postgres
/learning:road-to-mastery Rust ownership and borrowing
```

Each topic gets its own subdirectory. See [Topics](#topics).

### Codex

Each skill directory ships `agents/openai.yaml`, so `skills/fast-learning/` and `skills/road-to-mastery/` work as Codex skills with explicit `$fast-learning` / `$road-to-mastery` invocation.

### Any agent that reads `SKILL.md`

Copy `skills/fast-learning/` and/or `skills/road-to-mastery/` into the place your agent reads skills from (for Claude Code without the plugin: `.claude/skills/<name>/`).

### Claude.ai / no filesystem

Paste the skill's `SKILL.md` as a project instruction. Both skills detect that they cannot write files and run in conversation mode, emitting their state files (syllabus, SRS queue, reference cards, learning records) as Markdown at the end of each session for you to save and paste back.

## fast-learning

### How a session runs

1. **Start (~5 min).** Reads the workspace, asks every SRS item due today from memory, says what today covers.
2. **First session only.** Mission (what you want to be able to do) → placement test → Pareto map shown in six lines, which you can adjust → first lesson, all in one sitting.
3. **Lessons (1–3 per session, by pace: fast · steady · slow).** Hook and an ungraded prediction → simple explanation built with one or two shortcuts → check → deeper dive → exercise in the real tool or on an explore page → explain-back graded on three criteria → one interleaved recall question.
4. **Close (~3 min).** SRS due dates updated, reference card written (with a *Look it up* section for field-card items), three lines: what you can now do, what is due next time, one thing to try before then.
5. **Graduation.** When every core concept has survived SRS box 3: walk the done-when checks, suggest one small real thing to build or do and one real person to teach it to out loud (both optional), then hold with weekly drills or deepen with `road-to-mastery`.

### Workspace layout

```
MISSION.md            be able to do Y, done-when checks, out of scope
PLACEMENT.md          known / shaky / unknown / misconceptions, with evidence
SYLLABUS.md           Pareto map (core / support / field card / pruned), ordered lessons, status
SRS.md                spaced-retrieval queue: box, due, last result, streak, card
RESOURCES.md          high-trust sources, every entry annotated
GLOSSARY.md           terms you have passed explain-back on
NOTES.md              your preferences: pace, shortcuts that land
lessons/              0001-…md  one file per lesson as taught, shortcuts used, explain-back verbatim
reference/            printable one-page cards ending in recall questions; optional HTML companions
```

## road-to-mastery

A hybrid of two things:

- **[Matt Pocock's `teach` skill](https://github.com/mattpocock/skills/tree/main/skills/productivity/teach)** (MIT): the stateful workspace, the knowledge / skills / wisdom philosophy, the zone of proximal development, trusted-resource discipline, glossary and learning records.
- **The *Road to Mastery* mentor prompt**: foundation assessment of thinking style, challenges built around hidden assumptions, edge cases and counter-intuitive twists, the mandatory meta-cognition prompt, the feedback triad (reasoning feedback + at least two expert approaches + transferable principle), and the elite synthesis phase.

### What it adds over `teach`

| `teach` | Road to Mastery |
|---|---|
| Lessons as HTML files | Challenges as Markdown audit trail, reference cards as printable Markdown |
| Implicit assessment via learning records | Explicit Phase 1 diagnosis of level *and thinking style* → `BASELINE.md` |
| "Tight feedback loop" (unspecified) | Feedback triad: process feedback, ≥2 genuinely different expert approaches, transferable principle |
| — | Meta-cognition prompt before every piece of feedback |
| — | Challenge design rules: hidden assumption / edge case / counter-intuitive twist, "step sideways not down" |
| — | Phase 3: top-performer mental models (graded by evidence), guided novel application, reflective synthesis |
| Spacing mentioned as principle | Spacing implemented: every card's recall questions enter `RECALL.md` on a six-box schedule, asked from memory at session start |
| — | Governing principles: 2–4 sourced rules that hold across the domain, each with its limits, linked to the skills that rest on them |
| Zone of proximal development from records | `SKILL-MAP.md`: skills with prerequisites and evidence-backed levels; worked → faded → challenge ladder up to the bench and the field |
| — | Conversation mode for agents without a filesystem |
| — | Language rule: mirror the user's language, switch when they switch |

Everything in `teach` that mattered is kept: never trust parametric knowledge, cite everything, glossary discipline, communities as the path to wisdom, quiz options of equal length so formatting leaks no clues.

### Workspace layout

```
MISSION.md            why you're doing this
BASELINE.md           where you stand and how you think
SKILL-MAP.md          governing principles, then the mission as skills: prerequisites, level, rung reached, evidence, next
RECALL.md             spaced-recall queue for every card's recall questions
RESOURCES.md          trusted sources, mental-model sources, communities
GLOSSARY.md           canonical terms and transferable principles
NOTES.md              your preferences
challenges/           0001-…md  one file per challenge cycle
learning-records/     0001-…md  decision-grade insights
reference/            printable cards ending in recall questions; optional HTML companions
```

## HTML companions

Both skills can write a page next to a reference card, of exactly one type: **explore** (predict, then reveal: the page asks for your prediction before it computes anything), **field** (a job aid for the bench that answers freely) or **map** (the Pareto map or skill map as a diagram). Recall questions never go on a page: they are asked in the conversation, where the answer and its reason can be graded and the queue updated. Rules: [HTML-COMPANION-FORMAT.md](./skills/fast-learning/HTML-COMPANION-FORMAT.md).

`SHORTCUTS.md` and `HTML-COMPANION-FORMAT.md` ship in both skill directories so each skill stays self-contained; keep the two copies identical.

## Topics

One topic, one directory. Run either skill from a **learning home** and it resolves the topic for you:

```
learning/                  learning home
├── LEARNER.md             cross-topic preferences: language, pace, question style
├── elektronik/            one topic: MISSION.md, BASELINE.md, challenges/, …
│   └── fast-learning/     fast-learning on the same topic, if you run both
├── japonca/
└── fastapi-deploy/
```

- **Topic given** (`/learning:road-to-mastery japonca`): matched against directory names and mission titles. No match → a new `./<slug>/` is created.
- **No topic given**: no topics yet → it asks; one → it opens it; several → it lists them and asks.
- **Opened inside a topic directory** (`cd learning/elektronik`): works on that topic directly.
- **Old single-topic layout** (learning files sitting right in the directory) and you name a different topic: the skill offers to move the existing files into `./<existing-slug>/` and open the new topic next to it. It shows the exact moves and waits for a yes.

`LEARNER.md` holds preferences that apply to every topic; each topic's `NOTES.md` holds the rest. Both skills read and write `LEARNER.md`.

## Using both skills

Both use `MISSION.md`, `RESOURCES.md`, `GLOSSARY.md`, `NOTES.md` and `reference/`, and older `road-to-mastery` versions treat whatever `MISSION.md` they find as their own. So the two never share a root:

- Every shared-name file written by `fast-learning` starts with the line `<!-- fast-learning -->`.
- If `fast-learning` finds a `road-to-mastery` workspace in the current directory (`BASELINE.md`, `challenges/`, `learning-records/`, or an unmarked `MISSION.md`), it keeps its own files under `./fast-learning/` and says so once.
- At graduation, the `fast-learning` hand-off to `road-to-mastery` always goes to a different directory.

- `road-to-mastery` never opens on a directory where `fast-learning` sits at the top level; in a learning home it uses a sibling `<slug>-mastery/` instead.

Rule of thumb: one directory per skill per topic, all inside one learning home.

## Versioning and releases

- [Semantic versioning](https://semver.org). The version in `.claude-plugin/plugin.json` is the pin Claude Code uses: users get an update only when it changes. Both skills share it.
- Every release is an entry in [CHANGELOG.md](./CHANGELOG.md) ([Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format) and a git tag `vX.Y.Z`. The marketplace repo's release workflow turns the tag into a GitHub Release with the changelog section as its body.
- Bumping: edit `plugin.json` version → move the Unreleased notes into a new CHANGELOG section → `git tag vX.Y.Z` → push tags.
- **Patch**: wording, typos, format-file tweaks. **Minor**: new step or phase behaviour, new format file, new workspace file. **Major**: a change that makes existing workspaces incompatible (renamed files, changed SRS box schedule, changed numbering).

## Contributing

Open an issue describing the teaching problem you hit, ideally with the lesson or challenge file that shows it. PRs that change a `SKILL.md` should say which learning need they serve: for `fast-learning`, which of the seven levers, or which retention failure they prevent; for `road-to-mastery`, which of knowledge, skills or wisdom.

## License

MIT. The workspace model is derived from `mattpocock/skills` (MIT, © Matt Pocock); see [LICENSE](./LICENSE).
