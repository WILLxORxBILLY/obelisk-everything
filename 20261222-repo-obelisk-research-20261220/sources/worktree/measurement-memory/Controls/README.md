# How much does the tag matter?

**The progression count separates the eight original rows in 10,350 of the 40,320 possible permutations of their tags.** Swapping just two tags can destroy the separation while preserving all seven designed pairings. Three different counts recover both the row and the tag across all 72 variants tested.

[Exact results](replay.txt) · [All 72 points](points.json) · [Standard-library replay](replay.py)

## The experiment

Keep the first 30 ternary digits of every row in the [eight-start construction](../Preparation.md) unchanged. These are the seven blocks of two guard digits 10 followed by two bin digits, then another 10. For each row $r=0,\ldots,7$, try every two-digit tag $t=0,\ldots,8$ in base three. Recompute the last digit as the sum of the preceding digits modulo two. The original assignment was $t=r$.

Write $x$ for the resulting periodic ternary fraction, equal to the integer represented by its 33 digits divided by $3^{33}-1$. At slot $i$ read $y_i=9^{i+1}x\bmod 1$. The report $w_i$ is the tuple of floor bins at resolution nine for $y_i,y_i+1/2,-y_i,1/2-y_i$, reducing each coordinate modulo one first. Every variant has 33 distinct exact states and returns to its start after 33 slots. The designed readings are at slots $0,2,4,6,8,10,12$. The replay checks the same full four-wire signature in each of these slots for all nine tags on every row.

An anonymous report name may be changed by any *single bijection* on the distinct whole reports in a word. Time may be reindexed by $i\mapsto ai+b$ modulo 33, with $a$ a unit. These 660 changes of time preserve the equalities after transporting their indices. Independently changing the report alphabet on every reading would erase the equality information itself.

## The Tag Sensitivity Theorem

For each word let

$$
T=\#\{(i,d):0\le i<33,\ 1\le d<33,\ w_i=w_{i+d}=w_{i+2d}\},
$$

where indices wrap modulo 33. Each affine change of time permutes these ordered tests, so $T$ is invariant. Its ability to identify the row varies with the assignment.

| Tags in row order | Values of $T$ in row order | Distinct values |
|---|---|---:|
| 0, 1, 2, 3, 4, 5, 6, 7 | 60, 54, 46, 50, 52, 36, 48, 108 | 8 |
| 1, 0, 2, 3, 4, 5, 6, 7 | 52, 58, 46, 50, 52, 36, 48, 108 | 7 |
| 0, 4, 6, 1, 7, 5, 3, 2 | 60, 60, 36, 36, 36, 36, 60, 120 | 3 |

Among the 28 transpositions of the original assignment, 17 destroy identification. The following table counts all assignments **without replacement**. The second row includes the first.

| Available tags | 3 values | 4 | 5 | 6 | 7 | 8 | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 through 7 | 2 | 107 | 1,903 | 9,713 | 18,245 | 10,350 | 40,320 |
| 0 through 8 | 28 | 1,064 | 16,658 | 86,638 | 166,170 | 92,322 | 362,880 |

These are finite counts of injective tables for a given assignment. They do not guarantee identification without knowledge of that assignment. The failure is specific to the scalar statistic. Across all 72 variants, the full anonymous affine orbits are distinct. For each change of time, the replay numbers reports in order of first appearance and takes the least resulting word over all changes. First-appearance numbering is identical exactly for equal partitions of the slots into report classes. Taking the minimum therefore gives a complete invariant for the permitted transformations.

## The Three Counts Theorem

For an unordered set of slots $S$ write $C(S)$ for the number of **distinct unordered images** $aS+b$ on which all reports agree. Each image is counted once, even when several maps give it. This definition is invariant under the same time and report changes.

Among all 72 words the following three integers together identify the row **and** the tag.

$$
(x,y,z)=\big(C(\{0,1\}),\ C(\{0,1,3\}),\ C(\{0,1,12\})\big).
$$

The three orbits contain respectively 330, 660 and 660 unordered sets. For the transposition above, the two words scoring 52 in rows 0 and 4 have coordinates $(61,27,12)$ and $(69,37,25)$ respectively.

There are three affine orbits of unordered pairs and twelve of unordered triples. Taking all three pair counts still merges rows 3 and 4 with their original tags. All twelve triple counts separate the eight rows across every tag choice, yet row 7 with tags 5 and 7 gives the very same triple vector. The pair count $C(\{0,1\})$ gives 93 and 94 for those two words.

**Minimality within this menu.** The replay partitions all unordered pairs and triples into orbits by enumerating their affine images. It then tries every subset of one, two or three of the resulting 15 counts.

| Coordinates used | Subsets tested | Recover row for unknown tag | Recover both row and tag |
|---|---:|---:|---:|
| 1 | 15 | 0 | 0 |
| 2 | 105 | 0 | 0 |
| 3 | 455 | 68 | 8 |

For example, the triple counts on $\{0,1,2\}$, $\{0,1,3\}$ and $\{0,1,11\}$ suffice to identify the row. Since separation is checked simultaneously on all 72 words, this conclusion also permits tags repeated across rows. The minimum concerns selections of individual orbit counts. It puts no lower bound on an arbitrary encoding of those counts into a scalar. The successful coordinates were selected by exhaustive search on this finite family. Other prefixes, alphabets or reading rules require separate checks.

## Reproduction

From this directory run

~~~sh
python3 -B replay.py
python3 -B replay.py | diff -u replay.txt -
~~~

The script uses exact integer arithmetic and checks every record of [points.json](points.json). The saved output also includes the full $8\times9$ scalar table and the three counts for every variant. In a fresh directory without the JSON file, running with the optional flag `--write` creates it.
