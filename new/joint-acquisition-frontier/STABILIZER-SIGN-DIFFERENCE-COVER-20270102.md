# Critical binary exponential becomes a signed carrier difference-cover law
A second consequence of the [nonfree signed orbit theorem](NONFREE-SIGNED-ORBIT-20270102.md). This joins the original critical cover, charge-constrained geometry, master signed memory and standard combinatorial complexity through one exact optimization, rather than analogy.

## 1. Actual source-stabilizer sign choices select affine supports

Let K be an elementary abelian binary group with projective commutator form β, radical R, and rank β=2s. Consider a fixed profile p whose actual source fibre has K-orbits with stabilizers L_i. Give each orbit a minimal internal irreducible projective representation of L_i (degree 2^{rank(β|L_i)/2}), and allow its permitted central character to be selected. Fix a phase convention for central elements, so twisted irreps of K are indexed by the affine character space of R. This character space is a torsor for R*; choose an origin only to express it as F₂ vectors.

**Exact support rule.** The K-irreps occurring in the representation induced from a chosen L_i irreducible are exactly the central characters of K whose restriction to M_i=L_i∩R agrees with its prescribed character there. Consequently each orbit contributes an affine coset of M_i^perp in R*. The compressed memory cost of the combined fixed profile is

D = 2^s · | ⋃_i (v_i + M_i^perp) |.

If choices of the L_i constituent are unrestricted, the minimum is the minimum union size of one affine coset of each annihilator, times 2^s. Physical sign constraints may restrict these choices, and actual construction costs are separate.

**Proof.** Twisted irreps of a finite binary projective group have degree 2^s and are classified by a central character of the radical. On an irreducible the trace of a group basis element outside R vanishes: conjugation by a group element having commutator −1 negates it. On R the trace is 2^s times the central scalar. The same properties hold for an L irrep with its own radical and degree. For the restriction of a K irrep ρ to L, the multiplicity of an L irrep τ is the inner product of their projective characters with the same multiplier, explicitly
|L|^{-1} Σ_{l∈L} tr ρ(l) overline{tr τ(l)}.
This follows by averaging the conjugation action on Hom(τ,ρ|L), an ordinary representation because the multipliers cancel; the average is the projector onto intertwining maps. Only l∈L∩R contribute, since R∩L is contained in rad(β|L). The sum is zero unless the central characters agree there; if they agree, it is the strictly positive number 2^{s+s_L}|M|/|L|. By the nonfree induction formula this is exactly the support criterion. Every compatible character of M extends to the radical of L (relative to a fixed projective convention) by finite binary linear algebra, so every indicated coset can be selected as far as the algebraic local character constraint is concerned. Apply the nonfree block dimension sum. QED.

The union need not be minimized by aligning all supports through a single common character. This matters because one cannot freely combine individually optimal sign/reference choices into a globally optimal phase convention.

## 2. Critical exponential as a difference-cover problem

Take β=0 and K=F₂^r. Every profile is fixed (one common colour). For every nonzero a∈K*, make one actual source orbit K/L_a of two cases, where L_a=ker a. Its ordinary stabilizer character is a selectable scalar sign. The K action itself has genuine fixed cases within each orbit for its corresponding subgroup. There are 2(2^r−1) actual grades/cases in this abstract bank; no source-free uniform whole-bank action is stipulated.

Inducing a character from L_a to K supports exactly two K-characters {v,v+a}. Therefore a common set S of retained character sectors is sufficient exactly when S+S=K*. The exact minimum reusable signed dimension (under selectable stabilizer signs) is

D_min(r) = min{|S|: S⊆F₂^r, S+S=F₂^r}.

**Proof.** Any actual orbit must contribute a pair of characters with difference a, and the union must contain each such pair. Conversely, for a difference cover S choose one pair in S for each a, use their common restriction to L_a, and induce. The union of supports is contained in S. QED.

Every unordered pair produces at most one distinct nonzero difference, hence
D_min(D_min−1)/2 ≥ 2^r−1.
For an upper bound split K* into complementary coordinate subspaces U,W of dimensions floor(r/2),ceil(r/2), and take S=U∪W: every element is a sum of two members. Thus
ceil((1+sqrt(1+8(2^r−1)))/2) ≤ D_min(r) ≤ 2^floor(r/2)+2^ceil(r/2)−1.

The minimum is Θ(2^(r/2)), even though the historical critical full nonzero report set has size 2^r−1. This is not an improvement of the original exact classical report lower bound: the pair differences are still all present, and the task is a different, genuinely specified sharp signed carrier on a nonfree bank. It is an exact square-root-scale relationship between the critical family and a resource that can realize all required pair differences by shared signed sectors. Computing the minimum is a finite combinatorial optimization, not claimed polynomial or proven #P-hard by this argument. The master's own succinct #P theorem remains separate and exact.

Exact low-rank values:
- r=1: 2.
- r=2: 3, witnessed by {0,1,2}; aligning every required support through one common character instead requires all 4.
- r=3: 5, by the lower bound and complementary-subspace construction.
- r=4: 6, by the following exact charge connection.

## 3. Charge generates the optimal r=4 support

Let q be plus-type quadratic charge on F₂^4, with nondegenerate alternating polar, and S=q⁻¹(1), |S|=6. For every nonzero d, quadratic character cancellation gives

|S∩(S+d)| = (2^r−2σ2^(r/2))/4.

To prove it, expand the product of indicators (1−(−1)^q(x))(1−(−1)^q(x+d))/4. The first two signed sums are S_q=σ2^(r/2); the remaining correlation is Σ_x (−1)^{q(x)+q(x+d)}=(−1)^q(d) Σ_x (−1)^B(x,d)=0. Thus at r=4, σ=+1 the intersection size is 2. Each nonzero d is the sum of exactly one unordered pair of q=1 characters. This is a perfect 15-difference cover with six sectors and attains the lower bound binom(6,2)=15. With q(a,b)=a·b in bit-pair coordinates one example is {3,7,11,12,13,14} (bit pairs (0,1),(2,3)). Each of the 15 unordered pairs gives a different nonzero grade.

This is the same quadratic signed geometry underlying the 120-grade rank-eight construction and its tight frame. Known finite difference-set/combinatorial ingredients underlie the count; the new composition is the exact translation of nonfree signed memory with selectable stabilizer phases into the critical difference-cover problem. Charge here gives an optimal support on a concrete small bank, not an unrestricted physical derivation or a claim that larger-rank quadratic sets are size-optimal difference covers.

## 4. Why it matters to the whole program

The original critical binary exponential counts differences that must appear. The master theorem counts the jointly required irreducible signed sectors; our nonfree extension forces those sectors to depend on actual source stabilizers. In this new family the critical differences are exactly the relative signs between retained sectors, and charge supplies a perfect minimal realization at rank four. Thus an additional bridge connects combinatoric distinction, signed phase, geometric charge and exact sharp memory cost. A free uniform phase or unnecessarily requiring all supports to share one common reference would obscure the optimum.

The open next problem is to derive which stabilizer characters are actually admissible from the original native 32-word operations, source binding and charge, rather than letting the compiler select them arbitrarily. If the actual constraints force an aligned/global character, the resource cost can increase from Θ(2^(r/2)) to 2^r in this family; the exact alignment condition is that every support contain a common character, forcing that character plus every nonzero difference. If the native system can construct the nonaligned charged supports with lawful causal cleanup, it realizes the smaller cost. This is a sharp experimental and formal discriminator, not a prior promise that native operations can achieve it.

The theorem assumes finite twisted group operators and their sharp spectral reads. It does not establish physically observable signed memory, unbounded complexity advantages, or an emergent Hilbert or probability law. The canonical difference-cover problem itself is classical; compare related known results before external novelty claims.
