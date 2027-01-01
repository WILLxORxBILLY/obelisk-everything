/-
Link.lean -- audit of two joints of `framework-20261223/closure/midnight/MIDNIGHT-FOUNDATION.md` (part 9 and section 5). Lean 4.15.0, core only. No `sorry`, no imports.
X: the cases. Q: any questions with one bit for an answer. A support: the cases still open. `Forces U q`: q has one answer on all of U. Two expressions that share a case; `crossed`: the questions that have crossed the link, so that both force them.
What A knows by its own support and the link record: `Partner A H B`: B shares a case with A, and forces all that has crossed (H).
1. `never_sure`        for any questions: some partner forces everything. So A is never sure that a send is productive. (Part 9 had it by enumeration, for its model.) In the words of round 55: "productive" says that something is missing at B, and what is missing never shows.
   `redundant_iff`     and A is sure that a send is redundant just if what has crossed settles the question already. Not only if it has crossed itself.
   `labels_iff`        labels "send t", t in T, and "stop" are enough for a lawful pick just if what has crossed together with T settles all that A forces.
2. `least_tells`       but if it is known that whoever sends, sends the least question it forces that has not crossed, then A can be sure: if B sent q2, and q1 is before q2 and had not crossed, then B does not force q1.
3. `local_play_ends`   let each side send what it forces and what has not crossed, with no test and no reply. When there is nothing left to send, both force the same questions. So no send is productive.
   `keeps`             and each such send keeps the common case, and that both force what has crossed.
-/
namespace Link
variable {X Q : Type} (ask : Q → X → Bool)
def Forces (U : X → Prop) (q : Q) : Prop := ∃ v, ∀ x, U x → ask q x = v
/-- the cases that answer as x0 does on all of H -/
def Like (x0 : X) (H : Q → Prop) (x : X) : Prop := ∀ h, H h → ask h x = ask h x0
structure Partner (A : X → Prop) (H : Q → Prop) (B : X → Prop) : Prop where
  common : ∃ x, A x ∧ B x
  knows : ∀ h, H h → Forces ask B h
/-- **Never sure that a send is productive.** -/
theorem never_sure {A : X → Prop} {H : Q → Prop} (ne : ∃ x, A x) : ∃ B, Partner ask A H B ∧ ∀ q, Forces ask B q := by
  obtain ⟨x0, a⟩ := ne
  have all : ∀ q, Forces ask (fun x => x = x0) q := fun q => ⟨ask q x0, fun x e => by rw [e]⟩
  exact ⟨fun x => x = x0, ⟨⟨x0, a, rfl⟩, fun h _ => all h⟩, all⟩
theorem like_is_partner {A : X → Prop} {H : Q → Prop} {x0 : X} (a : A x0) : Partner ask A H (Like ask x0 H) := ⟨⟨x0, a, fun _ _ => rfl⟩, fun h m => ⟨ask h x0, fun _ l => l h m⟩⟩
theorem partner_is_like {A B : X → Prop} {H : Q → Prop} {x0 : X} (a : A x0) (own : ∀ h, H h → Forces ask A h) (p : Partner ask A H B) : ∀ x, B x → Like ask x0 H x := fun x b h m => by
  obtain ⟨y, ay, bY⟩ := p.common; obtain ⟨v, fa⟩ := own h m; obtain ⟨w, fb⟩ := p.knows h m
  rw [fb x b, ← fb y bY, fa y ay, fa x0 a]
/-- **Sure that it is redundant** just if what has crossed settles it. -/
theorem redundant_iff {A : X → Prop} {H : Q → Prop} {x0 : X} (a : A x0) (own : ∀ h, H h → Forces ask A h) (q : Q) : (∀ B, Partner ask A H B → Forces ask B q) ↔ Forces ask (Like ask x0 H) q :=
  ⟨fun f => f _ (like_is_partner ask a), fun ⟨v, f⟩ B p => ⟨v, fun x b => f x (partner_is_like ask a own p x b)⟩⟩
/-- **Which labels are enough.** D: what A forces. T: the labels "send t". The label "stop" is lawful just if B forces all of D. -/
theorem labels_iff {A : X → Prop} {H D T : Q → Prop} {x0 : X} (a : A x0) (own : ∀ h, H h → Forces ask A h) (ownT : ∀ t, T t → Forces ask A t) :
    (∀ B, Partner ask A H B → (∃ t, T t ∧ ¬ Forces ask B t) ∨ ∀ d, D d → Forces ask B d) ↔ ∀ d, D d → Forces ask (Like ask x0 fun q => H q ∨ T q) d := by
  constructor
  · intro f d m
    have p : Partner ask A (fun q => H q ∨ T q) (Like ask x0 fun q => H q ∨ T q) := like_is_partner ask a
    rcases f _ ⟨p.common, fun h n => p.knows h (.inl n)⟩ with ⟨t, mt, no⟩ | k
    · exact absurd (p.knows t (.inr mt)) no
    · exact k d m
  · intro f B p
    rcases Classical.em (∃ t, T t ∧ ¬ Forces ask B t) with c | c
    · exact .inl c
    · refine .inr fun d m => ?_
      have pT : Partner ask A (fun q => H q ∨ T q) B := ⟨p.common, fun h n => n.elim (p.knows h) fun t => Classical.byContradiction fun no => c ⟨h, t, no⟩⟩
      exact (redundant_iff ask a (fun h n => n.elim (own h) (ownT h)) d).2 (f d m) B pT
/-- **A known pick tells what is missing.** -/
theorem least_tells {B : X → Prop} {crossed before : Q → Prop} {q1 : Q} (least : ∀ q, before q → ¬ crossed q → ¬ Forces ask B q) (b : before q1) (c : ¬ crossed q1) {A : X → Prop} (own : Forces ask A q1) : Forces ask A q1 ∧ ¬ Forces ask B q1 := ⟨own, least q1 b c⟩
/-! ## Local play: no test, no reply -/
/-- what holds all along -/
structure Fine (x0 : X) (A B : X → Prop) (crossed : Q → Prop) : Prop where
  inA : A x0
  inB : B x0
  both : ∀ q, crossed q → Forces ask A q ∧ Forces ask B q
/-- one send: a side sends a question it forces; the other keeps the cases that answer so -/
theorem keeps {x0 : X} {A B : X → Prop} {crossed : Q → Prop} (f : Fine ask x0 A B crossed) {q : Q} (own : Forces ask A q) : Fine ask x0 A (fun x => B x ∧ ask q x = ask q x0) fun p => crossed p ∨ p = q := by
  refine ⟨f.inA, ⟨f.inB, rfl⟩, fun p c => ?_⟩
  rcases c with c | c
  · obtain ⟨a, v, b⟩ := f.both p c; exact ⟨a, v, fun x m => b x m.1⟩
  · rw [c]; exact ⟨own, _, fun x m => m.2⟩
/-- **When nothing is left to send, nothing is productive.** -/
theorem local_play_ends {x0 : X} {A B : X → Prop} {crossed : Q → Prop} (f : Fine ask x0 A B crossed) (over : ∀ q, Forces ask A q ∨ Forces ask B q → crossed q) : ∀ q, Forces ask A q ↔ Forces ask B q :=
  fun q => ⟨fun a => (f.both q (over q (.inl a))).2, fun b => (f.both q (over q (.inr b))).1⟩
end Link
#print axioms Link.never_sure
#print axioms Link.redundant_iff
#print axioms Link.labels_iff
#print axioms Link.least_tells
#print axioms Link.keeps
#print axioms Link.local_play_ends
