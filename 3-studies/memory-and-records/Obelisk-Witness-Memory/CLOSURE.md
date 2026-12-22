# Can eight witnesses generate direction?

[Lean proof](Closure.lean) · [Finite checks](closure.py) · [Replay log](closure.log) · [8K figure](closure-8k.png)

The [relational foundation](../otherness/OTHERNESS.md#L13) supplies no composition rule. Here “composition alone” means the existing [recursive disagreement operation](../witness-independence/input/minimum-recovery/recursive-otherness/Terms.lean#L13) on the [eight witnesses](../witness-independence/REPORT.md#the-relative-orientation-theorem). The [profile criterion](../witness-independence/input/minimum-recovery/identity/Identity.lean#L10) identifies terms giving the same answers. I use “direction” in the [previous precise sense](DIRECTION.md#the-reversal-test-theorem). A permutation T preserves all comparisons, and no comparison-preserving relabeling h satisfies hT = T⁻¹h. Here the table has no extra colors or names.

## The Ninth Record Theorem

For every witness x its partner Jx has the complementary row. The disagreement of their rows therefore answers yes to every original probe. All four partner pairs produce the same record. No original witness has it because each answers no to itself. The new object is a derived comparison record outside the original witness family. It does not answer yes to itself.

Use the four-bit coordinates of the earlier calculation. The original witnesses are all odd masks. With p the parity function, the extended comparison is

    B(x,y) = p(x)p(y) XOR p(x AND y).

It is bilinear and alternating. On odd masks this is the original comparison. Its four singleton columns separate all masks since their answers are the bits xᵢ XOR p(x), whose parity is p(x). Every composition adds masks by XOR. Every even mask e equals x XOR (x XOR e) with both terms odd. Thus one round already exhausts all 16 rows. The eight new rows consist of zero, six weight-two masks and d = 1111, the all-yes row on the original probes. The all-no row requires allowing repeated inputs or equivalent cancellations.

![Comparison closure and nine bracketings](closure.png)

## The Ninth Object Obstruction Theorem

Even an arbitrary ninth row cannot give the previous kind of direction while preserving the eight original comparisons. This repairs the inference one might draw from the earlier minimum of nine. That minimum allowed redesigning the entire table.

The original graph has degree four everywhere. By the [size proof](DIRECTION.md#the-nine-object-rotation-theorem) any unreversed symmetry on nine vertices would have three cycles of length three. For the particular all-yes extension the ninth vertex alone has degree eight, so it must be fixed. More generally let the new vertex have k neighbors. The old vertices now have degrees four or five. Degree multiplicities must be multiples of three, forcing k to be four or five, and four fails that multiplicity test. At five, the other two vertices of its cycle must be neighbors. The remaining three neighbors lie in one or both other cycles. To check all possibilities, enumerate the 12 independent edge orbits of the three-cycle action. Each of the 4096 tables has just three vertex deletions to check up to that action. In all 18 table/deletion cases leaving degree four everywhere, simultaneous reflections of the three cycles reverse the action. This test covers every four-regular starting table on eight vertices.

## The Six-Letter Obstruction Theorem

**No subset of the sixteen records, with its inherited comparison alone, admits an unreversed comparison-preserving permutation.** Adding more rounds, selecting different records or probing with composite terms cannot evade the closure bound.

1. A subset of size at most eight satisfies the earlier general lower bound. A larger subset spans the four-dimensional binary space, since a proper subspace has at most eight elements.
2. Every comparison-preserving permutation on a spanning subset extends to a unique linear isometry. If a sum of selected records vanishes, the sum of their images pairs to zero with every image. They span, and the singleton calculation gives nondegeneracy, so the image sum vanishes too. This proves well-defined linear extension. Surjectivity follows from spanning.
3. Use the repository's [six-letter representation](../unify-land/research/codex-thread-outputs/01a2673d/universal/Duads.md#L15). Represent bit i by the pair {i,6}, add by symmetric difference, identify complements. Each nonzero vector becomes a unique two-letter set. Positive comparison means intersection in exactly one letter. The six stars of five pairs sharing a letter are intrinsic. A pairwise intersecting family without a common letter lies in a triangle, so these are all the five-cliques. A permutation preserving comparison therefore permutes the six stars, and each pair is the intersection of its two stars. Conversely every letter permutation preserves the comparison.
4. The selected nonzero vectors are edges of a simple graph on those six letters. The extended permutation is a symmetry of that graph. By the earlier reversal bound applied to **six letters**, a graph symmetry reverses it. The reversing symmetry permutes the selected edges and fixes zero if present. Its restriction is the required reverser.

The independent enumeration checks all 156 six-letter graph shapes, covering 32,768 selections of nonzero records, each with or without zero. On small nonspanning subsets this checks the letter-induced actions only. The earlier size theorem covers any additional symmetries there. Marking original witnesses, retaining construction histories or changing the comparison changes the problem.

## The Nine Routes Theorem

Take three distinct witnesses containing a partner pair. Write them as a, Ja, b, choosing a as the partner that compares positively with b. That choice is unique because the partners give opposite answers. Every bracketing gives d XOR b = Jb. Conversely for each fixed final witness r there is a unique b = Jr and three other partner pairs. Each triple has three choices of inner pair, ignoring operand order. This gives nine bracketings for each final r **in this family**.

Let e be the inner record and w the remaining witness. Retain two answers, u = B(e,w) and v = whether any original probe answers no to e. Since B(e,e)=0, u = B(e,r). Both can therefore be read from e and r without the original names.

| Inner pair | u | v |
|---|---:|---:|
| a, Ja | 1 | 0 |
| Ja, b | 0 | 1 |
| a, b | 1 | 1 |

These three roles are separated with two bits, the minimum for three possibilities. The final row alone distinguishes none. Keeping the whole inner row with r separates seven possibilities, because the three partner-pair constructions all yield d, while the six remaining inner rows are distinct. This is not a nine-vertex rotation. The distinctions depend on access to an intermediate record. A reader of the final row cannot recover them even by asking all recursively composed probes.

## The Three-Role Handoff Theorem

On these three reports, require a one-to-one update moving every report and carrying the second answer into the first slot. Exactly one update remains.

    10 → 01 → 11 → 10
    (u,v) ↦ (v, u XOR v)

The first transition is forced by the only report beginning with zero. The report 11 must move to 10 because it must begin with one and cannot stay. Injectivity fixes the last transition. Thus the same form as the [reuse study](../Otherness-Reuse/README.md) appears with a different input. The reversed slot convention yields the inverse. The record itself imposes neither a handoff nor its order. For example a static archive can retain both answers. The three reports also admit the opposite cycle. This action on roles does not specify which concrete pair to construct when several realize a role.

## Replay and scope

Run **lean Closure.lean** and **python3 -B closure.py** with the included toolchain. The six Lean results check the all-yes row, its exclusion from the eight, final collapse, the role table, the cycle and conditional uniqueness. The two obstructions use the written arguments, [previous lower bound](DIRECTION.md) and Python checks. Run **python3 -B closure_figure.py** to regenerate the SVG. No empirical or physical claim about time follows.
