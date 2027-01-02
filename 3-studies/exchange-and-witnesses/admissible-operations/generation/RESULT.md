# What forces a first generative encounter?

[Interactive trials](generation.html) · [Lean source](Probe.lean) · [Lean log](check.log) · [Native receipts](verify.log)

**The starting data admit a world in which every successful encounter copies.** There is a separate, sharp route to generation if we restrict which rivals one actor can block across different targets. This route allows copying, including two copies by the very same actor.

## The precise question

Let B be symmetric and binary with B(x,x) false. A charge has a profile consisting of its responses to the specified comparison universe. A positive encounter with actor q replaces target x by F(q,x). Call the result new if its profile differs from both input profiles. An existing third charge can qualify. This definition says nothing about creating a previously absent member of the entire universe. A possible response and a physically realized event are different claims.

Give the proposed deduction a favorable setting. Let every positive trial change its target, every silent trial leave it alone, and require the rule to respect comparison-preserving relabelings. The rule that replaces x by q on a positive trial and otherwise returns x satisfies all three conditions. It cannot create a profile even after arbitrarily many successful encounters. See Capacity.copyMoves in the preceding study and copyNatural, noBirth and ancestor here. It even preserves silence to every probe silent to both inputs. Requiring that some successful encounter actually occur still permits this rule.

## What would witness generation?

Choose a probe p that sees both q and x. If it loses contact after the write then the answer differs from both inputs. This implication takes no completion assumption. A probe may cease to distinguish a result even though the result is new.

The converse holds when the comparison universe is closed under pointwise XOR of rows, including a formal zero. This is extra structure on available tests. It does not prescribe an update. In Lean, characterize proves the equivalence for each positive pair and any output. If every common positive probe still saw the answer, adding each jointly silent probe to one common probe shows that all jointly silent probes must be silent to the answer. Projecting every probe onto the input pair leaves just the two input profiles as possibilities. If **all** common positive probes lose contact and the answer is active, allLost forces the XOR row. The zero output would otherwise be possible.

With actual changes exactly on positive contacts, possibility gives a formulation entirely in terms of attempted actions. Some positive encounter is generative exactly when there are mutually positive q,p and a target x that both can change, such that p can no longer change it after q acts. No universal inhibition claim follows from the initial contacts. Under additional symmetry, separation, active output and orbit assumptions, propagate transfers one such witness to the XOR rule on every positive pair.

## A restriction on competition that still allows absorption

Say that q blocks a distinct rival p if for some positive q→x, p sees x and loses contact with F(q,x). The trials can have different targets. No comparison of the result with the actor is included. For copying this occurs exactly for silent rivals sharing a positive target with the actor. For XOR the blocked rivals are among those seen by q.

Consider two additional assumptions, separately.

1. A single charge z sees every rival q can block. Its identity is free. It may see other charges as well.
2. Among rivals silent to q, q cannot block all three members of a triple p,r,s whose response rows satisfy s = p XOR r.

The first implies the second because no charge can answer yes to all three. The second is strictly weaker. In the 15-charge space let actor 1 copy only on target 2 and use XOR elsewhere. Its blocked silent rivals are 5, 9 and 13, containing no such triple. Its full blocked set has no covering charge. See [the exact check](triples.log).

**Where the extra premise enters.** For any one target x, all its lost contacts can be seen by x itself. That statement is automatic. Passing from a different witness for each target to one witness across targets changes the quantifiers. Pointwise XOR closure does not make that step valid. In the 15-charge space, every pair of rivals has a common positive charge, including under pure copying. The obstruction first appears on triples.

### Two targets suffice

In the four-bit model B pairs bit 0 with 1 and bit 2 with 3, in both directions, modulo two. The 15 nonzero masks have distinct profiles. Actor 1 sees targets 2 and 6. All of 5, 8 and 13 are silent to 1.

| If this write copies | Previously positive rivals it blocks among the three |
|---|---|
| 1 → 2 | 5 and 13 |
| 1 → 6 | 5 and 8 |

Here 13 = 5 XOR 8. If both target profiles change, excluding just this one triple of losses forces at least one new response. This is twoAndSix. No premise about the remaining six writes is needed. These are masks in the 15-charge example, separate from the position numbers below.

### The sharp finite bound

For actor 1 the eight positive targets are 2, 3, 6, 7, 10, 11, 14 and 15. Under a single covering charge, sixOfEight bounds the number of literal copies by two. Assuming changed active targets, the other six or more are generative because profiles separate these masks. The bound is attained. Copy to 2 and 3 and replace each other x by x XOR 2. Charge 2 sees exactly the blocked rivals other than the actor. This law loses the distinction between the two copied targets. It need not respect every relabeling. The bound allows different responses at each input.

[Enumeration](competition.log) tested every actor and covering mask. For each target x it first retained exactly those outputs y that change x and whose lost rival contacts all lie under the proposed cover. These per-target conditions are independent for a fixed cover. Their Cartesian products give 1,785 actor, cover and response assignments. Of these 120 generate six times, 1,560 generate seven times and 105 generate eight times. The native engine evaluated the Boolean containment test and the two comparison matrices. Python checked the products, bit spans and identities. The off-diagonal blocking matrix has binary rank 14 for copying and 4 for XOR. No demand to preserve rank enters the proof.

[The weaker test](triples.log) checks all 420 actor and unordered target-pair choices. Two copies jointly block a forbidden silent triple in 360 cases. In the other 60 the targets differ exactly by the actor. They form four disjoint pairs per actor. Any third copy therefore violates the test. The same two-copy example attains this bound.

### Why the same bound holds in any dimension

Lean's onlyPartners proves the general identity under the weaker triple restriction. For any two positive targets x,t copied in profile by q, and every test w,

    B(x,w) XOR B(t,w) = B(x,t) AND B(q,w).

This uses symmetry, a false diagonal and closure of the test space under row XOR. To see the contradiction, suppose w violates the identity. Form p by adding x to w if q sees w. Then p is silent to q and distinguishes x from t. Form s by adding x and t and, if x is silent to t, also adding q. This s is silent to q, sees both targets and differs from q because w violates the identity. The probe r = s + p distinguishes the targets in the opposite direction. Copying both targets blocks p,r,s, a forbidden triple. All additions here construct mathematical probes. They are never assumed to be the actual exchange rule.

Consequently the distinct profiles copied by any actor lie in a single pair {x, x + q} once a first copied profile x exists. This counts profiles, allowing many positions with the same profile. If every positive target changes in profile, every positive profile beyond those two gives a generative response.

## Return to the eight positions

Position numbers start at zero. The preparation is (1,2,4,10,16,32,68,128) against the original eight comparison rows (102,121,193,130,34,211,167,108). The choice of admissible probes has consequences.

* Restricted to the eight positions there is no dependent triple of distinct positions. If an outside charge can cover the losses to these eight, every actor passes under copying.
* Requiring the covering charge itself to be present changes the result. Actor 1 alone fails under copying. Its copied writes to positions 0 or 6 block position 2, and those to 3 or 5 block position 7. No present participant sees both 2 and 7. The outside mask 21 does. Thus under this extra condition and genuine profile movement, one of 1→6 and 1→3 must be generative. See missingPartner, localChoice and the [universe checks](eight.log). The extra condition ties together alternative trials, even though each trial separately has a witness.
* With all 63 active ambient profiles as possible rivals the allowed copies shrink further. In particular positions 0 and 6 share a profile. The two positions do not count as two distinct copied profiles.

A second test uses a supplied sequence. Try **1→6, then 6→4, then ask whether 4→2 is open**. Both copying and XOR on the first write open 6→4. Only first-step XOR makes the last contact possible, independently of the second step's choice between copying and XOR. The same holds for 6→2, 2→1, then 1→7. See [all eight records](routes.json), actual and relay. For arbitrary outputs, reach proves that observing the handoff and final opening in this geometry implies at least one step was generative. It need not identify which. A [checked rival](relay-rival.json) on the 15-charge system generates at 1→2 while failing all 720 such path tests. No scheduler or requirement to complete the path has been derived.

There is also an anonymous witness. From a triangle-free preparation such as (1,5,2,6) any first legal XOR creates a triangle. No sequence inheriting only input profiles can ever do so. See triangleForces and [the finite checks](native.log). The observation that a triangle appears supplies information beyond the initial state.

## Records, collisions and minimum repairs

Each recovery claim uses **Obelisk.recovery_iff_constant_on_fibres** directly in [Probe.lean](Probe.lean). An added observation works precisely when the target is constant on records agreeing also on the observation. The reported costs count allowed binary comparisons. They do not measure how much physical memory is present.

| Admissible worlds and base record | Target | Collision and attaining decoder |
|---|---|---|
| Copy versus third on three mutually positive names. All pair comparisons and motion flags on arbitrary reset trials | Is any encounter generative? | Identical records. One bit suffices. Test whether the remaining name loses contact. See staticFailure, cost and repair. |
| Actor mask 1, target 2, any of 14 changed active outputs in the 15-charge space. Repeated common-probe readings on the same result | Is the output new? | Every two probes from 3,7,11,15 admit a rival to copying. Thus following the copy answers defeats even two adaptive queries. Ask 3,7,11 and accept if any answer is false. See twoFail and threePass. |
| Two independently chosen copy or XOR writes on the specified path. Only the first handoff permission retained | Was the first write XOR? | The handoff is always open. One more bit, the final contact, equals the target. See impossible, readFirst, actual and the native path-repair decoder. |
| Exactly one successful write in the eight positions, direction unknown, output graph up to permutation, either uniform rule | Which rule acted? | Zero additional bits. Disjoint lists of 17 classes per law suffice by lookup. This enumeration and decoder are finite replays. |
| Two legal writes. Copy 1→0 then 3→0 versus XOR 3→0 then 6→0. Only the final labelled table retained | Which of these two histories? | Final masks 10 and 79 at position 0 differ by the invisible 69. Entire labelled tables coincide. One earlier bit, contact 0–2 just after the first write, separates them. See merge, mergeCost and firstRepair. |

For the final collision even arbitrarily many passive reads of the final table agree. Additional experiments under different future laws are outside this record. The full anonymous two-step search found 95 copy classes, 176 XOR classes and three shared classes. The one-bit claim for the two named histories does not extend automatically to that larger search.

## Reproduction

All work is local to this study. The preceding capacity results are imported via a locally compiled copy. The pinned core SHA-256 begins with 257b04c06e78. [The replay log](verify.log) gives the full digest and all 13 receipt hashes. The native engine checks comparison tables, Boolean circuits, finite minima and decoder execution. Python constructs the cases and performs the enumerations. Lean independently proves the stated implications and selected finite witnesses.

```sh
bash baseline.sh >baseline.log
bash controls.sh >controls.log
python3 -B certify.py >native.log
python3 -B competition.py >competition.log
python3 -B triples.py >triples.log
python3 -B eight.py >eight.log
bash check.sh >check.log 2>&1
python3 -B verify.py >verify.log
bash test-local.sh >browser.log
```

The replay scripts use the local package paths and cached toolchain on this machine. For a quick read-only check of the saved requests and proof log run only verify.py. The full fixture scripts recreate study-local scratch inputs. [Baseline](baseline.log) and [controls](controls.log) include the previous negative cases. The visual is offline and was tested at three widths. No physical occurrence, mandatory dynamics, or independent derivation of the triple restriction is claimed.
