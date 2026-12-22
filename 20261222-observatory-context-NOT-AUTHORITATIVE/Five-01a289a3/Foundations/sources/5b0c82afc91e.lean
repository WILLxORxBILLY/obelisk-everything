import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Foundation
variable {Y : Type}
theorem concealed (read : Bool → Y) (eq : read true = read false) :
    ¬ ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro h
  have a : true = false := h true false eq
  cases a

theorem repair (read : Bool → Y) (sep : read true ≠ read false) :
    ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro a b same
  cases a <;> cases b <;> simp_all

theorem future {H I : Type} (E : I → H → Prop) (irr : Irredundant E)
    (s t : H → Prop) (agree : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff irr s t).mpr agree

variable {X A B C L : Type}
theorem refine (f : X → A) (g : X → B) (h : X → C)
    (fg : ∀ x y, f x = f y → g x = g y)
    (gh : ∀ x y, g x = g y → h x = h y) :
    ∃ d : {a // ∃ x, f x = a} → C, ∀ x, d ⟨f x,x,rfl⟩ = h x :=
  (Obelisk.recovery_iff_constant_on_fibres f h).mpr (fun x y e => gh x y (fg x y e))

theorem both (r : X → L) (a : X → A) (b : X → B) :
    (∀ x y, r x = r y → (a x, b x) = (a y, b y)) ↔
    (∀ x y, r x = r y → a x = a y) ∧ (∀ x y, r x = r y → b x = b y) := by
  constructor
  · intro h
    exact ⟨fun x y e => congrArg Prod.fst (h x y e), fun x y e => congrArg Prod.snd (h x y e)⟩
  · rintro ⟨h,g⟩ x y e
    exact Prod.ext (h x y e) (g x y e)

-- Side information is supplied after storage. Questions with no constraint allow all outputs.
theorem joint (r : X → A) (ok : X → B → C → Prop) :
    (∃ d : {a // ∃ x, r x = a} → B → C, ∀ x b, ok x b (d ⟨r x,x,rfl⟩ b)) ↔
    ∀ a : {a // ∃ x, r x = a}, ∀ b, ∃ c, ∀ x, r x = a.val → ok x b c := by
  constructor
  · rintro ⟨d,hd⟩ a b
    refine ⟨d a b, fun x e => ?_⟩
    have h : a = ⟨r x,x,rfl⟩ := Subtype.ext e.symm
    rw [h]
    exact hd x b
  · intro h
    exact ⟨fun a b => Classical.choose (h a b), fun x b =>
      Classical.choose_spec (h ⟨r x,x,rfl⟩ b) x rfl⟩

theorem descent (r : X → A) (step : B → X → X) :
    (∃ u : {a // ∃ x, r x = a} → B → A,
      ∀ x b, u ⟨r x,x,rfl⟩ b = r (step b x)) ↔
    ∀ x y, r x = r y → ∀ b, r (step b x) = r (step b y) := by
  rw [joint r (fun x b c => c = r (step b x))]
  constructor
  · intro h x y e b
    obtain ⟨c,hc⟩ := h ⟨r y,y,rfl⟩ b
    exact (hc x e).symm.trans (hc y rfl)
  · rintro h ⟨a,x,rfl⟩ b
    exact ⟨r (step b x), fun y e => (h y x e b).symm⟩

theorem shifts (prob : ℕ → ℕ → A) (renew : ∀ i n, prob i (n+1) = prob (i+1) n) :
    ∀ n i, prob i n = prob (i+n) 0 := by
  intro n
  induction n with
  | zero => intro i; rfl
  | succ n ih =>
    intro i
    rw [renew, ih, show i+1+n = i+(n+1) by omega]

-- Sum of the dimension losses under successive two-step overlaps.
theorem closeCycle (k d r : ℕ) (h : r + k*(2*r) ≤ k*d) :
    (2*k+1)*r ≤ k*d := by
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm 2 k, Nat.add_comm]
  exact h

theorem fault (p t e o : ℝ) (pos : 0 < p + o*t)
    (a : ℝ) : (p*a + o*t) / (p+o*t) ≤ a+e ↔ o*(t-(a+e)*t) ≤ e*p := by
  rw [div_le_iff₀ pos]
  constructor <;> intro h <;> linarith

theorem mixing (p r t e o a : ℝ) (pos : 0 < p + o*t) :
    (p*a + o*r) / (p+o*t) ≤ a+e ↔ o*(r-(a+e)*t) ≤ e*p := by
  rw [div_le_iff₀ pos]
  constructor <;> intro h <;> linarith
end Foundation
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Foundation.concealed
#print axioms Foundation.repair
#print axioms Foundation.future
#print axioms Foundation.refine
#print axioms Foundation.both
#print axioms Foundation.joint
#print axioms Foundation.descent
#print axioms Foundation.shifts
#print axioms Foundation.closeCycle
#print axioms Foundation.fault
#print axioms Foundation.mixing
