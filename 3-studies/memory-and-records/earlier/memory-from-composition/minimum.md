# When does an answer stop being enough?

Take two distinct marks. Suppose a pair has an answer that is itself a usable mark. Can we always throw the pair away and keep that answer?

**A single failed reassociation makes that impossible** if the pair has to be usable as a block in the same expression. Three inputs suffice to expose the problem. What every longer expression should answer can be left entirely unspecified.

Here memory means a distinction a reusable block must retain beyond its standalone answer. It can be a distinction between two physical records, but the theorem only counts distinguishable summaries. It imposes no physical encoding.

## The Bare Composition Theorem

**Composition alone forces zero additional memory.** If an answer operation is associative, take the answers themselves as summaries and compose them by that operation. This works on arbitrarily many inputs. Examples include taking the first mark, and, for binary marks, returning their disagreement by XOR. The latter is symmetric, depends on both arguments, and still requires no additional record.

Even a nonassociative operation needs no extra block memory if the parentheses are part of the input and only completed subtrees are reused as single marks. Just evaluate the given tree. The following experiment makes one extra demand on how blocks can be reused.

## The Three Places Theorem

Let \(X\) be **any** nonempty set with a single binary table \(a*b\in X\). A single mark answers itself. A pair answers according to the table. We ask for a summary for each block, a standalone readout and a way to join summaries. Each use of a given summary gives the same result with the same partner. For a triple \(abc\), the two cuts \(a\mid bc\) and \(ab\mid c\) must give the same final answer. We prescribe **no** answer for that triple.

A summary containing only the answer suffices exactly when
\[
 (a*b)*c=a*(b*c)\quad\text{for every }a,b,c.
\]
More precisely, let \(e(a)\) be the record of a single mark and \(s(ab)\) that of a pair. If the two sides differ, then
\[
 \boxed{s(ab)\ne e(a*b)\quad\text{or}\quad s(bc)\ne e(b*c).}
\]
**Proof.** If both replacements were possible the left cut would have to read \(a*(b*c)\), and the right cut \((a*b)*c\). The readings contradict the common answer requirement. Conversely, associativity makes the answer alone sufficient for all cuts by induction.

The local proof needs only the two replacements and agreement of the two final readings. The join need not be associative on internal states. It may even be two different procedures for inserting a partner from either side, provided that each gives the prescribed pair answer on two bare marks. No global identity, inverse, clock, probabilities, geometry, or preassigned number of hidden coordinates enters. A free side channel reporting a block's length or provenance would itself be extra information.

For longer experiments we require that each block can be summarized independently and inserted in any position. We can always meet this requirement by keeping the whole string. Two blocks are distinguishable if some common surroundings force different answers. It is legitimate to identify blocks with identical answers in every surrounding when all word answers have been fixed. This follows by substituting one block at a time. The lower bounds below only use necessary distinctions.

## The First Extra State Theorem

The smallest possible witness uses **two marks, three places and three internal states**. One mark makes a discrepancy impossible. Through pairs alone the table can be used directly. For two marks a forced duplicate takes at least three states.

For sharpness choose the binary table that returns zero on \(11\) and one otherwise. Both \(00\) and \(01\) answer 1. On \(001\), replacing both pairs by their answers demands both \(1*1=0\) and \(0*1=1\).

Use states \(1,2,3\), combining by \(\min(3,i+j)\). Encode mark 1 by state 1 and mark 0 by state 2. Read states 1 and 3 as 1, state 2 as 0. The join is associative, fits all four pairs and works for blocks of every length. The two different records of answer 1 are where memory first appears. This particular table is a witness chosen for minimality.

## The Collision Graph Theorem

For each failed reassociation on \(a,b,c\), connect the two possible answers \(a*b\) and \(b*c\). Keep loops. The set of answers having multiple records must meet every edge. Thus a finite \(n\)-mark experiment needs at least
\[
 n+\tau(G)
\]
records, where \(\tau(G)\) is the smallest number of vertices meeting all edges. A loop forces its own vertex. This is the Three Places Theorem applied to every witness. It is a lower bound. Additional demands on reuse can increase the minimum.

There is a large family attaining it. For an odd prime \(p\), take marks modulo \(p\) and return the midpoint \((a+b)/2\). For any desired two distinct answers \(u,v\), choose \(b=0,\ a=2u,\ c=2v\). The two bracketings differ by \((v-u)/2\). Equal adjacent answers require \(a=c\) and give no discrepancy. The graph is the complete graph without loops. **Exactly \(2p-1\) states suffice** if only the single and pair answers are prescribed.

Indeed give each residue \(r\) a core record \(C_r\) reading \(r/2\), and each nonzero residue one extra record \(E_r\) reading \(r\). Each record weighs \(r\) in the additive group. Enter nonzero marks as \(E_r\), zero as \(C_0\). Join any two records of weights \(r,s\) to \(C_{r+s}\). This associative, commutative rule realizes every required answer. It distinguishes an origin. When \(p=3\) the midpoint of distinct marks is the third mark. The five-state rule gives the triple of all three marks the answer zero. Asking why that one mark was selected leads to the [symmetry question](symmetry.md).

[See the minimum records](atlas.html) · [Lean proof of the obstruction and the three-state example](Boundary.lean)

