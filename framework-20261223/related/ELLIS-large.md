**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`5fff1e0e…`). It was written at Billy's fifth "Force the start net".
- Lean: `checks/EllisLarge.lean` (the report's `Large.lean`; Mathlib v4.15.0) was rebuilt here by `checks/ellis/computed/build_large.sh` (read first) from `checks/EllisGrowth.lean` and `checks/ellis/computed/part2_large.lean` (the report's `part2.lean`). The result matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtyeighth/` holds `E1_closed_or_not.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/ring.lean` (read first) was run here with `lean --run` on the session's six argument sets: 16 cases, 0 against the bound, as reported.
- Notes from the framework session: `endless_is_never_seen` is "for each reader and depth there is a closed start that is large enough", not "one closed start serves every reader and depth": for a fixed finite start, readers at a late enough depth see that it closes (`closed_shows`). So if the run goes on through every depth, "larger than anybody has looked" at every depth is "no end" again; the removal from the supplied list holds for readers up to some depth. D7 allows an uncheckable model assumption if it is stated; it asks for justification, it does not forbid. Section 4 (bent) is by hand except `reads_growth`. Whether any of it enters the chain is Billy's decision.

# The start net in the large: closed, endless, bent?

Agent-written, Dec 30, 2026. Thirty-eighth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

Billy asked for the start net once more. What was still open about it stands in `SHAPE.md`: its shape in the large. Does the net close on itself, or does it run on for ever? Is it bent? And can anybody find out?

A **reader** here looks as far as L links, at depth n. L is any number, as large as one likes, but it is a number.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A reader has only a finite piece of the start:** the items within (L + 1) · 2ⁿ steps. If two starts agree there, everything within reach is the same in both: the things, their comparisons, the distances, and how each thing was made. [Lean, every start: `same_within_reach`, `same_comparisons`]
2. **That space has no end can never be seen.** A closed net that is large enough looks the same, whoever looks, and at whatever depth. [Lean, every number of dimensions: `endless_is_never_seen`; .obl: E1]
3. **That space is closed can be seen, if one waits.** In each round a reader sees twice as much of the start. In the end all start items are within three links of each other. [Lean: `closed_shows`]
4. **So "it has no end" comes off the list of what is supplied.** All that is needed is: the start is larger than anybody has looked.
5. **Whether it is bent** is a matter of the same kind. It can be seen within reach, and never beyond. Nature sees no bend so far.

**This is the last thing about the start net that was open, and it closes with a "cannot be known", and not with a choice.**

---

## 1. What a reader has

Let somebody at the place a look as far as L links, at depth n. By run 17, nothing that they find there was made from an item farther away than (L + 1) · 2ⁿ − 1 steps. So change the start beyond that as you like. Nothing within reach changes.

This holds for every kind of reader of these runs: one that compares, one that counts things or links, and one that reads how a thing was made. A thing within reach has the same derivation in both starts, with other names for the start items. [Lean: `re`]

So the start is not needed as a whole. **For a reader at depth n with reach L, a finite piece of it is enough, and the piece doubles in each round.**

## 2. Closed or endless

Take the net of k dimensions with no end, and the one that closes on itself after N steps in each direction. As long as

> N is at least 2 · (L + 1) · 2ⁿ,

nobody within reach can tell the two apart. [Lean: `endless_is_never_seen`] The program looked for the first N at which a closed net gives itself away, by counting things. In no case did it break this bound. [Program] For one direction and one round:

| Reach in links | Things within reach, endless net | A closed net shows itself below | The theorem says: safe from |
|---|---|---|---|
| 1 | 7 | 4 around | 8 |
| 2 | 15 | 8 | 12 |
| 3 | 23 | 12 | 16 |
| 7 | 55 | 28 | 32 |

**The two are not alike.** Let a reader wait. If the net is closed, and they can look four links far or more, there comes a round in which they see it: nothing of the start lies farther than three links. If it has no end, there never comes a round in which they can say so. A "yes, it is closed" can be found, and a "no" cannot. [Mine, from 2 and 3]

## 3. So nothing is supplied here

`LEAST.md` said that a lasting space needs "a start without an end". `SHAPE.md` had "no end, or very large". Now the grounding rule (D7): whatever is added "must justify its existence through construction, a specific operational requirement, or an additional model assumption".

- *Construction.* The register builds no endless start. "Finite rank" is "not implied by F1–F2" (F7), and neither is its opposite.
- *A requirement.* There is none that anybody could check. For every reader and every depth, a closed start that is large enough does the same.
- So "no end" would be a bare assumption, with nothing to show for it. **It goes. "It is closed" is not put in its place.** What stays is: larger than anybody has looked. [Mine]

What `LEAST.md` found about halving stands, and so does all that was proved for endless starts.

## 4. Bent or straight

What distances tell of a start is how it grows: how many items lie within r steps of a place. At depth n one reads this at r = L · 2ⁿ, up to three links at the edge. [Lean, every start: `reads_growth`]

- A straight net of three directions grows with the third power (`SHAPE.md`).
- A net that is bent like a sphere grows more slowly from some distance on. One that is bent the other way grows faster.
- At a fixed reach in links, a bend shows twice as strongly in each round, since the reader sees twice as far. So a net that still looks straight late must have been very straight at the start. Cosmologists know the same difficulty as the flatness problem. The likeness is one of form. [Mine]

And "exactly straight" can never be seen either, by point 1.

## 5. Beside nature, and beside Ellis

**Nature.** No sign that space is closed has been found: "To date, none of the tests outlined above have detected evidence of nontrivial topology." But many closed shapes are still possible (Akrami and others, 2024). As to a bend, Planck (2018) finds 0.001 ± 0.002, "consistent with a flat universe". That leans on a model of the universe.

**Ellis says the same as this run, and for this run's reason.** In his "Issues in the Philosophy of Cosmology" (2006):

> "We may assume space extends forever in Euclidean geometry and in many cosmological models, but we can never prove that any realised 3-space in the real universe continues in this way — it is an untestable concept".

And: "even if the entire universe were observable, proving it correct would still not be possible because by definition counting an infinite number of objects takes an infinite amount of time." He also has the other half. If the universe is small and closes on itself, "then we can see everything there is in the universe".

He argues from what observers can do. Here it is a theorem about nets. **This is the closest match with Ellis in these 38 runs.** It is a match about what can be known, and not about what there is. [Mine]

## 6. The start net, settled

| What is said of the start | Where it comes from |
|---|---|
| It hangs together | Nature (`REAL.md`, `ONE.md`) |
| It branches | Nature (`BRANCH.md`) |
| It grows with the third power, as far as anybody has looked | Nature, if a ruler reads a ratio of links (`SHAPE.md`, `RULER.md`) |
| It is larger than anybody has looked | Nature: no sign of closing |
| ~~It has no end~~ | **Off the list.** Cannot be seen, and nothing needs it |
| Its small details | Fade from the distances (`SHAPE.md`) |
| All that lies beyond reach | Cannot be known, and nothing depends on it |

The register forces none of these rows, and it takes every net. But now it is also clear what a choice of net could still change for a reader: only what lies within reach and is not small. [Mine]

## 7. The next reduction

Nothing is left to force about the start net by itself. What is open is what `SHIFT.md` left: **which count is time?**

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Large.lean`: 5 main theorems and their helping ones. No gaps, only standard axioms. The first part is copied from `Growth.lean`.
- `same_within_reach` and `reads_growth` hold for every start. `endless_is_never_seen` is for the plain nets of whole-number points, in every number of directions.
- One `.obl` file, 6 judgments, all satisfied: a row of twelve and a ring of twelve. A planted false judgment was rejected. It ran on the stand-in core.
- The program ran with one direction (1 to 3 rounds, reach up to 7 links) and with two (1 round, reach 2).
- Papers, read in part: G. F. R. Ellis, "Issues in the Philosophy of Cosmology" (2006), arXiv:astro-ph/0602280, sections 4.3, 9.2.5 and 9.3.2. Y. Akrami and others (COMPACT), "Promise of Future Searches for Cosmic Topology" (2024), arXiv:2210.11426. Planck Collaboration (2018), arXiv:1807.06209, abstract. The flatness problem is common knowledge, and I looked up no source for it.

| File | Holds |
|---|---|
| `Large.lean` | Sections 1, 2 and 4 |
| `build.sh`, `part2.lean` | Make `Large.lean` from `Growth.lean` |
| `E1_closed_or_not.obl` | A row and a ring look the same from inside |
| `ring.lean` | The attack on the bound |
| `gen.sh` | Writes E1 |
