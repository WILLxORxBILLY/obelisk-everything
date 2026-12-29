import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Group.Basic
/-! Decision, observation, and ambiguity. No finiteness assumption on the response rows. -/
set_option autoImplicit false
namespace Repair

variable {S T A O C : Type*}
variable (live : S → T → Prop) (read : A → T → O)

def Safe (s : S) (a : A) : Prop :=
  ∀ x y, live s x → live s y → read a x = read a y → x = y

def Separates (choose : S → A) : Prop :=
  ∀ s t x y, live s x → live t y → s = t →
    read (choose s) x = read (choose t) y → x = y

theorem cover (label : S → C) :
    (∃ choose : C → A, Separates live read (fun s => choose (label s))) ↔
    ∀ c, ∃ a, ∀ s, label s = c → Safe live read s a := by
  constructor
  · rintro ⟨choose,h⟩ c
    refine ⟨choose c, ?_⟩
    rintro s rfl x y hx hy e
    exact h s s x y hx hy rfl e
  · intro h
    choose choose hchoose using h
    refine ⟨choose, ?_⟩
    rintro s t x y hx hy rfl e
    exact hchoose (label s) s rfl x y hx hy e

theorem binary {a b : A} (label : S → Bool)
    (ha : ∀ s, ¬Safe live read s a → label s = true)
    (hb : ∀ s, ¬Safe live read s b → label s = false) :
    Separates live read (fun s => if label s then b else a) := by
  rintro s t x y hx hy rfl e
  have h : Safe live read s (if label s then b else a) := by
    cases z : label s
    · simp only [Bool.false_eq_true, ite_false]
      by_contra bad
      exact Bool.noConfusion (z.symm.trans (ha s bad))
    · simp only [ite_true]
      by_contra bad
      exact Bool.noConfusion (z.symm.trans (hb s bad))
  exact h x y hx hy e

variable [AddCommGroup T]
def Occurs (s : S) (d : T) : Prop :=
  ∃ x y, live s x ∧ live s y ∧ x ≠ y ∧ x - y = d

theorem safe_iff (s : S) (a : A) (d : T)
    (miss : ∀ x y, read a x = read a y ↔ x = y ∨ x - y = d) :
    Safe live read s a ↔ ¬Occurs live s d := by
  constructor
  · rintro h ⟨x,y,hx,hy,ne,hxy⟩
    exact ne (h x y hx hy ((miss x y).mpr (Or.inr hxy)))
  · intro h x y hx hy e
    by_contra ne
    exact h ⟨x,y,hx,hy,ne,((miss x y).mp e).resolve_left ne⟩

theorem full_memory (member : T → Prop) (record : T → C)
    (diff : ∀ d, ∃ x y, member x ∧ member y ∧ x - y = d)
    (sep : ∀ x y, member x → member y → record x = record y → x = y)
    (stable : ∀ x y, record x = record y → ∀ z, record (x+z) = record (y+z)) :
    Function.Injective record := by
  intro x y eq
  obtain ⟨u,v,hu,hv,h⟩ := diff (x-y)
  have e : x + (v-y) = u := by
    rw [← add_sub_assoc, ← sub_add_eq_add_sub, ← h, sub_add_cancel]
  have f : y + (v-y) = v := add_sub_cancel _ _
  have r := stable x y eq (v-y)
  rw [e,f] at r
  have uv := sep u v hu hv r
  rw [uv, sub_self] at h
  exact sub_eq_zero.mp h.symm

#print axioms cover
#print axioms binary
#print axioms safe_iff
#print axioms full_memory
end Repair
