import ThirdLate
import Obelisk.Recovery
import Mathlib.Order.Basic

/-! The exact backup alphabet for restoring an ordered pair from its changed
    probes. The unrestricted and distinct-input experiments have different costs. -/
namespace Otherness.Endpoint
open Anonymous
open scoped Classical
set_option autoImplicit false
variable {S A : Type}

def record (p : S × S) := Diff p.1 p.2
def labelled (b : S × S → A) (p : S × S) := (record p, b p)
abbrev Apart (S : Type) := {p : S × S // p.1 ≠ p.2}
def seen (b : S × S → A) (p : Apart S) := labelled b p.val

def Exact {X Y : Type} (r : X → Y) :=
  ∃ d : {y // ∃ x, r x = y} → X, ∀ x, d ⟨r x,x,rfl⟩ = x

theorem criterion {X Y : Type} (r : X → Y) : Exact r ↔ Function.Injective r :=
  Obelisk.recovery_iff_constant_on_fibres r id

theorem reversed (x y : S) (ne : x ≠ y) : record (x,y) = record (y,x) := by
  funext t
  exact propext (((recover ne.symm).mpr (Or.inr ⟨rfl,rfl⟩)) t)

theorem apart_iff (b : S × S → A) :
    Exact (seen b) ↔ ∀ x y, x ≠ y → b (x,y) ≠ b (y,x) := by
  rw [criterion]
  constructor
  · intro h x y ne e
    have f : seen b ⟨(x,y),ne⟩ = seen b ⟨(y,x),ne.symm⟩ :=
      Prod.ext (reversed x y ne) e
    exact ne (congrArg (fun p : Apart S => p.val.1) (h f))
  · rintro h ⟨⟨x,y⟩,ne⟩ ⟨⟨z,w⟩,_⟩ e
    have r : record (x,y) = record (z,w) := congrArg Prod.fst e
    have k : b (x,y) = b (z,w) := congrArg Prod.snd e
    change x ≠ y at ne
    rcases (recover (x := z) (y := w) ne).mp
        (fun t => Iff.of_eq (congrFun r.symm t)) with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · rfl
    · exact (h _ _ ne k).elim

theorem ordered_bit [LinearOrder S] :
    Exact (seen (fun p : S × S => decide (p.1 < p.2))) := by
  rw [apart_iff]
  intro x y ne
  rcases lt_or_gt_of_ne ne with h|h
  · simp [h,not_lt_of_ge h.le]
  · simp [h,not_lt_of_ge h.le]

theorem anonymous_fails (b : S × S → A)
    (inv : ∀ (g : Equiv.Perm S) x y, b (g x,g y) = b (x,y))
    {x y : S} (ne : x ≠ y) : ¬ Exact (seen b) := by
  intro h
  apply (apart_iff b).mp h x y ne
  simpa only [Equiv.swap_apply_left, Equiv.swap_apply_right] using
    (inv (Equiv.swap x y) x y).symm

theorem full_iff : (∃ b : S × S → A, Exact (labelled b)) ↔
    ∃ f : S → A, Function.Injective f := by
  constructor
  · rintro ⟨b,h⟩
    refine ⟨fun x => b (x,x), ?_⟩
    intro x y e
    have same : record (x,x) = record (y,y) := by
      funext t
      simp [record, Diff]
    have a := (criterion _).mp h (a₁ := (x,x)) (a₂ := (y,y)) (Prod.ext same e)
    exact congrArg Prod.fst a
  · rintro ⟨f,inj⟩
    refine ⟨fun p => f p.1, (criterion _).mpr ?_⟩
    rintro ⟨x,y⟩ ⟨z,w⟩ e
    have r : record (x,y) = record (z,w) := congrArg Prod.fst e
    have k : x = z := inj (congrArg Prod.snd e)
    subst z
    by_cases ne : x ≠ y
    · rcases (recover (x := x) (y := w) ne).mp
         (fun t => Iff.of_eq (congrFun r.symm t)) with ⟨_,h⟩|⟨h,_⟩
      · rw [h]
      · exact (ne h).elim
    · have hy := not_not.mp ne
      subst y
      by_cases h : x = w
      · rw [h]
      · have d : record (x,w) x := (support h x).mpr (Or.inl rfl)
        rw [← r] at d
        simp [record,Diff] at d
end Otherness.Endpoint
#print axioms Otherness.Endpoint.apart_iff
#print axioms Otherness.Endpoint.ordered_bit
#print axioms Otherness.Endpoint.anonymous_fails
#print axioms Otherness.Endpoint.full_iff
