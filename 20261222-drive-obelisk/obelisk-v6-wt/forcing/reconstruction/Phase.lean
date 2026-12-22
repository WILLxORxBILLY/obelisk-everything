import Reconstruct
import Cohen

/-! A disagreement even if all record magnitudes and all real
two-axis measurements have been retained. -/
namespace Forcing.Reconstruction
noncomputable section

def up : V := ⟨k,0,0,k⟩
def down : V := mirror up

theorem phase_sign :
    n up = 1 ∧ n down = 1 ∧ rx up = 0 ∧ rx down = 0 ∧
    rz up = 0 ∧ rz down = 0 ∧ ry up = 1 ∧ ry down = -1 := by
  simp only [up,down,mirror,n,dot,X,Y,Z,rx,ry,rz,zero_mul,mul_zero,
    zero_add,add_zero,mul_neg,neg_mul,neg_neg,kk]
  norm_num

def magnitudes (v : V) (p : Record) := writeV (align v) p ^ 2

theorem raw_mirror (v : V) : magnitudes (mirror v) = magnitudes v := by
  funext ⟨p,q⟩
  cases p <;> cases q <;> simp only [magnitudes,align,mirror,writeV] <;> ring

def retained (v : V) :=
  (magnitudes v,fun A : {A : V → V // NoChange A} => score A.val v)

theorem same : retained up = retained down := by
  apply Prod.ext
  · exact (raw_mirror up).symm
  · funext A; exact (A.property _ mirror_blind up).symm

theorem opposite : transition up up = 1 ∧ transition up down = 0 := by
  obtain ⟨a,b,c,d,e,f,g,h⟩ := phase_sign
  have q := overlap up down
  rw [a,b,c,d,e,f,g,h] at q
  exact ⟨(born_valid a).2.1,by linarith⟩

theorem split : Function.Surjective (differs (r := retained) (transition up)) :=
  split_of_witness ⟨up,down,same,by rw [opposite.1, opposite.2]; norm_num⟩

theorem not_enough : ¬ Recovers retained (transition up) := (split_iff _ _).mp split

def xyz (v : V) := (rx v,ry v,rz v)

/-- The exact triples recover all calibrated questions on the normalized inputs. -/
theorem sufficient {u : V} (hu : n u = 1) {w : V → ℝ} (test : DetectorAt u w) :
    Recovers (fun v : {v : V // n v = 1} => xyz v.val)
      (fun v => w v.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q eq
  simp only [xyz,Prod.mk.injEq] at eq
  rw [(born_rule hu).mp test]
  have g := overlap u p.val
  have f := overlap u q.val
  rw [p.property,eq.1,eq.2.1,eq.2.2] at g
  rw [q.property] at f
  linarith

/-- Without the comparison, the same score bounds, pooling and certainty
at a given preparation allow a purely real one-dimensional test. -/
def realRay (v : V) := v.a ^ 2

theorem comparison_needed : Pooling.BoundedWeight realRay ∧ Pooling.Parallelogram realRay ∧
    realRay e₁ = 1 ∧ (∃ v, n v = 1 ∧ realRay v = 0) ∧
    realRay (K e₁) = 0 ∧ transition e₁ (K e₁) = 1 ∧ ¬ OrderTest realRay := by
  have bd : Pooling.BoundedWeight realRay := by
    intro v
    refine ⟨sq_nonneg _,?_⟩
    simp only [realRay,dot]
    nlinarith [sq_nonneg v.b,sq_nonneg v.c,sq_nonneg v.d]
  have pool : Pooling.Parallelogram realRay := by
    intro x y; simp only [realRay,Pooling.plus,Pooling.minus]; ring
  have yes : realRay e₁ = 1 := by simp [realRay,e₁]
  have no : ∃ v, n v = 1 ∧ realRay v = 0 := ⟨e₂,by simp [n,dot,e₂,realRay]⟩
  have a : realRay (K e₁) = 0 := by simp [realRay,K,e₁]
  have b : transition e₁ (K e₁) = 1 := by simp [transition,dot,K,e₁]
  refine ⟨bd,pool,yes,no,a,b,fun h => ?_⟩
  have eq := (born_rule (show n e₁ = 1 by simp [n,dot,e₁])).mp
    (show DetectorAt e₁ realRay from ⟨bd,pool,h,yes,no⟩)
  rw [eq,b] at a
  norm_num at a

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.opposite
#print axioms Forcing.Reconstruction.not_enough
#print axioms Forcing.Reconstruction.sufficient
#print axioms Forcing.Reconstruction.comparison_needed
