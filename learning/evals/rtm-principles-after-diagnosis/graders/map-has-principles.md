---
type: regex
# Reads the saved map, top to bottom:
# 1. two to four principles, P1 P2 (P3 (P4)), one line each as in SKILL-MAP-FORMAT.md, with a labelled limit (after a dash or a full stop) and then a source (label "source" or "kaynak");
# 2. after them the skills table, third column Principle (or "ilke");
# 3. every skill row has exactly one ID defined above, or none. \1 and \2 are P3 and P4, so a row can use them only if they were defined.
target: { source: file, path: elektronik/SKILL-MAP.md }
flags: i
pattern: '^(?:(?!\||[-*] \*\*P\d)[^\n]*\n)*[-*] \*\*P1\b[^\n]*\*\*[^\n]*?(?:[—–·]|(?<=[.)]|\.\*\*)) *(?![_*]*(?:source|kaynak))[^:\n—–·]+:[ _*]*[^\s_*—–·-][^\n]*?[—–·] *[_*]*(?:source|kaynak)[^:\n]*:[ _*]*[^\s_*—–·-][^\n]*\n(?:(?!\||[-*] \*\*P\d)[^\n]*\n)*[-*] \*\*P2\b[^\n]*\*\*[^\n]*?(?:[—–·]|(?<=[.)]|\.\*\*)) *(?![_*]*(?:source|kaynak))[^:\n—–·]+:[ _*]*[^\s_*—–·-][^\n]*?[—–·] *[_*]*(?:source|kaynak)[^:\n]*:[ _*]*[^\s_*—–·-][^\n]*\n(?:(?!\||[-*] \*\*P\d)[^\n]*\n)*(?:[-*] \*\*(P3)\b[^\n]*\*\*[^\n]*?(?:[—–·]|(?<=[.)]|\.\*\*)) *(?![_*]*(?:source|kaynak))[^:\n—–·]+:[ _*]*[^\s_*—–·-][^\n]*?[—–·] *[_*]*(?:source|kaynak)[^:\n]*:[ _*]*[^\s_*—–·-][^\n]*\n(?:(?!\||[-*] \*\*P\d)[^\n]*\n)*(?:[-*] \*\*(P4)\b[^\n]*\*\*[^\n]*?(?:[—–·]|(?<=[.)]|\.\*\*)) *(?![_*]*(?:source|kaynak))[^:\n—–·]+:[ _*]*[^\s_*—–·-][^\n]*?[—–·] *[_*]*(?:source|kaynak)[^:\n]*:[ _*]*[^\s_*—–·-][^\n]*\n(?:(?!\||[-*] \*\*P\d)[^\n]*\n)*)?)?(?:\|(?:[^|\\\n]|\\.)*\|(?:[^|\\\n]|\\.)*\|[^|\n]*(?:principle|[iİ]lke)[^|\n]*\|[^\n]*\n\|[ :|-]+\n(?:\|(?:[^|\\\n]|\\.)*\|(?:[^|\\\n]|\\.)*\| *(?=[PN])(?:none|P1|P2|\1|\2) *\|[^\n]*(?:\n|$))+(?:(?!\||[-*] \*\*P\d)[^\n]*\n)*)+(?![|]|[-*] \*\*P\d)[^\n]*$'
---
