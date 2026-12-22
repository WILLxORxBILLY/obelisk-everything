import Obelisk
import Graph
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
namespace Reduction
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000
variable {n m : ℕ} {ι : Type} {a : ι → Op n} {A B : ι} {S : Node → ι}

structure Rules (a : ι → Op n) (A B : ι) (S : Node → ι) : Prop where
  inv : ∀ x, a x * a x = 1
  ab : a A * a B = -(a B * a A)
  left : ∀ i, a (S i)*a A = a A*a (S i)
  right : ∀ i, a (S i)*a B = a B*a (S i)
  edge : ∀ i j, (i,j) ∈ edges → a (S i)*a (S j) = -(a (S j)*a (S i))

-- Positive triples give the product and both orders. W0 is the only output
-- shared across edges. Its reverse equation is negative.
structure Rows (a : ι → Op n) (A B : ι) (S U V : Node → ι) (W : Node → Node → ι) : Prop where
  inv : ∀ x, a x * a x = 1
  u : ∀ i, a A*a (S i) = a (U i) ∧ a (S i)*a A = a (U i)
  v : ∀ i, a B*a (S i) = a (V i) ∧ a (S i)*a B = a (V i)
  w : ∀ i j, (i,j) ∈ edges → a (U i)*a (V j) = a (W i j) ∧ a (V j)*a (U i) = a (W i j)
  neg : a (U 2)*a (V 0) = -a (W 0 2) ∧ a (V 0)*a (U 2) = -a (W 0 2)

theorem normalize {U V : Node → ι} {W : Node → Node → ι}
    (s : Rows a A B S U V W) : Rules a A B S := by
  have l (i) := (s.u i).2.trans (s.u i).1.symm
  have r (i) := (s.v i).2.trans (s.v i).1.symm
  have pair (i j) : a (U i)*a (V j) = a A*a B*(a (S i)*a (S j)) := by
    rw [← (s.u i).1,← (s.v j).1,Matrix.mul_assoc,← Matrix.mul_assoc (a (S i)),r,
      Matrix.mul_assoc (a B),Matrix.mul_assoc]
  have rev (i j) : a (V j)*a (U i) = a B*a A*(a (S j)*a (S i)) := by
    rw [← (s.u i).1,← (s.v j).1,Matrix.mul_assoc,← Matrix.mul_assoc (a (S j)),l,
      Matrix.mul_assoc (a A),Matrix.mul_assoc]
  have h : a A*a B*(a (S 2)*a (S 0)) = -(a B*a A*(a (S 2)*a (S 0))) := by
    rw [← pair,← rev,s.neg.1,(s.w 0 2 (by decide +kernel)).2]
  have ab := congrArg (fun t => t*a (S 0)*a (S 2)) h
  simp only [Matrix.neg_mul,Matrix.mul_assoc,s.inv,Matrix.mul_one] at ab
  refine ⟨s.inv,ab,l,r,?_⟩
  intro i j e
  have t := (s.w i j e).1.trans (s.w i j e).2.symm
  rw [pair,rev,ab,Matrix.neg_mul] at t
  have g := congrArg (fun x => a A*(a B*x)) t
  simp only [Matrix.mul_neg,← Matrix.mul_assoc (a B) (a B),← Matrix.mul_assoc (a A) (a A),
    Matrix.mul_assoc (a B) (a A),s.inv,Matrix.one_mul] at g
  exact neg_eq_iff_eq_neg.mp g

inductive Term (a : ι → Op n) : Op n → Prop
  | gen (i : ι) : Term a (a i)
  | join {X Y} (x : Term a X) (y : Term a Y) (c : ℂ) : Term a (c • (X*Y))
theorem words (inv : ∀ x, a x*a x = 1)
    (irr : ObeliskV6.Analysis.DetectorTransfer.Irreducible a) (cen : Central a) {X Y : Op n}
    (x : Term a X) (y : Term a Y) : ∃ p, X*Y = signed p (Y*X) := by
  induction x with
  | gen i =>
    induction y with
    | gen j =>
      rcases sign_commutation inv irr cen i j with h|h
      · exact ⟨false,h.2⟩
      exact ⟨true,h.2⟩
    | join _ _ c h l =>
      obtain ⟨_,hx⟩ := h
      obtain ⟨_,hy⟩ := l
      exact ⟨_,reverse_sign (combine_sign (reverse_sign hx) (reverse_sign hy) c)⟩
  | join _ _ c h l =>
    obtain ⟨_,hx⟩ := h
    obtain ⟨_,hy⟩ := l
    exact ⟨_,combine_sign hx hy c⟩

theorem blockCost (hn : 0 < n) (s : Rules a A B S)
    (irr : ObeliskV6.Analysis.DetectorTransfer.Irreducible a) (cen : Central a) : 8 ≤ n := by
  let V := {X : Invol n // Term a X.val}
  let T (X : V) := X.val.val
  let b (X Y : V) := exchangeBit (T X) (T Y)
  have sq (X : V) : T X * T X = 1 := X.val.property
  have sign (X Y : V) : T X * T Y = signed (b X Y) (T Y * T X) := by
    obtain ⟨p,h⟩ := words s.inv irr cen X.property Y.property
    rw [show b X Y = p from bit_of_sign hn (sq X) (sq Y) h]
    exact h
  let plus (X Y : V) : V :=
    ⟨⟨twistProduct (T X) (T Y),twist_square X.val Y.val (sign X Y)⟩,
      .join X.property Y.property _⟩
  let g (i : ι) : V := ⟨⟨a i,s.inv i⟩,.gen i⟩
  apply cost b plus _ _ _ (spectrum_of_matrices hn T sq sign) (g A) (g B) (fun i => g (S i))
  · exact bit_of_sign hn (s.inv A) (s.inv B) (p := true) s.ab
  · exact fun i => bit_of_sign hn (s.inv _) (s.inv _) (p := false) (s.left i)
  · exact fun i => bit_of_sign hn (s.inv _) (s.inv _) (p := false) (s.right i)
  · exact fun i j h => bit_of_sign hn (s.inv _) (s.inv _) (p := true) (s.edge i j h)
  · exact fun X Y => bit_of_sign hn (sq X) (sq Y) (reverse_sign (sign Y X))
  · exact fun X => bit_of_sign hn (sq X) (sq X) (p := false) rfl
  · exact fun X Y Z => bit_of_sign hn (sq (plus X Y)) (sq Z)
      (combine_sign (sign X Z) (sign Y Z) _)

theorem compress (s : Rules a A B S) {b : ι → Op m} (V : State n m)
    (iso : Vᴴ * V = 1) (inter : ∀ i, a i * V = V * b i) : Rules b A B S := by
  have pair (x y) : Vᴴ * (a x * a y * V) = b x * b y := by
    rw [Matrix.mul_assoc,inter,← Matrix.mul_assoc (a x),inter,Matrix.mul_assoc V,
      ← Matrix.mul_assoc Vᴴ,iso,Matrix.one_mul]
  refine ⟨fun x => ?_,?_,fun i => ?_,fun i => ?_,fun i j h => ?_⟩
  · rw [← pair,s.inv,Matrix.one_mul,iso]
  · rw [← pair,← pair,s.ab,Matrix.neg_mul,Matrix.mul_neg]
  · rw [← pair,← pair,s.left]
  · rw [← pair,← pair,s.right]
  · rw [← pair,← pair,s.edge i j h,Matrix.neg_mul,Matrix.mul_neg]

theorem centralBound (hn : 0 < n) (s : Rules a A B S) (cen : Central a) : 8 ≤ n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases irr : ObeliskV6.Analysis.DetectorTransfer.Irreducible a
    · exact blockCost hn s irr cen
    unfold ObeliskV6.Analysis.DetectorTransfer.Irreducible at irr
    push Not at irr
    obtain ⟨L,stable,nz,nt⟩ := irr
    have hs : 0 < Module.finrank ℂ L := Nat.pos_of_ne_zero (mt Submodule.finrank_eq_zero.mp nz)
    have lt : Module.finrank ℂ L < n := by
      have le := Submodule.finrank_le L
      have ne := mt (Submodule.eq_top_of_finrank_eq (S := L)) nt
      simpa only [Module.finrank_pi,Fintype.card_fin] using lt_of_le_of_ne le ne
    obtain ⟨U,hu,hr⟩ := columns L
    obtain ⟨b,hb⟩ := restrict stable hu hr
    exact le_trans (ih _ lt hs (compress s U hu hb) (central_block U hu hb cen)) lt.le

theorem smallLower {U V : Node → ι} {W : Node → Node → ι} (hn : 0 < n)
    (s : Rows a A B S U V W) (cen : Central a) : 8 ≤ n :=
  centralBound hn (normalize s) cen

def price (full : Bool) := if full then 8 else 4
theorem repair :
    (¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → ℕ, ∀ b : Bool, f ⟨(),b,rfl⟩ = price b) ∧
    (∃ f : Bool → ℕ, ∀ b, f b = price b) := by
  refine ⟨fun h => ?_,price,fun _ => rfl⟩
  have t := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) price).mp h false true rfl
  exact (by decide : price false ≠ price true) t

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms normalize
#print axioms words
#print axioms blockCost
#print axioms compress
#print axioms centralBound
#print axioms smallLower
#print axioms repair
end
end Reduction
