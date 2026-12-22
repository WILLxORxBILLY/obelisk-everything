import OneInput
import Terms

/-! The four names with both possible reversals already generate the
whole input. Pair interactions refer to positions in a finite collection. -/
namespace Forcing.Reconstruction.Copies
noncomputable section

abbrev Entry := Fin 4 × Bool
def axis (i : Fin 4) : Bag := ![isMark,isntMark,bothMark,neitherMark] i
def opposite (u : Entry) : Entry := (u.1,!u.2)
def signed (u : Entry) : Bag := if u.2 then -axis u.1 else axis u.1

theorem signed_opposite (u : Entry) : signed (opposite u) = -signed u := by
  rcases u with ⟨i,b⟩; cases b <;> simp [signed,opposite]

theorem initial (i : Fin 4) (m : ℤ) : ∃ xs, pack signed xs = m • axis i := by
  have rep (u : Entry) (n : ℕ) : pack signed (List.replicate n u) = (n:ℤ) • signed u := by
    induction n with
    | zero => simp [pack]
    | succ n h => rw [List.replicate_succ,pack,h,Nat.cast_succ,add_smul,one_smul,add_comm]
  cases m with
  | ofNat n => exact ⟨_,rep (i,false) n⟩
  | negSucc n =>
    refine ⟨List.replicate (n+1) (i,true),?_⟩
    rw [rep]
    rw [show signed (i,true) = -axis i from rfl,smul_neg,← neg_smul]
    rfl

theorem generate : Function.Surjective (pack signed) := by
  intro v
  obtain ⟨a,ea⟩ := initial 0 (v 0)
  obtain ⟨b,eb⟩ := initial 1 (v 1)
  obtain ⟨c,ec⟩ := initial 2 (v 2)
  obtain ⟨d,ed⟩ := initial 3 (v 3)
  refine ⟨a++b++c++d,?_⟩
  rw [append_pack,append_pack,append_pack,ea,eb,ec,ed]
  funext i; fin_cases i <;> simp [axis,isMark,isntMark,bothMark,neitherMark]

theorem compressed {T : Bag → Bag} (least : Least T) {z : Bag} (nz : z ≠ 0)
    {w : Bag → ℝ} :
    (Pairs opposite signed w ∧ Duplicate T z w) ↔
      ∃ c : ℝ, ∀ v, w v - w 0 = c * ‖amplitude (antipode (realize z)) v‖^2 :=
  one_input_born least signed_opposite generate nz

/-- The same one-input test alone leaves a different answer possible. -/
theorem duplicate_alone {z : Bag} (nz : z ≠ 0) :
    ∃ w : Bag → ℝ, Duplicate H z w ∧ ¬ Once H z w := by
  obtain ⟨W,test,_,no⟩ := Unary.for_label nz {1,2,0}
  have cast (v : Bag) : (Unary.natCount z v:ℝ) = (count z v:ℝ) := by
    rw [← Int.cast_natCast]
    exact congrArg (fun t : ℤ => (t:ℝ)) (Int.toNat_of_nonneg (count_nonneg _ _))
  have g : Once H z (fun v => (count z v:ℝ)) := by
    apply one_label.mpr; intro x y
    simp only [← Int.cast_add,count_law]
  have dbl (v : Bag) : Unary.natCount z (z+H v) = 2 * Unary.natCount z v := by
    have a := g v 0
    rw [add_zero,sub_zero,hz] at a
    apply Nat.cast_injective (R := ℝ)
    rw [Nat.cast_mul,Nat.cast_ofNat,cast,cast]
    simp only [count_zero,Int.cast_zero] at a; linarith
  refine ⟨W,?_,?_⟩
  · intro v
    let t : ℕ → Bag := fun i => if i = 0 then z + H v else if i = 1 then 0 else v
    let r : ℕ → ℝ := fun i => if i = 2 then -2 else 1
    have a := test v {0,1,2} t r
    simp only [Finset.mem_insert,Finset.mem_singleton] at a
    have b (i : ℕ) (hi : i = 0 ∨ i = 1 ∨ i = 2) :
        ∃ c, (c = 1 ∨ c = 2 ∨ c = 0) ∧ Unary.natCount z (t i) = c * Unary.natCount z v := by
      rcases hi with rfl|rfl|rfl
      · exact ⟨2,by simp,by simpa [t] using dbl v⟩
      · exact ⟨0,by simp,by simp [t,Unary.natCount,count_zero]⟩
      · exact ⟨1,by simp,by simp [t]⟩
    specialize a b
    norm_num [t,r,dbl,show Unary.natCount z 0 = 0 by simp [Unary.natCount,count_zero]] at a
    apply (show W (z+H v) + W 0 = W v + W v from by linarith)
  · intro h
    obtain ⟨c,e⟩ := gain nz (one_label.mp h)
    apply no
    refine ⟨c/2,W 0,fun v => ?_⟩
    have t := e v
    unfold response at t
    rw [count_real]
    linarith

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.generate
#print axioms Forcing.Reconstruction.Copies.compressed
#print axioms Forcing.Reconstruction.Copies.duplicate_alone
