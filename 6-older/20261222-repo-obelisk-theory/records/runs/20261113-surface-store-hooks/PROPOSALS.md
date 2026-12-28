# Two draft proposals for candidate records (tracker #201)

Agent-written 2026-11-13 (UTC) by the Claude Code session `e13cf057`, on Will's pasted direction (ledger `dec-20261113-measurement-proposals-go-ahead-pasted`; a paste, recorded as a paste): after the hand-over's notes and the Lean question landed, draft candidate record proposals for (a) a sent-back arrival that still leaves a fraction of its energy, or wear, in the store, bridging the surface statement in energy (W-095) with tests that count arrivals; and (b) a share sent back that depends jointly on the store and on the arrival's rate or kind.

**Standing.** These are proposals: documents that say what a record would state and how it could be told from what is on file. No record is opened, nothing is proved in Lean, nothing is adopted. Each is an encoding stated for what it would predict. Neither is a law put forward for choice, and neither says how the surface answers. Nothing here gives a meaning to anything Will is holding, and nothing is read as activation. Opening either as a record is a separate step on his word. **Revised after independent review** (`review.md` in this folder: both pass with changes, findings P1 to P18). The first draft (commit `00bbca02`) had three statements that were false as worded (A items 1, 3 and 4) and several sentences that leaned on one answer to a question that is Will's; they are corrected below in the reviewer's accepted wording. The corrections have not been rechecked.

**Where each stands (added 2026-11-13, on Will's pasted direction, ledger `dec-20261113-open-arrival-share-merge-and-push-pasted`).** Proposal B is being opened as a candidate record under tracker #202 (`records/runs/20261113-arrival-share/`). Proposal A stays here as a held draft: no record, no Lean, until he says otherwise.

**Where they come from.** Two observations in the measurement session's hand-over (held at `research/handoffs/measurement-pass-20261112/`, `HANDOVER.md` section 4; mostly from abstracts, and not adopted): arrivals that are sent back can still change the place; and the sign of the answer can depend on what arrives, not only on the place. This session's intake (tracker #197) said why they matter for the records. Worked examples of the items below, in exact fractions: `numerics/hooks_check.py`, `hooks_check.log`. They are examples of the items, not checks of them: the script tests that each level it prints is a rest, the rate from which every arrival is sent back, and (on sampled rates) that arrivals kept never fall when nothing is left behind; it tests none of the other items.

---

## Proposal A. A sent-back arrival that leaves something behind

### The gap it addresses

Will's sentence in the approved text speaks of energy: "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure" (W-095). C-040 keeps the ledger in amounts, with no unit selected; his sentence speaks of energy. C-045 and C-076 then let the absorbed part feed a store, and the share sent back depend on the store. Every test so far designed against them counts arrivals: an edit kept or undone, rain soaked in or run off. Counting treats an arrival as wholly kept or wholly sent back. Nothing on file says how a count of arrivals relates to the ledger. That is a question about his sentence and is his to answer. This proposal does not answer it. It writes down one encoding in which both are kept at once, with one number added to C-045 item 2's law, so that what each reading would predict is on the table.

### A picture first

A ball thrown at a wall of soft clay. Some balls stick: all they carried goes into the wall. Some bounce: they come back, but slower, and leave a dent. Count balls and the wall "sent back" the bouncer. Count what the balls carried and the wall kept part of it. A wall that bounces every ball is, by the count of balls, taking in nothing; counted by what the balls carried, it is still being worked on by every throw.

### The encoding

A patch with a store s, an arrival rate I, a share r(s) of arrivals sent back, continuous, between none and all, never falling as the store grows (as in C-045 item 2), and one new number β between 0 and 1: the fraction of what a sent-back arrival carried that stays in the patch. Every arrival carries the same amount.

- Arrivals kept, per unit time: (1 − r(s))·I. This is what a counting test sees.
- Taken in, counted by what the arrivals carried: (1 − r(s))·I + β·r(s)·I. Sent back, counted the same way: (1 − β)·r(s)·I. The two add to I.
- The store: ds/dt = k·[(1 − r(s)) + β·r(s)]·I − λs.

With β = 0 this is C-045 item 2's law exactly. Put shortly: A is C-045 item 2 with every share multiplied by 1 − β.

### What would be proved

1. **It is the same family, read by what arrivals carry.** The store's law is C-045 item 2's law with the share (1 − β)·r(s) in place of r(s). That share never falls, lies between nothing and 1 − β, and is continuous when r is, so it is a member of C-045 item 2's family. Every statement of C-045 item 2, and C-076 items 1, 2 and 7, item 3 in its general form, and item 5's first sentence, then hold for what is taken in: one rest at each arrival rate, larger under faster arrivals, and what is taken in at rest never falls as arrivals come faster. C-076 items 4 and 6, item 3's 0-to-1 form and item 5's last two sentences do not carry over as stated (see items 3 and 4 below).
2. **The share of arrivals sent back and the share of what they carried sent back differ by a fixed factor.** The second is (1 − β) times the first, at every store.
3. **Arrivals kept at rest are not monotone in the arrival rate.** If β is positive, the share r is continuous, and it first reaches everything at a positive store s1, then from the arrival rate λ·s1/(k·β) on every arrival is sent back at rest, while the store goes on rising in proportion to the arrival rate (it rests at k·β·I/λ). At every positive rate below that, the number kept at rest is positive. So the number kept at rest is not monotone in the arrival rate: somewhere it falls, and it ends at nothing. It need not rise and fall only once (a share with a flat middle stretch gives two falls). With β = 0 it never falls (C-076 item 2).
4. **What is taken in never falls below β times the arrival rate.** If β is positive, what is taken in at rest is at least β·I. So no member stays near one fixed capacity at every arrival rate: from the rate capacity/β on, it takes in more than the capacity. Between two rates with the higher less than 1/β times the lower, the rise can still be made as small as one likes, as in C-076 item 4.
5. **A patch that keeps nothing still changes.** Under a share that sends back every arrival at every level the store passes through, the store moves toward k·β·I/λ, not toward nothing.
6. **What history a test must count.** With β = 0, two patches with the same uptake and leak, the same store at the start and the same rate of kept arrivals at every moment are equally full, whatever else was sent back from them. With β positive that is false: the store is fed by kept and sent-back arrivals with weights 1 and β.

Worked example (`hooks_check.log`, part a): with the share climbing in a straight line from nothing at store 35 to everything at store 45 and k = λ = 1, the arrivals kept at rest at rates 20, 65, 180, 450 are 20, 39, 42.6, 44 for β = 0, and 20, 36.5, 28.3, 0 for β = 1/10.

### The tests that would tell it apart

- *On a record of rests across arrival rates:* a count of arrivals kept at rest, at one unchanged patch under arrival rates the patch does not change, that falls as the rate rises counts against every member of C-045 item 2's family (C-076 item 2). This encoding allows it for positive β (item 3), and so do some members of proposal B. A count that never falls is compatible with all of them.
- *On a record that separates kept from sent-back arrivals at each place over time:* whether the later share sent back depends on earlier sent-back arrivals at all, once the whole earlier history of kept arrivals, weighted by the store's own decay, is held fixed, from a start at which the stores are known to be alike (a short window of kept arrivals is not enough: the hand-over's check shows a β = 0 law then appears to depend on sent-back arrivals). The measurement session derived "kept, not bounced" as a prediction of the store laws (its `SURFACE-TEST-SIGNS.md`); here that prediction, in its corrected form, is exactly β = 0, and β is the weight of a sent-back arrival against a kept one that such a record could estimate under this encoding.

### What cuts against it, and what it does not say

- Under this encoding the count-based tests on file (C-040's design, the hand-over's "kept, not bounced") measure r, while the store is driven by (1 − β)·r. So a count test can confirm hardening in counts while saying nothing about β. β can be estimated only from the history test above, which needs a known starting store.
- Touches C-040 (the ledger and its test), C-045 items 1 and 2, C-052 item 6 (whose ledger books each store in the units of what was taken in, which here would include β·r·I), and C-076: under this encoding C-076 items 2 and 5 hold for what is taken in counted by what arrivals carried, and hold for counts of arrivals kept only when β = 0. It is not a special case of C-049, C-052, C-061 or C-070: those are about how a store or a reply counts what reaches a patch, and none has anything left by a sent-back arrival.
- It does not say the ledger is to be read in energy, in arrivals, or in both. It does not say β is positive anywhere. It takes every arrival to carry the same amount and β to be one fixed number; a β that varied with the store or with the arrival would be a different encoding.
- One store. Two stores, one fed by what is kept and one by what a sent-back arrival leaves, are outside this proposal.
- Nothing here explains any measured result, and no record names rain, soil or any other system as an application.

---

## Proposal B. A share sent back that depends on the arrival as well as the store

### The gap it addresses

Every store law in C-045 and C-076 makes the share sent back a function of the patch's store alone. Two things in the hand-over raise the question whether that shape is enough: in the encyclopedia pilot how often an arrival was sent back varied about tenfold with who brought it, before anything about the place was asked, so whether it is a property of the arrival or of where each kind arrives is not known; and in one surface-science case (read at abstract depth) the share captured as the surface fills is nearly flat for atoms arriving with little energy and rises for atoms arriving with much (a property of each arrival, so a case for B2, not for the rate). C-076 adds a third: a share that depends on the store alone can never give a fixed capacity, only come as close to one as one likes.

### A picture first

A doorway with a queue behind it. How many get through each minute depends on how full the room is; that is the store. But it may also depend on how fast people arrive (a doorway passes only so many a minute, however empty the room), and on who they are (members walk in, strangers are turned away more often). If the door's answer depends only on the room and changes smoothly with it, then the moment a crowd arrives the share turned away is what it was a moment before, and changes only as the room fills. If it depends on the crowd as well, the share turned away can jump the instant the crowd arrives.

### Two encodings

**B1, the rate.** The share sent back is r(s, I), never falling as the store grows. One member: the patch keeps at most a capacity c(s) per unit time, so that what is kept is the smaller of I and c(s).

**B2, the kind.** Arrivals come in kinds, each with its own rate and its own share sent back r₁(s), r₂(s), …, all answering one store: ds/dt = k·Σ (1 − rᵢ(s))·Iᵢ − λs. Every kind adds the same to the store when kept (one uptake constant).

### What would be proved

1. **The jump (B1).** Under any law in which the share depends on the store alone and is continuous in it, the share sent back does not jump when the arrival rate does: the store is continuous in time. Under B1 it can jump, by r(s, I′) − r(s, I). For one patch under one kind of arrival this separates B1 from every store-only law with a continuous share, and needs no rests.
2. **A fixed capacity is a member (B1).** With c continuous, never rising, and positive at an empty store, and what is kept equal to the smaller of I and c(s), the rate kept at rest is the same at every arrival rate above λ·s_c/k, where k·c(s_c) = λ·s_c: a rise of exactly nothing with something taken in. No share that depends on the store alone gives that: at rest the intake fixes the level (C-076 item 1), and one level rests at two rates only if it sends everything back (for never-falling shares this is C-076 item 5).
3. **Never two rests at one rate (B1).** If r(s, I) never falls as the store grows, each arrival rate has at most one rest, and exactly one if r is continuous in the store with values between none and all.
4. **The mix is the law (B2).** The store's law is C-045 item 2's law for the pooled share, the average of the kinds' shares weighted by their rates. It has at most one rest if every kind's share never falls with the store. The pooled share depends on the mix as well as the store.
5. **Pooled counts can read hardening as softening (B2).** There are two stores and two mixes at which every kind is sent back more at the fuller store and the pooled share is lower. A test that does not hold the kind fixed can get the sign wrong with nothing wrong in its counting.
6. **Memory can depend on what arrives (B2).** If one kind's share falls as the store grows, C-045 item 3's condition for a second rest is a condition on the pooled share, so it can hold for one mix and fail for another at the same total rate (differentiable shares, a mix held fixed in time; the condition is necessary, so one mix can satisfy it and another not when the softening kind alone would satisfy it; that a place with one rest forgets is proved in C-045 only for a never-falling share).

Worked examples (`hooks_check.log`, parts b1 and b2): with capacity 60 − s/2 and k = λ = 1 the rate kept at rest is exactly 40 at every arrival rate from 40 up, and at that store the share sent back is 0.385 at rate 65 and 0.778 at rate 180. With two kinds sent back 0.15 and 0.60 at store 10 and 0.25 and 0.70 at store 20, a mix of 20 to 80 gives a pooled 0.51 and a mix of 90 to 10 gives 0.295.

### The tests that would tell it apart

- *B1 against the store-only laws:* for one patch under one kind of arrival, at the instant the arrival rate is stepped, does the share sent back change at once, or only as the store moves? A pooled reading jumps under store-only laws too whenever the step changes the mix (item 4). And a store-only share that climbs steeply can follow the step faster than any given reading interval, so a reading interval rules out only shares less steep than it can resolve. Where places answer what the patch sends back, the arrival rate is not stepped from outside and the test does not apply as stated.
- *Rests:* rests alone cannot tell B1's capacity member from the store-only laws on any record of finite precision, because C-076 shows a store-only share can come as close to a fixed capacity as one likes. Rests exactly flat with something taken in, or rests that fall, are outside the store-only laws (item 2; C-076 items 2 and 5).
- *B2 against the store-only laws:* at one place and one store, do arrivals of different kinds differ in how often they are sent back. Wherever they do, every count has to be made kind by kind; item 5 says what goes wrong otherwise.

### What it touches, and what it does not say

- Touches C-045 items 2 and 3, C-076 items 1, 5 and 7, C-040's test design (the dated note there already says the kind of arrival should be held fixed), and C-049 and C-052 wherever a patch's share is taken to depend on its store alone. It is not a special case of them: C-049 and C-052 make the light depend on the store; B1 makes the share depend on the light. In a loop both are present.
- It does not say the share does depend on the arrival, in any system. It does not say what a "kind" is; in a record that is the analyst's partition, and the statements hold for any partition.
- It takes every kind to add the same to the store when kept (one uptake constant); kinds with their own uptake would weight the pooled share by uptake times rate.
- Under B1 two rests at one arrival rate are still impossible (item 3). Under B2 two mixes at one total rate have different rests in general; that is a property of the encoding, and nothing here says any record's mix changed.
- The rain test's plan names a fixed capacity as what ordinary soil physics predicts ("A fixed capacity (ordinary soil physics) predicts no rise"). Nothing here is offered as an account of that test, and no record names soil as an application.

---

## If either is opened as a record

Each would need a brief with the statements above made exact, a module outside the core build, and the usual review. Once corrected, most of A's and B's items reduce to C-045 and C-076 by substitution; A's items 3 and 4, B's items 1 and 2, and both items 6 need their statements fixed first. How many modules is the theorist's estimate to make. Neither needs anything from the items Will is holding.

A question that is his and that neither proposal settles: whether the surface's ledger is to be read in energy, in arrivals, or in both.
