import Mathlib.Data.Finset.Basic

/- Coordinate interface for the unary fixed-map fragment of Report 18B.
   The singleton and sensitivity-support laws are explicit hypotheses.
   A signal is an actual vector, so the transport induction must also work
   at a second world whose basis does not contain the emitting atom. -/
set_option autoImplicit false
namespace Point
variable {W A V G : Type}

structure Model (W A V G : Type) where
  live : W → A → Prop
  zero : V
  vec : A → V
  bit : A → V → Bool
  plus : V → V → V
  prod : W → V → V → V
  gate : G → V → V
  add0 : ∀ x, plus x zero = x
  bz : ∀ a, bit a zero = false
  ortho : ∀ {w a b}, live w a → live w b → a ≠ b → bit a (vec b) = false
  bx : ∀ a x y, bit a (plus x y) = (bit a x ^^ bit a y)
  bm : ∀ {w a}, live w a → ∀ x y, bit a (prod w x y) = (bit a x && bit a y)
  filter : ∀ {w a}, live w a → ∀ y,
    prod w (vec a) y = if bit a y then vec a else zero
  support : ∀ (w : W) (v : A), live w v → ∀ (g : G) (x y : V),
    (∀ a, live w a → (∃ b, bit v (gate g (plus b (vec a))) ≠ bit v (gate g b)) →
      bit a x = bit a y) → bit v (gate g x) = bit v (gate g y)

inductive Expr (A V G : Type) where
  | const : V → Expr A V G
  | single : A → Expr A V G
  | add : Expr A V G → Expr A V G → Expr A V G
  | mul : Expr A V G → Expr A V G → Expr A V G
  | call : G → Expr A V G → Expr A V G

variable (M : Model W A V G)
open Expr
noncomputable def run (p : W) : Expr A V G → V := by
  classical
  exact fun
    | .const x => x
    | .single a => if M.live p a then M.vec a else M.zero
    | .add s t => M.plus (run p s) (run p t)
    | .mul s t => M.prod p (run p s) (run p t)
    | .call g s => M.gate g (run p s)

inductive Anc (p : W) (v : A) : A → Prop where
  | self : M.live p v → Anc p v v
  | prev {a u : A} : Anc p v u → M.live p a → (g : G) → (b : V) →
      M.bit u (M.gate g (M.plus b (M.vec a))) ≠ M.bit u (M.gate g b) → Anc p v a

variable {M} {p q : W} {v a : A}

theorem live (h : Anc M p v a) : M.live p a := by
  cases h with
  | self H => exact H
  | prev _ H _ _ _ => exact H

theorem agree (H : ∀ i, Anc M p v i → M.live q i) (t : Expr A V G) :
    ∀ i, Anc M p v i → M.bit i (run M p t) = M.bit i (run M q t) := by
  induction t with
  | const _ => intros; rfl
  | single a =>
    intro i hi
    by_cases e : i = a
    · subst a; simp [run, live hi, H i hi]
    · have left : M.bit i (run M p (.single a)) = false := by
        rw [run]; split
        · exact M.ortho (live hi) (by assumption) e
        · exact M.bz _
      rw [left, run]; split
      · exact (M.ortho (H i hi) (by assumption) e).symm
      · exact (M.bz _).symm
  | add _ _ l r =>
    intro i hi
    rw [run, run, M.bx, M.bx, l i hi, r i hi]
  | mul _ _ l r =>
    intro i hi
    rw [run, run, M.bm (live hi), M.bm (H i hi), l i hi, r i hi]
  | call g t ih =>
    intro i hi
    rw [run, run]
    apply M.support p i (live hi)
    rintro a ha ⟨b,hb⟩
    exact ih a (.prev hi ha g b hb)

def Same (M : Model W A V G) (p q : W) (v : A) : Prop :=
  ∀ t, M.bit v (run M p t) = M.bit v (run M q t)

theorem back (hq : M.live q v)
    (eq : Same M p q v) (h : Anc M p v a) : M.live q a ∧ Same M p q a := by
  induction h with
  | self => exact ⟨hq,eq⟩
  | @prev a u _ ha g b gap ih =>
    have step (t : Expr A V G) :
        M.bit u (M.gate g (M.plus b (run M p t))) =
        M.bit u (M.gate g (M.plus b (run M q t))) := by
      simpa only [run] using ih.2 (.call g (.add (.const b) t))
    have hqa : M.live q a := by
      by_contra hn
      apply gap
      simpa [run,ha,hn,M.add0] using step (.single a)
    refine ⟨hqa,?_⟩
    intro t
    have E := step (.mul (.single a) t)
    simp only [run, ha, hqa, ↓reduceIte, M.filter ha, M.filter hqa] at E
    cases h1 : M.bit a (run M p t) <;> cases h2 : M.bit a (run M q t) <;>
      simp_all [M.add0, Ne.symm gap]


theorem pointed_iff (hp : M.live p v) (hq : M.live q v) :
    Same M p q v ↔ ∀ a, Anc M p v a → M.live q a :=
  ⟨fun eq _ h => (back hq eq h).1, fun h t => agree h t v (.self hp)⟩

theorem forced_iff {S : W → Prop} (hp : M.live p v) :
    (S p ∧ ∀ q, S q → M.live q v ∧ Same M p q v) ↔
    S p ∧ ∀ a, Anc M p v a → ∀ q, S q → M.live q a := by
  apply and_congr_right
  intro _
  constructor
  · intro h a ha q hq
    exact (pointed_iff hp (h q hq).1).mp (h q hq).2 a ha
  · intro h q hq
    have here := h v (.self hp) q hq
    exact ⟨here,(pointed_iff hp here).mpr (fun a ha => h a ha q hq)⟩

#print axioms live
#print axioms agree
#print axioms back
#print axioms pointed_iff
#print axioms forced_iff
end Point
