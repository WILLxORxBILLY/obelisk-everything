# Does persistence force valence?

[Change the protected distinction](index.html) · [Symmetry theorem](Sign.lean) · [Control theorem](Valence.lean) · [Verification](check.log) · [Obelisk trials](recovery.json)

**Persistence alone admits indifference.** A requirement to protect a specific distinction can force opposite choices in different circumstances. Those choices can be made with a single comparison. No internal reward calculation is necessary. This is a statement about direction, distinguishability and control. It does not identify any of them with felt pleasure or pain.

## 1. The sign that survives every change of names

Consider the [completed charge model](../../Obeliskal-Theory/Otherness.tex#L156) in any dimension. It is a binary vector space with a nondegenerate alternating bilinear pairing $B$. A turn $T_q(x)=x+B(x,q)q$ preserves the pairing and is its own inverse. In this proof a turn is a change of comparison coordinates. We do not require all these turns to be available physical controls.

Test a precise form of the claim that the two charges alone determine an intrinsic direction. Take a signed score $v(x,y)$ for moving from $x$ to $y$. Give it no preferred reference, goal, clock, or independently marked feature. Require that exchanging the endpoints negate the score and that relabeling both by any turn leave it unchanged. This tests an oriented comparison. It places no restriction on how a contextual theory might evaluate an entire history.

For any two nonzero charges a comparison symmetry interchanges them.

* When $B(x,y)=1$, the turn about $x+y$ interchanges them.
* When $B(x,y)=0$, find $z$ with $B(x,z)=B(y,z)=1$. Such a $z$ exists by nondegeneracy. Take a partner of each charge. If neither is a common partner, their sum is. Apply $T_z$ and then $T_{x+y+z}$. The first adds $z$ to both, and the second adds $x+y+z$ to both.

Consequently $v(x,y)=v(y,x)=-v(x,y)$, so every such score vanishes on active pairs. Zero requires a separate argument. Every turn fixes zero, and every active charge can be sent to every other one. Thus $v(0,x)$ is a constant $c$ for all active $x$. The entire family is

$$v(x,y)=c\left(\mathbf{1}_{y\ne0}-\mathbf{1}_{x\ne0}\right).$$

Every $c$ works, including zero and opposite signs. The [Lean proof](Sign.lean) uses integer scores. The written argument also holds for real scores. This classification applies to the two-charge score under the stated symmetries. The smaller symmetry group of a designated device, a marked charge or a boundary can change it.

The same conclusion applies if $x$ and $y$ are the differences between two possible histories before and after a process. Nonzero means that distinction survives. Zero means it has collapsed. An irreversible merger gives an objective direction of information loss because a common deterministic continuation cannot split identical complete states. It does not determine whether losing this particular distinction helps or harms a system. Restricting the process to invertible turns removes even the active-to-zero transition.

## 2. Two different persistence questions in one device

Use the original [two-cell rule](../closure/README.md). The cells exchange their public bits. S means both read the original snapshot and update together. R means the right cell acts first and the left reads its updated bit, as in the [access experiment](../access/README.md). The selectors and state variables are unchanged.

Each cell carries an old bit $H$, the XOR of its D and d coordinates. Every allowed axis preserves $H$. This gives an [induction for every word in S and R](Valence.lean#L24), even though the axis selected may depend on the state. In particular, histories differing in either old bit can never merge. Perfect persistence of the two memories leaves every timing choice open.

Now test the identity of a complete starting state within the ten-state cycle whose old bits are both zero. Let $s_k$ be its joint charge pair at round $k$, numbered from zero. All ten differ. The same two schedules have these endpoints.

| Starting state | Early change, RSS | Late change, SSR | All simultaneous, SSS |
|---|---|---|---|
| $s_5$ | $s_8$ | $s_0$ | $s_8$ |
| $s_7$ | $s_2$ | $s_0$ | $s_0$ |
| $s_9$ | $s_2$ | $s_2$ | $s_2$ |

Both RSS and SSR yield nine different endpoints from ten starts. RSS merges only 7 and 9. SSR merges only 5 and 7. The merger concerns complete present charges after the indicated schedule, assuming no separate history log. Each fixed-axis turn remains reversible. Two histories can select different axes, which allows their resulting states to coincide.

The mechanism is visible in one update. From $s_7$ the right cell performs K, flipping its public answer from one to zero. Seeing the fresh zero makes the left cell choose K instead of e. The joint transition lands directly on $s_0$, the same destination as from $s_9$. Delaying R by two rounds changes which initial pair encounters this merger.

This is also the earliest such reversal for a common start among equal-length S/R words on this orbit. The [finite search](test.py) checks all words of lengths one through three. Through length two no two words have opposite exclusive collisions sharing an endpoint. The claim is limited to this alphabet and orbit.

## 3. Exact control cost

Hold the actual charge at $s_7$ and supply either $s_5$ or $s_9$ as the alternative that must remain distinguishable. Require the same schedule for both members of the selected pair. The two routes are the only options in this trial. The context is additional information. It is not already encoded in the actual state at 7.

With 5 as the alternative, only RSS protects the distinction. With 9, only SSR works. If both distinctions must survive, neither works. Allow SSS as a third option and all ten starting states stay distinguishable. Thus the forced choice depends both on the alternatives and on the menu.

Let $P(s)=B(s_{\rm left},B+C)$, the XOR of the left charge's responses to the axes named B and C. This probe takes values 1, 0, 0 on states 5, 7 and 9 respectively. For the two possible alternatives $z$, set $k=P(s_7)\oplus P(z)$. Encode RSS as 1 and SSR as 0. For either route $F_a$,

$$[F_a(s_7)\ne F_a(z)]= P(F_a(s_7))\oplus P(F_a(z))=[a=k].$$

Therefore exactly one deterministic policy works in both contexts. It selects $a=k$. The [controller theorem](Valence.lean#L68) proves a controller based on an arbitrary record can do this if and only if the record separates the two contexts. Two possible messages suffice and one fails. Even both complete forecast trajectories from the actual state alone are identical across the two tasks. The relevant missing fact is which other state matters.

A controller could simulate both outcomes and compare them. It can also select directly from $k$ without simulating either outcome or assigning a signed reward. If functional valence means a compelled difference in behavior under this preservation requirement, the example gives it. A separately represented preference, a felt quality and a reason for making one particular distinction constitutive of the self are further claims.

## Reproduction

Run **bash check.sh /Users/will/Developer/obelisk-v6** here with the built checkout and Obelisk Local. Lean checks the symmetry and policy theorems. Python independently replays the schedules, checks the 262,144 concrete comparison-preservation identities and submits endpoint, simulation and context records to the native recovery tool. The [browser test](test.cjs) uses Playwright and Chrome. [Browser log](browser.log)
