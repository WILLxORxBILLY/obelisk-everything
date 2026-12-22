# A witness becomes the sender

[Inspect the seven steps](View.html) · [compiled mask](Shared.obl) · [kernel checks](Relay.lean) · [carry](Carry.lean) · [Core outputs](closed.log)

## What was already there

[Turn 50](../participation-trace/session-book/source/50.txt) asked for a unique interaction which makes its own successor distinguishable. [Turn 54](../participation-trace/session-book/source/54.txt) removed the lost-walk ledger. [Selector](../participation-trace/selector/Probe.lean#L168) supplied the relational rule. [Regrowth](../participation-trace/regrowth/README.md) supplied the reconstruction problem. [Earlier lap study](../missing-29078/Read.md) asked for retention through a return. Here the retained difference must itself participate.

The [ArkenOS transcript](/Users/will/Downloads/arkenos%20.obl.pdf) pp. 47–49 separates profile from trace. Pages 151–153 and 157 ask for internal compilation and enactment. [Volume VIII](/Users/will/Downloads/08-Whole-Computer-Multi-Agent-and-Frontier-Synthesis.pdf) p. 8 directs the reader to Comp14. I checked the underlying [witness theorem](../fundamental-9d56c052/lean/UnifiedDots.lean#L160), [word criterion](../fundamental-9d56c052/lean/UnifiedDots.lean#L288) and [active ends](../fundamental-9d56c052/lean/UnifiedDots.lean#L350). The first presupposes a nonzero square-zero junction and a third operator. The last presupposes two distinct eigenlines. Neither constructs the third operator. The word criterion applies directly below with a single action meaning take the unique enabled step. No identification of a graph vertex with a traceless operator is assumed.

## Same law throughout

A sends to B if adjacent, B touches a degree-one vertex, and exactly one common neighbor has smaller degree than A. The sender toggles B's contacts to all its other neighbors. Use simple undirected graphs. The run advances when the unique permitted move executes. This supplies a law and execution, with no priorities or clock in selection.

Rows A through G are bit masks 8,48,88,101,102,90,60 with A low. Add H touching EFGJ, I touching BCGJ, J touching FHI. The names track positions. The selector treats every ordered pair alike.

|Step|D touches before|Sender to D|Unique lower common neighbor|EG BC DG after encoding, before send|
|---|---|---|---|---|
|0|ACFG|G|C|111|
|1|AEGHI|E|H|001|
|2|ABCEFI|F|B|101|
|3|ACFGHIJ|H|J|011|
|4|ACEHI|I|C|000|
|5|ABEGHIJ|H|J|011|
|6|ABFHI|I|B|000|

Step 6 returns to 3. At 1, G and H both touch E and D. Their degrees are 6 and 5 against E’s 6. H alone qualifies. E removes HD. F restores HD and opens JD. The old seven have returned exactly, yet now H alone can send. H removes JD, extinguishing its own permission. I restores JD. The actual selector gives no credit for past participation.

[Census](census.cpp) fixes the old graph, sorts extra attachment masks to cover permutations and tries every internal edge set. Tied masks can repeat isomorphism classes. [Counts](counts) give 128, 16,512 and 2,862,080 enumerated choices with one, two and three additions. Of these 3, 49 and 1,352 preserve the unique prefix G,E,F. Immediate outsider takeovers number 0,0,23. [Independent replay](fold.py) finds 7 where that sender was itself the earlier witness, always for E. Three additions are minimal for this precise prefix and immediate takeover. Two suffice for some delayed takeovers.

## A witness recoverable from relations

For an initial check [bridge.py](bridge.py) deletes the last three positions and retains parity returns U = BBᵀ and V = BCBᵀ over the binary field. B denotes survivor incidence to deleted positions, C their internal adjacency. E, vertex B and F have rows 100,010,101. Thus U has rank three, forcing at least three positions. Its E row, B row and F row XOR E row recover all three columns. A left inverse recovers C from V. [Restore3](Restore3.obl) performs the relevant reads. [Live execution](live.py) compiles H's response to hypothetical attachments with the structural rule and plugs the derived formula into [the actual send](Act3.obl). Python supplies the counterfactuals, binds slots and applies writes.

For any full-column-rank B, equal U at minimum width implies equal column spaces and hence B′ = BQ with QQᵀ = I by a left inverse. Up to width three only permutations work. The sole other odd vector at width three, 111, has no odd orthogonal partner. At width four the identity plus the all-ones matrix works. Even with C zero the two column lists 112,70,32,16 and 118,64,38,22 have identical pair returns and different unique sends G→D and E→G. The parity of joint B,E,F incidences separates them.

In general adding every triple parity fixes the ambiguity up to permutation. The rows span, so preserving the triple form on them preserves it everywhere by multilinearity. The form pairs the coordinatewise product of two vectors with the third under the nondegenerate dot product. Thus Q preserves multiplication. It must permute the minimal nonzero idempotents, exactly the singleton coordinates. Repetitions in a triple already reduce to pair readings. This result depends on full column rank.

## Remove the return tables

[Encoding](odd.py) is a new construction. Choose the cut H,I,J. On departure, each odd-degree departing vertex takes the symmetric difference of its survivor neighbors and the survivor neighborhoods of each departing neighbor. Toggle every pair in that set, using the pre-departure graph throughout. Keep only the seven resulting vertices and their edges. Simply toggling all direct neighborhoods left only 32 labelled outputs across 256 rewires and merged steps 1 and 3 up to relabeling. The new rule separates the seven even up to relabeling. The decoder uses fixed positions.

Hold all edges outside D and AD fixed. Vary the eight other D links freely. Write h,i,j for HD,ID,JD. Outside D the three toggle sets are EG, BCFG, BCE. Their activation bits are h,i,1⊕j. Their respective D memberships are h⊕j,i⊕j,h⊕i⊕j. Therefore the surviving graph has EG=1⊕h, BG=i, BE=j. This also recovers the toggles to undo on D's row, proving injectivity on all 256.

If h=1, H has degree five. Its neighbors E,F,G each have degree six whenever also adjacent to D. J has degree four when adjacent to D. A remains a leaf. Hence H qualifies exactly when hj=1. [Trace.obl](Trace.obl) derives BE ⊕ change(EG,BE). [Certificate](FinalTrace.lean) checks both singleton failures and minimum one change on these inputs. Qualification need not imply global uniqueness outside the run.

H toggles DE,DF,DG,DJ in the original. In the surviving graph H toggles the BCE triangle and D's links to BCEF, additionally toggling D's links to EFG if BG is present. Overlap cancels. This follows by substituting j′=0 for j=1 in the three sets above. [Direct execution](direct.py) checks all 256 against the original operation. It needs no reconstructed H to write. The host supplies the wiring.

## Compile the entire attained orbit

Core selects x=EG, y=BC, z=DG. [Compile](Compile.obl) derives the fourteen varying output flips. [Enact4](Enact4.obl) applies the generated expressions at step 3. The file suffix counts from one. [Shared](Shared.obl) reduces all outputs to one shared product p=xy and XOR. Reading the three affected inputs after those writes gives

    x′ = x ⊕ y ⊕ z ⊕ p
    y′ = 1 ⊕ x ⊕ z ⊕ p
    z′ = 1 ⊕ y ⊕ p

These are exactly the five codes in the table. The same three bits determine the next three. No prior sender, step number or separate trace is read. The product is necessary on those inputs. On z=1 all four x,y pairs occur and the BF flip is xy, which has odd truth-table parity. An affine function has even parity. On this run the existing BF edge itself equals xy, so one additional read eliminates that multiplication. [Search](closed.py) also finds four-input affine implementations directly. Neither constant nor input menu is universal.

|Core target, individual surviving edges available|7 attained|123 unique-move rewires|
|---|---:|---:|
|sender and receiver|3|7|
|flip set|3|7|
|signed changes|4|8|
|current surviving graph|4|8|

[Seven](full7.out.json) · [123](full123.out.json). Costs are fixed, nonadaptive edge probes, with complementary and duplicate columns merged. Signed means absent→present or present→absent in the surviving graph. The existing edge supplies the sign at application. Four probes are needed to report every sign in advance. The three-input compilation is retrospective. The local H rule above survives the larger test.

## Why two interactions take four steps to return

Two configurations receiving identical XOR masks preserve their difference. A periodic sequence of masks translates the state by its net mask each lap. A second lap cancels that translation. For a least mask period m the state period is m or 2m if masks are determined by state, according as the net mask is zero or nonzero. [Lean](Carry.lean) checks the cancellation identities and code recurrence.

Here H then I flips DB, DC, DE, DF in total. The next H sees the same code with those four signs reversed on the underlying links. The sender future has period two, the full graph period four. Three and five agree on every future sender while differing now. For the whole run the five codes are exactly the future-sender classes since different codes already have different senders. This realizes [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) for this observation.

F and I both lead to H. Backward congruence would identify F and I despite different senders. Even the full attained graphs at 2 and 6 merge into 3. No finite autonomous permutation with a fixed readout can reproduce the transient forever, since every such orbit is periodic from the start. On the four-cycle alone reversibility holds.

The witness emerges as a role. The encoding removes the need for its own persistent vertex in enactment. It still assumes a cut, an encoding, port bindings, the contact law and execution. The host learns from examples and compiles the programs. Establishing that the interactions themselves construct that compiler would require an additional result.

## Verification

Run `bash replay.sh` here with the adjacent frozen dependencies present. [Relay](Relay.lean) verifies the concrete graph transitions. [Carry](Carry.lean) covers the reduced dynamics. The compiler, census and encoding have executable checks rather than end-to-end Lean proofs. No scheduler or lake build is used.
