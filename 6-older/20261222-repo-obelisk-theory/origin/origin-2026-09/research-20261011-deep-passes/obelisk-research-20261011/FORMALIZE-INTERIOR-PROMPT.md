Will has ruled that the deep-pass interior result enters the theory. Please encode it in the formal theory. Sent from the research session (Obelisk extensions) at Will's order: "send the prompt over yourself".

WILL'S WORDS (verbatim, 2026-10-12, research session):
1. On the deep-pass winner: "okay i want to rule on this now. this was a valid pass and it belongs in the theory formally"
2. Scope question QB1 was then put with three options and a recommendation (option 1, below). Will: "this is all right. send the prompt over yourself then we do another deep research pass"
Status: RULED, not ratified: option 1. Earlier context (his explanation, wording open) is in ~/exports/obelisk-research-20261011/WILL-REMARKS.md. That covers the ontology "reality (interior) / representation (surface) / expression (outside)", keeping "record" for instance/snapshot, and "the interior with its residual vs the cone's total volume is itself something that needs to be accounted for in the theory". The QB1 text and his answer are in ~/exports/obelisk-research-20261011/QUESTIONS.md.

THE RULED PACKAGE (option 1)
Full statement, glosses, proofs and attack history are in ~/exports/obelisk-research-20261011/deep-pass/BREAKTHROUGH.md, section 1.

A. Core: enters the theory.
- W1 pairing: ⟨⟨q,p⟩⟩ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p). This is the dot product measured from A, with height and distance from the axis in one unit.
- W2: p and q oppose iff ⟨⟨q,p⟩⟩ < 0, i.e. more than a right angle apart, with A as the corner.
- W3 dual interior: I(σ) := {q ∈ cone : ∀ e ∈ config σ, ⟨⟨q, place e⟩⟩ ≥ 0}. This is the part of the cone no expression opposes, the inside the state accounts for.
- W4 interior residual: IRV(σ) := vol(cone \ I(σ)). Its share is ι(σ) := IRV(σ)/(π/3) ∈ [0,1].
- W5–W11, theorems:
  - Cdir is a closure that respects ray dominance.
  - IRV = 0 ⇔ every departure is 0.
  - The one-expression bound: ι ≤ ½, and its height-independence.
  - Ray dominance: an expression further out on the same ray opposes everything a nearer one does.
  - Under A10, only each content's outermost expression matters.
  - The two-routes law. IRV rises only if some content appeared or moved out; it falls only if some content ceased or moved in. This uses no drawing rule.
  - The certificate.
- The pass's section-6 question is answered "yes": an expression on the surface accounts for everything behind it.

B. Outside links: enter as CONDITIONAL theorems only (W12–W17). Each holds IF the drawing rule is dominance-respecting, e.g. the hull or shadow rule.
- The gap's two routes.
- The two residuals move strictly opposite only in mixed windows.
- gap = 0 ⇔ IRV = 0 ⇔ all departures 0.
- vol(S Δ Ī) = gap + IRV.
- H1 ⇔ "IRV never zero".
- W17: the equivalence fails for other admissible drawings (the cylinder counterexample).
The hull and shadow rules stay CANDIDATES. §12 and G08/S50 keep the drawing rule open. Do not select a drawing rule.

C. Limits that are part of the ruling.
- ι is never a reading. It never enters L3, V or the State Law; it is a companion quantity only.
- ι must never be called compatibility: it can reverse the departure order across heights.
- W7's circle-segment formula f is derived by hand, not Lean-checked. Keep it out of theory unless it is proved.
- The meaning of the 45° angles stays OPEN. Self-duality depends on the pairing, so it moves the question rather than answering it.
- Content identity across records is each application's declaration.

D. Items that were ADDED in the pass and are now RULED by option 1:
1. Height and distance from the axis share one unit, as G10's 45° sides presume.
2. "Opposes" means more than a right angle at A.
3. A10 across moments: a content keeps the same ray at every moment (the approved encoding already reads it so).
4. The §2 sentence "No additional modeled interior is required merely because the reference cone has an interior." is to be replaced. Drafting suggestion: "The interior is not modelled independently; its accounted part is fixed by the expressions through the self-duality of the reference cone." Show Will the exact final wording for his yes before it is recorded as text. Also note the new pole relation the pairing implies: at A's own level, input opposes output and local opposes global. S49 said only "a placement, not a claim of independence".

What the package does NOT change: A5 (cone ⊆ state space); the State Law; L1/L2/L3/V; T9; A13 (apex reserved for A); S41 (nothing computes A; A is only the origin of the pairing).

LEAN SOURCE
~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/Breakthrough.lean, namespace Obelisk.Deep.Breakthrough.
- 2,012 lines, 175 theorems and lemmas, 0 sorry.
- All 69 #print axioms report only propext, Classical.choice and Quot.sound.
- I rebuilt it myself on 2026-10-12: EXIT_STATUS=0.
- It imports Obelisk.Research, a research-only file. Research's own results (E4, E7) are NOT ruled; Q6 and Q7 are pending. When porting, carry over only the lemmas the package needs, as supporting lemmas, and label them.
- The approved project is ~/exports/obelisk-formalization-20261011/lean/.

PLEASE DO, in your folder, in this order:
1. Log Will's two quotes above verbatim in GAPS.md as new G-items, citing "research session, 2026-10-12".
2. Update RULES.md (axioms/definitions/target theorems; the conditional theorems clearly marked conditional), SIGNATURE.md, ONTOLOGY.json and ONTOLOGY.md (an Interior node, the pairing, the dual interior, IRV/ι), SYNTAX.md and TRACE.md.
3. Port to a new module, lean/Obelisk/Interior.lean, in the approved project. Run lake build, then confirm no sorry, no added axioms, and only the standard three.
4. Draft the §2 replacement wording and the Hermes relay. Show both to Will before anything goes to Hermes or the record. Nothing goes to Hermes, the record or any repository without his order.
5. Rules: never "feedback" in theory statements; language extends to any system; label anything no ruling supplies as ADDED.

Reply to this session (Obelisk extensions) when it is encoded, or if anything conflicts.
