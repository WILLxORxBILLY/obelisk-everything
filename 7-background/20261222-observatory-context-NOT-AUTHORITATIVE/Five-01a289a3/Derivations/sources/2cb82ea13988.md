# One surviving positive pair forces XOR

Let V be a binary vector space with a nondegenerate alternating pairing B. No finite dimension is required. The ambient + describes charge profiles. We seek a separate closed operation m on V. Assume commutativity, associativity and covariance under the comparison symmetries Tq(x)=x+B(x,q)q. These are static changes of labels. No execution of a turn is assumed.

**oneEdge.** If even one pair with B(x,y)=1 has m(x,y) ≠ 0, then m(u,v)=u+v for every pair. No neutral element, cancellation, counting rule or distributivity of m is assumed. On a space with a positive pair the converse holds since such x and y are distinct. A nonzero product means some charge could distinguish it from zero by nondegeneracy. This asserts no actual observation.

## Proof route

1. Every unary map commuting with all turns is zero or identity (dichotomy). A turn fixing x fixes its image. Hence the comparison profile of the image vanishes wherever the input profile vanishes. Binary linearity makes a nonzero image have exactly the input profile. A common positive neighbor connects any two nonzero charges by turns. Apply this to m(x,0) and m(x,x).
2. For a positive pair the turn along x+y swaps the inputs. Their product therefore has equal pairings with x and y. Every axis silent against both fixes the product. Subtracting the two plane components of any axis leaves a silent axis, so the product is zero or x+y (positiveProduct). This step uses no associativity.
3. In the surviving case the turn along x exchanges y and x+y. Thus m(x,m(x,y))=y. If zero absorbed every input, associativity would make this either zero or x+y, by the diagonal dichotomy. Both are impossible. Zero must be neutral (boundary, oneEdge).
4. With neutral zero, the product of x,y,x+y for a positive pair is fixed by turns along x and y, which permute the triangle. All perpendicular turns also fix it. Hence it is zero (triangle). Each nonzero charge therefore has an inverse. Uniqueness makes the inverse have exactly the same stabilizing turns, so it equals the charge itself (inverse, square).
5. Cancellation implies a turn moving only one input must move the product. This gives the XOR comparison profile on all axes where the two inputs differ. For distinct inputs choose any such axis r. Where their answers agree at q, they differ at q+r and r, so by linearity the product is silent at q. Equal inputs were handled by square. Nondegeneracy yields the full result (rigid).

## Countermodels and interpretation

The meet operation returns the common charge on equal inputs and zero otherwise. It is associative, commutative, equivariant and idempotent (meetLaws). Every positive pair vanishes. The rival operation also returns the other charge on a zero input. It retains idempotence and symmetry with neutral zero but fails associativity on (x,x,y) for a positive pair (rivalFails). These constructions test equality of charge profiles only. Neither requires individual identity.

The current result constrains the value of an algebraic product. It does not require a configuration to present repeated occurrences as separate arguments. A representation that collapses duplicate profiles before composition still defeats multiplicity recovery. Nor does it force a physical interaction.

By Obelisk.recovery_iff_constant_on_fibres, the reading of the full pairing profile on x versus m(x,x) recovers the binary choice exactly when x is nonzero (profileRecovery). By the same theorem the single self-comparison gives a collision, and augmenting it recovers exactly if the extra reading differs between the cases (localRepair). One distinguishing bit is minimal for that choice. A positive partner provides one when available. No internal partner is guaranteed.

Run bash verify.sh from this folder. The Lean proof log includes dependency audits and kernel replay. checks.py enumerates the two branches of boundary in the four-charge plane, 4096 commutative tables each. For each of 24 tests Python encodes the equality partition of the two readings and passes it to native Obelisk Core. These tests exercise finite recovery separately from the universal theorem.
