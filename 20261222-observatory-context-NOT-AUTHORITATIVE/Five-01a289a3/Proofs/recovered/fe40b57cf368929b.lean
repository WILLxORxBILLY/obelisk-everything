import RecoveryForcing

/-!
# From the lift classification to complete charge reading
The chosen calibration may reverse a sign. The equivalence induced on
states by the readings is independent of these choices.
-/
namespace Forcing.Quantum
open ObeliskV6.Bridges.RefinementTable
open Matrix
noncomputable section

/-- The Hermitian representative of a nonzero signed charge, with the
identity for the neutral charge. -/
def axis (u : Signed) : M :=
  let a := if u.2 = gZ then Z else if u.2 = gX then X else if u.2 = gXZ then Y else (1 : M)
  if u.1 then -a else a

def measure (u : Signed) (a : M) := (a.trace, (a * axis u).trace)

/-- v6 B fixes X and sends Z to Y in the observable picture. The diagonal
phase is the same kind of exchange fixing Z and sending X to -Y. -/
theorem calibrated :
    Bᴴ * X * B = X ∧ Bᴴ * Z * B = Y ∧
    phaseᴴ * Z * phase = Z ∧ phaseᴴ * X * phase = -Y ∧ phaseᴴ * Y * phase = X := by
  obtain ⟨_,_,hu,hz,_⟩ := witness
  have comm : X * B = B * X := by
    simp only [B, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_sub, Matrix.sub_mul,
      Matrix.mul_one, Matrix.one_mul]
  refine ⟨?_,hz,?_,?_,?_⟩
  · rw [Matrix.mul_assoc, comm, ← Matrix.mul_assoc, hu, Matrix.one_mul]
  all_goals
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j <;> simp [X,Y,Z,phase,Matrix.mul_apply,Fin.sum_univ_two]

private theorem sign_free {u : Signed} {A : M}
    (h : axis u = A ∨ axis u = -A) (a b : M) :
    measure u a = measure u b ↔ a.trace = b.trace ∧ (a * A).trace = (b * A).trace := by
  rcases h with h | h <;> simp [measure,h]

theorem detectsY {u : Signed} (h : u.2 = gXZ) (a b : M) :
    measure u a = measure u b ↔ cross a = cross b := by
  have e : axis u = Y ∨ axis u = -Y := by
    unfold axis
    rw [h]
    cases u.1
    · exact .inl rfl
    · exact .inr rfl
  have val (x : M) : (x * Y).trace = Complex.I * (x 0 1 - x 1 0) := by
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Y, Fin.sum_univ_two]
    ring
  rw [sign_free e, cross_iff, val, val, mul_right_inj' Complex.I_ne_zero]

theorem detectsX {u : Signed} (h : u.2 = gX) (a b : M) :
    measure u a = measure u b ↔ probe a = probe b := by
  have e : axis u = X ∨ axis u = -X := by
    unfold axis
    rw [h]
    cases u.1
    · exact .inl rfl
    · exact .inr rfl
  have val (x : M) : (x * X).trace = x 0 1 + x 1 0 := by
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, X, Fin.sum_univ_two]
  rw [sign_free e, probe_iff, val, val]

def observed (F H : Signed → Signed) (a : M) :=
  (charge a, measure (F Forcing.Z) a, measure (H (F Forcing.Z)) a)

/-- All allowed orientations, provided the same tests are used on the
two states. Neither a preferred sign nor arbitrary tomography is assumed. -/
theorem forced_complete {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    (a b : M) : observed F H a = observed F H b ↔ a = b := by
  obtain ⟨e,f,_⟩ := coverage hf hh
  simp only [observed, Prod.mk.injEq, detectsY e, detectsX f, full_iff]

theorem every_target {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    {A : Type} (t : M → A) : Recovers (observed F H) t := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  exact fun a b h => congrArg t ((forced_complete hf hh a b).mp h)

theorem generic_agreement {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H)
    {A : Type} (t : M → A) (w : Twin (observed F H)) : differs t w = false :=
  (all_agree _ _).mp (every_target hf hh t) w

end
end Forcing.Quantum
#print axioms Forcing.Quantum.calibrated
#print axioms Forcing.Quantum.forced_complete
#print axioms Forcing.Quantum.every_target
#print axioms Forcing.Quantum.generic_agreement

