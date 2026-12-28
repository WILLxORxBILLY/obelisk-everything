import Pauli
namespace CellGeometry
open Forcing.Quantum Focus BinaryGravity
noncomputable section

/-- The two-column disagreement measured without choosing input states. -/
def discrepancy (U V : M) := Complex.normSq (U - V).det

theorem common (U V : M) :
    discrepancy U V = 0 ↔ ∃ x : Fin 2 → ℂ, x ≠ 0 ∧ U.mulVec x = V.mulVec x := by
  rw [discrepancy,Complex.normSq_eq_zero,← Matrix.exists_mulVec_eq_zero_iff]
  simp only [Matrix.sub_mulVec,sub_eq_zero]

theorem sandwich (U V L R : M) (hl : Complex.normSq L.det = 1)
    (hr : Complex.normSq R.det = 1) :
    discrepancy (L*U*R) (L*V*R) = discrepancy U V := by
  unfold discrepancy
  rw [← sub_mul,← mul_sub,Matrix.det_mul,Matrix.det_mul,map_mul,map_mul,hl,hr,one_mul,mul_one]

theorem spin_det (v : Focus.V) :
    (spin v).det = (↑(g v v) : ℂ)/4 := by
  rw [spin,Matrix.det_smul,Focus.determinant]
  simp only [Fintype.card_fin,Complex.ofReal_neg,div_pow,neg_sq,Complex.I_sq]
  ring

theorem tangent (U : M) (hu : Complex.normSq U.det = 1) (v : Focus.V) :
    Complex.normSq (U * spin v).det = g v v ^ 2 / 16 := by
  rw [Matrix.det_mul,map_mul,hu,one_mul,spin_det]
  norm_num [Complex.normSq_apply,Complex.div_re,Complex.div_im]
  ring

def coords (v : Focus.V) : Balance.Raw := ⟨v.x,v.y,v.z⟩

/-- The nine algebraic test directions already force the quadratic form
up to its time coefficient. -/
theorem conformal (H : Form) (null : ∀ v : Focus.V, g v v = 0 → q H v.t (coords v) = 0) :
    ∀ v : Focus.V, q H v.t (coords v) = -H.tt * g v v := by
  have vanish (v : Balance.Raw) (hv : Balance.dot v v = 1) : q H 1 v = 0 := by
    apply null ⟨1,v.x,v.y,v.z⟩
    unfold Balance.dot at hv
    simp only [g]
    linarith
  have h8 : eight H := by
    unfold eight
    refine ⟨vanish _ ?_,vanish _ ?_,vanish _ ?_,vanish _ ?_,vanish _ ?_,vanish _ ?_,
      vanish _ ?_,vanish _ ?_⟩ <;> norm_num [Balance.dot,Balance.ex,Balance.ey,Balance.ez,
        Reverse.mx,Reverse.my,mz,Tie.s,Tie.n]
  have h9 := (nine H h8).mp (vanish _ frames.2.2.2.2.2.2)
  intro v
  rw [h9]
  unfold coords Balance.dot g
  ring

end
end CellGeometry
#print axioms CellGeometry.common
#print axioms CellGeometry.sandwich
#print axioms CellGeometry.tangent
#print axioms CellGeometry.conformal
