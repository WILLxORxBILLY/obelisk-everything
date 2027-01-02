# Audit 38 of SOMEONE.md, Someone.lean, Bystander.lean

Dec 31, 2026 (UTC). Agent-written. Rebuilt with the current SameAndOther.lean: no `sorry`; `zz.py` and `five.py` give the counts in the text. `Audit38.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **The claim holds.** Round 35 takes line 1 as given and does not cover step 196. With two answers "someone" fails; each of the repairs works.
- **"Keep new to its own makers" is the right advice,** and now for a reason: "someone" with G o o = o asks more, not less.
- "Three answers or more" has to read "three or more *allowed*".

## The points

**(1) `Own` and `Alone`.** The two theorems differ, but nothing hangs on it. `someone_else` also holds if silent ones may make (`someone_else_loud`, with "no maker is preferred", which step 196 has). So both can use the same world.

**(2) `four`.** Fair. [x, y] is there because x is other to y; that is all the chain asks for a making. It is silent to both, so steps 184 and 188 exclude it by "not nothing, as x and y see it". That is just the demand which "someone" weakens. So it shows what the weakening costs.
Who notices? Only the made thing itself. So the plain fault is that a thing may count as its own witness.

**(3) "Not like the made thing".** Natural. By "meanings only" (decision 4) a thing that means the same as c is c once more. "Someone else" then has to mean: someone who does not mean the same. "Not c itself" is not enough once there is a copy: [d, d], with d = [c, c], is a second thing that means what c means.

**(4) Which is the smaller demand?** With two answers and the rest of step 196:
- "someone" and G o o = o together give "new to its own makers" (`quiet_gives_new`);
- "new to its own makers" does not give G o o = o: stone, paper, scissors has the one and not the other (`new_without_quiet`), and so has "unless both are" on x and y (`new_without_quiet_two_way`).
- And G o o = o buys more than line 1. With "someone" it also gives "what a is to b, b is to a", with no start pair asked (`quiet_both_ways`). So it decides between the two worlds of round 34 by itself.
So "new to its own makers" is strictly less.

**(5) Rounds 32, 33, 34.** No gap. All three ask "nothing is other to itself" of every thing, made ones too (`F.self`, `Obeys.self`, `Sides.self`). Round 35's table stands for them and for step 188. What can not be had together is step 196's gain (line 1 not put in) and round 35's gain ("someone" in place of the makers).

**(6) `nameless`.** Yes, it does more than it seems to. With three answers *allowed* it forces G o o = o at once, even if only two are ever given (`an_answer_never_given`). So an answer that nobody gives decides whether a thing can be other to itself, and it rules out stone, paper, scissors as well. With two answers "no names" says nothing. The proofs are right, but the reason is the word "allowed" and not that there is more to tell.

## Exact new wording
- **Line 6:** "**Round 35 does not cover it.** It takes "nothing is other to itself" as given, for made things too, as rounds 32 to 34 and step 188 do. There "someone" is enough. Here it is not."
- **Line 7, end:** "... The only one that notices it is the thing itself."
- **Line 8:** "**If three or more answers are allowed it holds,** even if only two are ever given: then "the ways have no names" already gives G o o = o."
- **Line 11:** "the one who notices is in the world of the makers alone, **and** does not mean the same as the made thing. By "meanings only", that is what "someone else" says. (Silent ones may make too [`someone_else_loud`].)"
- **Line 12:** ""new to its own makers", as step 196 has it. It asks less than "someone" with G o o = o, which gives it, and not the other way round [`quiet_gives_new`, `new_without_quiet`]. G o o = o also decides line 2 [`quiet_both_ways`]."
- **Line 14:** "So step 196 keeps "new to its own makers". Round 35 has to say that line 1 is given there."

The third way ("someone else") is not compared with the other two here.

## New, and not
- *New in the note:* that step 196 fails with "someone" for two answers, and the repairs.
- *Not new:* five things with a bystander (Maldacena session).
- *New here:* `someone_else_loud`, `quiet_gives_new`, `quiet_both_ways`, the two worlds against the converse, and the point on answers never given.
