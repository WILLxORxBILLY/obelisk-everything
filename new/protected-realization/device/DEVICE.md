# Four sites for the original eight, 28 for a coherent K test

This is a proposed trapped-ion experiment with a compiled instruction list. No QPU data have been collected. The free choices are a fixed physical representation of the signed algebra, a label encoding for the K experiment, individually addressed ions and adjustable two-ion rotations. The last two are physical controls. A comparison bit by itself still supplies no controlled operation.

## Theorem 1 · An exact nearest-neighbor ring

In the order of the original eight comparison inputs put the following Hermitian Paulis on four sites 0,1,2,3. In this table Jₐ = −iPₐ and Rₐ = exp(−iπPₐ/4). Use XZ = −iY on a site.

| Mask | P | Pair |
|---:|:---:|:---:|
| 1 | YXII | 01 |
| 2 | IYXI | 12 |
| 4 | IZYI | 12 |
| 8 | IIZY | 23 |
| 16 | XIIY | 30 |
| 32 | IIYX | 23 |
| 64 | ZYII | 01 |
| 128 | YIIZ | 30 |

The ring is sufficient for the eight data operations. The extended experiment uses other pair connections. Apply a local basis change on each site of the pair so that its Pauli becomes Z, issue RZZ(π/2), undo the two changes. The entire interpolating family uses RZZ(tπ/2) between those same wrappers. Specify the angle through the device's gate interface. Abruptly terminating an ion laser pulse could leave spin and motion entangled and is not part of the proposal.

**Derivation and rigidity.** The eight real skew axes square to −I. Their anticommutation rows are exactly 22,41,73,134,97,146,148,104. Take increasing ordered products to realize the lower-triangular sign rule. The signed product J₁J₂J₄ gives J₇ = (XZ)₀ Z₂, including its sign. The [certificate](model.py) tests 2,048 products, and constructs a real orthogonal matrix L/√2 intertwining all 256 grades with the original chart by averaging C ↦ ∑ Jᵣ C Jᵒˡᵈᵀᵣ. The integer matrix L is in [frame.json](frame.json). Using the ring as the physical definition of the data coordinates avoids paying for a basis change at every step. A state already encoded in the older coordinates must be converted, or its preparation and readout adapted.

Every real skew four-site Pauli of weight ≤2 has one XZ and at most one X or Z on another site. Ignore its sign, normalize the first by site permutation and local H to JIII or JXII, and exhaust the 28 candidates at each remaining position, immediately rejecting a wrong comparison. There is **no** completion with the first single-site and 96 completions with the first supported on 01 in the fixed orientation. In every completion all eight have weight two and the four support edges occur twice each with degree two on the four sites. Thus the ring is forced in this class. Among them 32 have grade 7 of weight two and 64 of weight four. The selected frame is of the first kind. Each rotation about a weight-two Pauli entangles some product input, so a single entangling operation per issued actor is optimal in this class with local pre/post rotations. The enumeration is for real Pauli frames, not every possible representation.

## Theorem 2 · Exactly 24 label wires and five CNOTs

Retain coherent affine access to all 19 raw bits of controller (x,t,e) and signed reference (y,s). Require the K label permutation to be affine. This local condition differs from the 74-wire ordinary-update and 4,440-wire every-update requirements. The input domain is the same 480 × 512 legal pairs. The eight ordinary **data** gates above and the single **full K** below are the hardware workload. No claim of a short arbitrary program on 28 sites follows.

Use the original joint bit j=B(1,x)B(7,x), p=B(32,x), and let F(y) denote the sign change of the consecutive reference turns P₁,P₇. Add precisely five features

    j,  a=j(t+p),  w=j B(6,y),  d=j F(y),  c=j B(7,y).

They are changes of the respective raw coordinates p,e,y₀,s,y₁. Thus every competing encoding must include them in its affine span. With constants the raw coordinates and these five have rank 25 by exhaustive binary elimination in model.py. For an invertible linear change of basis set the first eight coordinates to

    j  a  e  w  d  s  c  v             where v=y₁.

Use t, p+a, x₀, x₁+x₂, x₃…x₇, y₀+d, y₁+y₂, y₃…y₇ as the other 16. Center them by the known baseline (x,t,e,y,s)=(1,0,0,33,0) and shear the last 16 by j so that the second probe (2,0,0,33,0) has those bits zero as well. Both changes are free choices of stored coordinates. The executable list specifies the exact affine map.

Under K, p changes by j and F on a hit changes by B(6,y) since the square of the pair changes only the sign by that amount. Hence a changes by j and d by w. The last 16 are invariant. In chronological order use

    CX(a,e)  CX(j,a)  CX(d,s)  CX(w,d)  CX(c,v).

All raw bits can be recovered affinely since x₁ has coefficient one in p and the grade changes of y are along 1 and 6. Rank 25 is necessary and attained. The change map has rank five as a space of functions, forcing five binary target updates even with arbitrary intermediate XOR sharing on a minimum chart. More precisely rank(I+AB) ≤ rank(I+A)+rank(I+B), and every CX has difference rank one. Constants cannot remove these five independent nonconstant changes. This lower bound concerns CNOT and free translations, fixed input and output coordinates. It excludes an arbitrary free final relabeling.

### K on data in the same ring frame

Let A be the simultaneous product of the two **half** rotations for masks 1 and 7. They commute. Execute A, CZ(j,0), A⁻¹, CZ(j,0). In the hit branch Z₀ reverses both axes, giving A²=R₇R₁. In the miss branch the rotations cancel. This uses four RZZ(π/4) and two full-size entanglers. Negative angles are implemented by reversing one basis axis. The two CZs have no branch-dependent global phase. Total **11 two-ion interactions** on the loaded 28-ion register, including the five label updates. There is no work ion. Reverse the whole sequence for the adjoint. No assignment of a zero-cost nonreal phase is involved. Physical local controls and pair-axis calibration are required.

### What is paid at launch

On the probe only, the two input codewords are 0 and 91 on the first eight wires and zero elsewhere. H on j and four fanout CX prepare their equal superposition. Output words are 0 and 237. All five moving targets change in the hit branch. For a general raw input a different loader is required. One direct way computes j, a, w and c by four CCX with temporarily exposed linear controls, computes F in a clean scratch by two products of linear forms evaluated before the respective turns, writes d by CCX and reverses those two products. That is nine CCX plus affine wiring and one scratch bit. Linear basis changes then form the chart. Reversing this load restores the raw representation. This cost is unnecessary for the stated two-branch launch. It cannot be erased from a general service comparison. The experiment is unencoded against site faults. The [earlier protection ledger](../physical/VERIFIED.md) remains a separate, far larger workload.
