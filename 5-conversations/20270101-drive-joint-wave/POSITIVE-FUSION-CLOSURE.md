# All-even marked positive-fusion closure classification
31 December 2026. A new in-session generalization of the recovered 45→255 theorem in *Charge and Otherness*, pages 22–23, December 2026. Exact written proof and independent combinatorial replay; novelty of this transvection closure classification against existing group theory not established. No native or Lean compilation in this pass.

## Source and scope
Original [Charge-and-Otherness.pdf](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f9b9bff0824a50e6c7a4d751985c8fb60608f9f/20261222-repo-obelisk-research-20261220/sources/worktree/origin-survival/synthesis/whole-session/Charge-and-Otherness.pdf), exact Git blob 74e7ca292cfe7672ed54c93dc004549b45e3bb10, SHA256 6eade3d2354bc9dc6d6fa3264820bd15993db37631ccb87ccb5dce460c649c24. The 49-exchange, 50-page source uses ten marks and proves adding any outside direction to the 45 pairs yields every one of the 255 nonzero quotient directions. It does not assert that the marks, quotient, first added direction or actual firing are forced by bare otherness.

For even n≥6, let E_n be the even cardinality subsets of n marks with symmetric difference as addition. Let V_n=E_n/⟨Ω⟩ where Ω is the full set, so dimension n−2 and there are 2^(n−2)−1 nonzero directions. The alternating pairing B([X],[Y])=|X∩Y| mod2 is well defined since both X,Y even and Ω pairs silently with all E_n. Positive fusion x,y→x+y is required exactly when B(x,y)=1. Assume every projected two-mark direction belongs to the library P, and every admitted library must be closed under this positive fusion. These are explicit hypotheses.

## Theorem
All such positive-closed direction families are as follows.
- If n≡2 mod4: only P itself and all nonzero V_n. Any genuinely new direction forces the latter. At n=6 these two coincide.
- If n≡0 mod4: P, the quadratic-positive family Q₁={x:q(x)=1}, and all nonzero V_n, where q([X])=|X|/2 mod2. Adding any outside q=1 direction generates Q₁; adding any q=0 nonzero direction generates all. At n=8, P and Q₁ coincide. At n≥12 divisible by four all three are strictly distinct.

In particular the original 45→255 jump is the n=10 case of a dimension-dependent all-or-nothing law, not an accident of ten marks. The n=12 case instead gives the exact intermediate sector of 528 directions inside the 1,023 nonzero quotient. Size of P is binomial(n,2). For n divisible by four the intermediate size is 2^(n−3)−2^(n/2−2)cos(nπ/4).

## Proof
1. Pair directions are closed: two distinct pairs with positive intersection share exactly one mark, and their sum is again a pair. A two-mark pair {i,j} meeting X in exactly one mark permits swapping i for j. Therefore admitting any direction represented by a k-set forces all k-set directions. Complements represent the same directions. No external geometry is used.
2. On E_n, q(X)=|X|/2 mod2 satisfies q(X+Y)=q(X)+q(Y)+B(X,Y). Complement changes q by n/2 mod2. Thus when n≡2 mod4, every quotient direction has a unique q=1 lift; when n≡0 mod4 q descends to V_n. In the latter case q=1 is preserved by positive fusion of two q=1 directions, so Q₁ is closed.
3. Whenever an admitted weight k≥6 has at least three marks outside it, choose two k-sets differing by exactly three replacements; their intersection has odd size k−3 and their sum has size six. Pair swaps then give every six-set. (An admitted weight k=4 already supplies the separate four-set generator.) Combining any k-set with a six-set meeting it in one mark produces weight k+4, if there are five marks outside. Combining with a six-set meeting it in five marks produces weight k−4, if k≥5 and at least one mark outside.
4. For n≡2 mod4 use the unique q=1 representative of the outside direction. Its weight is 6,10,…,n−4, so step 3 produces every six-set. Starting with six and successively adding four by the one-mark intersection rule reaches every q=1 weight through n−4; all required outside counts are available. Together with the pairs these are exactly all nonzero quotient classes. For n≡0 mod4 choose a minimum-weight representative (k≤n/2). If q=1 outside P, k≥6. The same argument reaches all weights 2,6,…,n−2, which exhaust Q₁. If q=0, k is divisible by four. For k=4 all four-sets are immediately available. For k≥8 produce six-sets as above and reduce weight k by four repeatedly using intersection five, reaching a four-set. Every four-set follows by swapping. A four-set meeting a k-set at one mark gives weight k+2 whenever there are three marks outside. Starting from weights two and four, this generates all nonzero even directions through weight n−2. The cases n=6 and n=8 are the stated coincidences.
5. The classification follows by taking any extra element of a putative positive-closed family: in the second congruence case either all additions have q=1, or one q=0 forces all directions. The size formula for Q₁ follows by the elementary fourth-root filter counting subsets of size 2 mod4 and dividing by two for complement. This formula is only a counting identity, not a stipulated probability.

## Exact controls and visual scale
| n marks | pair library | intermediate q=1 if defined | all nonzero |
|---:|---:|---:|---:|
| 6 | 15 | — | 15 |
| 8 | 28 | 28 | 63 |
| 10 | 45 | — | 255 |
| 12 | 66 | 528 | 1,023 |
| 14 | 91 | — | 4,095 |
| 16 | 120 | 8,128 | 16,383 |
| 18 | 153 | — | 65,535 |

Exact orbit-level closure computed over all outside weight classes at every even n=6..80. Independent actual-mask saturation checked every weight representative at n=6,8,10,12,14, comparing complete sets, not just cardinalities. Original 45→255 reproduced exactly.

## Alpha and sharp caveat
A tiny change in the supplied marking domain toggles whether an invariant quadratic charge descends through the complement quotient. This determines whether a nontrivial positive-fusion closure can exist between pair-generated and full charge libraries. It is a clean bridge between historical positive charge, contextual generation, signed orientation, intrinsic memory and the richer signed phase lift. The key future question is whether native contact fixes which congruence class of marking geometry is realizable, and which genuinely new direction can occur; the theorem does not assert those facts.

Known overlap: the deleted permutation modules of symmetric-type groups, transvection closure, and the distinction between orthogonal and symplectic groups in characteristic two are established. See [Eberhard, Diameter of classical groups generated by transvections (2024)](https://arxiv.org/abs/2308.07086), the symmetric-type construction and cited classification. This direct positive-library proof and its exact Obelisk interpretation are recorded without assigning first world priority.
