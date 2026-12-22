# Which signed record survives the handoff?

[Parent language](../observatory-20261219/reconstruction/derivations/story/language.md) · [Shear converse](../condition-audit-1220/Probe.lean#L254) · [Prior sign selection](../forcing/dynamics/README.md#L79) · [Lean](Lift.lean) · [Proof output](lift.log) · [Core](join.log)

## The precise identification

The parent selects G(a,b)=(−b,a−b) in adapted coordinates. This branch derives H, the group of triples with

    (a,b,c)(A,B,C) = (a+A,b+B,c+C+aB).

One comparison is available without identifying the underlying physical objects. Let the two generator counts play the roles of the two coordinates of the handoff. This chooses the integer lattice in the adapted chart. The question is whether G lifts to this group and whether a given way of recording its signs can implement the lift.

Put p=(1,0,0), q=(0,1,0), z=[p,q]=(0,0,1). Then x=qᵇpᵃzᶜ. Choose the cyclic lift p↦q, q↦(pq)⁻¹, so (pq)⁻¹↦p. This fixes the representatives. The base map by itself leaves central shifts free.

    T(a,b,c) = (−b, a−b, c + b(b−1)/2 − ab).

[Lean checks](Lift.lean) that T respects multiplication, T³ is the identity, and T fixes every central element. Projecting away c gives G. In particular a conserved central generator does not mean that the c-coordinate of an arbitrary history is conserved. The term b(b−1)/2 matters even when b is even.

## Four actual ways to keep a sign

Keep the central sign z of order two and both parities. The remaining choices are p²=zⁱ, q²=zʲ with i,j binary. The exact eight-state record is

    Rᵢⱼ(a,b,c) = (a mod 2, b mod 2, (c+i⌊a/2⌋+j⌊b/2⌋) mod 2).

This follows by collecting qᵇpᵃzᶜ. The last bit in a product acquires the ordinary cross term plus i and j times the respective binary carries. All eight labels occur and multiplication descends. Every element over the same nonzero parity pair has the same square. The three square exponents in cyclic order are

    i, j, i+j+1 mod 2.

If equality of these records survives T, the induced automorphism fixes z and cycles the three nonzero parity pairs. Their squares must agree. This forces i=j=1. Conversely those relations survive the substitution on p,q,z, so T descends. This is the quaternion case. The other three choices are dihedral. The original real binary X,Z convention with X²=Z²=1 is case 00. Its convention remains valid for its own tasks.

**A two-row obstruction.** The identity and q² agree in 00. T sends them to the identity and (−2,−2,1), which differ in the central bit. Thus carrying only the old real signs would turn an equal pair of answers into unequal answers. This is the same test the parent used on sums of products.

## Exact cost over a cycle

For x with a given record, write the hidden high bits as s=⌊a/2⌋ mod 2 and t=⌊b/2⌋ mod 2. Changing a by 2 and c by i, or b by 2 and c by j, leaves the old record fixed. After one turn the change in its observed sign is

    (i+j)s + (1+i)t   over F₂.

The high-bit differences themselves advance under the binary reduction of G, (s,t)↦(t,s+t). Therefore any nonzero row above and its next iterate are linearly independent. For each dihedral choice all four hidden assignments are distinguished over the cycle. For the quaternion row both coefficients vanish. This proves the counts for all integer histories because the future records depend only on a,b mod 4 and c mod 2. No sampling assumption is needed.

| i j | Old labels | Complete profiles | Minimum extra unrestricted bits for the cycle | Extra raw high-bit probes for one step |
|---|---:|---:|---:|---:|
| 00 | 8 | 32 | 2 | 1 |
| 01 | 8 | 32 | 2 | 2 |
| 10 | 8 | 32 | 2 | 1 |
| 11 | 8 | 8 | 0 | 0 |

For 01 the next step needs only the XOR if a computed bit is allowed. Core prices a stated menu. Its two raw probes in that row must not be called two unrestricted bits for a single step.

**What is old and what this connects.** [Changes](../forcing/second/Changes.lean#L134) and [Dynamics](../forcing/dynamics/README.md#L79) had already selected equal square signs through allowed exchanges. Here the specific order-three handoff supplies the transitive permutation once lifted. The additional result of the comparison is the exact record split on refusal. This neither identifies rational physical ports with integer histories nor compels the handoff to occur. The eight-state quotient also cannot preserve the entire integer-valued detector c.

## Other controls in the same run

1. **Thirteen programs.** At area one take L=AB+A and R=AA+B. All jL+(12−j)R agree for j=0,…,12. At area −1 the lower left entry is 24−4j. At areas ±2 the answers also split into 13. Four binary digits of j are sufficient and necessary in those branches. At area one no auxiliary record is needed. This rechecks the parent's collision.
2. **Signed and squared readings.** Start with c or c². Offer readings at c+a, c+b, c+1, c+a+1, c+b+1 in the same convention. The +1 is a central commutator loop. On the grid {−2,…,2}³ signed recovery needs two additional probes. Squared recovery needs all five. These bounds extend to the full lattice for this menu. The grid gives the lower bounds. The identity (r+1)²−r²=2r+1 recovers each signed value for the upper bound. For right continuations alone the target is (a,c), requiring one or three added probes in the restricted right menu. These are counts of contexts, distinct from the degree of aggregate population readings.
3. **Residual direction.** Use the [two-qubit phase chart](../observatory-20261219/reconstruction/derivations/story/convergence.md). In tenths fix z=2 and x²+y²=25. The 12 integer points have the same radius, display and entropy change. Energy measures x and the later display measures y in the stated units. Both probes recover all 12. The complete time trace of that display still misses energy. Even the two squared coordinates leave a fourfold ambiguity off the axes, resolved by the two signs. This is an exact finite encoding of the response formulas, not a hardware run.

[Generator and independent subset search](join.py) · [Request with expected digest](input.json) · [Original Core response](output.json) · [Summary](join.log). The script constructs the states and target tables in Python, checks the probe minima by exhaustive subsets, and replays the Core finite operation against its returned digest. The formal lift and the written quotient argument have different verification scopes.
