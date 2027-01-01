import Readout

namespace C42
open Finset
open scoped Classical
noncomputable section
variable {S : Type*}

/-- The declaration here is a cyclic successor. Its existence is external. -/
def go (n : ℕ) (i : ℕ) : Fin (2^n) := ⟨i % 2^n,Nat.mod_lt _ (by positivity)⟩
def next (n : ℕ) (_ : Unit) (i : Fin (2^n)) := some (go n (i.val+1))
def residue (n : ℕ) (i : Fin (2^n)) : ℕ := i.val % 2

theorem step (n : ℕ) (v : Fin (2^n) → S) (hv : Stable (next n) v)
    (a b : ℕ) (e : v (go n a) = v (go n b)) (k : ℕ) :
    v (go n (a+k)) = v (go n (b+k)) := by
  induction k with
  | zero => exact e
  | succ k ih =>
    have h := hv _ _ ih ()
    have eq (d : ℕ) : go n ((go n d).val+1) = go n (d+1) := by
      apply Fin.ext
      exact Nat.mod_add_mod _ _ _
    simp only [next,Option.map_some,Option.some.injEq,eq] at h
    exact h

theorem overtake (n : ℕ) (v : Fin (2^n) → S) (hv : Stable (next n) v)
    (a b : Fin (2^n)) (lt : a.val ≤ b.val) (e : v a = v b)
    (odd : residue n a ≠ residue n b) : ∀ i j, v i = v j := by
  let k := b.val-a.val
  have hg (i : Fin (2^n)) : go n i.val = i :=
    Fin.ext (Nat.mod_eq_of_lt i.isLt)
  have cp : k.Coprime 2 := by
    rw [Nat.coprime_two_right]
    unfold residue at odd
    exact ⟨k/2,by dsimp [k];omega⟩
  have ht (j : ℕ) : v a = v (go n (a.val+k*j)) := by
    induction j with
    | zero => simp [hg]
    | succ j ih =>
      rw [Nat.mul_succ,show a.val + (k*j+k) = b.val + k*j by dsimp [k];omega]
      exact ih.trans (step n v hv _ _ (by rw [hg,hg,e]) _)
  intro i j
  have aux (x : Fin (2^n)) : v a = v x := by
    obtain ⟨z,hz,hr⟩ := Nat.chineseRemainder (cp.pow_right n) 0 (x.val+2^n-a.val)
    have hd : k ∣ z := Nat.modEq_zero_iff_dvd.mp hz
    obtain ⟨l,hl⟩ := hd
    have eq : go n (a.val+k*l) = x := by
      apply Fin.ext
      rw [← hl]
      have hm := hr.add_left a.val
      rw [Nat.add_sub_of_le (show a.val ≤ x.val+2^n by have := a.isLt;omega)] at hm
      exact Eq.trans hm (by simpa using Nat.mod_eq_of_lt x.isLt)
    exact (ht l).trans (congrArg v eq)
  exact (aux i).symm.trans (aux j)

theorem even_odd (n : ℕ) (v : Fin (2^n) → S) (hv : Stable (next n) v)
    (live : ∃ i j, v i ≠ v j) : Covers v (residue n) := by
  obtain ⟨i,j,h⟩ := live
  intro x y e
  by_contra ne
  rcases le_total x.val y.val with l | l
  · exact h (overtake n v hv x y l e ne i j)
  · exact h (overtake n v hv y x l e.symm (Ne.symm ne) i j)

end
end C42

#print axioms C42.step
#print axioms C42.overtake
#print axioms C42.even_odd
