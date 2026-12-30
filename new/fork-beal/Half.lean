import Cube
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Matrix.Rank

/- The operation on X is arbitrary. Only the added Boolean coordinate
   needs a translation law. This argument is new. -/
namespace Passage
set_option autoImplicit false

variable {X : Type}

def lifted (add : X → X → X) (f : X × Bool → K) : Matrix (X × Bool) (X × Bool) K :=
  Matrix.of fun x y => f (add x.1 y.1, x.2 ^^ y.2)

def diffMat (add : X → X → X) (f : X × Bool → K) : Matrix X X K :=
  Matrix.of fun x y => f (add x y,false) + f (add x y,true)

namespace Layer

def fold : (X × Bool → K) →ₗ[K] (X → K) where
  toFun u x := u (x,false) + u (x,true)
  map_add' _ _ := funext fun _ => add_add_add_comm _ _ _ _
  map_smul' _ _ := funext fun _ => (mul_add _ _ _).symm

def dup : (X → K) →ₗ[K] (X × Bool → K) where
  toFun u x := u x.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def first (u : X → K) (x : X × Bool) : K := if x.2 then 0 else u x.1

theorem fold_first (u : X → K) : fold (first u) = u := by
  ext i
  exact add_zero _

theorem fold_dup (u : X → K) : fold (dup u) = 0 := by
  ext i
  exact cancel _

theorem dup_injective : Function.Injective (dup (X := X)) := by
  intro u v e
  exact funext fun i => congrFun e (i,false)

variable [Fintype X] (add : X → X → X) (f : X × Bool → K)

local notation "H" => Matrix.mulVecLin (lifted add f)
local notation "D" => Matrix.mulVecLin (diffMat add f)

theorem on_dup (u : X → K) : H (dup u) = dup (D u) := by
  ext ⟨i,b⟩
  cases b <;> simp [lifted,diffMat,dup,Matrix.mulVec,dotProduct,Fintype.sum_prod_type,
    add_mul,add_comm]

theorem on_fold (u : X × Bool → K) : fold (H u) = D (fold u) := by
  ext i
  simp only [fold,LinearMap.coe_mk,AddHom.coe_mk,Matrix.mulVecLin_apply,Matrix.mulVec,
    dotProduct,lifted,diffMat,Matrix.of_apply,Fintype.sum_prod_type,Fintype.sum_bool,
    Bool.false_xor,Bool.true_xor,Bool.not_true,Bool.not_false,add_mul,mul_add]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  ac_rfl

/-- The false slice of the lifted matrix. -/
def base : Matrix X X K := Matrix.of fun x y => f (add x y,false)

local notation "A" => Matrix.mulVecLin (base add f)

theorem on_first_ker (u : X → K) (h : D u = 0) :
    H (first u) = dup (A u) := by
  have ze := on_fold add f (first u)
  rw [fold_first, h] at ze
  ext ⟨i,b⟩
  have eq : H (first u) (i,false) = A u i := by
    simp [lifted,base,first,Matrix.mulVec,dotProduct,Fintype.sum_prod_type]
  cases b
  · exact eq
  · have z : H (first u) (i,false) + H (first u) (i,true) = 0 := congrFun ze i
    exact (add_left_cancel (z.trans (cancel _).symm)).trans eq

omit [Fintype X] in
theorem restore (u : X × Bool → K) :
    dup (fun i => u (i,true)) + first (fold u) = u := by
  ext ⟨i,b⟩
  cases b
  · change u (i,true) + (u (i,false) + u (i,true)) = u (i,false)
    rw [add_left_comm, cancel, add_zero]
  · exact add_zero _

/-- The two copies of the derivative image need not exhaust the lifted
    image. The extra directions are the false-slice outputs on the
    derivative kernel, modulo the derivative image. -/
theorem rank_formula :
    (lifted add f).rank = (diffMat add f).rank +
      Module.finrank K ↥((D).range ⊔ (D).ker.map A) := by
  let V := (H).range
  let W := (D).range ⊔ (D).ker.map A
  let p := fold.domRestrict V
  have im : p.range = (D).range := by
    ext u
    constructor
    · rintro ⟨⟨_,v,rfl⟩,rfl⟩
      exact ⟨fold v, (on_fold add f v).symm⟩
    · rintro ⟨v,rfl⟩
      refine ⟨⟨_, first v, rfl⟩, ?_⟩
      exact (on_fold add f (first v)).trans (by rw [fold_first])
  have dupMem (w : W) : dup (w : X → K) ∈ V := by
    obtain ⟨_, ⟨u,rfl⟩, _, ⟨v,hv,rfl⟩, hw⟩ := Submodule.mem_sup.mp w.property
    refine ⟨dup u + first v, ?_⟩
    rw [map_add, on_dup, on_first_ker add f v hv, ← map_add, hw]
  let j := LinearMap.codRestrict V (dup.domRestrict W) dupMem
  let k := LinearMap.codRestrict p.ker j (fun w => LinearMap.mem_ker.mpr (fold_dup w.val))
  have inj : Function.Injective k := by
    intro u v eq
    exact Subtype.ext (dup_injective (congrArg (fun y : p.ker => y.val.val) eq))
  have surj : Function.Surjective k := by
    rintro ⟨⟨_,u,rfl⟩,hu⟩
    have z : D (fold u) = 0 := (on_fold add f u).symm.trans (LinearMap.mem_ker.mp hu)
    let t := fun i => u (i,true)
    have mem : D t + A (fold u) ∈ W :=
      Submodule.mem_sup.mpr ⟨_,⟨t,rfl⟩,_,⟨_,LinearMap.mem_ker.mpr z,rfl⟩,rfl⟩
    refine ⟨⟨_,mem⟩, Subtype.ext (Subtype.ext ?_)⟩
    change dup (D t + A (fold u)) = H u
    rw [map_add, ← on_dup, ← on_first_ker add f (fold u) z, ← map_add, restore]
  have dim := p.finrank_range_add_finrank_ker
  rw [im, ← (LinearEquiv.ofBijective k ⟨inj,surj⟩).finrank_eq] at dim
  exact dim.symm

end Layer

open Layer

theorem half [Fintype X] (add : X → X → X) (f : X × Bool → K) :
    2 * (diffMat add f).rank ≤ (lifted add f).rank := by
  rw [two_mul, rank_formula]
  exact Nat.add_le_add_left (Submodule.finrank_mono le_sup_left) _

/-- Equality holds precisely when every false-slice output from a vector
    killed by the derivative is itself in the derivative image. -/
theorem half_eq_iff [Fintype X] (add : X → X → X) (f : X × Bool → K) :
    2 * (diffMat add f).rank = (lifted add f).rank ↔
    (diffMat add f).mulVecLin.ker.map (base add f).mulVecLin ≤
      (diffMat add f).mulVecLin.range := by
  rw [two_mul, rank_formula, Nat.add_left_cancel_iff]
  constructor
  · intro eq
    exact sup_eq_left.mp (Submodule.eq_of_le_of_finrank_eq le_sup_left eq).symm
  · intro h
    rw [sup_eq_left.mpr h]
    rfl

/-- The factor two is attained when the true slice vanishes.
    In this case the lifted matrix consists of a repeated diagonal block. -/
theorem half_sharp [Fintype X] (add : X → X → X) (f : X × Bool → K)
    (off : ∀ x, f (x,true) = 0) :
    2 * (diffMat add f).rank = (lifted add f).rank := by
  rw [half_eq_iff]
  have e : base add f = diffMat add f := by
    ext i j
    simp [base,diffMat,off]
  rw [e]
  rintro _ ⟨v, _, rfl⟩
  exact ⟨v,rfl⟩

/-- If the two slices agree, the derivative vanishes even when the lifted
    matrix has large rank. Its rank is then exactly the single slice rank. -/
theorem half_flat [Fintype X] (add : X → X → X) (f : X × Bool → K)
    (same : ∀ x, f (x,true) = f (x,false)) :
    diffMat add f = 0 ∧ (lifted add f).rank = (base add f).rank := by
  have e : diffMat add f = 0 := by
    ext i j
    simp [diffMat,same,cancel]
  refine ⟨e, ?_⟩
  rw [rank_formula, e, Matrix.rank_zero]
  rw [Matrix.mulVecLin_zero, LinearMap.range_zero, LinearMap.ker_zero,
    Submodule.map_top, bot_sup_eq, zero_add]
  rfl

#print axioms Layer.rank_formula
#print axioms half
#print axioms half_eq_iff
#print axioms half_sharp
#print axioms half_flat
end Passage
