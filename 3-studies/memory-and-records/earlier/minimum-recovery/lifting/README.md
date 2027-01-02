# Does otherness force the common-probe rule?

The answer depends on what is being compared. On two **answer values**, a symmetric comparison with zero diagonal and a positive pair is necessarily XOR. If \(s\oplus t\) is defined to be the question “do the readings of \(s\) and \(t\) disagree at this probe?”, its answer follows directly. This constructs the question. A rule saying that a separately supplied operation on objects has that answer needs a further argument. [The two-answer theorem](../recursive-otherness/Terms.lean)

[The physical realization follow-up](PHYSICAL.md) gives two reversible quantum gates and shows how one Hamiltonian can realize either continuation.

## The Fourth Profile Theorem

On a completed binary profile space with a nondegenerate alternating pairing, there is an entirely relational way to identify the compound. The zero profile is the unique one silent against every probe. For distinct nonzero profiles \(x,y\), collect all probes silent against both. Find the unique profile \(z\) other than \(0,x,y\) that is silent against every one of those probes. For a zero operand return the other operand, and for equal operands return zero.

The common silent probes form \(\langle x,y\rangle^\perp\). Their common silent profiles form \(\langle x,y\rangle\) by nondegeneracy and the finite-span double-perpendicular identity. Over two elements, that span contains exactly \(0,x,y,x+y\). Thus the selection is unique and its answer against any probe equals the XOR of the two input answers. The selection formula uses only silence, equality and quantification over the full comparison space. There is no premise about what a compound answers at an arbitrary probe.

Any composition determined by that static relation alone must respect its symmetries. More precisely, write \(T_q(z)=z+B(z,q)q\) for a symmetry of the alternating pairing. If \(q\) is silent against both inputs, \(T_q\) fixes both. An equivariant operation's output is then fixed, hence silent against \(q\). If the operation also has the group laws in the calibration theorem, cancellation rules out \(0,x,y\) for distinct nonzero inputs. The fourth profile is forced. Equivariance alone also permits returning zero or either input. The group laws alone permit the alternative below. [Lean](Intrinsic.lean)

## The Two-Name Calibration Obstruction

Use the repository's actual 64-name twisted witness. Write \(D_i\) for the 64-bit row of name \(i\). Its binary span \(V\) contains 1,024 profiles. Give those profiles the usual static comparison inherited from the original table by the double leaf expansion. It is well-defined because identical original rows on all probes give identical readings against every recursively derived question. Hold this full comparison table fixed in the following two descriptions. [Original table](../four-probes/Four.lean) · [Profile construction](../presence/README.md)

One operation on the profiles is ordinary XOR. The second is obtained by swapping the two named profiles

\[
u=D_1\oplus D_4\oplus D_5,\qquad
v=D_1\oplus D_4\oplus D_6
\]

and fixing every other profile. Call the swap \(\sigma\), and define

\[
x\star y=\sigma(\sigma(x)\oplus\sigma(y)).
\]

The exact audit shows that neither \(u\) nor \(v\) is obtainable from zero, one or two original names. Consequently both operations give the same output on **every pair of original names**. The transported operation is associative, commutative and reversible, with \(0\) as identity and \(x\star x=0\). Both operations use exactly the same comparison data, including the same bits on all 64 original probes.

Take \(x=D_1\oplus D_4\), \(y=D_5\) and probe 8. The two input answers at that probe are 0 and 1. Their Boolean disagreement is 1. The alternate compound is \(v\), and its answer at probe 8 is 0. Thus the proposed universal rule fails on the first depth beyond all the calibrated pairs. Probe 30 is silent against \(x,y\) and positive against \(v\). Its comparison symmetry fixes \(x,y\) and moves \(v\), exposing precisely where the rival fails to be intrinsic. The names in the example are repository indices. [Lean](Twist.lean) · [Full 64-bit calculation](verify.log)

## The Three-Name Calibration Theorem

There is an exact conditional repair. Assume the composition on the 1,024 labeled profiles is an abelian group with the silent profile as identity and every element its own inverse. Retain all outputs of composing two original names. Under these hypotheses there are **exactly \(450!\)** compatible composition laws. All of their freedom is a permutation of the 450 profiles that the retained two-name operations never output.

Here is the classification.

1. Use the free binary vector space with one generator per original name. Its canonical evaluation into \(V\) has rank ten and hence a 54-dimensional kernel.
2. Equality of two calibrated outputs gives a relation between their generator recipes, each of length at most two. The rank certificate supplies 54 independent such relations. Thus they generate the whole kernel of canonical evaluation.
3. Evaluation under any candidate operation respects those 54 relations. It gives a homomorphism from \(V\) into the candidate group. That homomorphism fixes each of the 574 calibrated profiles. Its image is a subgroup of a group of order 1,024. Since it contains more than 512 elements, it is surjective and therefore an isomorphism.
4. Conversely any permutation fixing these 574 profiles transports addition to a fitting law. Two permutations can give the same law only if their relative permutation is a linear automorphism fixing the original generators. Then it fixes the whole group.

The rank certificate in [verify.log](verify.log) records the two generating masks in each independent equality. [The checker](verify.py) rebuilds the table, computes the echelon ranks and verifies that projecting to ten actual probes is injective on the whole span.

Every profile is the canonical output of a word of length at most three. For a separately supplied operation, it suffices to calibrate **449 triple outputs** by their full profile labels. Choose a length-three recipe for each of 449 different uncalibrated profiles. The last image is fixed by bijectivity. If at most 448 triple outputs are inspected, two uninspected profile labels can still be exchanged. This also holds for an adaptive calibration of the canonical transcript. The count concerns full-label triple lookups after the complete two-name calibration, with the group laws fixed. It quantifies the extra observations in this protocol.

## Verification

Run **bash check.sh** with Lean 4.36.0 and Python 3.9 or later. Lean checks the group laws of the rival, absence of both projected labels from all two-name sums, agreement on the 4,096 ordered pairs and the failure at an original probe. Run **bash check-intrinsic.sh** with the built sibling v6 checkout for the intrinsic selection and uniqueness proofs. The rank classification and the 449-query lower bound are written arguments using the exact finite calculations. [Finite build log](check.log) · [Intrinsic build log](intrinsic.log)
