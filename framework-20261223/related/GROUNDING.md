# Grounding audit of my steps

Agent-written, Dec 26, 2026. Billy asked why a "helper" could not be done with the fusion boundary and ports. It could. He then said to go back and change everything that is not grounded in Obelisk. This page says what I changed in my own steps: 62, 64, 66, 68, 70, 72, 74, 76, 78 and 80, with 82 added.

**The test I used** is the register's own (D7): "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption."

---

## 1. Words I had made up

| I wrote | Obelisk already has | Where |
|---|---|---|
| witness | charge plane | F8. "Witness" already means something else: `.obl` word 15, the shared-port test |
| helper, helper's table | port, and its record | `.obl` word 02; step 9 |
| "ask it together with a helper" | the boundary form at a shared port, a multiple of [q, w]² | `SharedPorts.lean`, `cross_shared` |
| a word that acts; a word that can be read | charged; uncharged | step 23 |
| fact, held fact | a member of a set of uncharged profiles that are all silent to each other. I call that a *silent set*. It is a construction, and it is defined in step 66 | F2, F18 |
| tie, couple, hub | an uncharged profile on exactly two planes | F8 |
| world | frame | the chain's own word |
| asker | a second silent set on other planes | F8 |

## 2. Premises I had brought in from physics

| Step | What I had assumed | What happened to it |
|---|---|---|
| 74, 76 | Asking a question removes the readings that are other to it | **Removed.** The register has no such premise. `obl-unified/Read.md` says: "State preparation, compatible access and disturbance each require evidence." What is left is a statement about turns (F18) |
| 74, 76 | Chance, learning, forgetting, knowledge | **Removed.** Only counts of patterns are left |
| 78 | Shares are never negative; they add up; the same record has the same share | **Now proved.** Count a pool against a port by the boundary form, and all three follow |
| 78 | Pooled records can be answers | **Not needed.** A pool is what step 9 already builds |
| 80 | One witness can be started twice, and shares multiply | **Not needed.** Comparing a pool with itself gives the same number, AD − B² |
| 80, unsaved 82 | Helpers with known tables, 2ⁿ − 1 of them | **Removed.** Not in the sources. For more than one pair nothing takes its place yet |
| 64, 66 | Born's rule by Gleason's theorem, Bell's test, Noether's theorem | **Removed** as steps. One line in step 78 names Born's rule as a physics reading |

## 3. What came out better

- **The odds between the forced points** (step 41) are plain counts: add up [q, w]² over the replies of a pool. No premise about chance is used. (Step 78)
- **The cone of step 9** counts how many of the pool's own replies are other to each other. So it is not a condition on records. It cannot fail. (Step 80)
- **(1, 2) is not extra.** Three ports you already have reach every whole-number port, by lines. The words alone cannot. By twos, as in the bare register, the difference disappears. (Step 82)

## 4. What stayed, under your words

The algebra of steps 62 to 76 did not change. Every theorem is about fusion, comparison, charge and turns, and was already proved. Files and theorems have new names, and the explanations are rewritten.

## 5. Still supplied, or only my reading

- That a formulation discloses a trace (step 62). I found no source that admits one.
- How many charge planes the start has (F4, F8, step 56).
- That a pool is counted against a port by the boundary form (step 78). The form is in the sources. Using it as the count is my step.
- The import that lets a line act on ports (step 82). `.obl` keeps it out of its core.
- Steps 78 to 82 are for one pair. I have not done them for more.

## 6. Where the old material is

`not-obelisk/` holds my old reports and the checks for the old steps 78 and 80, with a note at the top. Nothing in the chain rests on them. Step 67 belongs to another session. That session restated it in the register's terms on Dec 27.

The Ellis reports, proofs and `.obl` files were reworded the same way on Dec 27. `ELLIS-grounded.md` says what changed, and the first versions are in `not-obelisk/ellis/`.
