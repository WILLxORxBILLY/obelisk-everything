# Force, entropy, and reuse: an exact Grassmann-code frontier

## Prior-art correction and opportunity

[Holdout](Holdout.md)'s alternating-form evaluation code is precisely the binary Grassmann code C(3,q). Each independent triple determines a unique 3-space; over F2, the nonzero determinant of a change of basis is always 1, so its 168 ordered bases give identical evaluations. After choosing one coordinate per 3-space, this is the Plücker projective-system code. The minimum-distance and decomposable equality characterization are **known coding theory**, not a new code or minimum-distance theorem; see Nogin, [Spectrum of Codes Associated with the Grassmannian G(3,6), 1997](https://www.mathnet.ru/eng/ppi366), and Ghorpade–Lachaud, [Higher Weights of Grassmann Codes](https://www.math.iitb.ac.in/~srg/preprints/Lweights.pdf), §§2–4. Our q=6 census reproduces the old five-weight spectrum multiplied by 168. Datta–Dutta's [2026 revision](https://arxiv.org/abs/2508.18844v2) computes the second weight; Khaneja–Singh's [September 2026 preprint](https://arxiv.org/abs/2609.04916v2) gives the second-weight classification. [Point-line majority decoding](https://arxiv.org/abs/2001.06278) is another direct source. We should exploit these results instead of rediscovering them. Our held-out confidence/operational accounting is a separate application. The comparison below is a reduction in Obelisk's declared model, not a priority claim.

## 1. Exact force-entropy correspondence for any affine calibrated fibre

Let F=C0+L be a nonempty affine space of calibrated cubic forms, residual dimension a, on a public rank-r nonalternating metric space with fixed unit. A difference is an alternating three-form on the q=r−1 quotient as in [Certification-gap](Certification-gap.md). Assume uniform conditional probability on all 2^a members of F. For a declared legal menu of scalar triples, each question is a linear functional of the free parameters plus a constant. It is forced iff the functional vanishes on L, and otherwise has exactly balanced outcomes. This is the Dec 21 nonempty-fibre force criterion in the present setting. On the uniform independent-triple menu, evaluating L produces an a-dimensional subcode of the binary Grassmann code. Its support consists exactly of all unforced questions. Thus

    expected conditional Shannon entropy = support(L)/N
    maximum forced fraction over dimension-a affine fibres = 1 − d_a/N

where N=[q choose 3]_2 and d_a is the generalized Hamming weight. The expected optimal error predicting the answer without another query is half the first expression. With the signed answer X∈{−1,1}, the mean conditional variance is also the first expression: each conditional mean is 0 or ±1. In the December compression model with P conditioning on the declared record and question, D=PT(I−P)TP, T multiplying by X, has exactly this mean. This does not identify the entire continuous entropy geometry with the Grassmann code. The equality is conditional on the specified uniform affine fibre and query law.

The known generalized weight formula (Nogin, as stated/proved by Ghorpade–Lachaud §4) gives, for 1≤a≤max(3,q−3)+1,

    d_a = 2^{3(q−3)}(2−2^{1−a}).

This is an exact forced/unforced envelope over all affine calibrated fibres of that dimension, not necessarily over fibres accessible under a restricted physical menu. With a restricted menu, evaluate the same code on that menu, including its actual weights/duplicates, and compute its support. The attainable residual dimensions and support may differ; equality requires available scalar probes that produce the desired fibre. In the full uniform affine experiment without further restrictions, an initial record may simply impose the needed linear constraints. No free physical query or uniform physical frequency is supplied.

## 2. Much stronger dimension law for families closed under arbitrary same-frame Boolean continuations

Use the precisely scoped four-frame theorem of [OBL Report 17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8ae8895e9f8544b79f5272766e5e8bdbb7f05cc/new/fork-beal/after/reuse/FOUR.md): for an affine parameter family of genuine reusable frame products, affinity for every fixed vector circuit of constants, XOR, unit and same-frame multiplication with linear final readout is equivalent to affine atom incidence. It excludes branches on released values, cross-atom transformations and changes of frame. This equivalence, with its published written proof and supporting Lean, is our input.

**Dimension theorem.** In an r-dimensional space the largest dimension a of a composition-affine family is exactly floor(r/4).

Proof: atom indicators are affine Boolean functions of the parameters. Distinct nonorthogonal atoms cannot occur together, hence two nonconstant indicators for nonorthogonal atoms must be complements. Fixed atoms are orthogonal to every possible changing atom. Group all changing atoms by the nonzero linear part of their indicators. Different groups are mutually orthogonal, and each group chooses between two disjoint orthonormal lists according to its one affine bit. These lists span the same subspace: each list in a frame occupies the complement to the other groups and fixed atoms, and every alternate-list vector is orthogonal to those other groups. The two choices in one group must be genuinely distinct. Dimensions 1,2,3 have only one unordered orthonormal frame for their nonalternating metric (the only alternative odd vector in dimension three is the characteristic vector, with alternating orthogonal complement). Every group therefore costs at least four dimensions. The switch linear parts span the a-dimensional parameter dual, since otherwise the frame and cubic would be unchanged under a nonzero parameter shift. At least a groups exist, so r≥4a. Conversely split into a independent orthogonal 4-blocks, use identity vs the I+J4 orthogonal complement frame in each and retain leftover fixed axes. All atom indicators are affine, and the four-block cubic differences are nonzero. This attains the bound.

**Exact count at maximum dimension through a prescribed reference frame.** Let M_s be the unordered frame count in rank s, M_0=1 (formula in [Quadratic-acquisition](Quadratic-acquisition.md)). A disjoint second frame in an s-block can be chosen in

    D_s = sum_{j=0}^s (−1)^j binom(s,j) M_{s−j}

ways by inclusion–exclusion on shared reference atoms. At a=floor(r/4), there are exactly a changing groups (each needs≥4 dimensions) with independent switches. Starting from a fixed reference, the groups are uniquely recovered from atom indicator linear parts (or their common kernel), and the unaffected reference atoms are fixed. Hence the number is the sum over unordered disjoint blocks of reference axes, each size≥4 and with exactly a blocks, of the product of the corresponding D_s. In particular when r=4a it is exactly

    r!/(24^a a!).

Rank 8 has exactly 35 maximal planes through the reference, agreeing with the published enumeration. Rank 12 has 5,775, rank 16 has 2,627,625. This counts *families of mathematical frame tensors*, not installed devices or physical histories. It uses the cited four-frame theorem; the count and dimension deduction are explicit here.

## 3. The sharp entropy envelope inside composition-affine families

Sample independent uniform x,y,z in the full r-space, choose a uniform unknown parameter p, and ask its scalar product. After subtraction of the known reference answer, the scalar is B·p. For each changing orthogonal group i, its nonzero alternating local cubic difference evaluates to a bit E_i on that group's portions of x,y,z. These bits are mutually independent (the three full vectors are uniform in direct-sum coordinates), and each has probability p_i between 21/64 and 1/2 of being one. The lower bound is the decomposable extremizer of the Grassmann distance on uniform unconditioned triples; the upper bound follows by taking the last leg uniform. The row vector is B=sum_i E_i l_i for switch linear parts l_i.

Select a independent l_i. The distribution of their sum has largest atom at most (43/64)^a because each factor has largest probability ≤43/64. Convolving with the independent other groups cannot increase the largest atom. Thus

    Pr[B ≠ 0] ≥ 1−(43/64)^a.

This is attained by the a independent 4-block complement switches (every p_i=21/64), with other axes fixed. It is **sharp for every feasible a≤floor(r/4)**. If instead sampling uniformly independent triples on the unit quotient, all dependent triples give B=0; divide this expression by P_q=(1−2^−q)(1−2^(1−q))(1−2^(2−q)). The uniform parameter means H(answer|question)=Pr[B≠0], and the same bound is the sharp minimum mean conditional variance and twice the best prediction error for this family class. In other words, a particular form family with guaranteed compositional affinity exposes much more unavoidable uncertainty as independent switch dimension increases than the unconstrained Grassmann weight bound alone. No claim about physical query law, feedback, or arbitrary continuations beyond the stated same-frame class.

More strongly, if a receiver retains k independent *linear* bits of the parameter (0≤k≤a), each resulting fibre is uniform and composition-affine of dimension a−k. Exactly the same sharp lower bound applies with a−k, attained by retaining k of the independent 4-block switches. This gives a joint sharp force/entropy/linear-memory law on the minimal reusable family.

## 4. Nonlinear compression defeats the linear-memory optimum for prediction, but not for entropy in a concrete fixture

Now fix rank eight with two independent 4-block switches, uniformly distributed p∈F2². Store at most two classical labels (one capacity bit) by an arbitrary deterministic map before learning the question. Subsequent questions sample the same uniform triple, not chosen by the receiver. For independent ambient triples the query row B has independent Bernoulli entries with parameter ρ=21/64. Let w=2ρ−ρ².

There are just seven nonconstant unordered two-cell partitions of four possibilities. The three balanced 2+2 partitions are affine; a single-coordinate partition leaves conditional prediction error ρ/2, Shannon entropy ρ and compression defect ρ. The parity partition has error ρ(1−ρ), entropy and defect 2ρ(1−ρ), so worse here. The four singleton-vs-three partitions have, for every nonzero B, one wrong answer in the three-member cell out of four total equiprobable parameters, giving

    error = w/4,
    conditional entropy = (3/4) h₂(1/3) w,
    mean conditional variance = (2/3) w.

Constant storage cannot improve either optimum. Therefore the optimal deterministic one-bit predictor is nonlinear, with exact improvement ρ²/4 over the best linear record, while the best Shannon entropy and variance are achieved by the linear record. For uniform independent triples in q=7, divide all three objective values by P_7 to condition away guaranteed zero rows. Numerically:

|One-bit record|Best prediction error|Conditional entropy|Mean signed variance|
|---|---:|---:|---:|
|Linear coordinate|0.1733976801|0.3467953603|0.3467953603|
|Singleton vs other three|0.1449496232|0.3993199055|0.3865323286|

This exact separation connects Obelisk's force logic, entropy/conditional variance, memory and decision-game cost **on one fixed reusable geometric family**, without importing a fresh hidden carrier or changing the geometry. It shows why optimizing entropy alone may choose a different receiver than minimizing actual prediction errors. It does not contradict the affine-fibre equality: the three-element posterior is nonaffine. The two-label task is classical deterministic capacity accounting, not a quantum optimum. Extending this to arbitrary rank, nonlinear/quantum receivers, worst-question guarantees, ordered physical continuations and controlled query menus is an immediate high-leverage research program.

## Replay and status

[force-grassmann-check.mjs](force-grassmann-check.mjs) evaluates exact anchored family counts through rank 20 (integer formulas, not a full frame census) and exhausts every deterministic one-bit partition for the rank-eight decision fixture. [force-grassmann-checks.json](force-grassmann-checks.json) records the results. The new proofs above are written deductions using the peer four-frame theorem and known Grassmann weights; they are not independent Lean or physical verification. No publication priority is asserted.
