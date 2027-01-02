import Field
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases

/-!
The projective action of a word in the original harmonic exchanges.
Representatives can be multiplied by any nonzero scalar, which scales
the determinant by a square. Identity steps include skipped equal anchors.
-/
namespace Obelisk.Recursion.Word

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

abbrev Mat (K : Type*) := Matrix (Fin 2) (Fin 2) K

/-- Conjugate of diag(1,-1) by the two columns, times their determinant. -/
def harmonic (a b c d : K) : Mat K :=
  !![a*d+b*c, -(2*a*c); 2*b*d, -(a*d+b*c)]

def act (u v : K) : Mat K := !![u,-v;v,u]
def swap (u v : K) : Mat K := !![u,v;v,-u]

def Letter (M : Mat K) : Prop :=
  M = 1 ∨ ∃ a b c d : K, a*d-b*c ≠ 0 ∧ M = harmonic a b c d

def Realizes (M : Mat K) : Prop :=
  ∃ L : List (Mat K), (∀ A ∈ L, Letter A) ∧ ∃ k : K, k ≠ 0 ∧ L.prod = k • M

def SignedSquare (x : K) : Prop := ∃ z : K, |x| = z^2

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem det_harmonic (a b c d : K) :
    (harmonic a b c d).det = - (a*d-b*c)^2 := by
  rw [harmonic, Matrix.det_fin_two_of]
  ring

theorem signed_letter {A : Mat K} (h : Letter A) : SignedSquare A.det := by
  rcases h with rfl | ⟨a,b,c,d,_,rfl⟩
  · exact ⟨1, by simp⟩
  · exact ⟨a*d-b*c, by rw [det_harmonic, abs_neg, abs_of_nonneg (sq_nonneg _)]⟩

theorem signed_word (L : List (Mat K)) (h : ∀ A ∈ L, Letter A) :
    SignedSquare L.prod.det := by
  induction L with
  | nil => exact ⟨1, by simp⟩
  | cons A L ih =>
    obtain ⟨x,hx⟩ := signed_letter (h A (by simp))
    obtain ⟨y,hy⟩ := ih (fun B hb => h B (by simp [hb]))
    exact ⟨x*y, by rw [List.prod_cons, Matrix.det_mul, abs_mul, hx, hy, mul_pow]⟩

theorem signed_of_realizes {M : Mat K} (h : Realizes M) : SignedSquare M.det := by
  obtain ⟨L,letters,k,hk,e⟩ := h
  obtain ⟨w,hw⟩ := signed_word L letters
  rw [e, Matrix.det_smul, Fintype.card_fin, abs_mul, abs_of_nonneg (sq_nonneg k)] at hw
  refine ⟨w/k, ?_⟩
  rw [div_pow, eq_div_iff (pow_ne_zero _ hk), mul_comm, hw]

theorem half_of_word {u v : K} (h : Realizes (act u v) ∨ Realizes (swap u v)) :
    ∃ t : K, HalfAt u v t := by
  have e : SignedSquare (u^2+v^2) := by
    rcases h with h|h
    · have a : (act u v).det = u^2+v^2 := by rw [act, Matrix.det_fin_two_of]; ring
      rw [← a]
      exact signed_of_realizes h
    · have a : (swap u v).det = -(u^2+v^2) := by rw [swap, Matrix.det_fin_two_of]; ring
      obtain ⟨w,hw⟩ := signed_of_realizes h
      rw [a,abs_neg] at hw
      exact ⟨w,hw⟩
  obtain ⟨w,hw⟩ := e
  rw [abs_of_nonneg (add_nonneg (sq_nonneg u) (sq_nonneg v))] at hw
  exact (half_exists_iff u v).mpr ⟨w,hw.symm⟩

theorem rational_quarter :
    ¬ (Realizes (act (1 : ℚ) 1) ∨ Realizes (swap (1 : ℚ) 1)) :=
  fun h => rational_no_half (half_of_word h)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem swap_then_axes (u v : K) :
    swap u v * harmonic 1 0 0 1 = act u v := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [act, swap, harmonic, Matrix.mul_apply, Fin.sum_univ_succ]

/-- One exchange across [1:t], [-t:1] suffices for the swap. -/
theorem one_exchange {u v t : K} (hne : u ≠ 0 ∨ v ≠ 0) (ht : HalfAt u v t) :
    Letter (harmonic 1 t (-t) 1) ∧
    ∃ k : K, k ≠ 0 ∧ harmonic 1 t (-t) 1 = k • swap u v := by
  have nz : 1 + t^2 ≠ 0 := by nlinarith [sq_nonneg t]
  have den := ((fixed_iff_half hne t).mpr ht).1
  let k := (1+t^2)/(u+v*t)
  have ku : k*u = 1-t^2 := by
    unfold k
    rw [div_mul_eq_mul_div, div_eq_iff den]
    unfold HalfAt at ht
    linear_combination -t * ht
  have kv : k*v = 2*t := by
    unfold k
    rw [div_mul_eq_mul_div, div_eq_iff den]
    unfold HalfAt at ht
    linear_combination ht
  refine ⟨Or.inr ⟨1,t,-t,1,by nlinarith [sq_nonneg t],rfl⟩,k,div_ne_zero nz den,?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [harmonic, swap, ku, kv] <;> ring

/-- At most one exchange for the swap and at most two for left multiplication. -/
theorem words_of_half {u v t : K} (hne : u ≠ 0 ∨ v ≠ 0) (ht : HalfAt u v t) :
    Realizes (act u v) ∧ Realizes (swap u v) := by
  obtain ⟨hl,k,hk,e⟩ := one_exchange hne ht
  have haxes : Letter (harmonic (1 : K) 0 0 1) :=
    Or.inr ⟨1,0,0,1,by norm_num,rfl⟩
  constructor
  · refine ⟨[harmonic 1 t (-t) 1, harmonic 1 0 0 1],?_,k,hk,?_⟩
    · intro A ha
      simp at ha
      rcases ha with rfl|rfl
      · exact hl
      · exact haxes
    · simp only [List.prod_cons, List.prod_nil, mul_one, e, smul_mul_assoc, swap_then_axes]
  · exact ⟨[harmonic 1 t (-t) 1],by simpa using hl,k,hk,by simpa using e⟩

theorem act_iff {u v : K} (hne : u ≠ 0 ∨ v ≠ 0) :
    Realizes (act u v) ↔ ∃ t : K, HalfAt u v t := by
  refine ⟨fun h => half_of_word (Or.inl h), ?_⟩
  rintro ⟨t,ht⟩
  exact (words_of_half hne ht).1

theorem swap_iff {u v : K} (hne : u ≠ 0 ∨ v ≠ 0) :
    Realizes (swap u v) ↔ ∃ t : K, HalfAt u v t := by
  refine ⟨fun h => half_of_word (Or.inr h), ?_⟩
  rintro ⟨t,ht⟩
  exact (words_of_half hne ht).2

end Obelisk.Recursion.Word
#print axioms Obelisk.Recursion.Word.det_harmonic
#print axioms Obelisk.Recursion.Word.signed_word
#print axioms Obelisk.Recursion.Word.signed_of_realizes
#print axioms Obelisk.Recursion.Word.half_of_word
#print axioms Obelisk.Recursion.Word.rational_quarter
#print axioms Obelisk.Recursion.Word.one_exchange
#print axioms Obelisk.Recursion.Word.words_of_half
#print axioms Obelisk.Recursion.Word.act_iff
#print axioms Obelisk.Recursion.Word.swap_iff
