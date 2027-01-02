# Which returns can the machine report?

[Replay](check.py) · [Receipts](check.log) · [Native loading](Load.obl) · [Native detector](Detector.obl) · [Source and sign conventions](../../routed/LIFT.md)

## 1. What is forced

On the original 304 oriented cases, let A and C be the two [Master II actions](../../routed/generated/lift.json), and let K perform A then C on the joint hit 11, identity elsewhere. We ask for equality to the starting **whole oriented case** at each command boundary, including the empty prefix. The question is current equality, not whether a return occurred sometime before. For a deterministic observer initialized from the starting case, then given only the ordered issued letters with no further data access, we obtain the following exact minima.

| Output | Minimum states | Binary resident realization |
|---|---:|---:|
| Exact equality bit at every cut, private | 24 | 5 |
| Exact bit on all safe words and a refusal symbol elsewhere, public | 16 | 4 with a public branch test |
| Exact bit permanently exposed at every cut with both sharp spectra retained | Impossible | Already fails on A |

Here safe means that a fresh orthogonal copy of that deterministic answer, in an otherwise ideal implementation, preserves the specified signed spectral tests for arbitrary inputs. All three claims assume one fixed requested word when comparing starts. Intermediate computation of the answer remains private. A state bound charges the entire observer, including persistent initialization information. A counter outside the observer would change the bound.

**The reduction.** A and C are involutions with ACAC=Z the fixed-point-free central sheet flip. Chronological words run left to right. Alternating reduction gives the dihedral group of order eight, with four rotations and four reflections. Write h,k for the two invariant hits, and i,j for the prepared Master II bits. F18 acts on the grade as the corresponding transvection. A toggles i by 1+k and increments orientation by j. C toggles j by k and increments orientation by i. Reflection stabilizers here mean stabilizers of oriented cases, not just grades.

| Start | Stabilizer generator | Number of starts |
|---|---|---:|
| 11 | trivial subgroup | 48 |
| 01 | A if j=0, ZA if j=1 | 32 each |
| 00 or 10 | C if i=0, ZC if i=1 | 96 each |

On 11 each letter changes the grade along one of two independent directions. A nonidentity rotation fixes nothing anywhere since its square or itself is Z. On 00 the grade is fixed but A changes the internal bit. This proves the table with multiplicities from the [native count](check.log). The two actions generate eight distinct transformations because 11 has trivial stabilizer.

**Lower bound and matching construction.** In ordinary left-action notation let g denote the transformation of the prefix. An extension taking the case back to its start must implement an element of H g⁻¹ where H is the starting stabilizer. Every element is tested by some continuation. Distinct cosets are distinguishable, even across different subgroups since a coset S recovers its subgroup as SS⁻¹. Thus the exact number of future answer rows is 8+4·4=24. Updating the coset by right multiplication by the next inverse is a permutation. The subgroup type identifies 11, so K acts there as A followed by C and elsewhere trivially. Adding K cannot merge the old distinctions or require others. This is finite residual-language minimization in the sense of Nerode, “Linear Automaton Transformations” (1958), applied to simultaneous initialized cases. The particular action, realization and leakage test are the additional calculations.

**Which outputs survive?** On nonjoint cases erase K from the word and on 11 replace it by AC. If the remaining number of A,C letters is even, each sector sees a rotation. Its answer is constant on that sector, true exactly for the identity rotation. The two sectors are invariant, so a discarded copy of this bit has no effect on the sharp tests. If odd, the nonjoint word is one of the four reflections. Each fixes some oriented starts and fails to fix their neighbours under the opposite generator, which conjugates that reflection by a factor Z. The bit agrees across the two opposite sheets, so this splits a genuine matrix entry on the negative sector. Two superpositions on that edge with opposite suitable relative phases have different ideal generator spectral tests and the same state after the escaped copy. Transport through the prefix preserves a generator edge up to sign. Hence even an output-only recovery cannot repair this. This uses precisely the [sharp event contract](../../routed/branches/SILENCE.md). In particular the two grade-equal starts 0 and 2 differ in C return and are linked by A up to the sheet.

For the public service track one group element and the joint bit, answering “?” for reflections. Each branch alone requires eight states because every element can be sent to identity, the only yes state. Across branches append A,C letters to bring one tracker to identity. If the other does not answer yes they differ. If both do, K separates them. All 16 states are reached. They are realized by restricting the regular orbit of the code below to q=r=1, using its three changing bits and one public joint flag. Start at 26. A and C run the code, K runs both or neither by that flag. On this orbit yes is 26 and refusal is 27,29,24,31. This finite truth table is a supplied output decoder. Neither this test nor a refusal on all odd words is a claim that every individual sector is mixed on every odd word.

## 2. What is supplied

The apparatus must obtain the actual letters in order, including misses, with no hidden intervening act. A stopped continuation imposes no additional letters. Public branching refers to the joint bit under this particular spectral service. Treating a coherent superposition of different requested programs would require another contract. A private observer coupled to a quantum realization must be uncomputed before demanding the original readings or discarded-system coherence. On a known finite schedule, invert its updates, then undo initialization relative to a restored source. This is available at a full common reset. At another cut one must provide access to the initial data or a reversible reconstruction and charge it. The public observer needs only invariant initialization data and the issued word. A permanent record of the private observer's starting state is already unsafe.

**Custody test.** The [paired rectangle theorem §§2–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/01cb11a561de9da01ace41bfe89e7c2062d081c5/new/turn-closure/Proof.md) applies to the connected, internally separated 120-grade bank when substitution closes the actual paired support and some pair is impossible. Under these conditions the grade matching preserves the table. The stabilizer calculation needs more. Even the diagonal grade relation admits two copies of a trajectory, one with a hidden deck flip after one cut. Both give every identical grade and comparison on grades. The empty-action return and the hidden Z then disagree. With graded transport and the internal bit already authenticated, and substitutions restricted to inserting central flips, **one bit** suffices and is necessary to recover the orientation correction at a specified endpoint, the parity of inserted flips. For b independent boundaries every separate link is needed if only individual link bits can be queried, since an omitted one reverses that parity. Recovering the entire path needs b bits by counting. This requires a shared orientation reference bound to the actual recipients. A detached reference reporting the unflipped copy defeats the test.

This is the central-flip analogue of [Observer 47 §§2–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d0ab0f07c9f9d3be23c90fb28ff6a1f8ee129caa/new/observer-composition/relative/Continuity.md). Its anonymous marked directed encounters admit six internal switches on the 46-attempt route, three relevant to its selected reading, and none on its 50-attempt bypass. Those contacts are stronger than our grade-only reports. No bypass made of grade reports alone detects a central switch here. Even exact orientation continuity does not authenticate a physically indistinguishable replacement.

## 3. Minimum repair and physical prices

**Derivation from the original comparison bank.** The [December 21 worked example](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1223-L1280) gives two directions with identical prior comparisons but different AC outcomes. The [original Direction.obl](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/obl-forced-29580/Direction.obl) and reversed verdicts were replayed. At our cut the admitted X is the ordered list of 304 native starts. S initially holds all eight raw comparisons. T lists every equality question generated by breadth-first closure of the prior native actions. F15–17 on T return the least collision (0,2) and two required supplement labels. One internal bit repairs this at fixed grade. With complete re-encoding, compress the attained target rows instead. The five resulting launch labels drive the coset construction above. The Python host supplies the finite action closure, target columns and coset analysis. The native interpreter computes actual comparisons, force and coverage, executes the load and detector instructions, and supplies their transition values to the independent follower check. The arithmetic and group terminology is explanatory.

**Five-bit code.** Write the bits low to high as z,u,p,q,r. Use the 24 rows with p or q nonzero. Stabilizers A, ZA, C, ZC and trivial load respectively to 8,13,4,22,26. From Master II coordinates the load is

    L=hk,  z=(k+L)j,  u=r=i+L,  p=1+k+z,  q=k.

This uses exactly two shared products for these coordinates with free affine gates, since z,u increase the binary rank of the constant, eight comparisons and i,j from 11 to 13. For raw grade and t, substitute i=t+(1+k)f and use z=(k+L)f, giving a three-product upper bound with the same affine convention. t is zero off 00. Loading unknown coherent states cannot be inferred from this Boolean price.

To synthesize the dynamic code use the alternating square walks from each reflection origin and an eight-cycle from a free origin. The following two shears realize those walks on a common cube.

    A    u ← u+p      z ← z+r
    C    p ← p+q      z ← z+u
    K    if qr=1 perform A then C
    yes  (z+p+q)(1+u+r)(1+r(p+q+1))

Indeed qr is invariant and marks precisely the eight free states. On q=1,r=0 the two orbits have minima 8 and 9. On q=0,p=1 the two orbits have minima 4 and 20. Each has size four. Checking the launch stabilizers by substitution identifies the four coset walks. Each orbit has exactly its own one yes state. The [full-induction check](check.py) verifies every generator successor for every prefix transformation and start, including K. The yes expression uses three products. With p,q fixed the parity of its eight values over z,u,r varies between the three occupied slices (2,2,1 yes counts). Thus the coefficient of zur varies, forcing degree at least four on any completion. Two AND gates interspersed with free affine operations have degree at most three by expansion and binary idempotence. This proves optimality for these output coordinates.

Use values 1+6b for p,z and 2+6b for q,u,r, with mask addition by XOR. For each addition act on the target by the current source then its constant base, both hits. Each A or C costs **four F18 turns**. In this representation both targets change somewhere, each by a charge-even direction, requiring at least two odd-actor turns per target. No time lower bound for every other encoding follows. K uses eight turns on the free sector and none elsewhere, given public control qr. If a common slot count is required, eight dummy hits by repeated pairs suffice on the other branch. The four-resident public version replaces q,r by constants on the free tracker. These prices exclude comparison readout, branch actuation, loading, and later uncomputation. A private variable record must never be copied to an inaccessible log.

From this directory supply the [documented historical binary](../../native/README.md). The following reruns four inputs and their polarity inversions twice each. Opposite judgments exit 2. Python checks the 32 attained transformations by all 304 starts and three successors, and checks the separate 16-state monitor.

```bash
set -euo pipefail
python3 -B check.py /absolute/path/to/obelisk-lang | diff check.log -
```

All monitors process a length-m explicit word in O(m) deterministic time with constant workspace on this fixed bank. The offline finite transformation search can grow factorially with domain size. The state lower bounds are for a deterministic output machine after launch, with no extra changing inputs besides commands.

## 4. Next irreducible reduction

**Return is conditional on issuance.** Attach one alternating letter, starting with A, to each actual root change of [Regeneration 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3f5749ee8594573a1e1e553a9cab31f1d4dfa50/new/observable-act/regeneration/SEED.md). This needs a root-local coupling committing each whole command once before another root change, no clock. The seed process itself uses an unbounded line, independently of the finite monitor. In this specific simulation its other local events commute with the appended register action. Supplying the atomic coupling leaves all productive index possibilities unchanged. The first common reset is after eight pulses. Earlier even prefixes are nonidentity rotations, odd prefixes fail on 11. Every eighth pulse restores both the case and the private detector. For the b-th common reset, b≥1, substitute k=8b−1 in the seed theorem. Exactly the inclusive productive event indices

    (8b)² through 2(8b−1)²+(8b−1)+1

occur, first 64 through 106. This charges seed events only. Eight private detector updates add 32 issued turns per period. Given alternating pulses alone without a clock, the exact private detector still needs 24 states. The return streams have one period with a single yes, or two yes positions separated by 1,3,5 or 7 modulo 8. Up to shifts these are three distinct cycles of primitive period eight.

A stopped prefix may never reach any later reset. Arbitrary productive A,C issuance need not return a free start either. After A, repeat C forever, visiting only A and AC images. Even an alternating periodic source cannot supply a permanent “ever returned after launch” flag in a closed finite reversible monitor. Iterating its fixed eight-pulse permutation eventually restores the initial combined state, although the flag must have changed. Fresh outputs, overwriting or an unbounded external history change that premise. The outstanding physical requirement is an actual source-bound root coupling with nonvanishing signal and a specified liveness law.
