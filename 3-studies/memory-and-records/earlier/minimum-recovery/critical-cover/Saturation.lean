import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi

/-!
A marking is a Boolean test on required distinctions W. Its admissibility
can come from endpoint cuts, parity equations, or another XOR-closed family.
Admissibility is about descriptions, never closure of physical occurrences.
-/

set_option autoImplicit false
namespace CriticalCover

variable {W I : Type} {U : (W → Bool) → Prop} {d : ℕ}

def Closed (U : (W → Bool) → Prop) : Prop :=
  ∀ a b, U a → U b → U (fun w => xor (a w) (b w))

def col (m : I → W → Bool) (w : W) : I → Bool := fun i => m i w
def blank (I : Type) : I → Bool := fun _ => false

def Valid (U : (W → Bool) → Prop) (m : I → W → Bool) : Prop := ∀ i, U (m i)
def Covers (m : I → W → Bool) : Prop := ∀ w, col m w ≠ blank I

/-- d is a lower bound on the number of bits. We exhibit a cover separately. -/
def Lower (U : (W → Bool) → Prop) (d : ℕ) : Prop :=
  ∀ (J : Type) [Fintype J] (n : J → W → Bool), Valid U n → Covers n → d ≤ Fintype.card J

/-- Eliminate bit j after adding it into each other bit marked by v. -/
def project (v : I → Bool) (j : I) (x : I → Bool) : {i : I // i ≠ j} → Bool :=
  fun i => if v i then xor (x i) (x j) else x i

def reduceBy (m : I → W → Bool) (v : I → Bool) (j : I) :
    {i : I // i ≠ j} → W → Bool := fun i w => project v j (col m w) i

theorem valid_reduction {m : I → W → Bool} (h : Closed U) (hm : Valid U m)
    (v : I → Bool) (j : I) : Valid U (reduceBy m v j) := by
  intro i
  unfold reduceBy project col
  cases v i.val
  · exact hm i.val
  · exact h _ _ (hm i.val) (hm j)

theorem pivot {v : I → Bool} (hv : v ≠ blank I) : ∃ j, v j = true := by
  by_contra h
  apply hv
  funext i
  exact Bool.eq_false_iff.mpr (fun hi => h ⟨i,hi⟩)

/-- Pointwise quantitative statement. The new misses are exactly the old v's. -/
theorem exact_loss {m : I → W → Bool} (hc : Covers m) {v : I → Bool}
    {j : I} (hj : v j = true) (w : W) :
    col (reduceBy m v j) w = blank _ ↔ col m w = v := by
  constructor
  · intro h
    have bit (i : I) : col m w i = (v i && col m w j) := by
      by_cases eq : i = j
      · rw [eq,hj,Bool.true_and]
      have hi : (if v i then xor (col m w i) (col m w j) else col m w i) = false :=
        congrFun h ⟨i,eq⟩
      revert hi
      cases v i <;> cases col m w i <;> cases col m w j <;> decide
    cases e : col m w j with
    | false =>
      exfalso
      apply hc w
      funext i
      rw [bit i,e,Bool.and_false]
      rfl
    | true =>
      funext i
      rw [bit i,e,Bool.and_true]
  · intro eq
    funext i
    change project v j (col m w) i = false
    rw [eq]
    unfold project
    rw [hj]
    cases v i.val <;> rfl

theorem keep {m : I → W → Bool} (hc : Covers m) {v : I → Bool}
    {j : I} (hj : v j = true) (absent : ¬∃ w, col m w = v) :
    Covers (reduceBy m v j) :=
  fun w eq => absent ⟨w, (exact_loss hc hj w).mp eq⟩

/-- At the minimum bit width, every nonzero column occurs. W need not be finite. -/
theorem saturation [Fintype I] {m : I → W → Bool} (h : Closed U)
    (lo : Lower U (Fintype.card I)) (hm : Valid U m) (hc : Covers m)
    (v : I → Bool) (hv : v ≠ blank I) : ∃ w, col m w = v := by
  classical
  obtain ⟨j,hj⟩ := pivot hv
  by_contra absent
  have bad := lo _ _ (valid_reduction h hm v j) (keep hc hj absent)
  exact (Nat.not_le_of_gt (Fintype.card_subtype_lt (p := fun i => i ≠ j)
    (x := j) (fun ne => ne rfl))) bad

section Finite
variable [Fintype W] [Fintype I] [DecidableEq I]

def reports (m : I → W → Bool) : Finset (I → Bool) := Finset.univ.image (col m)

def count (m : I → W → Bool) (v : I → Bool) : ℕ :=
  (Finset.univ.filter (fun w => col m w = v)).card

/-- If one fewer marking always misses at least t sites, every nonzero
report in the present cover occurs at least t times. -/
theorem multiplicity {m : I → W → Bool} (h : Closed U)
    (hm : Valid U m) (hc : Covers m) {t : ℕ}
    (loss : ∀ (J : Type) [Fintype J] [DecidableEq J] (a : J → W → Bool),
      Fintype.card J = Fintype.card I - 1 → Valid U a → t ≤ count a (blank J))
    (v : I → Bool) (hv : v ≠ blank I) : t ≤ count m v := by
  obtain ⟨j,hj⟩ := pivot hv
  have size : Fintype.card {i : I // i ≠ j} = Fintype.card I - 1 := by
    simpa only [Fintype.card_subtype_eq] using
      Fintype.card_subtype_compl (fun i : I => i = j)
  have q := loss _ _ size (valid_reduction h hm v j)
  have e : count (reduceBy m v j) (blank _) = count m v :=
    congrArg Finset.card (Finset.filter_congr (fun w _ => exact_loss hc hj w))
  exact e ▸ q

theorem upper {m : I → W → Bool} (hc : Covers m) :
    (reports m).card + 1 ≤ 2 ^ Fintype.card I := by
  have hz : blank I ∉ reports m := by
    intro eq
    obtain ⟨w,_,e⟩ := Finset.mem_image.mp eq
    exact hc w e
  rw [← Finset.card_insert_of_notMem hz]
  simpa only [Fintype.card_fun, Fintype.card_bool] using
    Finset.card_le_univ (insert (blank I) (reports m))

/-- Even a nonminimal description must use at least 2^d - 1 distinct reports. -/
theorem every_width (h : Closed U) (lo : Lower U d)
    {m : I → W → Bool} (hm : Valid U m) (hc : Covers m) :
    2 ^ d ≤ (reports m).card + 1 := by
  generalize en : Fintype.card I = n
  induction n using Nat.strong_induction_on generalizing I with
  | ind n ih =>
    by_cases full : ∀ v : I → Bool, v ≠ blank I → ∃ w, col m w = v
    · have eq : insert (blank I) (reports m) = Finset.univ := by
        apply Finset.eq_univ_of_forall
        intro v
        by_cases z : v = blank I
        · exact Finset.mem_insert.mpr (.inl z)
        obtain ⟨w,ew⟩ := full v z
        exact Finset.mem_insert.mpr (.inr (Finset.mem_image.mpr ⟨w,Finset.mem_univ _,ew⟩))
      have count := Finset.card_insert_le (blank I) (reports m)
      rw [eq,Finset.card_univ,Fintype.card_fun,Fintype.card_bool] at count
      exact le_trans (Nat.pow_le_pow_right (by decide) (lo I m hm hc)) count
    · obtain ⟨v,hv⟩ := not_forall.mp full
      obtain ⟨nz,absent⟩ := not_imp.mp hv
      obtain ⟨j,hj⟩ := pivot nz
      have lt : Fintype.card {i : I // i ≠ j} < n := by
        rw [← en]
        exact Fintype.card_subtype_lt (x := j) (fun ne => ne rfl)
      have small := ih _ lt (valid_reduction h hm v j) (keep hc hj absent) rfl
      have eq : reports (reduceBy m v j) = (reports m).image (project v j) := by
        unfold reports
        rw [Finset.image_image]
        rfl
      rw [eq] at small
      exact le_trans small (Nat.add_le_add_right Finset.card_image_le 1)

theorem exact_minimum (h : Closed U) (lo : Lower U (Fintype.card I))
    {m : I → W → Bool} (hm : Valid U m) (hc : Covers m) :
    (reports m).card + 1 = 2 ^ Fintype.card I :=
  Nat.le_antisymm (upper hc) (every_width h lo hm hc)

end Finite
end CriticalCover

#print axioms CriticalCover.exact_loss
#print axioms CriticalCover.saturation
#print axioms CriticalCover.multiplicity
#print axioms CriticalCover.every_width
#print axioms CriticalCover.exact_minimum
