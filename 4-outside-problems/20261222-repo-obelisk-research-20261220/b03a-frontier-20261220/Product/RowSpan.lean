import Product.Rows

namespace Phantom.Product
open Matrix Finset Classical
noncomputable section
variable {Q M S R T : Type}

theorem pack_onto : Function.Surjective (pack (Q:=Q) (M:=M) (S:=S) (R:=R)) := by
  intro x
  refine ⟨(fun q s => x (.inl (q,s)), fun j r => x (.inr (j,r))), ?_⟩
  funext i
  cases i <;> rfl

/-- A physical word is a sum of the displayed rows with binary coefficients. -/
def Generated {I J : Type} [Fintype J] (rows : J → Vec I) (x : Vec I) : Prop :=
  ∃ w : Vec J, ∀ i, x i = ∑ j, rows j i * w j

theorem generated_iff_pair {I J : Type} [Fintype I] [Fintype J]
    (rows : J → Vec I) (x : Vec I) :
    Generated rows x ↔ ∃ w : Vec J, ∀ y : Vec I, x ⬝ᵥ y = w ⬝ᵥ (fun j => rows j ⬝ᵥ y) := by
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨w, ?_⟩
    intro y
    simp only [dotProduct, hw, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      by rw [mul_comm (rows i j), mul_assoc]
  · rintro ⟨w,hw⟩
    refine ⟨w, ?_⟩
    intro i
    have he := hw (Pi.single i 1)
    simp only [dotProduct_single, mul_one] at he
    rw [he, dotProduct]
    exact Finset.sum_congr rfl (fun _ _ => mul_comm _ _)

variable [Fintype Q] [Fintype M] [Fintype S] [Fintype R]
variable (C : Base S R T) (B : Matrix M Q F) (P : Set Q)

omit [Fintype M] in
theorem xgenerated_iff (p : Word Q M S R) :
    Generated (xrow C B) (pack p) ↔ ∃ t, p = d₃ C B t := by
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨fun q r => w (q,r), pack_inj ?_⟩
    funext i
    rw [hw, ← xrow_boundary]
  · rintro ⟨t,rfl⟩
    exact ⟨fun qr => t qr.1 qr.2, fun i => (xrow_boundary C B t i).symm⟩

theorem xlogical_rows (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    (p : Word Q M S R) :
    XLogical C B p ↔ (∀ i, zrow C B P i ⬝ᵥ pack p = 0) ∧ ¬ Generated (xrow C B) (pack p) := by
  rw [zrow_cycles C B P hd, xgenerated_iff, XLogical]

theorem xorth_iff (z : Word Q M S R) :
    (∀ t, pair z (d₃ C B t) = 0) ↔ (∀ i, xrow C B i ⬝ᵥ pack z = 0) := by
  constructor
  · intro hz i
    have hg : Generated (xrow C B) (xrow C B i) := by
      refine ⟨Pi.single i 1, ?_⟩
      intro j
      simp [Pi.single_apply]
    obtain ⟨x,hx⟩ := pack_onto (xrow C B i)
    rw [← hx] at hg ⊢
    obtain ⟨t,rfl⟩ := (xgenerated_iff C B x).mp hg
    rw [dotProduct_comm, pack_pair, hz]
  · intro hz t
    have hg := (xgenerated_iff C B (d₃ C B t)).mpr ⟨t, rfl⟩
    obtain ⟨w,hw⟩ := (generated_iff_pair _ _).mp hg
    rw [← pack_pair, dotProduct_comm, hw]
    simp [hz]

theorem zlogical_rows [Fintype T]
    (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    (z : Word Q M S R) :
    ZLogical C B z ↔ (∀ i, xrow C B i ⬝ᵥ pack z = 0) ∧ ¬ Generated (zrow C B P) (pack z) := by
  rw [zlogical_iff_marked C B P hd, xorth_iff, generated_iff_pair]
  apply and_congr_right
  intro _
  apply not_congr
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨pack w, ?_⟩
    intro y
    obtain ⟨p,rfl⟩ := pack_onto y
    simp_rw [zrow_syndrome, pack_pair, hw]
  · rintro ⟨w,hw⟩
    obtain ⟨v,rfl⟩ := pack_onto w
    refine ⟨v, ?_⟩
    intro p
    have h := hw (pack p)
    simp_rw [zrow_syndrome, pack_pair] at h
    exact h

end
end Phantom.Product
