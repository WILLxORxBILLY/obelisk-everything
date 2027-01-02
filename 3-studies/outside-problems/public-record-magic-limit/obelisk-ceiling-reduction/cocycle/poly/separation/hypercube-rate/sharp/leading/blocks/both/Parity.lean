import AllBlocks
open Finset Filter Topology
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

lemma phaseBool (b : Bool) : signZ (!b) = -signZ b := by cases b <;> simp [signZ]
lemma phaseSq (b : Bool) : signZ b * signZ b = 1 := by cases b <;> simp [signZ]

def plane (a : D) := if Odd (Fintype.card D) then (univ : Finset (X D))
  else univ.filter (fun x : X D => x a = true)

lemma planeOdd (a : D) (y : X D) : Odd ((hood y).filter (· ∈ plane a)).card := by
  unfold plane
  split_ifs with p
  · simpa [deg] using p
  have e : Even (Fintype.card D) := Nat.not_odd_iff_even.mp p
  have c : ((hood y).filter (· ∈ univ.filter (fun x : X D => x a = true))).card =
      (univ.filter fun i : D => flip y i a = true).card := by
    rw [hood,filter_image,card_image_of_injective _ (inj y)]
    simp
  rw [c]
  cases h : y a
  · rw [show (univ.filter fun i : D => flip y i a = true) = {a} by
          ext i; by_cases z : i = a <;> simp [flip,z,h]]
    simp
  · rw [show (univ.filter fun i : D => flip y i a = true) = univ.erase a by
          ext i; by_cases z : i = a <;> simp [flip,z,h],
          card_erase_of_mem (mem_univ _),card_univ]
    have t := Fintype.card_pos_iff.mpr (show Nonempty D from ⟨a⟩)
    obtain ⟨k,hk⟩ := e
    exact ⟨k-1,by omega⟩

def invBits (z : Bits D) : Bits D := fun x => !z x
def tag (a : D) (z : Bits D) := ∏ i ∈ plane a, signZ (z i)
def scalar (a : D) : ℂ := if Even (plane a).card then 1 else Complex.I
def rev (a : D) (u : Ket D) : Ket D :=
  WithLp.toLp 2 fun z => scalar a * tag a z * u (invBits z)

lemma tagSq (a : D) (z : Bits D) : tag a z * tag a z = 1 := by
  simp [tag,← prod_mul_distrib,phaseSq]
lemma tagShift (a : D) (y : X D) (z : Bits D) : tag a (shift y z) = -tag a z := by
  have e (i) : signZ (shift y z i) =
      (if i ∈ hood y then (-1:ℂ) else 1) * signZ (z i) := by
    by_cases h : i ∈ hood y <;> simp [shift,h,phaseBool]
  have t := planeOdd a y
  rw [filter_mem_eq_inter,inter_comm] at t
  simp only [tag,e,prod_mul_distrib,← prod_filter,filter_mem_eq_inter,prod_const,
    t.neg_one_pow,neg_one_mul]

lemma tagInv (a : D) (z : Bits D) : scalar a * tag a z * (scalar a * tag a (invBits z)) = 1 := by
  have e : tag a (invBits z) = (-1:ℂ)^(plane a).card * tag a z := by
    simp only [tag,invBits,phaseBool,prod_neg]
  rw [e]
  have h : scalar a ^ 2 * (-1:ℂ)^(plane a).card = 1 := by
    unfold scalar
    split_ifs with b
    · simp [b.neg_one_pow]
    · simp [(Nat.not_even_iff_odd.mp b).neg_one_pow]
  calc
    _ = (scalar a ^ 2 * (-1:ℂ)^(plane a).card)*(tag a z * tag a z) := by ring
    _ = _ := by rw [h,tagSq,one_mul]

lemma twiceRev (a : D) (u : Ket D) : rev a (rev a u) = u := by
  ext z
  simp only [rev,PiLp.toLp_apply,
    show invBits (invBits z) = z by funext i; simp [invBits]]
  rw [← mul_assoc,tagInv,one_mul]

lemma anti (a : D) (i : Site D) (u : Ket D) : P i (rev a u) = -rev a (P i u) := by
  have h : ∀ z, invBits (shift i.2 z) = shift i.2 (invBits z) := by
    intro z; funext j
    by_cases b : j ∈ hood i.2 <;> simp [invBits,shift,b]
  ext z
  cases e : i.1 <;> simp [P,rev,e,tagShift,h,invBits,phaseBool,mul_left_comm,mul_assoc]

lemma revIsom (a : D) (u v : Ket D) : ⟪rev a u,rev a v⟫_ℂ = ⟪u,v⟫_ℂ := by
  have p : Function.Involutive (invBits (D := D)) := by
    intro z; funext i; simp [invBits]
  rw [dot,dot]
  apply Fintype.sum_equiv (Equiv.mk _ _ p p)
  intro z
  have b : conj (tag a z) = tag a z := by
    unfold tag
    rw [map_prod]
    exact prod_congr rfl fun i _ => by cases e : z i <;> simp [signZ]
  have s : scalar a * conj (scalar a) = 1 := by unfold scalar; split <;> simp
  simp only [rev,PiLp.toLp_apply,map_mul,b]
  calc
    _ = (scalar a * conj (scalar a)) * (tag a z * tag a z) *
        (v (invBits z)*conj (u (invBits z))) := by ring
    _ = _ := by rw [s,tagSq,one_mul,one_mul]; rfl

lemma revAdd (a : D) (u v : Ket D) : rev a (u+v) = rev a u + rev a v := by
  ext z; simp [rev,mul_add]
lemma revScale (a : D) (u : Ket D) (t : ℂ) : rev a (t • u) = t • rev a u := by
  ext z; simp [rev,mul_left_comm]
lemma pAdd (i : Site D) (u v : Ket D) : P i (u+v) = P i u + P i v := by
  ext z; cases e : i.1 <;> simp [P,e,mul_add]
lemma pScale (i : Site D) (u : Ket D) (t : ℂ) : P i (t • u) = t • P i u := by
  ext z; cases e : i.1 <;> simp [P,e,mul_left_comm]
lemma pp (i : Site D) (u : Ket D) : P i (P i u) = u := by
  ext z; cases e : i.1 <;> simp [P,e,← mul_assoc,phaseSq]

lemma pNeg (i : Site D) (u : Ket D) : P i (-u) = -P i u := by
  simpa using pScale i u (-1)
lemma revNeg (a : D) (u : Ket D) : rev a (-u) = -rev a u := by
  simpa using revScale a u (-1)

lemma revNorm (a : D) (u : Ket D) : ‖rev a u‖ = ‖u‖ := by
  have e := revIsom a u u
  rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K] at e
  have q : ‖rev a u‖^2 = ‖u‖^2 := by exact_mod_cast e
  nlinarith [norm_nonneg (rev a u), norm_nonneg u]

lemma splitPay (a : D) (w : Law D) (u : Ket D) :
    4 * payoff w u ≤ payoff w (u+rev a u) + payoff w (u + -rev a u) := by
  have pt (i j : Site D) :
      4*corr u i j ≤ corr (u+rev a u) i j + corr (u + -rev a u) i j := by
    have z : ⟪P i (u+rev a u),P j (u+rev a u)⟫_ℂ +
        ⟪P i (u + -rev a u),P j (u + -rev a u)⟫_ℂ = 4*⟪P i u,P j u⟫_ℂ := by
      simp only [pAdd,pNeg,anti,neg_neg,inner_add_left,inner_add_right,inner_neg_left,
        inner_neg_right,revIsom]
      ring
    unfold corr
    have h := norm_add_le ⟪P i (u+rev a u),P j (u+rev a u)⟫_ℂ
      ⟪P i (u + -rev a u),P j (u + -rev a u)⟫_ℂ
    rwa [z,norm_mul,Complex.norm_ofNat] at h
  unfold payoff
  simp only [mul_sum,← sum_add_distrib]
  apply sum_le_sum
  intro i _
  apply sum_le_sum
  intro j _
  rw [← mul_add,mul_left_comm]
  exact mul_le_mul_of_nonneg_left (pt i j) (w.nn _ _)

lemma signSector (a : D) (w : Law D) (u : Ket D) (b : ℝ)
    (h : b*‖u‖^2 < payoff w u) :
    ∃ (s : ℂ) (v : Ket D), (s=1 ∨ s= -1) ∧ rev a v = s • v ∧ b*‖v‖^2 < payoff w v := by
  have e : ‖u+rev a u‖^2 + ‖u + -rev a u‖^2 = 4*‖u‖^2 := by
    rw [← sub_eq_add_neg, norm_add_sq_real,norm_sub_sq_real,revNorm]; ring
  by_cases p : b*‖u+rev a u‖^2 < payoff w (u+rev a u)
  · exact ⟨1,_,Or.inl rfl,by rw [revAdd,twiceRev,one_smul,add_comm],p⟩
  · refine ⟨-1,u + -rev a u,Or.inr rfl,?_,?_⟩
    · rw [revAdd,revNeg,twiceRev,neg_one_smul]; abel
    · linarith only [p,splitPay a w u,h,congrArg (fun x : ℝ => b*x) e]
end Cube.Both
