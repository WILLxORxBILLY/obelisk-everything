import Occupancy
import Signs

namespace Passage.Count
open Fintype ForkBeal Promise.Cap
open scoped Classical
set_option autoImplicit false

variable {X R Y U : Type} [Fintype X] [Fintype R] [Fintype Y] [Fintype U]
         {a k s w l : Nat}

theorem union_bound [DecidableEq X] (Q : U → X → R)
    (p : 0 < card Y) (room : card R * (card Y - 1) + l * card Y ≤ card X)
    (gap : card U * (card Y ^ card Y - (card Y).factorial)^l < (card Y ^ card Y)^l) :
    ∃ f : X → Y, ∀ u, Full (Q u) f := by
  by_contra! no
  let emit : (Σ u, Bad (Q u) Y) → (X → Y) := fun t => t.2.val
  have onto : Function.Surjective emit := by
    intro f
    obtain ⟨i,h⟩ := no f
    exact ⟨⟨i,f,h⟩,rfl⟩
  have h := card_le_of_surjective _ onto
  rw [card_fun,card_sigma] at h
  let z := (card Y ^ card Y)^l
  let d := (card Y ^ card Y - (card Y).factorial)^l
  have e := Nat.mul_le_mul_right z h
  rw [Finset.sum_mul] at e
  have c := e.trans (Finset.sum_le_card_nsmul _ _ (d * card Y ^ card X)
    (fun u _ => blocks (Q u) p l room))
  rw [Finset.card_univ,smul_eq_mul,← Nat.mul_assoc,Nat.mul_comm _ z] at c
  exact (not_lt_of_ge c) (Nat.mul_lt_mul_of_pos_right gap (Nat.pow_pos p))

def good (n k s w l : Nat) : Prop :=
  let q := 2^k
  2^w * (q-1) + l * q ≤ 2^n ∧
  2^budget (n+1) s w * (q^q - q.factorial)^l < (q^q)^l

/-- At least l disjoint q-sets, each contained in some record. Their
    record labels need not be distinct. -/
theorem wide (h : good (a+1) (k+1) s w l) (b : Nat) : Survives a k s w b := by
  let Q := fun p : Outputs (inputs (signs a)) s (Fin w) => record p.val
  have u := panels (I:=Fin w) (s:=s) (start (signs a))
  rw [card_fin] at u
  rw [show (signs a).length = a+1 from List.length_ofFn] at u
  obtain ⟨f,hf⟩ := union_bound (l:=l) (Y:=Alphabet k) Q
    (by rw [fits]; exact Nat.pow_pos (by decide))
    (by rw [card_fun,card_bool,card_fin,fits,fits]; exact h.1)
    (by rw [fits];exact lt_of_le_of_lt (Nat.mul_le_mul_right _ u) h.2)
  refine ⟨f,fun O t le g => ?_⟩
  simp only [label]
  exact hf ⟨O,pad g le⟩

set_option maxRecDepth 2048 in
theorem eighteen (b : Nat) : Survives 17 1 25 16 b := by
  apply wide (l:=16384)
  unfold good
  decide +kernel

#print axioms union_bound
#print axioms wide
#print axioms eighteen
end Passage.Count
