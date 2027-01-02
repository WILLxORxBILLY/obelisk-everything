import Gauge
import Frontier
open Finset
noncomputable section
namespace Cube.Front
variable {D : Type} [DecidableEq D] [Fintype D]
def star (i : X D) := insert i (hood i)
lemma starSize (i : X D) : (star i).card = Fintype.card D + 1 := by
  have e : i ∉ hood i := by
    rintro h
    obtain ⟨j,_,q⟩ := mem_image.mp h
    have a := congrFun q j
    cases b : i j <;> simp [flip,b] at a
  rw [star,card_insert_of_notMem e,deg]
lemma reverse (i j : X D) (h : i ∈ star j) : j ∈ star i := by
  rcases mem_insert.mp h with rfl|z
  · exact mem_insert_self .. 
  · exact mem_insert_of_mem (revH z)

def conflict (i : X D) := (star i).biUnion star
lemma self (i : X D) : i ∈ conflict i :=
  mem_biUnion.mpr ⟨i,mem_insert_self ..,mem_insert_self ..⟩
lemma rev (i j : X D) (h : i ∈ conflict j) : j ∈ conflict i := by
  obtain ⟨z,a,b⟩ := mem_biUnion.mp h
  exact mem_biUnion.mpr ⟨z,reverse _ _ b,reverse _ _ a⟩
lemma degBound (i : X D) : (conflict i).card ≤ (Fintype.card D + 1)^2 := by
  exact card_biUnion_le.trans (by simp [starSize,sq])

def good (S : Finset (X D)) := ∀ i ∈ S, ∀ j ∈ S, i ≠ j → j ∉ conflict i
open scoped Classical

lemma fresh (S : Finset (X D)) (s : good S) :
    univ \ S.biUnion conflict ⊆ ready good S := by
  intro i hi
  have z := (mem_sdiff.mp hi).2
  have e (j) (h : j ∈ S) : i ∉ conflict j := fun u => z (mem_biUnion.mpr ⟨j,h,u⟩)
  refine mem_filter.mpr ⟨mem_univ _,fun h => e _ h (self i),?_⟩
  intro a ha b hb ne
  rcases mem_insert.mp ha with rfl|a'
  · rcases mem_insert.mp hb with rfl|b'
    · contradiction
    · exact fun u => e _ b' (rev _ _ u)
  · rcases mem_insert.mp hb with rfl|b'
    · exact e _ a'
    · exact s _ a' _ b' ne

def realCube (a : X D → X D → ℝ) : Table (X D) := fun S i =>
    ∑ j ∈ star i, a i j * ∏ l ∈ (star j).erase i, (if l ∈ S then (-1:ℝ) else 1)

lemma stable (a : X D → X D → ℝ) (S : Finset (X D)) (i : X D)
    (_ : i ∉ S) (h : good (insert i S)) : realCube a S i = realCube a ∅ i := by
  unfold realCube
  refine sum_congr rfl fun j hj => congrArg (a i j * ·) (prod_congr rfl fun l hl => ?_)
  obtain ⟨e,u⟩ := mem_erase.mp hl
  have n : l ∉ S := fun b => h i (mem_insert_self ..) l (mem_insert_of_mem b) e.symm
    (mem_biUnion.mpr ⟨j,hj,u⟩)
  simp [n]

theorem componentBarrier (a : X D → X D → ℝ) (k : ℕ) (b C : ℝ)
    (cap : 0 ≤ C) (pos : 0 ≤ b)
    (enough : b + k*((Fintype.card D:ℝ)+1)^2*C ≤
      ∑ i, min C |realCube a ∅ i|) :
    ∃ f : Finset (X D) → ℝ, (∀ S, |f S| ≤ 1) ∧ b^k ≤ run (realCube a) f k ∅ := by
  refine certificate good _ (by simp [good]) (fun _ _ sub h i hi j hj => h i (sub hi) j (sub hj))
    (stable a) k b pos ?_
  intro S size g
  let B := S.biUnion conflict
  let t := fun i => min C |realCube a ∅ i|
  have ct : B.card ≤ k*(Fintype.card D+1)^2 := by
    refine card_biUnion_le.trans ((sum_le_sum fun i _ => degBound i).trans ?_)
    rw [sum_const,nsmul_eq_mul]
    exact Nat.mul_le_mul_right _ size.le
  have cost : ∑ i ∈ B, t i ≤ (k:ℝ)*((Fintype.card D:ℝ)+1)^2*C := by
    refine (sum_le_sum fun i (_ : i ∈ B) => min_le_left C |realCube a ∅ i|).trans ?_
    rw [sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast ct) cap
  have part : ∑ i ∈ univ \ B, t i + ∑ i ∈ B, t i = ∑ i, t i := sum_sdiff (subset_univ B)
  have m : b ≤ ∑ i ∈ univ \ B, t i := by
    change b + _ ≤ ∑ i, t i at enough
    linarith only [part,enough,cost]
  exact m.trans ((sum_le_sum fun i _ => min_le_right C |realCube a ∅ i|).trans
    (sum_le_sum_of_subset_of_nonneg (fresh S g) (by intros; positivity)))

theorem positiveOrigin (D : Type) [Fintype D] [DecidableEq D] (k : ℕ)
    (size : 2*k*(Fintype.card D+1)^2 ≤ Fintype.card (X D)) :
    ∃ f : Finset (X D) → ℝ, (∀ S, |f S| ≤ 1) ∧
      ((Fintype.card (X D):ℝ)*(Fintype.card D+1:ℝ)/2)^k ≤
        run (realCube (fun _ _ => 1)) f k ∅ := by
  let r := (Fintype.card D:ℝ)+1
  refine componentBarrier _ k _ r (by unfold r; positivity) (by positivity) ?_
  have e (i : X D) : realCube (fun _ _ => 1) ∅ i = r := by simp [realCube,starSize,r]
  simp only [e,abs_of_nonneg (show 0 ≤ r by unfold r; positivity),min_self,sum_const,card_univ,
    nsmul_eq_mul]
  have h : 2*(k:ℝ)*r^2 ≤ Fintype.card (X D) := by unfold r; exact_mod_cast size
  change _ * r / 2 + _ * r^2 * r ≤ _
  linarith only [mul_le_mul_of_nonneg_right h (show 0 ≤ r by unfold r; positivity)]
end Cube.Front
