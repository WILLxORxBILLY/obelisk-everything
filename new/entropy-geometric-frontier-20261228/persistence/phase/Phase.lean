import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod

/-! Manual continuations at unknown autonomous phases. -/
set_option autoImplicit false
namespace Phase
open Function
variable {X A L S K I G : Type}

def Predict (act : A → X → X) (q : X → L) : Prop :=
  ∀ a x y, q x = q y → q (act a x) = q (act a y)

theorem idle_iff (act : A → X → X) (q : X → L)
    (idle : ∀ a x, ∃ y, q x = q y ∧ act a y = y) :
    Predict act q ↔ ∀ a x, q (act a x) = q x := by
  constructor
  · intro pred a x
    obtain ⟨y,eq,h⟩ := idle a x
    rw [pred a x y eq,h,← eq]
  · intro inv a x y e
    rw [inv,inv,e]

def run (act : A → S → S) (s : S) (w : List A) := w.foldl (fun x a => act a x) s
def pause (act : A → S → S) (a : A) (x : S × K) := (act a x.1, x.2)

theorem forget (act : A → S → S) (q : S × K → L)
    (idle : ∀ a x, ∃ y, q x = q y ∧ pause act a y = y)
    (trans : ∀ s t, ∃ w, run act s w = t)
    (pred : Predict (pause act) q) (s t : S) (k : K) : q (s,k) = q (t,k) := by
  have inv := (idle_iff _ _ idle).mp pred
  obtain ⟨w,rfl⟩ := trans s t
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    exact (inv a (s,k)).symm.trans (ih (act a s))

variable [AddCommGroup G]

/-- Normalized potentials characterize equality after all interventions
    that send the common current record to an arbitrary visible destination.
    The shifts are already reduced modulo the full-lap displacement. -/
theorem potentials (b : I → K → G) (i : I) (k l : K) :
    (∀ j d, b i k + d - b j k = b i l + d - b j l) ↔
    (∀ j, b j k - b i k = b j l - b i l) := by
  constructor
  · intro h j
    have e := congrArg Neg.neg (h j 0)
    simpa only [add_zero,neg_sub] using e
  · intro h j d
    have e := congrArg Neg.neg (h j)
    rw [neg_sub,neg_sub] at e
    rw [add_comm _ d,add_comm (b i l) d,add_sub_assoc,add_sub_assoc,e]

/-- For a coordinate whose potential ranges over B, the normalized
    column label and one value from B suffice to cover every rank. -/
theorem bound {B : Type} [Fintype B] [Fintype L] [Fintype G]
    (beta : K → G) (onto : Surjective beta) (w : B → G) (v : L → G)
    (split : ∀ k, ∃ b l, w b - beta k = v l) :
    Fintype.card G ≤ Fintype.card B * Fintype.card L := by
  let d : B × L → G := fun p => w p.1 - v p.2
  have full : Surjective d := by
    intro z
    obtain ⟨k,rfl⟩ := onto z
    obtain ⟨b,l,h⟩ := split k
    exact ⟨(b,l), by change w b - v l = _; rw [← h,sub_sub_cancel]⟩
  simpa [Fintype.card_prod] using Fintype.card_le_of_surjective d full

/-- On a closed component let score be total yes counts over a common
    multiple of all return lengths. A single simultaneous winner ties
    every test at every start if each test has the same aggregate. -/
theorem common_winner {W : Type} [Fintype X] (score : X → W → ℕ) (b : W)
    (same : ∀ w, ∑ x, score x w = ∑ x, score x b)
    (win : ∀ x w, score x w ≤ score x b) (x : X) (w : W) :
    score x w = score x b := by
  exact (Finset.sum_eq_sum_iff_of_le (fun i _ => win i w)).mp (same w) x (Finset.mem_univ x)

#print axioms common_winner
#print axioms idle_iff
#print axioms forget
#print axioms potentials
#print axioms bound
end Phase
