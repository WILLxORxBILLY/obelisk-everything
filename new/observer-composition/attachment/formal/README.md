# What is encoded by the update itself?

[Lean source](Transition.lean) · [Driver](verify.sh)

Run **bash verify.sh** with Lean 4.36 and Std. The driver checks 36 declarations with warnings treated as errors and prints dependencies. The proofs use at most propext, Classical.choice and Quot.sound. None of these results infers a source channel from the presence of a Boolean expression.

## 1 · A comparison made by the change

Work with a commutative operation $+$ satisfying $x+(x+y)=y$ and a symmetric alternating binary comparison $B$ distributing over $+$ by disagreement. These are the explicit laws in `Law`. No basis, rank, group enumeration, probability or assignment of role names occurs there. F18 offers actor $a$ to recipient $r$. Write $z=r$ on silence and $z=a+r$ on a hit. Then

$$B(r,z)=B(a,r).$$

On silence this is alternation. On a hit expand $B(a+r,r)$ and cancel $B(r,r)$. A hit changes the recipient and the new value differs from the actor. The same actor undoes the update. The declarations `endogenous`, `inactive`, `output_ne` and `turn_twice` prove these facts. They do not give simultaneous physical possession of $r$ and $z$.

## 2 · Unordered support has an exact threshold

Suppose a roster begins with distinct grades and one actual hit takes place. Every live directed hit is allowed. Observe the sets $S,T$ of grades before and after. Forget multiplicity in the second set. The recipient $r$ is the single member lost. If $T$ gains $z$, then the actor is $r+z$. Conversely two sets differing by just this loss and gain arise from one such hit exactly when $r+z$ belongs to $S$ and $B(z,r)=1$. Then the same actor reverses the edit. See `missing`, `delta_iff`, `read_delta` and `reverse_edit`.

**Sharp converse.** The actual directed grade pair is unique exactly when $z$ was absent from $S$. Indeed if $z$ was present, it too can act on $r$. It produces the old actor $a$ and the same final support. The actors are distinct. This proves `collided_actor` and `support_exact`. Three distinct grades are both necessary and sufficient for the failure. Take the three nonzero vectors of a binary comparison plane. A linearly independent roster rules out the obstruction, as does the weaker condition that no live hitting pair has its sum present. For a strict example add a nonzero silent radical direction $w$ to that plane. The four grades $a,r,w,a+w$ are dependent, yet every hitting pair has absent sum. With restricted permissions the second actor may be forbidden. Freshness remains sufficient there.

## 3 · Keeping multiplicities sharpens the answer

Choose a common family of probes $P$. Write $p(x)_i=B(x,P_i)$. The observation is the unordered **multiset** of profile rows before and after the step. The two lists can be permuted independently. The probes must have common coordinates across the observation. A simultaneous permutation of the coordinates in both lists changes none of the equality tests. Independent unlinked probe permutations are outside this hypothesis.

On a hit, one copy of $p(r)$ is removed and one copy of $p(a)\oplus p(r)$ inserted. Thus the componentwise parity difference of the two lists is exactly $p(a)$. This is `joint_bit`. It charges no hidden sorting assumption because the parity is permutation invariant. Computing the observation, storing it or recovering the full deficit can still incur cost.

* The entire update is indistinguishable from waiting exactly when $p(a)=0$ by `invisible_iff`.
* Otherwise there is exactly one row with a multiplicity deficit, $p(r)$. The old and new rows need not be unique. For two hits with equal initial profile multisets the resulting profile multisets agree exactly when both actor profiles agree and both recipient profiles agree, provided the first actor profile is nonzero. In `visible_exact` the forward proof compares parity and the count at the lost row. The reverse proof removes one matching old row from both lists and appends matching new rows.
* For a fixed initial population, identify **each directed hit against all other directed hits and waiting**. The exact conditions are a nonzero actor profile for every hit and injectivity of the ordered pair of endpoint profiles on the directed hits. This is `all_arcs_exact`. Where all hits in both directions are available, it says that the nonisolated vertices have nonzero colors, adjacent vertices have distinct colors and no two unordered edges have the same unordered color pair. This is a harmonious coloring constrained by the available comparisons. The statement concerns grades. Distinct physical residents with equal grades remain indistinguishable.
* Taking every old grade as a probe guarantees visibility because $r$ is a probe. Separation of the old rows then suffices for recovery by `old_hit_visible` and `bag_unique`. Arbitrary grade collisions after a hit do not obstruct grade-level inversion when multiplicities survive, by `reverse_bag`.

## 4 · Detachment defeats even selective positive proofs

Let $v(h)$ denote all already retained observations of a history, $w(h)$ a proposed witness and $q(h)$ the requested answer. Histories include the physical alternatives under test, with their correlations. The extra witness determines the answer exactly when every pair with the same $v$ and different $q$ has different $w$. This is `disjoint_exact`.

A strong independence test is available. Suppose whenever $v(h)=v(k)$ there is an allowed history with that same base view, answer $q(h)$ and payload $w(k)$. Then the pair $(v,w)$ separates $q$ **if and only if** $v$ alone does. Compare the mixed history with $k$. The proof in `detachable_iff` uses no cardinal bound on the report, which may contain an entire transcript.

Even a verifier allowed to decline arbitrary cases cannot positively certify a new proposition on an attained view under that mixing condition. Given a proposed sound acceptance at $(v(k),w(k))$, replace any other same-base history's payload by $w(k)$. Soundness forces the proposition on that history. Hence the base view alone suffices to certify it. See `positive_view_iff` and `detachable_positive`. The mixing hypothesis applies to an adversary model. Its failure alone is insufficient for identification.

Finally `silent_gap` and `erased_pair` show that a recipient-only terminal observation cannot distinguish a silent attempt or a complete turn and undo from waiting. The generic `restored_blind` gives the same result for any full state restored identically. These statements leave open physical access to a genuine intermediate observation. The algebra locates information in an actual change. It cannot make a report come from that change.
