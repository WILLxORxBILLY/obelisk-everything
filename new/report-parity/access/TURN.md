# One moving target can compute any prescribed answer

An old comparison need not coincide with the extra marking. Can old actors make the answer appear in a single comparison without recording intermediate bits?

**Yes, as a fixed expression using only turns.** Take any finite list of distinct attainable profiles in a connected start with more than three attainable profiles. Prescribe an arbitrary attainable output for each input. Initialize one target at a known seed. There exists one finite word giving exactly the prescribed output on every listed input. The only letters are turns by original seeds and turns by the **same input**, which acts repeatedly. The sequence is fixed in advance.

[Interpolate.lean](Interpolate.lean) proves this, allowing repeated entries with the same desired output. To obtain a bit take a witnessed pair $a,b$, initialize the target at $a$, prescribe $a$ for yes and $b$ for no, and compare the final target with $b$. Reversing the word restores the target in the profile algebra if the comparison leaves it unchanged.

The word depends on the question, the available named actors and their table. Its execution would require the indicated contacts, including reuse of actors and the ability to progress past silent comparisons. [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) defines the total turn. [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) and [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) leave enactment and selection open. The expression uses no feedback, controlled placement, intermediate readout, `change` or external actor. Distinct roles need to be available even where their profiles coincide. The expression gives no instruction for routing contacts or retaining the answer.

## Why the direction matters

If the unknown is exclusively the moving **target**, a fixed word of known turns leaves its profile a linear function of the input. One final comparison with a known actor is another old linear query. Several recorded bits can be decoded nonlinearly as in [Inside.obl](native/README.md). In the opposite direction the turn by unknown $x$ sends a known $v$ to $v+B(v,x)x$. Both the coefficient and the added vector depend on $x$. The stored target can carry the effect into the next contact.

## Proof

Use the profile space $P$ with the induced alternating form. The starting profiles $e_i$ span. Let $T$ contain the start and all finite positive products. By [the earlier orbit theorem](../before/ORBIT.md), seed words act transitively on $T$, preserve addition and comparison, and realize the turn by every member of $T$. Thus the known actors in the proof can always be expanded into seed words.

In [Words.lean](Words.lean) the predicate `S` is used on this **profile** realization. The assumptions are explicit.

* `Connected` means positive paths link the seeds.
* `Separates` means two distinct attainable profiles disagree on a seed. This holds by definition.
* `Wide` requires some attainable $t$ outside $\{0,x,y,x+y\}$ for each two attainable $x,y$. No element of $T$ is zero for a connected start with an edge. Thus having more than three attainable profiles suffices. An extra marking implies this condition. Otherwise the witnessed triangle occupies the entire attained geometry and its two independent entries extend to an old linear question.

### Moving one input while leaving earlier cases unchanged

Fix an input $x$ and a list $Y$ of other inputs. Say two target states are related if some word takes the first to the second at $x$, while acting as the identity on **every** target for every input in $Y$. This is an equivalence relation, using reversal and concatenation. Conjugating by known words preserves the relation.

**Either nothing moves or everything can be moved to everything.** Suppose distinct related states $u,v$ disagree at a seed $s$, say $u$ meets $s$ and $v$ misses it. Turn both by $s$. Then $u+s$ is still related to $v$, giving related neighbours $u,u+s$. If $a,b$ are related neighbours, every $t$ meeting $a$ is related to $a$. When $t$ misses $b$, turning by $t$ and then by $a$ gives the result. When $t$ meets $b$, use $a+t$ instead, which misses $b$ and sends $a$ to $t$. Transport that related edge to every vertex by seed words and follow a positive path. This proves `universal_or_trivial`.

For the empty list ordinary transitivity works. Suppose all moves are possible while fixing $Y$. Add a further case $y\ne x$. Take the two-letter operation $Q$ consisting of the input turn and the known turn by $y$, in an order chosen below. At input $y$ it is the identity. At $x$ every displacement $Q(v)+v$ lies in $\{0,x,y,x+y\}$. Choose a distinguishing seed $p$. Apply the silent letter to $p$ first. Then $Q(p)=p+d$ where $d$ is either $x$ or $y$, hence attainable.

Choose $t$ outside this plane. By induction there is a word $W$ fixing $Y$ and taking $d$ to $t$ at $x$. At this input
$$W(Q(p))=W(p)+t\ne Q(W(p)).$$
The equality uses linearity of the target motion. The inequality follows because $Q$ cannot displace $W(p)$ by $t$. The two orders agree wherever either word is the identity. Undo one order and apply the other. This produces a nontrivial move at $x$ that is the identity at every element of $Y\cup\{y\}$. The preceding dichotomy again gives all moves. This proves `isolate`.

Finally implement the desired outputs one input at a time. The word already constructed takes the next initial target to some attainable state. Correct that state to its prescribed output using a word fixing all earlier cases. The resulting fixed concatenation proves `interpolate` and `bit`. No efficiency bound is claimed.

## Sharp small exception

On the bare triangle identify the three points with $0,1,2$ modulo three **as names**. A turn by $z$ is the reflection $t\mapsto 2z-t$. Every fixed word on a known target therefore produces $A x+B$ modulo three, where $x$ is the reused input. Such a function is constant or bijective. A prescribed nonconstant output with a repeated value is impossible. Even a final comparison with a fixed point gives either a constant or two yes answers out of three. Thus the restriction on size matters for the general theorem. This last argument is by hand. The triangle itself has no extra marking.

[Lean dependencies](logs/words.txt) · [source and scope](INDEX.md).
