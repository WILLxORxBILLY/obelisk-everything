# A moving posterior removes the reciprocal ambiguity

[Report 29](README.md) · [Proof controls](challenge.py) · [Both settings lists](challenge.json) · [Static inverse](../glue/Gauge.md)

## 1. A static ambiguity and two dynamic tests

Take a fixed pair of disjoint events with positive and negative answers respectively. Reveal the sign outside the pair. For absolute masses $p,q$ the mixed area divided by $\pi$ is $H(p,q)=4pq/(p+q)$ and its reciprocal reading is $R=4/H=1/p+1/q$. In a static connected bipartite graph, differences of two solutions in reciprocal coordinates are constant on the positive shore and opposite on the negative shore. Follow each edge to see this. A known positive total covering the positive shore fixes the shift by strict monotonicity. Normalization alone need not. Even a single pair $(1/3,1/3)$ or $(1/4,1/2)$ gives $R=6$ with a suitable unused remainder. [Report 28](../glue/Gauge.md) includes complete normalized charts with two roots.

Now acquire a transcript $Y$ at a common parent. Test the **same** two events on every posterior. Write $p',q'$ for posterior probabilities, $m=(p-q)/(p+q)$ and $m'$ correspondingly. The following exact identities use $Ep'=p$, $Eq'=q$.
$$
 ER'-R=E\left[\frac{(p'-p)^2}{p^2 p'}+\frac{(q'-q)^2}{q^2 q'}\right],
$$
$$
 H(p,q)-EH(p',q')=E[(p'+q')(m'-m)^2].
$$
Expand each reciprocal about its mean with exact remainder. For the second identity expand the square and average the signed masses. A lost endpoint gives infinite reciprocal and an empty cell contributes zero to the second identity. The latter is precisely the signed prediction budget on the mixed cell. Each identity telescopes over a filtration. No independence of stages is used.

The reciprocal is preserved in expectation iff both endpoint masses stay fixed almost surely. **There is no posterior gauge motion at constant reading**, even on disconnected graphs. Expected ordinary area is preserved iff the two masses scale together outcome by outcome, allowing both to vanish. In a graph of disjoint atoms the permitted release kernel is exactly a function of connected component. This statement includes isolates. Thus a graph can preserve every ordinary area in expectation and still show reciprocal growth. On a pair with both masses initially $1/294$, multiply both by $1\pm x$ with equal probability and compensate in the remainder. The second cost vanishes and the first is $588x^2/(1-x^2)$. Conversely with opposite changes the first cost is identical and the ordinary loss is $2x^2/294$. The two charges compare different aspects of disclosure. Forensic use requires calibrated tests on the parent and its disintegrated posteriors. Unrelated candidate laws cannot be averaged into this conclusion.

## 2. Sharp tests of invisibility

Fix an arbitrary positive prior $\mu$ on $N$ raw words. Allow general finite observation channels. For endpoint event $E$ write $v_E$ for its raw indicator and $p_E=\mu(E)$. To certify that a transcript is independent of the raw word by zero expected changes, the necessary and sufficient condition is rank $N$ after adjoining the constant row to

* both event indicators of each pair for reciprocal tests,
* the one contrast $v_E/p_E-v_F/p_F$ per pair for ordinary area tests.

Indeed each posterior displacement annihilates exactly the indicated rows at equality. If rank fails take a nonzero vector $w$ annihilated by them and the constant. The two equiprobable posteriors $\mu\pm\epsilon w$ are positive for sufficiently small $\epsilon$ and define a channel by Bayes. That channel passes all tests and reveals information. The same argument restricts to any given affine family by restricting displacements, provided the prior is relatively interior and the posterior family is required to stay in it. The lower bound concerns arbitrary channels. It could change for prescribed deterministic partitions.

For **the original 4,382 words** allow pair questions on $(\text{name},\text{delayed answer})$ at a chosen lag, with the two signs taken at that same lag. These are three-output groupings, given the actual comparisons. Use the same prepared-input posterior to evaluate all settings. The sharp numbers of separate pair tests for independence are
$$
 \left\lceil4381/2\right\rceil=2191\quad\text{and}\quad 4381
$$
respectively. Rank gives both lower bounds. These are numbers of equality conditions of the indicated type. They do not price estimating them or identifying an unknown static law.

**Construction for ordinary area.** Use 285 opposite flat edges forming a tree, then pair flat zero with the negative event in each of eight addresses at every one of the 512 lags. All endpoint masses must scale by one common factor. The cyclic negative masks in a given address span all 512 raw coordinates. Indeed the signed trace has rank 511 and the minus masks also contain the constant in their span by balance. Hence every raw mass scales by the same factor, necessarily one.

**Construction for reciprocals.** First match 17 distinct positive flats to the 17 negatives. At each of the first 63 lags match four more positive flats with negative events in addresses 0 through 3, exhausting all 269 positive flats. At those lags pair positive events 6 and 7 with negatives 4 and 5. At the remaining 449 lags pair positives 4 through 7 with negatives 0 through 3. This costs $17+63\cdot6+449\cdot4=2191$. One event per lag has been fixed at every address.

Write $T$ for one address mass, $n_j$ for its minus mass at lag $j$. Then $\sum n_j=256T$. If $l$ displayed entries are positives $T-n_j$, the sum of the displayed negatives less the sum of the displayed positives is $(256-l)T$. Thus these data recover every $n_j$ whenever $l\ne256$. At exactly 256 there is a row dependence. The eight counts are $0,0,0,0,449,449,512,512$. The [independent replay](challenge.py) checks the incidence and the cyclic inverse modulo a prime, proving full real rank. This construction needs no sign total. The elapsed-delay labels are control parameters, with no sampling probability attached.

As a smaller check, with one lag each of the 277 plus and 25 minus name-sign events is an atom in that experiment. Ordinary tests need a connected graph, hence 301 edges, for independence of this record. Reciprocal tests need every atom except possibly one covered, hence 276 edges, attainable by touching every negative and all but one positive. Neither experiment then sees arbitrary variation within the active sign cells.

## 3. Readers and interventions

If a payload moves by a bijection $g$ and the question moves to $v_E\circ g^{-1}$, the pullback is still $v_E$. Reuse generates no new row. A fixed question gives $v_E\circ g$, which can enlarge the span. A fixed reader breaks an ambiguity exactly when one of the resulting likelihoods differs across the surviving worlds. The same distinction applies to the receipt itself. Authenticated actions can distinguish worlds before any response even with a carried reader. Conversely a fixed question may be constant on that particular ambiguity. The [Observer example](Peers.md) shows both effects.

Creating these questions requires the original joint label and sign or sufficient flags to compute the requested cells. On attained binary inputs the [F15 and F17 test](../glue/native/Native.md) is fibre constancy with available finite Boolean placement and the necessary units. The supplied two-turn reader, actual advances, and retained flags meet the indicated read contract. Combining a parent with posterior experiments obliges the investigator to have common preparation or restoration and the indicated history conditioning. Neither authentication nor the 32 words grants an ensemble. Compiling an entire panel into one test by externally adding nonnegative scores changes the unit of cost.
