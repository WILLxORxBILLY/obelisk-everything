# What does the order of a formation force?

[Explore two histories](index.html) · [Native direction test](Direction.obl) · [Main proof](Oriented.lean) · [All extensions](Transport.lean) · [Reproduction](#verification)

**Order supplies a direction. The first unavoidable selection occurs when the role of a specified profile in that direction is known.** A fresh result can still enter either slot. If the task is to keep both the operator and the result fixed as values of the replacement, even this freedom disappears. The original ordered pair is the unique answer. None of these algebraic requirements obliges another action.

This study follows the [previous turn classification](../turn/README.md). It tests implications of the register. No new execution, tie-breaking, sign, fairness or stopping rule is adopted. All claims below about ordered operators start from a positive pair. A silent pair has commuting turns and need not encode any direction.

## 1. Three different kinds of order

Let B be the binary symmetric bilinear comparison with silent diagonal. Write + for XOR and x ≃ y for equality against every probe. The proofs use the profile space of every finite comparison table, including tables with duplicate and invisible rows. Quotienting by ≃ gives the effective comparison space. “One plane” means this quotient has dimension two.

For a witnessed B(a,b)=1, set p=a+b. Self-silence gives B(a,p)=B(b,p)=1, so all three are distinct even after quotienting. The [F4](../active-existence/sources/spec/F4.md) result is identical under exchange. In the executable dictionary these values are obtained by `other(a,b)` and, on this hit, `produce(a,b)`. The tuple `[a,b]` in a program records both slots. The [F13](../active-existence/sources/spec/F13.md) construction has an ordered derivation. Neither a tuple nor one construction constitutes two enacted turns.

Using [F18](../active-existence/sources/spec/F18.md), write Tᵤ(x)=x+B(u,x)u. [F19](../active-existence/sources/spec/F19.md) gives the product P=Tₐ∘Tᵦ. This convention applies the rightmost function first.

| Input or operation | Value on this plane |
|---|---|
| Ordered product P | a → b → p → a |
| Reversed product, or chronological turn word a then b | a → p → b → a |
| Single turn with actor a | b ↔ p, with a fixed |
| F19 crossing σ on ordered slots | (a,b) → (p,a) → (b,p) → (a,b) |

The last line acts as P⁻¹ on **both slot labels**. Its first contact acts on **target b** by a and produces p, the value P(b). This explains the apparent reversal. Acting on a target, transporting the labels of a factorization, and appending to a chronological word answer different questions.

In [Direction.obl](Direction.obl) the native fragment is

```text
p = other(a,b)
r = [a,b]
s = [b,a]
r1 = braid(r,[0])
r2 = braid(r1,[0])
```

The full program checks all six positive ordered pairs on this plane. Relative to fixed probes a,b, the reading B(b,P(a)) is 0 on (a,b),(p,a),(b,p) and 1 on the three reversals. These values distinguish two transformations. The choice of which bit means which orientation uses the reference order. A bare XOR result omits that information. Under the supplied braid words [0] and [0,0], native `compile` gives 2 future classes for that reading and 6 for observation of the head by both probes. Looking only at the head *now* gives three values. [LinksDirection](LinksDirection.lean) also checks whole tuples, transitions and the generated tables, because the tuple comparator exposes only the head.

## 2. All factorizations in every rank

For any profiles u,v, including profiles originally outside this plane,

    Tᵤ Tᵥ ≃ P   ⇔   (u,v) ≃ (a,b), (p,a), or (b,p).

Here operator equality means matching every output row for every input. Slot equality is componentwise. [Oriented.factors](Oriented.lean) proves the equivalence.

1. Silent u,v would commute, making their product its own inverse. P and its inverse disagree even on a. Thus B(u,v)=1.
2. The displacement v+P(v) is u up to row equality. Expanding the two turn gates shows each displacement of P is 0, a, b or p. This one is positive, excluding 0.
3. P(u) ≃ v now determines the second slot. Conversely F19 gives P = Tₚ Tₐ = Tᵦ Tₚ. No other pair works.

The three phases of this one operator are mutually recoverable once one place is marked. In particular

    P(p) = a,     P²(p) = b.

This gives exact [F15](../active-existence/sources/spec/F15.md) recoverability. If P and the current sum are retained, reconstruct the entire pair. If the replacement must have that *same* sum and P, it is the same ordered pair on meanings. If P alone is retained, there are three possible starts, none fixed by P. In particular a choice of start equivariant under P cannot exist. This last symmetry test is conditional. No anonymity requirement is used in the classification.

### Select the next contact

Now require only that a new pair include p and keep P. [Recover.lean](Recover.lean) proves the unique answer in each slot. [Contacts.obl](Contacts.obl) checks the four positive in-plane options directly.

| Contact in actor, target order | Output | Operator |
|---|---|---|
| (p,a) | b | P |
| (p,b) | a | P⁻¹ |
| (a,p) | b | P⁻¹ |
| (b,p) | a | P |

A prescribed **single forward F19 crossing** already fixes (p,a) by definition. Its inverse on the positive plane is the effect of two forward crossings. They are different words. In the retained positive formation model, (p,a) and (b,p) can each be *one* next formation. That model and an instruction to execute a single braid are different specifications.

If p continues as target while the contact product stays P, the only actor is b, producing a. Iterating that same question fixes the target orbit b → p → a → b with actors a,b,p. Even here the fixed chronological word [a,b,p] acts on general inputs as Tᵦ. Two laps give identity on every input. All six encounters along the displayed target path are positive. The empty word also acts as identity. The [F20](../active-existence/sources/spec/F20.md) traces distinguish the runs. The operator of a current contact is distinct from the accumulated transformation of the chronological word.

## 3. When does one witnessed move force the whole geometry?

Consider arbitrary U, preserving B on every pair, for which every changed target x has B(x,Ux)=1. Equivalently each change is achievable by one positive turn with some actor, whose row is then x+Ux. These are hypotheses on possible updates. No grammar restriction on U is used.

**Edge alone.** If U(b) ≃ p, [extension_iff](Transport.lean) gives exactly

    U ≃ Tₐ    or    U ≃ Tₐ T_(b+z)   with B(a,z)=B(b,z)=0.

If a stays fixed the first case follows from [the one-event theorem](../turn/Extension.lean). Otherwise c=U(a) satisfies B(a,c)=1 and B(b,c)=0 by positivity and preservation of B(Ub,Ua). The two displacements at b and a are a and a+c. The [ordered displacement theorem](../turn/Classification.lean) gives T_(a+c) Tₐ, which is Tₐ T_c by crossing. Write z=b+c. The converse follows by evaluating each candidate at b and checking its change criterion. This gives 1+2^(r−2) distinct maps on a quotient of dimension r, since their images of a distinguish them.

**Transport the ordered operator.** Require T_(Ua) T_(Ub) ≃ P. Equivalently U commutes with P on the comparison quotient. This follows by conjugating each turn by U and using surjectivity on rows. With U(b) ≃ p the factor theorem forces U(a) ≃ b. The extension formula leaves only U ≃ P on *every* profile. Without the edge, a map transporting P either fixes both slots or acts globally as P or P⁻¹ under the positive-change condition. Fixing both slots still allows activity elsewhere.

**Require that each changed target is itself the second factor of a contact with product P.** This is a stronger test than transport. [ContactsLaw.sharp](ContactsLaw.lean) proves

    U preserves B and satisfies this contact test
      ⇔ U ≃ identity, or (the comparison space is one plane and U ≃ P).

Indeed, one change v → u+v forces the next image of u+v by injectivity. The contact test makes that image u, so linearity forces U(u)=v. Transport and the edge theorem give P globally. If z is silent to a,b but visible elsewhere, P changes b+z by a. The requisite pair (a,b+z) has a different product. Its image of a is b+z. This contradicts the factor theorem. Conversely on one plane every nonzero row occurs exactly once as a second slot, so P passes the test. [Spectator.obl](Spectator.obl) exhibits the obstruction with z=c visible to d. [LinksSpectator](LinksSpectator.lean) applies the theorem to the actual native model.

## 4. Can the sign already supply the choice everywhere?

The previous [OrderIsTheSign](sources/OrderIsTheSign.lean) obtains a direction from a move with a supplied inverse to its displacement. [Keeper69](sources/Keeper69.lean) and [the framework, steps 47 and 69](sources/CHAIN.md) separate choice of actor from the role of keeper. Here is a further test for binary signs, with no new sign law adopted.

Let an ordered product add one sign bit s(x,y) to the XOR of the two input signs. Ask jointly for associativity, the known reversal comparison, and the **extra test** that the bare factor sign itself remain unchanged on every positive F19 refactoring.

    s(x,y) + s(x+y,z) = s(y,z) + s(x,y+z)
    s(x,y) + s(y,x) = B(x,y)
    B(x,y)=1 implies s(x,y) = s(x+y,x)

All sums here are binary. For a space with a positive pair, such a sign exists **if and only if** the effective comparison space has one plane. [Sign.lean](Sign.lean) allows arbitrary sign functions, including nonlinear ones.

Let k=s(0,0). Associativity at (x,0,y) forces both neutral factors to equal k. At (y,x,x) with B(x,y)=1 the last two tests force s(x,x)+k=1. Thus the normalized square is 1 on every active x. But on a silent pair normalized squares add, by associativity and reversal. If an active z is silent to a,b, then a+z hits b but has normalized square 1+1=0. Contradiction.

Conversely on a single plane both s(x,y)=B(x,P(y)) and the version with P⁻¹ satisfy all three equations, with opposite answers at (a,b). In [Signs.obl](Signs.obl) these are Boolean readings made only from `other` and `change` across all 64 triples. [LinksSigns](LinksSigns.lean) compares the readings to the two actual turn products. A relative direction exists. These conditions leave its assignment to the two signs free. This obstruction concerns a sign on **bare labels** unchanged across *all* positive refactorings. It says nothing against associative signs in general, carrying a compensating phase, or restricting the contacts.

## 5. What can actually execute or stop?

The [decision ledger](../active-existence/sources/PREMISE-LEDGER.md) records witnessed positivity, a performed trace as an item with an old meaning, and present-only selection. Grant the past event. The following counterexamples even grant the prior [retained model](../active-existence/sources/WhatIsCounted.lean) with the [positive menu](../active-existence/Bridge.lean). A pair of present names is admitted exactly on a positive comparison, and the names of made items retain the ordered parents. This model supplies more structure than [F12](../active-existence/sources/spec/F12.md) alone. Its pair menu is held fixed throughout.

Start after any fresh positive act (u,v) with made item m. At each stage consider two particular already-allowed contacts

    F uses (m,u)       R uses (v,m)

Here m is always the result of the immediately preceding act. F and R are indices for examples. They do not restrict the rest of the menu. Either contact keeps the same two-turn operator and recovers an old profile. The exact new name has greater depth.

* **Every finite word** in F,R, including the empty suffix, is legal. The held profiles and entire [projected future language](../active-existence/Projection.lean) agree throughout. The full list of projected labels still recovers each chosen bit.
* When the [F22](../active-existence/sources/spec/F22.md) observation includes exact named permissions, inclusion of future languages between two such histories is exactly prefix order on their words. To test a past act (u,v), ask whether (u,[u,v]) is now allowed. Thus different words have different exact futures. This is a statement about this observation and these fresh paths.
* FR and RF both return to the original ordered pair of profiles. Replacing each bit independently by either two-letter block gives at least 2ⁿ incomparable exact future languages after 2n calls, with the same last ordered profile pair, operator, length, held profiles and projected future language. The exact number of length-m paths returning to the initial phase is (2ᵐ+2(−1)ᵐ)/3. This last counting formula follows from r₀=1 and rₘ₊₁=2ᵐ−rₘ, since each path away from the initial phase has exactly one returning choice. The recurrence is a paper calculation separately tested through m=10.

[OrientedPast](OrientedPast.lean) proves the path, prefix and two-letter block statements. [OrientedChoice](OrientedChoice.lean) constructs a deterministic selector for **each** supplied finite word, reading only the current set of names, respecting exact future equivalence of legal histories, requesting only ready acts, then issuing no request. There is no time input. Different tables are witnesses against uniqueness. A selector returning no request still leaves the admitted menu intact.

| Information visible to a deterministic selector | Exactly what follows within these paths |
|---|---|
| Held profiles, projected future language and P | The observation never changes. If a request was made it cannot later switch to no request solely from this view. It can start with no request. |
| Also the current ordered profile pair | If the outputs are F, R or no request, the only explicitly terminating words are ε, F, R, FF and RR. Any repeat makes the continuation repeat, and there are only three phases. [Exact proof and realizing tables](OrientedPhase.lean). |
| Exact named permission state | Every finite word is realizable with an explicit final no-request decision. The selector is a parameter. |

These results distinguish a completed finite trace, a selector explicitly returning no request, and a state with no permitted action. The witness uses the first two. No terminal state is needed. Nor does a conditional repeat compel future invocations. Under the same witnessed past, menu, preservation and present-only constraint, a further act and its selection remain underdetermined. This is a counterexample to necessity. It leaves open which formulation, if any, designates a particular continuing role, observer or invocation. The register adds no such choice here.

## Verification

| Native program | Judgments | Scope |
|---|---:|---|
| [Direction](Direction.obl) | 32 | Two orientations, three phases, both braid words and future classes |
| [Contacts](Contacts.obl) | 23 | The four positive contacts with p on the original plane |
| [Spectator](Spectator.obl) | 24 | Five positive extensions of a prescribed edge and an obstructing profile |
| [Signs](Signs.obl) | 15 | All 64 triples on the first plane, generated by [sign_program.py](sign_program.py) |

The [fresh replay](evidence/verification.log) exited 0. All 94 native judgments passed and reversing each individually failed at exactly that index. All 103 prior turn results matched. Lean 4.36.0 checked 84 supplementary theorems with warnings as errors, plus the four generated certificates. The isolated Rust evaluator uses the collection's stand-in for the original obelisk-core. All four raw certify commands exited 2 because StandardComplexity was unavailable. The verifier retained both versions and removed only the unused import line for Lean. This checks the stated examples and proofs with that dictionary, without certifying the compiler or the missing original dependency. The [legacy proofs](sources/receipts.json) OrderIsTheSign and Keeper69 were recompiled unchanged on Lean 4.15.0. The 16 legacy, 114 generated and 84 new dependency reports had no sorryAx. The reported axiom sets are subsets of propext, Quot.sound and Classical.choice.

[Verifier](verify.py) · [Commands and exits](evidence/commands.log) · [Digests](evidence/results.json) · [Finite audit](audit.py) · [Census](evidence/audit.json) · [Offline tests](test_page.py) · [Page results](evidence/page.log)

| Independent census of maps | One plane | Two planes |
|---|---:|---:|
| Preserve B | 6 | 720 |
| Also send b to p | 2 | 48 |
| Preserve B, send b to p and move each changed target positively | 2 | 5 |
| Preserve B, send b to p and transport P | 1 | 6 |
| Impose all four conditions | 1 | 1 |
| Preserve B and use P at each changed contact, no prescribed edge | 2 | 1 |

The census reconstructs maps by readings against basis images. It independently enumerates all 27 pair-only policies, histories through 10 extra calls and bilinear signs in dimensions two and four. The nonbilinear obstruction is proved in Lean. The offline test checks all paths through length five in both orientations at mobile and desktop widths, plus the demonstration's length limit.

### Reproduce

The ZIP carries the prior turn, access, formation, active-existence and shared-boundary packages unmodified. See the [47 build inputs](../shared-boundary/inputs.sha256), [retained model receipts](../active-existence/sources/receipts.json), [turn lineage](../turn/sources/receipts.json) and [framework sources](sources/receipts.json). Base 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. Archived research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa. The orientation files are a local supplement.

Use Python 3.12, rustc and Cargo 1.90.0 with the locked crates available, Lean 4.36.0 on PATH, and the Lean 4.15.0 executable for the legacy proofs. From the unpacked orientation directory, follow the earlier [replay instructions](../turn/README.md#replay) from inside turn through its verify.py call. The current run reused those builds, compared prior proof inputs and re-ran the turn programs. For a clean replay give each verifier a fresh output directory and reuse its path consistently. The final page test uses Playwright and Chromium. Exact commands for this supplement follow.

```sh
sha256sum -c MANIFEST.sha256
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/orientation/verified /workspace/scratch/obelisk/access/release /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean /workspace/scratch/obelisk/turn/verified
python -B audit.py
python -B test_page.py /workspace/scratch/obelisk/orientation
```

