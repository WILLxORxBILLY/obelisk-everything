# Review: two draft proposals for candidate records (tracker #201)

Agent-written 2026-11-12 (local date; the run folder is dated 2026-11-13 UTC) by starscream, independent reviewer, not the owner. Nothing here adopts anything or is a ruling; approval comes only from Will. These are proposals, and this review checks only that their mathematics is true as worded and that their framing claims no more than a proposal may.

## What was reviewed, at which version

Commit `00bbca029c04165e77a85d3a5c9d68d3946da5de` (branch `claude/session-e13cf057-20261111`): `PROPOSALS.md`, `brief.md`, `numerics/hooks_check.py`, `numerics/hooks_check.log` in this folder. All four are tracked and unchanged since that commit.

Read against: `theory/conjectures/C-040`, `C-045`, `C-076` (and the statements of C-049, C-052, C-061, C-070 for overlap); `InteriorStore.lean` (`storeRate`, `storeRate_strictAnti`, `storeRest_exists`, `storeRest_unique`, `store_globally_attracting`, `storeRest_mono_light`, `storeRest_strictMono_light`, `second_rest_needs_softening`, `rest_unique_of_mild_softening`) and `StoreRestRise.lean` (`takenIn_eq_leak`, `takenIn_mono`, `takenIn_strictMono`, `rest_mem_band`, `rest_mem_band01`, `takenIn_band_diff`, `takenIn_strict_of_pos`, `no_fixed_capacity`, `const_one_takes_nothing`, `step_no_rest`, `jump_no_rest`, `rise_arbitrarily_small`, `ramp_beats_plain`, `same_rate_same_rest`, `same_rate_same_rest_of_unique`), statements and hypotheses only; `theory/CURRENT-POSITION.md` "The surface — open conjecture"; the intake's `RESULTS.md`, `review.md` (M3, M5, M6, M7, M8) and `LANGMUIR-SOURCE-CHECK.md`; the held hand-over's `HANDOVER.md` sections 3 and 4, `PROVENANCE.md`, `SURFACE-TEST-SIGNS.md` (P1 and its correction) and `rain/RAIN-TEST-PLAN.md` (test C); the ledger row `dec-20261113-measurement-proposals-go-ahead-pasted` (exists, committed in `ee4753be`; the paste does contain the word "bridging").

## Verdicts

| Item | Verdict |
|---|---|
| Proposal A | **pass with changes.** Items 2 and 5 are true (5 with a condition); item 6 is true with conditions; items 1, 3 and 4 are each false in one clause as worded (P1 to P3). Three framing sentences lean on the answer to the owner's energy-or-arrivals question, and one ties the proposal to the rain result (P4, P5). |
| Proposal B | **pass with changes.** Items 4 and 5 are true; items 2, 3 and 6 are true with named conditions; item 1 is true as mathematics, but the test built on it does not separate what the proposal says it separates, and "rests alone cannot" contradicts item 2 (P6, P7). Two source readings go beyond what was read (P8), and the soil bullet should go (P9). |

None of the changes needs a new review if applied as worded below; a diff check against this file is enough.

## What I ran

- `python3 -I records/runs/20261113-surface-store-hooks/numerics/hooks_check.py`: exit 0; output byte-identical to `hooks_check.log` (`diff` empty).
- Every number quoted in `PROPOSALS.md` is in the log: part (a) 20, 39, 42.6, 44 (β = 0) and 20, 36.5, 28.3, 0 (β = 1/10) at rates 20, 65, 180, 450; part (b1) 40 from rate 40 up, 0.385 and 0.778; part (b2) 0.15, 0.60, 0.25, 0.70, pooled 0.51 and 0.295. I rechecked by hand: the climb rest is k·I·(1 + (1 − β)s0/w)/(λ + k·I(1 − β)/w), so at β = 1/10, I = 65 the store is 269.75/6.85 = 39.38 and arrivals kept are (39.38 − 6.5)/0.9 = 36.5; at I = 180, 747/17.2 = 43.43 and (43.43 − 18)/0.9 = 28.3; β = 0, I = 180 gives 810/19 = 42.6, I = 450 gives 2025/46 = 44.0; 60 − s/2 = s gives 40; 1 − 40/65 = 0.385, 1 − 40/180 = 0.778; (20·0.15 + 80·0.60)/100 = 0.51, (90·0.25 + 10·0.70)/100 = 0.295. All correct.
- Adversarial probes of my own (scratch `probe.py`, bisection on the rest equation, plain floats; not committed):
  1. *A item 3.* β = 1/10, share 0 up to store 30, steep to 0.5 by 30.5, flat at 0.5 to 80, steep to 1 at 81, k = λ = 1. Arrivals kept at rest at rates 20, 30, 40, 60, 80, 120, 150, 170, 200, 400, 810: 20, 30, 29.2, 30, 40, 60, 72.3, 70.2, 67.0, 45.3, 0. It rises, falls, rises, falls.
  2. *A item 4.* β = 1/10, rates 65 and 180, share climbing from 0 at store 60 to 1 at 60 + w: the rise in what is taken in at rest is 0.65, 0.066, 0.0066 for w = 1, 0.1, 0.01.
  3. *B item 1 and its test.* Store-only ramp from 0 at 40 − w to 1 at 40, k = λ = 1, at rest under rate 65, rate stepped to 180, Euler step 10⁻⁶. With w = 0.01 the share sent back is 0.778 (the B1 member's post-jump value) by t = 0.001; with w = 0.1 it is 0.713 at t = 0.001 and 0.778 by t = 0.005.
  4. *B item 5 as rests.* With k = λ = 1 the two (store, mix) pairs are rests of one patch at total rates 20.4 and 28.4. So the paradox survives at rest; it is not only a comparison of arbitrary stores.
- Lean: not rebuilt; nothing in this commit touches Lean. I read statements and hypotheses only.

## Findings, ranked

### P1 (material; A item 3). "Rises and then falls" is false in general.

> "So the number kept at rest, as a function of the arrival rate, rises and then falls."

What is true under the item's own hypothesis (β > 0, r continuous and never falling with values between 0 and 1, and s1 > 0 the least store at which r = 1): writing I* = λ·s1/(k·β), for I ≥ I* the one rest is k·β·I/λ and every arrival is sent back (direct substitution; uniqueness from `storeRate_strictAnti`, which needs no continuity). For 0 < I < I* a rest exists (continuity, `storeRest_exists`), sends back r < 1 there (a rest with r = 1 would be k·β·I/λ < s1, which contradicts s1 being the least), and so keeps a positive number. That makes the curve not monotone: positive between 0 and I*, nothing from I* on. It does not make it rise once and then fall. Probe 1 rises, falls, rises and falls again, under a share that meets every hypothesis. The ramp in the log happens to give one peak; the item states a shape for the whole family. The item also needs "below that rate *and above zero*" (at rate 0 nothing is kept), and the existence of a rest below I* needs continuity, which the encoding does not state.

Wording I would accept: "If β is positive, the share r is continuous, and it first reaches everything at a positive store s1, then from the arrival rate λ·s1/(k·β) on every arrival is sent back at rest, while the store goes on rising in proportion to the arrival rate (it rests at k·β·I/λ). At every positive rate below that, the number kept at rest is positive. So the number kept at rest is not monotone in the arrival rate: somewhere it falls, and it ends at nothing. It need not rise and fall only once (a share with a flat middle stretch gives two falls). With β = 0 it never falls (C-076 item 2)."

### P2 (material; A item 4). The second sentence is false in C-076's own sense of "limit".

> "A fixed capacity is not a limit of this family, as it is of C-076's."

The first sentence is right: what is taken in is [1 − (1 − β)r(s)]·I ≥ β·I at every store, not only at rest. But C-076 says in what sense a fixed capacity is its limit (its correction 4): between two given rates the rise can be made smaller than any positive amount. In that sense a fixed capacity *is* a limit of A's family for any fixed β > 0, between any two rates I < I′ with β·I′ < I: put the climb of r inside the stretch between k·β·I′/λ and k·I/λ and make it thin. Probe 2 gives a rise of 0.0066 between rates 65 and 180 at β = 1/10. What the bound does give is narrower: no member takes in less than β·I, so no member stays near one fixed capacity over all rates, and for I′ > I/β the rise is at least β·I′ − I. The bound alone does not prove the sentence; it proves the narrower one.

Wording I would accept: "**What is taken in never falls below β times the arrival rate.** If β is positive, what is taken in at rest is at least β·I. So no member stays near one fixed capacity at every arrival rate: from the rate capacity/β on, it takes in more than the capacity. Between two rates with the higher less than 1/β times the lower, the rise can still be made as small as one likes, as in C-076 item 4."

### P3 (material; A item 1 and the encoding). "Every statement ... of C-076 holds" is too broad, and the hypotheses are missing.

> "So every statement of C-045 item 2 and of C-076 holds for what is taken in, in energy: one rest at each arrival rate, larger under faster arrivals, and what is taken in at rest never falls as arrivals come faster."

The substitution is right: r̃ = (1 − β)·r never falls when r does (1 − β ≥ 0), lies between 0 and 1 − β ≤ 1, and is continuous when r is, so r̃ is a member of C-045 item 2's family and every *universal* statement carries over to what is taken in, [1 − r̃]·I: C-045 item 2 (one rest, drawn to it, larger under faster arrivals, and strictly so always when β > 0, since r̃ < 1); C-076 item 1, item 2, item 5's first sentence (no fixed capacity), item 7, and item 3 in its general form (`rest_mem_band` with b ≤ 1 − β). What does not carry over as stated: C-076 item 3 in its 0-to-1 form (`rest_mem_band01` needs r̃ = 1 above the band; r̃ never exceeds 1 − β); item 4 and item 6, which are existence statements whose constructed member is a ramp reaching 1, not of the form (1 − β)·r (inside A's family the corresponding statement holds only for rate pairs as in P2); and item 5's other sentences: the share that sends every arrival back no longer rests empty (it rests at k·β·I/λ, A's item 5), and the step from nothing to everything does have a rest at rates above λ·s0/(k·β) (`step_no_rest` does not apply). In addition, "one rest at each arrival rate" needs r continuous with values between 0 and 1; the encoding says only that r never falls.

Wording I would accept, for item 1: "...with the share (1 − β)·r(s) in place of r(s). That share never falls, lies between nothing and 1 − β, and is continuous when r is, so it is a member of C-045 item 2's family. Every statement of C-045 item 2, and C-076 items 1, 2 and 7, item 3 in its general form, and item 5's first sentence, then hold for what is taken in: one rest at each arrival rate, larger under faster arrivals, and what is taken in at rest never falls as arrivals come faster. C-076 items 4 and 6, item 3's 0-to-1 form and item 5's last two sentences do not carry over as stated (see items 4 and 5 below)." And in the encoding: "a share r(s) of arrivals sent back, continuous, between none and all, never falling as the store grows (as in C-045 item 2)".

### P4 (material; A framing). Three sentences lean on one answer to the owner's question, and "simplest" ranks.

The proposal says correctly, twice, that whether the ledger is kept in energy or in arrivals is his question and is not answered. But:

- > "C-040 keeps that ledger in energy."

  C-040 keeps it in amounts with no unit: its "Proof status and limits" says "No energy unit and no measure of the interior's structure is selected". The sentence answers the very question the proposal then says is open. Accept: "C-040 keeps the ledger in amounts, with no unit selected; his sentence speaks of energy."
- > "Taken in, in the ledger's terms: (1 − r(s))·I + β·r(s)·I." and the heading of item 2, "the share the ledger means"

  Both identify "the ledger" with the energy reading. Under an arrivals reading the ledger's "taken in" is (1 − r)·I. Accept: "Taken in, counted by what the arrivals carried: ..." and "**The share of arrivals sent back and the share of what they carried sent back differ by a fixed factor.**"
- > "Touches ... C-076 (items 2 and 5 become statements about energy, not about counts)"

  C-076 does not say what its "rate taken in" counts. Saying its items "become" statements about energy reinterprets an existing record. Accept: "Under this encoding C-076 items 2 and 5 hold for what is taken in counted by what arrivals carried, and hold for counts of arrivals kept only when β = 0."
- > "It writes down the simplest encoding in which both are kept at once"

  "Simplest" is a ranking among encodings, and here it reads as a recommendation. What is defensible is a description: one added number, the same for every arrival and every store. Accept: "It writes down one encoding in which both are kept at once, with one number added to C-045 item 2's law, so that ..."

His sentence (W-095) is quoted exactly and given no further meaning, and the clay-wall picture says "count energy" and "count balls" without choosing. With the four changes above, A does not answer the question or lean on an answer.

### P5 (material; A, the last bullet of "What it touches"). It ties the proposal to the rain result while saying it does not.

> "Nothing here explains any measured result. That the planned reading of the rain test had a negative median, which no store law of C-045 predicts (review finding M7, ...), is a reason the question is worth stating and no more."

A's own item 3 predicts a count kept at rest that falls as the rate rises. Putting that next to "the rain test had a negative median" invites exactly the reading that M7 held the intake to avoid, and it carries the rain reading beyond its depth. The intake's review (M3, M5) found that the planned measure mixes a change between the two runs with the effect of harder rain, that read from the second run's own first step the index is about +0.2, and that 41 of the 55 experiments fail the plan's guard against a first run still creeping upward. So the negative median is not shown to be a falling rest curve, and choosing it as the reason picks the reading that suits A. The rain measure is also an amount of water, and the thing a run-off arrival might leave there (sealing) is a second store, which A's own bullet before this one puts outside the proposal. And "no store law of C-045 predicts" is broader than what is proved: C-076 item 2 covers C-045 item 2's family, at rest, for one unchanged patch.

Wording I would accept: delete the second sentence and keep "Nothing here explains any measured result, and no record names rain, soil or any other system as an application."

### P6 (material; B item 1 and B's first test). The jump separates one patch under one kind; the test as written does not.

> "This is the cleanest separation and needs no rests." / "at the instant the arrival rate is stepped, does the share sent back change at once, or only as the store moves."

As mathematics, item 1 is right with the continuity it names: the store has a derivative everywhere, so it is continuous in time even when the rate steps, and so r(s(t)) is continuous when r is continuous in s. (If r is not continuous, a store-only share can still not jump *at the step* unless the store sits at one of r's jumps at that instant, so the log's "a share r(s) cannot jump, the store being continuous" needs "continuous" before "share".) "Under B1 it jumps, by r(s, I′) − r(s, I)" should be "can jump": for the capacity member nothing jumps while both rates stay at or below c(s). But the test reads an observed share, and three things make a store-only world jump or look as if it jumps:

1. *A pooled reading.* Proposal B2's own pooled share is Σ Iᵢ·rᵢ(s)/Σ Iᵢ. Step the rate of one kind and it jumps at once, with every kind's share depending on the store alone. The same holds for a share read over several patches (C-052) when the step changes which patches the arrivals reach. So a jump separates B1 from store-only laws only for one patch under one kind, or for a step that scales every kind and every patch alike.
2. *Finite time resolution.* The members that mimic a fixed capacity at rest (C-076 item 4's thin climb) also mimic B1's jump in time. Probe 3: with a climb of width 0.01 the store-only share reaches the B1 member's post-jump value 0.778 within 0.001 time units. "Readings close to the step" has to mean closer than the time the store takes to cross the climb, which shrinks with the climb's width. So the step test is subject to the same limit as rests, moved into time, unless there is an independent bound on how steeply the share climbs.
3. Stepping the rate exogenously assumes a fixed light; with places that answer what comes back (C-049, C-052) the arrival rate is not set from outside.

Wording I would accept for item 1's last sentence: "Under B1 it can jump, by r(s, I′) − r(s, I). For one patch under one kind of arrival this separates B1 from every store-only law with a continuous share, and needs no rests." For the test: "*B1 against the store-only laws:* for one patch under one kind of arrival, at the instant the arrival rate is stepped, does the share sent back change at once, or only as the store moves? A pooled reading jumps under store-only laws too whenever the step changes the mix (item 4). And a store-only share that climbs steeply can follow the step faster than any given reading interval, so a reading interval rules out only shares less steep than it can resolve."

### P7 (material; B's first test). "Rests alone cannot" contradicts B item 2.

> "rests alone cannot, because C-076 shows a store-only share can come as close to a fixed capacity as one likes."

B item 2 itself says a rest curve exactly flat with something taken in is outside every store-only law. So rests can separate in exact terms. A rest curve that falls can too: B1 allows one (a doorway whose capacity shrinks under crowds, kept = min(I, c(s)·g(I)) with g falling, rests where k·c(s)·g(I) = λ·s, lower at higher rates), and C-076 item 2 rules it out for store-only shares. What C-076 shows is narrower: on a record of rests measured to any finite precision, the capacity member cannot be told from a store-only member (by item 3's band bound, a thin climb keeps every rest above the threshold rate within λ·w/k of the capacity, at any finite set of rates).

Wording I would accept: "...rests alone cannot tell B1's capacity member from the store-only laws on any record of finite precision, because C-076 shows a store-only share can come as close to a fixed capacity as one likes. Rests exactly flat with something taken in, or rests that fall, are outside the store-only laws (item 2; C-076 items 2 and 5)."

### P8 (moderate; B, "The gap it addresses"). Two observations are carried past their read depth.

> "in one surface-science case the share captured as the surface fills is flat for slow arrivals and rises for fast ones"

In that case (xenon on platinum, read from an abstract: `LANGMUIR-SOURCE-CHECK.md`) "slow" and "fast" refer to the incoming atoms' energy (6 against 63 kJ/mol), not to how often they arrive. Everywhere else in both proposals "arrivals come faster" means the arrival rate, so the sentence reads as support for B1, the rate. It bears on B2, the kind (and on B item 6, since a captured share rising as the layer fills is a share sent back that *falls* with the store). Accept: "in one surface-science case (read at abstract depth) the share captured as the surface fills is nearly flat for atoms arriving with little energy and rises for atoms arriving with much (a property of each arrival, so a case for B2, not for the rate)".

> "Two things in the hand-over do not fit that shape: in the encyclopedia pilot how often an arrival was sent back varied about tenfold with who brought it, before anything about the place was asked"

"Before anything about the place was asked" means the place was not held fixed. A tenfold spread by who arrives is then compatible with a store-only share, if different kinds of editor arrive at places with different stores. The observation does not show a misfit; it shows the question is open. Accept: "Two things in the hand-over raise the question: ... before anything about the place was asked, so whether it is a property of the arrival or of where each kind arrives is not known".

### P9 (moderate; B, "What it touches", the soil bullet).

> "B1 with a capacity is close to how ordinary soil physics describes ponded infiltration, which the rain test's plan named as its null expectation. Stating it as an encoding is not a claim that the theory's surface is soil."

Three problems. The soil-physics likeness is unsourced: no soil source was opened for this proposal, and C-076 opened none either. "Null expectation" is not the plan's word; the plan says "A fixed capacity (ordinary soil physics) predicts no rise". And next to the gap paragraph ("a share that depends on the store alone can never give a fixed capacity"), the bullet reads as: B1 is what the rain plots do. That is the reading M7 ruled out, and it brings an application into a proposal for the theory's records. The disclaimer does not undo the suggestion. Accept: delete the bullet. If the owner should be told of the likeness, a neutral form is: "The rain test's plan names a fixed capacity as what ordinary soil physics predicts ('A fixed capacity (ordinary soil physics) predicts no rise'). Nothing here is offered as an account of that test, and no record names soil as an application."

### P10 (moderate; A's first test). The theorem and its reach need naming, and the sign is not A's alone.

> "a count of arrivals kept that falls as the rate rises counts against every store law of C-045 and C-076 and is what this encoding predicts for positive β."

The theorem is C-076 item 2 (`takenIn_mono`): r never falling, values between 0 and 1, k and λ positive, rests only. It needs no continuity, but it does need the readings to be rests of one unchanged patch (same k, λ, r) under a light the patch does not change. It does not cover C-045 item 3's softening laws: there, only stable rests rise with the rate, and that is not proved in Lean. A falling count is also allowed by B1 (P7) and by a mix that changes with the rate (B2). So it is not a sign of A in particular, and A only allows it ("predicts" is too strong; under A it falls only if r climbs fast enough).

Wording I would accept: "...a count of arrivals kept at rest, at one unchanged patch under arrival rates the patch does not change, that falls as the rate rises counts against every member of C-045 item 2's family (C-076 item 2). This encoding allows it for positive β (item 3), and so do some members of proposal B. A count that never falls is compatible with all of them."

### P11 (moderate; A's second test). "Held fixed" needs the whole kept history, and β is estimated, not measured.

> "whether the later share sent back depends on earlier sent-back arrivals at all, once earlier kept arrivals are held fixed. ... here that prediction is exactly β = 0, and β is the measured weight of a sent-back arrival against a kept one."

The hand-over's own check corrected this prediction (`SURFACE-TEST-SIGNS.md`, "Corrections after an independent check"): "kept, not bounced" holds exactly only if the whole history of kept work is counted, with the law's own weighting. With a short window, the earlier sent-back arrivals stand in for the unseen store, and a β = 0 law then shows a positive effect of sent-back work (0.08 to 0.13 in that checker's runs). Item 6 likewise needs patches that "started alike". As worded, a β = 0 world fails this test. And β is a weight in the encoding that such a record could estimate once k, λ, r and the mapping are fixed; nothing has measured it.

Wording I would accept: "...once the whole earlier history of kept arrivals, weighted by the store's own decay, is held fixed, from a start at which the stores are known to be alike (a short window of kept arrivals is not enough: the hand-over's check shows a β = 0 law then appears to depend on sent-back arrivals). The measurement session derived 'kept, not bounced' ...; here that prediction, in its corrected form, is exactly β = 0, and β is the weight of a sent-back arrival against a kept one that such a record could estimate under this encoding."

### P12 (moderate; B item 2). Conditions on c, and the citation of C-076 item 5.

> "a rise of exactly nothing with something taken in, which C-076 item 5 rules out for every share that depends on the store alone."

The mathematics is true with conditions. With kept = min(I, c(s)): a rest above capacity exists if c is continuous with k·c(0) > 0 (and then k·c(s) − λ·s changes sign, since c never rises); it is unique because k·c(s) − λ·s is strictly falling; it is the level s_c where k·c(s_c) = λ·s_c, independent of the rate; and the overall rest is min(k·I/λ, s_c). "Above capacity" means above λ·s_c/k (40 in the log), not above c(0) (60). As r(s, I) = max(0, 1 − c(s)/I) the member has a share never falling in s, and above 1 where c is negative (harmless at rest). On the citation: C-076 item 5 proves this only for shares that never fall and lie between none and all. For every share that depends on the store alone, monotone or not, it follows from C-076 item 1 alone: equal intake at rest means the same rest level s, and s can be a rest at two rates only if r(s) = 1, where nothing is taken in. So the sentence is true but cites more than item 5 proves. Accept: "...a rise of exactly nothing with something taken in. No share that depends on the store alone gives that: at rest the intake fixes the level (C-076 item 1), and one level rests at two rates only if it sends everything back (for never-falling shares this is C-076 item 5)." And in item 2: "With c continuous, never rising, and positive at an empty store, ... at every arrival rate above λ·s_c/k, where k·c(s_c) = λ·s_c ...".

### P13 (minor; B item 3, and "It gives no account of the same-rate gap").

> "If r(s, I) never falls as the store grows, each arrival rate still has one rest."

Never falling gives *at most* one rest (`storeRate_strictAnti`, no continuity); *one* needs r continuous in s with values between 0 and 1 (`storeRest_exists`). Accept: "If r(s, I) never falls as the store grows, each arrival rate has at most one rest, and exactly one if r is continuous in the store with values between none and all."

> "It gives no account of the same-rate gap (item 3 says so)."

True of B1, false of B2: under B2 two different mixes at one total rate have different pooled shares and in general different rests (item 4). Accept: "Under B1 two rests at one arrival rate are still impossible (item 3). Under B2 two mixes at one total rate have different rests in general; that is a property of the encoding, and nothing here says any record's mix changed."

### P14 (minor; B item 6). The condition is necessary only, and needs more than the item states.

> "C-045 item 3's condition for a second rest is a condition on the pooled share, so it can hold for one mix and fail for another at the same total rate: the same place forgets under one kind of arrival and can remember under another."

Right in substance, with conditions: at a fixed mix the law is C-045's with the pooled share, so `second_rest_needs_softening` applies to it (shares differentiable everywhere). The condition k·I·sup(−r̄′) > λ is necessary for a second rest, not sufficient ("can remember" is the right modal). It holds for some mix and fails for another only if the softening kind is steep enough, k·I·sup(−r₁′) > λ, with another kind that does not soften. "Forgets" when it fails: uniqueness is `rest_unique_of_mild_softening` (strict inequality everywhere), but convergence of every run is not in C-045's Lean when the pooled share is not monotone (`store_globally_attracting` assumes it is). It follows by the one-variable argument, which is standard and unproved here. The mix must also be held fixed in time. Accept: add "(differentiable shares, a mix held fixed in time; the condition is necessary, so one mix can satisfy it and another not when the softening kind alone would satisfy it; that a place with one rest forgets is proved in C-045 only for a never-falling share)".

### P15 (minor; B2's encoding and item 4). One uptake constant is an assumption.

The pooled share has weights Iᵢ/Σ Iᵢ only because the encoding gives every kind the same k (a kept arrival of any kind adds the same to the store). With kinds of different uptake kᵢ the law is still of C-045's form, but with weights kᵢ·Iᵢ and an effective uptake, and "the mix" then means those weights. Say it in "What it does not say": "It takes every kind to add the same to the store when kept (one uptake constant); kinds with their own uptake would weight the pooled share by uptake times rate."

### P16 (minor; A items 5 and 6). Conditions.

- Item 5, "Under arrivals that are all sent back, the store moves toward k·β·I/λ": true while the share is everything at every level the run passes through (r ≡ 1, or a start above s1 with k·β·I/λ ≥ s1). If the store falls below s1 on the way, arrivals stop being all sent back. Accept: "...under a share that sends back every arrival at every level the store passes through, the store moves toward k·β·I/λ".
- Item 6: true if "kept the same arrivals at the same times" means the same rate of kept arrivals as a function of time, the patches share k and λ, and "started alike" means the same store. With β = 0 the law is then a linear equation driven by kept arrivals alone. With β > 0 the store is the start decayed plus k times the decay-weighted sum of kept arrivals plus β times the sent-back ones. "In the fixed ratio 1 to β" is exact in that sense: weights on the two flows under one decay kernel. Two patches under the *same* share that keep the same arrivals at the same times also send back the same, except while r = 1. So the "whatever else was sent back" clause has content across patches with different shares, or over stretches where everything is sent back. Accept: add "(same uptake and leak, the same store at the start, the same rate of kept arrivals at every moment)".

### P17 (minor; numerics). What the checks test, and two printed sentences.

The script tests: that each computed level is an exact rest (the assertions on lines 25 and 46); that at β = 1/10 and 1/4 every arrival is sent back from the stated rate and the store doubles with the rate (line 33 and 34 asserts); and that at β = 0 arrivals kept never fall, on rates 1 to 1996 in steps of 7 (sampled, not proved). It does not test: A items 1, 2, 4, 5, 6; that A's curve has a single peak (it is printed for one ramp only, and P1 shows it is not general); B items 1, 3, 4, 6; that B2's pairs are rests (probe 4 shows they can be); or the jump claim (computed at a fixed store, not along a run). Two printed sentences are imprecise: line 37 cites C-076 item 5 "for a share that depends on the store alone" (see P12: add "never falling", or cite item 1), and line 38 "a share r(s) cannot jump" needs "continuous" (P6). The "Exact case" paragraphs in `PROPOSALS.md` should say these are worked examples of the items, not checks of them.

### P18 (minor; "If either is opened as a record"). The forecast overpromises.

> "Proposal A's items 1 to 5 and proposal B's items 1 to 5 are elementary given C-045 and C-076 and would likely be one module each"

A's item 3 as worded is false (P1), and A's item 4 needs a stated sense of "limit" before it can be proved (P2). B item 1 needs a run and the continuity of the share along it, which C-045's Lean takes as given; B item 2 needs an intermediate-value argument for c. The substitution items (A 1, 2, 4's first sentence, 5; B 3, 4, 5) are elementary. Accept: "Once corrected, most of A's and B's items reduce to C-045 and C-076 by substitution; A's items 3 and 4, B's items 1 and 2, and both items 6 need their statements fixed first. How many modules is the theorist's estimate to make." The "Standing" line "Not yet independently reviewed" should be updated to point to this file.

## Overlap with records on file (check 6)

Neither proposal is a special case of C-049, C-052, C-061 or C-070. C-061 and C-070 are about how a store or a reply *counts* what reaches a patch: density against total, and heard in full against per unit of surface against shared out. A's β is about what a *sent-back* arrival leaves, which none of them has. C-052 item 6's ledger books each store "in the units of what was taken in", which under A would have to include β·r·I; that is worth one line in A's "What it touches". C-049 and C-052 make the light depend on the store; B1 makes the share depend on the light. They are different routes, but in a loop both are present, and B's jump test then needs an exogenous step (P6, point 3). A simpler statement of A item 1: "A is C-045 item 2 with every share multiplied by 1 − β." A cut against A the owner should see: under A the count-based tests on file (C-040's design, the hand-over's "kept, not bounced") measure r, while the store is driven by (1 − β)·r. So a count test can confirm hardening in counts while saying nothing about β, and β is identifiable only from the history test in P11, which needs a known starting store.

## What I did not check

The Lean build (no Lean changed; statements read only). The held hand-over's scout files and `SCOUT2-VERIFY.md`, the xenon abstract itself (the reading in P8 is from `LANGMUIR-SOURCE-CHECK.md`), and any soil-physics source. The encyclopedia pilot's counts. Whether C-045 item 3's softening laws have rest curves that rise along stable branches in general (argued in P10, not proved). The probes are floating-point bisection and Euler integration, not exact; they serve as counterexamples and illustrations, and the counterexample in probe 1 can be checked by hand on its flat stretch (rest at 0.55·I, kept 0.5·I). The tracker issue itself (I do not read or write the tracker).

STATUS: tracker #201 reviewed at `00bbca02`; Proposal A pass with changes, Proposal B pass with changes (18 findings, P1 to P18).

## Recheck of P1 to P18 (tracker #211, tracker #201)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; I wrote none of the fixes. Reviewed at commit `7c7d7fef` (equal to `main`). The changes are in `529d214f`, and `7395847a` added the "Where each stands" paragraph. tracker #211. `PROPOSALS.md` line 5 says "The corrections have not been rechecked". As the review asked, this is a diff check against my accepted wordings (`git diff 00bbca02 7c7d7fef` on this folder).

**Verdict: all eighteen closed; nothing open.**
- **P1: closed.** A item 3 (line 37) is my wording verbatim.
- **P2: closed.** A item 4 (line 38) is verbatim.
- **P3: closed, one cross-reference changed.** A item 1 (line 35) and the encoding (line 25) are verbatim. The exception is the closing pointer, "(see items 3 and 4 below)" where I wrote "items 4 and 5". Both pointers lead to the right material: item 3 states the rest at k·β·I/λ, and item 4 the capacity limit. Item 5, which states the store's motion under a share that sends everything back, would complete it. Optional, not counted.
- **P4: closed.** All four replacements are verbatim: line 17 twice (the C-040 sentence and "one encoding … with one number added"), line 28 with item 2's heading (line 36), and line 52.
- **P5: closed.** The rain sentence is gone. Line 55 keeps only the first sentence.
- **P6: closed.** Item 1's last sentence (line 77) and the B1 test (line 88) are verbatim. The test also adds the third point: where places answer, the rate is not stepped from outside.
- **P7: closed.** Line 89 is verbatim.
- **P8: closed.** Both replacements are in line 63, verbatim.
- **P9: closed.** The soil bullet is replaced by my neutral form (line 98).
- **P10: closed.** Line 46 is verbatim.
- **P11: closed.** Line 47 is verbatim.
- **P12: closed.** Item 2 (line 78) carries both accepted sentences.
- **P13: closed.** Item 3 (line 79) and the same-rate bullet (line 97) are verbatim.
- **P14: closed.** Item 6 (line 82) carries the parenthesis verbatim.
- **P15: closed.** The sentence is in "What it does not say" (line 96) and in B2's encoding (line 73).
- **P16: closed.** Items 5 and 6 (lines 39 and 40) carry the conditions.
- **P17: closed.**
  - Line 9 now says the numerics are "examples of the items, not checks of them" and lists what the script tests. Lines 42 and 84 say "Worked example(s)".
  - The script's two printed sentences now cite "C-076 item 1; for never-falling shares, C-076 item 5" and say "a continuous share r(s) cannot jump".
  - I reran `numerics/hooks_check.py` (`python -I -B`): exit 0, and its output is byte-identical to `hooks_check.log`.
  - Remnant, not counted: the script's comment on line 30 still says "rises, then falls". That is true of the ramp it runs, but not in general (P1).
- **P18: closed.** Line 104 is verbatim, and the Standing line names this review.

**Bookkeeping, not a finding.** `PROPOSALS.md` line 5's "The corrections have not been rechecked" is stale with this recheck.

**Outside scope, noted.** The onboarding brief (`records/runs/20261113-head-onboarding/BRIEF.md` line 23) summarises Proposal A as "the number of arrivals kept at rest can fall as arrivals come faster, which no store law on file allows". P10's correction narrows that claim: C-076 item 2 covers C-045 item 2's family at rest, not C-045 item 3's softening laws, and some members of proposal B allow a fall. "which no member of C-045 item 2's family allows (C-076 item 2)" would be exact. The head's uncommitted note at the top of that brief marks the brief as dated; it does not touch this sentence.

**What I did not check.** No Lean (none changed). The probes of my first review were not rerun. No source.

```
644033907c856741496bc5f33ec962c91b8c638e2a9cecaa696c2ad7688c3e81  records/runs/20261113-surface-store-hooks/PROPOSALS.md
22cd29bc5c05e9fd707cf914e4684a54754da63b8845af7d8083cfd5a7cff65d  records/runs/20261113-surface-store-hooks/numerics/hooks_check.py
3fa39d2da82699bbc6245e38fa08ddbf5dd2d020665e950c53a0971072fe8eb7  records/runs/20261113-surface-store-hooks/numerics/hooks_check.log
```

RECHECK: 0 open
