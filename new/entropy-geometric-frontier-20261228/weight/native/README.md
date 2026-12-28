# A two-change exchange gate and the price of making it reversible

[Native program](Bridge.obl) · [Independent replay and extended-state test](check.py) · [Results](check.log) · [Packet instance](../../intrinsic/packet/README.md)

A Boolean formula can name both ends of a proposed exchange. [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) and [F15](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) ask what can be recovered. [F12](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) and [F20](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) leave the permitted transitions and their selection to the formulation. All exchanges below are **proposed controls**. The existing sign operations leave the history unchanged.

## A sharp cost on the visible quotient

Fix one flat cover $f$. In the stated packet family each cover has its own indexed copy of $012$ or $015$, so one candidate-membership read suffices for $n=[f]$. This assumes access to packet identities. Let $e$ be the early indicator $c_0$ and $u,v,w$ the three visible parity bits, zero on the empty word. Put

$$
t=(e\oplus u)(e\oplus v)(e\oplus w),\qquad
g=n\oplus t,\qquad
n'=t,\qquad e'=e\oplus g .
$$

Keep $u,v,w$ and all other flat indicators. This exchanges precisely $f$ and the early class $000$. On those two classes the visible parity readings coincide. Everywhere else $g=0$. Applying this circuit twice is the identity on visible records. The native table represents all other flat names by one row because their specific names pass through. It has two flat rows and sixteen curved $(u,v,w,h)$ rows, where $h$ is the parity of the three $c$ signs.

Each of the five supplied input bits is indispensable for $g$ within this bank. The log gives pairs colliding when each is omitted. With [F9](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md) and [named sharing](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md), the forward circuit uses exactly two paid changes. On $e=1,n=0$ its gate is the indicator of $000$ on the full three-bit cube. The cubic coefficient of its multilinear polynomial over $\mathbb F_2$ is one. Even with constants, XOR and one product only give degree at most two. This lower bound is conditional on the stated input bank. The full test program spends extra changes on inverse and control queries. An automatically derived formula need not be minimal.

## A measurable obstruction to commuting with the signs

Extend the flip of one first-column $z$ sign by the identity on flats, calling it $B$. On visible records $u(Bx)=u(x)\oplus e(x)$. Write $S$ for the gate above. Then
$$
u(BSx)\oplus u(SBx)=e(Sx)\oplus e(x)=g(x).
$$
The full visible records disagree at $f,000,100$. The last discrepancy involves status rather than $u$. More generally the fixed points of $B$ are precisely the flats. Every permutation commuting with $B$ preserves its fixed set, so no such permutation connects the two populations. This condition concerns symmetries of a named action. An extra interaction need not be a symmetry.

For any lift realizing the visible exchange on the unextended raw set, all 512 early words in $000$ must map to a single empty word. The two hidden answers there necessarily merge. The native control sets $h$ to zero on entry to $000$ and copies it on unchanged early states. The old $h$ becomes unrecoverable, and a single carried bit $ht$ suffices to repair this particular loss. Recovering the **whole word** costs nine bits since it has 512 possibilities there.

## A conditional reversible extension and a failed control

Give **only the flats** a nine-bit pad. For each early profile, six signs $z_0,\ldots,z_5$ and three signs $c_0,c_1,c_2$ specify a rank $a$. The missing $z_6,z_7,z_8$ follow from the profile. A reversible exchange swaps $(f,a)$ with $(000,a)$ for each rank and fixes all other states. For a bijective lift, the fibres of exchanged profiles must have equal cardinality. With unchanged early words this forces exactly 512 extended states per connected flat. It does not assign any probabilities.

An independent common register of size $m>0$ instead gives $m$ versus $512m$ states, still unequal. The exchange above extends to a permutation by leaving early words with nonzero scratch fixed. It then implements the quotient gate on clean inputs only. The test checks a concrete dirty input where it fails.

The 12 sign flips on early words, extended by the identity on padded flats, reach all 4,096 early words from one starting word. With the 286 proposed lifted exchanges this reaches all 150,528 extended states. If a law is invariant under each permutation it must be constant on this orbit, yielding the requested raw ratio upon erasing the pads. Both the extended interactions and common invariance are additional hypotheses.

## The exact number of reusable records

With the lifted controls above and only visible queries, the 294 visible states form the coarsest reusable record. Every action induces a function on those states. Now also allow the actual hidden parity $h$ to be queried on early words, zero on flats. Equivalently ask the earlier comparison answer alongside the visible record. **Exactly 588 reusable classes** are necessary and sufficient. Carry one bit, the parity of the three $c$ positions of the rank, even while flat. A lifted exchange preserves this bit. A sign operation toggles it exactly on a present $c$ sign. The bit is read immediately on early words and after the corresponding exchange on any flat. The finite test verifies 256 extended states per resulting class.

More generally suppose a finite system has total permutation actions inducing permutations on a transitive visible quotient, with the 4,096 early words unchanged and all single sign flips available there. Under visible and hidden queries, possibly with further probes, the number of reusable classes must be
$$
294\cdot 2^s,\qquad 1\le s\le9 .
$$
Indeed equality of all future answers is preserved by each action and by its inverse, since every inverse is a positive power on this finite system. Thus each visible fibre has the same number of future classes. On the early cube their equivalence relation is invariant under every translation. The class of zero is a subspace $H$ and the classes are its cosets. The four independent parity tests imply $H$ lies in their common kernel of dimension eight. Each visible fibre has $2^9/|H|$ classes. The lower endpoint is attained above. Direct access to all early signs attains the upper endpoint on the same padded network. This is a written argument, independent of any probability law.

## Verification

Use the [previously pinned tools](../../Verification.md#reproduce) and the [evaluator build](../../native/replay.py). From this directory in a full checkout run

~~~bash
export WORKDIR="$(mktemp -d)"
python3 -I ../../native/replay.py "$WORKDIR/verified"
python3 -I check.py "$WORKDIR/verified" | diff -u check.log -
~~~

The checker reuses the certificate protocol from [the previous study](../../intrinsic/native.py). The v8 stand-in evaluator accepted all 21 judgments and rejected each isolated reversal at its intended position. Raw certification returned 2 on the [missing StandardComplexity import](../../native/README.md#additional-raw-import-attempt-with-the-full-mathlib-cache). Lean checked all 21 statements on a copy omitting only that unused import, with no change to proof bodies. The printed axiom sets are subsets of the three standard ones listed in the log. The host then tests the native table on 4,382 raw paths, all 52,584 single-sign commands, the flat pad construction and the future-class counts. The cost bound, orbit argument and general count theorem are mathematical proofs in this note.
