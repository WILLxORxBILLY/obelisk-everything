# Does charge force multiplicity?

Take a configuration x of charges, with otherness given by a pairing B. To test a proposed deduction, compare x with D(x), where each position has two representatives carrying the same charge. All pairings, including cross-copy pairings, are pulled back along the projection that forgets the copy. This differs from imposing two disconnected components. The index set and copy labels are available to the proof alone.

## What survives forgetting the copies

In Multiplicity.lean, Formula admits any predicate on assigned charge values, negation, conjunction and existential replacement of a position. Quantifiers can nest arbitrarily. It excludes tests of position equality, matrix size and quantification over subsets that can separate copies. Each witness projects and each projected witness lifts. Induction (eraseCopies) gives identical answers even allowing tests of charge equality. Thus increasing the arity of a comparison does nothing here.

For each reading R below, apply **Obelisk.recovery_iff_constant_on_fibres** to the target b, with false denoting x and true denoting D(x). Recovery requires R(b)=R(c) to imply b=c.

* **noCount, repair.** For the whole answer function R the two alternatives occupy one fibre. For (R,r) recovery holds exactly when r(false) differs from r(true). Two distinguishable values are necessary and sufficient for this binary question. That bound supplies no physical mechanism for producing the bit. For the empty input even the two configurations coincide.
* **foldDetects.** If R is a reusable bit v on x and f(v,v) on D(x), with false a two-sided unit, recovery holds exactly for true v and XOR. The unit fixes three truth-table entries. The last choice gives OR or XOR. OR provides a consistent alternative that ignores repetitions. This classification only covers this bit model.
* **neutralCollision.** Grant the earlier Fusion law of consistency under all finite XOR regroupings. Its projection theorem makes the output at i a function of x(i) and total s. If s=0, the original and duplicate have the same total. For every coherent family G, G(D(x))=D(G(x)). The fibre criterion therefore rules out recovery from all Formula answers on those outputs. This covers interacting families within that law.
* **internalTest, allInternal.** Now supply s as a separate input, computed by XOR over positions. The duplicate supplies zero. For symmetric alternating biadditive B, the reading of all pairings of sums of available charges and the supplied total recovers b exactly when some B(x(i),s) is nonzero. The same criterion holds for the single existential bit asking whether any such pairing is nonzero. With binary outputs this means an odd row sum. If all rows are even the generator comparisons coincide, so expansion by bilinearity gives equality for every term pair. The term table uses common representative names. It cannot inspect the number of copies or directly test s for equality with zero. This restriction matters for the nonzero silent case.

## Evidence

Open [layers.html](layers.html) to compare the graphs. In four binary coordinates pair adjacent bits symmetrically, with low bit first. For {1,2,7}, each charge pairs positively with the other two. Their XOR is 4. It pairs to zero with every charge in their span, yet B(8,4)=1. The same triangle on {1,2,3} has total zero. The pair {1,2} has total 3 and both internal tests fire.

Among all 32,768 subsets of the 15 nonzero charges, 2,048 have zero total, 240 have a nonzero internally silent total and 30,480 have an internally detectable total. This enumeration concerns sets before duplication. Role parity in checks.py is a deliberately stronger control that counts contributions per charge. Even that control loses {1,1,2,2} versus its double. For this control and the external tests the same Obelisk fibre criterion applies directly to their two records.

Run bash verify.sh in this directory. Lean 4.36.0 checks the proofs and reports axiom dependencies. The replay tool lists four compiler-generated exclusions in proof.log. Python computes readings and encodes equality of the two records as equal or distinct codes. Native Obelisk Core checks the resulting 16 finite recovery problems in cases.json and core.json. The general proofs are in Lean.

The remaining premise is whether each occurrence must contribute separately. A sum over positions grants exactly this sensitivity before the first comparison. Without a reason to exclude projection onto represented charges, the algebra admits a repetition-insensitive model.
