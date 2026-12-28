# Endless genuine changes can preserve the answer forever without giving it

Use exactly the [signed questions and seven labeled inputs](../Unique.md). The finest report m has six answers, with C and G sharing an answer. For the first question, preservation of all reports forces 24. Now alternate

    24, 256, 24, 256, ...

**Every** answer sequence is legal for **every** source. Each step changes the forced charges of every surviving candidate. The record never excludes anyone. At every finite prefix the original six-way report is still guaranteed obtainable in at most four further questions once the first reply is in hand. Even an infinite reply string is compatible with all seven sources. No waiting, no repeated identical consecutive question, no fortuitous choice of replies.

[loop.py](loop.py) computes the entire closed set after the first reply, including signs. From here `PYTHONPATH=.. python3 -B loop.py`, Python 3.12.14, exit 0. Eight banks, 16 transitions between them, two incoming from the start. The script rechecks solvability and both replies per bank with signed updates. From each of the eight there are exactly two questions increasing the common dimension and preserving m for both replies. Across banks the pairs are (8,16), (40,48), (16,272), (48,304). Either would allow the decision to proceed. Nothing in preservation obliges a switch.

## General result

Fix n wires, the full nonzero singular menu, a bank of original labels with their current signed states and a report of the original label attainable with certainty. Say it is settled when it is constant on the survivors. Let K contain the charges forced with the same sign across the bank, and let d be its dimension. Use [the transport lemma](../Families.md).

* A question inside K does nothing on the only possible reply.
* A question other to some k in K is free for every source. Each reply transports the entire labeled family by an invertible change of coordinates. In particular d, all guaranteed reports and the set of labels survive. Each support changes since it loses k and gains the question.
* Any remaining question increases d by at least one on every possible reply. It may destroy the report, so one still has to check preservation.

This exhausts the menu. The bound d ≤ n holds by total singularity. At d = n all current states coincide, so any still attainable report is settled. Thus on **any** infinite play there are at most n − d(initial) increases, after which every step is an identity or a change of coordinates. No policy or probability enters this bound.

**A safe increase always exists for an unsettled attainable report.** Take a shortest worst-case successful tree. Its first question must work on all attainable replies. In either of the first two cases one possible child tree pulls back to a shorter successful tree at the root, a contradiction. This proves existence and justifies the recursion in loop.py. For a finest attainable report, preserving that report preserves every original guaranteed report. The argument does not assume every bank has such a finest report.

**An endless escape always exists when d > 0.** Choose nonzero k in K and a singular c with B(c,k)=1. Such c exists since the singular coordinate vectors span the carrier and B is nondegenerate. Ask c, then k, repeatedly. The previous question is always common, so the second case applies at every step. This proves the seven-source loop independently of computing the closure. From d = 0 the first question necessarily increases d. Whenever a safe first question has even one unresolved branch, perpetual genuine changes on that branch defeat a universal guarantee of settlement.

**Exactly what extra condition would suffice?** Among plays preserving the requested report, require that from each unsettled prefix a later step increases d, counting the very next step as eligible. This excludes stopping there too. It is necessary because the other two types cannot eliminate labels. It is sufficient because there can be at most n − d(initial) increases. For the seven inputs that budget is five, with four left after the first question. It bounds increases, not elapsed steps. There is no bound on the delay from preservation alone. The condition is an explicit characterization of progress in this model, with no claim that Obelisk imposes it.
