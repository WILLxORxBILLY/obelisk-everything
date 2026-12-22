import ObeliskV6.Analysis.Information.QuantumMemoryCutCoherence

/-!
# Charge readings of the four-endpoint crossing

The first two readings are the initial and crossed charge of the v6 witness.
The third reading uses an additional diagonal phase before the same crossing.
The recovery statements hold for all complex two-by-two matrices.
-/

namespace Forcing.Quantum
open Matrix
open ObeliskV6.Analysis.Information.QuantumMemoryCutCoherence
noncomputable section

abbrev M := Matrix (Fin 2) (Fin 2) ℂ

def Z : M := !![1, 0; 0, -1]
def X : M := !![0, 1; 1, 0]
def Y : M := !![0, -Complex.I; Complex.I, 0]
def B : M := ((1 : ℂ) / ↑(Real.sqrt 2)) • ((1 : M) - Complex.I • X)

def charge (a : M) : M := ((1 : ℂ) / 2) • (a + Z * a * Z)
def cross (a : M) : M := charge (B * a * Bᴴ)
def rhoPlus : M := ((1 : ℂ) / 2) • (1 + Y)
def rhoMinus : M := ((1 : ℂ) / 2) • (1 - Y)

/-- All four readings and the crossing identities follow from the v6 witness. -/
theorem witness :
    charge rhoPlus = ((1 : ℂ) / 2) • (1 : M) ∧
    charge rhoMinus = ((1 : ℂ) / 2) • (1 : M) ∧
    Bᴴ * B = 1 ∧ Bᴴ * Z * B = Y ∧
    cross rhoPlus = ((1 : ℂ) / 2) • (1 + Z) ∧
    cross rhoMinus = ((1 : ℂ) / 2) • (1 - Z) := by
  obtain ⟨a,b,c,d,e,f,_⟩ := four_endpoint_crossing_witness
  exact ⟨a,b,c,d,e,f⟩

theorem separation : ∃ a b : M, charge a = charge b ∧ cross a ≠ cross b := by
  obtain ⟨a,b,_,_,e,f⟩ := witness
  refine ⟨rhoPlus, rhoMinus, a.trans b.symm, ?_⟩
  rw [e,f]
  intro h
  have h00 := congrArg (fun t : M => t 0 0) h
  norm_num [Z] at h00

theorem charge_iff (a b : M) :
    charge a = charge b ↔ a 0 0 = b 0 0 ∧ a 1 1 = b 1 1 := by
  have diag (x : M) : charge x = !![x 0 0, 0; 0, x 1 1] := by
    apply Matrix.ext
    intro i j
    simp only [charge, Matrix.smul_apply, Matrix.add_apply, Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [Z] <;> ring
  rw [diag, diag]
  constructor
  · intro h
    have c₀ := congrArg (fun t : M => t 0 0) h
    have c₁ := congrArg (fun t : M => t 1 1) h
    exact ⟨c₀,c₁⟩
  · rintro ⟨h₀,h₁⟩
    rw [h₀,h₁]

private theorem trace_charge (a b : M) :
    charge a = charge b ↔ a.trace = b.trace ∧ (a * Z).trace = (b * Z).trace := by
  rw [charge_iff]
  simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Z, Fin.sum_univ_two]
  constructor
  · rintro ⟨h₀,h₁⟩
    rw [h₀,h₁]
    exact ⟨rfl,rfl⟩
  · rintro ⟨h₀,h₁⟩
    constructor
    · linear_combination (h₀ + h₁) / 2
    · linear_combination (h₀ - h₁) / 2

private theorem transport (u a t : M) :
    (u * a * uᴴ * t).trace = (a * (uᴴ * t * u)).trace := by
  simp only [Matrix.mul_assoc]
  rw [Matrix.trace_mul_comm u]
  simp only [Matrix.mul_assoc]

private theorem preserve (u a : M) (hu : uᴴ * u = 1) :
    (u * a * uᴴ).trace = a.trace := by
  rw [Matrix.trace_mul_cycle, hu, Matrix.one_mul]

theorem cross_iff (a b : M) :
    cross a = cross b ↔ a.trace = b.trace ∧ a 0 1 - a 1 0 = b 0 1 - b 1 0 := by
  obtain ⟨_,_,hu,hz,_⟩ := witness
  unfold cross
  rw [trace_charge, preserve B a hu, preserve B b hu, transport, transport, hz]
  have val (x : M) : (x * Y).trace = Complex.I * (x 0 1 - x 1 0) := by
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Y, Fin.sum_univ_two]
    ring
  rw [val, val, mul_right_inj' Complex.I_ne_zero]

/-- The two readings leave exactly the symmetric off-diagonal component unseen. -/
theorem two_iff (a b : M) :
    (charge a = charge b ∧ cross a = cross b) ↔
    a 0 0 = b 0 0 ∧ a 1 1 = b 1 1 ∧ a 0 1 - a 1 0 = b 0 1 - b 1 0 := by
  rw [charge_iff, cross_iff]
  constructor
  · exact fun ⟨⟨h,k⟩,_,d⟩ => ⟨h,k,d⟩
  · exact fun ⟨h,k,d⟩ => ⟨⟨h,k⟩, (trace_charge a b |>.mp ((charge_iff a b).mpr ⟨h,k⟩)).1, d⟩

/-- An extra, explicitly chosen quarter phase on the second coordinate. -/
def phase : M := !![1, 0; 0, Complex.I]
def probe (a : M) : M := cross (phase * a * phaseᴴ)

theorem phase_unitary : phaseᴴ * phase = 1 := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [phase, Matrix.mul_apply, Fin.sum_univ_two]

theorem probe_iff (a b : M) :
    probe a = probe b ↔ a.trace = b.trace ∧ a 0 1 + a 1 0 = b 0 1 + b 1 0 := by
  have val (x : M) : (phase * x * phaseᴴ) 0 1 - (phase * x * phaseᴴ) 1 0 =
      (-Complex.I) * (x 0 1 + x 1 0) := by
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    simp [phase]
    ring
  unfold probe
  rw [cross_iff, preserve phase a phase_unitary, preserve phase b phase_unitary,
    val, val, mul_right_inj' (neg_ne_zero.mpr Complex.I_ne_zero)]

theorem full_iff (a b : M) :
    (charge a = charge b ∧ cross a = cross b ∧ probe a = probe b) ↔ a = b := by
  constructor
  · rintro ⟨h,k,p⟩
    obtain ⟨h₀,h₁,d⟩ := (two_iff a b).mp ⟨h,k⟩
    have s := ((probe_iff a b).mp p).2
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j
    · exact h₀
    · change a 0 1 = b 0 1
      linear_combination (s + d) / 2
    · change a 1 0 = b 1 0
      linear_combination (s - d) / 2
    · exact h₁
  · rintro rfl
    exact ⟨rfl,rfl,rfl⟩

/-- The two pure X eigenstates witness the loss that remains after one crossing. -/
theorem two_insufficient :
    ∃ a b : M, charge a = charge b ∧ cross a = cross b ∧ probe a ≠ probe b := by
  let a : M := ((1 : ℂ) / 2) • (1 + X)
  let b : M := ((1 : ℂ) / 2) • (1 - X)
  have h : charge a = charge b ∧ cross a = cross b := by
    rw [two_iff]
    norm_num [a,b,X,Matrix.one_apply]
  refine ⟨a,b,h.1,h.2,fun p => ?_⟩
  have same := (full_iff a b).mp ⟨h.1,h.2,p⟩
  have h01 := congrArg (fun t : M => t 0 1) same
  norm_num [a,b,X,Matrix.one_apply] at h01

end
end Forcing.Quantum
