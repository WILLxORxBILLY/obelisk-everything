import Mathlib
/-! # Time, the speed limit, and all kinds of news. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 88.
A law of order 2 is a metric B (two-way, with real numbers, on the directions of waves). A wave p goes on by itself if B p p = 0. The order of making goes along t. News of any shape v along the layers must be able to go on with a real beat w: B (v + w t) (v + w t) = 0. With a beat that is not real it grows without bound. -/
open Finset
set_option linter.unusedSectionVars false
namespace Time
section cone
variable {V : Type*} [AddCommGroup V] [Module ℝ V] (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
theorem expand (two : ∀ x y, B x y = B y x) (v t : V) (w : ℝ) : B (v + w • t) (v + w • t) = B v v + 2 * w * B t v + w ^ 2 * B t t := by
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]; rw [two v t]; ring
/-- **1. One direction stands against all others.** Let the law see every direction (nothing is square to all), let the next layer be settled by the ones before (B t t is not 0), and let news of each shape have a real beat. Then whatever is square to t is of the opposite kind. So there is one time, and all the rest is space. -/
theorem one_against_all (two : ∀ x y, B x y = B y x) (sees : ∀ v, v ≠ 0 → ∃ u, B v u ≠ 0) (t : V) (settled : B t t ≠ 0) (real : ∀ v, ∃ w : ℝ, B (v + w • t) (v + w • t) = 0) (v : V) (hv : v ≠ 0) (side : B t v = 0) : B t t * B v v < 0 := by
  have le : ∀ v, B t v = 0 → B t t * B v v ≤ 0 := fun v s => by
    obtain ⟨w, h⟩ := real v; rw [expand B two, s] at h
    have : B v v = -(w ^ 2 * B t t) := by linarith
    rw [this]; nlinarith [mul_self_nonneg (w * B t t)]
  rcases (le v side).lt_or_eq with h | h
  · exact h
  · exfalso
    have z : B v v = 0 := (mul_eq_zero.1 h).resolve_left settled
    obtain ⟨u, hu⟩ := sees v hv
    -- take from u what lies along t
    let x := u - (B t u / B t t) • t
    have xt : B t x = 0 := by simp only [x, map_sub, map_smul, smul_eq_mul]; field_simp
    have vx : B v x = B v u := by simp only [x, map_sub, map_smul, smul_eq_mul]; rw [two v t, side]; ring
    have all : ∀ s : ℝ, B t t * (B x x + 2 * s * B v u) ≤ 0 := fun s => by
      have l := le (x + s • v) (by rw [map_add, map_smul, xt, side]; simp)
      rw [expand B two x v s, z, vx] at l; linarith [l]
    have a := all ((1 - B t t * B x x) / (2 * (B t t * B v u)))
    have ne : B t t * B v u ≠ 0 := mul_ne_zero settled hu
    have e : B t t * (B x x + 2 * ((1 - B t t * B x x) / (2 * (B t t * B v u))) * B v u) = 1 := by field_simp; ring
    linarith
/-- **2. And then it does go.** If all that is square to t is of the opposite kind, news of each shape has a real beat. -/
theorem then_it_goes (two : ∀ x y, B x y = B y x) (t : V) (settled : B t t ≠ 0) (against : ∀ v, B t v = 0 → B t t * B v v ≤ 0) (v : V) : ∃ w : ℝ, B (v + w • t) (v + w • t) = 0 := by
  let x := v - (B t v / B t t) • t
  have xt : B t x = 0 := by simp only [x, map_sub, map_smul, smul_eq_mul]; field_simp
  have l := against x xt
  have sq : 0 ≤ -(B t t * B x x) / (B t t) ^ 2 := div_nonneg (by linarith) (by positivity)
  refine ⟨Real.sqrt (-(B t t * B x x) / (B t t) ^ 2) - B t v / B t t, ?_⟩
  have e : v + (Real.sqrt (-(B t t * B x x) / (B t t) ^ 2) - B t v / B t t) • t = x + Real.sqrt (-(B t t * B x x) / (B t t) ^ 2) • t := by simp only [x, sub_smul]; abel
  rw [e, expand B two, xt, Real.sq_sqrt sq]; field_simp; ring
end cone
section net
/-- **3. On the net: what grows and what stays.** From layer to layer a wave is multiplied by z, and the law says z + 1/z = 2 - 4 s. If s is between 0 and 1, z has just the size 1: the news goes on and stays as large as it is. -/
theorem stays (z : ℂ) (hz : z ≠ 0) (s : ℝ) (h0 : 0 ≤ s) (h1 : s ≤ 1) (h : z + z⁻¹ = ((2 - 4 * s : ℝ) : ℂ)) : Complex.normSq z = 1 := by
  have n : 0 < Complex.normSq z := Complex.normSq_pos.2 hz
  have re := congrArg Complex.re h; have i := congrArg Complex.im h
  simp only [Complex.add_re, Complex.add_im, Complex.inv_re, Complex.inv_im, Complex.ofReal_re, Complex.ofReal_im] at re i
  have q : Complex.normSq z = z.re * z.re + z.im * z.im := Complex.normSq_apply z
  set N := Complex.normSq z with hN
  have i' : z.im * (N - 1) = 0 := by have : z.im * N + -z.im = 0 := by field_simp at i; linarith
                                     linarith
  rcases mul_eq_zero.1 i' with y | y
  · -- z is a real number: then z + 1/z lies between -2 and 2 only for 1 and -1
    rw [y] at q; simp only [mul_zero, add_zero] at q
    have xne : z.re ≠ 0 := fun e => by rw [e] at q; simp at q; linarith
    have r : z.re ^ 2 + 1 = (2 - 4 * s) * z.re := by rw [q] at re; field_simp at re; nlinarith [re]
    have : (z.re ^ 2 - 1) ^ 2 ≤ 0 := by
      have b : (z.re ^ 2 + 1) ^ 2 ≤ 4 * z.re ^ 2 := by rw [r, mul_pow]; nlinarith [sq_nonneg z.re, mul_nonneg h0 (sub_nonneg.2 h1)]
      nlinarith
    have c : z.re ^ 2 - 1 = 0 := by have := le_antisymm this (sq_nonneg _); exact pow_eq_zero_iff (two_ne_zero) |>.1 this
    rw [q]; nlinarith
  · linarith
/-- **4. Outside it grows.** If s is less than 0 or more than 1, there is a wave that is larger by the same factor, more than 1, at each layer. -/
theorem grows (s : ℝ) (h : s < 0 ∨ 1 < s) : ∃ z : ℝ, 1 < |z| ∧ z + z⁻¹ = 2 - 4 * s := by
  let r := 2 - 4 * s
  have big : 4 < r ^ 2 := by rcases h with h | h <;> simp only [r] <;> nlinarith
  have d : 0 < r ^ 2 - 4 := by linarith
  have sq := Real.sq_sqrt d.le; have sp := Real.sqrt_pos.2 d
  rcases h with h | h
  · have rp : 2 < r := by simp only [r]; linarith
    refine ⟨(r + Real.sqrt (r ^ 2 - 4)) / 2, by rw [abs_of_pos (by linarith)]; linarith, ?_⟩
    have : (r + Real.sqrt (r ^ 2 - 4)) ≠ 0 := by linarith
    show _ = r; field_simp; nlinarith
  · have rp : r < -2 := by simp only [r]; linarith
    refine ⟨(r - Real.sqrt (r ^ 2 - 4)) / 2, by rw [abs_of_neg (by linarith)]; linarith, ?_⟩
    have : (r - Real.sqrt (r ^ 2 - 4)) ≠ 0 := by linarith
    show _ = r; field_simp; nlinarith
/-- **5. Time and the speed limit in one.** On the grid the law gives s = the sum over the other directions of c i x (a number between 0 and 1, set by the shape of the wave), with c i = - g t / g i. News of every shape stays small just when each c i is at least 0 (so t stands against each of them) and they add up to 1 at most (so nothing goes faster than the net can follow). -/
theorem time_and_speed {ι : Type*} [Fintype ι] [DecidableEq ι] (c : ι → ℝ) : (∀ x : ι → ℝ, (∀ i, 0 ≤ x i ∧ x i ≤ 1) → 0 ≤ ∑ i, c i * x i ∧ ∑ i, c i * x i ≤ 1) ↔ (∀ i, 0 ≤ c i) ∧ ∑ i, c i ≤ 1 := by
  constructor
  · intro h; refine ⟨fun i => ?_, by simpa using (h (fun _ => 1) fun _ => ⟨zero_le_one, le_rfl⟩).2⟩
    have := (h (fun j => if j = i then 1 else 0) fun j => by by_cases e : j = i <;> simp [e]).1
    simpa using this
  · rintro ⟨p, s⟩ x hx
    exact ⟨sum_nonneg fun i _ => mul_nonneg (p i) (hx i).1, (sum_le_sum fun i _ => mul_le_of_le_one_right (p i) (hx i).2).trans s⟩
end net
/-- **6. The number of laws and its mirror.** For news of kind k in D directions the count is C(D, k) C(D + 1, k) / (k + 1) (1: a number at a place, 2: an arrow on a link, 3: a length). Kind k and kind D - k have the same number of laws. So lengths have as many laws as places just when 3 = D - 1. -/
theorem mirror (D k : ℕ) (h : k ≤ D) : (D.choose k * (D + 1).choose k) * (D - k + 1) = (D.choose (D - k) * (D + 1).choose (D - k)) * (k + 1) := by
  have a : D.choose (D - k) = D.choose k := Nat.choose_symm h
  have b : (D + 1).choose (D - k) = (D + 1).choose (k + 1) := by rw [← Nat.choose_symm (show k + 1 ≤ D + 1 by omega)]; congr 1; omega
  have c := Nat.choose_succ_right_eq (D + 1) k
  rw [a, b, mul_assoc, mul_assoc, c, show D + 1 - k = D - k + 1 by omega]
/-- **7. One metric for all, or none.** A kind of news with a metric of its own would be moved by another move of places than the lengths are: if the lengths are moved along u, it is moved along A u, with one fixed map A (the one metric turned by the other, times the strength). Moves follow one another: first along a fixed step a, then along a field that grows as L x. What comes of the two, one way round less the other, must be the move that goes with what comes of them for the lengths. That says A L A a = A L a. So A is nothing (that news is not read at all), or A changes nothing: it has the same metric and the same strength. -/
theorem one_metric {K V : Type*} [Field K] [AddCommGroup V] [Module K V] (A : V →ₗ[K] V) (follow : ∀ (L : V →ₗ[K] V) (a : V), A (L (A a)) = A (L a)) : A = 0 ∨ A = LinearMap.id := by
  by_cases z : A = 0
  · exact .inl z
  · right; ext a; by_contra ne
    obtain ⟨u, hu⟩ : ∃ u, A u ≠ 0 := by by_contra h; push_neg at h; exact z (LinearMap.ext h)
    have w : A a - a ≠ 0 := sub_ne_zero.2 ne
    obtain ⟨f, hf⟩ := not_forall.1 ((Module.forall_dual_apply_eq_zero_iff K (A a - a)).not.2 w)
    have := follow (f.smulRight u) a
    simp only [LinearMap.smulRight_apply, map_smul] at this
    have g : f (A a - a) • A u = 0 := by rw [map_sub, sub_smul, this, sub_self]
    exact hu ((smul_eq_zero.1 g).resolve_left hf)
section core
/-! Why small news stays small. In the core a acts on x by x + B(a, x) a, and B(a, a) = 0. -/
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M] (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)
/-- an act done twice is no act -/
theorem back (self : ∀ a, B a a = 0) (a : M) : Function.Involutive fun x => x + B a x • a := fun x => by
  have t : ∀ y : M, y + y = 0 := fun y => by rw [← two_smul (ZMod 2) y, show (2 : ZMod 2) = 0 from rfl, zero_smul]
  simp only [map_add, map_smul, self, smul_zero, add_zero]; rw [add_assoc, t, add_zero]
/-- a row of acts, one after the other, as a shuffle of all meanings -/
def row (self : ∀ a, B a a = 0) (l : List M) : Equiv.Perm M := (l.map fun a => (back B self a).toPerm).prod
/-- **8. No step made of acts makes news grow.** Let there be finitely many meanings. Take any reading f of them, in any numbers, and any row of acts. If the row makes the reading z times as large, then z has just the size 1. So "small news stays small" is no demand of its own: it holds because each act can be taken back. -/
theorem acts_never_grow [Finite M] (self : ∀ a, B a a = 0) (l : List M) (f : M → ℂ) (some : f ≠ 0) (z : ℂ) (h : ∀ m, f (row B self l m) = z * f m) : ‖z‖ = 1 := by
  have p : ∀ n m, f ((row B self l ^ n) m) = z ^ n * f m := fun n => by
    induction n with
    | zero => intro m; simp
    | succ n ih => intro m; rw [pow_succ', Equiv.Perm.mul_apply, h, ih, pow_succ']; ring
  obtain ⟨m, hm⟩ := Function.ne_iff.1 some
  have o := p (orderOf (row B self l)) m
  rw [pow_orderOf_eq_one, Equiv.Perm.one_apply] at o
  have one : z ^ orderOf (row B self l) = 1 := by
    have : (z ^ orderOf (row B self l) - 1) * f m = 0 := by rw [sub_mul, one_mul, ← o, sub_self]
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hm)
  have pos : orderOf (row B self l) ≠ 0 := (orderOf_pos _).ne'
  have nn : ‖z‖ ^ orderOf (row B self l) = 1 := by rw [← norm_pow, one, norm_one]
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg z) pos).1 nn
end core
end Time
#print axioms Time.one_against_all
#print axioms Time.then_it_goes
#print axioms Time.stays
#print axioms Time.grows
#print axioms Time.time_and_speed
#print axioms Time.mirror
#print axioms Time.one_metric
#print axioms Time.acts_never_grow
