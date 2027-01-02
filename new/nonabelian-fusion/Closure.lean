import Pivot
/- Coefficient comparison at all orders. Lower data determine one
new coefficient precisely when the obstruction vector lies on the
diagonal line. The commutator forces this at every induction step. -/
set_option autoImplicit false
noncomputable section
namespace Closure
variable {I J K : Type} [Field K]

def Lower (w : I → ℕ) (m : I) (x y : I → K) := ∀ k, w k < w m → x k = y k
structure System (I J K : Type) [Field K] where
  w : I → ℕ
  D : J → I → K
  L : J → (I → K) → I → K
  triangular : ∀ i m x y, Lower w m x y →
    L i x m - L i y m = D i m * (x m - y m)
  init : ∀ i m, w m = 0 → ∀ x, L i x m = 0
  pivot : ∀ m, 0 < w m → ∃ i, D i m ≠ 0
  bracket : ∀ i j m x, (∀ k, w k < w m → L i x k = 0) →
    (∀ k, w k < w m → L j x k = 0) → L i (L j x) m = L j (L i x) m

namespace System
variable (s : System I J K)
def Good (n : ℕ) (x : I → K) := ∀ k, s.w k < n → ∀ i, s.L i x k = 0

theorem minors (zero : ∀ i m, s.L i 0 m = 0) {m : I} {x : I → K}
    (g : s.Good (s.w m) x) (i j : J) :
    s.D i m * s.L j x m = s.D j m * s.L i x m := by
  have red (u v : J) : s.L u (s.L v x) m = s.D u m * s.L v x m := by
    have a := s.triangular u m (s.L v x) 0 (fun k h => g k h v)
    simpa only [zero, Pi.zero_apply,sub_zero] using a
  rw [← red, ← red]
  exact s.bracket i j m x (fun k h => g k h i) (fun k h => g k h j)

def next (x : I → K) (m : I) : K :=
  if h : 0 < s.w m then x m - s.L (s.pivot m h).choose x m / s.D (s.pivot m h).choose m
  else x m

theorem repair (zero : ∀ i m, s.L i 0 m = 0) {m : I} {x y : I → K}
    (g : s.Good (s.w m) x) (a : Lower s.w m y x) (e : y m = s.next x m)
    (j : J) : s.L j y m = 0 := by
  by_cases h : 0 < s.w m
  · let i := (s.pivot m h).choose
    have nz : s.D i m ≠ 0 := (s.pivot m h).choose_spec
    have v : y m = x m - s.L i x m / s.D i m := by rw [e,next,dite_eq_left h]
    have p := s.triangular j m y x a
    rw [v] at p
    field_simp at p
    apply mul_left_cancel₀ nz
    linear_combination p + s.minors zero g i j
  · exact s.init _ _ (by omega) _

def iterate (seed : I → K) : ℕ → I → K
 | 0 => seed
 | n+1 => fun m => if s.w m = n then s.next (iterate seed n) m else iterate seed n m

theorem stable (seed : I → K) (m : I) (n : ℕ) (h : s.w m < n) :
    s.iterate seed n m = s.iterate seed (s.w m+1) m := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases a : s.w m = n
    · rw [a]
    rw [iterate]; exact (ite_eq_right a).trans (ih (by omega))

theorem valid (zero : ∀ i m, s.L i 0 m = 0) (seed : I → K) (n : ℕ) :
    s.Good n (s.iterate seed n) := by
  induction n with
  | zero => intro k h; omega
  | succ n ih =>
    intro m hm j
    have eq (k : I) (h : s.w k < n) :
        s.iterate seed (n+1) k = s.iterate seed n k := by simp only [iterate,h.ne,ite_false]
    have a : Lower s.w m (s.iterate seed (n+1)) (s.iterate seed n) :=
      fun k h => eq k (by omega)
    by_cases e : s.w m = n
    · exact s.repair zero (by rw [e]; exact ih) a (by simp only [iterate,e,ite_true]) j
    have p := s.triangular j m _ _ a
    rw [eq m (by omega),ih m (by omega) j,sub_self,mul_zero,sub_zero] at p
    exact p

def solution (seed : I → K) (m : I) := s.iterate seed (s.w m+1) m

theorem forced (zero : ∀ i m, s.L i 0 m = 0) (seed : I → K) :
    ∃! x : I → K, (∀ m, s.w m = 0 → x m = seed m) ∧ ∀ j m, s.L j x m = 0 := by
  have e (m : I) (h : s.w m = 0) : s.solution seed m = seed m := by
    simp [solution,h,iterate,next]
  have ok (j : J) (m : I) : s.L j (s.solution seed) m = 0 := by
    have p := s.triangular j m (s.solution seed) (s.iterate seed (s.w m+1))
        (fun k h => (s.stable seed k _ (by omega)).symm)
    rw [s.valid zero seed _ m (Nat.lt_succ_self _) j,sub_zero] at p
    exact p.trans (by rw [solution,sub_self,mul_zero])
  refine ⟨s.solution seed,⟨e,ok⟩,?_⟩
  rintro y ⟨b,c⟩
  funext m
  induction m using WellFounded.induction (measure s.w).wf with
  | h m ih =>
    by_cases a : s.w m = 0
    · rw [e m a,b m a]
    obtain ⟨i,nz⟩ := s.pivot m (by omega)
    have p := s.triangular i m y (s.solution seed) ih
    rw [c,ok,sub_zero] at p
    exact sub_eq_zero.mp ((mul_eq_zero.mp p.symm).resolve_left nz)

end System
#print axioms System.minors
#print axioms System.repair
#print axioms System.valid
#print axioms System.forced
end Closure
