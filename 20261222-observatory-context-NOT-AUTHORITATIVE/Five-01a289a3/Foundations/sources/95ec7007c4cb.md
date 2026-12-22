# When must an internal observer distinguish C from AB?

## The Internal History Theorem

In the four-position binary model, assume that complete experiments are interchangeable under permutations of the three active names, and that reusable operations are reversible at the level of observable histories. Then
\[
 \boxed{AB\not\sim C\quad\Longleftrightarrow\quad
 \text{some two histories with the same visible endpoint are distinguishable}.}
\]
In particular, if order can ever be detected between A and B, a single mirror symmetry exchanging them while fixing C already suffices for this pair.

The binary model is the visible quotient in the [convergence study](../../obelisk-v7/research/v7/convergence/README.md). Assume that a direct C is actually installed. For an active name q the visible update is translation \(x\mapsto x+q\) on \(V=\mathbb F_2^2=\{0,A,B,C\}\), with \(A+B=C\). The comparison \(B(x,q)\) is one exactly for distinct active labels. These translations differ from the transvections acting on probe frames in the [observer study](../charge-observer/README.md). A direct C and the full experiment symmetry have not been derived from bare otherness. In the original partial/full letter table only A and B were supplied as individual letters.

**Operational meaning.** Identify words if every allowed internal preparation, preceding word, following word and final test gives the same result or output law. Include attainable internal records and references in those tests. Permit concatenation of contexts. This makes equivalence stable under composition on both sides. Its classes form a monoid M with the idle class 1. Read products in chronological order. A difference in M means there exists a distinguishing context. It need not be visible in every initial state. The test may not use the external instruction string as its answer. If every physically accessible consequence already agrees by definition then no test exists.

**Symmetry.** Permuting all three names must transport every allowed experiment to an allowed experiment and back, preserving equivalence. This follows for protocols built solely from equivariant resources with no preferred naming and a menu closed under transport. In particular an unmarked binary plane has all six permutations as linear isometries, since any two distinct active vectors are a basis and the third is their sum. This fact about the visible table alone does not guarantee symmetry of the physical implementation. The proof only needs that \(ab=c\) would imply \(ij=k\) for every permutation of the three marked operations.

**Proof.** Suppose no context separates AB from C. Symmetry now gives \(ab=ba=c,\ bc=cb=a,\ ca=ac=b\). Then \(b^2a=bc=a\) and \(c^2a=cb=a\). Cancel the final a to get \(b^2=c^2=1\). Also \(a^2=bca=b^2=1\). Only the implication \(ma=a\Rightarrow m=1\) was needed, and it holds in any group. Thus the entire multiplication table reduces to the visible XOR table. Induct on word length. Equal endpoints always have equal observable classes, contradicting any surviving history. The converse uses AB and C themselves. See [History.lean](History.lean).

Even without cancellation the six products give \(a^2=(bc)a=b^2\) and likewise \(c^2\). Their common square acts as the identity on all nonempty active words. Only an extra distinction between doing nothing and doing a nonempty return can escape this argument. For instance add a flag set permanently by the first active operation.

## The Mirror Theorem

Suppose an experiment produces unequal output probabilities on AB and BA. Apply the same experiment to C. Its probability must differ from at least one of the two. If it differs from BA alone, interchange the names A and B throughout the experiment, keeping C fixed. The transformed test separates AB from C. This argument needs no cancellation or group structure.

If the original gap is \(\delta\), one of the two tests gives an absolute gap of at least \(\delta/2\) by the triangle inequality. For deterministic binary answers one test separates perfectly. This is an existence theorem with calibration, not a guarantee of perfect discrimination from noisy single samples. The numerical inequality and algebraic mirror implication are checked in Lean.

## The Orientation Theorem

Two failures isolate the inputs.

* The reversible four-position translations alone have full permutation symmetry and \(AB=C\) as maps on every input. With no intervention or record during execution, all later questions, including adaptive comparisons with any untouched reference, receive the same state. Charge and otherness cannot force persistence.
* The quaternion group with \(a=i,b=j,c=k\) has \(ab=c\) and \(ba=-c\). Right multiplication on a history register with a retained reference and a relative equality test can reveal the difference. Cyclic relabeling survives since \(jk=i, ki=j\). The swap of a and b fixing c fails. Hence even order sensitivity and cyclic symmetry together do not suffice.

## The Minimal Comparison Record Theorem

Allow an internal reversible bit m to update at each active step. Use only the current comparison
\[
 (x,m)\mapsto (x+q,m+B(x,q)).
\]
Applying the same q twice restores both coordinates. For any start, AB and C have identical endpoints and their bit difference is
\[
 B(x,A)+B(x+A,B)+B(x,C)=B(A,B)=1.
\]
BA gives the same bit as AB. No clock or name-specific rule is used. Acting on input and output ports alone would miss this distinction. The added resource is a register coupled during each step with a readable initial baseline. It can be implemented in the binary model by a reference pair whose comparison stores m, conditionally translating one reference by a partner that flips the comparison. Such a conditional operation and its baseline require physical access.

The detector has a unique form up to changing the convention for the bit in this restricted class. A permutation-invariant update \(m\mapsto m+f(x,q)\) has three values r, s, t according as x is zero, equals q, or is another active label. Silent double turns require \(r=s\). Recode the bit as \(m+r\,\mathbf1_{x\ne0}\). Its update is exactly \(tB(x,q)\). The only choices left are invisibility and the displayed comparison detector.

For deterministic finite reversible state machines with visible readout and all three translations installed, an observable history distinction requires at least two reachable states over one visible position. Reversibility and translations carry the two states injectively to each other position. Eight reachable states are necessary and sufficient. From the neutral start the detector reaches both bits at every position because the closed word ABC toggles the bit. The count concerns logical states, with no general quantum dimension claim. [Rotate the eight-state cube](cube.html). Its axes encode letter counts modulo two, with vertex labels showing position and comparison bit. The cube does not assert physical space geometry.

## The Sixteen History Theorem

For the stronger task assume a **group of distinguishable operations** G generated by a,b,c with a surjection onto the visible four-group sending each to its corresponding translation. Assume every permutation of a,b,c extends to a group automorphism and \(ab\ne ba\). Then \(|G|\ge16\). This counts group elements, which can differ from the number of internal states of a device.

Indeed ab, ba and c are pairwise distinct by the mirror theorem, so the kernel K has at least three elements. If it had exactly three, K would be cyclic. Conjugation on K factors through the visible four-group since K is abelian. The three generators must act identically on K because their actions are conjugate in the abelian group \(\mathrm{Aut}(C_3)\). Their common action is trivial since the third visible generator is the sum of the other two. Hence K is central. The commutator of a and b lies in K, and its square is trivial because \(a^2\) is central. A group of order three has no such nonidentity element. This contradicts order sensitivity.

Sharpness uses the marked lifts \(a=(i,1),b=(j,1),c=(k,1)\) in \(Q_8\times C_2\). Permuting quaternion axes with a sign on the third image to preserve multiplication, followed for odd permutations by multiplying the quaternion coordinate by \((-1)^p\) on parity p, permutes the marked lifts. Equivalently the exact checker constructs every automorphism from the three prescribed images. A regular register and comparisons to an internal baseline distinguish all histories. The differences of AB and BA, and of C and AB, are respectively \((-1,0)\) and \((1,1)\). This gives an example attaining the lower bound. No uniqueness of the group or selection of a degree-four class follows.

## Verification and scope

[Lean log](check.log) covers the core equivalence, the order and quantitative implications, the four-position countermodel and the reversible comparison detector including its order blindness. [Exact checks](verify.log) cover all eight bit rules, six ordered pairs on eight states, the cyclic counterexample and all six automorphisms on the sixteen-element example. The derivations of minimality and the group lower bound are written proofs. Reproduce with `./check.sh /path/to/obelisk-v6` using the built checkout in the log, and `python3 verify.py`. The detector and both countermodels use the specified binary translation model. No inference to gravitational dynamics is assumed.
