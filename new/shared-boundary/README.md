# What does one shared boundary force?

**A fixed boundary restricts the route of influence. Which distinctions cross depends on the operation, the observation and what the receiving expression already holds.** In a native example, a particular distinction forces *both* of two contacts for successful recovery. Either order works. A selector restricted to the current exposed bit can fail forever, even if every emitted bit is saved for an auditor.

This is a local proof about already instantiated expressions. No change to the language, action priority, clock, execution law or retention rule was made. The tests deliberately vary those quantities that the primitives leave unspecified. [Reproduction and qualifications](REPLAY.md) · [Study index](../../OBELISK-RESEARCH.md)

## Start with the interface

The repository's [Expr](PortSource.lean) has a private state, a put operation and a take operation. At a meeting, each takes the other's old output. If the receiver state b is fixed, its next state is take(b, put(x)). Two sources with the same current output therefore give it the same next state.

The exact long-run version is stronger. In the deterministic Expr model with an inhabited reply type, two sources have the same effect on **every** possible peer at every meeting count if and only if their outputs agree after **every** common reply word. One implication is the existing inside_stays_inside theorem. For the converse a test peer supplies any separating reply sequence and remembers just the latest output. After a word of length n the peer receives the resulting output on meeting n+1. This is an existence argument about the interface. A particular architecture may admit fewer tests. See [peers_iff](Interface.lean#L25).

When does one present reading already give all that information? Exactly when equal current readings stay equal after each common input. Necessity follows by trying one input. Sufficiency follows by induction. [stable_iff](Interface.lean#L37) is independent of the size of the alphabet or private state. Sovereignty prohibits reading the other expression's private state. It does not identify a participant's own state with the signal.

## The same named port, with no chosen priority

[Star.obl](Star.obl) uses the shared-end comparison of the language walkthrough's step 29. On the left are A,Q. On the right are Q,X,Y,Z. The only common end is Q. Use a = AQ, x = QX, y = QY and z = QZ. The port declarations in this file label binary generators. Any two distinct generators meet in one end, so the diagonal of B is zero and all off-diagonal entries are one. All 16 generated profiles are cases. This is the binary incidence realization, distinct from the rational line calculation below.

Take the existing F18 turn Tᵢ(v) = v ⊕ B(i,v)i. The only exposed bit is u(v) = B(a,v). Ask for the old comparison q(v) = B(x ⊕ y,v), the XY distinction. The auditor computes it as the success test. The observing side receives only u.

Define dᵢ(v) = u(v) ⊕ B(i,v) for i in x,y,z. By bilinearity and self-silence alone,

    u(Tᵢ v)  = dᵢ(v)
    dᵢ(Tᵢ v) = u(v)
    dⱼ(Tᵢ v) = dⱼ(v)       for j different from i
    q(v)     = dₓ(v) ⊕ dᵧ(v).

A turn exchanges exactly two of these four bits. Each first visit exposes the corresponding original bit. Repetition cannot expose an untouched one. [The computation](SingleStar.lean#L23) and [the exact record theorem](Channels.lean#L7) hold for every finite word on x,y,z. The 16 profiles realize all 16 tuples of bits. A word using k distinct leaves gives exactly 2^(k+1) observable classes if the initial and subsequent bits are available.

| Existing turns admitted at Q | Future classes from compile | Can the old XY answer be recovered from those futures? |
|---|---:|---|
| x | 4 | No |
| x,y | 8 | Yes |
| x,y,z | 16 | Yes |

A compiled class is an equivalence class of possible futures. Actual observations along a word are a separate test. Here the two calculations agree when the word visits exactly the available leaves.

### Which contacts are necessary?

[SingleStar.exact](SingleStar.lean#L98) proves that a fixed word reveals XY from the sequence of exposed readings **if and only if it contains both x and y**. In particular the native program checks

```obl
refute covers([initial,ux],need)
refute covers([initial,uy],need)
prove covers([ux,uxy],need)
prove covers([uy,uyx],need)
prove force(zero,0,other(other(ux,uxy),need),0)
```

Here ux is the reading after x, and uxy the reading after x then y. Both are comparisons against a. Their disagreement is exactly the original XY answer. If only x has occurred, y is necessary for any successful completion. Extra contacts can intervene. If only one contact remains available, y is uniquely necessary next. The last condition is hypothetical.

The necessity survives adaptation. For every path missing y, toggle the initial profile by a ⊕ x ⊕ z. It changes exactly the hidden answer among the relevant tests and leaves every observed bit along the path identical. The symmetric construction works for missing x. Any deterministic path and stopping choice based only on that record follows the same path on the twin. Thus even granting the auditor the route and the whole sequence, **every successful adaptive path needs both contacts**. See [every_success](SingleStar.lean#L116) for the precise indistinguishability assumption.

Without prescribing XY, ask for a record sufficient to reconstruct all possible future readings of this same three-contact interface. [Channels.entire_future](Channels.lean#L69) gives exactly one requirement on a fixed word. It must visit x, y and z. All six shortest orders succeed.

### What survives when only the last bit is available?

In the same model the old XY question is **impossible** to recover from the final a-bit alone under any remote-only word. This includes fused remote actors, arbitrary lengths, and even a different word chosen separately for each input. The zero profile and x ⊕ y ⊕ z are both fixed by every remote actor. Both require answer zero, yet they occupy opposite final bits. A decoder has no possible bit left for the cases requiring answer one. [final_only](SingleStar.lean#L148) proves this, with [remote_iff](Bank.lean#L21) identifying the remote subspace.

Allow one local action by a as well. Among fixed words on the four named generators, the two shortest solutions are x,a,y and y,a,x. The final bit itself equals the old XY answer. [Bank.lean](Bank.lean#L34) checks every word through length three and relates the native columns to the exact turn calculation. The simultaneous Expr interface emits before taking a reply, so reading the result of three turns takes a fourth emission. No transition count is supplied as a decoder input.

### Can the current signal alone select the successful sequence?

Here a fixed word and a present-only decision can differ. Let the actor be f(u), where f is any fixed function of just the current exposed bit. Even the **entire** observed stream then fails to recover the hidden answer on the full domain. The proof applies to any symmetric alternating binary model with nonconstant hidden comparison q, distinct from and silent to the exposed comparison a.

For s = f(0), there is a profile with q = 1 and u = 0 whose u remains zero under s. If s is silent to a, it cannot affect u. Otherwise toggling the profile by a if necessary makes it silent to s without altering either required bit. The same choice repeats, and the zero origin gives exactly the same all-zero stream with q = 0. [Stuck.obl](Stuck.obl) exhibits two nonzero examples in a second model. [Recall.blind_forever](Recall.lean) proves the general statement.

Even granting an observer its whole private history, any successful deterministic receiving peer in this turn interface must vary its offered actor on the all-zero input history. [Recall.must_vary](Recall.lean) proves this stronger condition. It makes an internal distinction necessary *for success*. It does not supply that distinction, decree a counter or cause another event.

## Test the restriction on the actor set

In [Window.obl](Window.obl) the comparison consists of two independent positive pairs (a,b) and (c,d). Only the a-bit is exposed and the old c-bit is required. Allowing arbitrary generated profiles as turn arguments is a different experiment from allowing only the remote leaves of Star.

For any distinct nonconstant silent pair a,q the old q-bit cannot be recovered in one turn even if the first actor uses the initial bit and both readings are kept. With only the latest reading retained, two fixed turns s then t work exactly when

    B(a,s) = B(q,s) = 1
    t = s ⊕ a ⊕ q     up to equal comparison profiles.

The first actor must meet both comparisons. It then determines its partner up to meaning. Such actors exist on the full generated space. The two actors are mutually silent and either order succeeds. Window exhibits both orders of each pair. This theorem concerns total turn calls, which may be silent on individual inputs. [Routing.lean](Routing.lean#L73) proves the lower bound, classification and existence. These arbitrary arguments cannot silently be added to the remote menu of Star.

## Test the restriction on the carrier

[OnePort.obl](OnePort.obl) uses actual integer line coordinates and one common direction Q. The offered partner is QC or QD. After composing with AQ, the returned values AC and AD differ. All incidence readings at A,Q,E agree. The full returned line can distinguish the partner. A later permission involving C separates AC and AD. That future uses an enlarged interface.

For a genuine shared junction with distinct outside directions p,r, a third line H gives squared witness 64[p,r]² form(H,Q)². The **Boolean** witness answers only whether H attaches at Q. For the first pair in OnePort even the two commutators are identical. Changing the local line to EQ changes the numerical test.

| Local line | Test H | QC square | QD square | Boolean verdicts |
|---|---|---:|---:|---|
| AQ | AE | 256 | 256 | both false |
| EQ | AE | 256 | 2304 | both false |
| AQ | EQ | 0 | 0 | both true |
| EQ | AQ | 0 | 0 | both true |

The score is diagnostic evidence. The language exposes no direct witness-to-reading cast. [Scores.obl](Scores.obl) separately audits the hypothetical numerical record. The verifier checks its literals against the receipt and [Sight.receipt](Sight.lean#L92) recomputes them from the generated forms. Two independent signed tests determine an unchanged, consistently scaled partner. With fixed normalization one can suffice. The equal first scores here allow different signs of the normalization bracket.

For normalized questions meeting at (1,0), the ordered product sends (u,v) to (u+2(a−b)v,v). Its restriction to the shared direction is identical for all b. Given the local a, its action on any known vector off that direction determines b. [Sight.observation](Sight.lean#L8) proves this equivalence. A single shared direction does not tell us which of these records a participant actually retains.

## What remains open

F15 constrains a specified result, F20 admits the empty suffix, and F21 assigns the view to the formulation. A hidden comparison may force the use of more than one contact, or it may be unreachable in the chosen record. Neither outcome supplies an unconditional obligation to produce it. The open bridge is whether a sovereign expression's own constitution singles out an observation, a required distinction and a local update that implements these choices. The framework has no new rule here.
