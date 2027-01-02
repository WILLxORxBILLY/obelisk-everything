# The smallest pair tables with complete freedom of the six joins

The final statement is [OthernessThreshold.exact_threshold](Supports.lean). Let a bag assign a natural multiplicity to every triple of two-bit names. Require a positive multiplicity whenever two or more names coincide. Every ordered pair of slots in increasing position order has the same marginal table, with $d$ for each equal pair and $m$ for each unequal pair.

A triple $(a,b,c)$ realizes the ordered pair $(a\oplus b,b\oplus c)$. Ten pairs are compulsory. The remaining six are exactly the distinct nonzero pairs. With no symmetry assumption, **every subset** of those six is possible at these fixed marginals if and only if

$$
m\ge3,\qquad d\ge1+\lceil 3m/2\rceil .
$$

Multiplicity has no upper bound. The theorem quantifies over arbitrary predicates of the two report labels. It requires a suitable bag for each requested subset. No dynamics or sampling assumptions enter the claim.

## Proof map

- [Definitions](Definitions.lean) specifies the data, the six-bit code and two ways to add rows without changing any optional bit.
- [Necessary](Necessary.lean) uses masks zero and one. For mask zero and distinct labels $i,j$, read the ordered pair $ij$ in slots 12 and 23, and $ji$ in slots 13. These three equations count the six repeated-name triples on those labels exactly once. Their combined count is $3m$. Across six unordered pairs the two-equal triples use $18m$ diagonal entries. The four constant triples require at least twelve more. Mask one separately requires at least a third completion of some unequal pair.
- [Seeds](Seeds.lean) checks 64 witnesses each at $(6,3)$ and $(7,4)$ by Lean kernel reduction. Digit $16a+4b+c$, starting from the low hexadecimal digit numbered zero, gives the multiplicity of $(a,b,c)$. The six bits from low to high are 12, 13, 21, 23, 31 and 32. The digit bound applies only to these finite examples. [Generation](generate.py) expands ten representatives by slot permutations and relabelling and constructs the even case using an orientation of the complete graph. The formal proof checks the resulting data directly.
- [Threshold](Threshold.lean) adds repeated-name rows to handle all larger admissible pairs. Adding one of every exactly-two-label triple increases $(d,m)$ by $(3,2)$. Adding one of every constant increases it by $(1,0)$. Every legal bag has $4d+12m$ rows. The minimum for complete freedom is 60, uniquely at $(6,3)$. At $d=3m$ it is 72, uniquely at $(9,3)$. The original 96-row case is $(12,4)$.
- [Supports](Supports.lean) proves that the mask calculation is equivalent to literal occurrence of a positive triple and that its numerical encoding classifies arbitrary subsets exactly.

## Replay

Use Lean 4.36.0 and Python 3. The only external Lean import is Init. From this folder run

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
~~~

The replay compares the generated file with the stored witnesses, compiles each module with one worker and warnings treated as errors, then [audits](audit.py) fresh axiom reports for all 36 local theorems. The allowed dependencies are propositional extensionality, classical choice and quotient soundness. The recorded [replay](replay.log) also includes the inline axiom reports. Temporary object files are removed automatically.
