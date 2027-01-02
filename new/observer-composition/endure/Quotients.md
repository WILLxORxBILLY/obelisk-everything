# What if the receiving operation is completely unknown?

[Concrete tour](positive.txt) · [Silent insertions](silence.txt) · [Checker](silence.py) · [Native run](controls/WithSilence.obl)

Choose no question. Send each attained grade x to a symbol f(x). The receiver has one deterministic operation D, of arbitrary type on that alphabet, satisfying only

$$D(f(x),f(y))=f(z)$$

on the actual triples x,y,z in the experiment. D may be partial elsewhere. In particular there is no supplied adder, comparison rule, separation test, inverse or demand that a change be visible. A constant reply always works. We ask whether *every nonconstant implementation* distinguishes all grades. The binary operation receives its actual operands. An input indicating which occurrence, slot or instruction is being evaluated would change the problem.

## One finite path supplies the positive equations

In the original E coordinates let R consist of the 120 grades with $Q=1$, with $Q(e_i)=1$ and polar B. [Synthesis](tour.py) supplies one path on the original eight with 13,357 positive turns, covering all 6,720 ordered positive pairs in R. It starts at E. Each actor and recipient is current, and only the recipient changes. No reset occurs. Eight extra stationary calls can be inserted along this very path. [Native controls](evidence/native.log) verify both words, which finish at identical ordered grades. This is an existence result about words. We do not infer any of the calls from the endpoint.

## Positive operation theorem

For this positive support, **every** compatible equivalence is the restriction of equality modulo a single binary subspace K of the eight-dimensional ambient space. Conversely every such K works. The proof does not assume that the receiver is linear or preserves the comparison rows.

For a nonzero difference d put $A_d=\{x\in R:x+d\in R\}$. Each has 56 points. In this set join x and y if they compare positively. If $f(x)=f(x+d)$, then $f(y)=f(y+d)$ along every such edge. Indeed $x+y$ is charged, pairs positively with x, and also with $x+d$ since $B(d,x)=B(d,y)=Q(d)$. Apply the very same actor $x+y$ in both equations. The checker verifies that every two points have distance at most two. Hence existence of one merger at d forces every merger at d.

Put zero and the merged differences in K. For distinct nonzero d,e in K choose $x\in A_d\cap A_{d+e}$. All such intersections are checked nonempty. Then $x,x+d,x+d+e$ are charged, so transitivity puts $d+e$ in K. Conversely labelling each grade by its coset works by addition on all hits. This proves necessity and sufficiency even when different occurrences have correlated operands. Compared with [Report 15](../REPORT-15.md), even equality of the old comparison row is absent from the hypotheses.

Any nonconstant binary linear reading gives a two-symbol example. Even if **every** hit must remain a change, just 15 symbols suffice. Indeed $f(x+y)=f(y)$ on a hit precisely when $x\in K$. Every charged actor occurs. Thus K must be totally singular, so $K\subseteq K^\perp$ and $\dim K\le4$. A coset can contain at most 16 charged grades. For dimension at most three there are at least 15 classes. At dimension four every nonzero coset contains eight charged grades because $Q(x+k)=Q(x)+B(x,k)$ and $x\notin K=K^\perp$. The checker constructs such a K. This is the exact minimum under the additional visible-change condition.

## Stationary equations

Include an attained silent pair x,y with $D(f(x),f(y))=f(y)$. A subspace from the positive theorem continues to work **iff** for each such pair either

* $x\in K$, or
* no charged representatives of its two cosets compare positively.

Indeed all hits on those two symbols have the unique output $f(x+y)$ in coset coordinates, while the silent equations require the recipient symbol. If no conflict occurs these entries define a common operation.

A simple consequence is particularly useful. Suppose $d\in K$. A single shift of an operand by d preserves its charge precisely when its pairing with d equals $Q(d)$. Testing the four possible representatives using 0 and d gives the following rule.

| Difference d | A silent equation at x,y forces $x\in K$ whenever |
|---|---|
| $Q(d)=0$ | $B(d,x+y)=1$ |
| $Q(d)=1$ | $B(d,x)=B(d,y)=1$ |

For instance in the first row one operand can be shifted and the other cannot. The permitted shift flips their incidence. Both symbols stay unchanged. This rule suffices for the upper certificate below. The full coset criterion handles arbitrary subspaces.

**Exactly eight additional silent equations are necessary and sufficient** to force injectivity or constancy with arbitrary D. With fewer than eight, take a nonzero functional vanishing on their actors. It is nonconstant on R because R spans and contains positive sum triangles. Its two-symbol XOR update works on all hits and all these silences. Indeed every tested actor is zero in the quotient.

For sufficiency take the actors in E basis order and the following recipients, given in E coordinates.

~~~text
actor       1   2    4    8   16  32  64  128
recipient  71  22  238  250   91  62  73  228
~~~

From each of the 255 possible nonzero differences, start with its span. Repeatedly apply the table and take the enlarged span. [All 255 proofs](evidence/silence.json) reach dimension eight. Hence any merger forces the constant representation. An injective representation exists by F18. Removing any one of the eight allows its missing coordinate as a two-value model. The count concerns extra silent equations given the positive support. No claim of optimal total positive routing is needed.

**Exactly six with visible change on every hit.** Now K must be totally singular. For a silent list write W for the span of its sums $x+y$. A nonzero singular vector in $W^\perp$ gives a surviving one-dimensional kernel by the four-representative test. Conversely the first row excludes every other nonzero singular vector since a charged x cannot be in K. Thus rigidity holds exactly when $W^\perp$ is anisotropic. An anisotropic binary space has dimension at most two. Three independent vectors of charge one would have all three pairings one, forcing their sum to be singular. At least six equations follow. The six pairs

~~~text
(4,11) (216,7) (175,64) (92,68) (218,48) (112,157)
~~~

have annihilator $0,95,163,252$ with all three nonzero elements charged. Each such orthogonal pair can occur together on the eight. For example two distinct orthogonal charged vectors are isometric to an initial silent pair by extension of an isometry of their spans in the nonsingular quadratic space. The [full frame calculation](../interlock/Group.md) realizes the isometry. This six-pair refinement is an algebraic test. The issued native tour here installs the eight-pair test.

**What the receiver contributes.** Dropping consistency between repeated inputs admits context-specific replies. Dropping dependence on actual operands admits arbitrary substitutions. Dropping nonconstancy admits one symbol. The proof isolates these alternatives without installing a monitor. A skipped silent call cannot be diagnosed from the terminal roster. No operation which sees only that roster can tell which of the two native tours ran.
