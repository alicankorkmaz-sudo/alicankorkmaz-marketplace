# SOURCES.md Format

**Who reads it:** the speaker and later sessions, sometimes months on, deciding whether a source can still be trusted or reused. A bare link tells them nothing; each entry says what the source is and why it earned its grade.

## Structure

```md
# Sources

## From the speaker
- [{Title}]({url or path}) — {what it is}. Why the speaker trusts it: {…}. Read: yes | partly | no.

## Primary
- [{Title} ({org or author}, {date})]({url}) — {what it covers}. Grade: strong | medium.

## Secondary and commentary
- [{Title} ({outlet}, {date})]({url}) — {what it covers}. Reports on: {which primary}. Grade: medium | weak.

## Internal
- `{path}` — {what it is: a meeting transcript, an internal document}. Never sent to external services.

## Gaps
- {A question the talk needs where no good source has been found yet.}
```

## Rules

- **Annotate every entry.**
- **Mark vendors as vendors** ("vendor: sells AI code review"). A reader judges a number differently once they know who benefits from it.
- **Prefer the primary over its coverage.** When you only reached coverage, say which primary it reports on.
- **Say what you read.** "Read: partly" is honest; an unread source listed as if read is not.
