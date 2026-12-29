# How long can a loss remain hidden?

[Exact calculation](Length.py) · [Main result](README.md)

Use all ordered positive turns between the expression's own n factors. The displayed guards are the complete matrix of pair comparisons. Two final guard matrices coincide exactly when all further guard answers coincide, since the matrix determines every update.

Fix a positive turn i→j changing the matrix. Run two test words independently from the states immediately before and after that turn. Both tests must use only positive requests in **both** states, including at every intermediate step. A loss means that two different final matrices before become the same matrix after. Define h as the smallest possible maximum of the two test lengths. The empty word is allowed.

**The worst h grows linearly in n.** Every changing turn has h ≤ n. For all sufficiently large n there is a connected expression where every positive first turn changes the matrix and every one has h > 3n/32 − 1. Thus even a complete check up to a fixed experimental length misses some losses. These bounds concern the lengths of the two competing words. No additional experiment is required to tell different endpoint matrices apart.

## Upper bound

Choose a neighbor k of i distinct from j. The two matrices differ at k–j and agree away from j. A turn x→y toggles y's links to the other neighbors of x. The following preparation applies the same positive turns on both sides.

For positions outside i,j,k, count the three patterns of contacts with (i,k) given by 10, 11, 01. Call the original counts A,B,C. We use their current values when testing conditions.

1. If A < B, apply i→k. This swaps the first two counts.
2. If k–j is present on the after side, apply i→j. The edge k–j is now absent after, present before. This has no effect on the counts.
3. If the current C exceeds the current B, apply k→i. This swaps the last two counts and leaves k–j alone.

The edge i–k stays present. The second step, if used, is positive because i–j was unchanged in the first. Throughout, all contacts outside row and column j still agree across the two experiments.

For each remaining position l other than i,j,k with k–l present, first apply k→l if i–l is absent. This creates i–l. Now apply i→l to remove k–l. Changes at l do not affect the links of i,k to other unprocessed positions. Thus a current 11 costs one turn and a current 01 costs two. With m = min(A,B) for the **original** counts, the clearing cost is

    max(m,C) + 2 min(m,C) ≤ 2m+C ≤ n−3.

If the first step was used, 2m+C ≤ n−4 since the original A was strictly smaller than B. Otherwise at most two preparatory turns preceded the clearing. In either case preparation plus clearing takes at most n−1 turns.

Compare the resulting word with the same word followed by k→i. The last request is positive on both sides. Before, k has neighbors i,j, so it toggles i–j. After, k has only neighbor i, so the guard matrix does not change. This proves the bound.

## Lower bound from the comparison matrix

Write M for the **after** matrix, over the two-element field. For a nonzero column v let

    size_M(v) = number of indices in supp(v) ∪ supp(Mv),
    d(M) = minimum size_M(v) over v ≠ 0.

A pair of witnessing words of lengths a,b implies d(M) ≤ a+b+1. Here is a slightly stronger version used in the checks.

Every positive turn adds one formal factor row to another. Let U,V be the two resulting invertible row operation matrices. These are the same on both sides because every letter is positive in both experiments. Equality after gives U M Uᵀ = V M Vᵀ. The before matrix differs from M by

    Δ = e_j (M e_i)ᵀ + (M e_i) e_jᵀ

since the initial turn is its own inverse. Inequality before implies U Δ Uᵀ ≠ V Δ Vᵀ. Hence U and V must differ on e_j or on M e_i. Choose a row r witnessing such a difference. The transpose v of row r of U+V has v_j = 1 or (Mv)_i = 1.

To bound its support, start with the set {r}. Trace the first word backwards, then the second backwards, keeping a common growing set. When reading x→y, add x if y is already in the set, otherwise add y. Each step adds at most one index. This includes every target, and contains the supports of both expanded rows by backward substitution. Every index outside the set was never a target in either word. Its corresponding row is unchanged in U and V. Equality of the after matrices at that index paired with r says exactly that Mv vanishes there. This proves

    d(M) ≤ min {size_M(v) where v_j = 1 or (Mv)_i = 1} ≤ a+b+1 ≤ 2h+1

for a shortest witness. The restricted minimum can be stronger for a graph containing unrelated small components.

## Existence of hard instances

Count all symmetric zero-diagonal binary matrices equally for this existence proof. It makes no assumption about how an expression chooses its steps. For a fixed support of t positive coordinates of v, entries of Mv outside the support are independent fair bits, as each uses a disjoint nonempty group of free matrix entries. The expected number of nonzero vectors of size s is therefore

    Σ_{t=1}^s binom(n,t) binom(n−t,s−t) 2^(t−n)
      = 2^(−n) binom(n,s) (3^s−1).

The expected number of vectors of size at most 3n/16 is bounded by

    2^(−n) 12^(3n/16) Σ_{s=0}^n binom(n,s) (3/12)^s
      = ((5/8) 12^(3/16))^n.

This tends to zero because 5^16 · 12³ < 8^16. The fraction of disconnected graphs also tends to zero. A component of size k ≤ n/2 would have all k(n−k) cross edges absent. The union bound for these cuts is at most (1+2^(−n/2))^n − 1. Hence for all large n some connected starting matrix G has d(G) > 3n/16. Such matrices are actual binary comparisons. In independent symplectic planes with basis pairs e_l,f_l, use the factors e_l + Σ_{r<l} G_lr f_r. They are independent and have exactly the required comparisons.

Every degree plus one is at least d(G), by testing a coordinate vector. Thus for large n every positive act changes G. Also any single turn changes d by at most one. In fact if M=T G Tᵀ for an elementary turn, compare the two pairs (v,Mv) and (Tᵀv,G Tᵀv). The two transformations between these pairs affect only i,j and are invertible on those two coordinates. The union of supports there is empty in both cases or nonempty in both, so its size changes by at most one. Taking minima proves the claim. Thus every resulting M has d(M) > 3n/16 − 1. The bound 2h+1 ≥ d(M) finishes the proof.

## Exact finite checks

Run `python3 -B Length.py` from this directory. Python 3.12.14, exit 0. The calculation fixes the ordered turn 0→1 and enumerates every labeled graph where it is positive and changes a comparison. All other ordered turns are relabelings. A breadth-first search generates pairs of before and after matrices using only common positive requests. Until the first collision, each after matrix occurs with exactly one before matrix, so repeated pairs can be omitted. The first collision of different before matrices at the same after matrix gives the exact h. This search does not use the construction. The code also independently checks both bounds and the constructed witness.

| Factors | Changing instances | h = 1 | h = 2 | h = 3 |
|---:|---:|---:|---:|---:|
| 3 | 2 | 1 | 1 | 0 |
| 4 | 24 | 14 | 10 | 0 |
| 5 | 448 | 281 | 167 | 0 |
| 6 | 15,360 | 8,168 | 7,138 | 54 |

For a smallest h = 3 example use edges 01, 02, 13, 15, 23, 24. Compare the words (0→1, 1→5) and (0→1, 1→0, 1→3). At the original graph the endpoints differ on edge 02. After the initial 0→1, the two words give identical guards. No words of lengths at most two witness any loss there. The exact constants governing the large-n worst case remain open.
