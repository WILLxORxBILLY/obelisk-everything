<!-- Source capture. Claude's reply on the number-free reduction and its break tests, as pasted by the owner into Antigravity conversation b7f4605b (step 394, 2026-12-09T09:04:50Z). The chat itself is a claude.ai conversation with no repository; this paste is the only copy on this machine. Verbatim below the line, including the owner's own words before or after the pasted text. -->

---

The reduction survives. Most of the floor rebuilds with no number, but six things break or need one more assumption, and the list of five is short by two or three items.

I tested before building, as you asked. NumberFree_BreakTests.lean holds 19 results, checked by the pinned kernel in my workspace. Sixteen use no axiom at all. Nat appears once, as an infinite index set inside a counterexample. I have not written the rebuild.

What holds, with no number
Ledger. Slack is a trap. An arrived obligation never disappears. A constraint is either old or freshly arrived. One obligation cannot move forever.
Your fix to my lock rule is right. A unit that is right from the start earns constraint at once, and nothing else is lost.
Three motions. Settle, circulate and escape come from reachability and an agreement test alone. They exclude each other from a disagreeing start. "Disagreement cannot go on forever" gives settling, with no score.
Apex. On any marked order, the apex is the only cone point in neither field.
Potentials. In any group, a potential exists exactly when detours agree, and defects paste.
What breaks
Mismatch buys nothing. Your graph has no arrow from mismatch or flux to constraint. So the v1 theorem "mismatch in one sector pays for constraint in another through a coupling" has no counterpart. The ledger also cannot say that a repair worked; a repair shows only as later passes. My position: accept this, and let a coupling be one obligation that two sectors share.
Termination needs finiteness. With infinitely many open obligations, a run with no fresh arrival goes on forever (witness in the file). My position: obligations arrive one at a time, so the ledger is a list, and a list cannot move forever. That is checked too.
"Transitions have no way back" is false for a unit's inner state. A circulating unit returns. Only ledger statuses are one-way. So "next" is a step that may loop, and the one-way street is a step that cannot.
The two fields cover everything only for a chain. If levels fork, a pair can lie in neither field and not be the apex (witness). Also, the marked level does not have to be the lowest.
The 2×2 charge fails with torsion. In the two-element group, the alternating table has trivial totals and trivial charge (witness). The honest statement is: trivial totals do not force a trivial table.
A shared shift changes a defect's value when the group does not commute. Only "the defect is trivial" survives. I checked this by hand, not in Lean.

Step bounds are also gone. "Within so many ticks" becomes "eventually". That loss is by design.

What the list of five is missing
A yes-or-no test of sameness. The apex proof, the settle proof and any verdict on a probe all need it.
Ways back. The potential theorem needs inverses, and composition does not supply them. Either a group is a sixth given, which is a number line under another name, or the mirror supplies them: the interior partner of an exterior step is its way back. I prefer the mirror, because it adds nothing and joins the loop block to the two fields. I have not tested it.
What an obligation is about. Constraint records past passes. If a unit rewrites its own law, the ledger does not notice. This is by reasoning, not checked.
Can the whole floor be rebuilt?
Yes: units, composition, ledger, motions, cone.
Yes, with a condition: the loop block, given a group or the mirror reading.
Lost on purpose: the transfer theorem, step bounds, the signed whole-number defect.

Next I will write the number-free core on the repaired list, starting with the mirror reading of ways back, because it is the only untested piece.

NumberFree BreakTests
LEAN 

Alright, I should fold you in on this other chat. These are the fundamentals I’m angling towards:

https://share.gemini.google/7GIVWS1bzuhr

Choosing a way to open a shared Gemini link.

I'll open the shared chat and read it.

Gemini - direct access to Google AI
gemini.google.com

I read the whole shared chat, all five of your turns and all five replies. Your own turns give five fundamentals. I keep them apart from Gemini's elaborations, which I treat as candidates until tested.

Your fundamentals, as I take them
Start at the bottom: no measure, only connection and substitution.
Lean and Rust.
No clock, no version, no history. The next step and the merge are one act.
Four states in two opposed pairs: is and is not; is both and is neither.
Two symmetric fields, with the boundary treated as a fusion boundary (2 or 3), in the SymTFT manner.
What I tested

FourState_Tests.lean has nine results, checked by the pinned kernel in my workspace.

The four states are already in the order of levels. Give a pair of levels two rails: "first is at most second" and "second is at most first". Then:
one rail only is the exterior, the other rail only is the interior;
both rails is exactly the interface;
neither rail is the forked pair.
The mirror is exactly the flip of is and is not. It fixes "both" and "neither", as your ontology requires.
My break number 4 last turn was wrong as a break. The forked pair in neither field is your fourth state.
The merge cannot count. Merging a thing with itself gives the same thing. This agrees with you that numbers were scaffolding.
"Both" is the top of the merge order. That is a one-way street with a sink.
Gemini's Lean block does not compile as written. One of its two theorems fails in 4.36. The statement is true; a one-line repair fixes it, and the file marks the repair.
How your fundamentals land on the floor
One cell, three places. The four-state cell fits pairs of levels (tested). I also read it onto the two directions of a boundary and onto a verdict on an obligation. Those two readings are untested.
It may replace my missing primitive. I said the floor needs a yes-or-no test of sameness. Four states do the job with less: undecided is "neither", conflict is "both". Untested.
Step equals merge fits the number-free ledger. Statuses only go up, and order of arrival does not matter.
The floor already has both of Gemini's regimes. The ledger only grows. Units are owned and never cloned, which is "two stay two".
Two fields are the exterior and the interior. The interface is where both are present. That follows from order alone.
Where it does not line up yet
Two different fours. The ledger has five states for an obligation: not arrived, mismatch, flux, constraint, slack. Your ontology has four. Flux is the odd one.
The tops differ. In the ledger the top is "spent". In your ontology the top is "both", which is live tension. Mismatch looks like "both", not like "is not".
Merge is defined on cells, not on units. Two units never merge on the floor.
Most of Gemini's SymTFT turn is analogy. "Lean is the topological boundary, Rust is the dynamical boundary" and "non-invertible fusion is the merge" are not results. I did not check its physics citations or its table of 2 against 3. Its Lean sketch also brings numbers back as port names.
My position on fusion 2 or 3

The floor's fields are regions of pairs, not loops. That points to 2. My confidence is low, because nothing on the floor tests it.

Next I will rebuild the number-free core with the four-state cell as its single cell, and test the two untested readings first.

FourState Tests
LEAN 

https://share.gemini.google/pz7yPymyOkmd

haha wow. it still thinks i'm talking about a lattice grid but damn.... look at the things it reasoned to primitively and compare those to the v6 latest work
