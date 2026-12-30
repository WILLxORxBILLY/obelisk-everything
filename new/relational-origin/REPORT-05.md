# 05 · Recover every expression from the smallest comparison-preserving changes

[Lean](Motion.lean) · [Exact finite search](motions.py) · [Source relationships](JOURNAL.md) · [Back to 01](REPORT-01.md)

**A nonzero profile, its division of the other profiles, and one elementary change determine each other uniquely.** One can recognize the elementary changes without naming a single actor or prescribing the turn formula. Erase the comparison table and the fusion operation after keeping just those changes as actions on the points. Both operations can be recovered exactly.

This statement holds on the full space of generated Obelisk profiles, even at infinite rank. Start with F1–F4 and F7–F8, identifying equal profiles. The binary pairing $B$ is symmetric, self-silent, additive and separates profiles. These are the only row hypotheses used below. In particular no geometry, probability, owner, frame, positive update rule, or prior choice of actor enters the classification.

## 1 · Recognize the changes without an actor

Consider **all functions** $g:V\to V$ preserving the comparisons, meaning $B(gx,gy)=B(x,y)$ for every pair. Do not assume linearity, surjectivity or reversibility. Define the support $M(g)=\{x:gx\ne x\}$. Call $g$ minimal if this support is nonempty and no comparison-preserver has strictly smaller nonempty support **by inclusion**. This order continues to distinguish infinite sets of equal cardinality.

**Theorem.** The minimal maps are precisely

$$T_q(x)=x+B(q,x)q,\qquad q\ne0.$$

Each minimal support determines its map uniquely. In fact every nonidentity comparison-preserver has a minimal map supported inside it. Every minimal map turns out to be a reversible involution.

**Proof.** The F18 expression displayed above gives a candidate. It preserves $B$ by expanding the two slots. The two cross terms cancel and the self-term vanishes. Its support is $H_q=\{w:B(q,w)=1\}$, nonempty for nonzero $q$. Its square is the identity by self-silence.

Take any map $g$ as above and any moved point $x$. Put $p=x+gx\ne0$. Each fixed $w$ satisfies

$$B(p,w)=B(x,w)+B(gx,gw)=0.$$

Therefore $H_p\subseteq M(g)$. This is the first reduction. Every moved pair supplies a comparison-preserving candidate contained in the original change.

Two nonempty sets $H_p,H_q$ cannot be strictly nested. Given $H_p\subseteq H_q$, take $u\in H_p$. If $v$ belonged to $H_q$ alone then $u+v$ would belong to $H_p$ alone, impossible. Equal supports give equal profiles by separation. This uses the binary answers essentially.

Suppose now $\varnothing\ne M(g)\subseteq H_q$. Apply the first reduction at **every** moved point. The nesting argument forces $x+gx=q$ each time and $M(g)=H_q$. Hence $g=T_q$. Conversely if $g$ is minimal the candidate supplied by any moved point has its same support, and this argument identifies $g$. This proves the theorem and the existence assertion, without a descending chain argument. [Motion.classification and Motion.rigid](Motion.lean) formalize it.

At finite rank each minimum moves exactly half the words because translation by a single hit exchanges the two answer classes. A larger support moves strictly more. This balance is about cardinality and does not set the rate at which the words occur.

## 2 · Reconstruct the table with the table erased

Keep the unlabelled point set and the family of minimal maps acting on it. The following recipe uses only applying those maps, equality of points, and Boolean disagreement of the resulting truth values.

1. For every point $x$ let $I(x)$ be the set of maps moving $x$. Zero is the unique point with empty $I$.
2. Fuse $x,y$ by finding the unique point $z$ whose set $I(z)$ is the symmetric difference of $I(x)$ and $I(y)$.
3. For a given minimal map $g$, choose **any** point $x$ it moves. The fusion of $x$ and $gx$ names the same point $q$ for every such choice. This is the unique name of that map.
4. Compare $q$ with $y$ by checking whether the map named by $q$ moves $y$. Zero moves nothing.

Why is step 2 guaranteed? The classification indexes the maps once each by the nonzero profiles. For that proof only, the incidence entry at $T_q$ is $B(q,x)$. The entries separate points and add under F4. Thus the required point exists uniquely. Step 3 follows from the displacement identity already proved. Step 4 recovers precisely the original comparison. See [Motion.fusion, Motion.name and Motion.otherness](Motion.lean).

There is also a description on the changes themselves. Two minimal maps fail to commute exactly when their names compare positively. On silent names expand the formulas to see commutation. On positive names $p,q$, applying the two orders to $p$ gives $q$ and $p+q$, which differ. Adjoin identity for zero. Consequently even the **noncommutation table** of the minimal maps, separated from the points, recovers the comparison structure up to isomorphism. The rows of that table recover fusion by disagreement. The names above supply the actual isomorphism when the action on points is available.

This reconstruction uses F4. The F2 assumptions alone do not imply its grammar. For a bare three-item graph with all distinct items comparing positively, the three transpositions are the minimal maps and no point is fixed by all of them. The proposed zero is absent until passing to the generated profiles. The quotient also forgets how many raw items shared a profile.

## 3 · What the port determines

Take a witnessed positive pair $a,b$. Consider just the set $E$ of points on which they agree. Then

$$E=\{w:B(a,w)=B(b,w)\}=\operatorname{Fix}(T_{a+b}).$$

The theorem proves that exactly one comparison-preserving change other than identity fixes $E$ pointwise. Any such map has support inside its complement. That unique map swaps $a,b$. Its name is their fusion. Thus **the agreement relation recovers a word and its action without selecting one side**. In dimensions above two it generally cannot identify the original pair. At rank $N$ each nonzero $q$ comes from $2^{N-2}$ unordered positive pairs. They are the pairs $\{x,x+q\}$ of its $2^{N-1}$ moved points.

The same profile may be named by fusing a silent pair. In that case the associated turn fixes both members of the pair. The positive-pair condition is essential to the swap.

For a new word $x$ in [01](REPORT-01.md), the first test there can now be stated without choosing a special visible actor. **Does some minimal change named by an available word leave every reference point fixed while moving $x$?** That is exactly the hit on $R$. The second test asks whether *any* minimal change fixing every reference and every actual neighbor can still move something. At finite rank the answer must be no, since any nonzero silent direction gives precisely such a change. These are two statements about the same elementary actions.

## 4 · Two separate domains

Suppose two full profile spaces are given with a proposed bijection of their minimal changes preserving both commutation and noncommutation. It extends uniquely to a comparison-preserving linear bijection on the profiles. Send zero to zero and each name to the matched name. Section 2 gives the pairing, and separating comparison rows force preservation of fusion. Conversely every comparison isomorphism conjugates the minimal changes by just that matching.

If only some ports have been matched, suppose at least one extension exists. In finite rank the transported value of a word is the same for **every** extension exactly when the word is in the span of the matched names. Linear combinations agree. Outside that span choose a turn fixing the matched names and moving the word, then precompose any extension with it. With only one matched nonzero port $q$, the turn by $q$ itself already interchanges the sides of every pair it moves while leaving the port matched.

This gives a precise limit for deterministic orientation. A completely specified relationship can fix a relative assignment. The existence of two separate domains supplies neither their matching nor a first event. Neither compression into a Markov state nor a calculation on unchanged invariant comparison bits can select between configurations related by the residual turn. A rule may use a retained asymmetric input if such an input exists. A rule choosing an input or an occurrence is additional structure.

## 5 · What has been checked

[Lean output](evidence/motion.txt) verifies the abstract classification and reconstruction under [Origin.Rows](Origin.lean). [Direct searches](evidence/motions.txt) with scrambled point names exhaust all 6 and 720 preserving functions at ranks two and four by comparing entries during backtracking. They extract 3 and 15 minimal maps respectively. A separate function receiving only these maps reconstructs the whole original pairing and fusion. The search also checks all positive-pair agreement spaces and the raw triangle counterexample. No hypothesis that the search operates on permutations is needed.

Earlier sources already identify a turn from a *specified* silent hyperplane and relate comparison to order of turns. The reduction here starts with arbitrary preserving functions, extracts the named changes by inclusion alone and recovers the original operations from the resulting unlabelled action. The conclusion concerns the exact hypothesis set above. It does not assert historical priority.
