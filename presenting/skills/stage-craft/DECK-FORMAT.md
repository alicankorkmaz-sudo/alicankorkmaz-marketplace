# DECK.md Format

**Who reads it:** the speaker, to approve what each slide says before anyone builds it, and then whoever builds the slides (the speaker in their own tool, or you). A later session reads it to continue.

It is a storyboard, not the slides. That reader needs to see, slide by slide, the one sentence the room will read, which words stand out, and what the picture is.

## Structure

```md
# {Talk title}: deck

**Edition:** {event, date} · **Minutes:** {n} · **Slides:** {count}
**Form:** {slides | mind map | text editor | no slides} · **Screen:** {16:9, resolution if known | 16:9 assumed} · **Slide language:** {…}
**Content from:** {FLOW.md | the speaker's outline of YYYY-MM-DD}
**Status:** {what the speaker has approved (form, size, identity, chapters); what is still proposed; inputs still missing}

## Identity

- **Method:** {what carries the deck: large type | icons | full-bleed images | diagrams | one word per slide | every sentence on its own slide | …}
- **Look:** {backgrounds, and what changes per chapter}
- **Accents:** {colour → what it marks, e.g. yellow = the new idea, pink = what we leave behind}
- **Type:** {typeface for statements} / {typeface for support}: named if the speaker has it, otherwise the kind ("a heavy rounded sans"). Not a system font.
- **Images:** {one language: flat icons | photos | hand-drawn | terminal | none}
- **Motion:** {none | the one or two transitions used, and what each is for}
- **Unlike:** {how this differs from the speaker's earlier decks in SPEAKER.md, or "first deck on record"}

---

## Chapter 1: {name} ({start}–{end} min) · FLOW: {section number or name} · {how the chapter is visible}

### 1 · cover
**Statement:** {title}
**Support:** {speaker, role}
**Visual:** {lettering or image made for this talk}

### 2 · question · by heart
**Statement:** "{A question the room answers silently or by hand.}"
**Highlight:** {the 1–3 words in accent}

### 3 · statement · checkpoint
**Statement:** {One full sentence that makes a claim.}
**Highlight:** {…}
**Support:** {Up to three small lines: reason, evidence or nuance.} [F0xx]
**Visual:** {The metaphor, in a few words.}
**Tag:** {Small type in a corner: "from our team, 2026 Q3", or "illustrative: the names and the totals".}
**Aside:** {A handwritten margin remark, if one earns its place.}

### 4 · quote
**Statement:** "{Exact words.}"
**Source:** {Person, work, date} [F0xx] · QR: {url}

### 5 · build (3 steps) · free-to-go
**Statement:** {…}
**Steps:** {line 1} → {line 2} → {line 3}

### 6 · question
**Statement:** "{The question the chapter turns on, alone on the slide.}"

### 7 · answer
**Statement:** "{The same question.}" → {The answer under it.}
**Spoken:** {The answer is said just before this slide appears.}

### 8 · statement · last exit → 31
**Statement:** {…}
**Spoken:** {One line, only when the slide alone would not remind the speaker what to say, or the word that carries them to the next slide.}

---

## Assets

| Slide | Asset | From | Licence |
|---|---|---|---|
| {k} | {icon, photo, font, video} | {site, author, or "made for this talk"} | {licence, purchase, or ?} |

## Passes

- {YYYY-MM-DD}: {slides merged, dropped, improved; the count before and after}
```

## Slide types

| Type | What it is | Use it when |
|---|---|---|
| `cover` | Title, name, role | Once. |
| `divider` | A huge word or phrase that opens a chapter | The talk turns. |
| `question` | A question to the room | Opening a chapter or the talk, or setting up an `answer`. |
| `answer` | The previous slide's question again, with its answer under it | The answer is a punchline: the room gets a moment alone with the question first. |
| `statement` | One claim, highlighted | The default. |
| `quote` | Someone else's exact words, with source | A borrowed voice says it better or carries authority the speaker lacks. |
| `data` | One chart or one number, with source line | The number is the point. |
| `build` | One slide revealed in steps | A list whose items arrive one by one. |
| `wall` | A slide filled with items, to be seen and not read | The point is "how many", "how messy". |
| `table` | Two columns: objection and answer, before and after | The room is already arguing with you. |
| `named` | A name for an idea, with one line defining it | You will refer to the idea again. |
| `slogan` | A short line to remember, sometimes said together | A chapter or the talk closes. |
| `demo` | A screen, code or live step | Showing beats telling. Name the fallback in `STAGE.md`. |
| `end` | The speaker's name and where the slides are | Once, last. It stays up while the speaker packs and people come to talk. If the talk ends in a question to the room, that slide stays up for the conversation and `end` follows it. |

Marks after the type: `by heart` (the slide where the memorised opening or closing in `STAGE.md` begins), `checkpoint` (its clock time lives in `STAGE.md`, so the two files cannot disagree), `free-to-go`, `last exit → {slide}`, `heart` (the conversation `FLOW.md` protects), `illustrative`. A mark the speaker has not confirmed is followed by `(proposed)`.

## Rules

- **One statement per slide, as a sentence that claims something.** The room reads a slide in seconds and goes back to the speaker. "Performance" gives them nothing to hold; "We felt 20% faster and were 19% slower" does. Aim for fifteen words or fewer. A slide that carries two claims becomes two slides.
- **Highlight what must survive.** At most three words or phrases. Test: read only the highlighted words; if the point is still there, they are the right ones. Highlighting more makes none of them stand out.
- **Support is optional and small.** Up to three lines. If it needs more, it is a second slide or it belongs to the speaker's mouth.
- **No bullet lists.** A list is a `build`, a `wall` or a `table`. Bullets ask the room to read ahead while the speaker is still on the first one.
- **No agenda or contents slide.** It tells the room a document is coming. The speaker may say in a sentence where the talk is going; the slides do not list it. Write each slide so that it raises the question the next one answers.
- **A punchline takes two slides:** a `question` alone, then an `answer`. On one slide the room reads the answer before the speaker reaches it.
- **A visual is a metaphor for the statement, or it is left out.** One per slide, in the identity's image language. Describe it in words; do not name a stock photo you have not seen. Test: would the slide say less without it?
- **Motion has a job or is left out.** Name in *Identity* the one or two transitions the deck uses and what each is for (a build, a before-and-after). Movement the statement does not need tires the room.
- **Every chapter is visible,** by colour, divider or corner label, so someone who drifted off can find their place. That label is the only thing allowed to repeat across slides.
- **No chrome.** No shared header, footer, logo, page number, confidentiality line or company name; they make a talk look like documentation. Slide numbers exist in this file and in the tool, not on the slides.
- **No "about me" slide.** Name and role sit on the cover, name and the deck's address on the end slide. The speaker's story, when it is the spine, arrives as content.
- **Claims keep their origin.** A number, a quote or a named incident carries its `FACTS.md` ID as `[F0xx]`; the grade is not repeated, it shows in the wording. A quote slide carries person, work and date, and a link as a QR code the room can scan. Where an ID or a source is missing, write `Source: ?` and tell the speaker; never supply one from memory. The speaker's own account of what they did or think needs no source line.
- **A paraphrase is not a quote.** Words whose origin cannot be found become a `statement` in the speaker's voice, or are left out.
- **`Tag` says what kind of thing the room is looking at.** The speaker's own experience is tagged ("from our team, 2026 Q3"), so the room can tell lived evidence from quoted research. An invented slide is tagged *illustrative*; when it mixes real facts with invented detail, the tag names the invented parts.
- **Every asset has an origin and a licence** in the *Assets* table before the deck is shared. Unknown is written `?` and reported; it is replaced or cleared before the deck goes online.
- **The reveal is kept.** If the content saves its thesis for the closing, no earlier slide states it, and neither does the cover.
- **Order follows the content source.** Chapters map to `FLOW.md` sections, and the slides its *Slide* blocks planned keep their place among the new ones. If the storyboard shows that the order is wrong, say so and change `FLOW.md` first.
- **`Spoken` is a reminder, not a script.** What is said lives in `FLOW.md`. Add the line only where a bare slide would leave the speaker blank, or to hold the word that leads into the next slide once rehearsal has found it.
- **`free-to-go` marks an elastic slide:** one the speaker can talk on for minutes or pass in two sentences. One or two, toward the middle and the end. They are the only slides that may carry more text than the rules above allow, because the speaker picks from it on the day. Never the `heart` slide, never the closing.
- **The ending is designed:** the closing statement or slogan, then, if it fits, a question handed back to the room, then `end`. The thesis slide from `FLOW.md` is one of these, not an extra.
- **Count slides from the clock and the format, and agree the count before writing.** Where the speaker talks, start near one slide per minute of talking (any type; a build counts once) and let rehearsal correct it. A conversation or an exercise holds one slide for its whole length. A casual talk may want far fewer. If the content source planned a different number, show the speaker both. These numbers are a starting point of ours, not a rule from the source.
- **The first full pass may run long.** Build the whole storyboard before polishing any slide, over the slot if need be, and say by how much. Later passes merge, drop and improve; each gets a line under *Passes*.
- **Another form uses the same file.** For a mind map, each `###` is a branch opened on screen; for a text editor, what is typed and in what order; for no slides, the sections and the one sentence each must land. The marks and the rules on claims still apply.
- **Set the screen first.** The ratio and resolution of the venue's screen come from the organiser. Until they answer, write `16:9 assumed`.
