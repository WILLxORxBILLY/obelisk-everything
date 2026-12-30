# Exterior records under composition and inverse calls

[Lean](Peel.lean) · [Enumerative recorder](audit.py) · [Inverse at the deadline](cap.py) · [Exact census](census.json) · [Replay](verify.sh)

**The same one-bit history question has three different sharp costs.** At rank four and length eight, with the entire action and length available at each boundary, seven extra bits suffice to preserve repeat parity under factor substitution. Undo of actual named calls raises this to 21 bits if termination can still be probed. At a strict deadline with only promised inverse calls the exact peak is 18 bits. The distinction comes from which contexts can be applied to a stored result.

## 1 · Interface and the two-sided quotient

Use the full separated profile space of [Relational Origin 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md). The item $a\ne 0$ acts by $x\mapsto x+a$ on $B(x,a)=1$ and fails elsewhere. Retain feasible words in chronological order. A word $w$ already discloses its length and partial action $g_w$ on **all** nonzero starts. A binary join concatenates words when length and feasibility permit. Initial blank and the letters offered at acquisition are explicit. A comparison of two actor names tests equality by the whole profile, since a silent pair can contain distinct actors. No call, event label, clock, or writable register is inferred from static comparisons.

Let $p(w)$ be the parity of the number of immediate repeats. Observe it on every supplied word. Write $f(w),l(w)$ for first and last actors of a nonempty word. With arbitrary finite concatenations and no undo, the exact additional record is

$$ (f(w),l(w),p(w)). $$

For sufficiency the composed effect is $g_v\circ g_u$ on $uv$, so admissibility is already determined. For nonempty factors the new endpoints are $f(u),l(v)$ and

$$p(uv)=p(u)+p(v)+[l(u)=f(v)]\pmod 2.$$

The empty word is an identity. This works for every pair of supplied factors, including repeated use of a single variable. If reversal of the spelling is a constructor, it swaps endpoints, preserves parity and inverts the partial bijection. Reversal of a word differs from undoing the call which created the stored record.

For necessity fix equal effect and length. A parity difference is immediately visible. For unequal first letters prepend the first letter $a$ of one of the words. Every admissible initial point of that word hits $a$, and the action of $a$ permutes its own hit set. This prefix is legal for both words because their initial domains coincide. Their new parities differ. The same suffix argument uses the last actor, since every surviving output hits that actor. This also proves that observable rejection of impossible joins cannot refine this record. These separating contexts themselves need only successes. A duration cap that forbids the additional letter removes that test at its last layer.

**Smallest plane example.** With the three nonzero actors $1,2,3$, the words $112$ and $233$ act only on $3$, returning $1$. Both give parity one. Prepending $1$ changes their parities to zero and one. The three length-one and nine length-two plane words all have distinct effects within their own lengths. The triple is therefore minimal on the plane. At rank four, distinct commuting actors already give an equal-effect pair at length two. In every example, any added observation computed from the old action and length alone gives identical answers on each pair.

## 2 · Exact eventual size of the parity quotient

Fix a nonempty feasible effect $g$ other than identity, choose $x$ in its domain and put $y=g(x)$. Let $W$ be its actor span, $r=\dim W$ and $q=2^{r-1}$ in a finite space. [Origin 09 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) gives domain $x+W^\perp$ and translation by $x+y$. That domain determines $W$. Among words for $g$ of any attainable length $n\ge 2r+12$, the number of distinct residuals for §1 is exactly

$$
\begin{cases}
1&r=1,\\
4&r=2,\\
2q^2&r\ge3.
\end{cases}
$$

Indeed the first letter is among the $q$ actors in $W$ hitting $x$, and the last among the $q$ hitting $y$. Prescribe any such first and last letters $a,b$. After $a$ at $z=x+a$, use a basis of $W$ hitting $z$, each letter twice consecutively. Such a basis exists because the nonzero functional's one set spans $W$. This block returns to $z$ and forces full span. For $r\ge3$ choose three distinct actors $A,B,C$ in $W$ hitting $z$. Insert either $AABBCC$ or $AAAACC$. Both loops restore $z$, start and end with the same letters, and have opposite repeat parities. Route from $z$ to $y+b$ in the remaining $n-2-2r-6\ge4$ calls, then use $b$. The graph on $(x+W)\setminus W^\perp$ from Origin 09 has diameter at most two. In the bipartite case the starting and ending edges leave the required parity because $n$ was attainable. Otherwise a triangle at the starting point adjusts parity when needed. Even excess is filled by backtracking. The resulting word has the required full effect. The loop choice supplies both parities.

For $r=2$ omit the six-letter loop. The same routing realizes every endpoint pair. This graph is a connected finite simple graph of degree two, hence a cycle. Each repeated actor reverses the direction of travel and each different actor continues it. The two directed end edges fix the reversal parity. For $r=1$ the actor is unique. The bound on $n$ is sufficient. In the rank-four census all 225 effects with a singleton input achieve 128 residuals already at length seven.

## 3 · Named undo forces every actor to survive

Consider a relation between words and actual codes. It can use several codes for one word. Require the observable parity, agreement of legal append calls for any shared code, and an actual deterministic update on those codes. Appending the last actor again must be legal. This is automatic for unbounded guarded words. At a finite deadline one may instead offer an explicit terminal test of the hypothetical next parity with its legality, or directly disclose the last actor.

If a code represents two nonempty words, the suffix argument of §1 forces the same last actor. Now require that an actual **named** undo, acting on the current code and that actor alone, return a valid predecessor code. No fresh reading of the old input is permitted. Undo the same name from both representatives. The same resulting code represents both predecessors. Induction gives equality of the entire spelling at fixed length. This argument needs only a valid predecessor. It continues to hold if the identical past physical code must be restored. [Peel.lean](Peel.lean) checks the repeat-probe and undo argument for arbitrary code types, using lists newest first and actual append availability. It makes no assumption that a spelling has only one possible code.

For example, $333$ and $322$ differ in their effects and repeat parities. Appending $2$ gives the same complete effect and the same summary $(3,2,0)$ in both cases. A literal inverse on that summary cannot work. The census checks that no shorter collision of the summary under the same named append exists in rank two or four.

For unbounded histories one can already use the two three-call loops $123$ from $2$ and its reversal $321$ from $2$. Both have domain $\{2\}$ and return $2$. They differ in their first letters. Every choice of $k$ such blocks gives the same length $3k$ and full effect. The $2^k$ spellings require that many distinct codes even with those side data. No finite carrier suffices.

## 4 · An online attaining construction

Let $C_n(g)$ count feasible length-$n$ words of effect $g$. The initial blank is the identity action with unique index zero. A state retains $(n,g,i)$ with $0\le i<C_n(g)$. Order the nonzero action maps by breadth-first discovery from the identity, appending enabled actors in numerical order. For each destination $h$ make consecutive intervals in ascending prior action ID and then ascending actor order. The interval for $(g,a)$ has size $C_n(g)$, exactly when $P_a\circ g=h$ and $h$ is nonempty. Thus

$$C_{n+1}(h)=\sum_{g,a:P_a\circ g=h}C_n(g).$$

Every nonempty word has a unique last actor and prefix. The partition is exact. Appending $a$ adds the interval offset to $i$ and installs $(n+1,h)$. To pop, find the interval, subtract its offset and restore $(n,g)$, recovering the last actor too. These operations are inverses on legal codes, including the exact prior index. Joining blocks decodes the right block from its own code, then appends its actors to the left code. With the split point supplied, both input codes are recovered by popping the specified suffix and re-encoding it from the blank. This describes deterministic operations on deployed inputs, even when the same operand occurs twice. It requires no separate choice for each surrounding context.

The minimum extra labels conditional on a freely usable current $(n,g)$ are $C_n(g)$ by §3, attained by these indexes. One fixed-width field through horizon $H$ needs the ceiling of the binary logarithm of the largest count through $H$. For growing histories recompute the count rows on demand, using unbounded integers and newly provisioned storage. This gives an effective recorder with the index rate from [Origin 12 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-12.md). These counts price the persistent additional field alone. The actor input or an equivalent observation, order of labels, current action, duration, computation, temporary workspace, update rights and storage allocation must all be supplied or implemented. No finite time or bounded temporary space guarantee is implied. For fixed $H$ unrestricted finite tables eliminate runtime scratch at the price of table size. Without length but with the action, use disjoint intervals per length, giving $\sum_{n=0}^H C_n(g)$ labels for recovery of the whole spelling. Through eight this gives a worst case of 1,220,736 in rank four.

## 5 · Hard deadline, promised inverse

Change just the contract at $H\ge2$. No positive length can be added to a terminal word. Its effect, duration and parity remain observable. A known, correct nonempty left or right operand may be supplied to recover the **other** operand of that concatenation. In particular one can remove a known first or last letter. The inverse must work for every matching cut on every deployed code. An incorrect operand is outside the promise, with no accessible rejection bit. No arbitrary reversal, unnamed split or terminal endpoint challenge is available. Below the deadline the suffix test remains available.

Below $H$ distinct same-length spellings require separate codes by §3. At $H$, for each $(g,p)$ build a bipartite multigraph with first and last letters as vertices on opposite sides. Each spelling is one edge, with parallel edges retained. Write $\Delta(g,p)$ for the maximum degree, zero for an empty graph. The sharp number of terminal labels over effect $g$ is

$$\boxed{\Delta(g,0)+\Delta(g,1).}$$

Parity separates the two graphs. Two different edges at one vertex cannot share a code, since removing that known endpoint must recover two distinct shorter spellings. This requires a proper edge coloring even if a spelling is deployable on several codes. Conversely a color identifies a unique word given either actual endpoint. A known nonempty operand supplies that endpoint. Decode the word, cut off the known part and produce the other code by §4. The empty operand uses identity. Each proper split joins two shorter codes that already identify their words, so the forward operation can install the prescribed color. Terminal words cannot be combined with a positive-length partner. Thus the coloring is sufficient under **all** the stated operations. Conditional on a fixed known block, the retained output determines the exact remaining input code. On a finite set each such partial injection extends to a permutation when completion on the unused inputs is unrestricted. No joint permutation identities on unpromised cases are asserted.

To obtain exactly $\Delta$ colors, pad both sides to equal sizes and add dummy edges between deficits until every degree equals $\Delta$. The total deficits match. A positive regular bipartite graph has a perfect matching by counting edges from any subset into its neighbors and applying Hall's theorem. Remove one such matching per color, then discard dummy edges. [cap.py](cap.py) processes whole intervals of parallel edges and verifies the resulting color blocks. The decoder uses a second enumeration inside each endpoint and parity bucket.

Requiring observable refusal for wrong last actors reveals the last actor and restores the §3 bound. Requiring both operands back given only a proper split location also restores it, since each shorter operand must already identify its spelling. Giving the actual known operands as side data changes the result.

## 6 · Rank four, eight calls

The following are exact counts in each singleton-input effect fibre. The effect is the partial map $x\mapsto y$ undefined elsewhere.

| Type | Effects | Spellings per effect | Repeat residuals with further probes | Labels at strict deadline with promised inverse |
|---|---:|---:|---:|---:|
| $x=y$ | 15 | 991,872 | 128 | 123,984 |
| $B(x,y)=1$ | 120 | 1,053,864 | 128 | 134,186 |
| Distinct silent endpoints | 90 | 1,075,200 | 128 | 135,744 |

Across **all** 1,260 attained actions there are 244,857,285 words. The largest interior fibre through length seven has 129,024 words. The deadline column therefore sets the worst-case width of its implementation. Without inverse calls, a pure cap would need only parity at the terminal layer, but length seven already requires 128 labels for repeat monitoring. For example, with adjacent coordinate pairs $(0,1),(2,3)$, the action $10\mapsto5$ has words $1,1,1,1,1,2,4,8$ and $1,1,1,2,2,2,4,8$ at indices zero and one. These share all repeat tests. Index eleven, $1,1,1,2,3,3,4,8$, has the opposite parity with the same two actor endpoints.

**A symmetry constraint.** Each such singleton effect admits a nonzero $z$ perpendicular to both $x,y$. Relabel all actors by the turn $T_z$. This fixes the action and duration and moves every spelling, since its actors span the full space and cannot all be perpendicular to $z$. Any individually relabeling-invariant output bits fail to distinguish this pair, regardless of their number. An ordered basis or a record whose values transform under relabeling changes the premise. The numerical encoder uses named actors. Storing the word as a list of profile objects instead is equivariant under simultaneous relabeling, provided that list construction, copying and retention are available. Neither implementation follows from the static relation alone.

**Replay.** Run `bash verify.sh` in this directory with Lean 4.36 and Python 3.12. Alternatively run `python3 -B audit.py` for the finite audit. It regenerates [census.json](census.json), checks the weighted path total independently by counting possible starts, repeats the count by prepending, checks both ends of all 72,900 transition blocks through length eight in rank four, and tests inverse, reversal and every split on 21,166 sampled codes. All terminal coloring intervals are checked for correct extent and incidence disjointness. The known-side decoder is tested on interval endpoints in representatives of the three singleton types. These finite computations establish the displayed counts. General equivalences and capacity bounds are written proofs except for the two Lean lemmas in §3.
