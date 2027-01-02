# Note for Will, 2026-10-29 morning (the head, "Obelisk head 2")

You said "Ok. Go." to the four-step pick last night (W-049). Steps 1 to 3 are done on the head branch; nothing is on `main`; nothing is adopted. Where I used my own judgement is listed in section 4. Every record named here was reviewed by the independent reviewer and the review is committed beside it.

## 1. What the first synthetic loop found (tracker #98, #99)

The question was: do the three built drawings of the extra room around the cone (the tent, the drawing by each point's own distance, the slid cone) disagree about anything we could see, at the precisions we can reach, when made-up rules move made-up cells? The run took 80 minutes, every check passed, and an independent recount with separate code reproduced all 1,008 cells and the four headlines exactly. The answer, in the plan's own frozen words, is "The drawings differ observably at this precision", four times: for motion and for reading, at a hundredth of the cone's height and at a tenth.

**Motion.** If cells moved by our made-up rule, pairs of cells would settle about a tenth of the cone's height lower under the slid cone than under the own-distance drawing. That difference is plain at a hundredth and still visible at a tenth, which is roughly a language reader's precision. The reviewer notes, rightly, that this largely follows from the equations: each drawing defines its own rule of motion, so the run measured the size of the difference and how much blur it survives, not whether a difference exists.

**Reading.** Even when the cells move in exactly the same way, the drawings can give opposite answers to "did the region shrink?" from the same records. That happens under random drift, in about a third of stretches between the own-distance drawing and the slid cone. Under our rule and under bounded confidence the drawings agreed on that question in every finished world; they still disagreed, less often, on "which of two worlds (or two stretches) shrank more". The reading headline at a tenth rests entirely on the reversed rule, a known-false control, in worlds where a cell is pushed against the software's height ceiling early; without that rule it would read "not settled". So at a tenth, the honest reading summary is: the drawings differ about motion, and about reading only under a rule we know to be false.

**What this does not mean.** No drawing is selected or favoured; your word is that a test can only ever say "favoured" (W-051), and here none is. Nothing is about real systems; the rules and the mapping are ours. The thin standing blade was not in the run. Of thirty-six predictions written before the run, sixteen were borne out, sixteen failed and four could not be scored; the misses mostly say the drawings part more, and survive more blur, than we predicted.

**What it changes for the programme.** The design asked what precision a real test would need. The answer from this run: at a hundredth the drawings are easily told apart by motion; at a tenth only by motion under a rule like ours, and the reading itself is settled by the choice of drawing under drift rather than by the world. Any real-text test that reads only "did the region shrink?" at a tenth cannot choose a drawing; one that tracks where cells settle might. That is the figure step 4 was waiting for.

## 2. Your answers, recorded in your words

W-050 "The second" (the theory stays silent on motion; the slope rule is our hypothesis under test). W-051 "Favored only". W-052 "Leave it, and I do not know yet". W-053 "Still don't know" (whether the extra room must hold every cell). W-054 "3" (an agent is whatever moves cells toward a target pattern and back when disturbed; not a cell). W-055 "Keep it given from outside" (activation received, never computed from cells). W-056 "I'm still unsure on this" (windows breaking "A in force iff activity" stay bad data). Two questions from the predictions work are parked at your word.

Your agent and activation rulings are carried into the theory text by two change records (TC-026, TC-027; tracker #101, #102, #103), each reviewed twice and applied with every pin refreshed. They add dated notes; none of your approved sentences changed. Four plain-words questions for you are inside them, none blocking: whether "agents may contain smaller agents" still means anything; whether "to some varying degree" in your definition means how active the cells are; whether an agent always moves one fixed group of cells; and whether "identical cells at one activation give the system that activation" is a rule or a picture.

## 3. What waits on you

1. **Merging.** The head branch is 52 commits ahead of `main` (tracker #97 to #103, your seven answers and two correction rows, the loop's protocol, code, outputs and reviews, the two change records applied). Merging lands the text; it adopts nothing. The explorer page (#79) is still on its own branch and still needs you to open it once.
2. **The two parked questions** (what "the surface is an asymptotic limit" means; whether distance from the centre line carries meaning), and the four inside the change records, whenever you like.
3. **Step 4 of the pick** (real text, only in a domain with a computable mapping) now has its precision figure. I will scope it with the protocol designer before bringing it to you; nothing starts without your word.

## 4. Where I used my own judgement (all reversible, marked [head's judgement] in the records)

Ruled on the builder's four open points in the protocol (validation per dynamic; more time for one slow check; a safer budget estimate; the builder's numerical readings accepted); raised the run's budget from two to three hours when the frozen cut ladder would otherwise have dropped the reversed rule or not started; started the run myself rather than through an agent; upheld the reviewer's blocking finding on the scorer; applied the two change records before your word, since they add only dated notes; dropped three trailing approval tags so the claims register keeps the original approvals on those lines; and judged the old study that would have recovered activation from cells moot under your last answer, so its branch is to be dropped unless you say otherwise.

## 5. Not verified

The run's reviewer did not recompute the per-job fidelity checks or rerun our rule under the tent or the slid cone (cost), and found that no check ties a stored gap to its drawing label, so this run's protection is that every input was regenerated from the keys. One known test failure in the package and nineteen known register-test failures predate all of this and are unchanged. The explorer's rendered page has still not been seen by anyone.
