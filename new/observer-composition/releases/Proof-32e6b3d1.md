# Two extra turns or one joint comparison

This release supplement sharpens the first proof appendix. It applies to the opening launch, the entire U permutation on the 54 cuts and the local observation of the actual directed encounter described there. The issuer has the six-command menu. Actual letters may be substituted arbitrarily inside the menu. Fix the relative orientation by the opening encounter.

**Sharp alternatives.** The shortest route to the full action takes 17 calls. Among all such shortest words the minimum number of internal ambiguous cuts is **one**. Without any internal ambiguous cut, the minimum length is **19**. Representatives in chronological order are

$$
\begin{aligned}
17&\quad\mathtt{DXCXYXBXBYBYAXCDY}\\
19&\quad\mathtt{ABXCXBYXDYAYDXCXYXA}.
\end{aligned}
$$

For the first word the sole ambiguity is at cut 16. The last two calls are D then Y. D updates moving slot 3, and Y uses its result as recipient. The other orientation would use moving slot 2. The previous output and proposed next recipient compare to zero in the first case and one in the second. The live comparison therefore supplies exactly the missing bit when attached to those two operands. This uses the same stock. It requires that the operands really are shared at this boundary.

**Lower bound.** Enumerate the literal eight-grade rosters by closing under the six contacts. Each letter gives a permutation of all 54 rows. Starting from the identity and U respectively, the two radius-eight balls of permutations are disjoint. This rules out any word through length 16. Now discard vertices whose opening row is one of the six symmetric states, except for the start. The two restricted radius-nine balls have sizes 89,963 and 72,784, with empty intersection. U is outside the first. Every path of length 10 to 18 with no internal ambiguity would meet both balls at the state after nine calls. This proves the second lower bound. Both exhibited words give the original U on every row. The first visits exactly one internal symmetric cut. The second avoids all six.

Any unlinked symmetric cut before the target permits twisting the suffix. The target of U and its reflected target have distinct cross terms, +1 and zero. Thus the lower bound on an unambiguous path also applies if the demand is only to force the aligned answer on an execution of this full U action, using the specified local observation. No claim of this price applies to a single terminal value without the whole action requirement.

**Execution.** Append the six-step read and reverse all calls. The 46-call route now needs two links to determine its full history, at cuts 16 and 30. Only the former affects the target. Four normalized histories remain without the links, two of each answer. Both native receivers use 1,118 comparisons. The E program uses 13,384 paid products and 9,131 disagreements. U uses 13,386 and 9,319. These are compiled costs. The 50-call route in the main proof needs neither link.

**Independent replay.** Run `python3 -I audit-32e6b3d1.py` with Python 3.12. This check uses the standard library and literal grades only. It derives the local classes by testing all 96 allowable renamings and independently checks the response geometry, the three routes, every switch pattern and the two lower bounds. For the additional native runs, first replay the source ZIP. Pass the temporary directory printed after “Replaying in” to `python3 -I -B audit-native-32e6b3d1.py` as its only argument. The driver uses the rebuilt compiler and checks the four emitted programs against the one-link ZIP if present beside the script. The two negative cases exchange the suffix after 16. All operations in the proof remain conditional on actual access to the specified observation.
