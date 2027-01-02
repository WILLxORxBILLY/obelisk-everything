# How much can an involutive sign convention repair?

Even a reference that chooses a separate sign for every actor and every input has a sharp obstruction if it respects the signed **positive productions**. On the 120-actor bank, any such choice making every action involutive fails to commute on at least **1,620 of the 3,780 silent pairs**. Exactly at this optimum, its braid identities survive on just **40 of 1,120 quaternion planes**, partitioning the charged grades into triples. This gives an operational distinction between a reference for individual turns and a reference for relations among turns.

## Contract

Use [the bank derived from the eight rows](bank.py) with the declared odd squares. All signs here are binary exponents. Write Q for the 120 charged masks. On labels ±J_x, x in Q, act by

    L_a(J_x) = (-1)^f_a(x) J_{T_a x},    T_a x = x + B(a,x)a.

Extend equivariantly under sign flip. No additivity of f is assumed. For every ordered hot pair x,y in Q (B(x,y)=1), require L to preserve the production J_x J_y = (-1)^η(x,y) J_(x+y), with η the ordered triangular refinement in [Foundations §2](../joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md). This signed requirement is extra. The unsigned algorithm cannot discriminate among these f. There is no axiom for a product at a silent pair. In particular, the sign is neither physical fermionic parity nor a source identifier.

A *descent* additionally means that two words with the same grade action agree on signed labels. A *square* test only compares L_a² with identity. A *reorder* test compares L_a L_b and L_b L_a for distinct silent actors. A *braid* test compares L_a L_b L_a and L_b L_a L_b for hot actors. These are equalities on all signed labels unless a specific probe x is named. A word retains its actual chronological order unless a tested identity justifies replacing it.

## I. A ten-test parity certificate inside either generating menu

The ten tests here are independent of the count of settings in tomography. In each row, a,b,c,d are distinct pairwise silent actors with d=a+b+c. Probe x hits all four. Probes r,s,t are silent to a and hit b,c,d respectively.

| menu | a | b | c | d | x | r | s | t |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| original |1|8|32|41|2|19|7|7|
| acquisition |167|136|13|34|128|2|1|1|

Only a,b,c,x need be installed. Indeed d = T_x T_c T_b T_a(x) and conjugation sends T_x to T_d under that word. This uses closure under **words**. It imposes no pairwise obstruction on the bare four installed actors in isolation.

Use these six tests of production preservation by L_a, listed by ordered input pair,

    (b,x), (c,b+x), (d,c+b+x), (b,r), (c,s), (d,t).

Add reorder tests against b,c,d on r,s,t respectively, and a square test on x. **For every assignment of signs the XOR of the ten failure bits equals 1.** Indeed, in the last three production tests the η contributions cancel since a fixes each grade involved. Adding the reorders reduces these tests to f_a(b)+f_a(c)+f_a(d). The first three production tests telescope along x → x+b → x+b+c → x+a, contributing that same sum, the square mismatch f_a(x)+f_a(x+a), and η(b+c+d,a)=q(a)=1. The last test cancels the square mismatch. All six products are hot. This proves impossibility of descent, even with arbitrary sign corrections, and a failure probability at least 1/10 on a uniform draw from these ten tests, including against a randomized choice of fixed sign tables. Canonical conjugation by (1+J_a)/√2 fails just the square, so the local bound is sharp.

[Lean](SignedDescent.lean) evaluates both witnesses and proves both identities by reductions and symbolic cancellation on arbitrary functions. It uses Std, no native_decide, and reports only propext and Quot.sound. The larger counting arguments below are written proofs with Python checks.

## II. A full eight bits of word history can return at the identity grade action

Canonical conjugation has sign c_a(x)=B(a,x)η(a,x). Its grade map is T_a by multiplying (1+J_a) J_x (1−J_a)/2. It preserves products. For any other allowed L_a, the difference f_a+c_a is additive on every hot pair. A function with this property is the restriction of a unique linear functional. Extend its values from the eight original axes by linearity, then propagate agreement through the actual generation sizes 8,12,48,52. Thus

    f_a(x) = c_a(x) + B(t_a,x),    t_a ∈ V.

The same argument applied to identity-grade words shows that their sign changes form a subgroup K of the 256 characters of V. Inverses and composites preserve hot products, since every grade map is an isometry. Conjugation acts on K by transporting t by the grade map. Either original or acquisition menu generates all charged transvections, by the same conjugation identity used above. The acquisition menu has fresh generation counts 10,18,48,36,8 in [replay](descent.py). If K were trivial the projection to grade words would be injective, contradicting I. For nonzero t in K some original axis e satisfies B(t,e)=1. Then t+T_e t=e belongs to K. The comparison graph on the eight axes is connected, so propagating this step inserts every axis. Consequently K is **all 256 characters**, for every allowed choice of the installed L_a, regardless of their square laws. Finite signed permutations have positive powers for inverses, so allowing only forward words gives the same conclusion.

At any fixed attainable grade transformation there are exactly 256 signed transformations. A decoder receiving that transformation and required to answer any later signed basis probe needs eight additional bits, and recording the relative character to a fixed representative suffices. The answers on the original axes separate them by nondegeneracy. With a uniform conditional distribution the entropy is eight bits. If the code is a quantum state and any one subsequently requested probe must be answered exactly, the 256 code supports are pairwise orthogonal by perfect binary distinguishability. This bound concerns **a record of the whole operator for later queries**. Applying a known word to one fixed label needs only its running sign beyond the grade. No history entropy is asserted without a distribution.

## III. Sharp full-bank damage under square repair

Assume all 120 lifts square to identity. Canonical conjugation squared contributes B(a,x), giving the necessary and sufficient equation B(t_a,a)=1. For silent a,b the canonical lifts commute. The reorder discrepancy on x is

    B(t_a,b)B(b,x) + B(t_b,a)B(a,x).

Since Q spans V and a,b are independent this vanishes identically iff both directed coefficients vanish.

For fixed a, write W = ⟨a,t_a⟩^⊥. The 64 charged grades silent to a, counting a itself, are exactly b=w+(1+q(w))a with w in W. The coefficient B(t_a,b) equals 1+q(w). If t_a is charged then the removed plane is anisotropic, and W has rank six, Arf one. Its 28 singular grades include zero, so **27** other actors give a directed failure. If t_a is singular, W has Arf zero and there are **35** directed failures. These counts also follow by multiplying the signed sums of q on the two orthogonal factors to get 16.

There are at least 120·27 directed failures. An unordered pair absorbs at most two, hence ≥1,620 failed pairs, or 3/7. A one-directional failure flips 56 charged probes, a two-directional one flips 64 because a+b is nonzero singular. Thus at least 32·120·27=103,680 of 3,780·120 reorder probes fail, or 8/35. These fractions are worst-case exact minima under separate uniform sampling of pairs and probes, respectively. Equality in either requires all t_a charged and full reciprocity B(t_a,b)=B(t_b,a) on silent pairs.

For attainment decompose V into four orthogonal anisotropic planes with ordered basis pairs

    (1,2), (27,46), (29,39), (104,148).

Take P sending each pair u,v to v,u+v and extend linearly. It preserves q, satisfies P²+P+I=0 and has adjoint P* = P⁻¹ = P+I. Also B(Pa,a)=q(a) by summing the plane identities. Hence t_a=Pa attains both minima simultaneously.

## IV. All optimizers and the loss of braid coherence

The following finite rank step is part of the proof. In 960 unknown binary coordinates t_a, form the 120 rows B(t_a,a) and 3,780 rows B(t_a,b)+B(t_b,a) for distinct silent pairs. [Exact elimination](descent.py) gives rank **813**. Each row uses the actual profile of the second argument in the eight columns of the first. Elimination repeatedly cancels the leading bit with its stored pivot until zero or a new pivot, preserving the span at each step. Thus the nonempty affine square-and-reciprocity system has dimension 147.

All solutions therefore have the form

    t_a = Pa + u_a a,    B(Pv,v) = q(v) for all v,    u_a ∈ F₂.

Indeed these are solutions by polarization. There are 28 free linear-map parameters because differences of the bilinear forms B(P·,·) are arbitrary alternating forms. The 120 extra bits u_a have precisely one redundant common shift, replacing P by P+I. To see that there is no more redundancy, a linear difference carrying each a into its own line is diagonal on the axes. Its diagonals agree across every hot edge by applying it to the charged sum. Connectivity gives a scalar. Thus this family fills dimension 28+120−1=147.

Now q(t_a)=q(Pa) since B(Pa,a)=q(a). Equality in III therefore forces q(Pa)=q(a) for every charged a. Evaluation on these masks of the 36 squarefree monomials of degrees one and two has rank **36** by the second elimination in the replay. Consequently P is an isometry. Polarization gives P+P*=I, so P²+P+I=0. Conversely these isometries have B(Pv,v)=q(v), since Pv+v=P²v. They all work.

There are 4,480 choices of P. Choose an ordered basis by recursively selecting a charged vector and a hot charged partner in the orthogonal remainder. The possible first-vector counts are 120,36,6,3 and the partner counts 56,20,2,2. The counts follow from the rank and Arf type of each remainder, which alternate in type as an anisotropic plane is removed. Each such basis defines P as in III. For fixed P exactly the first-vector choices remain, since the partner must be its image and the orthogonal complement is P-stable. The quotient is 56·20·2·2. Accounting for the redundancy gives **2,240·2^120 optimal sign systems**.

For a hot pair, the canonical lifts obey the braid identity by expanding the quaternion products. In the corrected lifts transport each character back to the input along the preceding letters. Taking the difference between the two paths gives character vector

    t_a + t_b + (1+B(b,t_a))a + (1+B(a,t_b))b.

Pairing this vector with a and b gives zero by the square equations, hence the braid passes iff t_a+t_b belongs to their plane. At any optimum this is equivalent to P(a+b) lying in the plane. Since P has no nonzero fixed vector, this requires the plane to be the orbit triple of a+b, together with zero. Conversely any such triple passes all three braids. There are exactly 120/3=40 such planes, leaving 1,080 with all three braids broken. Thus the extremal commuting repair carries a distinguished partition of the charged bank into Q₈ planes.

## Scope, provenance and reproducibility

* R. L. Griess, Jr., [Automorphisms of extra special groups and nonvanishing degree 2 cohomology](https://doi.org/10.2140/pjm.1973.48.403), Theorem 1 and §4, is a classical nonsplitting precedent for the extraspecial automorphism extension. Here the contribution is the local charged-only parity witness, its forcing of full history ambiguity for these menus, and the quantitative optimization and equality classification. No claim of worldwide priority.
* Master [LIFT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f4b5190780121b9514441a9930b518e94a4ac40c/new/master-unification/routed/LIFT.md) studies an auxiliary order marker. [TRANSPORT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f4b5190780121b9514441a9930b518e94a4ac40c/new/master-unification/routed/TRANSPORT.md) prices transported character support. Here product preservation on the charged mask algebra forces all 256 **differences of words**, even with no selected character pair per direction. A character, a scalar sign on a lift, and a source history are distinct. The [inflated cubic](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5647ae989323378bb669a388ffa630945ce1498/new/joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md) lives in degree three and does not follow from this degree-two extension obstruction alone.
* Run `python3 -B descent.py` and `lean SignedDescent.lean` in this directory. Lean 4.22.0 was used. Python cross-checks the Lean row chart and witness membership, computes closures, both ranks, all directed counts and probe weights, then evaluates the attaining action on every charged probe of every relation. With n actors of r-bit grade, direct relation replay is O(n³) signed table lookups. Elementary elimination on O(n²) rows of nr bits takes O(n⁴r²) bit operations as a loose dense bound. This is polynomial in the explicit bank size, which itself may be exponential in r.
