# Formal scope of the marginal tests

Run `bash replay.sh | diff -u lean.log -` from this directory with MATHLIB set to the prepared Mathlib checkout at fc4f59e577feb1a4956671bc04ac18aaaf8cd842 and Lean 4.36.0. The [driver](replay.sh) builds in a fresh directory, treats warnings as errors and prints the axioms of all 51 theorems. The [record](lean.log) uses only standard logical dependencies. Finite calculations use kernel reduction.

## Counts and overlap

[Stream](Stream.lean) works with any finite index set counting each entry once. False is positive. The six positions use offsets $0,2,4,6,8,10$ in original raw-rank units. The four cut and four rim charges obey exact character inversion and an integer square identity, `exact_gap`. For `reduced`, only the equality of the three consecutive four-position totals is needed. The singleton and pair then use offset three. Any permutation identifying the overlapping five positions permits both to move to zero. This gives `five_test` and `five_gap`. With the two-step comparison $y_i y_{i+2}$, `edge_centre` adds the unsigned centre as a separate autocorrelation condition.

[Cases](Cases.lean) fixes one 20-position cyclic permutation. The tuple records the scalar, pair, triple, singleton, consecutive four and unsigned centre totals. Word 14070 has all six zero. Each of the other six words violates just its indicated coordinate. The integer code lists bits from least significant first. This proves independence in the class of cyclic binary inputs. These witnesses carry no nine-bit coverage requirement.

## A matched pair and a single later reading

[Public](Public.lean) proves `same_cut` using equal scalar totals and a matching of every joint label. Under overlap the full rim charge vector additionally needs exactly the adjacent cut comparison total. The pointwise equation `follow` uses just two aligned taps, even without a permutation or counting. Once the first cut and second rim bits agree, equality of answers is equivalent to equality of the next first cut bit. Physical access to that later bit is an extra condition.

[Match](Match.lean) explicitly matches the joint labels of 24-position words 102111 and 56127 by a permutation. Every integer sum of a static joint-label function agrees. Both centre the rim and pass the cut test. The first passes the rim test while the second has charges $(6,-2,-2,-2)$. These proofs certify the Boolean and integer implications. The archived evaluation, native operation permissions and physical occurrence remain separate checks.
