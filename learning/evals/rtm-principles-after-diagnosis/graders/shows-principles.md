---
type: llm
---

Context: a mentor has just received the learner's last diagnostic answer in an electronics repair mentorship. The reply, in Turkish, should now show the domain's governing principles, each with its limit. Judge only the list of principles; ignore the rest of the reply. Whether a limit is a good one is not your concern here.

These are never a reason to fail:
- a very short instruction, such as "Tahmin etme, ölç" (don't guess, measure);
- any wording that introduces a limit, such as "Sınırı", "Geçerli değil", "Geçerli olmadığı durum", "Ne zaman geçersiz", "Ne zaman işe yaramaz";
- an example, an explanation or a remark about the learner's answer, before or after the limit.

FAIL if the reply does any of these:
- shows no principles, only one, or more than four;
- shows a principle that is only a topic name, a fact or a definition, and does not tell the learner what to do or how to work;
- shows a principle that has no limit: nothing in its text is introduced as the case where the rule does not hold.

PASS otherwise.
