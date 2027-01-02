import Fibers
import Mathlib.Topology.VectorBundle.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension

/- Pullback to an ordinary manifold atlas killing the gerbes. A flat
transition is a locally constant continuation. The graded frames are
allowed to vary. We never form a vector bundle on a singular coarse
quotient by silently identifying the different inertia characters. -/
set_option autoImplicit false
open Set Filter Topology Fibers
noncomputable section
namespace Bundles
variable {X I G : Type} [TopologicalSpace X] [Group G] {d : ℕ}

structure Cover (X I G : Type) [TopologicalSpace X] [Group G] where
  U : I → Set X
  op : ∀ i, IsOpen (U i)
  index : X → I
  inside : ∀ x, x ∈ U (index x)
  tr : I → I → X → G
  same : ∀ i x, x ∈ U i → tr i i x = 1
  comp : ∀ i j k x, x ∈ U i ∩ U j ∩ U k → tr j k x * tr i j x = tr i k x
  flat : ∀ i j x, x ∈ U i ∩ U j → ∀ᶠ y in 𝓝 x, tr i j y = tr i j x

variable (A : Cover X I G) (ρ : G →* (Fiber d ≃ₗ[ℂ] Fiber d))

def flatCore : VectorBundleCore ℂ X (Fiber d) I where
  baseSet := A.U
  isOpen_baseSet := A.op
  indexAt := A.index
  mem_baseSet_at := A.inside
  coordChange i j x := LinearMap.toContinuousLinearMap (ρ (A.tr i j x)).toLinearMap
  coordChange_self i x hx v := by
    change ρ (A.tr i i x) v = v
    rw [A.same i x hx,map_one]; rfl
  continuousOn_coordChange i j x hx := by
    apply ContinuousAt.continuousWithinAt
    apply ContinuousAt.congr (continuousAt_const (y :=
      LinearMap.toContinuousLinearMap (ρ (A.tr i j x)).toLinearMap))
    filter_upwards [A.flat i j x hx] with y e
    simp only [e]
  coordChange_comp i j k x hx v := by
    change ρ (A.tr j k x) (ρ (A.tr i j x) v) = ρ (A.tr i k x) v
    rw [← A.comp i j k x hx,map_mul]; rfl

theorem flatBundle : VectorBundle ℂ (Fiber d) (flatCore A ρ).Fiber := inferInstance

theorem transition {i j : I} {x : X} (h : x ∈ A.U i ∩ A.U j) (v : Fiber d) :
    ((flatCore A ρ).localTriv i).coordChangeL ℂ ((flatCore A ρ).localTriv j) x v =
      ρ (A.tr i j x) v :=
  (flatCore A ρ).localTriv_coordChange_eq i j h v

def rotations (d : ℕ) : Inertia d →* (Fiber d ≃ₗ[ℂ] Fiber d) where
  toFun g := {
    toLinearMap := rotate g
    invFun := rotate g⁻¹
    left_inv := fun v => congrArg Prod.snd (a₂ := ((0:Base d),v))
      ((total_mul g⁻¹ g (0,v)).symm.trans (by rw [inv_mul_cancel,total_one]))
    right_inv := fun v => congrArg Prod.snd (a₂ := ((0:Base d),v))
      ((total_mul g g⁻¹ (0,v)).symm.trans (by rw [mul_inv_cancel,total_one])) }
  map_one' := by
    ext v c
    exact congrFun (congrArg Prod.snd (total_one ((0:Base d),v))) c
  map_mul' g h := by
    ext v c
    exact congrFun (congrArg Prod.snd (total_mul g h (0,v))) c

abbrev Grade (d j : ℕ) := ↥(grades d j) → ℂ
abbrev Hom (V W : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    [NormedAddCommGroup W] [NormedSpace ℂ W] := V →L[ℂ] W

/-- Local smooth Hodge frames are only used through their continuity.
Agreement of the subbundles is needed on a dense open in each overlap. -/
structure Frames (j : ℕ) where
  put : I → X → Hom (Grade d j) (Fiber d)
  read : I → X → Hom (Fiber d) (Grade d j)
  pcont : ∀ i, ContinuousOn (put i) (A.U i)
  rcont : ∀ i, ContinuousOn (read i) (A.U i)
  retract : ∀ i x, x ∈ A.U i → ∀ v, read i x (put i x v) = v
  dense : I → I → Set X
  inc : ∀ i k, dense i k ⊆ A.U i ∩ A.U k
  full : ∀ i k, A.U i ∩ A.U k ⊆ closure (dense i k)
  agree : ∀ i k x, x ∈ dense i k → ∀ v, ∃ w,
    put k x w = (flatCore A ρ).coordChange i k x (put i x v)

namespace Frames
variable {A ρ} {j : ℕ} (P : Frames A ρ j)
def change (i k : I) (x : X) : Hom (Grade d j) (Grade d j) :=
  (P.read k x).comp (((flatCore A ρ).coordChange i k x).comp (P.put i x))

theorem continuous (i k : I) : ContinuousOn (P.change i k) (A.U i ∩ A.U k) :=
  ((P.rcont k).mono inter_subset_right).clm_comp
    (((flatCore A ρ).continuousOn_coordChange i k).clm_comp
      ((P.pcont i).mono inter_subset_left))

theorem across (i k : I) (x : X) (h : x ∈ A.U i ∩ A.U k) (v : Grade d j) :
    P.put k x (P.change i k x v) =
    (flatCore A ρ).coordChange i k x (P.put i x v) := by
  let a := fun t => P.put k t (P.change i k t v)
  let b := fun t => (flatCore A ρ).coordChange i k t (P.put i t v)
  have eq : EqOn a b (P.dense i k) := by
    intro t ht
    obtain ⟨w,hw⟩ := P.agree i k t ht v
    change P.put k t (P.read k t (b t)) = b t
    change P.put k t w = b t at hw
    rw [← hw,P.retract _ _ (P.inc _ _ ht).2]
  exact eq.of_subset_closure
    (((P.pcont k).mono inter_subset_right).clm_apply
      ((P.continuous i k).clm_apply continuousOn_const))
    (((flatCore A ρ).continuousOn_coordChange i k).clm_apply
      (((P.pcont i).mono inter_subset_left).clm_apply continuousOn_const))
    (P.inc i k) (P.full i k) h

def core : VectorBundleCore ℂ X (Grade d j) I where
  baseSet := A.U
  isOpen_baseSet := A.op
  indexAt := A.index
  mem_baseSet_at := A.inside
  coordChange := P.change
  coordChange_self i x hx v := by
    change P.read i x ((flatCore A ρ).coordChange i i x (P.put i x v)) = v
    rw [(flatCore A ρ).coordChange_self i x hx,P.retract i x hx]
  continuousOn_coordChange := P.continuous
  coordChange_comp i l k x hx v := by
    change P.read k x ((flatCore A ρ).coordChange l k x (P.put l x (P.change i l x v))) = _
    rw [P.across i l x hx.1,(flatCore A ρ).coordChange_comp i l k x hx]
    rfl

theorem gradedBundle : VectorBundle ℂ (Grade d j) P.core.Fiber := inferInstance

theorem inclusion (i : I) (x : X) (hx : x ∈ A.U i) (v : Grade d j) :
    P.put i x ((P.core.localTriv i) ⟨x,v⟩).2 =
      (((flatCore A ρ).localTriv i) ⟨x,P.put (A.index x) x v⟩).2 :=
  P.across _ _ x ⟨A.inside x,hx⟩ v

theorem rank (x : X) : Module.finrank ℂ (P.core.Fiber x) = Grading.rank d j := by
  change Module.finrank ℂ (Grade d j) = _
  rw [← Fibers.dimension, LinearEquiv.finrank_eq
    (LinearEquiv.ofBijective (Fibers.restrict d j) (Fibers.bijective d j))]

#print axioms flatBundle
#print axioms transition
#print axioms rotations
#print axioms across
#print axioms core
#print axioms gradedBundle
#print axioms inclusion
#print axioms rank
end Frames
end Bundles

namespace Bundles
def combChart (d : ℕ) : Cover (Base d) Unit (Inertia d) where
  U _ := Set.univ
  op _ := isOpen_univ
  index _ := ()
  inside _ := Set.mem_univ _
  tr _ _ _ := 1
  same _ _ _ := rfl
  comp _ _ _ _ _ := one_mul _
  flat _ _ _ _ := Filter.Eventually.of_forall fun _ => rfl

def localSystem (d : ℕ) := flatCore (combChart d) (rotations d)

theorem combBundle (d : ℕ) : VectorBundle ℂ (Fiber d) (localSystem d).Fiber :=
  flatBundle _ _

def turn {d : ℕ} (g : Inertia d) (v : (localSystem d).TotalSpace) :
    (localSystem d).TotalSpace :=
  ⟨baseAct g v.1, rotations d g v.2⟩

theorem combAction {d : ℕ} (g : Inertia d) (x : (localSystem d).TotalSpace) :
    (localSystem d).localTriv () (turn g x) = totalAct g ((localSystem d).localTriv () x) := by
  have t (z : (localSystem d).TotalSpace) :
      (localSystem d).localTriv () z = (z.1,z.2) := by
    exact Prod.ext rfl ((localSystem d).coordChange_self () z.1 (Set.mem_univ _) z.2)
  rw [t,t]
  rfl

variable {X G I : Type} [TopologicalSpace X] [Group G] {A : Cover X I G}
    {ρ : G →* (Fiber 6 ≃ₗ[ℂ] Fiber 6)}

theorem nineRanks (P : ∀ j, Frames A ρ j) (x : X) :
    (List.range 4).map (fun j => Module.finrank ℂ ((P j).core.Fiber x)) = [1,6,10,4] ∧
    ∀ j, 4 ≤ j → Module.finrank ℂ ((P j).core.Fiber x) = 0 := by
  simp_rw [Frames.rank]
  exact ⟨Grading.dimensions.2.2.2.1,fun j hj => Grading.cutoff 6 j le_rfl hj⟩

#print axioms combBundle
#print axioms combAction
#print axioms nineRanks
end Bundles
