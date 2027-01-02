# What has to survive a return at Γ?

**The linked witness has a precise answer.** On its run the first three sends return all seven original positions to their original graph. Their change survives in D's contacts to H, I and J. H was a witness for E. It becomes the sole sender. The full graph still distinguishes configurations with identical future senders. Enlarging the possible preparations and retaining permission at ties reveals exactly which extra distinction matters.

[Recovery and Systematize](codex://threads/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6) · [Witness study](../witness-29078/Read.md) · [Language crosswalk](../language-crosswalk-29078/Language.md) · [Evidence from this run](verify.log)

![Seven states and all permitted transitions](Futures.svg)

## The source commitments

[D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) requires that equal retained records give equal required answers. [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) distinguishes input, other and paid change. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) supplies the comparison turn. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) gives the crossing under preservation of the composite transformation. Admitting and executing it is a separate question. Under [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md), [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md), what survives a trace h is determined by the required answers to continuations t, Q_h(t)=view(ht). A next action a updates this by Q_ha(t)=Q_h(at). No spatial embedding or global clock enters this construction.

Two separate tests follow. For the linked execution, step when the current permitted pair is unique. For the separate question of which moves remain permitted, query the whole menu and allow each enabled move as a continuation. The latter explores tied alternatives without declaring either one enacted. The contact selector, cut, update, observation and port identities are supplied. The [author register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) distinguishes the candidate dictionary from the author's statements. No claim here makes the graph selector a universal law at Γ.

## Where the earlier reduction failed

The [four-state crossing](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean) and the [dictionary interpreter](../fundamental-9d56c052/rust/src/engine.rs) compute different maps. The former uses (2x−y,x) modulo four. The latter crosses (x,y) to (y+B(x,y)x,x). A no-go result for the former cannot establish a no-go for the latter. A directed two-end line also has a different type from a comparison profile, a word with an explicit phase, or a mechanical state. The results below keep the operators separate.

Let α=B(x,y), β=B(y,z), γ=B(x,z). For an alternating bilinear pairing over the binary field, substitution gives

    L(α,β,γ) = (α,γ,β ⊕ αγ)
    R(α,β,γ) = (γ ⊕ αβ,β,α).

Write words in execution order. For X=LL, Y=RR and d=α⊕β,

    d(XY) ⊕ d(YX) = αβ ⊕ βγ ⊕ γα.

The right side says at least two comparisons are positive. There d(YX)=α⊕γ. Below the threshold, each silent adjacent pair has identity double crossing. If a single adjacent pair is positive, the third member stays silent to that pair's whole span, so the other double crossing remains identity in either order. This establishes the exact test for these two words on a fixed triple. It does not force either word to occur.

[Contacts.obl](Contacts.obl) computes d internally. Comparing the heads of t and Lt gives α. Comparing the heads after L and after RL gives B(T_x y,T_x z)=β. The expressions evaluate on the same mathematical input. No authority to copy a consumed occurrence is inferred. On (a,a,b), B(a,b)=1 and c=a+b, XY gives (a,b,c) and YX gives (b,c,c). A fixed input separates them. Unknown preparation can erase the distinction since both words permute the same orbit. Retaining α⊕γ suffices to decode on active inputs.

The separate loop (LRR)² exchanges a and c on that orbit, fixing b. It preserves every internal pairing, hence every subsequent internal comparison under either braid generator. An available named a distinguishes the loop at the seed. Future classes number 4 internally and 8 with the named probe. On (a,a,0) the corresponding counts are 1 and 3. These are computed with specific views. [Links.lean](Links.lean) connects the internal lists back to the braid expressions and checks the comparison identity. The results do not establish a compulsory phase, a fermion, a boson or a projector normalization.

## The same change in two calculations

The linked run begins with G, E, F sending to D. Each of these actors compares positively to the other two. Applying LLRL to (G,E,F) gives (E+F,E,G+E). In detail, LL gives (E,G+E,F), then R gives (E,F,G+E), since G+E is silent to F. One last L gives the result. All three mutual comparisons return. Comparing the old and new first profiles against each position extracts δ=G+E+F. This is the shortest word returning all three positive comparisons with that first profile in the 16-element orbit [checked here](audit.py).

The three actual turns also give D′=D+δ. The three initial D answers against G,E,F are 1,0,1. G makes E positive, then G and E together leave F positive. In bit order A through J the difference is 0000000111, or mask 896 with A low. D's row goes from 101 to 997 in decimal. Updating the symmetric column reconstructs the whole graph g3. [Bridge.obl](Bridge.obl) computes both expressions. [Links.lean](Links.lean) takes the mask from the generated certificate and proves that the linked [Relay.lean](Relay.lean) predicate selects H alone. The four crossings are an algebraic derivation of the change. The enacted graph history comprises three sends.

## What force decides

Fix the other nine positions as in g0 and keep AD. Vary D's other eight links. For each of 256 graphs the actual [step3 program](../witness-29078/step3.obl) was re-evaluated with only its 45 edge columns changed, across all 90 ordered pairs. [full.py](full.py) records the [permitted pairs, writes and receipt hashes](all.json). [kernel.py](kernel.py) checks every answer against a separate implementation of the selector. Python binds ports and applies masks. The comparison does not require the Python and Rust implementations to share a selector.

Of 256 inputs, 32 make G,E,F positive at their respective turns, 16 of those change H's permission and only one admits all three sends in that order. The ordered permission prefix leaves 256, 48, 8, 1 inputs. The actual next move being uniquely H is free at the first three stages and forced at the fourth. [Force receipts](native/fibres.json) also give a forced false for H being initially permitted on the six preparations and infeasible for additionally requiring HD initially. These are judgments over a fibre of preparations.

Over all orders, the initial conditions are exactly one of DB,DC, exactly two of DE,DF,DG, and none of DH,DI,DJ. The first and last actors must initially touch D, the middle one must be silent. This follows from the triangle and the previous turns. The rest of the characterization is exhaustive on the fixed graph. Each order has one initial graph, so varying order here also varies preparation. This is not a same-input intervention.

|Order|D before → after, decimal|Unique at every prefix step|First chance for F after the triple|
|---|---|---|---|
|EFG|83 → 979|yes|never|
|EGF|53 → 949|yes|never|
|GEF|101 → 997|yes|never|
|FEG|99 → 995|no|after HIH|
|FGE|51 → 947|no|after HIH|
|GFE|85 → 981|no|after H|

Every row next allows H alone. Calling the three tied histories forced executions would change the linked session's rule. Under that rule the three unambiguous prefixes have identical future senders H,I,H,I,…, while the graph has period four. In particular the original seven visited graphs yield the linked five future-sender classes, including the transient G,E,F. The seven states below answer a different question on the continuations after the triples.

## Deriving the unordered reading

Start with equality of current menus. Refine by the class after each permitted action until stable. On the 18 configurations reachable after the six triples, the successive counts are 4,5,6,7. On the six starting outputs they are 1,2,2,3. Only after computing this partition did the search test all 45 unordered pairs of positions against it. The sole pair whose **count** reproduces the output partition is B,F. CD and DF together also suffice if their identities are retained. This is an exact retrospective result for this graph.

Write b,f,h,j for D's links to B,F,H,J. When h=0 the reachable state has no move. Otherwise use

    k = b + (f XOR (1 XOR j))       ordinary sum, k in {0,1,2}.

At the six outputs j=1, so k is the unordered count b+f. H toggles f and j together, keeping k fixed. I toggles b and j together, complementing both summands. This derives the update from wiring. H and I touch each other silently. A possible F send extinguishes H and lands at a state with no moves here.

|Current record|Permitted sender to D|Next record|
|---|---|---|
|(1,k)|H|(0,k)|
|(0,k)|I|(1,2−k)|
|(0,0)|F as well|no move|
|no move|none|no successor|

These updates prove sufficiency by induction on continuations. The six tests H, I, F, HF, IHF and HIHF give different answer vectors on all seven states, proving necessity. [Machine.lean](Machine.lean) checks the menu for every ordered pair on the 18 graphs, graph update and closure, and the seven distinct signatures. [Receiver.obl](Receiver.obl) represents the unordered bit pair by its XOR and AND. One paid change is necessary and sufficient for those two outputs from the two aligned inputs. This is not a total cost for all wiring.

## Compiling without the three extra positions

Using the linked [survivor encoding](../witness-29078/odd.py), the original EG,BC,DG triple predicts the linked run's writes. On the enlarged permission question, rows 979,995,981 have the identical surviving triple 011 and three distinct futures. For a direct collision, F is allowed after H from 981 and refused after H from 979. The old compilation remains valid on its stated orbit.

[Survivors.obl](Survivors.obl) needs just four surviving edge answers EG, BE, BD and DF. On live states h=1 and i=DI=1. Indeed I must be available when j=0, and when j=1 the H send leaves DI unchanged and enables I. Substituting into the linked encoding gives

    h = 1 XOR EG,    j = BE,
    b = BD XOR (1 XOR BE),    f XOR (1 XOR j) = DF.

Compute k from those last two bits and use the table. No reconstruction of the deleted positions is required to advance this record. The [search](survive.py) exhausts fixed subsets of the 21 surviving edges. Three individual edge probes never suffice on the 18 configurations. Keeping the old three requires two additional probes. Replacing DG and using EG,BE,BD,DF needs four overall. This lower bound concerns nonadaptive individual edge probes.

Out of 256 inputs, 109 satisfy this original-graph record's one-step menu and successor equations. Iteratively removing cases with a successor outside leaves the greatest closed subset of 79 for those equations, including 47 terminal cases. The four-edge implementation works throughout it. The extension domain was selected by testing closure, so this is not a blind prediction. [Obelisk Core](native/quotients.receipt.json) independently returns exactly seven classes on both sets and agrees with the code up to renaming. It receives the finite tables, with permission columns in the observation. A refused edge has an inert placeholder only inside the total-table calculation.

## Compiler boundary and replay

The original [line study](../gamma-force-01a2913b/lines.obl) tested composition and reuse. The earlier answer omitted that the original compiler rejects partial actions in compile. [Lines.obl](Lines.obl) preserves that [failure](refused.log) as a control. With constant observation, AB followed by BC is permitted, the reversed order is refused, and a return to a single endpoint is refused. Keeping only endpoint XOR forgets orientation even though endpoint XOR composes on admitted paths. It cannot decide permission.

The isolated [Rust extension](rust/src/engine.rs) adds the vector of permitted actions to the initial observation before refinement. When both inputs refuse, the placeholder self transitions never split an existing class. When permission differs, the initial observation already separates them. The returned table exposes null on refusal and leaves reversibility unset. [Lean output](Lines.lean) computes permission from composeLineIdx. With all six right attachments there are six classes, with BC alone there are two. Both hardware emitters reject the partial quotient. This changes no shared compiler or frozen repository. It does not introduce arbitrary graph tables as source-language actions.

Run `bash verify.sh` in this folder with the adjacent working studies and cached toolchain present. The script checks the Rust suite, regenerates the data, runs Core with expected receipts, compares the [original and extension outputs](compat.json), certifies five programs and checks both additional Lean files. The four comparison and witness programs use the unchanged compiler. Only Lines needs the extension. The manifest records the source hash, receipt hash and judgment count for each input. Receipt equality is tested for run, not across arbitrary toolchain versions or all execution traces. The checked programs use the existing receipt engine label. The executable paths in env.sh distinguish the two builds. The [figure generator](figure.py) checks the graph edges against receiver.json.

The graph census, code search and 79-case extension are executable checks. Lean verifies the stated finite certificates and the 18-case machine. Several generated certificates use evaluated reading lists. The direct comparisons in the replay and the additional links cover the instances described above. There is no claim of a proof of the entire compiler, self-generation of its host, or compatibility of every Obelisk study.
