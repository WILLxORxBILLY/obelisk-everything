# Independent certificate for the odd support bound

[Proof](README.md) · [Reader](replay.py) · [Log](replay.log) · [Questions](questions.csv) · [Orbit representatives](candidates.csv)

Run python3 -B replay.py in this directory with Python 3.10 or newer and assertions enabled. The reader uses only the Python standard library. It reconstructs all 32 frame codes and all 155 nonconstant masks, testing determinants by counting the images of the restricted maps on the eight binary inputs. It checks the question table including every value, the five- and ten-term expressions, balanced characters, plane expansions and the span of odd pair-sum collisions. For the two rank certificates 16 and 64, a modular lower bound suffices since the collision rows vanish on the columns and the sizes sum to 80.

## Why the short-support search is exhaustive

Odd functions restricted to the first half are 16-vectors, with their identity coordinate equal to one. Suppose some at most nine of them span the identity delta. Choose an inclusion-minimal such list. Its columns are independent. Solving that linear system over the rationals, clearing denominators, then removing the common factor gives primitive integer coefficients whose vector is annihilated by the 15 rows left after deleting the identity row. The nonempty odd-coefficient support S is contained in the minimal list.

Starting on these 15 integer rows, the reader finds a dependence modulo two, adds the participating rows and halves that sum, replacing one participating row. This preserves the rational row space exactly and keeps every row integral. Consequently S remains a parity dependence at every step. The 19 replacements recorded here give binary rank 15, checked by enumerating the entire row code U. The number of binary support vectors of weight k orthogonal to U is
$$
 \frac{1}{|U|}\sum_{v\in U}\sum_{j=0}^k(-1)^j
 \binom{|v|}{j}\binom{80-|v|}{k-j}.
$$
Indeed averaging the character of a support over U gives one for orthogonal supports and zero otherwise. The inner sum counts overlap j. The only nonzero counts at positive weights below ten are 900, 42,720 and 2,353,870 at weights 4, 6 and 8.

The reader reconstructs all 720 permutations of the 15 duads induced by permuting six letters. It checks they permute the 80 columns and that the involutions, hence the generated group, preserve U. For each supplied representative it checks parity, counts distinct images and verifies a distinct canonical orbit minimum. The summed orbit counts attain the character sums above. This proves completeness without repeating the candidate generator.

## Exact extension check

Every minor of order at most nine in these sign tables has absolute value at most $9^{9/2}=19683$ by Hadamard's inequality. Ranks for all selected lists of length at most nine, before and after dropping the identity row, are therefore exact modulo 65537. In particular a dependent S can be discarded by minimality. Every size-four S is discarded. Among the survivors of sizes six and eight there are respectively 2,400 and 380,460 subsets before dividing by symmetry.

Move the identity row last. Eliminate columns of S using first available row pivots, including the last row as a possible pivot. If the last pivot occurs the delta lies in the span. Otherwise these eliminations preserve the vertical direction (zero on all duads, nonzero on the last coordinate), and every further column reduces to a residual pair of a duad vector and a height. For one additional column test for a vertical residual. For two, also divide by the first nonzero duad coordinate and check that equal normalized duad vectors have equal heights. These tests are exact because any linear dependence of two nonzero vectors involves proportional vectors. Equal full normalized residuals can be merged. For three additional columns, take each possible first one as another pivot and apply the two-column test to the later residuals. This covers every extension to size at most nine, with no need to enumerate individual triples. No vertical residual is found. Thus the displayed ten odd terms are optimal.
