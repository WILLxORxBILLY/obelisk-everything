# When does an exchange conserve distinguishability?

[Interactive comparison](capacity.html) · [Lean](Probe.lean) · [Kernel log](check.log) · [Native receipts](verify.log) · [Eight-position tests](conclusion.log)

**Bare charge and otherness leave a choice.** A rule that copies the actor onto a positive target respects relabeling and changes exactly the positive targets. It can reduce the number of independent responses. There are two positive results. Four participants suffice to characterize an all-context conservation law using comparisons alone. In the completed binary model there is a separate derivation from anonymous local action and one genuinely new answer anywhere. It has no preservation hypothesis.

## Record and admissibility

B is a symmetric yes/no comparison with B(x,x) false. The comparison profile of x is its row B(x,·) over the specified universe. The universe can contain different names with identical profiles. For the first theorem fix an ordered positive pair q,x. Only the target changes, from x to y. The actor, the other positions, the comparison rule and the name universe stay fixed. The result y is the same in every tested context. An observer sees comparisons and may try common directed XOR exchanges with success determined by the current contact. Absolute charge labels, retained origins and outside probes are separate observations.

For a finite list of n participants let G be its n by n comparison table. Measure collective capacity in bits. Three equal descriptions are

1. the base-two logarithm of the number of different answers obtained by XORing any subset of rows, including the empty subset,
2. the binary rank of G,
3. n minus the dimension of the space of subsets giving all-zero answers.

The identity follows by counting the equal-sized cosets of the kernel of the subset-to-answer map. This use of binary combination is an explicit operational reading. It measures neither the number of live edges nor the number of different individual rows. It need not equal the dimension of the span of the underlying physical masks. The local test below can be stated without first supposing an addition on charges.

## A four-participant characterization

Call a quartet distinguishable when **every member has a positive contact inside it and all four rows inside it are different**. For four participants only, this is equivalent to four bits of capacity. Of the 64 possible symmetric zero-diagonal graphs, 28 have 16 subset answers, 35 have four and one has one. See four and calcFour in Lean and [the exhaustive replay](audit.log).

Suppose q and x belong to at least one distinguishable quartet. Ask only that every such quartet (q,x,p,t) remain distinguishable after replacing x by y. This asks for no particular edge to survive. For this same directed update the following conditions are equivalent.

* The quartet test passes for every pair of bystanders drawn from the charge universe.
* Either B(y,·) = B(x,·) or B(y,·) = B(x,·) XOR B(q,·).
* The capacity of every finite surrounding list is unchanged.

Consequently, if a genuine **profile** change occurs the only possible answer is XOR. Actual charge identity requires separated profiles. The law alone does not require motion. For example, in the four-name inequality table the full quartet qualifies, but the XOR profile is absent. The only conserving answer is the original target.

**Proof.** For four positions the test is the parity of the three products B(q,x)B(p,t), B(q,p)B(x,t) and B(q,t)B(x,p). Lean proves the identity by reducing the six possible edge bits, including the guarded crossing operation. Put the proposed output y itself in the last bystander position. After the write, two rows would coincide. Therefore the original quartet must fail the test for each p. Solving its zero parity with B(q,x) = 1 gives

    B(y,p) = B(x,y) B(q,p) XOR B(q,y) B(x,p).

If B(q,y) were zero, y's row would be zero or a copy of q's. That contradicts survival of the one qualifying quartet. Thus B(q,y) = 1 follows. The two cases now depend only on B(x,y). Conversely either row formula keeps the four-way test unchanged.

For an arbitrary list a changed output adds the actor row to the target row and the actor column to the target column. The row operation preserves the generated space, and the column operation transports every answer by an involution. In particular no counting device or global parity evaluation is needed by the actual exchange. See constraint, forced, sufficient, characterization, motion, twice, transform, inverseTable, capacity, updated and whole. The last four-to-all step uses the parity definition above. The reverse implication specializes conservation to quartets. The current capacity is conserved even for a silent-pair XOR write if allowed. Eligibility, direction, execution order and a prohibition on simultaneous moves do not follow from this invariant.

**Quantifiers matter.** The bystander y in the proof is a possible prior participant. Universal testing of a fixed law permits that context. It is not generally available in a particular population. The argument has no force on a pair in no qualifying quartet unless more is assumed. A rule that changes with its spectators has different quantifiers.

## A second derivation without assuming conservation

Now grant the completed binary model from the [earlier classification](../README.md). The ambient vector space has a nondegenerate alternating binary pairing and includes zero as a mathematical test. Active answers are nonzero. Fix a deterministic directed law F that uses the ordered pair alone and respects every comparison-preserving relabeling. Assume just **one positive pair somewhere has an output different from both inputs**.

1. The maps T_d(z) = z + B(d,z)d are mathematical permutations preserving B. Expanding the pairing gives two cancelling cross terms and a zero self-term. These permutations fix exactly the charges silent to d. If d is silent to q and x, invariance under T_d forces d silent to their answer.
2. For every p, the test d = p + B(p,x)q + B(p,q)x is silent to both q and x. Expanding its comparison with the answer gives the same two-term formula obtained above from quartets. Of the four possibilities zero, q, x and q+x, only the last is a genuinely new active answer.
3. Positive ordered pairs form one orbit. For two positive-to-each-other first entries u,v use T_(u+v) to send u to v. If they are distinct and silent, their independent rows have a common positive partner and two such steps suffice. With first entry q fixed, any two neighbors s,t that see each other are interchanged by T_(s+t), which fixes q. If they are silent and unequal, first apply T_q to s. The result sees t. This transports the one new answer to every positive pair.

These are symmetries of the mathematical data. No performance of the candidate physical exchanges is assumed in this argument. Lean proves neutrality, confinement, newAnswer, spread and creative with the fixed-point, projection, separation and orbit hypotheses explicit. The general justification of those hypotheses above is a written deduction. [The finite model check](conclusion.py) instantiates them on the four-bit space, with all 120 positive ordered pairs in the orbit of (1,2). In the eight-mask system the pairing has a radical. The separated model applies on its comparison quotient. It does not select a hidden representative.

This gives a sharp alternative if every positive target changes and silent targets stay fixed. A law that never produces a third charge copies q on every positive. A law producing even one third charge must use XOR on all positives. Both laws respect the same relabelings. The copying branch is an explicit obstruction to derivation from the bare primitives. The joint postcondition and the one-target convention are substantive. Even XOR applied both ways simultaneously from the old pair can produce two identical answers, as the [earlier absorption study](../Absorption.md) shows.

## Minimum witness and minimum repair

In the four-bit paired model use masks (1,2,8,6) with B pairing adjacent bits 0–1 and 2–3. Change the second position. The rival 7 is distinct from the actor and target and stays positive to the actor. All four individual charges remain different and active. Its new row equals neither input row in the full universe.

| Target mask | Comparison rows as integers, low bit first | Distinct subset answers |
|---|---|---:|
| 2 before | 10, 1, 8, 5 | 16 |
| 3 by XOR | 10, 9, 8, 7 | 16 |
| 7 by the rival | 10, 13, 10, 7 | 4 |

In a context of two or three containing a positive pair the alternating table always has rank two. No single spectator can detect this loss by capacity. Two spectators suffice, even with 7 absent initially. In the [15-active-charge enumeration](pairs.json) each of 120 ordered positive pairs has 48 qualifying unordered bystander pairs. Eight candidate outputs pass the pair and all triple rank tests. The quartet test leaves the old charge and XOR, and requiring change leaves XOR.

Apply Obelisk.recovery_iff_constant_on_fibres directly. The input is the four-bit subset s. Read its answer after the rival change, and ask for its original answer, with the same subset indexing. Masks 0,5,11,14 give one new answer and four distinct old answers. Every adequate supplement must distinguish all four. Saving the first two subset bits suffices. If they are w,x and the new first two answers are a,b, recover the fourth subset bit as t = a XOR x and the third as b XOR w XOR t. Then apply the original table. Thus exactly two bits are necessary and sufficient. See badFibre, collision, lower, decoder, attain and the [native decoder](repair-receipt.json). This specific repair concerns a fixed indexed historical question. Equal capacity alone never promised to preserve that indexing.

## What the eight participants can actually enforce

Use the previous A = (1,2,4,10,16,32,68,128) with ambient comparison rows (102,121,193,130,34,211,167,108). There are 256 possible sums of the eight masks but only 64 comparison profiles. The invisible masks are 0,69,187,254. The named participants exhibit seven distinct current rows. [All 112 directed trials including negative controls](A.json) give the following results.

* All 34 positive XOR writes preserve both the 256 sums and 64 profiles. Named rows can rise to eight. The number of positive undirected contacts ranges from 12 to 20 after a write. Both previous orders starting with 1→6 or 6→2 pass.
* All 34 copying writes halve the number of sums. **26 still retain all 64 comparison profiles**, while eight fall to 16. Testing the current group alone is too weak. The competing rule bit on identical initial observations requires one distinguishing bit by Obelisk.recovery_iff_constant_on_fibres. The supplied bit attains the target by projection. See selector. This is a cost to identify a choice, not a mechanism that makes it.
* Granting positive contact after the write leaves 32 candidate profiles. Requiring survival of all currently available qualifying quartets reduces that to two for only six directed inputs. Allowing the combined tests from the original preparation and each possible single positive write between spectators raises that to 26. The remaining eight retain four possibilities even if every sum of spectator charges is allowed as a bystander. The latter stronger test bounds arbitrary spectator-only XOR histories. This is an audit across alternative preparations with the same pair law. The spectators are not presumed to conduct the tests themselves. See [the complete eliminations](contexts.json) and [independent upper bound](conclusion.py).
* The eight exceptions are precisely the positive writes **into 1 or 2**. For either target there is a charge pairing exclusively with its old value. Once that value is replaced the other seven cannot detect adding this charge to the result. These are exactly the eight inputs where copying would have reduced capacity. This connects the earlier [missing dual calculation](../witnesses/RESULT.md) with the present obstruction.

For 1→6, four possibilities initially reduce to the unchanged and XOR profiles by including alternative spectator preparation 0→2 and probes at 2,3. For 6→2 the ordinary answer is 64. The alternative 81 = 64 XOR 17 produces precisely the same labelled comparison graph. Charge 17 sees only the old target in A. The entire 64-response capacity survives in both cases. All subsequent common guarded XOR attempts update the comparison table using only that table, by the row and column rule. Even adaptive choices based only on these readings cannot separate the branches.

Directly by Obelisk.recovery_iff_constant_on_fibres, recovering the branch from any such common future requires one extra bit. Comparing the new target to the displaced mask 4 attains it. This probe is external once that mask is gone. See invisible, futureCost and oneProbe, plus [the native table check](blind-receipt.json). This rival tests internal observability. It uses an extra direction and does not refute the fully anonymous completed-space theorem.

## Reproduction and boundaries

The [canon queries](canon.log) and the arena detailed-balance check distinguish reversible transport from a compulsory physical law. The earlier [adversarial controls](baseline.log), [calibration](fixtures.log), [dual](duals.log) and absorption calculations were replayed. The comparison algorithm, finite decoders and checked SHA-256 receipts used the pinned 549,248-byte engine and the local charges and core_compile tools. No Lake build was run.

Run bash early.sh, bash fixtures.sh, bash dual.sh and bash baseline.sh for the prior checks. Run python3 -B audit.py, python3 -B ambient.py and python3 -B conclusion.py for the new computations. Run bash check.sh and python3 -B verify.py for the kernel output and receipt verification. The [interactive demonstration](capacity.html) runs offline. Its [browser test](view.log) covers all four cases and both repair modes at three widths. All 36 new theorem statements print their axiom sets. The enumeration counts, general orbit argument and physical interpretation are separate from the kernel certificates.

The remaining question is whether anything about charge and otherness requires even one genuinely new charge to be produced. Requiring some target to change is too weak, since copying passes that test. A candidate answer must distinguish creating a new comparison profile from moving an old one without presupposing which contacts survive.
