import Unary
import Once

/-! Every finite one-input expression built from a detector label, the
input, signed union, reversal and filling/erasing has just one count factor. -/
namespace Forcing.Reconstruction.Copies.Unary

inductive Term where
  | input
  | label
  | merge (u v : Term)
  | reverse (u : Term)
  | fill (u : Term)
deriving DecidableEq

def eval (z x : Bag) : Term → Bag
  | .input => x
  | .label => z
  | .merge u v => eval z x u + eval z x v
  | .reverse u => -eval z x u
  | .fill u => H (eval z x u)

def coefficients : Term → ℤ × ℤ
  | .input => (1,0)
  | .label => (0,0)
  | .merge u v => coefficients u + coefficients v
  | .reverse u => -coefficients u
  | .fill u => (-2 * (coefficients u).2, (coefficients u).1)

def factor (u : Term) : ℕ :=
  ((coefficients u).1^2 + 2*(coefficients u).2^2).toNat

private def A (z v : Bag) := dot_raw (flipPair z) v
private def B (z v : Bag) := dot_raw (H (flipPair z)) v

private theorem fill_pair (z u : Bag) :
    A z (H u) = -B z u ∧ B z (H u) = 2*A z u := by
  constructor <;> simp [A,B,dot_raw,flipPair,H] <;> ring

private theorem calc_pair (z x : Bag) (v : Term) :
    A z (eval z x v) = (coefficients v).1 * A z x - (coefficients v).2 * B z x ∧
    B z (eval z x v) = (coefficients v).1 * B z x + 2*(coefficients v).2 * A z x := by
  induction v with
  | input => simp [eval,coefficients]
  | label => simp [eval,coefficients,A,B,dot_raw,flipPair,H]; constructor <;> ring
  | merge u v i j =>
    have a (x y) : A z (x+y) = A z x + A z y := by simp only [A,dot_raw,Pi.add_apply]; ring
    have b (x y) : B z (x+y) = B z x + B z y := by simp only [B,dot_raw,Pi.add_apply]; ring
    simp only [eval,a,b,i.1,i.2,j.1,j.2,coefficients,Prod.fst_add,Prod.snd_add]
    constructor <;> ring
  | reverse u i =>
    have a (x) : A z (-x) = -A z x := by simp only [A,dot_raw,Pi.neg_apply]; ring
    have b (x) : B z (-x) = -B z x := by simp only [B,dot_raw,Pi.neg_apply]; ring
    simp only [eval,a,b,i.1,i.2,coefficients,Prod.fst_neg,Prod.snd_neg]
    constructor <;> ring
  | fill u i =>
    rw [eval,(fill_pair z _).1,(fill_pair z _).2,i.1,i.2]
    simp only [coefficients]; constructor <;> ring

theorem factorization (z x : Bag) (v : Term) :
    natCount z (eval z x v) = factor v * natCount z x := by
  apply Nat.cast_injective (R := ℤ)
  unfold natCount factor
  rw [Int.natCast_mul,Int.toNat_of_nonneg (count_nonneg _ _),
    Int.toNat_of_nonneg (by positivity : (0:ℤ) ≤ (coefficients v).1^2 + 2*(coefficients v).2^2),
    Int.toNat_of_nonneg (count_nonneg _ _)]
  change 2*A z (eval z x v)^2+B z (eval z x v)^2 = _ * (2*A z x^2 + B z x^2)
  rw [(calc_pair z x v).1,(calc_pair z x v).2]; ring

theorem insufficient {z : Bag} (nz : z ≠ 0) (terms : Finset Term) :
    ∃ W : Bag → ℝ, (¬ ∃ a b : ℝ, ∀ x, W x = a * (count z x : ℝ) + b) ∧
    ∀ (x : Bag) (I : Finset ℕ) (t : ℕ → Term) (r : ℕ → ℝ),
      (∀ i ∈ I, t i ∈ terms) →
      (∑ i ∈ I, r i * (natCount z (eval z x (t i)) : ℝ)) = 0 →
      (∑ i ∈ I, r i * W (eval z x (t i))) = 0 := by
  obtain ⟨W,test,_,no⟩ := for_label nz (terms.image factor)
  refine ⟨W,no,fun x I t r h => test x I (fun i => eval z x (t i)) r ?_⟩
  exact fun i hi => ⟨_,Finset.mem_image_of_mem factor (h i hi),factorization _ _ _⟩

end Forcing.Reconstruction.Copies.Unary
#print axioms Forcing.Reconstruction.Copies.Unary.factorization
#print axioms Forcing.Reconstruction.Copies.Unary.insufficient
