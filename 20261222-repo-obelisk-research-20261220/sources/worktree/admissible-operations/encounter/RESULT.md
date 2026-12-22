# Where does an encounter end?

[Interactive reconstruction](index.html) · [Lean proofs](Probe.lean) · [Kernel log](check.log) · [Native verification](verify.log)

**Given an encounter, otherness defines a precise region of relational information.** In the completed binary model there is a unique proper region containing a given positive pair that is closed under all recoverable profiles and unchanged by relabelings fixing the pair. The unmarked table selects no particular region. No physical rule excluding contact across the resulting boundary follows.

This study distinguishes a region of charge profiles from a list of currently occupied slots. We call its division into inside and outside an encounter boundary. It is relative to a specified comparison universe. It need not be a wall, a population of simultaneous actors, a spatial surface or a dynamically preserved object.

## What the record forces

Let the input be any test charge v. The record supplied by participants S is the list of their binary comparisons with v. The target for a candidate z is the answer that z would give to v. Define H(S) to consist of precisely those z whose answers can be recovered for every test. There is no exchange law in this definition.

By [Obelisk.recovery_iff_constant_on_fibres applied to the record](Probe.lean#L18), z belongs exactly when it cannot separate any two tests indistinguishable to S. This works for any binary table. H contains S, applying it twice changes nothing, and it is the largest enlargement that adds no new distinctions. If z lies outside, a colliding test pair certifies why. A single answer from z itself repairs this particular binary target. The word "largest" refers to preserving the input record. Equivalently H is the smallest closed set containing S, by monotonicity of the same criterion.

Three tests agree under increasing assumptions.

1. Recover z's answers from those of S.
2. Require z to be silent to every test jointly silent to S. Symmetry and closure of the test rows under XOR suffice for equivalence. The formal zero is allowed.
3. Require every comparison-preserving involution fixing each member of S to fix z. Add a false diagonal and separation of profiles. The proof constructs the required permutations from the table.

See [hullPolar and hullFixed](Probe.lean#L42). A neutral operation produces no witness to a comparison jointly silent to its two inputs. Consequently, arbitrary compositions from members stay inside H, as proved in stays using the preceding neutralQuiet lemma. Membership does not imply that an actual write can produce every member.

### What is unique

[uniqueProper](Probe.lean#L268) starts with a positive pair a,x. Suppose U contains the pair, includes every charge recoverable from U, remains invariant under every comparison-preserving involution fixing a and x, and leaves out at least one charge. Then U = H({a,x}). If the hull fills the universe there is no proper solution. The proof uses the completed, separated, symmetric, false-diagonal assumptions. It does not assume a physical action by any of the mathematical permutations.

The key step is to suppose U contains an extra z while missing y. A probe silent to U sees y. Another probe silent to the pair sees z. Projecting and combining probes produces a relabeling fixing the pair that moves z to a charge visible to the first probe. That contradicts invariance. On the other hand, [unmarked](Probe.lean#L437) proves that every invariant set containing any active charge contains all active charges when no encounter is specified.

The four-bit table pairs positions 0 with 1 and 2 with 3 over the binary field. The active region of a positive pair consists of a, x and a XOR x. This is a statement about response profiles before a physical update has been selected. The formal zero is omitted from active counts. The [enumeration](audit.log) checked all 32,768 subsets of the 15 active charges, found 67 closed sets and verified uniqueness on all 120 positive directed pairs. All 720 relabelings were enumerated by images of a paired basis. There are 20 different positive-pair regions. No member of that family is preferred.

## Recovery without participant names

Write x → y for a changed target. Assume the actor a saw x, the output has an active profile different from x, and nothing silent to both inputs newly sees y. For this argument those are premises about one write. [transition](Probe.lean#L140) proves that x and y see each other and H({a,x}) = H({x,y}). The proof permits both copying and XOR.

Take all probes that saw x and no longer see y. A candidate belongs to the encounter exactly when its answers across those probes are unanimous. For the reverse implication, y itself is one such probe. Adding any jointly silent probe to y gives another. Agreement with y therefore implies silence to every jointly silent probe.

Even y can be omitted if three other lost probes have rows that sum to its row. This is the static Room condition, verified for every positive pair of the 15-charge example. [anonymous](Probe.lean#L168) uses only these external losses as its final record. With separated profiles none of these probes is the actor, old target or new target. The decoder needs the comparison table and the identities of all the external lost probes. Calling them anonymous refers to the hidden participants, not hidden probe labels.

For 1 copying onto 2, external losses are 5, 9 and 13. Across all 15 candidates only 1, 2 and 3 see all three or none. With XOR the output is 3 and the corresponding external losses are 7, 11 and 15. The region is identical.

The completeness assumption matters. On a four-vertex path with comparison rows 10,5,2,1 in low-bit-first notation, transition 0 → 1 yields unanimous candidates 0,1,3 while the record hull contains only 0,1. The [finite checks](finite.log) include this negative case.

## What a clockless record costs

All collision and repair claims use **Obelisk.recovery_iff_constant_on_fibres**. See [codeCost](Probe.lean#L506), [flipCost and attain](Probe.lean#L420), and [escapeCost](Probe.lean#L201). At a fixed record, any refinement must separate each pair of different requested targets. An index of the target inside that fibre attains the unrestricted binary bound. Additional probe restrictions are indicated below.

| Known record | Requested answer | Exact supplement |
|---|---|---|
| All external lost probes for a positive write | Original region | Zero bits by unanimity |
| Which of all 15 probes changed, with all directions erased | Original region | Two relative-direction bits |
| Final actor and result under copying, no old target retained | Original region | Two retained bits from the old trial |
| Final actor and result under XOR | Original region | Zero bits |
| Old and new target, both laws allowed | Actor profile | One bit selecting copy or XOR |
| All internal probes in the preceding 1,2,5 experiment | Which of 1 and 5 survived | One separating external comparison, e.g. charge 10 |

For a net change of mask 1 the four regions {1,2,3}, {1,6,7}, {1,10,11} and {1,14,15} have identical changed-contact sets. Compare whether probes 2 and 10 changed together, and whether 2 and 6 changed together. These bits distinguish all four possibilities without naming the earlier orientation. Lean proves the four-way bound and decoder on these representatives. [The complete panels](panels.json) were checked on all 240 directed trials. The contacts must still be compared across the event. The claim does not supply a physical record of the event for free.

## The reduction to the previous interference result

Fix a law, a known actor and the set of all its initially positive targets. Retain only the resulting target's full profile. Ask for the original pair's entire region. With row completion, symmetry, false diagonal, a changed active result, and no new jointly silent witness, [postIff](Probe.lean#L336) proves exact equivalence with the earlier triple condition.

> The original region can be decoded from the surviving pair if and only if the actor cannot block all three of any three silent rivals whose rows XOR to zero.

The actor is fixed across those trials. Blocking is existential across possible targets. The two hypotheses about motion and joint silence confine a response to copying or XOR. The only ambiguous final profile is the copied actor. Under the triple condition, any two copied targets differ by at most the actor's row and determine the same region. Conversely, recoverability makes all copied targets belong to the same region. Every blocked silent rival must see one common copied target, ruling out a dependent triple.

Out of 256 copy/XOR policies for a given actor, 13 recover the region. One never copies, eight copy on exactly one target and four copy on both targets in a single region. Across 15 actors all 3,840 cases agree with the equivalence. [neutralPost](Probe.lean#L456) adds separation, the static Room condition and invariance under all comparison-preserving involutions. Then recovery holds exactly for XOR. Both copying and XOR respect that symmetry. Copying fails the recovery requirement, which remains extra. By the preceding [reentry theorem](../enacted/Probe.lean#L307), internal return is also equivalent to XOR under these joint assumptions. This connects the earlier conditions without using any of them to define H.

## Why the earlier intervention crossed the boundary

In the previous trial, actor 1 and rival 5 both saw 2 and were silent to one another. They gave identical answers to the three participants themselves. Every response recoverable from those participants must therefore give the same answer on 1 and 5. This proof uses neither linearity nor a preferred exchange rule. [crosses](Probe.lean#L188) proves that any successful final write in that copying intervention requires a charge outside the original three-party hull.

For the 15 active charges that original hull is {1,2,3,4,5,6,7}. Exactly 8 through 15 distinguish 1 from 5, including 10. The exact separation into seven internal and eight distinguishing charges was checked for all 360 blocked copying triples. After copying, the survivors determine just {1,4,5}, all mutually silent. Even a grant of every charge in the surviving hull cannot make 5 active internally. The original pair region, the three-party region and the surviving region are three different records.

## Eight positions

For the earlier A = (1,2,4,10,16,32,68,128), the ambient table separates only 64 profiles including zero. Calculations identify equal profiles. Given A, the labelled final comparison table after exactly one successful write determines the pair region for all 68 trials across both rules. There are 59 distinct tables and 13 regions. Keeping only the labelled lost edges gives a worst fibre of three different regions, requiring two auxiliary bits. Keeping only gains gives six, requiring three. [The finite decoder inputs](eight.json) use unrestricted indices within each fibre. These restricted edge observations differ from querying every ambient charge.

The 1→6 and 6→2 regions have original representatives at slots {0,1,6} and {0,2,6}, respectively. Slots 0 and 6 duplicate a profile. In each case the third profile in the region is absent from A. A determined profile need not be a present participant.

## Reproduction

Run in this folder on the supplied machine.

```sh
bash controls.sh >controls.log 2>&1
python3 -B audit.py >audit.log 2>&1
python3 -B finite.py >finite.log 2>&1
bash check.sh >check.log 2>&1
python3 -B verify.py >verify.log 2>&1
bash test-local.sh >browser.log 2>&1
```

[Controls](controls.log) include the preceding studies. [Verification](verify.log) checks 15 native requests against expected hashes and 11 local compiler results. Python constructs the finite records, enumerates cases and checks predicted values. The original engine compiles comparison terms and finite decoders and executes their answers. Lean 4.36.0 checks 32 new theorems in [Probe.lean](Probe.lean) with warnings fatal and no Lake builds. [Browser tests](browser.log) cover the 960 trial and observation combinations. The information boundary is derived under the stated reading. Its compulsory persistence, isolation from outside charges, and an absolute choice of one encounter are not derived.
