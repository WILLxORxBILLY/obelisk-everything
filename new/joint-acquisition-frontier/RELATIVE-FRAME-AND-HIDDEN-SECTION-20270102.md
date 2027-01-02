# Deeper structural synthesis: relative frame rigidity and the critical exponential of invisible productive capacity

2027-01-02 03:10 UTC. Two additional exact mathematical reductions, written proofs and exact executable checks, with named working interfaces. No new Lean, physical-actuation, or literature priority claim. Complements the [02:56 whole-program assessment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c789bca93394fd141b62cc32b9bd7b2ed0684dab/new/joint-acquisition-frontier/WHOLE-PROGRAM-ASSESSMENT-20270102-0256.md).

## 1. The geometry–logic–computation problem is a sequence of quotients, not one equality

The original December21 force/orthogonality law declares that an answer is possible from a record precisely when constant on every attained fibre. That has an important stronger application: distinguish a law, an abstract geometry or relation, an installed orientation of that geometry, its signed operator lift, and actual causal history. Equal observable records can identify one without identifying the next. The actual route is to derive the fibre and its minimal repair each time. A recurring gap in the newest work is *which two measurements refer to the same object*, not merely whether the numerical results agree.

Three existing proofs demonstrate the hierarchy:
- [Geometry identifiability](https://github.com/WILLxORxBILLY/obelisk-everything/blob/205315ff8f069cc7f62ba44630e46e5d85cb8e47/new/geometry-identifiability/README.md) shows three distinct eight-place shapes with the same 120 positive closure and common five sites. Unknown *shape* does not follow even from complete charged generated population.
- [Source binding](https://github.com/WILLxORxBILLY/obelisk-everything/blob/91eb665ace07d58bde5d238b1f445ea17c336891/new/site-binding/Binding.md) gives exact observable equivalence criterion and substitution countermodels.
- [Quaternionic common reference](https://github.com/WILLxORxBILLY/obelisk-everything/blob/93fe36cb4052e4a806e7f5981b0280e425f7d1b1/new/quaternionic-descent/COMMON.md) distinguishes the signed lift group from grade group; phase and free kernel frame service do not follow from unsigned orientation.

Below is an exact repair of the intermediate *relative orientation* problem, then a distinct all-size theorem on *hidden productive state*. Both are deterministic incidence, without imposing probability or continuous geometry.

## 2. Theorem A — minimal relative grade-frame calibration

Let (V,q) be a binary quadratic space with nonsingular polar form B and dimension d. Fix an ordered basis e_1,...,e_d of the declared shape. An unknown ordered frame is F(e_i), where F ranges over the full orthogonal group O(q). The permitted external read panel consists of fixed calibrated grades r_1,...,r_m, and a complete row of binary comparisons B(r_j,F(e_i)) against every labelled resident of the unknown frame. All read values exact. No reading directly returns F, shape, phase, rank or actual historical source. Let U=span r_j and W=U^perp.

**Exact criterion:** the complete panel distinguishes every F if and only if either W=0, or W is a one-dimensional singular line.

**Proof.** Equality of the complete panels for F and G is equivalent, by nonsingularity and because the e_i span, to F^(-1)r_j=G^(-1)r_j for every j. Thus GF^(-1) fixes U pointwise. The ambiguity is exactly the pointwise orthogonal stabilizer of U. It is trivial if U=V. If W contains a charged v, the nonidentity transvection T_v(x)=x+B(v,x)v preserves q, fixes U, and yields identical read tables. If W is totally singular and has dimension at least two, choose independent v,w∈W. The transform

    x -> x+B(v,x)w+B(w,x)v

is nonidentity, fixes U, preserves q because q and B vanish on W and the two cross terms cancel, and squares to identity. It also supplies an indistinguishable pair of frames. Hence any W of dimension at least two fails (charged or totally singular exhaust possibilities).

Finally suppose W=span s, q(s)=0. An isometry M fixing U differs from identity by a linear map into W: B(u,Mx)=B(u,x). Since M−I vanishes on the hyperplane U=s^perp, necessarily Mx=x+λB(s,x)s. For λ=1 and B(s,x)=1, q(Mx)=q(x)+1. So λ=0. This proves the iff. ∎

More generally if W is totally singular of dimension c, the stabilizer is precisely additive matrices x↦x+Σ_(i,j) A_ij B(w_j,x)w_i with A alternating in the binary sense. Same argument for q gives precisely symmetric zero-diagonal A, and invertibility follows from the square-zero correction. Thus there are 2^{c(c−1)/2} grade orientations left invisible under that read panel. This shows the exact critical exponential for this residual symmetry family, not a claim about arbitrary physical histories.

### Actual original eight, exact charged-preparation cost

The original q(e_i)=1 and B row masks (22,41,73,134,97,146,148,104) obey B²=I. Their B-duals have q=1 and the same comparison table. Therefore:
- Six or fewer fixed readers fail, even if arbitrarily chosen, by the theorem.
- Any seven original readers leave a charged dual missing direction. They fail.
- At most one positive production also cannot attain a valid seven-reader panel. If six original and one new positive pair sum are used, that sum either replaces one omitted original direction, leaving a charged dual, or uses both omitted directions. In the latter case the missing direction is the sum of their duals, charged because the positive pair compares to one. Fewer than seven independent readers fail.
- **Two positive productions suffice and are necessary at the seven-reader optimum.** Produce mask 3=1+2, then 11=3+8. Take readers (2,4,16,32,64,128,11). Directly W={0,144}, q(144)=0. Thus seven fixed charged rows and 56 stipulated binary comparisons determine every oriented frame of that fixed shape. This does not assert 56 is globally minimum scalar/adaptive query cost.

Exact checker [relative-frame-calibration-check.js](https://github.com/WILLxORxBILLY/obelisk-everything/blob/292f449d39c2f0fed52198f614921de0c9859be5/new/joint-acquisition-frontier/relative-frame-calibration-check.js):
- 8 zero-production and 432 one-production seven-reader choices (count includes duplicates), all ambiguous; 28 six-original panels.
- All 10795 binary two-spaces checked, each has a constructive nontrivial pointwise stabilizer: 9220 charged, 1575 totally singular.
- The witness [3,11] uses actual B-positive productions. The singular residual transvection is not an isometry. Native .obl enactment not yet run.

### Signed lift and source identity

For the declared signed grade group G_q, two product-preserving lifts of one orthogonal F differ by a character in V*. This is because the two sign cochains' difference has zero coboundary, hence is additive. Conversely adding any character gives another lift. The actual signed action group in Quaternionic Descent has all 256 such kernel elements. Consequently after fixing grade orientation, grade-only reads leave **exactly 256 (eight bits)** signed alternatives if no sign responses are supplied. If the signed images of the seven independent reader grades are also accurately read relative to a fixed convention, two character alternatives remain; one additional independently calibrated signed bit outside that span is necessary and sufficient. This is a mathematical sign-orientation task, not a native physical phase/occurrence witness.

The full plus-type original grade group has order 348,364,800 (using the published group calculation); its ordered frame takes 29 fixed binary coordinate bits as an unrestricted label. The full signed action group then needs 37 bits. The minimum 61,440-element common reference of the existing construction is a **different action on a smaller state space**, whose character kernel is free but whose full group stabilizer is allowed; its 16-bit state does not identify the entire signed group element. Neither 29 nor 37 bits are minimum physical read count.

This gives a rigorous lower bound and repair for a shared relative frame. It does not establish that a reader is attached to the historical bearer, or that a contact occurred. Two observationally equivalent actual occurrence histories may share even a completely and correctly calibrated grade/sign frame.

## 3. Theorem B — critical exponential for hidden productive capacity

Start with the new [Finster 182 proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/878174fb39aa1e7b679503288ec22baffc2f1f59/new/open-exploration-20261228/finster/coherence27/lifts/README.md), not independent assumptions about a demicube's measure. The supplied expression geometry identifies a row t in E=F2^n, with n even, nonsingular alternating omega and quadratic refinement Q. Each row has two underlying charged lifts, indexed by bit b; the published abstract model has

    x(t,b)=a+t+Q(t)d+bw,
    B(x(t,b),x(u,c))=Q(t+u)+b+c.

Here d and w are separate radical directions relative to E and have the pairings declared in 182. The entire section b=f(t) is hidden from the projected sign geometry. For n=4 this is exactly the native demicube bank; larger n are the abstract extension, not a proven larger native physical register. Finster 182 proves the nonsaturating sections are exactly f(t)=ell(t)+c or Q(t)+ell(t)+c, with saturated size 2^(n+2)−1 otherwise. The following strengthens and makes the all-size certification explicit.

**Theorem B.** Put N=2^n, n even and at least four. Among the 2^N hidden lift assignments with identical projected expression geometry, exactly 2^(n+2) are nonsaturating. Their table code C=RM(1,n)+span Q has dimension n+2 and minimum Hamming distance

    d_C = 2^(n−1) − 2^(n/2−1).

The minimal number of binary linear interrogations of the hidden copy table sufficient to decide nonsaturation, even adaptively in the worst case, is exactly

    N−n−2.

All these tests can be chosen on four distinct points of one affine isotropic two-plane each; no nonzero linear check constant on all good sections has support below four. Any failed such check gives a **two-positive-production witness** of a second copy in one row and hence saturation. Two is exact for the first duplicate on a one-per-row initial bank with no other grades. Any nonzero change of fewer than d_C copy positions in a good section guarantees saturation. No distribution needed for any of these claims.

**Proof of local certificate without a polynomial assumption.** Use the check

    f(t)+f(t+h)+f(t+k)+f(t+h+k)=0

for independent h,k with omega(h,k)=0. This is necessary for f=affine+alpha Q. Conversely define g_h=Delta_h f for h≠0. Every such plane test forces g_h to be invariant under all translations in h^perp (h itself and zero already leave g_h invariant). It is therefore constant on each of two cosets; g_h(t)=g_h(0)+alpha(h) omega(t,h). Commutativity of differences shows alpha(h)=alpha(k) whenever omega(h,k)=1. That graph on nonzero vectors is connected, since two different orthogonal vectors have a common neighbor by nonsingularity. Hence alpha is constant. Subtract alpha Q: every first difference is constant, so the result is affine. This proves the code characterization by local parity checks for arbitrary f.

The code has dimension n+2 because Q has nonzero polar form. Its n+2 independent freedoms imply rank N−n−2 for all these checks, and ordinary elimination selects exactly that many original four-point checks. This generates a minimal parity certificate from the allowed incidence law, not just a fitted lookup table. Any accepting adaptive transcript of fewer than N−n−2 parity bits has an affine solution fibre of dimension greater than n+2, hence it contains a bad section. For minimum support, a row annihilating constants must have even weight; a weight-two row cannot annihilate all linear functions since its two coordinates are distinct. Weight-four rows annihilate constants and linear functions precisely when their distinct points form an affine plane, and they additionally annihilate Q precisely when the two directions are orthogonal. This proves optimality and exact characterization of the elementary test type.

The distance follows by the standard quadratic Gauss-sum calculation: every nonaffine section Q+ell+c has weight N/2±sqrt(N)/2, and every nonconstant affine section has weight N/2. All resulting distances are between differences of codewords. A nonzero error of weight below d_C therefore leaves the code, forcing saturation; an error of weight d_C can remain good.

**Constructive native witness from a failed test.** For a nonzero parity square t,t+h,u=t+k,u+h with omega(h,k)=0, Delta_h f(t) and Delta_h f(u) differ. Rename t,u so the first derivative equals 1+Q(h), which yields a positive hit of x(t,f(t)) and x(t+h,f(t+h)). Their produced nonsensitive grade is y(h,Q(h)+omega(t,h)) in 182's coordinates. As omega(u,h)=omega(t,h), this y hits x(u,f(u)) and its sum gives the other lift x(u+h,1+f(u+h)), because the second derivative has the opposite value. A hit of the two copies then gives w and w toggles every sensitive copy. Under one-per-row initialization a single hit of two initial sensitive profiles has nonsensitive grade, so two hits are necessary to create the first extra copy. With all N initial profiles the full saturation requires exactly (2^(n+2)−1)−N=3·2^n−1 successful new births, not counting answers, failed attempts, storage or actual dispatch. This uses the reachability proof in 182; actual time, liveness and sensor authority are not implied.

### Replay and critical scale

The [checker](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cf4338b1bff84bcd3c98857d8a3733465b1c2af9/new/joint-acquisition-frontier/hidden-section-critical-certificate-check.js) constructs the basis tests, verifies rank and all codeword weights on both standard plus/minus types. It exhausts all N=16 sections and all bad two-hit witnesses for both types. For larger n it stops elimination at proven rank, not exhaustive enumeration of all 2^N truth tables. The plane-count formula is (N−1)(N/2−2)(N/4)/6. Dimension-two is a degenerate boundary for the statement: all 16 sections good, zero checks and distance 1.

| n | Hidden row count N | Good sections | Minimal local checks | Minimum distance |
|---:|---:|---:|---:|---:|
| 4 | 16 | 64 | 10 | 6 |
| 6 | 64 | 256 | 56 | 28 |
| 8 | 256 | 1024 | 246 | 120 |
| n | 2^n | 2^(n+2) | 2^n−n−2 | 2^(n−1)−2^(n/2−1) |

For the actual n=4 bank both polar types gave 65,472 bad of 65,536 and all 65,472 two-hit witnesses per type passed. Earlier native 182's exact 28,31,36,63 classes remain unchanged. For n≥6 these are checks of abstract quadratic model and code, not larger native hardware proofs.

**Meaning for Obelisk:** the *row label* has n bits, while a complete unseen table has 2^n independent copy choices. Being able to recognize a low-production-capacity section costs 2^n−n−2 access operations in this linear menu, despite identical geometry at every row. Under separately declared uniform counting the hidden configuration uncertainty is N bits, and restricting to good sections leaves n+2 bits, not the entropy of the row distribution. This links the original critical binary exponential, orthogonality/force, actual F18 closure, deterministic differential constraints, and computation. It is not an exponential time lower bound in the explicit table length N, which is itself already exponential in n. The work to read hidden bits and execute the two hits must be paid. Code RM/affine-distance and orthogonal plane theory are classical; new value is the exact all-size certificate with direct native production witness in the declared Finster section model.

## 4. What the five newly completed lanes now imply

These exact latest receipts were read after the first broad assessment:
- **Explain current state and priorities**, [Finster27, 878174fb](https://github.com/WILLxORxBILLY/obelisk-everything/blob/878174fb39aa1e7b679503288ec22baffc2f1f59/new/open-exploration-20261228/finster/coherence27/Handoff.md): 222-ray 7/172 theorem, 18 equality populations in fixed coordinates; unrestricted crossing open. Its hidden demicube fibre is the basis of Theorem B. Geometry may be identical while native productive capacity changes under one hidden copy.
- **Review Codex Sessions**, [FD1–FD7, 455724bf](https://github.com/WILLxORxBILLY/obelisk-everything/blob/455724bf9d88228cf184f3218dd6e4f42b480659/new/future-descent/Proof.md): on actual observable future quotient, uniqueness/totality iff S∘M=M∘(S,S) and current native answer matches; original 12 phases need 15 extra to get 27 futures; min 5 bits, 6 tests, 4 residents allowing misses versus 10 all positive. Exact supplied coherent joint price 28/81 vs independent sequential upper14/41, with two forward bits and supplied shared selector. This is a genuinely compositional theorem with explicit conditions, not primitive liveness.
- **obl research**, [Report28, 4bad7023](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4bad7023373d42aa6f21c87c948327701088651f/new/fork-beal/after/shared28/REPORT.md): if receiver with stable width w uses at most w+1 products under one-error panel, it factors through w clean linear readings. Exact fixed affine read/stable-width/product prices: 13/8/10 for live keys, 17/11/13 for packets; one extra output bit reduces one product. Historical F08 seven-bit problem exactly 3 products and all-size SAT suffix-bank |S|+a+b−4 under specified model. Distinct from Blueprint's nonlinear query menu. Finite precision, uniform cost and ordinary complexity edges are now concrete, not resolved P vs NP.
- **Ground in Obelisk research**, [Exterior19, 0289020d](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0289020d3a8a3371f5e6d8a3acce6f5a5d1ed357/new/paper-frontier/19/README.md): any four-dimensional real orthogonal solution on all charge-zero active transitions transports a complex structure up to sign, with one orientation-history bit. Direct signed-grade telescoping cannot provide that character. Four vs eight physical/real realization remains open. This is a bridge to the separately required signed reference, not identical to Theorem A.
- **Review Symmetry and Entropy Papers**, [Checkpoint22, f5eb6f68](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f5eb6f6862ebbad503b3ae14b1d78aabc45332ab/new/paper-frontier/22/Handoff.md): B(12) lower149 upper169, seven-turn missing-radical rigidity, linear work/logarithmic preparation with installed reusable stock, price of fixed alphabet not same as extensible alphabet. Stable two-use off-sheet probe resolves nuisance; independently refreshed nuisance defeats all finite adaptive ordinary calls. This is the physical analogue of the difference between a calibrated common panel and an arbitrarily re-instantiated one.

These directly deepen the composition: **geometry is not the complete native computational state**, as Finster proves; **complete native computational futures must compose equivariantly**, as FD proves; **implementation cost of a protected record is constrained by linear/Boolean structure**, as OBL proves; **moving geometric axes can have nontrivial orientation history**, as exterior rigidity proves; and **an observable reference must be stable across uses**, as the symmetry experiment proves. The two new exact reductions isolate grade alignment and hidden-section future-capacity testing within that theorem stack.

## 5. Master's next exact joint proof, not yet complete

Construct a single original-eight experiment in which:
1. two independently moving readers agree on the declared shape and fixed external comparisons (use seven-reader calibration, with the cost of two produced readers);
2. they share a signed phase convention, including one remaining independent character reading if seven are available; carry the actual quaternionic central spin rather than reset it from an imagined sign oracle;
3. the hidden section is tested by minimal isotropic four-point checks from its actual occupied copy assignments, with the two-hit witness whenever the future capacity is wrong;
4. the admitted future quotient composes by the FD equivariance law, requiring no free input or forgotten protected reference;
5. actual occurrence and identity provenance survive two or three turns against the prior equal-terminal-grade countermodel, or produce a matched no-go and identify the exact smallest additional relation.

One finite constructive instance with all five clauses priced on the same artifact is more consequential than independently proving each clause in a different model. The first two results above cannot distinguish symmetry-equivalent histories if a source may be replaced without affecting any admissible test. That remaining separation must be faced, not hidden. The new codes/continuum/Track T/learning/categorical sessions test different extensions of this core requirement.

## 6. Implementation and prior-art boundary

The finite frame criterion is proved directly using elementary orthogonal transformations (standard quadratic geometry; no priority claim). The hidden-section code uses ordinary first differences and quadratic Walsh weights, while the actual native-section construction and its two-hit witnesses depend on Finster's derived incidence. Both new checker sources have exact readback, reproducible Node replay and explicit hypotheses. No proof that bare F1–F3 uniquely select q, that physical access to the parity rows exists, or that external probes are really the same source. No Euclidean metric or Hilbert space is needed in these two combinatorial derivations; continuous and quantum implementations introduce their own tested hypotheses.
