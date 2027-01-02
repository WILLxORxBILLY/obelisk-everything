# Audit 23 of BEATS.md

Dec 30, 2026 (UTC). Agent-written. Nothing in the repository was changed.

## Verdict
- **Point 1 holds,** also when m and k depend on the run. It needs a better statement (section 1).
- **Point 2 is true and its proof is right, but 3/2 is not the border. The border is 2, in every finite frame.** So N to N^1.9 loses things too. [paper, section 2; seen on three frames]
- **"Must all but square itself, again and again" does not follow from 3/2.** With 2 it is fair, as a thing that must happen. It is not enough (section 3).
- **The "Else" sentence is not complete, and one part is wrong:** odds that read size look at the two only (section 4).

## 1. Point 1, stated properly
Let F(t) be all that is known when beat t begins and m is fixed. Given F(t), all sets of m of the k ready ones are alike. m may depend on the past in any way, not on which ones will be picked. Then, but for chance 0:

> **Nothing is left out in exactly those runs in which the sum of m/k has no end. In all other runs endlessly many are left out.**

*No end, so nothing left out.* A ready comparison p is picked at beat t with chance m/k, given F(t). By Lévy's form of the Borel–Cantelli lemma, if these chances have an endless sum, p is picked endlessly often, so long as it stays ready. It can be picked only once. So a run in which p stays ready for ever has a finite sum. There are countably many p. So where the sum has no end, all that gets ready gets done. By induction on how a thing is made, all is made.
*A finite sum, so endlessly many left out.* Take r comparisons that are ready at beat T, and stop when the shares from T on add up to more than ε. The chance that one of the r is picked before the stop is at most r ε. In runs with a finite sum there is, for every ε, a beat T from which the rest is below ε. Let T grow, then let ε go to 0: r are never made, with chance 1 in such runs, for every r. (The number ready has no bound, or else the run stops and leaves out nearly all.)

*Wording.* "Passed over with chance 1 − m/k" is right for one beat. The product along a run, as in `beats.py`, is the chance for that run's shares. The true chance is the mean of the product over runs in which the comparison is passed over. Here the difference is small.

## 2. Point 2: right, and the border is 2
**The proof with 3/2 is right.** k ≥ c N^(3/2) holds once N ≥ 2Ms and N ≥ 8M³, whatever was picked, also with copies, with items silent to all, and with silent parts (k counts all parts together, and one part has at least its share of N). Both sums are as stated.

**Why 3/2 is not the border.** k is near N^(3/2) only on very uneven records. Such a record does not last. On one pair, one lot from N, √N, √N already gives about as many of the two rare kinds as there are things. The order of growth of k is N².

**Claim.** In every finite frame, from every finite start with two others: if from some beat on N goes to at most N^p with a fixed p < 2, endlessly many allowed things are never made, with chance 1.

*Proof on one pair.* Counts x, y, z; all three are there after the first act. Let θ = m/k, and let s be the start counts. Let V be the sum of the six ratios x/y, y/x, and so on.
1. The mean of the new x is x₁ = (1 − θ)x + θ(s_x + 2yz). So x₁/y₁ lies between x/y and 2yz/2xz = y/x, but for an error e ≤ θ s_x/((1 − θ)y + 2θxz). r + 1/r is not larger between a number and its inverse. So V does not rise on the mean counts, but for the errors.
2. The errors have a finite sum. Beats in which N at most doubles have a finite sum of θ (your proof). In the others e ≤ s/(2xz), and every product of two kinds is at least about N/6 once N is large: the largest kind is at most s + 2 × the product of the two others.
3. Chance adds little. For B drawn without putting back, with mean u, and y ≥ 1: E[1/(y + B)] ≤ (1 + C u/(y + u)²)/(y + u). So the mean of V after a beat is at most (V + e)(1 + 2C(a_x + a_y + a_z)), with a_y = u/(y + u)². And E[1/y − 1/(y + B)] ≥ c a_y. So the a's have a finite sum: 1/y can fall by at most 1.
4. So V settles at a finite number, with chance 1 (Robbins and Siegmund's theorem). So the kinds stay within a fixed ratio of each other in each run, and k ≥ (a number above 0, fixed for the run) × N².
5. So on one pair: **nothing is left out exactly when the sum of m/N² has no end.**

*Every frame.* Suppose the sum of m/k has no end. Then by point 1 nothing is left out, so from some beat on all kinds that can be made are there, and each grows without bound. Let V be the sum of (x_h/x_l)^q over all others h, l. On the mean counts the new ratio is a mix of the old ratio and one that is at most the worst (step 162, `any_lot`). So V rises at most by the part of x_l that is new. Those parts add up to at most C log N. So V ≤ N^C but for a factor fixed for the run, with C not depending on q. So the worst ratio is at most about N^(C/q), and q is free. So k ≥ N^(2 − δ) from some beat on, for every δ > 0. Then beats in which N more than doubles give shares of at most N^(p − 2 + δ), and these add up. That contradicts the endless sum. So in such runs the sum is finite, and point 1 gives the rest. ∎ [mine, on paper; not checked by anyone else]

**Seen** (`numbers/two.py`, one thing of each at the start, 20 runs each, up to 10^70 things):

| Rule | One pair: sum of m/k | Path of four | Path of five | Least k/N² (N > 50) |
|---|---|---|---|---|
| doubling | 1.92 to 1.99 | 1.13 to 1.16 | 1.02 to 1.08 | 0.51 |
| N to N^1.6 | 2.39 to 2.52 | 2.03 to 2.09 | 2.17 to 2.18 | 0.49 |
| N to N^1.8 | 3.61 to 3.80 | 3.33 to 3.34 | 3.31 | 0.49 |
| N to N^1.9 | 4.76 | 4.35 | 4.34 | 0.49 |
| one act, one act, N to N^1.8 | 3.42 to 3.52 | 3.10 to 3.22 | 3.16 to 3.26 | 0.49 |

The two facts about drawing in step 3 were counted exactly for all k up to 25 (C = 0.92, c = 0.52 are enough there), and the bound on V on 4,000 small records.

**2 is sharp.** A share 1/t at beat t is enough (1 + 1/2 + 1/3 + ... has no end), and then N still goes above every power below 2. A fixed share is more than is needed.

## 3. "All but square itself, again and again"
With the border at 2 this is fair: for every power p below 2, N must go from N to more than N^p at endlessly many beats. In between it may go slowly. But it is only *needed*. A share 1/t² at beat t also beats every such power, and it loses things (from 100 x and 100 y a given comparison is never picked with chance ½ or a little more). The exact words are about shares.

## 4. The ways out
The sentence says: else chance has no part, or something looks at more than the two. Complete list, as far as I found:

| Way | Does it leave nothing out? |
|---|---|
| All that is ready goes (m = k), no chance | Yes |
| Shares that add up without end: a fixed share, 1/t | Yes. This is in the claim |
| Something looks at more: who waited longest, or one act in ten for the oldest | Yes |
| Odds that read how things were made, such as size (falling fast) | Yes, one at a time. They look at **the two only** and name nothing. Decision 4 excludes them. So "looks at more than the two" does not cover them |
| Names: each comparison has its own beat (`timetable`, round 20) | Yes. The two only; decisions 3 and 4 exclude it |
| Chance used once, at the start: draw an order of the start items, then go by a fixed list | Yes. Favours none on the mean. After the draw it names, and reads how things were made |
| Odds not alike, but between a and b | No. The shares change by at most b/a (`Audit22.any_odds`) |
| Each comparison its own clock (step 150) | No, up to the moment the clock runs out: it is one at a time with even odds. Yes only if one goes on past that moment, and then the acts are no list 1, 2, 3, ... |
| A start with no end | N has no meaning. If each ready one goes with its own chance c(t) at beat t, nothing is left out exactly when the c(t) have no finite sum. So point 1 stays, and the sentence about N falls |
| Things are not kept, or things of one meaning are one | Then few are ready, and one at a time can do. Decision 2 excludes both |

## 5. Already in the chain?
- Decision 3 (CHAIN.md 115): "a beat in which each ready comparison goes with one and the same chance c leaves nothing out", there "reported (not yet proved)". Point 1 proves it. Also there: "a lasting favourite, such as giving one act in ten to the comparison that has waited longest".
- Step 140 (added Dec 30): about N² are ready, and one at a time loses endlessly many things. That is the border 2 for m = 1.
- Step 148 has lots, step 154 beats with one chance c, step 162 that no lot makes the worst pair worse, step 150 that the clock runs out.
- **New, as far as I found:** the exact sum, and how fast the number of things must grow.

## 6. Proved here (`Audit23.lean`, core only, no `sorry`)
- `factor_loses`: in every finite frame, if the number of things grows by at most a factor g at each beat, the chance that something in G is made within L acts is at most \|G\| × 26 M² g² / s, for **every** L, from any beat that begins with s² things or more, half of them made, s ≥ 26 M² g². One at a beat, a hundred, a doubling, a tenfold are all in it. How many go at a beat may depend on the whole record.
- `m_of_k`: taken one after the other from k, all alike, a given one is among the first m with chance exactly m/k.
- `shrinking_pool`, `pool_len`, `pool_is_large`: the parts.

Axioms: propext, Classical.choice, Quot.sound. The border 2 is not in Lean.

## 7. New wording
- Point 1: "**Whatever decides how many go, nothing is left out in exactly those runs in which the shares m/k add up without end (but for chance 0). In all others endlessly many things are left out.**"
- Point 2: "**So the number of things must grow very fast.** If from some beat on it goes from N to at most N^p, with a fixed p below 2, endlessly many allowed things are never made, with chance 1. For growth by a fixed factor this is in Lean. For p below 3/2 the proof is short (step 150). Up to 2 it rests on this: the kinds stay near enough to even that about N² are ready. [paper]"
- "One at a beat, a hundred, a doubling, any fixed factor, even N to N^1.9: all lose things. A fixed share of all that is ready does not, nor does a share 1/t at beat t."
- Point 3: "**So with "yes, all of it", if chance picks and nothing is favoured, the shares of the ready that are done must add up without end. For that the number of things must, again and again, all but square itself. (That is needed, and not enough.)** The other ways are: all that is ready goes, and chance has no part; something looks at more than the two, for example at who has waited longest; or the odds read names or how things were made, which decisions 3 and 4 exclude."
- Add under Setting: "The start is finite, and things are kept."
