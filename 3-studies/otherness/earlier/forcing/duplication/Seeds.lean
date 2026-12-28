import Axiom

/-!
Two distinct prepared values cannot support a universal copier.
Even arbitrary wire permutations, garbage outputs and repeated reads of
controls do not help. On two trial inputs, all exchanges act trivially.
-/
namespace Obelisk.Duplication.Seeds
open Obelisk.One Function Classical
noncomputable section
variable {P W : Type}

/-- Every wire carries one of the two values. -/
def Binary (a b : P) (v : W → P) : Prop := ∀ w, v w = a ∨ v w = b

/-- This includes every read from a wire or a fixed reference a or b.
Allowing any such anchor selection only strengthens the lower bound. -/
def Control (a b : P) (k : (W → P) → P) : Prop :=
  ∀ v, Binary a b v → k v = a ∨ k v = b

def gate (H : Op P) (p q : (W → P) → P) (t : W) (v : W → P) (w : W) :=
  if w = t then s H (p v) (q v) (v t) else v w

/-- Finite circuits with fixed wiring. Any index set is allowed. -/
inductive Built (H : Op P) (a b : P) : ((W → P) → W → P) → Prop where
  | route (σ : W → W) (hi : Injective σ) : Built H a b (fun v => v ∘ σ)
  | probe (p q : (W → P) → P) (t : W) (hp : Control a b p) (hq : Control a b q) :
      Built H a b (gate H p q t)
  | seq {f g : (W → P) → W → P} (hf : Built H a b f) (hg : Built H a b g) :
      Built H a b (g ∘ f)

variable {H : Op P} {a b e : P} (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e)
include h ab ae be

theorem inert {x y z : P} (hx : x = a ∨ x = b) (hy : y = a ∨ y = b)
    (hz : z = a ∨ z = b) : s H x y z = z := by
  have k := (axiom_iff H).mp h
  have u := of_triple ab ae be
  have f := k.fixed u a b ab
  have g := k.fixed u b a ab.symm
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    first | exact (f _).mpr hz | exact (g _).mpr hz.symm | simp

theorem routing {C : (W → P) → W → P} (program : Built H a b C) :
    ∃ σ : W → W, Injective σ ∧ ∀ v, Binary a b v → C v = v ∘ σ := by
  induction program with
  | route σ hi => exact ⟨σ,hi,fun _ _ => rfl⟩
  | probe p q t hp hq =>
    refine ⟨id,injective_id,?_⟩
    intro v hv
    funext w
    by_cases hw : w = t
    · subst w
      simp [gate,inert h ab ae be (hp v hv) (hq v hv) (hv t)]
    · simp [gate,hw]
  | seq hf hg ihf ihg =>
    obtain ⟨σ,hs,fs⟩ := ihf
    obtain ⟨τ,ht,gt⟩ := ihg
    refine ⟨σ ∘ τ,hs.comp ht,?_⟩
    intro v hv
    rw [comp_apply,fs v hv,gt (v ∘ σ) (fun w => hv (σ w))]
    rfl

def load (src : W) (prepared : W → P) (x : P) (w : W) :=
  if w = src then x else prepared w

theorem no_copy {C : (W → P) → W → P} (program : Built H a b C)
    (src u v : W) (uv : u ≠ v) (prepared : W → P) (hp : Binary a b prepared) :
    ¬ ∀ x : P, C (load src prepared x) u = x ∧ C (load src prepared x) v = x := by
  intro copies
  obtain ⟨σ,hi,act⟩ := routing h ab ae be program
  have needed (w : W) (hw : ∀ x, C (load src prepared x) w = x) : σ w = src := by
    have lim (x : P) (hx : x = a ∨ x = b) : Binary a b (load src prepared x) := by
      intro k
      unfold load
      split
      · exact hx
      · exact hp k
    by_contra ne
    have ha := hw a
    have hb := hw b
    rw [act _ (lim a (.inl rfl)),comp_apply,load,ite_eq_right ne] at ha
    rw [act _ (lim b (.inr rfl)),comp_apply,load,ite_eq_right ne] at hb
    exact ab (ha.symm.trans hb)
  exact uv (hi ((needed u (fun x => (copies x).1)).trans
    (needed v (fun x => (copies x).2)).symm))

end
end Obelisk.Duplication.Seeds
#print axioms Obelisk.Duplication.Seeds.inert
#print axioms Obelisk.Duplication.Seeds.routing
#print axioms Obelisk.Duplication.Seeds.no_copy
