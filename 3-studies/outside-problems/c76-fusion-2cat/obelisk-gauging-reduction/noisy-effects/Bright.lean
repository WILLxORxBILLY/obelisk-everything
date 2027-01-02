import Obelisk.Recovery
import ObeliskV6.Analysis.Record.Born
namespace Bright
noncomputable section
set_option maxHeartbeats 1500000

-- Probability measure on triples. Product coupling of one neutral,
-- one J and one K index gives the three independent uniform averages.
variable {I : Type} [Fintype I]
structure Source (I : Type) [Fintype I] where
  w : I → ℝ
  pos : ∀ i, 0 ≤ w i
  norm : ∑ i, w i = 1
  n : I → ℝ
  j : I → ℝ
  k : I → ℝ
  box : ∀ i, 1 ≤ n i ∧ n i ≤ 2 ∧ 1 ≤ j i ∧ j i ≤ 2 ∧ 1 ≤ k i ∧ k i ≤ 2
def avg (s : Source I) (f : I → ℝ) := ∑ i, s.w i * f i
def N (s : Source I) := avg s s.n
def E (s : Source I) := avg s (fun i => (s.j i+s.k i)/2)
def D (s : Source I) := avg s (fun i => (s.j i-s.k i)/2)
def A (s : Source I) := avg s (fun i => s.n i ^ 2)
def B (s : Source I) := avg s (fun i => (s.j i^2+s.k i^2)/2)
theorem jensen (s : Source I) (f : I → ℝ) :
    avg s f ^ 2 ≤ avg s (fun i => f i ^ 2) := by
  let m := avg s f
  have a : ∑ i, s.w i * (2*m*f i - m^2) ≤ ∑ i, s.w i * f i^2 := by
    apply Finset.sum_le_sum
    intro i _
    exact mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (f i - m)]) (s.pos i)
  have k : ∑ i, s.w i * (2*m*f i - m^2) = 2*m*m - m^2 := by
    calc
      _ = ∑ i, (2*m*(s.w i*f i) - s.w i*m^2) := by
        apply Finset.sum_congr rfl; intro i _; ring
      _ = _ := by rw [Finset.sum_sub_distrib,← Finset.mul_sum,← Finset.sum_mul,s.norm,one_mul]; rfl
  rw [k,show 2*m*m-m^2 = m^2 by ring] at a
  exact a
theorem moments (s : Source I) :
    1 ≤ B s ∧ A s ≤ 4 ∧ N s ^ 2 ≤ A s ∧ 2*D s ^ 2 ≤ B s-1 ∧
    A s + B s ≤ 3*(N s + E s)-4 := by
  have j := jensen s (fun i => (s.j i-s.k i)/2)
  refine ⟨?_,?_,jensen s s.n,?_,?_⟩
  · unfold B avg
    conv_lhs => rw [← s.norm]
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨_,_,a,_,b,_⟩ := s.box i
    exact le_mul_of_one_le_right (s.pos i) (by nlinarith)
  · unfold A avg
    conv_rhs => rw [← one_mul (4:ℝ),← s.norm,Finset.sum_mul]
    apply Finset.sum_le_sum
    intro i _
    exact mul_le_mul_of_nonneg_left (by nlinarith [(s.box i).1,(s.box i).2.1]) (s.pos i)
  · refine (mul_le_mul_of_nonneg_left j (by norm_num : (0:ℝ) ≤ 2)).trans ?_
    unfold B avg
    conv_rhs => rw [← s.norm,← Finset.sum_sub_distrib]
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨_,_,a,_,b,_⟩ := s.box i
    have p := mul_le_mul_of_nonneg_left (show (1:ℝ) ≤ s.j i*s.k i by nlinarith) (s.pos i)
    nlinarith
  · unfold A B N E avg
    conv_rhs => rw [← one_mul (4:ℝ),← s.norm,Finset.sum_mul,← Finset.sum_add_distrib,Finset.mul_sum,← Finset.sum_sub_distrib]
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨a,b,c,d,e,f⟩ := s.box i
    have u : s.n i^2+(s.j i^2+s.k i^2)/2 ≤ 3*(s.n i+(s.j i+s.k i)/2)-4 := by
      nlinarith
    nlinarith [mul_le_mul_of_nonneg_left u (s.pos i)]

def ratio (s : Source I) (t : Bool) :=
  (N s^2 + (if t then D s else E s)^2)/(2*(A s+B s))
theorem bounds (s : Source I) :
    4/9 ≤ ratio s false ∧ ratio s true ≤ 2/5 := by
  obtain ⟨a,b,c,d,e⟩ := moments s
  have p : 0 < 2*(A s+B s) := by nlinarith
  unfold ratio
  constructor
  · rw [le_div_iff₀ p]; simp only [Bool.false_eq_true,↓reduceIte]
    nlinarith [sq_nonneg (N s-E s),sq_nonneg (3*(N s+E s)-8)]
  · rw [div_le_iff₀ p]; simp only [↓reduceIte]
    nlinarith
def click (n : ℝ) (s : Source I) (t : Bool) :=
  1/3 + 1/(6*n) + ratio s t/6
theorem decoder (n : ℝ) (s : Source I) (t : Bool) :
    click n s t < 1/3 + 1/(6*n) + 5/72 ↔ t = true := by
  unfold click
  cases t <;> simp only [Bool.false_eq_true,iff_false,iff_true,not_lt] <;>
    linarith [(bounds s).1,(bounds s).2]
def witness : Source Unit :=
  ⟨fun _ => 1,by simp,by simp,fun _ => 1,fun _ => 1,fun _ => 2,by norm_num⟩
theorem witness_ok : ratio witness false = 13/28 ∧ ratio witness true = 5/28 := by
  norm_num [ratio,witness,N,E,D,A,B,avg]

theorem lift_average (s : Source I) (t : Bool) :
    let z := if t then D s else E s
    ((N s + z)^2 + (N s - z)^2)/(4*(A s+B s)) = ratio s t := by
  dsimp only [ratio]
  rw [show (4:ℝ)*(A s+B s) = 2*(2*(A s+B s)) by ring,← div_div]
  congr 1
  ring
def menu (n : ℝ) (x : Bool × Source I) := click n x.2 x.1
theorem uniform_recovery (n : ℝ) :
    ∃ d : {y // ∃ x : Bool × Source I, menu n x = y} → Bool,
      ∀ x : Bool × Source I, d ⟨menu n x,x,rfl⟩ = x.1 := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ Prod.fst).mpr
  rintro ⟨t,s⟩ ⟨v,u⟩ h
  change click n s t = click n u v at h
  have e : t = true ↔ v = true := by rw [← decoder n s t,← decoder n u v,h]
  change t = v
  cases t <;> cases v <;> simp_all
end
end Bright
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Bright.jensen
#print axioms Bright.moments
#print axioms Bright.bounds
#print axioms Bright.decoder
#print axioms Bright.witness_ok
#print axioms Bright.lift_average
#print axioms Bright.uniform_recovery
