# 20 · The price of restoring the actual operands

[19 · Realization](REPORT-19.md) · [Proof in Lean](history/proof/Split.lean) · [Exact optimization](history/split.py) · [Repeat and undo](history/fibre/CODE.md)

**Even the one history that the original effect identifies can have exponentially many necessary physical realizations.** The extra information is the manner of composition. This gives a sharp obstruction to a common representative and a quantitative version of the inverse rows of Report 19.

## 1 · A problem already at three letters

One enabled actor $a$ suffices. Compare $(aa)a$ and $a(aa)$. Their spelling, length and entire partial action agree. If the same physical code is used, one anonymous inverse must return a pair with lengths $(2,1)$ and $(1,2)$. No such pair exists. This is minimal for ordered binary products of positive-length factors. It survives even if one never asks a question about the spelling. At two letters there is just one cut.

Thus requiring a literally associative join and a single inverse restoring both operands can make the specification inconsistent. For a total associative operation with $\mathrm{back}(x\cdot y)=(x,y)$, applying the inverse to the two bracketings of a triple gives $(x\cdot y,z)=(x,y\cdot z)$. Hence every two elements agree. [Split.collapse](history/proof/Split.lean) checks this directly. For partial operations the three-letter example only needs its own two legal derivations and observable lengths. With a supplied cut the inverse keys may differ.

## 2 · A sharp law for an arbitrary schedule of cut information

Use a factorial language of nonempty feasible words, meaning that contiguous nonempty factors of a legal word are legal. Each word admits every binary parenthesization, with every pair of actual available codes usable whenever their words can be concatenated. Allow the same value to be used twice. We charge values, with aliasing of equal values respected. Destructive consumption or restoration of heap identities would require a larger state. Assume the following.

* There is a lawful source for each single-letter code. Its actor is recoverable from that code. The current length $n$ and base $g$ are observable and usable. The base depends only on the spelling. Take the complete guarded action for Obelisk, which identifies single letters by their hit sets.
* For $1\le i<n$ there is a public function $\tau_n(i)$. After the join at cut $i$, one deterministic inverse given the output code and the **actual** symbol $\tau_n(i)$ must restore both actual child codes in order. This obligation holds on every permitted join. It may itself be implemented as two unary rows. No other archive or oracle can be read. The symbol is supplied for that operation, including at later nested undos if those are requested. Count any mechanism retaining such receipts separately.
* All other demanded displays are computable from the word, or arbitrary functions of it in the table model. There is no extra requirement of physical associativity, observable refusal on false receipts, restoration from unrelated derivations, or coherent group action on unused codes. Leaf preparation, writable storage and general tables are granted for the upper bound. Empty products, if used as bookkeeping, are handled separately with a known identity side.

Write $C_n(g)$ for the number of spellings with given $n,g$. Put

$$
t_1=1,\qquad
t_n=\max_u\sum_{\substack{1\le i<n\\\tau_n(i)=u}} t_i t_{n-i}.
$$

**Theorem 20.1.** The minimum number of additional physical labels above each attained $(n,g)$ is simultaneously

$$\boxed{\quad C_n(g)\,t_n.\quad}$$

A single implementation attains all of these minima. It can display exactly the forward contextual quotient. When undo observations themselves are part of the public context, use the quotient of those experiments instead. The lower bound uses no requested historical display beyond the leaf identifications and lengths. No assumption of a unique code per spelling or per tree enters it.

**Lower bound.** At each size fix one maximizing symbol. Select a family of shapes recursively. At size one take the leaf. At size $n$ use every cut having the fixed symbol and every pair of selected child shapes. This gives exactly $t_n$ shapes, usable for every word by factoriality. Take any two such spelled trees represented by the same code. Their root receipt is common. The inverse gives the same two codes, so their visible left sizes coincide. Their left trees and right trees agree by induction. At leaves equality follows from actor identification. Thus different selected spelled trees have disjoint code sets. Existence of a code for each follows by lawful preparation and join. This proves the product bound, including if several different codes can serve one tree.

[Split.distinguish](history/proof/Split.lean) proves the separation argument for an arbitrary realization relation under a weaker premise that the inverse gives valid child codes. Its recursive compatibility predicate holds throughout the selected family. [Split.anonymousCut](history/proof/Split.lean) handles every equal-size pair without receipts. Counting the family is the written induction above.

**Upper bound.** Use a word index within $(n,g)$ and an integer $j$ from zero to $t_n-1$. Install $j=0$ at leaves. Decode a legal pair, concatenate the words, and put

$$
 j=\sum_{\substack{1\le h<i\\\tau_n(h)=\tau_n(i)}}t_h t_{n-h}
       +j_L t_{n-i}+j_R.
$$

For each supplied symbol the intervals are disjoint. Locate the interval of $j$, recover $i$ and divide the offset with remainder to recover both child integers. Cut the decoded word there and recompute the two base records and word indices. This restores **both old codes**, including their hidden choices, on every actual join. If both inputs were the same reference the two restored values agree. The routine has a single definition for all inputs. Each label is reached by using the maximizing symbol at each node. The [enumerative construction](history/fibre/CODE.md#4--an-online-attaining-construction) implements word indexing using just the action table for a finite profile space. With effective schedules and decidable factorial language over a finite alphabet, exhaustive finite enumeration at each size suffices more generally.

A partial inverse on the image of **one actual operation** does not grant the inverse information from other parses. With several symbols the same code can support different correct answers on different supplied receipts. Asking for observable rejection by true provenance would change the rows. A stack of receipts counts as part of the implementation when the putative exterior must itself issue the symbols.

## 3 · An exact discontinuity at unrestricted horizons

For a known cut $t_n=1$. With no cut information the recurrence counts the ordered full binary shapes. Solving $T(z)=z+T(z)^2$ for the series with zero constant term gives $t_n=\binom{2n-2}{n-1}/n$. Consequently the price tends to **two extra bits per call**, even for constant-actor histories.

For any fixed schedule, $t_{i+j}\ge t_i t_j$ by retaining just the cut $i$. Thus

$$\lim_{n\to\infty}\frac{\log_2 t_n}{n}
=\sup_{d\ge1}\frac{\log_2 t_d}{d}\ \in[0,2].$$

Indeed divide $n$ into blocks of any fixed size $d$ and a remainder. The remainder contributes a nonnegative logarithm. The Catalan bound bounds the supremum. **The rate vanishes iff every cut map is injective.** Even one ambiguous size $d$ gives $t_d\ge2$ and permanently costs at least $1/d$ bits per call in the limit. At most $k$ symbols force an ambiguity by size $k+2$. This concerns a fixed protocol admitting arbitrary large trees. It counts no time or probability.

For a fixed feasible nonzero nonidentity action of actor span dimension $r$, [Origin 09 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) gives spelling rate $r-1$ along attained lengths. Add the rate above. At rank four and full span, anonymous undo of actual joins therefore costs five bits per call asymptotically conditional on length and action. Length itself may be unbounded. The earlier spelling theorem alone gives only three.

The same lower bound applies to an executor with restricted operations. Sufficiency in that class must still pass [19.2](REPORT-19.md). Requiring only a word-level reversal or removing a supplied known operand is a different operation.

## 4 · Eight calls

For each alphabet bound $k$, distribute weights $t_i t_{n-i}$ across at most $k$ symbols to minimize the largest sum. Earlier sizes can be minimized first since every later objective is increasing in each weight in the weak sense. [split.py](history/split.py) enumerates all partitions of the cut set through eight, tests the inverse on all interval positions, and checks 709,905 pairs of shapes over the seven schedules. [split.json](history/split.json) records each schedule and offset.

| Maximum receipt symbols | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Labels per spelling at eight | 429 | 22 | 7 | 3 | 2 | 2 | 1 |
| Worst extra bits through eight in rank four | 29 | 25 | 23 | 22 | 22 | 22 | 21 |

The largest word fibre has 1,075,200 members. Anonymous splitting requires 461,260,800 labels. For a **single observable**, the parity of adjacent repeats, compare the following sharp costs. All give the action and length to the device. Only the stated inverse information is supplied.

| Obligations | Peak additional labels through eight | Bits |
|---|---:|---:|
| Forward factor substitution with repeat tests | 128 | 7 |
| Hard deadline, correct nonempty left or right operand provided to undo, no terminal probe | 135,744 | 18 |
| Named pop with last actor testable, or restore both children given the cut | 1,075,200 | 21 |
| Restore both actual children without a cut | 461,260,800 | 29 |

The [first three bounds](history/fibre/CODE.md) use the first and last actors plus repeat parity for forward use, a bipartite edge coloring at a hard deadline, and recursive last-actor recovery with an enumerative word code. The hard deadline and known-operand promise are essential. These are distinct contracts. The same seven-bit display can sit above the larger stores when its extra endpoint tests are legal. The 18-bit procedure only needs the parity display at the deadline.

**Consequences for the language.** A statement that composition is reversible must identify the data returned, the inverse key, and whether the demand concerns an actual call or any semantically compatible decomposition. A partial bijection on the target answers none of these questions about a stored computation. Report 19 turns each choice into explicit rows. The present theorem computes the whole price for one large class of those diagrams.
