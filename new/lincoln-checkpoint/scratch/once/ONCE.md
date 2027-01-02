# Is "each pair once" forced? A test of step 85

Agent-written, Dec 28, 2026. Not audited. **Corrected the same day.** The first version ended: "Until the spec does, the default of F11 stands." That missed what decision 2 says.

**Verdict now.**
- **The register alone does not force it** (points 1 to 7 below). F11's default is by name.
- **Decision 2 sets it.** The reading that was adopted is recorded as: "an item is a derivation; a trace is a new item with an old meaning", with the limit "two items with one profile differ only by derivation" (`NEW-RESULTS.md`, branch charming-lamport, lines 953 and 997). So two items with one derivation cannot both be there. A repeat is one more event in the trace, and no new item.

**What I checked against it**
- *Was the definition there when the decision was made?* Yes. Both lines were committed on Dec 24 at 22:21:09 UTC, and "Adopt reading I" at 22:23:08. The recorded words of the decision are only "Adopt reading I"; the definition is that session's text. The question of repeats was not put.
- *Does that session's Lean model agree?* Yes. `PairLaw.lean` has `trace : I -> I -> I`: one item for each ordered pair.
- *Is the second [u, v] the same derivation if "A derivation is a sequence" (F13 line 21)?* Yes, inside one run. It needs the same two items u and v, so the same lines in the same order. (F13 line 21 itself does not show this. It says that one DAG has several orders.)
- *"A performed trace is a new item" is then true only the first time.* If it must hold for every act, no pair may ever repeat (`once_iff_no_twins`). Both ways the items are the same. Only the trace differs.

**What changes.** `SEQUENTIAL-TRACES.md` (deep pass) says that 52 of 202 starts "never stop", by copies. Under decision 2 those copies are not items. My own code gives the same 136, 14 and 52, and then: 39 of the 52 make one new item, 13 make two, and after that one act repeats for ever and makes nothing. [Checked: `seq.py`, all starts up to 6 items]
"Each pair once" is no longer an extra premise of `balance` and `signed_balance`: it follows from decision 2.

## Why the register alone does not force it
1. **The two premises are one.** Let every act add an entry, also a repeat. Then the record holds no derivation twice exactly when no ordered pair acted twice. [Lean, any size: `Twice.lean`, `once_iff_no_twins`]
2. **The register names this choice, and its default is the other side.** F11 line 31: "Canonical identity of shared nodes is by name, not by structural equality, unless the spec chooses hash-consing; must be fixed for identical traces." Step 85 is hash-consing. It does not cite this line. A search of the language folder found no place that chooses hash-consing. F11 and F13 have the same standing: `text.md` is "the author's text verbatim" (spec `README.md`).
3. **F13 line 21 is quoted in part.** In full: "A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order." A sequence can hold one line twice.
4. **"Same construction" (F14) says that two terms are equal. It does not say how many entries hold that term.** [Lean: `two_entries_one_term`]
5. **`Once.lean` puts the answer in the definition.** `act` adds [u, v] only "if" it is not there. Without that "if", the item type and `same_term` stay as they are, and [x, y] performed twice gives two entries. [Lean: `OnceWithoutTheIf.lean`, `copy`; the other two proofs then fail, as they should]
6. **A copy needs no added distinction.** F20's trace is ordered, so the place of an act is already there. Names are in the register too (F11). And the start needs them: two start items x and x differ only by name, also in `Once.lean` (`start (i : Nat)`).
7. **Later documents keep the two apart.** `obl-complete-edition/Decisions.md`, 01: "Keep term and occurrence identity separate." `obl-settlement-20261220/Settlement.md` line 41: "Two uses of one term can share an evaluated value but remain two occurrences." `obl-implementation-edition/Blueprint.md` line 784: "An independent repetition receives a new occurrence even if the source bytes match." They are guidance, not register, and they do not say which of the two an "item" is.

## What speaks for step 85
If an item is its derivation, the law does not need to know what has been done. It can perform a pair again and nothing changes. That fits decision 4 well. It is a good reason to choose it, not a proof that it is forced.

## What does not need the choice
- **Signed amounts.** If every pair acted as often one way as the other way, any number of times and in any order, the signed amounts are the start's. [Lean, any size, repeats allowed: `signed_with_repeats`]
- **One pair flips for ever** in both cases, with other numbers: (x+y) : x goes 2.382, 0.420, ... if each pair acts once, and 1.195, 0.837, ... if a repeat counts. [Checked, 9 rounds]
- **Shares even out** with 10 joined meanings in both cases. [Checked, two starts, 14 rounds]

**What does need it:** the plain counts (12 against 14 after two rounds), "what is waiting", and present + waiting = start.

**So.** Not forced by the register; set by decision 2.
