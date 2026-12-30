**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`711e3315…`). It was written at Billy's "Force the weight". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisHeavy.lean` (the report's `Heavy.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). `body`, `falls_alike` and `both_ways` are one line each, as the report says.
- `.obl`: `checks/ellis/obl/fiftyfirst/` holds `W1_all_alike.obl` and its generator `gen_w1.sh`, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 7 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/kept.lean` (read first) was run here with 20,000 tries: 5,954 turns; lines 8 all along; start items in the meanings between 9 and 45; acts 5,954. As the report says.
- Notes from the framework session: (1) `place_no_thing` needs the place to be other to some thing. A place that is silent to every thing is free by `silent_free`, and weighs nothing by the ground of the cut. So the three options of section 3 have a fourth: a place is a thing silent to all. Then places need not be a new kind. (2) Section 9 says that things other to each other "cannot act at the same beat" (step 24). Step 24 says that their turns do not commute (`Dynamics.lean`); that they then may not turn at one beat is the reading of the line "Forced: nothing goes further than one link at a beat" (under step 156), which adds that no one supplies the order.

# How much does a made thing weigh?

Agent-written, Dec 30, 2026. Fifty-first run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `PRICE.md`: in the added formulation a thing counts by the length of its line. But how much does each thing count? In `FALL.md` that was a choice.

**This is about that formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to keep it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **All things weigh the same.** That is forced, for all that can be turned. [Lean: `all_alike`; .obl: W1]
2. **So a body weighs the count of its lines.** [Lean: `body`] Matter is no free number for each thing. Only the count is in the start.
3. **A place is no thing.** A place weighs nothing, and a thing weighs. [Lean: `place_no_thing`] **So `PRICE.md` was wrong in one line:** places are not just the items of the start. They are a kind of their own, and must be supplied. The price is five things, and not four.
4. **All bodies fall alike,** and what one does to another, the other does to it. [Lean: `falls_alike`, `both_ways`]
5. **In nature a count of lines is not enough.** A bound body weighs a little less than its parts. A count cannot do that, if each line acts as often as when it is free.

---

## 1. Why all weigh the same

Two things are used, and both are there already.

- **The weight reads the meaning, and not how a thing was made.** That is decision 4. So the count of acts in a derivation is no weight. (`CONTENT.md`: no reading of the meaning gives it.)
- **Matter keeps its amount.** That follows from the one store, for weak pulls (`PRICE.md`). An act of x on y leaves x as it is. So the weight of y must be the same before and after.

Now let x and y be other. Then y turned by x reads as x and y together. And x turned by y reads as x and y together as well. It is the same thing. So x and y weigh the same. [Lean: `pair_alike`]

And for any two things that are not silent to everything there is a third that is other to both. So all weigh the same. [Lean: `all_alike`] If only what is there may turn, it holds as well, wherever a way of others joins the two. [Lean: `standing_alike`]

One can see it in a row a, b, c, d: by turns b goes over into a, and a into d. [.obl: W1] Nothing that is kept can tell them apart.

The test: a row of 8 things that turn each other by chance, 5,954 turns. [Program]

| What might be the weight, for all 8 together | At first | Then |
|---|---|---|
| **The count of lines** | 8 | **8, always** |
| The count of start items in the meanings | 8 | anywhere from 9 to 45 |
| The count of acts in the lines | 0 | 5,954, and growing |

## 2. What is silent to everything

Such a thing is never turned. So nothing ties its weight to that of the others: it is free. [Lean: `silent_free`; .obl: W1 has one]

But the cut has a ground of its own: what changes no reading costs nothing. A thing that is silent to everything changes no reading. By that ground it weighs nothing. [Mine]

(Nature has about 5.4 times as much matter that nobody sees as matter that is seen. If silent things did weigh, they would be of that kind. The ground of the cut speaks against it, and I do not claim it.)

## 3. A place is no thing

`EMPTY.md` found that a new place in an empty cell must cost nothing. Now let such a place be a thing like the others, and other to one of them. Then it weighs what they all weigh. So nothing would weigh anything. [Lean: `place_no_thing`]

So one of three must go:

- that a cut costs nothing. But then length × gap has no ground;
- that matter keeps its amount. But that follows from the one store;
- **that a place is a thing.**

The third is the cheapest. A place carries lengths, nothing turns it, and it weighs nothing. A thing is at a place, is turned, and weighs. `FALL.md` had called places "a new kind of thing" already. `PRICE.md` took that back, and should not have.

## 4. Matter that pulls

What is even all round does nothing (`FALL.md`). So what pulls is more lines at a place than on the mean. That was the nearest choice in `FALL.md`. **Now it is forced,** but for the unit.

One number stands for three things: how much a body pulls, how much it is pulled, and how hard it is to move. For the store of a body is its weight times the length of its line. The weight drops out of the way that it takes. [Lean: `falls_alike`] And the store of two bodies together has the product of both weights. [Lean: `both_ways`]

## 5. Beside nature

- **All fall alike:** fits. Titanium and platinum fall alike to about 3 parts in 10¹⁵ (MICROSCOPE, 2022).
- **Pulling and being pulled:** fits. Aluminium and iron show no difference to 4 parts in 10¹⁴ (V. V. Singh and others, by laser to the moon, 2022).
- **Things that weigh differently:** no test. A proton weighs 1,836.15 times as much as an electron. By a count both would be bodies of many lines.
- **A bound body: does not fit.** A proton and a neutron, bound to each other, weigh 0.12 percent less than apart. The core of helium weighs 0.75 percent less than its parts. A count of lines gives no difference at all. [Numbers from general knowledge]

## 6. Beside Ellis

In the law that Ellis and others argue for (2011, see `EMPTY.md`), what stands in the rule for growing space is only the "inertial mass density". What pulls comes out of it. So there too one number does both. For him pressure pulls as well. Here that would be things that move, whose lines are slanted (`TICK.md`). It is not worked out.

## 7. What it costs now

| | |
|---|---|
| **Places that stay, and are no things** | **supplied. Back on the list** |
| Lengths, one store, news that is never less than nothing, things that go by the lengths | supplied (`PRICE.md`) |
| How much each thing weighs | **off the list:** all alike |
| How many things, and where | the start |

## 8. What is not shown

- That matter keeps its amount where pulls are strong. There section 1 has no ground yet.
- How a thing comes to be at a place, and goes from one place to another.
- What a silent thing weighs, but by the ground of the cut.

## 9. The next reduction

By line 4 of the price a thing counts by its acts. But things that are other to each other cannot act at the same beat (step 24 of the chain; I have it from the Pusey session, and have not checked it here). So in a body whose parts are other to each other, the parts must take turns. **So the question to force is: does a bound body act less often than its parts would, and so weigh less?** That is where section 5 fails.

## 10. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Heavy.lean`: 9 theorems. No gaps in the proofs, only standard axioms. `body`, `falls_alike` and `both_ways` are one line each: what they say lies in what they are given.
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `kept.lean`: 20,000 tries, of which 5,954 were turns.
- Papers, read in part: P. Touboul and others, "MICROSCOPE mission: final results of the test of the equivalence principle" (2022), arXiv:2209.15487: (−1.5 ± 2.3 ± 1.5) × 10⁻¹⁵. V. V. Singh, J. Müller, L. Biskupek, E. Hackmann and C. Lämmerzahl, "Equivalence of active and passive gravitational mass tested with lunar laser ranging" (2022), arXiv:2212.09407: 3.9 × 10⁻¹⁴. G. F. R. Ellis and others (2011), arXiv:1008.1196. Planck Collaboration (2018), arXiv:1807.06209, for the matter that nobody sees.

| File | Holds |
|---|---|
| `Heavy.lean` | Sections 1 to 4 |
| `W1_all_alike.obl` | By turns every thing goes over into every other; a silent one stays |
| `kept.lean` | The program for section 1 |
| `gen.sh` | Writes W1 |
