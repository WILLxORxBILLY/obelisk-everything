import Sparse
open Finset Filter Topology
noncomputable section
namespace Cube

def restricted (n k : ℕ) : Set ℝ := {v | ∃ (u : Ket (Dim n))
    (mates : X (Dim n) → Finset (X (Dim n))), ‖u‖ = 1 ∧
    (∀ x, x ∉ mates x) ∧ (∀ x, (mates x).card ≤ k) ∧ good u (repeated mates) ∧
    root n * payoff (edges (Dim n)) u = v}

theorem productMem (n k : ℕ) : productValue n ∈ restricted n k := by
  obtain ⟨f,hf,e⟩ := (productSharp n).1
  have a : ‖tens f‖ = 1 := by
    have b := tensorDot f f
    rw [inner_self_eq_norm_sq_to_K] at b
    simp only [hf,prod_const_one] at b
    have q : ‖tens f‖^2 = 1 := by
      have w := congrArg (fun z : ℂ => ‖z‖) b
      simpa [norm_pow,abs_of_nonneg] using w
    nlinarith [norm_nonneg (tens f)]
  refine ⟨tens f,fun _ => ∅,a,by simp,by simp,?_,e⟩
  intro y
  refine ⟨fun i => ‖ip (f i) (xx (f i))‖,fun i => ‖ip (zz (f i)) (xx (f i))‖,
    fun i => bloch _ (hf i),fun _ => norm_nonneg _,fun _ => norm_nonneg _,?_⟩
  exact fun i hi _ => (tensorEdge f hf i y hi).le

lemma rangeBound (n k : ℕ) :
    productValue n ≤ sSup (restricted n k) ∧
    sSup (restricted n k) ≤ productValue n + Real.sqrt (24*(2*(k:ℝ)/(n+1:ℝ))) := by
  have h : ∀ v ∈ restricted n k, v ≤ productValue n + Real.sqrt (24*(2*(k:ℝ)/(n+1:ℝ))) := by
    rintro _ ⟨u,mates,hu,ns,c,d,rfl⟩
    exact limited n u hu mates k ns c d
  exact ⟨le_csSup ⟨_,h⟩ (productMem n k),csSup_le ⟨_,productMem n k⟩ h⟩

def benchmark := Real.sqrt (Real.exp (-1))

theorem restrictedLimit (k : ℕ → ℕ)
    (hk : Tendsto (fun n => (k n:ℝ)/((n:ℝ)+1)) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (restricted n (k n))) atTop (𝓝 benchmark) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le productLimit (sublinear k hk)
    (fun n => (rangeBound n (k n)).1) (fun n => (rangeBound n (k n)).2)

theorem bracket (n : ℕ) :
    productValue n - 80 / root n ≤ root n * optimum n ∧
    root n * optimum n ≤ root n * uniform n ∧ root n * uniform n ≤ Real.sqrt 3 := by
  have a : 0 ≤ root n * (uniform n - optimum n) ∧
      root n * (uniform n - optimum n) ≤ 80 / root n := scaledGap (Dim n)
  exact ⟨by linarith [(lowerEdge n),a.2],by linarith [a.1],improved n⟩

theorem eventualLower (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ n in atTop, benchmark - ε < root n * optimum n := by
  have a : Tendsto (fun n => productValue n - 80 / root n) atTop (𝓝 benchmark) := by
    simpa [benchmark] using productLimit.sub (roots.const_div_atTop 80)
  filter_upwards [a.eventually (lt_mem_nhds (sub_lt_self benchmark hε))] with n hn
  exact lt_of_lt_of_le hn (bracket n).1

def advantage (n : ℕ) := root n * uniform n - productValue n
theorem leadingReduction (c : ℝ) :
    Tendsto (fun n => root n * optimum n) atTop (𝓝 c) ↔
    Tendsto advantage atTop (𝓝 (c - benchmark)) := by
  rw [sameLimit]
  constructor
  · intro h
    exact h.sub productLimit
  · intro h
    have t : Tendsto productValue atTop (𝓝 benchmark) := productLimit
    simpa only [advantage,sub_add_cancel] using h.add t

theorem noLocalGain (n : ℕ) : sSup (restricted n 0) = productValue n := by
  have a := rangeBound n 0
  exact le_antisymm (by simpa using a.2) a.1

#print axioms productMem
#print axioms rangeBound
#print axioms restrictedLimit
#print axioms bracket
#print axioms eventualLower
#print axioms leadingReduction
#print axioms noLocalGain
end Cube
