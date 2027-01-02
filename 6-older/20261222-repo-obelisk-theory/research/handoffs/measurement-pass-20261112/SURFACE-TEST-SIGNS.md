# What the store record predicts for a kept-or-undone record: derivation (agent-written, 2026-11-12)

Status: a derivation by a worker session, to be checked independently. It adopts nothing and
changes no record. Authority: Will's "Yes, prepare it" (reply-button label) to "Run the one
real-record test next?", read as approval to prepare, not to fetch.

## The law being used

From `theory/conjectures/C-045-the-interiors-store.md`, item 1, and its proof file
`theory/proofs/lean/Obelisk/InteriorStore.lean` (line 141):

    plainRate κ I λ ρ = κ · (1 − ρ) · I − λ · ρ

In words: a patch's hardness ρ is the share it sends back. Under arrivals at rate I it takes in
the share (1 − ρ). Hardness rises in proportion to what is taken in and is lost at rate λ. The
record proves this only for a steady I (one rest, ρ* = κI/(κI + λ), reached from every start).
Item 2 generalises: a store s with ds/dt = k·(1 − r(s))·I − λ·s, where the share sent back r(s)
never falls as s grows.

## Step 1. Arrivals that vary in time

Let I(t) vary, and write T(t) = (1 − ρ(t))·I(t) for what is taken in at time t. The law is then
dρ/dt = κ·T(t) − λ·ρ, which is linear in ρ once T is treated as given. Its solution is

    ρ(t) = ρ(t₀)·e^(−λ(t − t₀)) + κ · ∫ from t₀ to t of T(s)·e^(−λ(t − s)) ds.

So the hardness now is a weighted sum of work taken in earlier, each piece weighted down by
e^(−λ·age). This step goes beyond what the record proves (it proves the steady case); it is the
same law with I allowed to vary, and needs only that the equation holds at each moment.

## Step 2. What follows for a record where each arrival is kept or undone

Read "taken in" as arrivals that were kept and "sent back" as arrivals that were undone. Then:

- **P1, kept and not bounced.** The chance that a new arrival is sent back equals ρ(t), which
  depends on past *kept* work only. Work that was sent back does not enter T and so does not
  enter ρ. Prediction: holding recent kept work fixed, the amount of recently sent-back work
  does not raise the chance.
- **P2, forgetting.** Kept work of age a carries weight e^(−λa). Prediction: with recent kept
  work held fixed, kept work much older than 1/λ adds nothing.
- **P3, sign.** κ > 0 in the record's law, so more recent kept work means a higher chance of
  being sent back.
- **P4, busier is harder.** At steady arrivals ρ* = κI/(κI + λ) rises with I.

## Step 3. What each rival predicts instead

- **Watching, not hardening.** If people simply watch a spot that has been active, any recent
  activity raises the chance, kept or not. P1 fails: sent-back work matters as much as kept.
- **Memory.** If old kept work still matters with recent kept work held fixed, P2 fails. By the
  record's item 3 that needs the share sent back to fall with the store somewhere; by C-049 it
  can also arise when the places outside answer what comes back.
- **Softening.** If more kept work lowers the chance, P3 fails for this record and item 3's
  branch is the one in play.
- **No dependence.** If neither kept nor sent-back work matters, the store's law has no visible
  effect in this record.

## What the derivation does not give

- The value of λ, or that it is the same from article to article. A common λ is an extra
  assumption of the test, not a consequence of the record.
- What counts as one unit of work. The test must declare it (here: the number of words an
  arrival changed and that stayed changed).
- What "that spot" is. The record speaks of a patch; the test must declare its patch (the
  article, or something finer).
- Anything about arrivals of different kinds. The law treats arrivals as alike. A record with
  vandalism in it has arrivals that are sent back for their own sake, which is why the test
  restricts to arrivals of one kind.
- That ρ is literally a probability for a single arrival. The record's ρ is a share of an
  amount. Reading it as a chance per arrival is the test's mapping.

---

# Corrections after an independent check (same day)

The check is `CHECK-surface-test-signs.md`. It confirmed the law as quoted and that the weighted-sum
form in Step 1 is exact (a numerical run matched it to every printed digit). It found the
predictions worded more strongly than the law allows. Corrected:

- **P1 (kept, not bounced) holds exactly only if the whole history of kept work is counted, with
  the law's own weighting.** With a short window, recent sent-back work stands in for the unseen
  earlier hardness, so the law itself then predicts a small positive effect of sent-back work
  (0.08 to 0.13 in the checker's runs, vanishing with a window of three decay times). The test
  must weight kept work by its age over a long window, not count it in a short one.
- **P3 (sign) can flip.** If "recent activity" is controlled with a short unweighted window, as
  the surface record's wording suggests, the hardening law predicts a negative coefficient on
  kept work (about -0.12 in the checker's run). A careless test would read hardening as
  softening. P3 also needs κ > 0, which the record does not state.
- **P2 (forgetting) cannot fail as I worded it.** Older kept work adds a small amount that
  never reaches zero, and with the decay rate free anything fits. The testable form is that one
  decay rate fits all ages.
- **P4 (busier is harder) is too weak to count.** It holds at rest, needs more than a shared
  decay rate, and predicts the same sign as the rival.
- **Rivals.** The record's item 3 is about a second resting state under a fixed light, so
  "P2 fails, therefore softening" was wrong. "Watching" should be cited in the surface record's
  own words: "recent activity alone".
- **P1 and P2 hold for softening too.** Only P3 tests hardening against softening.

Consequences of the law that I missed, each checkable in a kept-or-undone record:

- **No baseline.** Under the law as written the chance of being sent back falls to zero after a
  long time with no kept work. Any steady baseline rate of undoing contradicts the law taken
  literally. Reading the law as "baseline plus store" is the test's addition.
- **Straight, with no flattening.** The chance is exactly proportional to weighted kept work.
- **At rest the kept rate has a ceiling** (decay rate over uptake rate) however fast arrivals come.
- **One patch.** If a "spot" spans several patches, arrivals drifting toward harder ones mimic
  hardening. The spot must be one patch.
