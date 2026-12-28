## What it is

The v6 repository is a set of proofs written for Lean, a program that checks proofs: 12,204 guarded statements [048]. It calls Obelisk "a metric-free model of the boundary between two fields" [X-code-v6-001]. Its main line: four distinctions (is, is not, both, neither) and two exchanges that differ by a sign. From that pair it gets a cone on one side, and on the other the data of a fusion 2-category (a higher algebra of symmetries) [001, 020]. It is a model and a rule book, not a procedure. "Kernel-checked" means the repo's guard list says so; nobody rebuilt it. Ids [NNN] stand for L01-core-v6-NNN.

## When

5 to 15 December 2026 (survey) [058]. THEORY.md dates itself 15 December [X-code-v6-003]. The locked file and the recovery theorem come from v5, 5 December [X-code-older-051, W4-s04-e5].

## What it says

1. **The two exchanges and the sign.** One swaps is and is not; the other swaps both and neither. As relabelings they commute. As operations on number pairs, one order is minus the other [003, 005]. Without the sign the boundary would be a square pyramid, not a round cone [006]. Kernel-checked.
2. **Main theorem**: "the invariants are the signature strata of one remainder" [009]. Take the pair, positivity, and the one state that both exchanges keep. Remove a share of that state; what is left is the remainder. The cone's boundary is where the remainder loses one rank [008, 010]. Kernel-checked, under a stated chart. The geometry is classical; the dictionary is new [017]. Later modules show the chart is forced [012] and derive the region tests without assuming the boundary equation [013].
3. **The 2-category side.** The sign cannot be relabeled away [021]. Joined with the sign of the composite exchange it gives a degree-four class, one datum of a fusion 2-category [022]. Classes kernel-checked; the step to a 2-category is cited: "the 2-category is not built" [023].
4. **The boundary datum.** Sixteen simple objects on the group Q8 x Z/2 (quaternion units and one extra bit). Its twist is not zero, yet vanishes on every commuting set, so no commuting probe sees it [027, 029]. A datum only [025]. The summary theorem takes four cited facts and one conjecture [030, 032]; one cited fact was later proved [031].
5. **Tool one: recovery from a record.** A target can be recovered from a reading exactly when equal readings give equal targets [038, 039]. Kernel-checked.
6. **Tool two: the commutation form.** One yes-or-no form says which pairs of signed words differ by a sign. The largest sets where it is blind are the gapped boundaries [041, 042]. Kernel-checked. The cost set by the blind part is only a target in v6 [043].
7. **Working rules** (written only). "Proved" means on the guard list, with three standard axioms [D-core-000-020]. Outside facts enter as named hypotheses, never as axioms [045]. A refuted route is recorded once, with its witness [046].

## What it takes as given, and what it gets from that

Given: the locked file, which writes the boundary as r = 1 − h [015]. Four distinctions on a projective line with two projective exchanges [004], or two sharp yes-or-no observables that exchange each other's outcomes [007]. Positivity, the kept state and the chart [011]. For the 2-category side: the extra Z/2 factor [028], a chosen map from cone to Q8 [033], cited papers.

Got: the sign, the cone as rank loss, two classes, the hidden twist.

## Links

- **Earlier, v5.** The locked file and the recovery theorem are carried over. Shown [014, X-code-older-051].
- **Earlier, the notebook page.** A cone and a circle of four words. My inference [17-images-00001].
- **Later, the one-law study and v7.** The v7 file UnaryOther goes from "each thing has exactly one other" to the sign, and reaches the cone through v6's FormBoundary. Reported [C-observatory-014-027].
- **Later, the side studies.** Orders of 11 and 17 December tell sessions to state results against the recovery theorem. Shown [12-studies-whole-picture-00149, 04-research-portfolio-01806].
- **Later, Obelisk Core (binary x sign).** Its notes trace its test to v6 modules [W2-L01-e4]. Its product rule for signed words matches v6's [040, R5-rival-043]: my inference.
- **Later, the language.** OPEN.md has a lane from "the Obelisk language note" [055]. The register lists the recovery theorem as prior evidence [R1-register-018].
- **Later, the C76 study** tests the hidden twist [E-studies-035-044].
- **Limits.** An owner's note of 21 December says the cone is derived [C-observatory-013-058]; the locked file still writes it directly [015].
- **The overnight sessions.** No link found in my part.

## What it says the algorithm or the method is

Nothing. "Obelisk algorithm" and "force logic" occur in none of the six documents I searched. "Engine" means the folder of exact check scripts [044, X-code-v6-006]. "Forced" is a tag: no added choice, as opposed to "chosen" [031]. "Kernel engines" is a later dossier's name for the two tools [059].

## Open, corrected or taken back

- **Open, 15 December.** The 2-category itself [049, 024]. Its centre (the SymTFT) and which of its boundaries are the three lines [051, 035]. No theorem joins a sandwich object to a cone object without a declared choice [D-core-000-016, D-core-000-015]. The group is read from the cone, so the cone comes first [026]. So "boundary of a SymTFT sandwich" is framing and vocabulary, not a theorem [052, 053]. Survey, 22 December: not found [060].
- **Nearest proved.** One square class decides the cone's regions and whether a gapped boundary exists; objects only [036, 037]. The Ising line, with two facts from the literature [018, 019].
- **Stated limit.** The scale theorem gives a ray, not a round cone [016].
- **Corrected.** 9 December: locked header reworded [054]. 10 December: a count of three defects withdrawn [D-core-000-038]. 11 December: a false lemma replaced [D-core-000-037]. Six referee rounds narrowed 22 claims [047].

## What the account lacks or has wrong about this part

- It treats v6 mostly as the home of the recovery theorem. There it is a small carried lemma that THEORY.md does not name (my search). Its role as the method comes later, from orders.
- It sets the main line aside as machinery: one sign gives both the cone and the 2-category data.
- It lacks the second tool, the working rules, the open join, and that Core's signed-word rule is already in v6.

## Not read

Lean proof bodies (headers only). WALL.md and most of OPEN.md: searched only. THEORY.md sections 4.2, 4.3, 4.6 to 4.8. Not opened: engine, research, archive, Readings, guard files, tools. Nothing built or run.
