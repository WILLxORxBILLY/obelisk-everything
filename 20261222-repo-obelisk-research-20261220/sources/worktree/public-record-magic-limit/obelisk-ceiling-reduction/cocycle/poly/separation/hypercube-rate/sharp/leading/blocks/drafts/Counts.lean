import Leading
open Finset
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [DecidableEq B]
def part (f : X D → B) (y : X D) (l : B) := (hood y).filter (fun x => f x = l)
def friends (f : X D → B) (x : X D) := univ.filter fun i => f i = f x

lemma revH {x y : X D} (h : x ∈ hood y) : y ∈ hood x :=
  (near _ _).mpr ((incSym _ _).mp ((near _ _).mp h))

def quiet (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (x : X D) :=
  (hood x).filter fun y => 1 - b y (f x)^2 ≤ t

def discarded (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (L : ℕ) (y : X D) :=
  (hood y).filter fun x => L < (part f y (f x)).card ∨
    (y ∈ quiet f b t x ∧ (quiet f b t x).card ≤ 2)

theorem discardedBound (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (L K : ℕ)
    (cap : ∀ x, (friends f x).card ≤ K) :
    L * loss (discarded f b t L) ≤ (2*(K:ℝ)+2*L)*Fintype.card (X D) := by
  let bad := discarded f b t L
  let mates := fun x => (friends f x).erase x
  let few := fun x => if (quiet f b t x).card ≤ 2 then quiet f b t x else ∅
  have pt (x y : X D) : (if x ∈ bad y then L else 0) ≤
      (∑ z ∈ mates x, if y ∈ hood x ∩ hood z then 1 else 0) +
      (if y ∈ few x then L else 0) := by
    split_ifs with h h' <;> try omega
    obtain ⟨a,d⟩ := mem_filter.mp h
    rcases d with d|⟨d,e⟩
    · have m : (part f y (f x)).erase x ⊆
          (mates x).filter (fun z => y ∈ hood x ∩ hood z) := by
        intro z hz
        obtain ⟨ne,hz⟩ := mem_erase.mp hz
        obtain ⟨c,e⟩ := mem_filter.mp hz
        exact mem_filter.mpr ⟨mem_erase.mpr ⟨ne,mem_filter.mpr ⟨mem_univ _,e⟩⟩,
          mem_inter.mpr ⟨revH a,revH c⟩⟩
      have p := card_le_card m
      rw [card_erase_of_mem (show x ∈ part f y (f x) from mem_filter.mpr ⟨a,rfl⟩)] at p
      simp only [sum_boole,Nat.cast_id]
      omega
    · exact (h' (by simp [few,e,d])).elim
  have total (x : X D) : (∑ y, if x ∈ bad y then L else 0) ≤ 2*K+2*L := by
    refine (sum_le_sum (s := univ) (fun y _ => pt x y)).trans ?_
    rw [sum_add_distrib,sum_comm]
    apply Nat.add_le_add
    · simp only [sum_boole,filter_mem_eq_inter,univ_inter,Nat.cast_id]
      have z := sum_le_card_nsmul (mates x) (fun i => (hood x ∩ hood i).card) 2
        (fun i hi => hoodOverlap x i (Ne.symm (mem_erase.mp hi).1))
      simp only [smul_eq_mul] at z
      exact z.trans (by rw [mul_comm]; exact Nat.mul_le_mul_left _ ((card_le_card (erase_subset _ _)).trans (cap x)))
    · rw [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,smul_eq_mul]
      exact Nat.mul_le_mul_right _ (by unfold few; split; assumption; simp)
  have z := sum_le_sum (s := univ) fun x _ => total x
  rw [sum_comm] at z
  simp only [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,smul_eq_mul,card_univ,
    ← sum_mul] at z
  unfold loss
  rw [mul_comm, mul_comm (2*(K:ℝ)+2*L)]
  exact_mod_cast z
