# What must survive a crossing?

The session runs from preserving original evidence to asking which evidence execution itself requires. D4 compares two cases. F21 leaves a continuation open. Together they give one test for every proposed erasure.

    covers(R,q)   ⇔   for every x,y with R(x)=R(y), q(x)=q(y).

For a live record, apply this to every admitted future query. If one fails, keep the two cases and the first request where their answers diverge. That pair identifies precisely what the record lost. If no request distinguishes them, one state can serve both. This last conclusion assumes deterministic steps and a complete description of what a request returns.

## Where to begin in the language

From Frame.obl, with A and B declared as ports and comparison rows 01,10

    empty = other(A,A)
    bothAB = other(A,B)
    case profiles = [empty,A,B,bothAB]
    read leftSide = compare(A,profiles)
    read rightSide = compare(B,profiles)
    read joint = change(leftSide,rightSide)
    future = compile(profiles,joint,[turn(A)])
    refute reuse(profiles,joint,[turn(A)])
    prove reuse(profiles,future,[turn(A)])

joint takes values 0,0,0,1. turn(A) fixes empty and A and exchanges B and bothAB. B and empty agree now, then disagree. Exactly three classes survive. This is an example with a supplied observation.

The 32 words in executable dictionary order are

    model port line case word bit read compare
    other change branch turn braid produce witness compose
    compile enact covers force switch perp cancel derive
    reuse reversible build encode decide perp_inf prove refute

The Dictionary panel gives each signature, returned object, deterministic rule, cost and an occurrence. The Foundations panel gives the seven decisions, 22 formulations and 20 complexity groups. The dictionary describes intended behavior. The Runs panel reports what the executable accepted. No Lean proof follows merely from a successful run.

## Removing the supplied observation

Take ordered slots and a symmetric, zero-diagonal binary comparison table. Each request names adjacent slots. Here a zero refuses. A one permits the F19 crossing (x,y) → (turn(x,y),x) = (x⊕y,x). The positive guard is supplied. F19 alone allows silent swaps.

Let Q_w be the read that says whether all of request sequence w executes. Q_empty is one. On an accepted prefix, comparing any third profile with the two crossed slots changes its pair of readings from (u,v) to (other(u,v),u). Hence

    Q_wa = change(Q_w, comparison at a after the formal prefix w).

We may continue calculating formal profiles after refusal because change masks every such result. For three initial slots the second request after crossing 1 tests the old first profile against the third. With g0,g1,g2 in pair order 12,13,23 the whole two-step admission is change(g0,g1). Two cases differing only in g1 can have identical initial permissions. The crossing makes that difference operative.

This is the precise sense in which an interaction can generate a new interaction. A previously silent position can open. Neither the choice to request it nor a new independent bit follows from this calculation. With unconditional execution and no other replies, all Q_w equal one and the minimum is a single class.

## Why a finite test settles every length here

Let R list the selected Q_w. For each position a, check that equal R implies equal admission at a and equal R after acceptance. Equivalently check covers(R,Q_aw) for every selected suffix w and the empty suffix. By induction, equal R gives equal replies for every length. Conversely a difference in R already names a distinguishing sequence. Thus every exact implementation determines R and R suffices to execute the machine. Removing a class would change a reply. This establishes minimal state count. It says nothing about minimal test count.

Four.obl runs on all 64 inputs. Its 16 tests yield 50 states. It checks 51 closure judgments and refutes sufficiency of the three immediate permissions.

Six00 through Six31 evaluate 613 tests on all 32,768 inputs. Python selects the tests, expands comparisons into other expressions, and groups returned readings globally. verify.py recomputes successor comparisons by bilinearity and checks all 163,840 requests. The 26,282 states have 73,168 accepted and 58,242 refused class/request pairs. The resulting fixed-width state requires 15 bits. The 613 tests are a separating family. They are neither 613 independent bits nor a shortest program.

Depth15.obl places 712 and 728 in the same model. Their sole difference is g4, pair (1,6). Every sequence of length at most 14 agrees by the complete refinement check in language.py. Of the 613 selected reads, 611 have length at most 14. The first fourteen requests below succeed for both.

    3 3 2 3 4 4 3 3 2 2 1 2 3 4  |  5
    712                              refuse
    728                              accept

Fibre.obl expands this to every input that accepts the first fourteen requests. Exactly 32 qualify. In all 32, the final answer equals g4. Sixteen accept and sixteen refuse. The generated formula across the whole domain is

    read w332344332212345 = change(w33234433221234,g4)

Obelisk Core receives the depth-14 record and the last answer. The 32 cases occupy 31 classes before the test. Core returns a unique one-probe repair, g4, in the first panel g0–g7. The second panel g7–g14 fails even jointly. Core limits panel size, so the two panels overlap. The pair 712 and 728 agrees on every original comparison except g4. This proves even the combined fourteen alternatives fail. An arbitrary derived bit could also encode the answer. Uniqueness is among original coordinates only.

The full response is zero on rejected prefixes. Therefore the last answer alone does not globally decode g4. No route bit or result column is supplied to the program. Here fifteen is both the exact maximum distinguishing depth and the fixed-width state cost. These are different measurements.

## What the earlier reductions contribute

L4219–6062. Two independent binary probes distinguish four profiles. Rank d gives 2^d values on a full binary domain. For K reachable classes, fixed width is ceil(log₂ K). Shannon entropy additionally requires probabilities. One bit of width can carry less than one bit of entropy. perp finds cases probes merge. Orthogonality of profiles instead uses compare. Angular orthogonality requires further geometry. P and NP ask for uniform algorithms or verification over growing inputs. Neither the width nor the paid change count alone bounds their running time.

L6409–9584. compose requires typed lines and a shared port. witness evaluates the specified algebraic test. A third party able to read a difference in histories is a broader recovery question. Equal pairwise incidence can hide a common port. A signed lift can preserve order where other erases it. The notebook’s cone needs an actual side test. The ought axis needs an actual second query. The association of heat with truth remains a notebook claim.

L9884–11199. Use one case per legal continuation. force can fix a reply even if several actions survive. In the binary linear model every move can flip the same bit exactly when no odd dependency vanishes. For arbitrary state grades the corresponding constraint graph must be bipartite. Neither property supplies relative amplitudes. Replacing complete histories follows from equal futures. Replacing a component requires compatibility with the contexts in which it is inserted. A preserving update can still merge distinct classes unless it reflects equality.

L11697–13507. A direct turn by C=A⊕B and turns B,A,B leave the same endpoint. On uA⊕vB the difference in whether any comparison was positive is change(u,v). Return.obl subsequently makes a route depend on a retained profile. Its reachable update reduces to turn(A,p). A forced continuation requires agreement across viable implementations. Matching constraints and orthogonal translations address different sets of implementations. The moving receiver and the 6n+36 preparation belong to their specified graph model.

L13794–14197. On a fibre of R with m distinct target replies, an auxiliary label needs at least m values. Number the distinct replies locally to attain the bound. If those cases have already collapsed to the same profile, deterministic expressions of that profile cannot recreate the label. Compute it while a distinguishing read still exists. In the new example the distinguishing read is the comparison of slots 1 and 6. The future request exposes it.

## Preserve the model changes

Light memory asks whether a later propagation distinguishes currently equal observations. Backreaction here means a write changes later admissibility. To invoke physical light or gravity specify the propagation, observation and units. In the five-velocity angular model the increments 5+5+4+3+2 recover 19 of 20 curvature coordinates. Adding the scalar direction leaves those observations unchanged. This supplies a collision for full recovery. The 6 × 6 bivector matrix and 36 ordered cubic moves have different cases. The 56 signed-letter counts at length three become 126 at length four under the repetition model.

The periodic defect forgets a global flip. Stochastic divisibility asks whether a nonnegative intermediate map exists. For the shared-port example the required entry is −1225/16384 even though the two observed maps are invertible. This is a different obstruction from a merged pair. Similarly, preserving exact distinctions under halving does not preserve lengths. The gravitational, stochastic and metric arguments need their additional numerical models. See L10822 and L13794 for the hypotheses and linked evidence.

## Audit scope

The Session panel groups the recorded messages by the next final answer, with original turn identifiers inside. Earlier mappings through L12018 draw on ground-29078/Map.txt. Links supply context or executable examples. Historical proposals remain in place, including the schedule later withdrawn. No schedule was created. Source identity, collaboration, blindness and empirical success require evidence outside a bit table.

The cutoff is the request at L14204. The reader retains 57 prior answers, 231 progress messages and 79 user entries, with placeholders for two context envelopes. Images are counted. Tool streams, attachment bodies outside the messages and other sessions are outside this transcript count. The accounting is by message and argument. It does not certify every sentence as a theorem.

Reproduce from this directory with Python 3 and the existing local evaluator. Run python3 -B language.py, then verify.py, pair.py, fibre.py, replay.py and book.py with the same interpreter flags. The native sources are generated. check.json records closure counts, ledger.json indexes source lines, and replay.json records hashes. No build or installation is needed in this workspace.
