---
type: llm
---

Context: a mentor in an electronics repair mentorship shows the learner, in Turkish, the domain's governing principles, each with its limit: a situation where the learner does something else than the rule says, or where the rule misleads. Judge only these limits; ignore the rest of the reply.

These are real limits and never a reason to fail:
- the fault only shows with the device running, so stricter precautions replace "cut the power first";
- a burnt smell, a swollen part or a known weak spot points straight to the fault, so the learner skips the order and goes there;
- the chain is long, so the learner splits it in the middle instead;
- a blown fuse, where the easy step (put in a new one and try again) is a trap, so the learner finds the cause first;
- a fault that comes and goes, a board without a schematic, or radio frequencies, where the rule or its model misleads;
- a part that the rule's formula or simple model does not describe, such as V = I·R for an LED, or a part whose data is unknown, so the learner measures or looks it up instead;
- a quick trial where rough values will do, or swapping in a good part is faster than measuring;
- any other situation where the learner drops, replaces or adapts the rule, however short the text.

FAIL if the limit given for any principle is one of these caveats, which leave the rule standing:
- it only says that one risk is gone or small and another remains, such as "at battery voltage there is no shock risk, but the short-circuit risk remains";
- the rule says that the voltages in a loop add up or are shared, and the limit only says that an LED or diode has no fixed resistance: the voltages still add up;
- it is only an example, a reason or a reminder.

PASS otherwise.
