import Mathlib

/-!
# Round 60 (Lincoln session): what every act leaves alone

A start of `n` things is a table `A` over GF(2): `A i j = 1` when `i` and `j` are other, `0` when silent.
A meaning is a sum of start things, a vector `v`. Comparing adds up, so the comparison of `u` and `v` is
`u ⬝ᵥ (A *ᵥ v)`. Every made thing means such a sum, so "left alone by every act" is "silent to every meaning".
-/

open Matrix

variable {n : ℕ}

/-- comparing adds up -/
def om (A : Matrix (Fin n) (Fin n) (ZMod 2)) (u v : Fin n → ZMod 2) : ZMod 2 := u ⬝ᵥ (A *ᵥ v)

/-- the start thing `i`, as a meaning -/
def st (i : Fin n) : Fin n → ZMod 2 := Pi.single i 1

theorem om_start (A : Matrix (Fin n) (Fin n) (ZMod 2)) (i : Fin n) (v : Fin n → ZMod 2) :
    om A (st i) v = (A *ᵥ v) i := by
  simp [om, st]

/-- silent to every start thing just when `A v = 0` -/
theorem silent_starts_iff (A : Matrix (Fin n) (Fin n) (ZMod 2)) (v : Fin n → ZMod 2) :
    (∀ i, om A (st i) v = 0) ↔ A *ᵥ v = 0 := by
  constructor
  · intro h; funext i; simpa [om_start] using h i
  · intro h i; rw [om_start, h]; rfl

/-- silent to every start thing is silent to every meaning, so to every made thing -/
theorem silent_all_iff (A : Matrix (Fin n) (Fin n) (ZMod 2)) (v : Fin n → ZMod 2) :
    (∀ u, om A u v = 0) ↔ (∀ i, om A (st i) v = 0) := by
  constructor
  · intro h i; exact h _
  · intro h u; have := (silent_starts_iff A v).1 h; simp [om, this]

/-- what lasts is the kernel of the table -/
theorem lasting_iff (A : Matrix (Fin n) (Fin n) (ZMod 2)) (v : Fin n → ZMod 2) :
    (∀ u, om A u v = 0) ↔ v ∈ LinearMap.ker A.mulVecLin := by
  rw [silent_all_iff, silent_starts_iff, LinearMap.mem_ker, Matrix.mulVecLin_apply]

/-- how many last: n - rank -/
theorem lasting_count (A : Matrix (Fin n) (Fin n) (ZMod 2)) :
    Module.finrank (ZMod 2) (LinearMap.ker A.mulVecLin) = n - A.rank := by
  have h := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  rw [Module.finrank_fin_fun] at h
  unfold Matrix.rank
  omega

/-- links: with the table `Bᵀ * B` (B says which points each link ends at), a set of links meeting
every point an even number of times (a ring) lasts -/
theorem ring_lasts {p : ℕ} (B : Matrix (Fin p) (Fin n) (ZMod 2)) (c : Fin n → ZMod 2)
    (h : B *ᵥ c = 0) : (Bᵀ * B) *ᵥ c = 0 := by
  rw [← Matrix.mulVec_mulVec, h, Matrix.mulVec_zero]

/-- links: a set of links meeting every point an odd number of times lasts too -/
theorem odd_everywhere_lasts {p : ℕ} (B : Matrix (Fin p) (Fin n) (ZMod 2)) (c : Fin n → ZMod 2)
    (hB : ∀ j, ∑ i, B i j = 0) (h : B *ᵥ c = fun _ => 1) : (Bᵀ * B) *ᵥ c = 0 := by
  rw [← Matrix.mulVec_mulVec, h]
  funext j
  simp [Matrix.mulVec, dotProduct, Matrix.transpose_apply, hB j]

/-- no act makes a lasting thing: if u and v are other, u + v is not left alone by every act.
The hypothesis is the core's "a thing is silent to itself", said of every meaning. -/
theorem no_act_makes_lasting (A : Matrix (Fin n) (Fin n) (ZMod 2)) (hself : ∀ u, om A u u = 0)
    (u v : Fin n → ZMod 2) (hother : om A u v = 1) : A *ᵥ (u + v) ≠ 0 := by
  intro h
  have h2 : A *ᵥ u + A *ᵥ v = 0 := by rw [← Matrix.mulVec_add]; exact h
  have h3 : A *ᵥ v = A *ᵥ u := by
    funext i
    have hi := congrFun h2 i
    simp only [Pi.add_apply, Pi.zero_apply] at hi
    have : (A *ᵥ v) i = -((A *ᵥ u) i) := eq_neg_of_add_eq_zero_right hi
    rw [this, ZMod.neg_eq_self_mod_two]
  have h4 : om A u v = om A u u := by simp only [om, h3]
  rw [h4, hself] at hother
  exact absurd hother (by decide)

/-- five each two other -/
def K5 : Matrix (Fin 5) (Fin 5) (ZMod 2) := fun i j => if i = j then 0 else 1

/-- their sum lasts: the kept J of a complete place -/
theorem five_sum_lasts : K5 *ᵥ (fun _ => 1) = 0 := by
  funext i; fin_cases i <;> simp [K5, Matrix.mulVec, dotProduct, Fin.sum_univ_five] <;> decide

/-- and a single one of the five does not -/
theorem one_of_five_does_not : K5 *ᵥ st 0 ≠ 0 := by
  intro h; have := congrFun h 1; simp [K5, st, Matrix.mulVec, dotProduct, Fin.sum_univ_five] at this

#print axioms lasting_iff
#print axioms lasting_count
#print axioms ring_lasts
#print axioms odd_everywhere_lasts
#print axioms five_sum_lasts
#print axioms one_of_five_does_not
#print axioms no_act_makes_lasting
