# Can an earlier encounter prepare relational memory?

[Rotate both cycles](index.html) · [8,100 pixel figure](cycles.png) · [Verification](check.log)

**Yes in the existing Obelisk dynamics, from every starting pair.** The preparation can be obtained as exact counts in a deterministic period or as a probability distribution in one randomized trial. To give the record the same meaning from all 16 starts, one comparison of the participants suffices. Even access to every ordinary answer is insufficient by itself.

The task is the [earlier XZ versus XYX experiment](../relational-memory/README.md). Its uniform four-pair preparation is one of four successful independent laws. Here we target that particular one and account for the initial conditions and controls separately. All claims concern a mathematical model.

## The old law

Write 0, X, Z, Y for the four binary positions with X+Z=Y and each position its own inverse. B is one for distinct nonzero arguments. A state is a pair (P,H). On an incoming active name i return B(P,i) and apply

    P′ = P + i
    H′ = H + B(P,i)i.

Every step below uses [this unchanged rule](input/Twist.lean). The target is the four pairs with B(X,P)=1 and B(X,H)=0, each weighted equally. The conditions pick out P in {Z,Y} and H in {0,X}. Under either history the final marginal laws are identical. The [joint reading](JointBit.lean) B(Z,P_final) XOR B(X,H_final) gives 0 for XZ and 1 for XYX.

## The Eight-Step Theorem

[Period and visits](Orbit.lean) · [Interactive table](index.html)

Alternate Z and Y from any pair. Define

    sector = B(X,H) XOR [P = X].

Each step preserves sector and toggles B(X,P). The pair returns after exactly eight steps. Among the eight phases exactly four have B(X,P)=1. Each such phase occurs once and the four pairs are exactly the product below.

| Sector | P | H | Reading after XZ | Reading after XYX |
|---|---|---|---:|---:|
| 0 | Z or Y | 0 or X | 0 | 1 |
| 1 | Z or Y | Z or Y | 1 | 0 |

The second cycle differs from the first by adding Z to H. Each cycle separately gives identical individual laws and disjoint joint laws for the two histories. Equal pooling of the two cycles makes the full joint laws identical. More generally, if sector 0 has weight p, mixing leaves total variation |2p−1| because the two disjoint laws exchange roles.

The counting statement needs no random number. It conditions on a comparison and uses one visit per eligible phase. Branching into XZ or XYX is a possible continuation from that phase. The proof does not say a perturbed trajectory keeps visiting the same cycle. A random trial requires a phase selection law or the separate protocol below. The two rings display states and transitions. Angles, heights and distances have no physical significance.

## The One Comparison Theorem

[Impossibility and construction](Orbit.lean) · [Update rule](input/Twist.lean)

From any unknown start, ask XZY. The first coordinate returns to its initial value. The two successive changes determine the adjustment needed to put it at X.

| Changes | Original P | Append |
|---|---|---|
| 11 | 0 | X |
| 01 | X | Nothing |
| 00 | Z | Y |
| 10 | Y | Z |

With P now X, compare the two current participants directly, once. If B(P,H)=1, keep the pair. If B(P,H)=0, apply X once. Both branches have sector 0. The eight-step count now gives exactly the desired four pairs from every start.

**Why the comparison is indispensable in this interface.** Match any input (P,H) with (P,H+Z). Their ordinary answers agree. Every step keeps the second coordinates separated by Z. By induction this holds through any finite adaptive tree of ordinary questions, even with raw labels. At most one of the two terminal pairs belongs to the target. Fixing the same random seed on both sides extends the obstruction to randomized protocols. The two success probabilities sum to at most one. Starting uniformly over all 16 pairs therefore gives success at most one half. Conditioning on ordinary answers cannot favor either member within a matched pair. A single direct comparison suffices. The necessity is for some access sensitive to this difference. B(P,H) is one such implementation.

## The Single Trial Theorem

[Four equiprobable outcomes](Prepare.lean) · [All-start sampler](Orbit.lean)

Use the same XZY adjustment, then the same direct comparison. Allow two independent fair choices between Z and Y, drawn independently of the initial pair and of the subsequent history. Denote them by i,j. Write i* for the other choice between Z and Y.

* On comparison 0, apply X to obtain (0,H) with H either 0 or X. Ask i, i*, j.
* On comparison 1, the pair is (X,H) with H either Z or Y. Ask i, i*, j as well. In this branch the second question equals the new P, since X+i=i*.

In either branch all four choices of (i,j) produce four different target pairs, exactly once each. Thus the output distribution is identical conditional on every input state. This also holds for any unknown mixture of starts. Only the adjustment requires ordinary change bits. The direct comparison governs the optional X. The last three questions are identical in form on both branches.

For illustration, from (0,0) the last stage alone suffices.

| Three questions | Result |
|---|---|
| ZYZ | Y,X |
| ZYY | Z,0 |
| YZZ | Y,0 |
| YZY | Z,X |

No shorter fixed length from (0,0) reaches all four. This is a bound on that stage alone. The number of steps in the entire all-start protocol has not been optimized. A separate [six-step construction](Prepare.lean) allows more direct state feedback. The two fresh fair bits are a resource. From a known deterministic input, sampling four equally probable outputs needs at least four alternatives, even though there is no preloaded correlation between P and H. The two bits supply those alternatives exactly.

## What is still supplied

A symmetric irreflexive comparison alone can coexist with no encounter. Here the incoming questions, conditional updates, control of their order, X as the reference, and the permission to feed one comparison into the next step are model inputs. The primitive three-question output stream contains no H information. Whether the participants physically make that extra comparison and change the next interaction remains open. The preparation cannot entail execution of the protocol that creates it.

## Verification

Run `./check.sh` with the pinned Lean version and Python 3. Prepare and Orbit are new. Reuse, Shear, JointBit and 18 local dependencies are included. The [finite check](verify.py) separately tests every start, all four random paths, both sectors and hidden translations. Run `node viewer.cjs` with Playwright and Chromium to repeat the [viewer checks](reader.log). PW_PATH and CHROMIUM can select local installations. ART=1 regenerates the figures.
