# Exact finite reduction for the two remaining budgets

## What a larger cap still forces

At total budget $b=165$ or $167$ any shortest solution has cap $c=b-140$ by [the 139 join](Transport.md). Use the same lexicographic representative and gathering rule. Here is an extension of the local theorem through cap 27.

**Every three is present.** Write $p$ for the number of consecutive nines, $x,y,z$ for the nested interior counts of threes, eights, zeros. For $z=1$ the gathered factor costs at least $3p+3$ by [the count](../24/Transport.md#the-21-letter-test). At $p=7,8$ the [seven](seven.cpp) and [eight](eight.cpp) enumerations leave no lex-minimal candidate at cap 27. The search loops over all placements of threes, then of eights in the chosen gaps, then of one zero. It includes the two outer left groups. If six nines had $z=0$, extend one at a time. The first zero cannot appear through nine nines. Nine with no zero already cost $3p=27$ before any six and would attain equality only without a six, contradicting [the six-free check](twins.txt). Thus every six have a zero.

Locate a missing three in the second gap of five nines. If $z=1$, the [five table](cap27.txt) at entry 1 is empty. Two zeros would need four threes. If $z=0$ extend by one nine on the right. All [six survivors](six27.txt) with one zero have that second three present. The first integer in each line is the three-position mask, whose only values are 14, 15, 30, 31. This is a contradiction.

**Four consecutive eight positions have at least three hits.** At two or more zeros this follows by counting. With one zero the only possible rows have three mask 31 and eight mask 11 or 13, both of weight three. Thus holes remain separated by at least four. A zero omission straddling a missing eight would now require a six-nine one-zero entry. At cap 25 there are [none with mask 31](six25.txt). At cap 27 we retain this possibility.

## Pricing the failures of the old argument

Let $S$ run over the rows of [menu.txt](menu.txt), using the last field as a silent word. [menu.cpp](menu.cpp) retains only lex-minimal factors on their full residual and identifies a matrix with its transpose for this list. Tested fields are the number of nines, nested eight-position mask, zero-position mask and word. Masks use low bits first. The [five](cap.cpp) and [six](six.cpp) tables use the same distance with tie-break on $9,3,8,0,1$. Seven silent actors, depth 29, radix 32, with 25 low bits for counts. No overrun is used as a rejection.

Suppose the representative contains none of these long factors even up to reversal and equality of their full matrix at the indicated cost.

* Six nines cannot have just one zero. The surviving mask-31 entries were added explicitly. Therefore each six has at least two zeros and each five has at least one.
* The five-nine tests involving a missing eight, a missing zero or two zeros without an intervening five have $y=2,3$ and $z=1,2$. Every lex-minimal gathered word of this kind longer than 23 through 27 is in the list. Thus the original cap-23 tables apply in these tests.
* A missing zero across a hole is excluded by the six-nine count. For a missing zero on consecutive occupied positions the four surrounding positions must all be occupied. The six-nine run then has three prospective zeros with just the middle one missing. Without a separating five the gathered word costs at least 24. We include all such surviving words ($B=15,C=5$). With a separating five the two overlapping cap-23 lists and the [old slide test](../24/Next.md#moving-an-entire-subgroup-through-a-single-five) exclude it.
* With all zeros present, three consecutive eight occurrences either occupy consecutive positions or span four positions with one hole. In the first case a missing five fails entry 9. In the second case without a five the six-nine block would cost at least 23. Equality is impossible by the six-free bound and the longer cases were included ($B$ of weight three, $C=3$).

This recovers exactly the perfect or anchored superset of [Transport](Transport.md). Crucially, we do not need to classify every long silent factor on the circle, only those whose shortness was used in the proof.

## The residual list and the converse

The [strengthened solver](enhanced.cpp) adds five pair costs to [the anchored solver](anchor.cpp), also applying the swap to each. The second guard in each new pair is the XOR of a subset of the five tracked ones. The first is 4. The new second guards are $1024+32,1024+1,32+1,1024+32+1,128+4$ in binary mask notation. The forward state supplies these columns by linearity. Each pair uses the same target $R$ on its own guards. This only prunes by necessary conditions. [Generated diff source](enhance.py). The first nine log lines give individual pair distances from zero. All rounds with a projected target are checked on full matrices.

| Silent price | Distinct entries modulo reversal | Outside at 165 | Outside at 167 |
|---|---:|---:|---:|
| 24 | 144 | 141 | 143 |
| 25 | 258 | 140 | 142 |
| 26 | 337 | excluded | 141 |
| 27 | 334 | excluded | 140 |

The [enhanced run](enhanced167.txt) has projected hits at 18 through 21 rounds and zero full returns. Together with [perfect 167](perfect167.txt), this excludes both schedule languages through 167 and yields the exact decision formula
$$
 m_A\le b\quad\Longleftrightarrow\quad
 \exists S\ \text{listed},\quad |S|\le b-140,\qquad
 \ell(R*X_S^t)\le b-|S|.
$$
Here $\ell$ is ordinary full-displacement distance. For necessity rotate to begin with the gathered word, reversing the whole return first if required. Centrality preserves the target. Because $X_S^{-1}=X_S^t$, what remains has exactly the displayed displacement. For sufficiency concatenate the listed word and a realizing remainder. This direction does not even require that the resulting word be normalized or exhibit a particular defect. [Sharp.menu](Sharp.lean) checks the abstract distance equivalence conditional on coverage. The count is an upper bound on the number of required decisions, with no assertion that every listed word extends to a shortest return.
