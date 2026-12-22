import Names

/-!
An integral obstruction to cancelling repetitions. Fix the label m copies
of is and allow either the common-shift or single-shift rule, even together.
Integer span already permits auxiliary terms, subtraction, cancelling
identical context, and setting the empty token to zero. The residue below
survives all of those operations.
-/
namespace Forcing.Reconstruction.Copies.Repeat
noncomputable section

def label (m : ℤ) : Bag := ![m,0,0,0]

/-- In the signed basis is, H is, both, H both this reads ac + 2bd. -/
def q (v : Bag) : ℤ := (v 0 - v 1)*(v 2 - v 3) - 2*v 3*v 1

theorem pair (x y : Bag) : q (x+y) + q (x-y) = 2*q x + 2*q y := by
  simp only [q, Pi.add_apply, Pi.sub_apply]; ring

theorem shift (m : ℤ) (v : Bag) :
    q (label m + H v) = 2*q v + 2*m*v 1 := by
  simp [q,label,H]; ring

theorem both_shifts (m : ℤ) (x y : Bag) :
    Int.ModEq (2*m) (q (x+y) + q (x-y))
      (q (label m + H x) + q (label m + H y)) := by
  rw [Int.modEq_iff_dvd,pair,shift,shift]
  exact ⟨x 1 + y 1,by ring⟩

theorem one_shift (m : ℤ) (x y : Bag) :
    Int.ModEq (2*m) (q (x+y) + q (x-y)) (q (label m + H x) + q (H y)) := by
  have e : q (H y) = 2*q y := by simp [q,H]; ring
  rw [Int.modEq_iff_dvd,pair,shift,e]
  exact ⟨x 1,by ring⟩

/-- The count equates these single tokens. The modular reading separates them. -/
theorem collision (m : ℤ) :
    count (label m) (isMark + bothMark) = count (label m) bothMark ∧
    q (isMark + bothMark) - q bothMark = 1 := by
  constructor
  · simp [count,dot_raw,flipPair,H,label,isMark,bothMark]
  · decide

theorem rational_agreement {m : ℤ} (hm : 0 < m) :
    token (isMark + bothMark) - token bothMark ∈ relations (label m) := by
  have nz : label m ≠ 0 := by
    intro h
    have e := congrFun h 0
    simp [label] at e
    exact hm.ne' e
  exact (distinguish nz _ _).mpr (collision m).1

abbrev Words := Bag →₀ ℤ
def atom (v : Bag) : Words := Finsupp.single v 1
def test : Words →ₗ[ℤ] ℤ := Finsupp.linearCombination ℤ q
def gap := atom (isMark + bothMark) - atom bothMark
def mixed := gap - (atom isMark - atom 0)

def generators (m : ℤ) : Set Words :=
  {atom 0} ∪ {e | ∃ x y : Bag,
    e = atom (x+y) + atom (x-y) - (atom (label m + H x) + atom (label m + H y)) ∨
    e = atom (x+y) + atom (x-y) - (atom (label m + H x) + atom (H y))}

def integral (m : ℤ) : Submodule ℤ Words := Submodule.span ℤ (generators m)

theorem on_atom (v : Bag) : test (atom v) = q v := by
  simp [test,atom,Finsupp.linearCombination_single]

theorem on_gap : test gap = 1 ∧ test mixed = 1 := by
  have e : test gap = 1 := by rw [gap,map_sub,on_atom,on_atom]; decide
  refine ⟨e,?_⟩
  rw [mixed,map_sub,e,map_sub,on_atom,on_atom]
  decide

theorem preserves {m : ℤ} {w : Words} (h : w ∈ integral m) : 2*m ∣ test w := by
  unfold integral at h
  induction h using Submodule.span_induction with
  | mem w hw =>
    rcases hw with e | ⟨x,y,e|e⟩
    · change w = atom 0 at e
      rw [e,on_atom,show q 0 = 0 by decide]
      exact dvd_zero _
    · rw [e,map_sub,map_add,map_add,on_atom,on_atom,on_atom,on_atom]
      exact Int.modEq_iff_dvd.mp (both_shifts m x y).symm
    · rw [e,map_sub,map_add,map_add,on_atom,on_atom,on_atom,on_atom]
      exact Int.modEq_iff_dvd.mp (one_shift m x y).symm
  | zero => rw [map_zero]; exact dvd_zero _
  | add _ _ _ _ a b => rw [map_add]; exact dvd_add a b
  | smul a _ _ t => rw [map_smul,smul_eq_mul]; exact dvd_mul_of_dvd_right t a

theorem minimum {m k : ℤ} (h : k • gap ∈ integral m ∨ k • mixed ∈ integral m) :
    2*m ∣ k := by
  rcases h with a|a
  · simpa only [map_smul,on_gap.1,smul_eq_mul,mul_one] using preserves a
  · simpa only [map_smul,on_gap.2,smul_eq_mul,mul_one] using preserves a

/-- No fixed number of repetitions suffices for all labels. -/
theorem unbounded (k : ℤ) (hk : 0 < k) :
    ∃ m : ℤ, 0 < m ∧ token (isMark + bothMark) - token bothMark ∈ relations (label m) ∧
      k • gap ∉ integral m ∧ k • mixed ∉ integral m := by
  refine ⟨k,hk,rational_agreement hk,?_,?_⟩
  · intro h
    have e := Int.le_of_dvd hk (minimum (.inl h))
    omega
  · intro h
    have e := Int.le_of_dvd hk (minimum (.inr h))
    omega

end
end Forcing.Reconstruction.Copies.Repeat
#print axioms Forcing.Reconstruction.Copies.Repeat.both_shifts
#print axioms Forcing.Reconstruction.Copies.Repeat.one_shift
#print axioms Forcing.Reconstruction.Copies.Repeat.minimum
#print axioms Forcing.Reconstruction.Copies.Repeat.unbounded
