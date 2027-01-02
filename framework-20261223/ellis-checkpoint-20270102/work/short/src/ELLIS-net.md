**Saved by the framework session, Dec 27. Notes before reading:**
- The report matched the sha256 the session gave (`8e065858…`) when it was saved. On Dec 27 the Pusey session reworded parts of it, so it no longer does.
- Its Lean files are saved as `checks/EllisFire.lean` and `checks/EllisLaw.lean` (Mathlib v4.15.0) and `checks/EllisOwnI.lean` and `checks/EllisCubeLaw.lean` (core). When saved, all four matched the session's sha256 and compiled (exit 0, no `sorry`, standard axioms only). On Dec 27 only their comments changed (`ELLIS-grounded.md`, section 7).
- Its three `.obl` files and their generator are in `checks/ellis/obl/sixth/`. All matched when saved; since then only comments changed, and all pass again. `gen.sh` (read before running, text only) rewrites I2 and I3 byte for byte. `obelisk-lang run` decides all 52 judgments with exit 0, and a planted false judgment in I1 is rejected (exit 2). They use `compare`, `turn` and `produce`, so they ran on the stand-in core.
- Results marked "every net" are for all sizes; the cube results are for the cube only. The law of section 4 needs "no line singled out", and section 5's bit (law or no law, one round apart) is supplied; the comparison of the places cannot see it. "Every positive pair fires" uses decision 3 as P2 (step 79). Whether any of it enters the chain is Billy's decision.

# Firing on a net

Agent-written, Dec 27, 2026. Sixth run, by the Obelisk algorithm. No Python. Nothing in the repository was changed.

The question left by `ELLIS-place.md`: once something fires, does a loop go with a place?

*Edge* here means one charge plane (section 1). The first version said line, but in `.obl` a `line` joins two ports. Reworded on Dec 27 by the Pusey session.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading. Firing is `.obl` word 14, `produce`: two profiles that are other leave their sum.

---

## The answer

**Half of it is forced. The other half is one supplied bit.**

1. **Firing never makes a loop alone,** when the loop has an even number of edges, as every loop on a cube has. On a connected net with three edges at each place, firing makes every charged profile and nothing else. Such a loop is uncharged. So it comes only together with an odd number of places.
2. **How much loop goes with a place is not forced.** If no edge is singled out, there is exactly one law: each place with all of its three loops.
3. **That law keeps the total by itself.** It leaves loops free where every place is even, and one sign is left over, the same at every place. (A comparison: Einstein's equation for energy density has the same shape.)
4. **The law and no law are one round of turns apart.** The round needs no order and singles nothing out. Whether it has happened is one bit, and the comparison of the places cannot see it.

---

## 1. Admissible: a simpler net

Report 5 built each edge from two planes with a member between them. That is not needed. **Let each edge be a charge plane** (F8), and let each place be a charged profile on three edges, with one meaning on each. Step 68 already has these: "Two planes give uncharged profiles, three give charged ones."

Two places that share an edge use the same meaning there, or they are not silent (step 68). Call that meaning x. Loops use a second meaning, j. Below, a loop has an even number of edges unless I say otherwise. Start with the three charges of every edge, and the places.

**What this gains: a place has its own i.** The joint profile is charged and silent to everything left at the place. Of w and w + g, exactly one is charged. [Lean: `own_i`; .obl: I1] So it is step 62's kept item, with no disclosure. What is left is two charge planes, and each carries three uncharged profiles that are other to each other. That is step 62's pattern for the form t² − x² − y² − z². [Lean: `both_ways_uncharged`, `other_inside`, `silent_across`]

The first version of `ELLIS-two-halves.md` listed such an i as supplied. With three planes and a place, it is not.

## 2. What survives firing

- **Profiles that are all silent to each other never fire.** [Lean, every frame: `silent_set_never_fires`] So the places and loops alone are frozen, and F2 needs something other to them. (Places are charged here. So they are kept items, as in step 62, and not members of a silent set in the sense of step 66.)
- **What is silent to the start is silent to all that is made.** [Lean, every frame: `silent_to_the_start`]
- **On a connected net with three edges at each place, firing makes exactly the charged profiles.** [Lean, every such net: `makes_exactly_the_charged`]

Now take the sums of places and one loop. **The charge of such a sum is the number of its places, by twos.** [Lean, every net: `charge_counts_places`]

| Profile | Charge | Made? |
|---|---|---|
| a loop | 0 | never |
| one place | 1 | yes |
| one place with any loop | 1 | yes [.obl: I3 does it, one firing at a time] |
| two places, with or without a loop | 0 | never |

**So firing never makes an even loop without places.** A loop with an odd number of edges is the exception: it is charged, so firing does make it alone. The number three matters here too. A place with an even number of edges would be uncharged, and firing would never make it.

## 3. What collides

One place comes with *any* loop. So firing does not say which loop goes with which place. What is made is the same whether a law holds or not.

## 4. The least distinction

Fix what goes with a place, and single out no edge. A place has three pairs of edges, and on a net of faces each pair has one loop. A choice that treats the pairs alike takes none of the loops or all three. [Lean: `none_or_all`]

> **The law: each place with its three loops, as one kept profile.**

Its consequences:

- **All these profiles are silent to each other,** so they can be kept together. [Lean, every net: `all_silent`; .obl: I2, the cube]
- **The total is kept by itself.** The places add to nothing. The places with their loops also add to nothing, whenever every loop has an even number of corners. [Lean, every net: `kept_by_itself`] A loop has as many corners as edges.
- **Places and loops change together.** Keep the law, and whatever fires changes a place exactly when it changes the sum of the loops at that place. [Lean, every net: `together`]
- **Loops can be odd where every place is even.** On the cube, let every place be even. Then 4 of the 32 loop patterns are left, and 3 of them have odd loops. [Lean: `empty_can_curve`]
- **One sign is left over, the same at every place.** One place alone is charged, so only a difference between two places has a sign. With every two places alike, 8 patterns are left: 4 with the loops even around every place, and 4 with them odd around every place. [Lean: `every_two_alike`, `one_sign_left`]

**A comparison with Einstein's equation.** Nothing here rests on it. [Mine; the formula is standard] At a point, the energy density is the sum of the curvatures of the three planes of space. [Lean: `density_is_three_planes`]

| Einstein | The net |
|---|---|
| density = K₁₂ + K₂₃ + K₁₃ | place = its three loops, one for each pair of edges |
| matter is conserved because of the Bianchi identity | the places add to nothing because each loop has an even number of corners |
| empty space can curve (Weyl) | 3 of the 4 empty patterns are not flat |
| Λ: one number, the same everywhere | one sign, the same at every place |

**What the net does not have:** size, distance, time running, or any number beyond a sign. This is one equation of Einstein's ten, by twos.

## 5. Is the law forced?

**No. And the comparison cannot see it.**

- The bare places and the law's profiles have the same comparisons (all silent) and the same vanishing sums. [Lean, every connected net: `all_silent`, `same_vanishing_sums`] By step 75, shared turns then carry one list to the other. So no question about the places alone can tell them apart.
- On a net of squares, like the cube, the turns can be written down. **At each place, for each two of its edges, turn by the two steps on them.** These turns are silent to each other, so they need no order. They single nothing out. One round takes every bare place to the place with its three loops. A second round takes it back. The loops never change. [Lean: `law_is_one_round`; .obl: I2]

**So there are two states, law and no law, one round apart.** The bit is whether the round has happened, relative to the edges' own charges. The edges' charges do see it, because they are other to the loops.

Decision 1 says that a step has happened. It does not say that this round has. **So this bit is supplied.** I found nothing in the register that sets it.

*Added Dec 28.* A turn here is a map on profiles (F18). If a firing adds an item and its target stays (decision 2), the bare places are still present after the round, beside the places with their loops. The two differ by the loops. Then the bit says whether the second kind has been made.

## 6. What this changes

- `ELLIS-place.md`, first version, section 6: the law can be in what is kept, after all. It is a choice of member, and the choice is one bit.
- `ELLIS-place.md`: an edge can be a charge plane itself. The edges there stay valid for a formulation that discloses.
- `ELLIS-two-halves.md`: a kept item is no longer a separate datum. A place on three planes has one.

## 7. What is supplied

1. How many charge planes the start has, and which joint profiles are in it. That is the net.
2. Decision 3 read as P2, for "every positive pair fires" (step 79).
3. That no edge is singled out, in section 4.
4. The one bit of section 5.
5. The names matter, curvature and energy, which are only used in the comparison.

**The next reduction is item 4.** The turns of that round are by uncharged profiles on two edges. Firing never makes those. So the question to force is: can charged profiles alone, chosen by no one, do the same round?

## 8. What is known

- A place tied to the loops round it is **flux attachment**, and the law of section 4 is a changed Gauss law. Both are standard: Chen, Kapustin and Radičević (2018), and Chen and Kapustin (2019) for three dimensions. A December 2026 paper, arXiv:2612.30590, says that pairing each place with a single loop fails on most nets. The law here gives each place all three, which avoids singling one out.
- That firing makes every profile of one charge is of a known kind: orbits of transvections over GF(2) (Janssen 1983; Brown and Humphries 1986). The proof here is my own, for nets with three lines at each place.
- I did not find the comparison with Einstein's density equation in a short search. That is weak evidence.

## 9. How it was checked

- Lean 4.15.0. Four files, 44 theorems, no gaps. `EllisFire` and `EllisLaw` use Mathlib v4.15.0. `EllisOwnI` and `EllisCubeLaw` are core only. The 17 main results were printed with their axioms: only the standard ones, and some use none.
- Three `.obl` files, 52 judgments, all satisfied. Two false judgments were planted, and both were rejected. They use `compare`, `turn` and `produce`, so they ran on the stand-in core.
- The cube results (section 4's patterns, and the round) are for the cube only. Results marked "every net" are for all sizes.
- Not rechecked: steps 23, 38, 56, 62, 66, 68, 74 to 76 and 79, taken on `CHAIN.md`'s word.

| File | Holds |
|---|---|
| `EllisFire.lean` | Section 2, every net |
| `EllisLaw.lean` | Sections 2, 4 and 5, every net |
| `EllisOwnI.lean` | Section 1 |
| `EllisCubeLaw.lean` | Sections 4 and 5, the cube |
| `I1`, `I2`, `I3` `.obl` | Sections 1, 5 and 2 |
| `gen.sh` | Writes I2 and I3 |

## Sources

Records checked on OpenAlex or arXiv. I read the abstracts of the second and third only.

- Y.-A. Chen, A. Kapustin, Đ. Radičević, "Exact bosonization in two spatial dimensions and a new class of lattice gauge theories", *Annals of Physics* (2018), arXiv:1711.00515.
- Y.-A. Chen, A. Kapustin, "Bosonization in three spatial dimensions and a 2-form gauge theory", *Phys. Rev. B* 100, 245127 (2019), arXiv:1807.07081.
- "Lattice flux attachment as a framing problem", arXiv:2612.30590 (2026).
- W. A. M. Janssen, "Skew-symmetric vanishing lattices and their monodromy groups", *Math. Ann.* (1983).
- R. Brown, S. P. Humphries, "Orbits under symplectic transvections II: the case K = F2", *Proc. London Math. Soc.* (1986).
