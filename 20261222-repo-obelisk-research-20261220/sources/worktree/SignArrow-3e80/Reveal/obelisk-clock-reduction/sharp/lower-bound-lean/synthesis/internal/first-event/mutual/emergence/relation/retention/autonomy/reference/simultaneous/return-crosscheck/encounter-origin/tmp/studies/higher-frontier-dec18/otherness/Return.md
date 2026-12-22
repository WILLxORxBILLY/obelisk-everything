# What the common double alone forces

[Independence proof](README.md) · [Interactive test](index.html) · [Kernel proof](Common.lean) · [Axiom report](Common.log)

This section **assumes D only as a conditional question**. The independence proof uses no such assumption. R, persistence and the quaternion law are all absent from the hypotheses here.

Take an arbitrary reading $d$ of words in A and B. Write $F(u)(t)=d(ut)$. Impose the replacements $AA=BB=ABAB$ in arbitrary contexts, in either direction. This is exactly D. The replacements do not mention the initial condition, do not equate $BABA$ to $ABAB$ and do not cancel a suffix. Even the direction of the alternating word matters before cancellation is earned.

## Seventeen universal cases

The following table is a complete computation. Start at row 0 and follow the A and B columns. The final column gives the effect of appending four A letters.

| Row | Representative | A | B | AAAA |
|---:|---|---:|---:|---:|
|0|idle|1|2|9|
|1|A|8|3|10|
|2|B|4|8|11|
|3|AB|5|14|16|
|4|BA|15|6|12|
|5|ABA|12|8|11|
|6|BAB|7|16|10|
|7|BABA|14|15|13|
|8|AA|14|15|13|
|9|AAAA|10|11|9|
|10|AAAAA|13|16|10|
|11|AAAAB|12|13|11|
|12|AAAB|15|10|12|
|13|AAAAAA|14|15|13|
|14|AAA|9|12|14|
|15|AAB|16|9|15|
|16|AABA|11|14|16|

**Upper bound.** For each of the 34 transitions the word in the row followed by the selected letter can be converted to the target representative by D alone. The [rewrite search](build_proof.py) produces explicit replacements. [Lean checks all 34](Common.lean#L63), then [inducts over any word length](Common.lean#L114). No test cutoff is used in this induction. In particular every reading satisfying D is a function of the row.

**Lower bound.** Each representative reaches its own row. Directly following AA, BB and ABAB from any of the 17 rows gives the same destination. The row index itself is therefore an admissible reading. It separates every pair of different rows immediately. A binary detector of any one specified row also respects D. This establishes [universal separation](Common.lean#L124) without relying on a guessed multiplication table. In the search the familiar eight-state register suggested destinations for the lower part. The two proof directions certify that the guess made no additional identifications.

Rows 9 to 16 form a closed set of eight. Following A or B there reproduces the quaternion action, in the order $1,i,j,ji,-1,-i,-j,ij$. Rows 0 to 8 can distinguish early histories from these later ones. The universal record is the largest separation allowed by D. Individual readouts can identify rows.

**How much can one device see?** Rows 7, 8 and 13 have the very same two successors. Two of their current readings must coincide for a binary sensor, and then so must their entire futures. Hence at most 16 observable futures. Giving answer 1 on rows 7, 8 and 9 and zero elsewhere attains 16. Change row 8 to answer 2 to attain 17 with a ternary sensor. [Native partition refinement](native.log) and [kernel merger lemma](Common.lean#L215).

## A later return is forced

Put $E=AAAA$ and denote the last column by $P$. By inspection $P^2=P$ and $P$ commutes with both transitions. Every length-five path from row 0 reaches the closed part. Consequently

$$
|u|\ge5 \quad\Longrightarrow\quad F(uE)=F(u).
$$

This threshold is sharp. BABA at row 7 goes to row 13 on appending E. The corresponding futures already differ for a detector of row 7. [Length theorem and witness](Common.lean#L184)

The initial condition can be lost permanently. No positive word in the displayed table reaches row 0. Thus D has a concrete model in which every sufficiently late state can be revisited but even one return to the beginning is impossible.

## How to detect an illicit assumption of return

Under D the following are all equivalent.

* Some nonempty word restores the initial future.
* Some history ending in AA restores the initial future, the earlier condition R.
* Four A moves restore the initial future.
* A common next move never merges distinguishable futures.

For the first implication, if $w$ restores the start so does $w^5$ by appending common suffixes. The latter word is long enough for E to act as an identity. Therefore $F(E)=F(w^5E)=F(w^5)=F(\epsilon)$. Conversely E itself is a positive word ending in AA. [Lean](Common.lean#L195). The persistence equivalence is the [preceding cancellation proof](../foundation/Probe.lean#L408). These are **equivalence tests**, so none is an independent derivation of R.

### Exactly nine comparisons to decide R under D

For any word $t$, reading $Et$ gives the output on row $P(i)$ where $i$ is the row reached by $t$. Hence $F(E)=F(\epsilon)$ exactly when the reading on every row agrees with its image under $P$. Eight rows are fixed automatically. The first nine give the following trials.

| Early | Later | Early | Later | Early | Later |
|---|---|---|---|---|---|
| Idle | AAAA | A | AAAAA | B | AAAAB |
| AB | AABA | BA | AAAB | ABA | AAAAB |
| BAB | AAAAA | BABA | AAAAAA | AA | AAAAAA |

These are comparisons of **current readings**. Reusing the same later result is allowed. They require at most 17 distinct word readings. A single comparison between the readings of idle and AAAA is insufficient under D. The previous one-comparison test assumed the stronger wrapping equations.

**Necessity.** Give the eight later rows output zero. The nine early binary outputs remain arbitrary because any coloring of the table respects D. Only the all-zero assignment restores the start. Each equality query between any two readings imposes at most one linear equation on the nine bits. Along the all-zero transcript, fewer than nine queries leave a nonzero assignment with that same transcript. This proves the optimal bound even adaptively. [Kernel criterion](Common.lean#L167) · [Native minimum for the displayed menu](receipts/finite0-checked.result)

**Trial length six is sharp.** No word shorter than AAAAAA reaches row 13, by breadth-first traversal. Two sensors differing only at row 13 agree through length five. Take one sensor equal to 1 exactly on rows 0 and 9. It restores the start. Also set row 13 to 1 in the second and it fails the last two comparisons. The interactive example begins in this second condition.

**Exhaustion.** Of the $2^{17}$ binary sensors, exactly $2^8=256$ restore the start, one per arbitrary coloring of the closed part. [All 131,072 assignments](audit_cases.log) were checked by testing future equality until the partition stabilized. This is a count of assignments, with no probability model assumed.
