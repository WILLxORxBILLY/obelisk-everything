# Does F19 force equal observable futures?

**The original crossing equates final profiles. It does not force every future answer to agree.** Which answers agree depends on what the framework is reading. The [comparison with the latest branches](live/README.md) uses their actual Lean definitions.

| What is read | Does equality follow? |
|---|---|
| Current profile after any common suffix | Yes, for all starts and inputs |
| Which meanings are present, from the bare pair | Yes, even after any legal prefix, with preparation retained |
| Which meanings are present, for arbitrary starts | No. Three seeds separate named states. Four give 11 versus 10 active pairs with equal length and no dependence on names |
| Final charged sign reading of Step 114 | Yes, on its stated domain, on either side |
| Arbitrary signed right product in the dictionary | Exactly when the crossing actor has no active partner or squares to $-I$, in an active-product-closed collection |
| A question on the trace in F21 | No. One plane, one bit and one common additional turn suffice even with preservation of every distinction |

The [charged path](native/PATH.md) shows both sides in one calculation. Every input and product squares to $-I$. Both final words are $-iJJ$, yet comparing the retained intermediate with the same fourth input gives opposite answers. The two six-item comparison graphs differ by just one edge.

This study adds no rule selecting a history or making a new question compulsory. In particular the sign failure with a positive-square actor and the four-seed example are outside the bare one-pair charged-sign question.

In chronological order compare $L=[y,a]$ with $U=[a,T_a y]$ from target $x$, where $T_a x=x+B(x,a)a$. The order of application is opposite to the written order of functional composition. The original identity $T_a T_y=T_{T_a y}T_a$ equates the transformations on **all** targets. Every common subsequent word therefore gives the same profile. Any observation determined by that profile agrees forever.

[F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) instead leaves a function of a trace open. Equal futures require agreement for every admitted continuation including the empty one. Nothing in the profile identity erases a comparison already made. If mechanical equality for that very view is required before authorizing a replacement, it includes the conclusion as a premise. The counterexample shows why such certification has content. It gives no license to perform an uncertified substitution.

[Sources, prior claims and verification](INDEX.md) · [Native witness](native/CROSSED.md) · [Preceding signed-table question](../futures/README.md)

## One bit and one plane

Take one other pair $X,Z$, set $J=X+Z$ and start at $Z$. Compare $[X,Z]$ with $[Z,J]$. Keep the XOR $P$ of the two target comparison answers. This uses `other` on existing `compare` readings. It is evaluated from the trace, without ever changing a turn. For a delayed test take the single bit $P\land B(X,\text{current target})$, using `change`.

| History | Comparisons on the target | Target | Parity | Delayed test |
|---|---|---|---|---|
| $X,Z$ | 1, 1 | $X$ | 0 | 0 |
| $Z,J$ | 0, 1 | $X$ | 1 | 0 |
| $X,Z,Z$ | 1, 1, 1 | $J$ | 1 | 1 |
| $Z,J,Z$ | 0, 1, 1 | $J$ | 0 | 0 |

The current target and displayed bit agree. The same next $Z$ is positive on both sides and separates the displays. One extra step is shortest for a delayed distinction. A single binary observation is minimal. One nontrivial charge plane suffices, while a one-dimensional alternating form is zero. The [native census](native/CrossedRows.lean) checks all 64 triples on the plane. Both endpoints and the answer to “did any step fire?” agree in every case. Exactly 12 parities differ.

The compared sequences are F20 words of **scheduled target turns**. A zero answer leaves the target alone. We distinguish a silent comparison from a refused interaction. The view counts no separate preparation of the crossed actor. The comparison uses the free continuation menu in F21 before a law is supplied. It asserts no autonomous selection, no compulsory storage, and no permission to replace one history with the other.

## Any alternating frame, any continuation

Write $p=B(x,y)$, $u=B(x,a)$ and $v=B(y,a)$. The two answer pairs are $(p,u+pv)$ and $(u,p)$ over the binary field. For **every common suffix** $t$,

$$P_x(Lt)+P_x(Ut)=B(x,y)B(y,a).$$

All later answers match. This formula also rules out any uniform actor-only repair of the parity for an active pair. With $x=y$ the difference is zero and with $x=a$ it is one. Counting the preparation of $T_a y$ as one extra positive event fixes the latter input and spoils the former.

In particular, the conclusion survives strong reversibility tests. Folding the observations in one bit gives $(x,b)\mapsto(T_a x,b+B(x,a))$. Every step is an involution, every silent step is identity, every common word preserves all distinguishable futures for every view, and adjacent actors obey the Artin braid. The bit never affects the next comparison. For the parity display two states have equal future rows exactly when their bits and comparison profiles coincide. The empty test and single letters decide this.

## A sharp four-turn result

Append the reverse of $U$ to $L$. The resulting word $[y,a,T_a y,a]$ is the identity transformation on **every** profile. Its parity at $x$ is $B(x,y)B(y,a)$ by the formula above and cancellation of $U$ with its reverse. For any desired nonradical $y$, choose $a$ other to $y$. This gives **the entire original comparison query** $x\mapsto B(x,y)$ without changing a single final profile. A radical direction gives the zero query.

Conversely the parity of every fixed word is one initial comparison. If the tail gives $B(x,z)$, prepending $a$ gives $B(x,a)+B(T_a x,z)=B(x,a+T_a z)$. This works for degenerate forms as well. Thus over a binary frame of rank $r$ exactly $2^r$ different parity functions occur already among the length-four identities. They remain distinct after any fixed common suffix. This is a statement about many possible starting targets. A single run keeps one bit.

**Four is shortest for a nonzero parity on a global identity.** One or two steps that return the target have even firing parity. If three turns give the identity on all inputs, the first two compose to the third, an involution. They commute, so the first two actors are silent to each other. Their joint firing parity then equals the third comparison by $B(T_c x,x)=B(x,c)$. A return at just one input is a weaker condition.

## Exact boundary for any view of this bit

Fix a start and let the view be any function $v$ of the target and the accumulated bit, initially zero. Equality of the two crossed future rows after **every** prefix holds exactly when the answer after every word $w$ is $v(T_w x,0)$. For a nonisolated start the loop above switches the bit there. Applied before any $w$, it forces equality for both phases at every reachable endpoint. Isolated starts never change. Conversely an endpoint answer respects the original transformation identity. [Views.factors](Views.lean) proves both directions. This conclusion concerns views of this particular pair of coordinates. It does not classify all functions on free traces.

## Keeping all present meanings

[The framework's retained-state test](state/README.md) gives a second counterexample without an extra bit. Both constructions are legal in the original `State.Can` semantics. They agree on the final target, yet their six retained items have 11 versus 10 active pairs. The exact criterion for equality in every active-input crossing is that every positive pair missing its sum be isolated from all other present meanings.

## Keeping the dictionary sign

[The signed criterion](WORDS.md) answers the preceding [fifteen-gap question](../futures/THRESHOLD.md) for ordered dictionary products. A crossing actor with an active partner preserves all crossed sign answers in an active-product-closed collection exactly when it squares to $-I$. Otherwise an active partner and their product give an immediate, permanent sign difference. [The unsigned-actor test](SQUARES.md) explains what is missed by comparing only four positive target steps.

With [silent initial comparisons included](state/SILENT.md) and actor preparation still retained, every crossing preserves the state exactly when the set is closed under positive sums or contains at most two meanings. [Bare.future](state/Bare.lean) shows the same criterion holds after every legal prefix.

## Arbitrary views on the fifteen unsigned actors

[Length, permutation and the starting target](NET.md) gives a classification for the full transposition alphabet. If every distinction survives a common letter, contextual crossing equality holds exactly for views determined by word length and net permutation. Five return tests at the start, together with contextual crossing, force dependence on the final target alone even without assuming preservation.

[Two return tests suffice](RETURNS-LOWER.md) if longer tests are allowed. On the six sites starting at 01, compare each of `02 02 01 23 34` and `45` with the empty word under every suffix. Together with contextual crossing equality this is equivalent to endpoint dependence. Two is the least possible number of such tests, and six is the least total length.
