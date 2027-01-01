import Mathlib
/-! # What can native readings see of an act, its source and its sign? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. -/
open Finset
namespace Contact
/-! ## 1. Every native reading goes by the table of comparisons alone -/
/-- What can be built from ports: a port, other (the sum), a turn, a making (nothing if the two are silent). -/
inductive Term (ι : Type*)
  | port (i : ι)
  | other (s t : Term ι)
  | turn (p x : Term ι)
  | make (s t : Term ι)
set_option linter.unusedSectionVars false
section one
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]
def value (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (ρ : ι → V) : Term ι → V
  | .port i => ρ i
  | .other s t => value B ρ s + value B ρ t
  | .turn p x => value B ρ x + B (value B ρ p) (value B ρ x) • value B ρ p
  | .make s t => B (value B ρ s) (value B ρ t) • (value B ρ s + value B ρ t)
/-- The same, from the table M alone: which ports are in the sum. -/
def byTable (M : ι → ι → ZMod 2) (c d : ι → ZMod 2) : ZMod 2 := ∑ i, ∑ j, c i * d j * M i j
def parts (M : ι → ι → ZMod 2) : Term ι → ι → ZMod 2
  | .port i => Pi.single i 1
  | .other s t => parts M s + parts M t
  | .turn p x => parts M x + byTable M (parts M p) (parts M x) • parts M p
  | .make s t => byTable M (parts M s) (parts M t) • (parts M s + parts M t)
def sum_ (ρ : ι → V) (c : ι → ZMod 2) : V := ∑ i, c i • ρ i
theorem sum_add (ρ : ι → V) (c d : ι → ZMod 2) : sum_ ρ (c + d) = sum_ ρ c + sum_ ρ d := by simp [sum_, add_smul, Finset.sum_add_distrib]
theorem sum_smul (ρ : ι → V) (a : ZMod 2) (c : ι → ZMod 2) : sum_ ρ (a • c) = a • sum_ ρ c := by simp [sum_, Finset.smul_sum, smul_smul]
theorem sum_single (ρ : ι → V) (i : ι) : sum_ ρ (Pi.single i 1) = ρ i := by
  unfold sum_; rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [Pi.single_eq_of_ne hj]
  · intro h; exact absurd (Finset.mem_univ i) h
theorem compare_sum (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (ρ : ι → V) (c d : ι → ZMod 2) : B (sum_ ρ c) (sum_ ρ d) = byTable (fun i j => B (ρ i) (ρ j)) c d := by
  simp only [sum_, byTable, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul]
  simp only [Finset.mul_sum]; rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
theorem value_parts (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (ρ : ι → V) (t : Term ι) : value B ρ t = sum_ ρ (parts (fun i j => B (ρ i) (ρ j)) t) := by
  induction t with
  | port i => simp only [value, parts]; exact (sum_single ρ i).symm
  | other s t hs ht => simp only [value, parts]; rw [hs, ht, sum_add]
  | turn p x hp hx => simp only [value, parts]; rw [hp, hx, sum_add, sum_smul, compare_sum]
  | make s t hs ht => simp only [value, parts]; rw [hs, ht, sum_smul, sum_add, compare_sum]
/-- **1. Two installations with the same table of comparisons give the same answer to every question that can be built:** whatever is made, turned and compared. So no reading can tell them apart: not a swapped source, not another copy. -/
theorem only_the_table {W : Type*} [AddCommGroup W] [Module (ZMod 2) W] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (ρ : ι → V) (C : W →ₗ[ZMod 2] W →ₗ[ZMod 2] ZMod 2) (σ : ι → W) (same : ∀ i j, B (ρ i) (ρ j) = C (σ i) (σ j)) (s t : Term ι) : B (value B ρ s) (value B ρ t) = C (value C σ s) (value C σ t) := by
  have e : (fun i j => B (ρ i) (ρ j)) = fun i j => C (σ i) (σ j) := by funext i j; exact same i j
  rw [value_parts B ρ s, value_parts B ρ t, value_parts C σ s, value_parts C σ t, compare_sum, compare_sum, e]
/-- A twin: port k is replaced by something with the same comparisons to all ports. Every answer stays. -/
theorem twin_unseen (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (ρ : ι → V) (k : ι) (v : V) (self : B v v = B (ρ k) (ρ k)) (l : ∀ j, j ≠ k → B v (ρ j) = B (ρ k) (ρ j)) (r : ∀ j, j ≠ k → B (ρ j) v = B (ρ j) (ρ k)) (s t : Term ι) : B (value B ρ s) (value B ρ t) = B (value B (Function.update ρ k v) s) (value B (Function.update ρ k v) t) := by
  refine only_the_table B ρ B _ (fun i j => ?_) s t
  by_cases hi : i = k <;> by_cases hj : j = k
  · subst hi; subst hj; simp [self]
  · subst hi; simp [Function.update_of_ne hj, l j hj]
  · subst hj; simp [Function.update_of_ne hi, r i hi]
  · simp [Function.update_of_ne hi, Function.update_of_ne hj]
end one
/-! ## 2. Two contacts and the sign between their two orders -/
/-- **2. The rule for the sign.** U is a sum of two parts, V is a sum of two parts, and part i of U passes part j of V with the sign ε i j. If the four products are independent, then U V is a multiple of V U exactly when the four signs are the same, and then that sign is the multiple. -/
theorem one_sign {K A : Type*} [Field K] [Ring A] [Algebra K A] (x z : Fin 2 → A) (a c : Fin 2 → K) (ε : Fin 2 → Fin 2 → K) (ha : ∀ i, a i ≠ 0) (hc : ∀ j, c j ≠ 0) (pass : ∀ i j, x i * z j = ε i j • (z j * x i)) (ind : LinearIndependent K fun p : Fin 2 × Fin 2 => z p.2 * x p.1) (l : K) :
    (∑ i, a i • x i) * (∑ j, c j • z j) = l • ((∑ j, c j • z j) * ∑ i, a i • x i) ↔ ∀ i j, ε i j = l := by
  have left : (∑ i, a i • x i) * (∑ j, c j • z j) = ∑ p : Fin 2 × Fin 2, (a p.1 * c p.2 * ε p.1 p.2) • (z p.2 * x p.1) := by
    rw [Finset.sum_mul_sum, Fintype.sum_prod_type]; refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [smul_mul_smul_comm, pass, smul_smul]
  have right : l • ((∑ j, c j • z j) * ∑ i, a i • x i) = ∑ p : Fin 2 × Fin 2, (a p.1 * c p.2 * l) • (z p.2 * x p.1) := by
    rw [Finset.sum_mul_sum, Finset.sum_comm, Fintype.sum_prod_type, Finset.smul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.smul_sum]; refine Finset.sum_congr rfl fun j _ => ?_
    rw [smul_mul_smul_comm, smul_smul]; congr 1; ring
  rw [left, right]
  constructor
  · intro h i j
    have h0 : ∑ p : Fin 2 × Fin 2, (a p.1 * c p.2 * ε p.1 p.2 - a p.1 * c p.2 * l) • (z p.2 * x p.1) = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib]; exact sub_eq_zero.mpr h
    have := Fintype.linearIndependent_iff.mp ind _ h0 (i, j)
    have h1 : a i * c j * (ε i j - l) = 0 := by rw [mul_sub]; exact this
    rcases mul_eq_zero.mp h1 with h2 | h2
    · exact absurd h2 (mul_ne_zero (ha i) (hc j))
    · exact sub_eq_zero.mp h2
  · intro h; refine Finset.sum_congr rfl fun p _ => by rw [h]
/-! ## 3. The sign belongs to the makers, not to what they made -/
section three
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def turn (p x : V) : V := x + B p x • p
theorem two (c : ZMod 2) : c + c = 0 := by revert c; decide
theorem twoV (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
/-- a is made of p and p + a; b of r and r + b. The four comparisons across are fixed by three bits. -/
theorem cross_table (p r a b : V) (sil : B a b = 0) : B p (r + b) = B p r + B p b ∧ B (p + a) r = B p r + B a r ∧ B (p + a) (r + b) = B p r + B p b + B a r := by
  refine ⟨by rw [map_add], by rw [map_add, LinearMap.add_apply], ?_⟩
  simp only [map_add, LinearMap.add_apply, sil, add_zero]; ring
/-- The four are the same exactly when p is silent to b and r is silent to a. -/
theorem same_four (p r a b : V) (sil : B a b = 0) : (B p (r + b) = B p r ∧ B (p + a) r = B p r ∧ B (p + a) (r + b) = B p r) ↔ (B p b = 0 ∧ B a r = 0) := by
  obtain ⟨h1, h2, h3⟩ := cross_table B p r a b sil
  rw [h1, h2, h3]; constructor
  · rintro ⟨e1, e2, _⟩; exact ⟨by simpa using e1, by simpa using e2⟩
  · rintro ⟨e1, e2⟩; rw [e1, e2]; simp
/-- **3. Other makers, the same two things, the other sign.** If a and b are silent to each other and the four comparisons are all s, then b is made just as well of r + a and r + a + b, and now the four are all s + 1. -/
theorem other_makers (self : ∀ v, B v v = 0) (p r a b : V) (sil : B a b = 0) (pa : B p a = 1) (rb : B r b = 1) (pb : B p b = 0) (ar : B a r = 0) :
    B (r + a) b = 1 ∧ (r + a) + ((r + a) + b) = b ∧ B p (r + a) = B p r + 1 ∧ B p (r + a + b) = B p r + 1 ∧ B (p + a) (r + a) = B p r + 1 ∧ B (p + a) (r + a + b) = B p r + 1 := by
  refine ⟨by rw [map_add, LinearMap.add_apply, rb, sil, add_zero], by rw [← add_assoc, twoV, zero_add], ?_, ?_, ?_, ?_⟩ <;>
    simp only [map_add, LinearMap.add_apply, pa, pb, ar, sil, self, add_zero]
/-- So no reading of the two made things, whatever it is, gives the sign. -/
theorem not_in_the_made {R : Type*} (self : ∀ v, B v v = 0) (read : V → V → R) (sign : R → ZMod 2) (p r a b : V) (sil : B a b = 0) (pa : B p a = 1) (rb : B r b = 1) (pb : B p b = 0) (ar : B a r = 0) :
    ¬ ∀ p' r' : V, B p' a = 1 → B r' b = 1 → B p' b = 0 → B a r' = 0 → sign (read a b) = B p' r' := by
  intro h
  have h1 := h p r pa rb pb ar
  obtain ⟨m1, _, m3, _, _, _⟩ := other_makers B self p r a b sil pa rb pb ar
  have h2 := h p (r + a) pa m1 pb (by rw [map_add, ar, self, add_zero])
  rw [m3, ← h1] at h2; revert h2; generalize sign (read a b) = c; revert c; decide
/-- **4. The order of two silent acts leaves nothing in what is there.** -/
theorem order_unseen (sym : ∀ u v, B u v = B v u) (a b v : V) (sil : B a b = 0) : turn B a (turn B b v) = turn B b (turn B a v) := by
  unfold turn; simp only [map_add, map_smul, smul_eq_mul, sil, sym b a, mul_zero, add_zero]; abel
/-- If the two are other, it does, for each v that is other to one of them. -/
theorem order_seen (sym : ∀ u v, B u v = B v u) (a b v : V) (oth : B a b = 1) (ind : ∀ s t : ZMod 2, s • a + t • b = 0 → s = 0 ∧ t = 0) (hit : B a v = 1 ∨ B b v = 1) : turn B a (turn B b v) ≠ turn B b (turn B a v) := by
  intro h
  have e : (B b v) • a + (B a v) • b = 0 := by
    have h2 := sub_eq_zero.mpr h
    unfold turn at h2; simp only [map_add, map_smul, smul_eq_mul, oth, sym b a, mul_one, add_smul] at h2
    have m : ∀ x : V, -x = x := fun x => by rw [neg_eq_iff_add_eq_zero, twoV]
    have h3 : (B b v) • a + -((B a v) • b) = 0 := by rw [← h2]; abel
    rwa [m] at h3
  obtain ⟨h1, h2⟩ := ind _ _ e
  rcases hit with g | g
  · rw [g] at h2; exact one_ne_zero h2
  · rw [g] at h1; exact one_ne_zero h1
/-- **5. Done and taken back is the same as never done.** -/
theorem done_undone (self : ∀ v, B v v = 0) (a v : V) : turn B a (turn B a v) = v := by
  unfold turn; simp only [map_add, map_smul, smul_eq_mul, self, mul_zero, add_zero]; rw [add_assoc, twoV, add_zero]
end three
/-! ## 4. The count of what is made -/
/-- **6. In each finished round the two signs are even, exactly.** If with each making its turned-round one is there too, and turning round flips the sign, then there are as many of one sign as of the other. No limit and no chance is needed. -/
theorem even_signs {X : Type*} [DecidableEq X] (S : Finset X) (swap : X → X) (sign : X → ℤ) (there : ∀ x ∈ S, swap x ∈ S) (back : ∀ x, swap (swap x) = x) (flips : ∀ x, sign (swap x) = - sign x) (unit : ∀ x, sign x ≠ 0) : ∑ x ∈ S, sign x = 0 := by
  refine Finset.sum_involution (fun x _ => swap x) (fun x _ => by rw [flips]; ring) (fun x _ _ h => ?_) (fun x hx => there x hx) (fun x _ => back x)
  have h' : swap x = x := h; have t := flips x; rw [h'] at t; have u := unit x; omega
end Contact
#print axioms Contact.only_the_table
#print axioms Contact.twin_unseen
#print axioms Contact.one_sign
#print axioms Contact.same_four
#print axioms Contact.other_makers
#print axioms Contact.not_in_the_made
#print axioms Contact.order_unseen
#print axioms Contact.order_seen
#print axioms Contact.done_undone
#print axioms Contact.even_signs
