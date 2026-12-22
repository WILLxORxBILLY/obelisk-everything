import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags

namespace Sheet
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.crossing_eq_and
abbrev K := ZMod 2

theorem oneBit : (¬ ∃ d : Unit → Bool, ∀ x : Bool, d () = x) ∧
    (∃ d : Bool → Bool, ∀ x : Bool, d x = x) := by
  constructor
  · rintro ⟨d,h⟩
    have e := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp
      ⟨fun y => d y.val, h⟩
    exact Bool.false_ne_true (e false true rfl)
  · exact ⟨id, fun _ => rfl⟩
#print axioms oneBit

theorem product (a b : Bool) : Obelisk.BinarySign.crossing a b = (a && b) :=
  Obelisk.BinarySign.crossing_eq_and a b
#print axioms product
open Matrix
variable {n k : Type} [Fintype n] [Fintype k]
theorem addRank (A B : Matrix n n K) : (A+B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  rw [Matrix.mulVecLin_add]
  apply le_trans (Submodule.finrank_mono (LinearMap.range_add_le _ _))
  exact Submodule.finrank_add_le_finrank_add_finrank _ _
#print axioms addRank

theorem common [DecidableEq n] (G : Matrix n n K) (U : Matrix n k K)
    (V : Matrix k n K) (sym : Gᵀ = G)
    (kill : (1-U*V)*G*(1-U*V)ᵀ = 0) :
    G.rank ≤ 2*(V*G).rank := by
  have e : G = U*(V*G) + (1-U*V)*(V*G)ᵀ*Uᵀ := by
    rw [Matrix.transpose_sub, Matrix.transpose_one, Matrix.transpose_mul,
      Matrix.mul_sub, Matrix.mul_one] at kill
    rw [Matrix.transpose_mul, sym, ← Matrix.mul_assoc (1-U*V) G Vᵀ, Matrix.mul_assoc _ Vᵀ Uᵀ,
      ← sub_eq_zero.mp kill, Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc U]
    abel
  calc
    G.rank = (U*(V*G) + (1-U*V)*(V*G)ᵀ*Uᵀ).rank := congrArg Matrix.rank e
    _ ≤ (U*(V*G)).rank + ((1-U*V)*(V*G)ᵀ*Uᵀ).rank := addRank _ _
    _ ≤ (V*G).rank + (V*G)ᵀ.rank :=
      Nat.add_le_add (rank_mul_le_right _ _)
        (le_trans (rank_mul_le_left _ _) (rank_mul_le_right _ _))
    _ = _ := by rw [rank_transpose, two_mul]
#print axioms common

theorem exhibited : ∃ G U V : Matrix (Fin 2) (Fin 2) K,
    G ≠ 0 ∧ Gᵀ = G ∧ (1-U*V)*G*(1-U*V)ᵀ = 0 :=
  ⟨1,1,1,one_ne_zero, by simp⟩
#print axioms exhibited

theorem impossible [DecidableEq n] (G : Matrix n n K) (U : Matrix n k K)
    (V : Matrix k n K) (sym : Gᵀ = G)
    (big : 2*(V*G).rank < G.rank) : (1-U*V)*G*(1-U*V)ᵀ ≠ 0 :=
  fun e => Nat.not_lt_of_ge (common G U V sym e) big
#print axioms impossible

theorem sameSheet {V : Type} [AddCommGroup V] [Module K V]
    (H : V →ₗ[K] V) (T : V →ₗ[K] V →ₗ[K] V)
    (sq : ∀ x, T x x = H x) (a x : V) :
    T (x+a) x = 0 ↔ (H + T a) x = 0 := by
  simp only [map_add, LinearMap.add_apply, sq]
#print axioms sameSheet

theorem rankCut {m : Type} [Fintype m]
    (X : Matrix n m K) (g : Matrix n n K) (Q : Matrix m m K)
    (h : Q = Xᵀ*g*X) (lo : 12 ≤ Q.rank) (hi : g.rank ≤ 8) : False := by
  have u : Q.rank ≤ g.rank := by
    rw [h]
    exact le_trans (rank_mul_le_left _ _) (rank_mul_le_right _ _)
  omega
#print axioms rankCut

theorem cutValues (r t z : ℕ)
    (p : (r = 12 ∧ t = 25 ∧ z = 30) ∨ (r = 6 ∧ t = 15 ∧ z = 20)) :
    ¬ z - 2*r ≤ 2*(t-2*r) := by omega
#print axioms cutValues

theorem affineSheet {V : Type} [AddCommGroup V] [Module K V]
    (p f : V → K) (h : V) (law : ∀ t, p t + p (t+h) = f t + f (t+h)) :
    ∀ t, p t - f t = -(p (t+h) - f (t+h)) := by
  intro t
  rw [eq_neg_iff_add_eq_zero]
  linear_combination law t
#print axioms affineSheet

theorem partialJoin {V : Type} [AddCommGroup V] [Module K V]
    (B : V →ₗ[K] V) (D : V →ₗ[K] K) (s y : V)
    (h : D.comp B = 0) (one : D y = 1) : B s ≠ y := by
  intro e
  have hz := LinearMap.congr_fun h s
  simp [e, one] at hz
#print axioms partialJoin

theorem sheetExample : ∃ B : K →ₗ[K] K, ∃ y : K, ∀ s, B s ≠ y :=
  ⟨0,1,fun _ => zero_ne_one⟩
#print axioms sheetExample
end Sheet
