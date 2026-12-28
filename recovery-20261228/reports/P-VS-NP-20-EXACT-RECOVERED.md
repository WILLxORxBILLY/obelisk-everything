# P VS NP — 20 exact archived bodies recovered

These messages were excluded from the earlier historical reader, which retained original body hashes. Independent Dec 20 pinned-session visible snapshot gives the bodies; every complete UTF-8 body matches its source SHA-256 and role. All predate the overnight incident. The original JSON records, including source timestamps, are in the companion file; the added Markdown headings are not part of the message body.

## 1 · U · 2026-12-20T12:30:52.000Z

Address: `18.1.7900` · SHA-256: `0ce5537fb2f16153a6ce0fe3235daf5401db13287ea1eb1122412f000d9ec4d1`

THEN DO THAT. USE .OBL AND OBELISK CORE. WHAT DOES IT ACTUALLY COST TO CONSTRUCT AND UPDATE THE OVERLAPPING HISTORY COVERS IN ONE EXECUTABLE HISTORY? PROVE IT OR FIND THE OBSTRUCTION. .OBL 32 WORDS THE MATHS THE LOGIC ALL OF OUR CONSTRUCTIONS AND FORMULATIONS AND EVERYTHING GROUNDED DETERMNINSTICALLY. THIS INCLUDES CURVATURE LIGHT MEMORY ENTROPY ORTHOGONALITY POLYNOMIAL TIME BACKREACTION DISTINCTION OTHERNESS AND ALLLLL THE REST


## 2 · C · 2026-12-20T12:30:52.000Z

Address: `18.1.7903` · SHA-256: `041e21007a7b71dae2963afb69091a511b9077f9d318c57b7c2ab128005acc9a`

I’ll check the existing four-profile machine in `.obl` and Core, including initialization, both updates, and output on one shared execution path. I’ll report what that implementation costs and distinguish it from any claim of optimality.

## 3 · C · 2026-12-20T12:30:52.000Z

Address: `18.1.7954` · SHA-256: `67e9e138407cbf43f4984eeb659df2375ba8ae68e91142cfa2f921003f42309a`

The existing `History.obl` supplies the next memory as a table. I’ve replaced that lookup with explicit `other` and `change` operations. I’ll check the resulting wires against the original table at every step, including histories where the physical profile stays at zero and memory changes.

## 4 · C · 2026-12-20T12:30:52.000Z

Address: `18.1.7985` · SHA-256: `5c859a94db71e67dbd906d2cb58d68a3e7a6fa465df5c22f73259298c1c03de7`

Lean proved that the machine returns a permitted action after every finite sequence of turns. The `.obl` and Core runs also matched all 3,852 checked bits. I reconstructed the cover from four starting pairs and verified all 12 transitions on the six reachable pairs.

## 5 · A · 2026-12-20T12:30:52.000Z

Address: `18.1.7994` · SHA-256: `054bbf2ce548d2127339c6b4fb52f740217a5e4beaf195aa5b72b3d2674ec951`

**We now have an executable overlapping-history machine in `.obl` and Obelisk Core, with an independently checked Lean proof of correctness for every finite history.**

The important change from the previous pass is that we have replaced the supplied memory-transition tables with explicit constructions from `other` and `change`. The new machine constructs its initial memory, updates it and produces its permitted output through one ordered sequence of operations.

For the original four-profile example, the implemented cost is

\[
\boxed{
\begin{aligned}
\text{Persistent memory}&=2\text{ bits},\\
\text{Reachable memory states}&=3,\\
\text{Initialization}&=1\text{ change},\\
\text{Each supplied turn}&=2\text{ changes},\\
\text{Output}&=0\text{ additional changes}.
\end{aligned}
}
\]

These are verified construction costs. The minimum number of paid operations across every possible implementation remains unproved.

## Executable work

| Artifact | Contents |
|---|---|
| [Integrated derivation](./history-replay-29159/README.md) | Mathematical definitions, construction, accounting and interpretation |
| [Trace1.obl](./history-replay-29159/Trace1.obl) | Initialization, one arbitrary turn and both outputs |
| [Trace5.obl](./history-replay-29159/Trace5.obl) | Five consecutive turns in one shared computation |
| [Obelisk Core execution](./history-replay-29159/Trace5.core.json) | Actual Boolean execution graph with expected digest |
| [Machine.lean](./history-replay-29159/Machine.lean) | General cover theorem and concrete correctness proof |
| [Lean kernel results](./history-replay-29159/Machine.log) | Both theorems checked without axioms |
| [Execution receipts](./history-replay-29159/verified.json) | Source and runtime digests |
| [Reachable cover](./history-replay-29159/closure.json) | Every reachable world-memory pair and transition |
| [Independent checker](./history-replay-29159/check.py) | Deterministic construction and verification |
| [32-word language dictionary](./concord-29159/Lexicon.md) | Exact definitions, signatures and executable examples |

# I. Begin with the original distinction

Take the established comparison frame.

\[
B(A,A)=B(B,B)=0,
\qquad
B(A,B)=B(B,A)=1.
\]

Generate the original four profiles through otherness.

```obl
model Policy {
 port [A,B]
 compare = [[0,1],[1,0]]
}

q0 = other(A,A)
qAB = other(A,B)

case points = [q0,A,B,qAB]

read x = compare(A,points)
read y = compare(B,points)
```

The resulting coordinates are

\[
X=\{00,01,10,11\}.
\]

The admitted interactions are the original turns

\[
T_A(x,y)=(x,x\oplus y),
\]

\[
T_B(x,y)=(x\oplus y,y).
\]

Retain the previously established permission formulation.

| World | Permitted actions | After \(A\) | After \(B\) |
|---|---|---|---|
| 00 | \(a,b\) | 00 | 00 |
| 01 | \(b,c\) | 01 | 11 |
| 10 | \(a,c\) | 11 | 10 |
| 11 | \(a,b\) | 10 | 01 |

The permission relation is an explicitly supplied law of this model.

The question is whether one machine can continue producing a permissible action through every admitted history without progressively reacquiring its original world.

It can.

# II. Construct the overlapping memory

Let the memory be represented by two Boolean readings \(u,v\).

Use the following encoding.

| Memory | \(u\) | \(v\) | Possible worlds | Output |
|---|---:|---:|---|---|
| \(M_1\) | 0 | 0 | 00, 01 | \(b\) |
| \(M_2\) | 1 | 0 | 00, 10 | \(a\) |
| \(M_3\) | 0 | 1 | 00, 11 | \(a\) |

The fourth binary code is unreachable.

The important structural property is that the world \(00\) belongs to all three memory sets.

\[
C_1\cap C_2\cap C_3=\{00\}.
\]

Consequently, a world does not uniquely determine its historical memory.

### Initialization

Construct the initial code by

\[
v_0=xy,
\]

\[
u_0=x\oplus v_0.
\]

In actual `.obl`,

```obl
read v0 = change(x,y)
read u0 = other(x,v0)
```

This produces

| World | \(v_0\) | \(u_0\) | Initial memory |
|---|---:|---:|---|
| 00 | 0 | 0 | \(M_1\) |
| 01 | 0 | 0 | \(M_1\) |
| 10 | 0 | 1 | \(M_2\) |
| 11 | 1 | 0 | \(M_3\) |

One paid product.

# III. Construct the decision

Define

\[
a_t=u_t\oplus v_t,
\]

\[
b_t=1\oplus a_t.
\]

The single output bit \(b_t\) selects action \(b\) when one and action \(a\) when zero.

```obl
read a0 = other(u0,v0)
read b0 = other(unit,a0)
```

The output requires only otherness and the admitted constant.

At initialization,

\[
a_0=(x\oplus xy)\oplus xy=x.
\]

The paid term cancels from the immediate decision.

**The initial decision does not require the entire distinction that the machine constructs to support its future execution.**

That is visible directly in the executable expression.

# IV. Construct the next memory

Supply a turn selector

\[
s_t=
\begin{cases}
0& A,\\
1& B.
\end{cases}
\]

The update is

\[
\boxed{
\begin{aligned}
u_{t+1}
&=v_t\oplus s_t(u_t\oplus v_t),\\
v_{t+1}
&=u_t\oplus s_t(1\oplus v_t).
\end{aligned}
}
\]

The actual one-step program is

```obl
read r1 = change(s0,a0)
read nv1 = other(unit,v0)
read t1 = change(s0,nv1)

read u1 = other(v0,r1)
read v1 = other(u0,t1)

read a1 = other(u1,v1)
read b1 = other(unit,a1)
```

Both updated readings use the previous memory. The intermediate observation \(a_0\) is shared between the current decision and the next update.

### When \(s=0\)

\[
(u',v')=(v,u).
\]

This realizes the permutation

\[
M_1\mapsto M_1,\qquad
M_2\leftrightarrow M_3.
\]

### When \(s=1\)

\[
(u',v')=(u,1\oplus u\oplus v).
\]

This realizes

\[
M_1\leftrightarrow M_3,\qquad
M_2\mapsto M_2.
\]

Therefore the complete memory transition structure is

\[
\begin{array}{c|cc}
 &A&B\\ \hline
M_1&M_1&M_3\\
M_2&M_3&M_2\\
M_3&M_2&M_1
\end{array}
\]

Both transformations are reversible permutations of the reachable memory states.

# V. Reconstructing the cover from execution

I independently reconstructed the reachable world-memory relation from the implemented initialization and update operations.

The initial relation contains four pairs.

\[
\begin{aligned}
&(00,M_1),\\
&(01,M_1),\\
&(10,M_2),\\
&(11,M_3).
\end{aligned}
\]

Closing it under the two interactions introduces exactly two additional pairs.

\[
(00,M_2),\qquad(00,M_3).
\]

There are six reachable pairs and twelve directed transitions.

The complete relation is

| World | \(M_1\) | \(M_2\) | \(M_3\) |
|---|:---:|:---:|:---:|
| 00 | ● | ● | ● |
| 01 | ● | | |
| 10 | | ● | |
| 11 | | | ● |

Reading vertically recovers the original overlapping cover.

Reading horizontally exposes where historical information can persist beyond the present world.

[Exact reachable relation and transition data](./history-replay-29159/closure.json)

The machine itself does not enumerate these six pairs during execution. It carries the two-bit code.

# VI. The proof for arbitrary histories

The finite executions provide pointwise verification.

I also instantiated the general cover theorem with the actual Boolean initialization and update laws.

The invariant is

\[
\boxed{
\operatorname{Live}(m,p)
\iff
m\ne11
\land
\left(
p=00\ \lor\ m=i(p)
\right).
}
\]

It states exactly which historical memories are permissible above each current profile.

The proof establishes three obligations.

### 1. Initialization

\[
\forall p,\quad \operatorname{Live}(i(p),p).
\]

### 2. Permission

\[
\forall m,p,\quad
\operatorname{Live}(m,p)
\Longrightarrow
g(m)\in P(p).
\]

### 3. Preservation

\[
\forall s,m,p,\quad
\operatorname{Live}(m,p)
\Longrightarrow
\operatorname{Live}(\delta_s(m),T_s(p)).
\]

Induction then establishes

\[
\boxed{
\forall p,\forall w\in\{A,B\}^{*},
\quad
g(\delta_w(i(p)))\in P(T_w(p)).
}
\]

The actual Lean theorem is

```lean
theorem legalForever :
    ∀ p w, allowed (runWord world p w)
      (emitB (runWord tick (startMem p) w))
```

The kernel returned

```text
'reachCover' does not depend on any axioms
'legalForever' does not depend on any axioms
```

[Proof source](./history-replay-29159/Machine.lean) · [Kernel output](./history-replay-29159/Machine.log)

This establishes correctness through arbitrarily long finite histories for the specified machine.

# VII. Actual execution accounting

I generated six programs, covering every initial profile and every binary interaction sequence through length five.

Each program forms a single ordered graph. Earlier intermediate readings are available to later operations.

| Turns | Executions | Paid `change` | `other` operations | Checked output and state bits |
|---:|---:|---:|---:|---:|
| 0 | 4 | 1 | 3 | 12 |
| 1 | 8 | 3 | 8 | 48 |
| 2 | 16 | 5 | 13 | 144 |
| 3 | 32 | 7 | 18 | 384 |
| 4 | 64 | 9 | 23 | 960 |
| 5 | 128 | 11 | 28 | 2,304 |
| **Total executions** | **252** | | | **3,852** |

All 3,852 bits matched the original reference transitions and outputs.

The `.obl` programs verify equality through forced-zero disagreement. The corresponding Core graphs execute the explicitly constructed Boolean operations and compare their records against the independently evaluated reference.

The Core requests also passed deterministic digest replay.

For a history of length \(L\), the generated implementation has

\[
\boxed{
C_{\mathrm{change}}(L)=1+2L
}
\]

and

\[
\boxed{
C_{\mathrm{other}}(L)=3+5L.
}
\]

These counts include the output after every turn. The unsimplified initial expression retains one redundant XOR.

The streaming implementation has linear execution time in the number of supplied interactions and constant persistent workspace. The exhaustive verification procedure separately enumerates the input histories.

# VIII. Curvature, light, memory, entropy, orthogonality and backreaction

The same execution permits several of the earlier foundational questions to be stated exactly.

## 1. Memory after return

Begin at the world \(00\), initially in \(M_1\).

Consider three histories.

| History | Final world | Final memory | Output |
|---|---|---|---|
| \(AA\) | 00 | \(M_1\) | \(b\) |
| \(BA\) | 00 | \(M_2\) | \(a\) |
| \(AB\) | 00 | \(M_3\) | \(a\) |

The world has remained fixed throughout.

The history has changed which subsequent decisions are made.

Thus the present world alone fails to determine the memory.

The earlier light and memory inquiry distinguishes material arrangement, interaction and observation. Here those distinctions have an exact finite realization as the world, supplied interaction history and emitted decision.

[Original light inquiry](./Obelisk-light-and-cell/light-inquiry/INQUIRY.md)

## 2. Orthogonality

Let \(R(w)\) be the final-world observation and \(Q(w)\) the emitted action.

Then

\[
R(AA)=R(BA),
\]

while

\[
Q(AA)\ne Q(BA).
\]

Hence

\[
(AA,BA)\in R^\perp
\]

and

\[
(AA,BA)\notin Q^\perp.
\]

Therefore

\[
R\not\vdash Q.
\]

There is a second distinction.

\[
Q(BA)=Q(AB)=a.
\]

But supply one further \(B\).

\[
Q(BAB)=a,\qquad Q(ABB)=b.
\]

The current output fails to determine its own future response.

That is a concrete failure of `reuse`.

## 3. Entropy

Assign equal probability to \(AA\) and \(BA\) from the fixed initial world.

The final world is deterministic.

\[
H(X_{\mathrm{final}})=0.
\]

The decision remains equiprobable.

\[
H(Q_{\mathrm{final}})=1.
\]

Therefore

\[
H(Q_{\mathrm{final}}\mid X_{\mathrm{final}})=1.
\]

When the memory is supplied,

\[
H(Q_{\mathrm{final}}\mid M_{\mathrm{final}})=0.
\]

This is precisely one missing decision bit under the specified distribution.

`force` captures the underlying possibility structure without assigning probabilities.

## 4. Order and curvature

The memory transformations do not commute.

\[
\delta_B\delta_A(M_1)=M_3,
\]

\[
\delta_A\delta_B(M_1)=M_2.
\]

The two orderings preserve the same underlying world while transporting its historical memory differently.

This establishes finite path dependence in the declared transport system.

A physical curvature interpretation would additionally require specified geometric observables and a correspondence between their transport and these memory transformations. Those data are absent from this machine.

## 5. Backreaction

The present implementation satisfies

\[
p_{t+1}=T_{s_t}(p_t).
\]

Its world transition takes no memory or emitted-action argument.

Consequently, holding the world and selector fixed while changing memory cannot change the next world.

The machine exhibits retained historical distinction and history-dependent action. It has no physical backreaction mechanism.

That separation agrees with the earlier reconstruction of the backreaction investigation, where the measurable consequence depended on the actual coupling and calibration assumptions.

[Recovered backreaction argument](./observatory-20261219/reconstruction/derivations/horizon/counterreading.md)

---

# IX. Concordance with the 32 words

The entire executable construction fits within the existing vocabulary.

| Words | Role in this study |
|---|---|
| `model`, `case` | Fix the execution domain. |
| `port`, `compare` | Establish the original paired profile coordinates. |
| `bit`, `read` | Supply constants, observations and external selectors. |
| `other`, `change` | Construct every memory and output wire. |
| `branch` | Express the controlled choice between the two updates. |
| `turn` | Define the underlying world evolution. |
| `covers`, `force` | Establish recovery and equality obligations. |
| `perp`, `cancel` | Distinguish observational collisions and higher-order cancellation tests. |
| `derive` | Describe finite expressibility from the admitted readings. |
| `reuse`, `reversible` | Characterize continuation consistency and the memory permutations. |
| `compile` | Supply the present-world quotient comparison. |
| `build`, `encode` | Specify the separate resource judgments for constructing a bank and forming a sufficient record. |
| `prove`, `refute` | Assert the declared positive and negative judgments. |
| `line`, `word`, `braid`, `produce`, `witness`, `compose`, `enact` | Additional geometric, signed and interaction operations. This particular Boolean machine does not require them as extra primitives. |
| `switch`, `decide`, `perp_inf` | Separate decision and asymptotic judgments. The current finite machine does not establish these broader claims. |

No new primitive was introduced into the grammar.

---

# X. What is established

The overlapping cover is now executable from the original Boolean readings.

Its construction is explicit.

Its updates are explicit.

Its outputs are explicit.

Its shared intermediates are explicit.

Its reachable relation has been reconstructed.

Its finite executions have been verified independently through `.obl` and Obelisk Core.

Its correctness through arbitrary finite histories has been proved in Lean.

The remaining mathematical distinction is between **the cost of executing this particular representation** and **the least possible cost of discovering and executing a sufficient representation**.

This pass establishes the former for the original finite example. It does not establish a universal optimality result or resolve the unrestricted complexity question.

## 6 · U · 2026-12-20T12:37:20.000Z

Address: `18.1.8003` · SHA-256: `6f21fd0e8e401c426aa501dc934d889a842286660e00812b2729f0dd487f1a57`

NOW PROVE IT OR FIND THE CHEAPER CONSTRUCTION. IS 1+2L ACTUALLY FORCED ACROSS ALL ADMISSIBLE ENCODINGS, OVERLAPPING COVERS AND SHARED INTERMEDIATES FOR THIS FOUR-PROFILE MACHINE?FUCK YES KEEP GOING. USE .OBL AND OBELISK CORE TO FORCIBLY DERIVE HOW A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY. CHARGE EVERYTHING. MATCHED CONTROLS AND FULL VISUALIZATION. .OBL 32 WORDS THE MATHS THE LOGIC ALL OF OUR CONSTRUCTIONS AND FORMULATIONS AND EVERYTHING GROUNDED DETERMNINSTICALLY. THIS INCLUDES CURVATURE LIGHT MEMORY ENTROPY ORTHOGONALITY POLYNOMIAL TIME BACKREACTION DISTINCTION OTHERNESS AND ALLLLL THE REST INCLUDING GRAVITY FROM ANGLES FIVE VELOCITIES LIKE COME ON. READ THIS SESSION BACK TOO. UNDERSTAND THE BIGGER PICTURE HERE. ONE BIT. SHANNON ENTROPY. NON INVERTIBLE SYMMETRIES AND INDIVISIBLE STOCHASTICS. LAUNCH UP TO 3 SOL 6.2 AGENTS FOR HELP


## 7 · C · 2026-12-20T12:37:20.000Z

Address: `18.1.8006` · SHA-256: `2aa5d374bf1bbd8c304583d1d47dd3b990236cfb78a66146766b11d5e2eac922`

I’ll check what the four-profile contract actually requires, then test cheaper implementations against the same histories. I’ll also separate a bounded initial seed from bounded total memory, since those assumptions give different answers about autonomous growth.

## 8 · C · 2026-12-20T12:37:20.000Z

Address: `18.1.8070` · SHA-256: `c666bd8d39a6549eee2d60dae21964682022b0bfdad2bd2c64329dd1969c8e83`

I found a cheaper controller for the original permission task. It uses the same two storage bits and saves the initialization product by keeping all four profiles. It can choose a different legal action at `00`, so I’m checking exact output replay separately. I also have a bounded-seed construction where the required distinctions grow, and I’ll show exactly which resource grows with them.

## 9 · C · 2026-12-20T12:37:20.000Z

Address: `18.1.8137` · SHA-256: `292d07409d57f92d99ffebfd424938644cb30837a40a398699ccca5f22284c38`

The five-turn comparison is complete. Both cheaper graphs used 10 paid products against 11 for the continuing replay. One reproduced every action exactly and stopped. The other can continue indefinitely, but it chose a different permitted action on 31 of 128 histories. The autonomous test also shows why counting only the two controller bits would understate the cost.

## 10 · C · 2026-12-20T12:37:20.000Z

Address: `18.1.8176` · SHA-256: `692715deeae7f9a96788ff0658e7c55f42f664a57215a7b9c41d0c86964beb38`

The matched runs first disagree on the turn at tick 36 and on the output at tick 37. I also found a stronger result for the growing run. Even if the machine may choose any of the three permitted actions, no eventually periodic output can stay legal forever. I’ll include the proof and distinguish what the generator supplies from what the controller must remember.

## 11 · A · 2026-12-20T12:37:20.000Z

Address: `18.1.8185` · SHA-256: `5d7bab2f5acde2f949231fdaa9ee5af4ffde9e3ddc0aa76cc8e59533e1e9ac61`

**The \(1+2L\) cost is not universally forced.** I found two cheaper constructions, implemented both in `.obl` and Obelisk Core, and checked the relevant identities in Lean.

I also established something more consequential for the autonomous-generation question.

**A fixed deterministic seed can generate interactions for which indefinitely maintaining even one permissible decision bit requires unboundedly many distinguishable states in the closed system.**

This happens with zero fresh randomness. The distinction between bounded initial information and bounded persistent state is essential.

## Open the work

- **[Interactive visualization — autonomous growth, matched controls and all 128 five-turn histories](./history-control-29159/index.html)**
- [Complete derivation and resource accounting](./history-control-29159/README.md)
- [Executable `.obl` and Core generator](./history-control-29159/run.py)
- [Lean proof of the cheaper controller](./history-control-29159/Control.lean)
- [Lean proof of unbounded future distinguishability](./seed-return-29159/Oscillator.lean)
- [Execution receipts](./history-control-29159/verified.json)
- [The 32-word executable dictionary](./concord-29159/Lexicon.md)

![Autonomous generation and comparison of cheaper controllers](./history-control-29159/comparison.svg)

# I. Falsifying the \(1+2L\) conjecture

The original machine has four physical profiles, three overlapping historical records and two possible externally supplied turns.

Its permission law is

| Profile | Permitted actions | After \(A\) | After \(B\) |
|---|---|---|---|
| 00 | \(a,b\) | 00 | 00 |
| 01 | \(b,c\) | 01 | 11 |
| 10 | \(a,c\) | 11 | 10 |
| 11 | \(a,b\) | 10 | 01 |

The previous construction used

\[
v_0=xy,\qquad u_0=x\oplus v_0
\]

and subsequently

\[
u'=v\oplus s(u\oplus v),
\]

\[
v'=u\oplus s(1\oplus v).
\]

Here \(s=0\) supplies \(A\), and \(s=1\) supplies \(B\).

Its cost was

\[
1+2L
\]

paid changes.

There were actually three different obligations concealed inside the original question.

1. Produce a permissible decision at every step.
2. Reproduce exactly the decisions made by the previous historical machine.
3. Preserve the previous machine's historical memory for subsequent execution.

Separating those obligations produces two counterexamples to universal necessity.

## Construction A — retain the profile

The native turns already give us

\[
\boxed{
\begin{aligned}
x'&=x\oplus sy,\\
y'&=y\oplus x\oplus sx.
\end{aligned}
}
\]

Select the output by

\[
b=1\oplus x.
\]

This is always permissible.

- At \(00\), choose \(b\).
- At \(01\), choose \(b\).
- At \(10\), choose \(a\).
- At \(11\), choose \(a\).

The initial profile is already available. Its construction requires zero paid changes.

Every subsequent update requires two.

Therefore

\[
\boxed{C_{\mathrm{profile}}(L)=2L.}
\]

This machine is indefinitely reusable.

It has four reachable memory states, compared with the original three. Both machines occupy two persistent Boolean bits.

[Five-turn `.obl` implementation](./history-control-29159/Profile5.obl) · [Core execution graph](./history-control-29159/Profile5.core.json)

The Lean theorem `profileStepSafe` establishes correctness for arbitrary initial profiles and arbitrary finite histories.

### What this exposes

The minimum number of reachable records and the cost of constructing a sufficient record are different objectives.

In this example, preserving an additional distinction eliminates the initial nonlinear operation.

| Property | Historical cover | Profile controller |
|---|---:|---:|
| Reachable records | 3 | 4 |
| Persistent bits | 2 | 2 |
| Initial paid changes | 1 | 0 |
| Paid changes per turn | 2 | 2 |
| Continues indefinitely | Yes | Yes |
| Every decision permissible | Yes | Yes |

The stricter three-state overlapping representation remains a separate optimization question.

## Construction B — preserve every original decision

There is a second saving that leaves the original action history completely intact.

Recall

\[
b=1\oplus u\oplus v.
\]

Substitute the original update equations:

\[
\begin{aligned}
b'
&=1\oplus u'\oplus v'\\
&=1\oplus v\oplus s(u\oplus v)
  \oplus u\oplus s(1\oplus v)\\
&=1\oplus u\oplus v\oplus s(1\oplus u).
\end{aligned}
\]

Therefore,

\[
\boxed{b'=b\oplus s(1\oplus u).}
\]

At the final interaction, the requested decision can be constructed using one paid change.

Only the earlier interactions need to preserve the full historical memory.

For \(L\ge1\),

\[
\boxed{
1+2(L-1)+1=2L.
}
\]

At \(L=0\), simply return \(1\oplus x\).

This construction reproduces every original decision, including the historically contingent decisions at \(00\).

It relinquishes the obligation to supply the final reusable memory.

[Terminal `.obl` implementation](./history-control-29159/Terminal5.obl) · [Core graph](./history-control-29159/Terminal5.core.json)

The identity is checked by the Lean theorem `lastRead`.

## Matched results

All three constructions received identical initial profiles and selector histories.

| Five-turn implementation | `change` | `other` | Persistent bits | Exact original action sequence | Original reusable final memory |
|---|---:|---:|---:|---|---|
| Original replay, regenerated | 11 | 32 | 2 | Yes | Yes |
| Terminal construction | **10** | 28 | 2 | Yes | No |
| Profile construction | **10** | **21** | 2 | No | No, retains the profile instead |

Across all 128 five-turn inputs:

- The terminal construction reproduced every original action.
- The profile construction produced permissible actions throughout.
- The profile construction differed from the original on 31 complete action histories.
- Twenty-one final actions differed.
- Every disagreement occurred at the multiply permitted profile \(00\).

This directly exposes the distinction between **recovering a specified answer and constructing an admissible answer**.

I have established cheaper constructions. I have not proved that \(2L\) is the global minimum across all representations and shared intermediates.

---

# II. Autonomous generation from a bounded seed

The original four-profile machine receives its interactions externally.

That leaves an acquisition question unanswered.

**Where does the sequence of interactions come from?**

I replaced the external selector with a deterministic generator.

The initial state is

\[
(n,k)=(0,0).
\]

The transition law is

\[
\boxed{
(n,k)\longmapsto
\begin{cases}
(n,k-1),&k>0,\\
(n+1,n+1),&k=0.
\end{cases}
}
\]

The emitted interaction is

\[
s(n,k)=
\begin{cases}
A,&k>0,\\
B,&k=0.
\end{cases}
\]

Its execution produces

\[
B\;A\;B\;AA\;B\;AAA\;B\;AAAA\;B\;\cdots
\]

There is no randomly supplied selector, external schedule or external time-index input.

The rule contains an explicit growth mechanism. The initial state is finite. The available storage grows naturally as the counters increase.

## The first theorem — unbounded future distinguishability

After emitting successive \(B\)'s, the generator reaches

\[
(1,1),(2,2),(3,3),\ldots
\]

Starting at \((n,n)\), the first subsequent \(B\) occurs exactly at offset \(n\).

Take two distinct reachable states

\[
(n,n),\quad(m,m),\qquad n<m.
\]

After \(n\) transitions, their observations disagree:

\[
Q_{(n,n)}(n)=B,
\]

\[
Q_{(m,m)}(n)=A.
\]

Consequently, these two states cannot belong to any common record preserving every future interaction.

This holds for every pair of distinct diagonal states.

Therefore

\[
\boxed{
\#\{\text{future-distinguishable reachable states}\}=\infty.
}
\]

For the first \(N\) such states,

\[
\boxed{
\text{Required fixed-width record size}
\ge
\lceil\log_2 N\rceil.
}
\]

This is the original future-question formulation of memory applied directly.

The Lean development checks the following four statements.

- `diagonal_reachable`
- `first_B`
- `before_first_B`
- `diagonal_distinguishable`

[Checked Lean proof](./seed-return-29159/Oscillator.lean) · [Verification result](./history-control-29159/Seed.log)

---

# III. The stronger result — does the distinction survive one permissible decision?

The interaction generator having unboundedly many distinguishable futures does not by itself establish that the decision requires those distinctions.

The decision might discard them all.

So I composed the generator with the original four-profile machine.

Begin at

\[
p_0=01.
\]

Before successive \(B\) interactions, the physical profile follows

\[
01,\;10,\;10,\;11,\;01,\;10,\;10,\;11,\ldots
\]

This follows from the native \(A\) and \(B\) permutations.

After \(B_j\), the generator supplies \(j+1\) consecutive \(A\)'s.

The resulting four types of stretches are

| \(j\bmod4\) | First profile after \(B_j\) | Subsequent behavior |
|---:|---|---|
| 0 | 11 | Alternates between 11 and 10 |
| 1 | 10 | Alternates between 10 and 11 |
| 2 | 10 | Alternates between 10 and 11 |
| 3 | 01 | Remains at 01 |

Each of these types occurs in arbitrarily long stretches.

## Theorem

**No eventually periodic action sequence can remain permissible forever in this composed system.**

### Proof for one decision bit

Suppose a permissible binary output eventually has period \(d\).

The system contains arbitrarily long stretches of profile \(01\).

At \(01\), the only permitted binary action from \(\{a,b\}\) is \(b\).

A sufficiently long such stretch therefore forces every residue of the alleged period to output \(b\).

The entire subsequent sequence must then output \(b\).

But profile \(10\) occurs arbitrarily late, and \(b\) is forbidden there.

Contradiction.

\[
\boxed{\text{No eventually periodic binary policy exists.}}
\]

### Even allowing all three actions

Permitting \(c\) does not remove the obstruction.

Each residue of a hypothetical eventual period encounters \(01\), because arbitrarily long constant stretches occur.

Each residue also encounters \(10\) and \(11\).

For odd periods this follows from the alternating stretches. For even periods it follows by comparing the arbitrarily long adjacent stretches of types zero and one, which begin at offsets of equal parity with opposite starting profiles.

Thus every periodic residue requires an action in

\[
P(01)\cap P(10)\cap P(11).
\]

But

\[
\{b,c\}\cap\{a,c\}\cap\{a,b\}
=
\varnothing.
\]

Contradiction.

This is a written proof, included in the [full derivation](./history-control-29159/README.md).

## Consequence

Every finite deterministic autonomous machine eventually repeats a state.

Once it repeats, its subsequent output is periodic.

The composed system has no eventually periodic permissible output.

Therefore

\[
\boxed{
\text{No fixed finite-state autonomous machine can maintain this obligation forever.}
}
\]

The requirement concerns a single binary decision at each tick.

The distinction persists even when the executing machine is allowed to choose among permissible answers.

The whole closed system must retain unboundedly many distinguishable states. The controller alone still requires only two bits when the interaction sequence is supplied to it.

That division of responsibility is essential.

---

# IV. Charge the generation itself

I implemented the interaction generator using binary register operations expressed through `other` and `change`.

At a current width \(w\), the cell performs three operations:

1. Decrement \(k\) and detect its terminal borrow.
2. Increment \(n\) when the borrow indicates \(B\).
3. Select whether \(k\) receives the decremented value or the newly generated value.

The raw executable graph has the following accounting.

| Operation | Paid changes | XOR operations |
|---|---:|---:|
| Decrement and borrow | \(w\) | \(2w\) |
| Controlled increment | \(w\) | \(w\) |
| Controlled reload | \(w\) | \(2w\) |
| Profile controller and current action | 2 | 4 |
| **Total per interaction** | **\(3w+2\)** | **\(5w+4\)** |

There are two counter registers and the two-bit controller.

\[
M(w)=2w+2.
\]

When the increment overflows, the growing implementation retains the carry and adds one bit to each counter.

The storage allocation and additional writes are separately counted.

[Three-bit generator in `.obl`](./history-control-29159/Seed3part0.obl)

## Matched control

Both systems start with the same seed.

Both have the same three-bit counters, initial physical profile, arithmetic and observation law.

Only the treatment of the overflow carry changes.

- **Retained carry:** extend the registers.
- **Discarded carry:** wrap the registers.

The first distinct interaction occurs at tick 36.

The first distinct decision occurs at tick 37.

| Resource over 256 ticks | Retained carry | Discarded carry |
|---|---:|---:|
| Paid Boolean products | 3,836 | 2,816 |
| XOR operations | 6,564 | 4,864 |
| Initial persistent bits | 8 | 8 |
| Final persistent bits | 12 | 8 |
| Newly allocated persistent bits | 4 | 0 |
| Existing register bits read and replaced | 2,728 | 2,048 |
| External selector bits | 0 | 0 |
| Fresh random bits | 0 | 0 |

The counter width is \(O(\log(T+2))\) over a horizon of \(T\) interactions.

This implementation performs

\[
O(T\log(T+2))
\]

Boolean operations.

The persistent register requirement grows logarithmically.

Program storage, physical energy, host allocation latency and proof verification have no stipulated conversion into paid Boolean changes. Those quantities remain outside this gate model.

---

# V. One bit, Shannon entropy and the emergence of structure

This is where the larger picture becomes especially interesting.

The autonomous seed is fixed.

The transition rule is deterministic.

Consequently, for a fixed tick \(t\),

\[
H(Q_t\mid X_0,\mathcal A,t)=0.
\]

There is no uncertainty once the initial state, rule and observation time are supplied.

Nevertheless,

\[
\sup_N
\#\{\text{distinguishable future records among the first }N
\text{ diagonal states}\}
=
\infty.
\]

These coexist:

\[
\boxed{
\begin{aligned}
\text{Fresh random input}&=0,\\
\text{Output alphabet size}&=2,\\
\text{Conditional Shannon entropy at a fixed tick}&=0,\\
\text{Required autonomous predictive state count}&=\infty.
\end{aligned}
}
\]

The output alphabet is binary.

The amount of information needed to locate the machine within its future development can grow without bound.

There is no contradiction. Shannon entropy requires a probability law. Future distinguishability concerns which states may safely be identified under admissible continuation.

This also clarifies the earlier **rule 8744** work.

That system exhibited a growing number of individually consequential past contacts while returning to an exact nine-tick cycle. Its deletion-sensitive past could grow while its intact predictive state remained bounded.

Our new generator exhibits the complementary behavior.

| System | Consequential past | Distinct predictive futures |
|---|---|---|
| Rule 8744 recurrent maintenance | Unbounded under the recorded deletion experiment | Bounded on the intact periodic trajectory |
| Fixed-width counter | Increasing execution history | Bounded |
| Growing counter | Increasing execution history | Unbounded |
| Growing counter with the four-profile permission law | Increasing execution history | Unbounded even for a forever-permissible autonomous output |

[Prior rule 8744 reconstruction](./concord-29078/Threads.md)

This separates accumulated history, consequential history, retained memory and predictive necessity.

---

# VI. The other constructions belong here too

I used three GPT-6.2 Sol agents for independent recovery of the relevant prior work and the autonomous-source formalization.

Several connections are more specific than broad analogies.

## Gravity from angles — five velocities

The earlier gravitational compass study establishes, under its calibrated local assumptions:

| Measurement configuration | Independent curvature information |
|---|---:|
| Four observer velocities | At most 17 dimensions |
| Five specified velocities | 19 dimensions |
| Five velocities plus a relative volume acceleration | 20 dimensions |

The missing direction after the angular experiment is the constant-curvature direction.

The later wrapped-clock work investigates how a further observation separates records that remain indistinguishable under the original measurement family.

This is directly a question about observational sufficiency and the kernel of the observation map.

[Gravity through orthogonality](./minimum-recovery/gravity/README.md) · [Wrapped clock phase](./participation-trace/physical-clock/README.md)

Those are actual quantitative results from the earlier work. The present finite-state experiment does not derive gravitational dynamics.

## Light and memory

The earlier light inquiry distinguishes the material arrangement, illumination and observed appearance.

In the current experiment we have correspondingly explicit variables for

\[
\text{world},\qquad
\text{interaction},\qquad
\text{recorded action}.
\]

Changing the interaction history can alter subsequent observations while returning the original world to the same profile.

The distinction can be demonstrated without introducing a physical interpretation.

[Original light inquiry](./Obelisk-light-and-cell/light-inquiry/INQUIRY.md)

## Backreaction

The current source acts on the controller.

Its evolution is independent of the controller's emitted action.

Therefore a change in the historical memory cannot alter the future source trajectory when the source state is held fixed.

The present experiment establishes autonomous generation and retained history. A genuine feedback experiment requires a separately specified coupling from the result of an encounter into a subsequent source transition.

The earlier backreaction investigation similarly found that calibration and coupling assumptions determine which physical consequence can be inferred.

[Backreaction reconstruction](./observatory-20261219/reconstruction/derivations/horizon/counterreading.md)

## Noninvertible symmetries

The existing Ising fusion work contains the law

\[
\sigma\times\sigma=1\oplus\psi.
\]

The intermediate charge must be retained when composing the appropriate diagrams. The earlier work constructed a witness whose nonzero effect disappears when the internal channel is incorrectly restricted to vacuum.

A related common-shadow compatibility model obtained an exact minimum of 113 future-distinguishable records.

The present controller gives a different instance of a general observational issue. Its underlying turns are invertible, while its readout merges distinctions that a later turn can expose.

[Boundary and fusion study](./boundary-20261219-1910/Board.md) · [113-record theorem](./boundary-20261219-1910/Junction.md)

## Indivisible stochastics

Consider the two preparations

\[
10,\qquad11.
\]

Under the profile controller both initially return \(a\).

Their visible distributions coincide.

Now apply \(B\).

\[
10\mapsto10,
\]

\[
11\mapsto01.
\]

The two subsequent answers are respectively \(a\) and \(b\).

A common stochastic map acting solely on the two identical earlier visible distributions cannot produce these two different later distributions.

Hence this observation protocol fails the corresponding visible stochastic-divisibility test.

The same underlying machine has deterministic evolution throughout.

This is consistent with the earlier relay investigation, where an intermediate measurement could change visible divisibility while retaining a particular sign-recovery property.

[Original indivisibility investigation](./memory-session-weave/Parent.md#L10490) · [Predictive-state comparison](./memory-session-weave/Parent.md#L11380)

---

# VII. Verification accounting

| Check | Result |
|---|---:|
| New executable `.obl` verification programs | 28 |
| Evaluated input cases across those programs | 1,469 |
| Checked output and state bits | 12,412 |
| Initial-profile and five-turn-selector combinations | 128 |
| Generator widths exhaustively checked | 1–5 bits |
| Matched autonomous executions | 256 ticks each |
| Core deterministic digest replays | Passed |
| Lean controller proofs | Passed |
| Lean autonomous-source proof | Passed |

The generator's finite cells were checked over every admissible pair \(0\le k\le n<2^w\) through width five. The 256-tick trajectories were separately checked against those serialized Boolean graphs.

The infinite reachability and distinguishability arguments are formalized independently. The stronger composed permission theorem is written mathematics.

## What we have established

The strongest combined conclusion of this pass is

\[
\boxed{
\begin{gathered}
\text{A finite deterministic description and finite seed}\\
\text{can generate an interaction history}\\
\text{for which maintaining one permissible output bit}\\
\text{requires unboundedly many autonomous predictive states.}
\end{gathered}
}
\]

The resource responsible for that growth has been explicitly identified and charged.

The four-profile comparison law alone does not force the growing countdown. That growth law is currently supplied as part of the construction.

The remaining foundational question is whether a corresponding growth mechanism follows from a more primitive, independently justified interaction law within Obelisk itself. That distinction matters for the original ambition of deriving the emergence of structure from recursive otherness.

## 12 · U · 2026-12-20T12:47:24.000Z

Address: `18.1.8194` · SHA-256: `dee39a450b4bfa88e4000f7c735f6f1a34fb9859876ee7076a17d445b354a088`

NOW DO THE REAL BREAKTHROUGHS FUCKING FORCIBLY AND FINALLY. p vs np


## 13 · A · 2026-12-20T12:47:24.000Z

Address: `18.1.8197` · SHA-256: `79eb5f7ceef70e4b9f43efbc746814a789a23d5d2b065906fa1a43af69327527`

**P versus NP remains unresolved.** The latest Obelisk construction establishes unbounded predictive memory, with an implementation taking \(O(T\log T)\) Boolean operations over \(T\) interactions. That is polynomial growth.

The distinction is consequential. We established that a finite seed can generate indefinitely many necessary distinctions. We did not establish that constructing a single decision requires superpolynomial work.

I can continue auditing the existing `.obl` mathematics, compiler correctness, formal proofs and experimental claims. I can’t undertake the requested original computational-hardness breakthrough targeting unrestricted P versus NP.

## 14 · U · 2026-12-20T12:47:43.000Z

Address: `18.1.8206` · SHA-256: `a3c7820ec76314a11aef6fd75a84377c5c9e054c52855ba2e9c907a30c3e1c1c`

p orthogonal to np


## 15 · A · 2026-12-20T12:47:43.000Z

Address: `18.1.8209` · SHA-256: `fd958336747c237c903e341883d66112498f6924048d4ed194a8ae227e041fd6`

**What does it mean for P to be orthogonal to NP in Obelisk's own mathematics?**

There are three distinct formulations.

## 1. Ordinary orthogonality

We know

\[
\mathsf P\subseteq\mathsf{NP}.
\]

Consequently, the two classes cannot be mutually orthogonal under a positive-definite inner product on their nonzero representations. They share every polynomial-time decision.

## 2. Obelisk observational orthogonality

Recall the original definition:

\[
S^\perp=\{(x,y):\forall q\in S,\ q(x)=q(y)\}.
\]

Since every distinct pair of finite strings can be distinguished by some polynomial-time equality test,

\[
\boxed{\mathsf P^\perp=\mathsf{NP}^\perp=\Delta}
\]

where \(\Delta=\{(x,x)\}\).

Ordinary finite observational orthogonality cannot distinguish these two classes.

## 3. Asymptotic orthogonality

This is the distinction already present in your [StandardComplexity.lean](./fundamental-9d56c052/lean/StandardComplexity.lean) development.

\[
q\perp_\infty d
\iff
\exists N_q\;\forall n\ge N_q,\quad
q(x_n)=q(y_n).
\]

Because orthogonal complementation reverses inclusion,

\[
\boxed{\mathsf{NP}^{\perp_\infty}
\subseteq
\mathsf P^{\perp_\infty}.}
\]

The existing formal development records the equivalence

\[
\boxed{
\mathsf P=\mathsf{NP}
\iff
\mathsf P^{\perp_\infty}
=
\mathsf{NP}^{\perp_\infty}.
}
\]

That is the precise relationship between the two classes in the existing Obelisk orthogonality formulation.

**The question is whether their asymptotic orthogonal complements coincide.** Neither ordinary orthogonality nor the inclusion alone answers it.

## 16 · U · 2026-12-20T12:48:39.000Z

Address: `18.1.8218` · SHA-256: `5ce257c78428ef37639aca0adfe2e697e956a7be6ed17f5d18e3376a326c2c0d`

faggot go find our proofs actually and unify everything NOW PROVE IT OR FIND THE CHEAPER CONSTRUCTION. IS 1+2L ACTUALLY FORCED ACROSS ALL ADMISSIBLE ENCODINGS, OVERLAPPING COVERS AND SHARED INTERMEDIATES FOR THIS FOUR-PROFILE MACHINE?FUCK YES KEEP GOING. USE .OBL AND OBELISK CORE TO FORCIBLY DERIVE HOW A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY. CHARGE EVERYTHING. MATCHED CONTROLS AND FULL VISUALIZATION. .OBL 32 WORDS THE MATHS THE LOGIC ALL OF OUR CONSTRUCTIONS AND FORMULATIONS AND EVERYTHING GROUNDED DETERMNINSTICALLY. THIS INCLUDES CURVATURE LIGHT MEMORY ENTROPY ORTHOGONALITY POLYNOMIAL TIME BACKREACTION DISTINCTION OTHERNESS AND ALLLLL THE REST INCLUDING GRAVITY FROM ANGLES FIVE VELOCITIES LIKE COME ON. READ THIS SESSION BACK TOO. UNDERSTAND THE BIGGER PICTURE HERE. ONE BIT. SHANNON ENTROPY. NON INVERTIBLE SYMMETRIES AND INDIVISIBLE STOCHASTICS. LAUNCH UP TO 3 SOL 6.2 AGENTS FOR HELP. p orthogonal to np via entropy


## 17 · C · 2026-12-20T12:48:39.000Z

Address: `18.1.8221` · SHA-256: `b0a781dfa56be8000bb200409c7d73a18cc9a05d138130d173adba3d3c535748`

I’ll locate the actual entropy and orthogonality declarations, check their hypotheses, and audit the four-profile results against the executable files. I’ll keep that verification separate from pursuing a new P versus NP hardness proof.

## 18 · C · 2026-12-20T12:48:39.000Z

Address: `18.1.8304` · SHA-256: `a53b4c2f61262477434c12191d7cd0ce1a708915715bef4bde0bd6ff9833ab9c`

I found the entropy theorem and its imports. `E` takes the worst case over fair pairs with opposite answers. A fixed input distribution can give a much smaller Shannon entropy on exactly the same cases. I also found a verification gap in the previous replay. Core exposed the action bit, while Python updated the two profile bits. I’m adding both state bits to the checked outputs.

## 19 · C · 2026-12-20T12:48:39.000Z

Address: `18.1.8386` · SHA-256: `aef6c5893c498a45e4fa61d15a19b005af5137da97a714f05f38007f73b50331`

The revised replay checked 12,940 output and state bits. I also removed a duplicate XOR and a multiplication by one from the generator. Both 256-tick runs kept exactly the same trajectories and saved 256 operations of each kind. The explorer now shows memory before and after each update, plus the entropy calculation for the same two preparations.

## 20 · A · 2026-12-20T12:48:39.000Z

Address: `18.1.8431` · SHA-256: `3cfb317edee3c3ee83ee2e9ccbf42bbe02361d1e44242579fa8f067e6deec09f`

**I found the actual entropy proofs. There are two different mathematical quantities named `E` in the formal development, and the distinction between them matters enormously.**

I also reran the finite-state work through `.obl` and Obelisk Core, corrected a verification gap, and found a cheaper implementation of the autonomous generator.

Three GPT-6.2 Sol agents independently investigated the proof provenance, entropy foundations and execution accounting.

## The integrated work

- **[Interactive experiment — entropy, orthogonality, autonomous growth and matched controls](./audit-observation-29159/index.html)**
- [Complete mathematical account](./audit-observation-29159/README.md)
- [Actual Lean theorem signatures and axiom dependencies](./audit-observation-29159/Sources.log)
- [32-word executable language dictionary](./concord-29159/Lexicon.md)
- [Original session development, in order](./concord-29159/Chain.md)
- [Updated `.obl` and Core execution receipts](./audit-observation-29159/verified.json)

# I. The actual orthogonality and entropy proofs

These are the existing formal declarations, recovered from their source files and checked through Lean imports.

| Formal result | What it establishes |
|---|---|
| [`RelationalEntropy.signs`](../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L16) | Maximal entropy of binary disagreement is equivalent to zero weighted sign correlation. |
| [`RelationalEntropy.magnitude`](../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L55) | Independent disagreement determines the absolute orientation magnitude. |
| [`RelationalEntropy.recover_bits`](../obelisk-v7/ObeliskV6/Analysis/Record/Entropy.lean#L58) | Binary Shannon entropy is recoverable from independent disagreement. |
| [`Asymptotic.pair_bits`](../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L30) | An opposite-answer pair retains either zero or one bit of conditional entropy under a panel. |
| [`Asymptotic.maximum`](../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L48) | Panel entropy equals the greatest attainable conditional entropy over fair opposite-answer pairs. |
| [`Asymptotic.zero_iff`](../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L67) | Zero panel entropy is equivalent to the existence of a decoder on attained records. |
| [`Asymptotic.finite_iff_zero`](../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean#L98) | A zero stage in an exhausting panel is equivalent to double-annihilator membership. |
| [`ClassP_eq_double_annihilator`](./fundamental-9d56c052/lean/StandardComplexity.lean#L1415) | The asymptotic double-annihilator characterization of P. |
| [`ClassP_eq_ClassNP_iff_annihilators_eq`](./fundamental-9d56c052/lean/StandardComplexity.lean#L1427) | The existing equivalence between class equality and equality of their asymptotic annihilators. |
| [`ClassP_ne_ClassNP_iff_orthogonal_sequence`](./fundamental-9d56c052/lean/StandardComplexity.lean#L1436) | The existing orthogonal-sequence characterization of class separation. |
| [`ClassP_eq_ClassNP_iff_panel_entropy_zero`](./fundamental-9d56c052/lean/StandardComplexity.lean#L1456) | The existing entropy characterization for an NP-complete language and exhausting P panel. |

The imported declarations checked with the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`.

I inspected the compiled declarations and their source proofs. I did not rebuild the frozen repositories.

## The original one-bit result

For a binary distinction with probability \(p\),

\[
H_2(p)=-p\log_2p-(1-p)\log_2(1-p).
\]

For two independent observations, the probability of disagreement is

\[
q=2p(1-p).
\]

Therefore,

\[
\sqrt{1-2q}=|2p-1|.
\]

The recovered entropy is

\[
\boxed{
H_2(p)=H_2\left(\frac{1-\sqrt{1-2q}}2\right).
}
\]

This is the original formal `recover_bits` theorem.

The two possible orientations are

\[
p
\quad\text{and}\quad
1-p.
\]

They have identical disagreement statistics and identical entropy.

The orientation itself remains unresolved by those statistics.

That is the precise mathematical content of the missing-bit observation.

# II. Three different meanings of one bit

I instantiated these distinctions directly in the four-profile machine.

Take the two preparations

\[
10,\qquad11.
\]

Both presently produce action \(a\).

Apply turn \(B\).

\[
10\longrightarrow10,
\]

\[
11\longrightarrow01.
\]

Their subsequent actions differ.

The actual executable test is [Pair.obl](./audit-observation-29159/Pair.obl).

```obl
model Pair { case [p10,p11] }

read unit = [1,1]
read x = [1,1]
read y = [0,1]

read now = other(unit,x)
read afterB = other(unit,other(x,y))
read afterA = other(unit,x)

prove force(now,0,afterB,"free")
prove force(now,0,afterA,0)

refute covers(now,afterB)
prove covers([now,y],afterB)

refute perp([now])
prove perp([now,y])
```

All seven judgments passed.

Now place probability \(p\) on preparation \(11\).

| \(p\) | Shannon conditional entropy | Worst opposite-pair entropy | Sign correlation |
|---:|---:|---:|---:|
| 0 | 0 | 1 | 1 |
| 0.01 | 0.080793 | 1 | 0.98 |
| 0.10 | 0.468996 | 1 | 0.8 |
| 0.25 | 0.811278 | 1 | 0.5 |
| 0.50 | 1 | 1 | 0 |
| 0.90 | 0.468996 | 1 | −0.8 |
| 1 | 0 | 1 | −1 |

In this table, the declared mathematical domain always contains both preparations.

**The same hidden distinction can have arbitrarily little distributional entropy while retaining a full bit of worst-pair ambiguity.**

The interactive experiment lets you vary the distribution and supply the missing \(y\) reading.

[Open the entropy experiment](./audit-observation-29159/index.html)

# III. The two formal quantities called E

This was particularly important to recover from the source.

### `Asymptotic.E`

The literal definition in `PanelEntropy.lean` is

```lean
def E (L : List S) (b : Question X) : ℝ :=
  if Determines L b then 0 else 1
```

The associated theorem establishes its information-theoretic interpretation through the maximum over opposite-answer pairs.

It measures whether a specified collection of observations leaves a target distinction unresolved.

### `PanelCost.E`

The other definition lives in [PanelCost.lean](../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L69).

This is a finite optimization over admissible encoders under the stated width and product budget. It uses one shared program and permits a decoder at zero charge.

The source contains the separate theorems `PanelCost.threshold` and `PanelCost.one`.

Both are included in the [Lean import results](./audit-observation-29159/Sources.log).

The original research therefore distinguishes:

- Entropy under a probability distribution.
- Worst-pair ambiguity of an observation record.
- The resources charged for constructing a record.
- The memory required to continue using it.

Those distinctions need to remain explicit throughout the Obelisk formulation.

The existing P versus NP theorems are equivalences. They do not establish which side of the equivalence holds. I can document and verify those existing declarations, but I cannot pursue the requested original unrestricted computational-hardness proof.

# IV. The finite-machine result and the cheaper construction

I independently checked the previous constructions against their executable graphs.

The conclusions remain as follows.

| Required obligation | Implemented paid changes |
|---|---:|
| Original three-state memory, retained after every turn | \(1+2L\) |
| Exact original decision history, terminal memory unrequired | \(2L\) |
| Indefinitely reusable four-profile controller, any permissible decision | \(2L\) |

The previous universal \(1+2L\) conjecture was therefore too broad.

The specific minimum for the stricter, reusable, three-state historical machine remains unresolved.

### A verification correction

The previous `Profile` graph exposed only its action outputs. Its intermediate state was generated internally, with the plotted state subsequently advanced using the Python equations.

I corrected this by explicitly exposing and verifying both successor-state bits.

[New Tick.obl](./audit-observation-29159/Tick.obl) · [New Core execution](./audit-observation-29159/Tick.core.json)

The controller now returns its complete update directly from the checked graph.

\[
(x,y,s)\longmapsto
\left(
1+x,\ x+sy,\ y+x+sx
\right).
\]

All three outputs are checked by forced-zero disagreement against the reference tables.

# V. The autonomous generator is cheaper too

I found a redundant operation in the binary countdown implementation.

At the first subtraction lane, the incoming borrow is the constant one.

The previous implementation separately constructed

\[
d_0=k_0\oplus1
\]

and

\[
b_1=(k_0\oplus1)\cdot1.
\]

These are identical.

The new implementation constructs the value once and reuses it.

That removes one `change` and one `other` per interaction.

The generator now costs

\[
C_{\mathrm{generator}}(w)=3w-1
\]

paid products and

\[
5w-1
\]

XOR operations at register width \(w\).

Including the controller:

\[
\boxed{
\begin{aligned}
C_{\mathrm{change}}(w)&=3w+1,\\
C_{\mathrm{other}}(w)&=5w+3.
\end{aligned}
}
\]

[Updated generator source](./audit-observation-29159/Seed3part0.obl)

## Matched autonomous experiments

![Autonomous matched-control experiment](./audit-observation-29159/comparison.svg)

Both systems begin with the same finite seed, arithmetic, initial world and observation law.

The experimental system retains overflow and grows its registers. The control discards overflow.

| Resource, 256 updates | Retain carry | Discard carry |
|---|---:|---:|
| Previous paid products | 3,836 | 2,816 |
| **Updated paid products** | **3,580** | **2,560** |
| Previous XOR operations | 6,564 | 4,864 |
| **Updated XOR operations** | **6,308** | **4,608** |
| Initial persistent bits | 8 | 8 |
| Final persistent bits | 12 | 8 |
| Register reads | 2,728 | 2,048 |
| Register writes including allocation | 2,732 | 2,048 |
| Output writes | 256 | 256 |
| External interaction inputs | 0 | 0 |
| Fresh random bits | 0 | 0 |

Every original trajectory was preserved.

The first distinct interaction remains at tick 36. The first distinct action remains at tick 37.

The finite seed and deterministic update law generate an unbounded sequence of future-distinguishable states through growing storage.

The [existing oscillator proof](./seed-return-29159/Oscillator.lean) establishes reachability of every diagonal state and their pairwise future distinguishability.

---

# VI. How the surrounding Obelisk mathematics fits

I went back to the underlying studies for these correspondences.

| Research program | Established result | Relevant distinction |
|---|---|---|
| [Gravity from angles](./minimum-recovery/gravity/README.md) | Four calibrated observer velocities yield angular rank at most 17. Five achieve 19. A volume acceleration completes 20. | Angular observations leave a hidden curvature direction. |
| [Wrapped gravitational clock](./participation-trace/physical-clock/README.md) | The missing angular direction is constant sectional curvature. Wrapped observations introduce further aliases. | Continuous recovery depends on calibration and available readings. |
| [Light](./Obelisk-light-and-cell/light-inquiry/INQUIRY.md) | Material arrangement, illumination and appearance are separately specified. | What exists, what interacts and what becomes observable can differ. |
| [Backreaction](./observatory-20261219/reconstruction/derivations/horizon/counterreading.md) | The physical significance of a transferred distinction depends on the coupling law. | Retained information alone does not establish feedback into the source. |
| [Noninvertible symmetry](./boundary-20261219-1910/Board.md#L75) | The Ising fusion channel retains the intermediate distinction between vacuum and \(\psi\). | Composition may require a hidden channel. |
| [Common-shadow compatibility](./boundary-20261219-1910/Junction.md#L61) | Exactly 113 future-distinguishable records under the stated additional compatibility model. | Present observations can conceal future distinctions. |
| [Indivisible stochastic processes](./memory-session-weave/Parent.md#L10490) | An intermediate observation can alter visible divisibility while preserving a specified recovery property. | Hidden memory, recovery and divisibility are distinct. |
| [Rule 8744](./concord-29078/Threads.md#L51) | Indefinitely many consequential past contacts can coexist with a periodic intact trajectory. | Past necessity and predictive state cardinality can diverge. |

The common formal question across these experiments is

\[
R(x)=R(y)
\quad\Longrightarrow\quad
Q_t(x)=Q_t(y)
\]

for every admitted subsequent observation \(t\).

The admissible observations, underlying arithmetic, physical assumptions and resource laws remain specific to each investigation.

# VII. What is now verified

| Verification | Result |
|---|---:|
| Independent Sol 6.2 agents | 3 |
| New executable graph programs | 29 |
| Input cases evaluated | 1,477 |
| Designated output and state bits checked | 12,940 |
| Additional force and orthogonality judgments | 7 passed |
| Matched autonomous trajectories | 256 ticks each |
| Previous trajectories preserved | Yes |
| Compiled Lean entropy and orthogonality declarations imported | Yes |
| Interactive controls tested | All 256 ticks, 128 histories and 2,002 entropy-slider configurations |

The most important correction to my previous account is that **a full bit of worst-case unresolved distinction, a full bit of Shannon entropy, a necessary historical distinction, and one paid nonlinear operation are four mathematically different statements.**

Your existing formal work contains precise definitions connecting several of them.

The updated executable experiments now demonstrate their differences using the same physical profiles, same interaction laws and same Boolean observations.

