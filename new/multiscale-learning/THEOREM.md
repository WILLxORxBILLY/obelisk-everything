# A scale interface for native comparisons and writable cone memory

**Result.** Under the boundary below, the predictive state of six active triples has 8, 32, 127 or 4,096 classes, depending on which groups may be addressed. The exact reduction keeps one joint comparison and two running parities per address class. A coupled cone instrument can read this state after a field return. Its two memory sectors are separated by a calculable margin. This is a conditional realization and a formal memory price. It makes no performance claim about training or matter.

## 1 · Contract and exactness

Fix the attained states X, deterministic labelled steps Tₐ and a view R including permissions, readouts and any billed quantities visible to a controller. Totalize a refusal with its declared response and successor. Put external history, clock, phase and policy state into X if they affect these. Write T_w in chronological order. A proposed scale C is onto its image.

**Interface theorem, general part.** Exact reduced steps and reads on that image exist iff
1. R is constant on C-fibres, and
2. C Tₐ is constant on C-fibres for each generator, including all admitted inverse actions.

Indeed evaluate on representatives. The tests give well-defined unique functions, and induction gives C T_w = T̄_w C and R T_w = R̄ T̄_w C for every word, including the empty word. Conversely take words of length zero and one. An adaptive policy sees identical transcripts by induction. An admitted two-sided inverse remains one on the image. For several scales, a unique further reduction exists iff the finer kernel is contained in the coarser kernel. The squares then commute by surjectivity, even for a change of resolution between steps when the new operations respect the old equivalences.

Agreement of all **answers** alone requires only ker C ⊆ F, where F identifies equal R T_w for all w (F21–22). This does not imply condition 2. For example, identify two states swapped into two other singleton states by an involution, with all views constant. To retain a specified snapshot C as well as compute its updates, refine by all future (C,R) values. This is the unique coarsest stable repair by the same induction. For an F22-only repair of a current view, the maximum number of future classes within a fibre is the minimum added alphabet, by collision and per-fibre enumeration. Restricted encoders can cost more. These are standard deterministic quotient facts already present in v6. The following calculation solves a particular family and identifies a usable linear implementation.

## 2 · Native scale theorem

**Premises.** Begin with mutual irreflexive otherness, jointly available tests and disagreement. On a positive pair the four profiles are silence, the two opposed charges and their sum. Use the supplied F8 bilinear alternating extension B over the binary field, and admit F18 updates y ← y + B(x,y)x. Permissions, selection and occurrence are additional. No scalar product over the reals, sampling law or geometry is used here.

In one ordered triple put c=B(x,y), h=B(x,z), t=B(y,z). Admit A=z→y, B′=y→z, and D=x→y, called A,B,D in code. They respectively toggle c by ht, h by ct, and t by ch, preserving the other two. This is the Observer49 identity by bilinearity and self-silence. Work on the invariant active orbit 111, 011, 101, 110 labelled 0,A,B,D. Each generator exchanges 0 with its namesake. All four are prepared from 110 on E by D, DA, DB and the empty word. The other four triples are fixed and explicitly excluded.

There are n separate instances. Admit the full Cartesian preparation domain (private preparation, or an initial loading stage followed by a change of permissions). A scale partitions them into k nonempty blocks. A command selects one block and applies one generator synchronously to every member. Public probes see only

    p = XORᵢ dᵢ,    dᵢ = 1 ⊕ tᵢ.

An aggregate across distinct supplied triples is a paid joint read. No individual hit, timing, grade, signed lift or internal prefix of a synchronous action is public. Delayed external feedback may choose subsequent commands. The implementation can evaluate p from native comparisons, so the boundary is realizable algebraically. Admission of the boundary itself is a choice.

**Claim.** At this scale the exact F22 quotient Cₛ consists of p and, per block j,

    Xⱼ = XOR (cᵢ ⊕ tᵢ),    Yⱼ = XOR (hᵢ ⊕ tᵢ).

With known static size parity mⱼ, the following simultaneous substitutions act only on the addressed block. All sums below are XOR.

| command | X′ | Y′ | p′ |
|---|---|---|---|
| A | X+Y+m | Y | p |
| B | X | Y+X+m | p |
| D | Y+m | X+m | p+X+Y+m |

Proof. Locally the four labels encode (x,y) = 00,10,01,11, with d=xy. Each star exchange has exactly the substitution in the table at m=1. Sum over its block. Every substitution squares to identity. The three comparisons pooled over all instances are also recovered since t=1+d, c=x+t and h=y+t. A coarser block stores the XOR of its children's coordinates. Thus merging commutes with any common command applied to all children, with comparison and with reversal in reverse word order. It need not commute with an independently chosen child action.

For minimality, on block j read p, p_D and p_AD on continuations of the same state. Then

    X = p_AD + p,   Y = p_D + p + m + X.

Consequently two steps suffice to separate every nonequivalent pair. On a single live register, D,D,A,D,D,A restores the start while allowing both reads at the corresponding prefixes. Length one is insufficient whenever two attainable records differ by (1,1) in a block and agree on p. For example 000 and AB0 have p=0 and the same one-step answers but differ after AD. This implements the comparison → collision → minimum repair → closure algorithm. No claim that chronology can be recovered follows. From E, 12,01,12 (silent first) and 02,12,01 have identical ordered exits, although the latter never uses the newly formed x+y. A chronology target needs an extra receipt.

**Exact count, including small blocks.** Let u be the number of singletons, v the number of pairs, w the number of larger blocks, k=u+v+w. Then

    N = 2·4ᵏ − [w=0]·4ᵘ.

For fixed (X,Y) the local parity of d is forced on a singleton. On a pair of local vectors r and r+s it is q(s)+polar(r,s), q(x,y)=xy, s=(X,Y). The polar form is nonsingular, so precisely s=0 forces it. On three or more sites choose the last vector so that the first two must sum to a nonzero vector, padding with zeros. Thus either local parity is possible at any sum. A global parity is free if even one summand is free. This proves the count and gives witnesses. For w>0 the minimum fixed binary state is exactly 2k+1 bits, including p. Even a single triple with four active positions needs two bits, and three pairs need seven bits despite one missing code. With acquisition restricted to a narrower set, count the attained codes anew.

**Strict scale loss.** In 000|000 and A00|A00, the merged code and all common futures agree. A left-only D gives opposite replies. With w>0 at both scales, merging k blocks to l costs exactly 2(k−l) binary coordinates to undo on the whole attained domain. Each coarse fibre has 4^(k−l) fine codes. Store child coordinates except one per parent, reconstruct the last by XOR. If the finest children are singles the count needs the correction above. Replaying unknown refinements from a parent alone is impossible. To permit arbitrary future splits keep these details or reacquire them before the merge.

**Overlapping address extension.** Let every generator be available on each mask in a covering family. Replace blocks by nonempty membership atoms (sites with identical mask vectors). The same quotient and count hold even when singleton-atom commands are unavailable. Sufficiency follows from simultaneous updates. For necessity consider binary linear combinations of future responses, modulo known constants. D on a mask gives the sum of x+y there by differencing with p. Precompose this difference by A or B on that mask and difference again to get the sum of y or x respectively. For any set already giving both sums, differencing its x sum after A on a new mask gives the y sum on the intersection. Differencing its y sum after B gives x there. Iterate and subtract intersections by XOR to take set differences. Every atom starts inside a mask. All such differences are linear combinations of genuine future tests, so unequal sums imply some separating word. This proof gives length at most r+1 for r masks. No extra mask is implicitly actuated.

## 3 · Quantifying lost answers

For finite X choose positive accounting weights only here. On weighted functions let P condition on the retained record, T multiply by a signed answer (−1)^b. T is a self-adjoint involution. Fork's Dec21 defect on ran P is

    P − (PTP)² = PT(I−P)TP = L*L,    L=(I−P)TP.

On a fibre it is 1−(mean sign)², exactly the best squared prediction error. A single test may miss most of the loss. Given p and w>0 the 4ᵏ possible vectors q=(X₁,Y₁,…,Xₖ,Yₖ) are all attained. Every continuation sign is, up to a known sign and (−1)^p, a binary character of q, by the update table. Conversely choose independently on each block no word, D, AD or BD to obtain 0, X+Y, X or Y up to constants. Thus every character occurs. This converse uses separate block commands. The overlapping-mask version guarantees the separating span but need not realize every character as a single test.

On a retained fibre with h distinct q values, the signed answer matrix has h independent rows by character orthogonality. With any full-support weights, centering the columns gives **joint defect rank h−1** (the Gram matrix of the leakage vectors, equivalently mixed conditional covariances). This is the exact extra dimension for a linear space containing the constant and closed under all these sign multiplications. It is different from the binary storage price. The same result after merging to l blocks has h=4^(k−l).

**Sharp approximation price.** Use uniform fine codes conditioned on the coarse code, and a uniform independent choice of the 4ᵏ canonical character probes. With at most M extra labels the optimal mean squared sign error, allowing a real predictor, is

    1 − min(M,h)/h.

Indeed on a label containing b possible codes the average over probes of the squared conditional mean is 1/b, by cancelling unequal rows. Weight each nonempty label by b/h. Conditional means attain the bound for every full partition. Randomization gives no benefit by fixing the seed. For M a power of two, storing that many labels via selected child coordinates also admits online updating if those children are independently tracked and parent updates can be computed. Without closed updates this is a one-cut experiment. In the common p-only case take M=2^b and h=4ᵏ. Any collision still forces worst-case absolute sign error at least one on some test. For two real replies a±g the squared loss scales by g². No entropy, priors or benefits are assumed at the primitive layer.
