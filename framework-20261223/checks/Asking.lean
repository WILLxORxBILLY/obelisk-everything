import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # An answer is a fact or a name. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 438)
V: the meanings, over two values. B x y = 1 says that x and y are other. Nothing is other to itself, and nothing but the empty meaning is silent to all. H: all sums of what one holds.
1. `fact_or_name`    there is a y that is silent to all that is held and other to x, if and only if x is no sum of what is held. An act by y done twice turns the sign of all that is other to y, and of nothing else. So either the sign of x against what is held is fixed, or an act that nobody who holds H can notice turns it over.
   `third_case`      if something else is silent to all, there is one more case, x a sum of what is held plus such a thing, and no other.
2. `one_orbit`       take any number of things that are independent over what is held. Each table of signs for them is carried into each other one by such an act. So all tables are one orbit.
3. `even`            so a weight that no such act changes is the same for each table: 1 / 2^k. Nothing is left free.
4. `asked`, `as_it_was`, `turned`  an asking, by two acts. Who asks has p, q and r, with p other to q. Acted on by q and then by q + h + r, p becomes p + h + r. h and r stay as they were. What is other to h gets q + h + r added.
5. `two_who_ask`     two who ask the same h: their two records together are p + r + p' + r', all held. So whether they agree is a fact, and the same for both. `asked_twice` is the same with one asker.
6. `asked_between`   if x, other to h, is asked between by a third, the two records together are what is held and the very thing that is other to the third one's record. So who holds that record finds a name there.
7. `one_holds_all`   with the Ellis session's run 94. Let c be other to h, so that h is open. After n have asked h, c has become c + the sum of all q + h + r, and that one thing is other to h and to the p of each one who has asked. So the one thing that holds a shared answer together is made by the askings.
8. `three_sides`     in any world: where one made thing is other to three that are silent to each other and not all alike for comparing, there is an asking, all of it made.
9. `nothing_written`  if what is asked and where the record is to be hold all start things between them, nothing is written down. No writing without a bridge.
   `the_writer_is_left_out`  and what wrote is neither among what is asked nor on record. So these two are never all there is.
10. `record_signed`, `agree_signed`  the same with signs, in any ring: the two who ask read one and the same sign. -/
open Finset BigOperators
namespace Asking
section space
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [FiniteDimensional (ZMod 2) V] (B : LinearMap.BilinForm (ZMod 2) V) (sym : ∀ x y, B x y = B y x) (nd : B.Nondegenerate)
theorem two (a : ZMod 2) (h : a ≠ 0) : a = 1 := by revert h; revert a; decide
include sym nd
theorem one_orbit {k : ℕ} (H : Submodule (ZMod 2) V) (x : Fin k → V) (free : LinearIndependent (ZMod 2) fun i => H.mkQ (x i)) (t : Fin k → ZMod 2) : ∃ y, (∀ h ∈ H, B h y = 0) ∧ ∀ i, B (x i) y = t i := by
  classical
  obtain ⟨f, hf⟩ : ∃ f : (V ⧸ H) →ₗ[ZMod 2] ZMod 2, ∀ i, f (H.mkQ (x i)) = t i := by
    let b := Basis.extend free.coe_range
    have inj : Function.Injective fun i => H.mkQ (x i) := free.injective
    refine ⟨b.constr (ZMod 2) fun v => if h : ∃ i, H.mkQ (x i) = v.1 then t h.choose else 0, fun i => ?_⟩
    have mem : H.mkQ (x i) ∈ free.coe_range.extend (Set.subset_univ _) := free.coe_range.subset_extend _ ⟨i, rfl⟩
    have e : b ⟨H.mkQ (x i), mem⟩ = H.mkQ (x i) := by simp [b]
    have hh : ∃ j, H.mkQ (x j) = H.mkQ (x i) := ⟨i, rfl⟩
    conv_lhs => rw [← e]
    rw [Basis.constr_basis, dif_pos hh, inj hh.choose_spec]
  let y := (B.toDual nd).symm (f ∘ₗ H.mkQ)
  have hy : ∀ v, B y v = f (H.mkQ v) := fun v => by
    have e : B.toDual nd y = f ∘ₗ H.mkQ := (B.toDual nd).apply_symm_apply _
    exact congrArg (fun g => g v) e
  exact ⟨y, fun h hh => by rw [sym, hy, show H.mkQ h = 0 from (Submodule.Quotient.mk_eq_zero H).2 hh, map_zero], fun i => by rw [sym, hy, hf]⟩
theorem fact_or_name (H : Submodule (ZMod 2) V) (x : V) : (∃ y, (∀ h ∈ H, B h y = 0) ∧ B x y = 1) ↔ x ∉ H := by
  constructor
  · rintro ⟨y, h, hx⟩ m; rw [h x m] at hx; exact zero_ne_one hx
  · intro n
    have free : LinearIndependent (ZMod 2) fun _ : Fin 1 => H.mkQ x := by
      rw [linearIndependent_unique_iff]; exact fun e => n ((Submodule.Quotient.mk_eq_zero H).1 e)
    obtain ⟨y, a, b⟩ := one_orbit B sym nd H (fun _ : Fin 1 => x) free fun _ => 1
    exact ⟨y, a, b 0⟩
omit sym nd in
/-- without the demand that nothing but the empty meaning is silent to all: no y that is silent to all that is held is other to x, if and only if x is a sum of what is held, plus something that is silent to everything. So beside a fact and a name there is just one more case, and only then. -/
theorem third_case (H : Submodule (ZMod 2) V) (x : V) : (∀ y, (∀ h ∈ H, B h y = 0) → B x y = 0) ↔ ∃ h ∈ H, ∀ y, B (x + h) y = 0 := by
  have d : ∀ a : ZMod 2, a + a = 0 := by decide
  constructor
  · intro none
    have : B x ∈ H.map B := by
      rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := H.map B), Submodule.mem_dualAnnihilator]
      intro y hy
      rw [Submodule.mem_dualCoannihilator] at hy
      exact none y fun h hh => hy _ (Submodule.mem_map_of_mem hh)
    obtain ⟨h, hh, e⟩ := this
    exact ⟨h, hh, fun y => by rw [map_add, LinearMap.add_apply, e]; exact d _⟩
  · rintro ⟨h, hh, e⟩ y hy
    have := e y; rwa [map_add, LinearMap.add_apply, hy h hh, add_zero] at this
end space
theorem even {k : ℕ} (w : (Fin k → ZMod 2) → ℝ) (same : ∀ t s, w (s + t) = w s) (all : ∑ s, w s = 1) (s : Fin k → ZMod 2) : w s = 1 / 2 ^ k := by
  have h : ∀ t, w t = w s := fun t => by have := same (t - s) s; rwa [add_sub_cancel] at this
  rw [sum_congr rfl fun t _ => h t, sum_const, card_univ, Fintype.card_fun, ZMod.card, Fintype.card_fin, nsmul_eq_mul] at all
  rw [eq_div_iff (by positivity), mul_comm]; exact_mod_cast all
section acts
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : LinearMap.BilinForm (ZMod 2) V)
/-- what y makes of x: x + y if they are other, and x if not -/
def act (y x : V) : V := x + B x y • y
def asking (h q r x : V) : V := act B (q + h + r) (act B q x)
theorem twice (x : V) : x + x = 0 := by rw [← two_smul (ZMod 2) x, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem asked (self : ∀ x, B x x = 0) (h p q r : V) (pq : B p q = 1) (ph : B p h = 0) (pr : B p r = 0) (qh : B q h = 0) (qr : B q r = 0) : asking B h q r p = p + h + r := by
  have e : B (p + q) (q + h + r) = 1 := by simp [pq, ph, pr, qh, qr, self]
  have t := twice q
  unfold asking act; rw [pq, one_smul, e, one_smul, show p + q + (q + h + r) = p + (q + q) + h + r by abel, t, add_zero]
theorem as_it_was (h q r z : V) (zq : B z q = 0) (zh : B z h = 0) (zr : B z r = 0) : asking B h q r z = z := by
  unfold asking act; rw [zq, zero_smul, add_zero, map_add, map_add, zq, zh, zr]; simp
theorem turned (h q r x : V) (xq : B x q = 0) (xh : B x h = 1) (xr : B x r = 0) : asking B h q r x = x + (q + h + r) := by
  unfold asking act; rw [xq, zero_smul, add_zero, map_add, map_add, xq, xh, xr]; simp
theorem two_who_ask (h p r p' r' : V) : (p + h + r) + (p' + h + r') = p + r + p' + r' := by
  have t := twice h; rw [show p + h + r + (p' + h + r') = p + r + p' + r' + (h + h) by abel, t, add_zero]
theorem asked_twice (h p r p' : V) : (p + h + r) + (p' + h + r) = p + p' := by
  have t := twice h; have s := twice r; rw [show p + h + r + (p' + h + r) = p + p' + (h + h) + (r + r) by abel, t, s, add_zero, add_zero]
/-- the third one has p₃, q₃, r₃ and asks x; its record is p₃ + x + r₃, and h becomes h + (q₃ + x + r₃) -/
theorem asked_between (self : ∀ x, B x x = 0) (h p r p' r' x p₃ q₃ r₃ : V) (pq : B p₃ q₃ = 1) (px : B p₃ x = 0) (pr : B p₃ r₃ = 0) (xq : B x q₃ = 0) (xr : B x r₃ = 0) (rx : B r₃ x = 0) (rq : B r₃ q₃ = 0) :
    (p + h + r) + (p' + (h + (q₃ + x + r₃)) + r') = (p + r + p' + r') + (q₃ + x + r₃) ∧ B (p₃ + x + r₃) (q₃ + x + r₃) = 1 := by
  refine ⟨?_, by simp [pq, px, pr, xq, xr, rx, rq, self]⟩
  have t := twice h; rw [show p + h + r + (p' + (h + (q₃ + x + r₃)) + r') = p + r + p' + r' + (q₃ + x + r₃) + (h + h) by abel, t, add_zero]
/-- what c has become when n have asked h, one after the other -/
def after (h : V) (q r : ℕ → V) (c : V) : ℕ → V
  | 0 => c
  | n + 1 => asking B h (q n) (r n) (after h q r c n)
/-- c is other to h and silent to all who ask. Then what c has become is other to h and to the p of each one who has asked, and silent to the p of each one who has not. -/
theorem one_holds_all (self : ∀ x, B x x = 0) (h c : V) (p q r : ℕ → V) (ch : B c h = 1) (cp : ∀ i, B c (p i) = 0) (cq : ∀ i, B c (q i) = 0) (cr : ∀ i, B c (r i) = 0)
    (qh : ∀ i, B (q i) h = 0) (rh : ∀ i, B (r i) h = 0) (hq : ∀ i, B h (q i) = 0) (hr : ∀ i, B h (r i) = 0) (hp : ∀ i, B h (p i) = 0)
    (qq : ∀ i j, B (q i) (q j) = 0) (qr : ∀ i j, B (q i) (r j) = 0) (rq : ∀ i j, B (r i) (q j) = 0) (rr : ∀ i j, B (r i) (r j) = 0) (rp : ∀ i j, B (r i) (p j) = 0) (qp : ∀ i j, B (q i) (p j) = if i = j then 1 else 0) (n : ℕ) :
    after B h q r c n = c + ∑ i ∈ range n, (q i + h + r i) ∧ B (after B h q r c n) h = 1 ∧ ∀ j, B (after B h q r c n) (p j) = if j < n then 1 else 0 := by
  have form : ∀ n, after B h q r c n = c + ∑ i ∈ range n, (q i + h + r i) := by
    intro n
    induction n with
    | zero => simp [after]
    | succ n ih =>
      have a : B (after B h q r c n) (q n) = 0 := by
        rw [ih]; simp [map_sum, LinearMap.sum_apply, cq, qq, hq, rq]
      have b : B (after B h q r c n) (q n + h + r n) = 1 := by
        rw [ih]; simp [map_sum, LinearMap.sum_apply, cq, qq, hq, rq, ch, qh, self, rh, cr, qr, hr, rr]
      show asking B h (q n) (r n) (after B h q r c n) = _
      unfold asking act
      rw [a, zero_smul, add_zero, b, one_smul, ih, sum_range_succ, add_assoc]
  refine ⟨form n, ?_, fun j => ?_⟩
  · rw [form]; simp [map_sum, LinearMap.sum_apply, ch, qh, self, rh]
  · rw [form]; simp only [map_add, LinearMap.add_apply, map_sum, LinearMap.sum_apply, cp, hp, rp, qp, add_zero, zero_add]
    rw [Finset.sum_ite_eq' (range n) j fun _ => (1 : ZMod 2)]; simp
theorem one_of_three : ∀ (i₀ j₀ : Fin 3) (f : Fin 3 → ZMod 2), f i₀ ≠ f j₀ → ∃ i, (∀ j, f j = if j = i then 1 else 0) ∨ (∀ j, 1 + f j = if j = i then 1 else 0) := by decide
/-- one made thing c with three sides a 0, a 1, a 2, silent to each other, and some made thing that tells two of them apart. Then there is an asking, all of it made: y is the sum of the three, and p is other to one of them only. That y is made: the Ellis session. -/
theorem three_sides (sym : ∀ x y, B x y = B y x) (self : ∀ x, B x x = 0) (made : Set V) (acts : ∀ u ∈ made, ∀ v ∈ made, B u v = 1 → u + v ∈ made) (c s : V) (a : Fin 3 → V) (cm : c ∈ made) (sm : s ∈ made) (am : ∀ i, a i ∈ made) (ca : ∀ i, B c (a i) = 1) (sil : ∀ i j, B (a i) (a j) = 0) (i₀ j₀ : Fin 3) (told : B s (a i₀) ≠ B s (a j₀)) :
    a 0 + a 1 + a 2 ∈ made ∧ ∃ i, ∃ p ∈ made, ∀ j, B p (a j) = if j = i then 1 else 0 := by
  have t3 : (1 : ZMod 2) + 1 + 1 = 1 := rfl
  constructor
  · have m1 := acts _ cm _ (am 0) (ca 0)
    have m2 := acts _ m1 _ (am 1) (by simp [ca, sil])
    have m3 := acts _ m2 _ (am 2) (by simp [ca, sil])
    have m4 := acts _ m3 _ cm (by simp only [map_add, LinearMap.add_apply, self, sym _ c, ca, zero_add, t3])
    have e := twice c
    rwa [show c + a 0 + a 1 + a 2 + c = (c + c) + (a 0 + a 1 + a 2) by abel, e, zero_add] at m4
  · obtain ⟨i, h | h⟩ := one_of_three i₀ j₀ (fun j => B s (a j)) told
    · exact ⟨i, s, sm, h⟩
    · -- s is other to two of them. If c is silent to s, take s + one of these two in place of s
      obtain ⟨t, tm, ct, ht⟩ : ∃ t ∈ made, B c t = 1 ∧ ∀ j, B t (a j) = B s (a j) := by
        by_cases o : B c s = 1
        · exact ⟨s, sm, o, fun _ => rfl⟩
        · have z : B c s = 0 := by revert o; generalize B c s = w; revert w; decide
          obtain ⟨k, hk⟩ : ∃ k, B s (a k) = 1 := by
            by_contra no; push_neg at no
            have all : ∀ k, B s (a k) = 0 := fun k => by have := no k; revert this; generalize B s (a k) = w; revert w; decide
            exact told (by rw [all, all])
          exact ⟨s + a k, acts _ sm _ (am k) hk, by rw [map_add, z, ca, zero_add], fun j => by rw [map_add, LinearMap.add_apply, sil, add_zero]⟩
      exact ⟨i, c + t, acts _ cm _ tm ct, fun j => by rw [map_add, LinearMap.add_apply, ca, ht]; exact h j⟩
/-- what acts make from the start things S -/
inductive Made (S : Set V) : V → Prop
  | start {s : V} : s ∈ S → Made S s
  | act {u v : V} : Made S u → Made S v → B u v = 1 → Made S (u + v)
/-- X: what is asked. P: where the record is to be. They are silent to each other, and each start thing is in the one or in the other. Then so is all that is ever made. -/
theorem two_parts (sym : ∀ x y, B x y = B y x) (S : Set V) (X P : Submodule (ZMod 2) V) (sil : ∀ x ∈ X, ∀ p ∈ P, B x p = 0) (all : ∀ s ∈ S, s ∈ X ∨ s ∈ P) (v : V) (m : Made B S v) : v ∈ X ∨ v ∈ P := by
  induction m with
  | start h => exact all _ h
  | act _ _ o a b =>
    rcases a with a | a <;> rcases b with b | b
    · exact .inl (X.add_mem a b)
    · rw [sil _ a _ b] at o; exact (zero_ne_one o).elim
    · rw [sym, sil _ b _ a] at o; exact (zero_ne_one o).elim
    · exact .inr (P.add_mem a b)
/-- so if what is asked and where the record is to be are all there is, nothing is written down: whatever acts, and in whatever order, what becomes of p has nothing of X in it -/
theorem nothing_written (sym : ∀ x y, B x y = B y x) (S : Set V) (X P : Submodule (ZMod 2) V) (sil : ∀ x ∈ X, ∀ p ∈ P, B x p = 0) (all : ∀ s ∈ S, s ∈ X ∨ s ∈ P) (l : List V) (ml : ∀ y ∈ l, Made B S y) (p : V) (hp : p ∈ P) : l.foldl (fun p y => act B y p) p ∈ P := by
  induction l generalizing p with
  | nil => exact hp
  | cons y l ih =>
    refine ih (fun z hz => ml z (List.mem_cons_of_mem _ hz)) _ ?_
    show p + B p y • y ∈ P
    rcases two_parts B sym S X P sil all y (ml y (List.mem_cons_self _ _)) with hy | hy
    · rw [sym, sil _ hy _ hp, zero_smul, add_zero]; exact hp
    · exact P.add_mem hp (P.smul_mem _ hy)
/-- X: all that is asked. P: all that is on record. What is sure together is silent to each other. Let some acts carry a thing of the record part out of it, so that it holds something more. Then one of those that acted is neither among what is asked nor on record. The writer is left out. (Ellis session) Nothing is said of the start. -/
theorem the_writer_is_left_out (sym : ∀ x y, B x y = B y x) (X P : Submodule (ZMod 2) V) (sil : ∀ x ∈ X, ∀ p ∈ P, B x p = 0) (l : List V) (p : V) (hp : p ∈ P) (written : l.foldl (fun p y => act B y p) p ∉ P) : ∃ b ∈ l, b ∉ X ∧ b ∉ P := by
  by_contra no; push_neg at no
  apply written
  clear written
  induction l generalizing p with
  | nil => exact hp
  | cons y l ih =>
    refine ih _ ?_ fun z hz => no z (List.mem_cons_of_mem _ hz)
    show p + B p y • y ∈ P
    by_cases hy : y ∈ X
    · rw [sym, sil _ hy _ hp, zero_smul, add_zero]; exact hp
    · exact P.add_mem hp (P.smul_mem _ (no y (List.mem_cons_self _ _) hy))
end acts
section signs
variable {R : Type*} [Ring R]
theorem record_signed (h p q r c : R) (sq : q * q = c) (cen : ∀ z, c * z = z * c) : p * q * (q * h * r) = c * (p * h * r) := by
  rw [show p * q * (q * h * r) = p * (q * q) * h * r by noncomm_ring, sq, ← cen p]; noncomm_ring
theorem agree_signed (h p r p' r' c s : R) (cc : c * c = 1) (cen : ∀ z, c * z = z * c) (hh : h * h = s) (scen : ∀ z, s * z = z * s) (hr : h * r = r * h) (hp' : h * p' = p' * h) :
    c * (p * h * r) * (c * (p' * h * r')) = s * (p * r * (p' * r')) := by
  have a : c * (p * h * r) * (c * (p' * h * r')) = (c * c) * (p * (h * r) * (p' * h) * r') := by rw [show c * (p * h * r) * (c * (p' * h * r')) = c * ((p * h * r) * c) * (p' * h * r') by noncomm_ring, ← cen]; noncomm_ring
  rw [a, cc, one_mul, hr, ← hp', show p * (r * h) * (h * p') * r' = p * r * (h * h) * p' * r' by noncomm_ring, hh, show p * r * s * p' * r' = p * r * (s * (p' * r')) by noncomm_ring, scen]
  rw [show s * (p * r * (p' * r')) = (s * (p * r)) * (p' * r') by noncomm_ring, scen]; rw [← scen (p' * r')]; noncomm_ring
end signs
end Asking
#print axioms Asking.one_orbit
#print axioms Asking.fact_or_name
#print axioms Asking.third_case
#print axioms Asking.even
#print axioms Asking.asked
#print axioms Asking.as_it_was
#print axioms Asking.turned
#print axioms Asking.two_who_ask
#print axioms Asking.asked_twice
#print axioms Asking.asked_between
#print axioms Asking.one_holds_all
#print axioms Asking.three_sides
#print axioms Asking.two_parts
#print axioms Asking.nothing_written
#print axioms Asking.the_writer_is_left_out
#print axioms Asking.record_signed
#print axioms Asking.agree_signed
