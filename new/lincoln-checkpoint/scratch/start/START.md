# Go or stop? Any moment could be the start

Agent-written, Dec 28, 2026. The Lean is checked here. The readings are not audited. Third version, corrected after an audit (`audit14/AUDIT14.md`). Second version: the framework session showed that premise 5 of the first ("exchange") was too strong for a law that may use the word `perp`. It is replaced by F22's own definition of state.

**The question.** `bit/BIT.md` left one bit for the law on a closed world: go or stop. The audit (`audit13/AUDIT13.md`) showed that "the law does not see how many" was doing the work there, unproved. This note takes both.

## Premises
1. **At every world some other pair may act.** Given the other premises, this and "go" are the same statement (audit 14, Lean). So "go" is not derived from them; what is derived is "all or none". Where the premise can come from:
   - **D7, line 39:** "Selection must be a total function of the agent's record with a fixed, specified tie-break." A2 is "which permitted interaction is enacted". A total selection gives back a permitted pair at every record. So the law must permit one at every record that is reached. After x and y have made x + y, `noCopy` permits nothing, so it has no total selection. [Lean: `own/Total.lean`] D7 imposes this "when they are admitted": it holds once a selection is admitted, and the bare register admits none. Waiting is not an interaction; the Blueprint says "If waiting is allowed, make it explicit" (line 362). **The audit of this (`audit15/AUDIT15.md`) says that it fails as a source:** if "total" means "wherever something is permitted", every law has such a selection; if it means "wherever an other pair is present", it is premise 1 again. So it holds only as an "if".
   - **Decision 1, read at every start.** For it: F2 is a condition on every model, and decision 1 was tested on the full world at N = 4 (`WHY-A-STEP.md` line 23). Against it, from the same file, line 51, just above the decision: "It says nothing about order, repetition, or a next step after now. Continuation stays open." So decision 1 as recorded does not carry it.
2. **Decision 4:** "Present state only". **State is F22's:** "the equivalence class of traces with identical observable futures", with F21's Q_h(t) = view(ht).
3. **The view is what probes read:** which meanings are present. This is put in, not found: with counts as the view, the state is the counts (audit). The futures are taken over all other pairs, before the law is known (F21: until A1 states what is admitted, relative to the free monoid). Not derivations: O13.1, "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace"; This is the least view, not a forced one: `CHAIN.md` step 95 now only ranks it (a law that reads how things were made needs one reading more). Decision 4 as recorded (14o) gives "meanings ... not derivations"; it does not settle how many (`SYMMETRY-PREMISE.md` line 90: "with multiplicities"). An act is named by the meanings of its two items, not by their place in a list.
4. **Names do not matter** (F1; the weaker reading of decision 3).
5. **Decision 2:** an act adds an item and takes nothing away.
P2 is not used. Rounds are not used: "the law" says which pairs may act, and acts come one after another (F20).

## Results
**1. No last permission.** [1, 2] The law cannot tell a world it has reached from the same world as a start. At that start some other pair may act. So in every world it reaches, some other pair may act. [Lean: `no_last_act`] A short step: the content is in premise 1.
**2. `noCopy` breaks decision 1.** At the start x, y, x + y it never does anything. [Lean: `noCopy_frozen`] So do the audit's two laws, at the starts 2, 2, 2 and 0, 1, 2. [Checked: `laws.py`]
**3. The present state is which meanings are present. Nothing more and nothing less.** [2, 3, 5] Two worlds have the same futures exactly when the same meanings are present. Not how many, not how made. [Lean, any size, every world: `state_is_which`]
**4. One law.** [1 to 5] In every world whose meanings are closed and hang together, every other pair may act, both ways round, however many items there are and however they were made. [Lean: `one_law`] The meanings stay the same whatever is done, so this holds at every later moment. [`stays_T`]
**5. The same from F2's least start,** x and y, any number of each. [Lean: `least`] They make x + y, and then 4 holds for ever. Listed for one pair: 4096 laws see only which meanings are present; 4 are nameless; 1 acts at every start.
The premises agree with each other: "every other pair" meets them all. [Lean: `met`]

**So on these premises** the law is "every other pair may act". The gain is "all or none"; "go" is premise 1. Items silent to everything may be present (audit, Lean: `one_law_one_part`). Which goes first stays open (A2, F20). In a run where no pair waits for ever, that does not change what is made (`ByDepth.lean`).

## Where it can be pushed
- **Premise 1's scope.** If decision 1 is about the one world that is, and not about every world F2 admits, "stop" is open again.
- **The view (premise 3).** `perp` asks whether two entries of a list, i < j, answer every kept probe alike. If the law may use it, or may name places in a list (F11), then "two or more" is seen, and "only the rarest pairs act" comes back: nameless, never frozen, and from x and y it repeats one act for ever. [Checked: `laws.py`] With the view above it fails: it gives two answers in one state. D7 calls the language's judgments external: "it judges programs and is not itself a query". F21 puts the view in the formulation, so a formulation may add counts.
- **Open starts** (not closed, not x and y alone): the law never stops, but which pairs may act can still be a choice.

- **A law that sees how things were made** is not covered here. The Pusey session's step 94 covers laws of one form, "unless it is already there", and reaches the same law. A law that reads history in another way can stop (`Formulation.history_stops`).

**Known before:** on the full space, one event gives all (`3-studies/otherness/Otherness-Actuality/Enact.lean`, `dichotomy`); "an added item never stops a pair" is enough for one pair (`Break81.never_stops_is_enough`); no last step without P2, from D7's tie-break, for the law that permits every other pair (`OBL-TIEBREAK.md`). Not found: D7's "total" used against `noCopy`.
