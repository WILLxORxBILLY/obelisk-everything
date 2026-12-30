# All products with one factor omitted

[Shared program semantics](../../ALGORITHM.md) · [December 21 source record](../../PROVENANCE.md) · [Finite receipts](verify.log) · [Unedited certificates](exports.log)

For $n\ge3$ independent raw bits, ask for **all $n$ bits**
$Y_i=\prod_{j\ne i}x_j$ as simultaneous outputs. The exact shared cost is

$$
s_{\min}=2n-3.
$$

This family gives a sharp test well after [the translation-rank ceiling](../../RANK.md) becomes automatic. At the last impossible cost $s=2n-4$, the width is $n$ and $s+w=3n-4$. Each output on its own costs only $n-2$. The claim concerns output formation. A free decoder given all the raw inputs can recover these answers at width $n$ with no paid changes.

## Lower bound

Use the $n$ raw probes $g_i=1+x_i$. A product of at most $n-2$ coordinate bits has even sum against each probe, since the resulting polynomial has degree at most $n-1$. The table of joint parities is the identity,

$$
\sum_x (1+x_i)Y_j(x)= [i=j]\pmod 2.
$$

For $i=j$ exactly one assignment contributes. Otherwise the product includes $x_i(1+x_i)=0$. The same table can be read by summing the record-restricted probe parities over all records having output $j$ equal to one. The first $n-3$ gates have zero signature against every probe because they have degree at most $n-2$. Each later gate can add at most one dimension to the common span. Thus $s\ge(n-3)+n$. This is [`Passage.Flag.price`](../Flag.lean) with $t=n-3$. No disjointness or fan-out restriction is used. The rank statement here concerns the whole panel of marginal sums. It does not need to hold on a single record.

## Matching construction

Work first with an odd core of $r=2m+1$ bits, $m\ge1$. Start the low bit $u$ at the first input and process the other inputs in pairs $(a,b)$. Append the carry and update the low bit by

$$
c=u+(u+a)(u+b),\qquad u'=u+a+b
$$

in binary arithmetic. Exactly one change suffices for the pair. As integers $u+a+b=u'+2c$. Thus the raw weight is the final low bit plus twice the number of true carries. Their conjunction $p$ indicates raw weight at least $2m$. This costs $m+(m-1)=r-2$ changes.

For the core write $Z_i=\prod_{j\le r,\ j\ne i}x_j$. Now $p=\bigoplus_i Z_i$, since at weight $r-1$ precisely one $Z_i$ is true and at weight $r$ there are an odd number. Fix the last core index $r$ and use $r-1$ products to compute

$$
g_i=p(x_i+x_r)=Z_i+Z_r,\qquad i<r.
$$

Then $p+\sum_{i<r}g_i=Z_r$ and all the other $Z_i$ follow by free XOR. The cost is $2r-3$.

For even $n$ take $r=n-1$. Compute $q=x_n p$ in one further change, and use $q$ in place of $p$ in the splitting and final sums. This emits the first $r$ outputs. The remaining output is $p$ times the final low bit, requiring one more change. Its value is one precisely at core weight $r$. Total cost is $(r-2)+1+(r-1)+1=2n-3$.

[Carry.lean](Carry.lean) verifies integer accounting, the threshold, omission of a specified bit and the reconstruction XOR for lists of arbitrary length. `omitted` compares the total weight to $2m+x_i$, exactly the condition that all the other bits are one. `recover_eq` shows that XORing $q$ with the differences gated by $q$ returns $q$ times the equality of the low bit and the reference bit. The reference's own difference is zero. The count and assembly of the arbitrary-length program and application of the probe hypotheses are by hand. The claim is an independent deduction. No historical proof text is asserted.

## Native cases and independent checks

| Program | Inputs | Outputs | Degree | Probe rank | Minimum changes |
|---|---:|---:|---:|---:|---:|
| [Pairwise](Pairwise.obl) | 4 | 6 | 2 | 6 | 6 |
| [DropFour](DropFour.obl) | 4 | 4 | 3 | 4 | 5 |
| [DropFive](DropFive.obl) | 5 | 5 | 4 | 5 | 7 |

`Pairwise` requests all six two-factor products. Its probes are the products of the two complementary zero literals. They kill constants and individual inputs. Each probe pairs to one precisely with its own product. This already excludes five changes on four raw bits.

Each native `build` checks one step using the indicated available inputs. The final XORs have budget zero. [Evidence.lean](Evidence.lean) computes all three identity matrices directly on the exported target columns using the coordinate faces. [verify.py](verify.py) also checks all assignments, the joint parity sums and the sum of the individual charged steps. The individual build witnesses certify attainability when composed. A global lower bound would not follow from counting those steps alone.

## A separate finite prefix control

[FourWords.obl](FourWords.obl) has one row per ordered choice of signs $a,b,c,d$ of four unit clauses on variables $A,B,C,D$ in that order. Add the tautology $E\lor\neg E$. Each formula has a unique extendible two-bit prefix $(a,b)$ and **two** complete satisfying assignments. Observations read signs in the formula encoding. The complete truth tables of all 16 formulas are checked separately in Python. The native rows count formulas once each.

Two legitimate questions expose $(c,d)$. Every record contains all four words. Replace the second question by $d+[(a,b)=(c,d)]$. Each record now omits exactly its own word, admits all other words, and has four cases. The repeated word flips its second bit relative to the record. Thus even on actual finite promised formulas one can realize both support patterns. The 32 force checks test every record and word in each panel. These formulas display the answer in the first two signs. The examples concern fixed observations on this finite collection. There is no assertion that these panels separate all promised formulas, or that all polynomial-time observations admit a full record.

## Reproduction and scope

Use Python 3.12 and Lean 4.36.0. Pass the [pinned archived binary and dictionary](../../native/README.md#reproduction-and-limits) used for the earlier controls. [cases.py](cases.py) regenerates each input before verification. [verify.py](verify.py) uses the same pinned dictionary checker, including each negative control. The first pass runs without `StandardComplexity`, records its missing-import diagnostic, and compiles every generated certificate after deleting that single unused import. Reusing the dictionary objects reproduces [verify.log](verify.log). Omitting `--kernel` rebuilds all 20 dependencies and adds a status line.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
python3 -IB exports.py /path/to/obelisk-lang /path/to/mathlib4 | diff -u exports.log -
```

The [second pass](exports.py) supplies the [independent replacement dependency](../../standard/README.md#unedited-native-certificates) and invokes the unmodified CLI on each file. [exports.log](exports.log) records the run with that dependency already installed on `LEAN_PATH`, using `--installed` instead of the mathlib path. The default rebuild uses the same independently replayed source. The check requires the raw certificate hash, theorem count, full result payload and axiom reports to match. The two passes test the same 62 judgments, including 62 individual reversal controls on the first pass.
