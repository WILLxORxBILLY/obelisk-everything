import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Algebra.Group.Basic

/-!
A binary obstruction to subdivision. No continuity or finiteness of the
control set is assumed. In CyclicPairs the generator must belong to K.
-/
namespace Obelisk.Bisection

def CyclicPairs (K : Type*) [CommGroup K] : Prop :=
  ∀ x y : K, ∃ t : K, ∃ i j : ℕ, x = t ^ i ∧ y = t ^ j

variable {K : Type*} [CommGroup K]

def HasHalf (x : K) : Prop := ∃ u : K, u ^ 2 = x
def IsBit (b : K → Bool) : Prop := ∀ x y, b (x * y) = (b x ^^ b y)
def AllDepths (f : K) : Prop := ∀ n : ℕ, ∃ r : K, r ^ (2 ^ n : ℕ) = f
def Tower (f : K) : Prop := ∃ u : ℕ → K, u 0 = f ∧ ∀ n, (u (n+1)) ^ 2 = u n

private theorem odd_of_no_half {t : K} {m : ℕ} (h : ¬HasHalf (t ^ m)) : Odd m := by
  rw [← Nat.not_even_iff_odd]
  rintro ⟨n, e⟩
  exact h ⟨t ^ n, by rw [e, pow_add, sq]⟩

private theorem half_mul {x y : K} (hx : HasHalf x) : HasHalf (x*y) ↔ HasHalf y := by
  obtain ⟨a,rfl⟩ := hx
  constructor
  · rintro ⟨b,h⟩
    exact ⟨a⁻¹ * b, by rw [mul_pow, inv_pow, h, inv_mul_cancel_left]⟩
  · rintro ⟨b,rfl⟩
    exact ⟨a*b, mul_pow _ _ _⟩

theorem two_nonsquares (pair : CyclicPairs K) {x y : K}
    (hx : ¬HasHalf x) (hy : ¬HasHalf y) : HasHalf (x*y) := by
  obtain ⟨t,i,j,rfl,rfl⟩ := pair x y
  obtain ⟨k,hk⟩ := odd_of_no_half hx
  obtain ⟨l,hl⟩ := odd_of_no_half hy
  have e : i+j = (k+l+1)+(k+l+1) := by omega
  exact ⟨t^(k+l+1), by rw [← pow_add, e, sq, ← pow_add]⟩

open Classical in
noncomputable def obstruction (x : K) : Bool := if HasHalf x then false else true

theorem obstruction_bit (pair : CyclicPairs K) : IsBit (obstruction : K → Bool) := by
  intro x y
  by_cases hx : HasHalf x
  · simp [obstruction, half_mul hx, hx]
  by_cases hy : HasHalf y
  · rw [mul_comm]
    simp [obstruction, half_mul hy, hx, hy]
  · simp [obstruction, two_nonsquares pair hx hy, hx, hy]

theorem half_iff (pair : CyclicPairs K) (f : K) :
    HasHalf f ↔ ∀ b : K → Bool, IsBit b → b f = false := by
  constructor
  · rintro ⟨u,rfl⟩ b hb
    rw [sq,hb]
    cases b u <;> rfl
  · intro h
    by_contra bad
    simpa [obstruction, bad] using h obstruction (obstruction_bit pair)


/-- Whenever a nonzero bit exists, it is the only one. -/
theorem unique_bit (pair : CyclicPairs K) {b : K → Bool} (hb : IsBit b)
    {f : K} (hf : b f = true) : b = obstruction := by
  have nf : ¬HasHalf f := by
    intro h
    exact Bool.noConfusion (hf.symm.trans ((half_iff pair f).mp h b hb))
  funext x
  by_cases hx : HasHalf x
  · simpa [obstruction,hx] using (half_iff pair x).mp hx b hb
  · have h := (half_iff pair (f*x)).mp (two_nonsquares pair nf hx) b hb
    rw [hb,hf] at h
    cases hbx : b x <;> simp [obstruction,hx,hbx] at h ⊢

/-- One element of order four with roots at every depth suffices.
There is no compatibility hypothesis on the roots supplied at each depth. -/
theorem all_halves (pair : CyclicPairs K) (finiteReturn : ∀ x : K, ∃ m : ℕ, m ≠ 0 ∧ x^m = 1)
    {f : K} (h4 : f^4 = 1) (h2 : f^2 ≠ 1) (deep : AllDepths f) :
    ∀ x : K, HasHalf x := by
  intro x
  obtain ⟨m,hm,xe⟩ := finiteReturn x
  obtain ⟨n,d,hd,rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm
  obtain ⟨r,hr⟩ := deep n
  obtain ⟨t,i,j,hi,hj⟩ := pair x r
  by_contra bad
  rw [hi] at bad xe
  have odd := (odd_of_no_half bad).mul hd
  have ret : f ^ (i*d) = 1 := by
    rw [← hr,hj,← pow_mul,← pow_mul]
    rw [show j * (2 ^ n * (i*d)) = i * (2 ^ n * d) * j by ac_rfl, pow_mul, pow_mul, xe, one_pow]
  obtain ⟨k,hk⟩ := odd
  have h := congrArg (fun a : K => a^2) ret
  change (f^(i*d))^2 = (1 : K)^2 at h
  rw [← pow_mul, show i*d*2 = 4*k + 2 by omega, pow_add, pow_mul, h4, one_pow,
    one_mul, one_pow] at h
  exact h2 h

theorem tower_of_halves (all : ∀ x : K, HasHalf x) (f : K) : Tower f := by
  let s := fun x => Classical.choose (all x)
  let u : ℕ → K := Nat.rec f (fun _ v => s v)
  exact ⟨u,rfl,fun n => Classical.choose_spec (all (u n))⟩

theorem depths_of_tower {f : K} (h : Tower f) : AllDepths f := by
  obtain ⟨u,h0,hu⟩ := h
  intro n
  refine ⟨u n, ?_⟩
  induction n with
  | zero => simpa using h0
  | succ n ih => rw [pow_succ',pow_mul,hu,ih]

theorem tower_iff (pair : CyclicPairs K) (finiteReturn : ∀ x : K, ∃ m : ℕ, m ≠ 0 ∧ x^m = 1)
    {f : K} (h4 : f^4 = 1) (h2 : f^2 ≠ 1) :
    Tower f ↔ ∀ b : K → Bool, IsBit b → ∀ x, b x = false := by
  constructor
  · intro h b hb x
    exact (half_iff pair x).mp (all_halves pair finiteReturn h4 h2 (depths_of_tower h) x) b hb
  · intro h
    exact tower_of_halves (fun x => (half_iff pair x).mpr (fun b hb => h b hb x)) f

end Obelisk.Bisection
#print axioms Obelisk.Bisection.obstruction_bit
#print axioms Obelisk.Bisection.half_iff
#print axioms Obelisk.Bisection.unique_bit
#print axioms Obelisk.Bisection.all_halves
#print axioms Obelisk.Bisection.tower_of_halves
#print axioms Obelisk.Bisection.depths_of_tower
#print axioms Obelisk.Bisection.tower_iff
