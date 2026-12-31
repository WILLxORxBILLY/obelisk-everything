# 22 · Recover one midpoint

[Fixed names](REPORT-19.md) · [One port](REPORT-20.md) · [Lean](persistence/Half.lean) · [Actual TwoBits trials](persistence/TwoBitsOnEdges.obl) · [Depth tests](persistence/Halves.obl) · [Checks](CHECKS.md)

**The simplest additional requirement I can isolate is closure under one promised midpoint operation.** Choose a single effective edge. Repeat its actor. If a run consists of two equally long copies of that same instruction, can its final record return the first half's record, with no supplied length?

This never asks whether a hit occurred. It never compares a nonempty run with idle as a demanded answer. It never asks for the other operand, a list of actors, a selected direction of time or a choice of mixed actions. In the presence of the original alternating comparison and a reusable forward update, it forces **every repetition count to be distinct**. With the fixed-name crossing law of 19 this is necessary and sufficient for no fresh return even on arbitrary mixed words. With the single comparison-change interface of 20 it is necessary and sufficient for a permanent pure use test. Without such a coupling it is a theorem about that edge only.

## 1 · Start from the original comparison

For an enabled pair $a,x$, repeat actor $a$ from $x$. Self-silence keeps the actor enabled, and $T_a^2=I$. The probe at the original $x$ reads

$$B(x,T_a^n x)=n\bmod2.$$

This is a bit already in the model. Equivalently the ordinary target identifies which of $x,x+a$ is present. Let $r_n$ be the record available after $n$ such hits, including the ordinary target. Require just

$$r_m=r_n\Longrightarrow r_{m+1}=r_{n+1},\qquad
  r_m=r_n\Longrightarrow m\equiv n\pmod2.$$

The first is reusable forward action on this single input, the second preservation of the old reading. No inverse or group is assumed. The additional condition is

$$\boxed{r_{2m}=r_{2n}\ \Longrightarrow\ r_m=r_n,\qquad m,n\ge1.} \tag{H}$$

This is F15 for one very small inverse task. Equivalently a partial function on the attained even positive outputs recovers the midpoint value. There is no flag telling it which power or which cut. It need not recognize failed promises. The two halves have the same instruction string, and can have different initial targets. This is **not** a demand that they are the same typed value. Nor is a chronological cut the root of an arbitrary stored binary tree.

**Theorem.** Under the two displayed base conditions, (H) holds iff $n\mapsto r_n$ is injective.

**Proof.** Suppose any records coincide at different lengths, and minimize their positive gap $d$. The old bit makes $d$ even. Append the same one or two hits to both so that the new lengths are positive even numbers. They still give equal records. Recover the midpoint of each. Their records agree with strictly smaller positive gap $d/2$, impossible. Conversely an injective orbit admits the promised map. This is a factorization statement on attained inputs. Effective implementation and available pins are further questions. [Lean](persistence/Half.lean) proves the implication without using a minimum principle on states, by strong induction on the natural gap.

A nonrecurrent double in an **injective** action is equivalent to an injective orbit here. In one direction cancel a common prefix of any collision. In the other a return is itself a collision. Thus 19 applies to (H) for one enabled actor at one loading. All its prerequisites concerning the unchanged names, total lifted identity and equivariance for different starts remain necessary for that application. Conversely, there no fresh return implies (H), even though recovering arbitrary operands is impossible by the slide collision. This is an exact equivalence inside that class. It replaces a demand about the whole past by a demand about using one part.

There is another application without lifting the total F19 identity. Use the one stationary flip channel of 20. Its orbit over the comparison bit is reversible. A repeated edge changes the bit on each hit. By (H) the orbit cannot close. Every arbitrary nonempty positive run changes the initial probe at least once. The channel therefore certifies use. Conversely in that interface preserving use implies (H) on the channel. The interface assumes the same flip acts at every change and no change acts trivially. These are local transport assumptions. If other calls may reset or reroute the carrier, the argument fails.

## 2 · An exact scale of weaker questions

Perhaps returning an entire midpoint record seems too strong. Keep only the old single bit. For each $0\le j\le h$ ask for its value after the first of $2^j$ identical instruction blocks, **on the promise the division is exact**. On input $r_{2^j m}$ this is the bit $m\bmod2$. The experiment names $j$, never $m$. A positive depth can even exclude $m=0$. There is no obligation off the promise. The depth-zero bit is always present.

**Sharp law.** The coarsest forward-stable record answering these questions at all lengths is

$$\boxed{n\bmod 2^{h+1}.}$$

For if $r_m=r_n$ with $n>m$ and $n-m=2^j b$ with $b$ odd and $j\le h$, append a common positive number at most $2^j$ of hits to make both lengths divisible by $2^j$. The requested original bits then differ. Conversely the displayed residue suffices for all these questions and updates by one, reversibly. This is an exact $h+1$ bit price. The [formal divisibility lemma](persistence/Half.lean) uses the convenient version with zero included. The padding argument covers the strict-positive promise as well.

Allowing all finite depths separates every two finite lengths. The natural counts are already separated by the family of finite binary quotients. No infinite completed number system, clock reading or limitless precision at a fixed finite horizon has been assumed. Through $T$ forward positions plus the loading, an indefinitely correct device needs $T+1$ distinct live states on this run. With actual two-sided invertible transport their signed orbit is a copy of the integers with either generator orientation. Keeping a residue of width $h+1$ is exact at bounded query depth even over indefinite time. A terminal test of just one midpoint bit at depth 1 needs only four states and allows a four-step return. Returning a *reusable* midpoint is what changes the conclusion.

## 3 · December's TwoBits example on actual incidence

The [recovered excerpt G01224](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f472b401/new/observer-composition/operational/peer/dec/Codex-verbatim-load-bearing-excerpts.md) has two Boolean inputs $u,v$, the disagreement $d=u\oplus v$, and the joint bit $j=uv$. The difference forces $j=0$ when $d=1$ but leaves it free at $d=0$. In the integers

$$u+v=d+2j.$$

This explains precisely what returning the next bit can and cannot do. On the four cases the integer sum is the coarsest record preserving both $d,j$. It still merges 01 and 10. It is different from the **ordered** pair of inputs. It is also distinct from the two frame bits of F5 and the single F8 pairing.

Take two successive actual changes of the same probe. Write the three successive readings $p_0,p_1,p_2$, and put $u=p_0\oplus p_1$, $v=p_1\oplus p_2$. Their disagreement is the endpoint difference $p_0\oplus p_2$. Their joint bit detects the double change in the equal-endpoint fibre. In split rank-four coordinates, with initial target 1 and stationary probe 2, the following are all effective.

| Actors (decimal) | $u,v$ | Endpoint difference | Joint bit |
|---|---|---:|---:|
| 4, 1 | 00 | 0 | 0 |
| 4, 9 | 01 | 1 | 0 |
| 12, 1 | 10 | 1 | 0 |
| 12, 9 | 11 | 0 | 1 |

[TwoBitsOnEdges.obl](persistence/TwoBitsOnEdges.obl) computes the three comparisons on each run with actual `produce` calls, constructs the two change signals and repeats the Force and coverage tests. It also refutes recovery of the first change from the joint and difference bits. This is a mixed-word probe experiment. The halving theorem instead uses a homogeneous run, on which the actual probe flips at **every** step. Their link is the same binary addition rule, not an identification of the two experiments.

In 20 the unsigned incidence count at a stationary probe is the sum of its change indicators. Reduction modulo two gives the original endpoint difference. The next binary digit is exactly the carry on two indicators. Accumulating all these counts for all possible initial references separates actor multiplicities under the signed reuse conditions of 20. With the same-actor guard, the flip count equals the number of calls. These quotients answer different questions about the same incident changes. A division request on an arbitrary mixed sequence by *number of calls* is not determined by its overall number of flips.

## 4 · What this explains and what remains independent

The binary flip alone refutes (H): lengths two and four give equal final readings while their midpoints differ. It preserves F1–F20, all the intrinsic crossing counts and every current shared endpoint. In particular F16 correctly reports a free answer on this midpoint challenge. Neither the dictionary's `compose` nor its `reversible` judgment supplies this partial inverse. An inverse of a single turn just undoes one known edge. An inverse of a stored binary composition concerns the actual two children. The midpoint demand is a special use of the same repeated instruction **without** remembering an actual tree. It must be independently justified by the problem being solved.

The new conclusion is therefore conditional but strong. If an expression can be used in halves in even this restricted sense, no independent axiom demanding a faithful chronicle or increasing precision is needed. The old comparison forces the precision. If no such use or other persistent distinction is required, the original finite plane remains a countermodel. Whether to take a hit at all still requires an execution premise.

[Enumeration](persistence/midpoint.py) covers every reachable deterministic unary orbit type through 64 states up to relabeling, including transients. There are 2,080 such types. Exactly 1,024 preserve the alternating bit, 496 additionally meet depth 1, one meets depth 5, and none meet (H) with the alternating bit. [Native depth trials](persistence/Halves.obl) exercise five levels over 64 lengths. These are independent finite controls on the two proofs.
