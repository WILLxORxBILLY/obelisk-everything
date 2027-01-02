/-
  Chain.lean — independent Lean proofs of the record's spine theorems (mine, Dec 25).
  Core Lean 4.15.0, no Mathlib, no file from the collection imported.
  Each theorem names the record's statement it re-proves. Axioms are printed at the end.
-/
namespace ObeliskChain

/-! ## 1. The test: `Obelisk.recovery_iff_constant_on_fibres` (Recovery.lean), in the record's exact form. -/
theorem recovery_iff_constant_on_fibres {X Y Z : Type} (read : X → Y) (target : X → Z) :
    (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔
    (∀ x x', read x = read x' → target x = target x') := by
  constructor
  · intro ⟨d, hd⟩ x x' h
    have e : (⟨read x, x, rfl⟩ : {y // ∃ x, read x = y}) = ⟨read x', x', rfl⟩ := Subtype.ext h
    rw [← hd x, ← hd x', e]
  · intro h
    refine ⟨fun y => target (Classical.choose y.2), ?_⟩
    intro x
    exact h _ _ (Classical.choose_spec (⟨x, rfl⟩ : ∃ x', read x' = read x))

/-! ## 2. The repair criterion (whole-session-01a267b6: "A repair f works iff this same implication holds with record (r,f)").
    Adding a label s to a record r recovers t exactly when s separates every same-fibre pair with different targets. -/
theorem repair_criterion {X Y S Z : Type} (r : X → Y) (s : X → S) (t : X → Z) :
    (∀ x x', (r x, s x) = (r x', s x') → t x = t x') ↔
    (∀ x x', r x = r x' → t x ≠ t x' → s x ≠ s x') := by
  constructor
  · intro h x x' hr ht hs
    exact ht (h x x' (by rw [hr, hs]))
  · intro h x x' hrs
    have hr : r x = r x' := congrArg Prod.fst hrs
    have hs : s x = s x' := congrArg Prod.snd hrs
    exact Classical.byContradiction fun ht => h x x' hr ht hs

/-! ## 3. Force on a fibre (F16, DICTIONARY row 20): a fibre is free when it holds two different answers.
    `covers` holds exactly when no attained record value is free. -/
def Free {X Y Z : Type} (W : X → Y) (w : Y) (q : X → Z) : Prop :=
  ∃ x x', W x = w ∧ W x' = w ∧ q x ≠ q x'
theorem covers_iff_no_free_fibre {X Y Z : Type} (W : X → Y) (q : X → Z) :
    (∀ x x', W x = W x' → q x = q x') ↔ (∀ w, ¬ Free W w q) := by
  constructor
  · intro h w ⟨x, x', hx, hx', hq⟩
    exact hq (h x x' (hx.trans hx'.symm))
  · intro h x x' hw
    exact Classical.byContradiction fun hq => h (W x) ⟨x, x', rfl, hw.symm, hq⟩

/-! ## 4. Memory from composition (memory-from-composition/core.md, the Congruence Boundary and Two-by-Two Witness
    theorems): if one context separates two records' observations, every reusable summary keeps them apart. -/
theorem witness_square {S M A : Type} (o : S → A) (star : S → S → S)
    (r : S → M) (j : M → M → M) (q : M → A)
    (hj : ∀ x z, q (j (r x) (r z)) = o (star x z))
    (x y z : S) (hsep : o (star x z) ≠ o (star y z)) : r x ≠ r y := by
  intro hr
  apply hsep
  rw [← hj x z, ← hj y z, hr]

/-- The Three-Record Minimum: on a carrier of two records no failed congruence square exists. -/
theorem no_square_on_two {A : Type} (o : Bool → A) (star : Bool → Bool → Bool) (x y z : Bool)
    (hxy : x ≠ y) (ho : o x = o y) : o (star x z) = o (star y z) := by
  have hall : ∀ u : Bool, o u = o x := by
    intro u
    cases u <;> cases x <;> cases y <;> simp_all
  rw [hall (star x z), hall (star y z)]

/-! ## 5. The present is enough (obl-20261223 DERIVATION step 10, `present_is_enough` / `same_futures_step`):
    two states with the same future replies keep the same future after any input. -/
def future {S I O : Type} (step : S → I → S) (out : S → O) (s : S) : List I → O
  | [] => out s
  | i :: w => future step out (step s i) w
theorem same_futures_step {S I O : Type} (step : S → I → S) (out : S → O) (s s' : S)
    (h : future step out s = future step out s') (i : I) :
    future step out (step s i) = future step out (step s' i) := by
  funext w
  have := congrFun h (i :: w)
  simpa [future] using this

/-! ## 6. Fusion forces XOR (Fork, Dec 21 12:35 AM: "Every nonconstant surviving binary distinction = f ⊕ g ⊕ c").
    (a) The common field: if f(a,h) ⊕ g(b,h) does not depend on h, both readings shift by one common u(h). -/
theorem common_field {A B H : Type} (f : A → H → Bool) (g : B → H → Bool) (a0 : A) (b0 : B) (h0 : H)
    (hind : ∀ a b h, xor (f a h) (g b h) = xor (f a h0) (g b h0)) :
    ∃ u : H → Bool, (∀ a h, f a h = xor (f a h0) (u h)) ∧ (∀ b h, g b h = xor (g b h0) (u h)) := by
  refine ⟨fun h => xor (f a0 h) (f a0 h0), ?_, ?_⟩
  · intro a h
    have e1 := hind a b0 h
    have e2 := hind a0 b0 h
    cases fa : f a h <;> cases fa0 : f a h0 <;> cases fb : f a0 h <;> cases fb0 : f a0 h0 <;>
      cases gb : g b0 h <;> cases gb0 : g b0 h0 <;> simp_all
  · intro b h
    have e1 := hind a0 b h
    cases fb : f a0 h <;> cases fb0 : f a0 h0 <;> cases gb : g b h <;> cases gb0 : g b h0 <;> simp_all

/-- (b) A decoder unchanged when both readings flip together is constant, XOR or its complement. -/
theorem only_the_diagonals (D : Bool → Bool → Bool) (h : ∀ x y, D x y = D (!x) (!y)) :
    (∀ x y, D x y = D false false) ∨ (∀ x y, D x y = xor x y) ∨ (∀ x y, D x y = !(xor x y)) := by
  have h1 := h false false
  have h2 := h false true
  cases hff : D false false <;> cases hft : D false true <;> simp_all
  all_goals first
    | (left; intro x y; cases x <;> cases y <;> simp_all)
    | (right; left; intro x y; cases x <;> cases y <;> simp_all)
    | (right; right; intro x y; cases x <;> cases y <;> simp_all)

/-! ## 7. The quarter turn (THE-OPERATIONAL-SPINE §V): of the 16 rules (a,b) ↦ (b, f a b), exactly one puts
    all four pairs on a single cycle, and it is f a b = ¬a. -/
def stepQ (f : Bool → Bool → Bool) (p : Bool × Bool) : Bool × Bool := (p.2, f p.1 p.2)
def singleCycle (f : Bool → Bool → Bool) : Bool :=
  let s1 := stepQ f (false, false); let s2 := stepQ f s1; let s3 := stepQ f s2; let s4 := stepQ f s3
  s4 == (false, false) && s1 != (false, false) && s2 != (false, false) && s3 != (false, false)
  && s1 != s2 && s1 != s3 && s2 != s3
def ofBits (b0 b1 b2 b3 : Bool) : Bool → Bool → Bool := fun a b =>
  match a, b with | false, false => b0 | false, true => b1 | true, false => b2 | true, true => b3
theorem quarter_turn_unique : ∀ b0 b1 b2 b3 : Bool,
    singleCycle (ofBits b0 b1 b2 b3) = true ↔ (b0, b1, b2, b3) = (true, true, false, false) := by
  decide

/-! ## 8. The turn algebra (obl-complete-edition Blueprint §03, F18/F19): for any alternating comparison B over an
    exponent-two group, T_a(x) = x + B(a,x) a is an involution and obeys the crossing law T_a T_x = T_{T_a x} T_a. -/
structure Comparison (V : Type) where
  add : V → V → V
  zero : V
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_zero : ∀ x, add x zero = x
  add_self : ∀ x, add x x = zero
  B : V → V → Bool
  B_add_left : ∀ x y z, B (add x y) z = xor (B x z) (B y z)
  B_symm : ∀ x y, B x y = B y x
  B_self : ∀ x, B x x = false

namespace Comparison
variable {V : Type} (C : Comparison V)
def T (a x : V) : V := if C.B a x then C.add x a else x
theorem B_add_right (x y z : V) : C.B z (C.add x y) = xor (C.B z x) (C.B z y) := by
  rw [C.B_symm, C.B_add_left, C.B_symm x, C.B_symm y]
theorem B_T (a x y : V) : C.B y (C.T a x) = xor (C.B y x) (C.B a x && C.B y a) := by
  unfold T; cases h : C.B a x <;> simp [B_add_right]
theorem T_invol (a x : V) : C.T a (C.T a x) = x := by
  unfold T
  cases h : C.B a x
  · simp [h]
  · have : C.B a (C.add x a) = true := by rw [B_add_right, h, C.B_self]; rfl
    simp [this, C.add_assoc, C.add_self, C.add_zero]
theorem B_T_left (a x y : V) : C.B (C.T a x) y = xor (C.B x y) (C.B a x && C.B a y) := by
  unfold T; cases h : C.B a x <;> simp [C.B_add_left]
theorem add_left_comm (x y z : V) : C.add x (C.add y z) = C.add y (C.add x z) := by
  rw [← C.add_assoc, C.add_comm x y, C.add_assoc]
theorem add_cancel_left (a z : V) : C.add a (C.add a z) = z := by
  rw [← C.add_assoc, C.add_self, C.add_comm, C.add_zero]
theorem crossing (a x y : V) : C.T a (C.T x y) = C.T (C.T a x) (C.T a y) := by
  have hxa : C.B x a = C.B a x := C.B_symm x a
  have hya : C.B y a = C.B a y := C.B_symm y a
  have hyx : C.B y x = C.B x y := C.B_symm y x
  cases p : C.B a x <;> cases q : C.B x y <;> cases r : C.B a y
  all_goals
    simp only [T, p, q, r, hxa, hya, hyx, B_add_right, C.B_add_left, C.B_self, Bool.xor_false, Bool.false_xor,
      Bool.xor_true, Bool.true_xor, Bool.not_false, Bool.not_true, ite_true, ite_false, if_true, if_false,
      Bool.false_eq_true]
  all_goals simp [C.add_assoc, C.add_self, C.add_zero, C.add_comm, add_left_comm, add_cancel_left]
theorem conj (a w y : V) : C.T a (C.T w (C.T a y)) = C.T (C.T a w) y := by
  rw [crossing, T_invol]
/-- witness-scalar/Reduction.md: with a common witness a (B(a,v) = 1), T_v = T_a T_(a+v) T_a. -/
theorem witness_flip (a v y : V) (hav : C.B a v = true) :
    C.T a (C.T (C.add a v) (C.T a y)) = C.T v y := by
  rw [conj]
  have : C.T a (C.add a v) = v := by
    unfold T
    have hb : C.B a (C.add a v) = true := by rw [B_add_right, C.B_self, hav]; rfl
    rw [if_pos hb, C.add_comm a v, C.add_assoc, C.add_self, C.add_zero]
  rw [this]
/-- OBL DERIVATION step 12 (one direction of `order_matters_iff`): silent turns commute. -/
theorem silent_commute (a x y : V) (h : C.B a x = false) : C.T a (C.T x y) = C.T x (C.T a y) := by
  rw [crossing]
  have : C.T a x = x := by unfold T; rw [h]; rfl
  rw [this]
/-- witness-scalar/Reduction.md: "This is a relabeling of profiles that preserves every comparison." -/
theorem T_preserves_B (a x y : V) : C.B (C.T a x) (C.T a y) = C.B x y := by
  rw [B_T_left, B_T]
  have hxa : C.B x a = C.B a x := C.B_symm x a
  have hya : C.B y a = C.B a y := C.B_symm y a
  have hxy : C.B y x = C.B x y := C.B_symm y x
  unfold T
  cases p : C.B a x <;> cases q : C.B a y <;> cases r : C.B x y <;>
    simp [p, q, r, hxa, hya, hxy, B_add_right, C.B_add_left, C.B_self]
/-- witness-composition/REPORT.md (Four-Name Theorem): x' = x + B(x,p) d + B(x,d) p removes the readings of d and p. -/
def sm (b : Bool) (a : V) : V := if b then a else C.zero
def resid (d p x : V) : V := C.add x (C.add (C.sm (C.B x p) d) (C.sm (C.B x d) p))
theorem B_zero_left (w : V) : C.B C.zero w = false := by
  have h := C.B_add_left w w w
  rw [C.add_self] at h
  rw [h]; cases C.B w w <;> rfl
theorem B_zero_right (z : V) : C.B z C.zero = false := by
  rw [C.B_symm]; exact B_zero_left C z
theorem resid_silent (d p x : V) (hdp : C.B d p = true) :
    C.B d (C.resid d p x) = false ∧ C.B p (C.resid d p x) = false := by
  have hpd : C.B p d = true := by rw [C.B_symm]; exact hdp
  have hxd : C.B d x = C.B x d := C.B_symm d x
  have hxp : C.B p x = C.B x p := C.B_symm p x
  unfold resid sm
  cases e1 : C.B x p <;> cases e2 : C.B x d <;>
    simp [B_add_right, B_zero_right, B_zero_left, C.B_self, hdp, hpd, hxd, hxp, e1, e2]
theorem four_name_identity (d p x y : V) (hdp : C.B d p = true) :
    C.B (C.resid d p x) (C.resid d p y) = xor (C.B x y) (xor (C.B x d && C.B p y) (C.B x p && C.B d y)) := by
  have hpd : C.B p d = true := by rw [C.B_symm]; exact hdp
  have s1 : C.B d x = C.B x d := C.B_symm d x
  have s2 : C.B p x = C.B x p := C.B_symm p x
  have s3 : C.B d y = C.B y d := C.B_symm d y
  have s4 : C.B p y = C.B y p := C.B_symm p y
  have s5 : C.B y x = C.B x y := C.B_symm y x
  unfold resid sm
  cases e1 : C.B x p <;> cases e2 : C.B x d <;> cases e3 : C.B y p <;> cases e4 : C.B y d <;>
    simp [B_add_right, C.B_add_left, B_zero_right, B_zero_left, C.B_self, hdp, hpd, s1, s2, s3, s4, s5, e1, e2, e3, e4]
/-- spec/F18: "`T_a` linear (`T_a(x+y) = T_a x + T_a y`)", verified there on 448 random D; here for every space. -/
theorem T_linear (a x y : V) : C.T a (C.add x y) = C.add (C.T a x) (C.T a y) := by
  unfold T
  rw [B_add_right]
  cases p : C.B a x <;> cases q : C.B a y <;>
    simp [C.add_assoc, C.add_comm, add_left_comm, add_cancel_left]
/-- Section 1.12, the "two structures" identity, general part 1: two elements have the same commutation record
    exactly when they differ by an element of the radical. So the fibres of the record are the radical's cosets. -/
theorem fibres_are_radical_cosets (v v' : V) :
    (∀ s, C.B s v = C.B s v') ↔ (∀ s, C.B s (C.add v v') = false) := by
  constructor
  · intro h s; rw [B_add_right, h s]; cases C.B s v' <;> rfl
  · intro h s; have := h s; rw [B_add_right] at this
    revert this; cases C.B s v <;> cases C.B s v' <;> simp
def sumList : List V → V
  | [] => C.zero
  | a :: l => C.add a (sumList l)
theorem B_sumList (l : List V) (v : V) : C.B (C.sumList l) v = l.foldr (fun a acc => xor (C.B a v) acc) false := by
  induction l with
  | nil => exact B_zero_left C v
  | cons a l ih => simp only [sumList, List.foldr, C.B_add_left, ih]
/-- part 2, one direction: a commutation target B(w,·) with w in span(S) + rad(B) is recovered by the probes in S. -/
theorem span_plus_radical_recovers (S : V → Prop) (l : List V) (hl : ∀ s ∈ l, S s) (r : V)
    (hr : ∀ x, C.B r x = false) (v v' : V) (hv : ∀ s, S s → C.B s v = C.B s v') :
    C.B (C.add (C.sumList l) r) v = C.B (C.add (C.sumList l) r) v' := by
  rw [C.B_add_left, C.B_add_left, hr, hr, B_sumList, B_sumList, Bool.xor_false, Bool.xor_false]
  have : ∀ a ∈ l, C.B a v = C.B a v' := fun a ha => hv a (hl a ha)
  clear hl hv
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.foldr]
    rw [this a (List.mem_cons_self a l), ih (fun b hb => this b (List.mem_cons_of_mem a hb))]
/-- The residual map is additive, and it fixes every element silent to d and p. -/
theorem resid_add (d p u v : V) : C.resid d p (C.add u v) = C.add (C.resid d p u) (C.resid d p v) := by
  unfold resid sm
  rw [C.B_add_left, C.B_add_left]
  cases C.B u p <;> cases C.B v p <;> cases C.B u d <;> cases C.B v d <;>
    simp [C.add_assoc, C.add_comm, add_left_comm, add_cancel_left, C.add_zero, C.add_self]
theorem resid_zero (d p : V) : C.resid d p C.zero = C.zero := by
  unfold resid sm; simp [B_zero_left, C.add_zero]
theorem resid_sumList (d p : V) : ∀ l : List V, C.resid d p (C.sumList l) = C.sumList (l.map (C.resid d p))
  | [] => resid_zero C d p
  | a :: l => by simp only [sumList, List.map, resid_add, resid_sumList d p l]
theorem resid_fix (d p a : V) (ha : C.B a p = false) (hb : C.B a d = false) : C.resid d p a = a := by
  unfold resid sm; rw [ha, hb]; simp [C.add_zero]
theorem B_sumList_zero (l1 l2 : List V) (h : ∀ x ∈ l1, ∀ y ∈ l2, C.B x y = false) :
    C.B (C.sumList l1) (C.sumList l2) = false := by
  rw [B_sumList]
  have hx : ∀ x ∈ l1, C.B x (C.sumList l2) = false := by
    intro x hx
    rw [C.B_symm, B_sumList]
    have : ∀ y ∈ l2, C.B y x = false := fun y hy => by rw [C.B_symm]; exact h x hx y hy
    clear h hx
    induction l2 with
    | nil => rfl
    | cons b l ih =>
      simp only [List.foldr]
      rw [this b (List.mem_cons_self b l), ih (fun y hy => this y (List.mem_cons_of_mem b hy))]; rfl
  clear h
  induction l1 with
  | nil => rfl
  | cons a l ih =>
    simp only [List.foldr]
    rw [hx a (List.mem_cons_self a l), ih (fun y hy => hx y (List.mem_cons_of_mem a hy))]; rfl
/-- The Four-Name Theorem (witness-composition/REPORT.md, checked there on 251,085 cases), for every comparison
    space spanned by a list of original names: given D(d,p) = 1, an extra independent pair silent to d and p exists
    exactly when two original names x, y give an odd number of positive perfect matchings on {d, p, x, y}. -/
theorem four_name_theorem (d p : V) (hdp : C.B d p = true) (gens : List V)
    (span : ∀ v, ∃ l : List V, (∀ x ∈ l, x ∈ gens) ∧ v = C.sumList l) :
    (∃ a b, C.B d a = false ∧ C.B p a = false ∧ C.B d b = false ∧ C.B p b = false ∧ C.B a b = true) ↔
    (∃ x ∈ gens, ∃ y ∈ gens, xor (C.B x y) (xor (C.B x d && C.B p y) (C.B x p && C.B d y)) = true) := by
  constructor
  · intro ⟨a, b, hda, hpa, hdb, hpb, hab⟩
    apply Classical.byContradiction
    intro hno
    have none : ∀ x ∈ gens, ∀ y ∈ gens, C.B (C.resid d p x) (C.resid d p y) = false := by
      intro x hx y hy
      rw [four_name_identity C d p x y hdp]
      cases e : xor (C.B x y) (xor (C.B x d && C.B p y) (C.B x p && C.B d y))
      · rfl
      · exact absurd ⟨x, hx, y, hy, e⟩ hno
    obtain ⟨la, hla, rfl⟩ := span a
    obtain ⟨lb, hlb, rfl⟩ := span b
    have fa := resid_fix C d p (C.sumList la) (by rw [C.B_symm]; exact hpa) (by rw [C.B_symm]; exact hda)
    have fb := resid_fix C d p (C.sumList lb) (by rw [C.B_symm]; exact hpb) (by rw [C.B_symm]; exact hdb)
    rw [← fa, ← fb, resid_sumList, resid_sumList] at hab
    rw [B_sumList_zero C _ _ (fun x hx y hy => by
      obtain ⟨x0, hx0, rfl⟩ := List.mem_map.mp hx
      obtain ⟨y0, hy0, rfl⟩ := List.mem_map.mp hy
      exact none x0 (hla x0 hx0) y0 (hlb y0 hy0))] at hab
    exact absurd hab (by decide)
  · intro ⟨x, _, y, _, hxy⟩
    have sx := resid_silent C d p x hdp
    have sy := resid_silent C d p y hdp
    exact ⟨C.resid d p x, C.resid d p y, sx.1, sx.2, sy.1, sy.2, by rw [four_name_identity C d p x y hdp]; exact hxy⟩
/-- The Composition Without Axes Theorem (witness-composition/REPORT.md, line 113): for gates
    W(a,b)t = t + a + B(t,b)d with b silent to d, "W(a,b)W(c,e) = J^{B(c,b)} W(a+c, b+e)", J being t ↦ t + d. -/
def gate (d a b t : V) : V := C.add (C.add t a) (C.sm (C.B t b) d)
theorem B_sm_left (x : Bool) (d b : V) : C.B (C.sm x d) b = (x && C.B d b) := by
  unfold sm; cases x <;> simp [B_zero_left]
theorem compose_gates (d a b c e t : V) (hb : C.B d b = false) :
    C.gate d a b (C.gate d c e t) =
      (if C.B c b then C.add (C.gate d (C.add a c) (C.add b e) t) d else C.gate d (C.add a c) (C.add b e) t) := by
  unfold gate
  rw [C.B_add_left, C.B_add_left, B_sm_left, hb, B_add_right]
  unfold sm
  cases C.B t e <;> cases C.B t b <;> cases C.B c b <;>
    simp [C.add_assoc, C.add_comm, add_left_comm, add_cancel_left, C.add_zero, C.add_self]
/-- "two gates commute precisely when B(c,b) = B(a,e)" (same file), for d ≠ 0. -/
theorem gates_commute_iff (d a b c e : V) (hd : d ≠ C.zero) (hb : C.B d b = false) (he : C.B d e = false) :
    (∀ t, C.gate d a b (C.gate d c e t) = C.gate d c e (C.gate d a b t)) ↔ C.B c b = C.B a e := by
  have sw : ∀ t, C.gate d (C.add c a) (C.add e b) t = C.gate d (C.add a c) (C.add b e) t := by
    intro t; rw [C.add_comm c a, C.add_comm e b]
  constructor
  · intro h
    have h0 := h C.zero
    rw [compose_gates C d a b c e _ hb, compose_gates C d c e a b _ he, sw] at h0
    cases h1 : C.B c b <;> cases h2 : C.B a e <;> rw [h1, h2] at h0 <;> simp at h0
    · exact absurd (by
        have := congrArg (fun z => C.add z (C.gate d (C.add a c) (C.add b e) C.zero)) h0
        simp only at this
        rw [C.add_comm (C.gate d _ _ _) d, C.add_assoc, C.add_self, C.add_zero] at this
        exact this.symm) hd
    · exact absurd (by
        have := congrArg (fun z => C.add z (C.gate d (C.add a c) (C.add b e) C.zero)) h0.symm
        simp only at this
        rw [C.add_comm (C.gate d _ _ _) d, C.add_assoc, C.add_self, C.add_zero] at this
        exact this.symm) hd
  · intro h t
    rw [compose_gates C d a b c e t hb, compose_gates C d c e a b t he, sw, h]
/-- Witnesses of d (elements comparing positively with d) separate a separating space, when d ≠ 0. -/
theorem witness_exists (sep : ∀ v, (∀ s, C.B s v = false) → v = C.zero) (d : V) (hd : d ≠ C.zero) :
    ∃ w, C.B d w = true :=
  Classical.byContradiction fun hn => hd (sep d (fun s => by
    rw [C.B_symm]; cases h : C.B d s; rfl; exact absurd ⟨s, h⟩ hn))
theorem witnesses_separate (sep : ∀ v, (∀ s, C.B s v = false) → v = C.zero) (d : V) (hd : d ≠ C.zero) (v : V)
    (h : ∀ p, C.B d p = true → C.B v p = false) : v = C.zero := by
  obtain ⟨w, hw⟩ := witness_exists C sep d hd
  apply sep v
  intro s
  rw [C.B_symm]
  cases hs : C.B d s
  · have h1 := h (C.add s w) (by rw [B_add_right, hs, hw]; rfl)
    have h2 := h w hw
    rw [B_add_right, h2] at h1; simpa using h1
  · exact h s hs
/-- The partner characterization: if the change between two profiles is constant on all witnesses, the two elements
    are equal (constant 0) or partners, t' = t + d (constant 1). -/
theorem partner_characterization (sep : ∀ v, (∀ s, C.B s v = false) → v = C.zero) (d : V) (hd : d ≠ C.zero)
    (t t' : V) (c : Bool) (h : ∀ p, C.B d p = true → xor (C.B t p) (C.B t' p) = c) :
    (c = false → t' = t) ∧ (c = true → t' = C.add t d) := by
  constructor
  · intro hc
    have z := witnesses_separate C sep d hd (C.add t t') (fun p hp => by rw [C.B_add_left, h p hp, hc])
    have := congrArg (C.add t) z
    rw [add_cancel_left, C.add_zero] at this; exact this
  · intro hc
    have z := witnesses_separate C sep d hd (C.add (C.add t t') d)
      (fun p hp => by rw [C.B_add_left, C.B_add_left, h p hp, hc, hp]; rfl)
    have := congrArg (fun x => C.add x d) z
    simp only at this
    rw [C.add_assoc, C.add_self, C.add_zero, C.add_comm C.zero d, C.add_zero] at this
    have := congrArg (C.add t) this
    rw [add_cancel_left] at this; exact this
/-! ### Symplectic basis (spec/F4: "rank(D) is always even"; spec/F7: "`|V| = 2^rank(D)`", both checked there on 3,000
    random D). Every separating comparison space spanned by a finite list has a symplectic basis (e₁,f₁),…,(e_m,f_m),
    and every element has exactly one coordinate list in it. So the space corresponds one-to-one to m pairs of bits:
    the rank is 2m, even, and the number of elements (distinct queries) is 2^(2m). The space is any S ⊆ V closed
    under addition. -/
def sumPairs : List (V × V) → List (Bool × Bool) → V
  | q :: ps, c :: cs => C.add (C.add (C.sm c.1 q.1) (C.sm c.2 q.2)) (sumPairs ps cs)
  | _, _ => C.zero
def Ortho : List (V × V) → Prop
  | [] => True
  | q :: ps => C.B q.1 q.2 = true ∧
      (∀ r ∈ ps, C.B q.1 r.1 = false ∧ C.B q.1 r.2 = false ∧ C.B q.2 r.1 = false ∧ C.B q.2 r.2 = false) ∧ Ortho ps
theorem B_sumPairs_perp (x : V) : ∀ (ps : List (V × V)) (cs : List (Bool × Bool)),
    (∀ r ∈ ps, C.B r.1 x = false ∧ C.B r.2 x = false) → C.B (C.sumPairs ps cs) x = false
  | [], _, _ => B_zero_left C x
  | _ :: _, [], _ => B_zero_left C x
  | q :: ps, c :: cs, h => by
    simp only [sumPairs, C.B_add_left, B_sm_left, (h q (List.mem_cons_self q ps)).1, (h q (List.mem_cons_self q ps)).2,
      B_sumPairs_perp x ps cs (fun r hr => h r (List.mem_cons_of_mem q hr))]
    simp
theorem sumPairs_unique : ∀ (ps : List (V × V)), C.Ortho ps → ∀ (cs cs' : List (Bool × Bool)),
    cs.length = ps.length → cs'.length = ps.length → C.sumPairs ps cs = C.sumPairs ps cs' → cs = cs'
  | [], _, [], [], _, _, _ => rfl
  | q :: ps, ⟨hq, hperp, hps⟩, c :: cs, c' :: cs', hl, hl', he => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hl hl'
    have p2 : ∀ r ∈ ps, C.B r.1 q.2 = false ∧ C.B r.2 q.2 = false := fun r hr =>
      ⟨by rw [C.B_symm]; exact (hperp r hr).2.2.1, by rw [C.B_symm]; exact (hperp r hr).2.2.2⟩
    have p1 : ∀ r ∈ ps, C.B r.1 q.1 = false ∧ C.B r.2 q.1 = false := fun r hr =>
      ⟨by rw [C.B_symm]; exact (hperp r hr).1, by rw [C.B_symm]; exact (hperp r hr).2.1⟩
    have hqs : C.B q.2 q.1 = true := by rw [C.B_symm]; exact hq
    have ea := congrArg (fun z => C.B z q.2) he
    have eb := congrArg (fun z => C.B z q.1) he
    simp only [sumPairs, C.B_add_left, B_sm_left, C.B_self, hq, hqs, B_sumPairs_perp C _ ps _ p2,
      B_sumPairs_perp C _ ps _ p1] at ea eb
    have h1 : c.1 = c'.1 := by revert ea; cases c.1 <;> cases c'.1 <;> simp
    have h2 : c.2 = c'.2 := by revert eb; cases c.2 <;> cases c'.2 <;> simp
    have hc : c = c' := Prod.ext h1 h2
    subst hc
    have hrest : C.sumPairs ps cs = C.sumPairs ps cs' := by
      simp only [sumPairs] at he
      have := congrArg (C.add (C.add (C.sm c.1 q.1) (C.sm c.2 q.2))) he
      rwa [add_cancel_left, add_cancel_left] at this
    rw [sumPairs_unique ps hps cs cs' hl hl' hrest]
  | [], _, _ :: _, _, hl, _, _ => by simp at hl
  | [], _, [], _ :: _, _, hl', _ => by simp at hl'
  | _ :: _, _, [], _, hl, _, _ => by simp at hl
  | _ :: _, _, _ :: _, [], _, hl', _ => by simp at hl'
theorem sumList_zeros : ∀ l : List V, (∀ x ∈ l, x = C.zero) → C.sumList l = C.zero
  | [], _ => rfl
  | a :: l, h => by
    simp only [sumList, h a (List.mem_cons_self a l), sumList_zeros l (fun x hx => h x (List.mem_cons_of_mem a hx))]
    exact C.add_zero _
theorem sumList_drop (r : V → V) (keep : V → Bool) (hk : ∀ x, keep x = false → r x = C.zero) : ∀ l : List V,
    C.sumList (l.map r) = C.sumList ((l.filter keep).map r)
  | [] => rfl
  | a :: l => by
    cases ha : keep a
    · rw [List.filter_cons_of_neg (by simp [ha])]
      simp only [List.map, sumList, hk a ha]
      rw [C.add_comm, C.add_zero]; exact sumList_drop r keep hk l
    · rw [List.filter_cons_of_pos ha]
      simp only [List.map, sumList]; rw [sumList_drop r keep hk l]
theorem length_filter_lt (keep : V → Bool) (g0 : V) (h0 : keep g0 = false) : ∀ l : List V, g0 ∈ l →
    (l.filter keep).length < l.length
  | [], h => absurd h (List.not_mem_nil _)
  | a :: l, h => by
    have hle := List.length_filter_le keep l
    cases ha : keep a
    · rw [List.filter_cons_of_neg (by simp [ha])]; simp only [List.length_cons]; omega
    · have hl : g0 ∈ l := by
        cases List.mem_cons.mp h with
        | inl e => subst e; rw [h0] at ha; cases ha
        | inr e => exact e
      have := length_filter_lt keep g0 h0 l hl
      rw [List.filter_cons_of_pos ha]; simp only [List.length_cons]; omega
theorem B_resid_left (d p s w : V) : C.B (C.resid d p s) w = xor (C.B s w) (xor (C.B s p && C.B d w) (C.B s d && C.B p w)) := by
  unfold resid; rw [C.B_add_left, C.B_add_left, B_sm_left, B_sm_left]
theorem symplectic_basis : ∀ (n : Nat) (S : V → Prop) (gens : List V), gens.length ≤ n →
    S C.zero → (∀ x y, S x → S y → S (C.add x y)) → (∀ g ∈ gens, S g) →
    (∀ v, S v → ∃ l : List V, (∀ x ∈ l, x ∈ gens) ∧ v = C.sumList l) →
    (∀ w, S w → (∀ s, S s → C.B s w = false) → w = C.zero) →
    ∃ ps : List (V × V), C.Ortho ps ∧ (∀ r ∈ ps, S r.1 ∧ S r.2) ∧
      ∀ v, S v → ∃ cs : List (Bool × Bool), cs.length = ps.length ∧ v = C.sumPairs ps cs := by
  intro n
  induction n with
  | zero =>
    intro S gens hlen _ _ _ hspan _
    have : gens = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst this
    refine ⟨[], trivial, fun r hr => absurd hr (List.not_mem_nil r), fun v hv => ⟨[], rfl, ?_⟩⟩
    obtain ⟨l, hl, rfl⟩ := hspan v hv
    cases l with
    | nil => rfl
    | cons a _ => exact absurd (hl a (List.mem_cons_self a _)) (List.not_mem_nil a)
  | succ n ih =>
    intro S gens hlen hz hadd hgS hspan hsep
    haveI := Classical.propDecidable
    by_cases hall : ∀ g ∈ gens, g = C.zero
    · refine ⟨[], trivial, fun r hr => absurd hr (List.not_mem_nil r), fun v hv => ⟨[], rfl, ?_⟩⟩
      obtain ⟨l, hl, rfl⟩ := hspan v hv
      exact sumList_zeros C l (fun x hx => hall x (hl x hx))
    · have : ∃ g ∈ gens, g ≠ C.zero := Classical.byContradiction fun hn =>
        hall (fun g hg => Classical.byContradiction fun hne => hn ⟨g, hg, hne⟩)
      obtain ⟨e, he, hne⟩ := this
      have : ∃ f, S f ∧ C.B f e = true := Classical.byContradiction fun hn =>
        hne (hsep e (hgS e he) (fun s hs => by cases h : C.B s e; rfl; exact absurd ⟨s, hs, h⟩ hn))
      obtain ⟨f, hfS, hfe⟩ := this
      have hef : C.B e f = true := by rw [C.B_symm]; exact hfe
      have hsm : ∀ b x, S x → S (C.sm b x) := fun b x hx => by unfold sm; cases b; exact hz; exact hx
      have hrS : ∀ x, S x → S (C.resid e f x) := fun x hx => by
        unfold resid; exact hadd _ _ hx (hadd _ _ (hsm _ _ (hgS e he)) (hsm _ _ hfS))
      have hre : C.resid e f e = C.zero := by
        unfold resid sm; rw [hef, C.B_self]; simp [C.add_self, C.add_zero]
      have hlen' : ((gens.filter (fun x => decide (x ≠ e))).map (C.resid e f)).length ≤ n := by
        rw [List.length_map]
        have := length_filter_lt (fun x => decide (x ≠ e)) e (by simp) gens he
        exact Nat.le_of_lt_succ (Nat.lt_of_lt_of_le this hlen)
      obtain ⟨ps, hortho, hpsS, hpspan⟩ := ih (fun v => S v ∧ C.B e v = false ∧ C.B f v = false)
        ((gens.filter (fun x => decide (x ≠ e))).map (C.resid e f)) hlen'
        ⟨hz, B_zero_right C e, B_zero_right C f⟩
        (fun x y hx hy => ⟨hadd x y hx.1 hy.1, by rw [B_add_right, hx.2.1, hy.2.1]; rfl,
          by rw [B_add_right, hx.2.2, hy.2.2]; rfl⟩)
        (fun g hg => by
          obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hg
          have hs := resid_silent C e f x hef
          exact ⟨hrS x (hgS x (List.mem_filter.mp hx).1), hs.1, hs.2⟩)
        (fun v hv => by
          obtain ⟨l, hl, hvl⟩ := hspan v hv.1
          refine ⟨(l.filter (fun x => x ≠ e)).map (C.resid e f), fun x hx => ?_, ?_⟩
          · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
            have := List.mem_filter.mp hy
            exact List.mem_map.mpr ⟨y, List.mem_filter.mpr ⟨hl y this.1, this.2⟩, rfl⟩
          · rw [← sumList_drop C (C.resid e f) (fun x => decide (x ≠ e))
              (fun x hx => by have : x = e := by simpa using hx
                              rw [this]; exact hre) l, ← resid_sumList, ← hvl]
            exact (resid_fix C e f v (by rw [C.B_symm]; exact hv.2.2) (by rw [C.B_symm]; exact hv.2.1)).symm)
        (fun w hw hperp => hsep w hw.1 (fun s hs => by
          have := hperp (C.resid e f s) ⟨hrS s hs, (resid_silent C e f s hef).1, (resid_silent C e f s hef).2⟩
          rw [B_resid_left, hw.2.1, hw.2.2] at this
          simpa using this))
      refine ⟨(e, f) :: ps, ⟨hef, fun r hr => ⟨(hpsS r hr).1.2.1, (hpsS r hr).2.2.1, (hpsS r hr).1.2.2,
        (hpsS r hr).2.2.2⟩, hortho⟩, fun r hr => ?_, fun v hv => ?_⟩
      · rcases List.mem_cons.mp hr with rfl | hr'
        · exact ⟨hgS e he, hfS⟩
        · exact ⟨(hpsS r hr').1.1, (hpsS r hr').2.1⟩
      · obtain ⟨cs, hcs, hrv⟩ := hpspan (C.resid e f v)
          ⟨hrS v hv, (resid_silent C e f v hef).1, (resid_silent C e f v hef).2⟩
        refine ⟨(C.B v f, C.B v e) :: cs, by simp [hcs], ?_⟩
        simp only [sumPairs]
        rw [← hrv]; unfold resid
        rw [add_left_comm, C.add_self, C.add_zero]
theorem sumPairs_mem (S : V → Prop) (hz : S C.zero) (hadd : ∀ x y, S x → S y → S (C.add x y)) :
    ∀ (ps : List (V × V)) (cs : List (Bool × Bool)), (∀ r ∈ ps, S r.1 ∧ S r.2) → S (C.sumPairs ps cs)
  | [], _, _ => hz
  | _ :: _, [], _ => hz
  | q :: ps, c :: cs, h => by
    have hq := h q (List.mem_cons_self q ps)
    have hsm : ∀ (b : Bool) x, S x → S (C.sm b x) := fun b x hx => by unfold sm; cases b; exact hz; exact hx
    exact hadd _ _ (hadd _ _ (hsm _ _ hq.1) (hsm _ _ hq.2)) (sumPairs_mem S hz hadd ps cs (fun r hr => h r (List.mem_cons_of_mem q hr)))
/-- F4 and F7 together: a separating space spanned by a finite list corresponds one-to-one to lists of m bit-pairs
    (2m bits), for some m. So its rank 2m is even, and it has 2^(2m) elements. -/
theorem even_rank (S : V → Prop) (gens : List V) (hz : S C.zero) (hadd : ∀ x y, S x → S y → S (C.add x y))
    (hgS : ∀ g ∈ gens, S g) (hspan : ∀ v, S v → ∃ l : List V, (∀ x ∈ l, x ∈ gens) ∧ v = C.sumList l)
    (hsep : ∀ w, S w → (∀ s, S s → C.B s w = false) → w = C.zero) :
    ∃ (m : Nat) (ps : List (V × V)), ps.length = m ∧ C.Ortho ps ∧
      (∀ cs : List (Bool × Bool), cs.length = m → S (C.sumPairs ps cs)) ∧
      (∀ v, S v → ∃ cs : List (Bool × Bool), cs.length = m ∧ v = C.sumPairs ps cs) ∧
      (∀ cs cs' : List (Bool × Bool), cs.length = m → cs'.length = m → C.sumPairs ps cs = C.sumPairs ps cs' → cs = cs') := by
  obtain ⟨ps, ho, hpsS, hsp⟩ := symplectic_basis C gens.length S gens (Nat.le_refl _) hz hadd hgS hspan hsep
  exact ⟨ps.length, ps, rfl, ho, fun cs _ => sumPairs_mem C S hz hadd ps cs hpsS, hsp,
    fun cs cs' h1 h2 he => sumPairs_unique C ps ho cs cs' h1 h2 he⟩
/-! ### The Transport Dichotomy Theorem (3-studies/exchange-and-witnesses/transport-cost/README.md, line 17): on the
    nonzero states of a separating comparison space, "If every turn can continue on its records, g is constant or
    injective." Following the source's proof; where it says "Choose a state pairing positively with all three and use
    two such turns", the element u + w is such a state. -/
theorem T_zero (a : V) : C.T a C.zero = C.zero := by unfold T; rw [B_zero_right]; rfl
theorem T_ne_zero (a x : V) (hx : x ≠ C.zero) : C.T a x ≠ C.zero := fun h =>
  hx (by have := congrArg (C.T a) h; rwa [T_invol, T_zero] at this)
theorem common_partner (sep : ∀ v, (∀ s, C.B s v = false) → v = C.zero) (u s : V) (hu : u ≠ C.zero) (hs : s ≠ C.zero) :
    ∃ c, C.B c u = true ∧ C.B c s = true := by
  obtain ⟨r1, h1⟩ := witness_exists C sep u hu
  obtain ⟨r2, h2⟩ := witness_exists C sep s hs
  rw [C.B_symm] at h1 h2
  cases e1 : C.B r1 s
  · cases e2 : C.B r2 u
    · exact ⟨C.add r1 r2, by rw [C.B_add_left, h1, e2]; rfl, by rw [C.B_add_left, e1, h2]; rfl⟩
    · exact ⟨r2, e2, h2⟩
  · exact ⟨r1, h1, e1⟩
theorem transport_dichotomy {Y : Type} (sep : ∀ v, (∀ s, C.B s v = false) → v = C.zero) (g : V → Y)
    (cont : ∀ a x y, x ≠ C.zero → y ≠ C.zero → g x = g y → g (C.T a x) = g (C.T a y)) :
    (∀ x y, x ≠ C.zero → y ≠ C.zero → g x = g y) ∨ (∀ x y, x ≠ C.zero → y ≠ C.zero → g x = g y → x = y) := by
  have nz_of_pos : ∀ x y, C.B x y = true → y ≠ C.zero := fun x y h e => by rw [e, B_zero_right] at h; cases h
  -- a merged positive pair moves to any common partner of its two ends
  have step2a : ∀ u v w, u ≠ C.zero → v ≠ C.zero → g u = g v → C.B u v = true → C.B u w = true → C.B v w = true →
      g u = g w := by
    intro u v w hu hv he huv huw hvw
    have h := cont (C.add v w) u v hu hv he
    have tu : C.T (C.add v w) u = u := by
      unfold T; rw [C.B_add_left, C.B_symm v u, C.B_symm w u, huv, huw]; rfl
    have tv : C.T (C.add v w) v = w := by
      unfold T; rw [C.B_add_left, C.B_self, C.B_symm w v, hvw]
      simp only [Bool.false_xor, ite_true]
      rw [← C.add_assoc, C.add_self, C.add_comm, C.add_zero]
    rwa [tu, tv] at h
  have step2 : ∀ u v, u ≠ C.zero → v ≠ C.zero → C.B u v = true → g u = g v →
      ∀ w, C.B u w = true → g u = g w := by
    intro u v hu hv huv he w huw
    cases hvw : C.B v w
    · have hz1 : C.B u (C.add u w) = true := by rw [B_add_right, C.B_self, huw]; rfl
      have hz2 : C.B v (C.add u w) = true := by rw [B_add_right, C.B_symm v u, huv, hvw]; rfl
      have hz3 : C.B (C.add u w) w = true := by rw [C.B_add_left, huw, C.B_self]; rfl
      have e1 := step2a u v (C.add u w) hu hv he huv hz1 hz2
      exact step2a u (C.add u w) w hu (nz_of_pos u _ hz1) e1 hz1 huw hz3
    · exact step2a u v w hu hv he huv huw hvw
  by_cases hm : ∃ x y, x ≠ C.zero ∧ y ≠ C.zero ∧ x ≠ y ∧ g x = g y
  · left
    obtain ⟨x, y, hx, hy, hxy, he⟩ := hm
    have hsum : C.add x y ≠ C.zero := fun h => hxy (by
      have := congrArg (C.add x) h; rwa [add_cancel_left, C.add_zero, eq_comm] at this)
    obtain ⟨w, hw⟩ := witness_exists C sep (C.add x y) hsum
    rw [C.B_symm, C.B_add_right] at hw
    obtain ⟨u1, hu1⟩ := witness_exists C sep y hy
    rw [C.B_symm] at hu1
    -- an a with B(a,x) = 0 and B(a,y) = 1
    have ha : ∃ a, C.B a x = false ∧ C.B a y = true := by
      cases e1 : C.B w x
      · rw [e1] at hw; exact ⟨w, e1, by simpa using hw⟩
      · cases e2 : C.B u1 x
        · exact ⟨u1, e2, hu1⟩
        · have hwy : C.B w y = false := by rw [e1] at hw; simpa using hw
          exact ⟨C.add u1 w, by rw [C.B_add_left, e2, e1]; rfl, by rw [C.B_add_left, hu1, hwy]; rfl⟩
    obtain ⟨a, hax, hay⟩ := ha
    have h1 := cont a x y hx hy he
    have tx : C.T a x = x := by unfold T; rw [hax]; rfl
    have ty : C.T a y = C.add y a := by unfold T; rw [hay]; rfl
    rw [tx, ty] at h1
    have hpos : C.B y (C.add y a) = true := by rw [B_add_right, C.B_self, C.B_symm, hay]; rfl
    have hm2 : g y = g (C.add y a) := he.symm.trans h1
    have hya := nz_of_pos y _ hpos
    have all : ∀ s, s ≠ C.zero → g y = g s := by
      intro s hs
      cases hys : C.B y s
      · obtain ⟨c, hcy, hcs⟩ := common_partner C sep y s hy hs
        have e1 := step2 y (C.add y a) hy hya hpos hm2 c (by rw [C.B_symm]; exact hcy)
        have e2 := step2 c y (nz_of_pos y c (by rw [C.B_symm]; exact hcy)) hy hcy e1.symm s hcs
        exact e1.trans e2
      · exact step2 y (C.add y a) hy hya hpos hm2 s hys
    intro p q hp hq
    exact (all p hp).symm.trans (all q hq)
  · right
    intro x y hx hy he
    exact Classical.byContradiction fun hne => hm ⟨x, y, hx, hy, hne, he⟩
end Comparison

/-- The Shared Sign Theorem (witness-composition/REPORT.md, line 129): "If two inputs can be probed independently and
    their joint answer is disagreement, the full joint profile identifies precisely simultaneous partner reversal."
    Two separating comparison spaces with d₁, d₂ ≠ 0; probes range over the witnesses of each. -/
theorem shared_sign {V₁ V₂ : Type} (C₁ : Comparison V₁) (C₂ : Comparison V₂)
    (sep₁ : ∀ v, (∀ s, C₁.B s v = false) → v = C₁.zero) (sep₂ : ∀ v, (∀ s, C₂.B s v = false) → v = C₂.zero)
    (d₁ : V₁) (d₂ : V₂) (hd₁ : d₁ ≠ C₁.zero) (hd₂ : d₂ ≠ C₂.zero) (t t' : V₁) (s s' : V₂) :
    (∀ p q, C₁.B d₁ p = true → C₂.B d₂ q = true → xor (C₁.B t p) (C₂.B s q) = xor (C₁.B t' p) (C₂.B s' q)) ↔
    ((t' = t ∧ s' = s) ∨ (t' = C₁.add t d₁ ∧ s' = C₂.add s d₂)) := by
  constructor
  · intro h
    obtain ⟨q₀, hq₀⟩ := Comparison.witness_exists C₂ sep₂ d₂ hd₂
    obtain ⟨p₀, hp₀⟩ := Comparison.witness_exists C₁ sep₁ d₁ hd₁
    let c := xor (C₂.B s q₀) (C₂.B s' q₀)
    have h1 : ∀ p, C₁.B d₁ p = true → xor (C₁.B t p) (C₁.B t' p) = c := by
      intro p hp; have := h p q₀ hp hq₀; show _ = xor (C₂.B s q₀) (C₂.B s' q₀)
      revert this; cases C₁.B t p <;> cases C₁.B t' p <;> cases C₂.B s q₀ <;> cases C₂.B s' q₀ <;> simp
    have h2 : ∀ q, C₂.B d₂ q = true → xor (C₂.B s q) (C₂.B s' q) = c := by
      intro q hq; have := h p₀ q hp₀ hq; rw [← h1 p₀ hp₀]
      revert this; cases C₁.B t p₀ <;> cases C₁.B t' p₀ <;> cases C₂.B s q <;> cases C₂.B s' q <;> simp
    have k1 := Comparison.partner_characterization C₁ sep₁ d₁ hd₁ t t' c h1
    have k2 := Comparison.partner_characterization C₂ sep₂ d₂ hd₂ s s' c h2
    cases hc : c
    · exact Or.inl ⟨k1.1 hc, k2.1 hc⟩
    · exact Or.inr ⟨k1.2 hc, k2.2 hc⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) p q hp hq
    · rfl
    · rw [C₁.B_add_left, C₂.B_add_left, hp, hq]
      cases C₁.B t p <;> cases C₂.B s q <;> rfl



/-! ## 9. One message for several readers (obl-reconciliation-20261220/Release.md, "Exact theorem").
    A legal message exists exactly when no conflict has both ends in one forced class. -/
section Release
variable {X E D V A : Type} (S : X → E) (R : D → X → V) (Q : D → X → A)
inductive Forced : X → X → Prop
  | enc {x y} : S x = S y → Forced x y
  | view {x y} (d : D) : R d x = R d y → Q d x = Q d y → Forced x y
  | refl (x) : Forced x x
  | symm {x y} : Forced x y → Forced y x
  | trans {x y z} : Forced x y → Forced y z → Forced x z
def Legal {M : Type} (L : X → M) : Prop :=
  (∀ x y, S x = S y → L x = L y) ∧
  (∀ d x y, R d x = R d y → Q d x = Q d y → L x = L y) ∧
  (∀ d x y, R d x = R d y → L x = L y → Q d x = Q d y)
theorem legal_const_on_forced {M : Type} (L : X → M) (hL : Legal S R Q L) {x y : X}
    (h : Forced S R Q x y) : L x = L y := by
  induction h with
  | enc e => exact hL.1 _ _ e
  | view d e1 e2 => exact hL.2.1 d _ _ e1 e2
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
theorem release_theorem :
    (∃ (M : Type) (L : X → M), Legal S R Q L) ↔
    (∀ d x y, Forced S R Q x y → R d x = R d y → Q d x = Q d y) := by
  constructor
  · intro ⟨M, L, hL⟩ d x y hf hr
    exact hL.2.2 d x y hr (legal_const_on_forced S R Q L hL hf)
  · intro h
    refine ⟨X → Prop, fun x => Forced S R Q x, ?_, ?_, ?_⟩
    · intro x y e; funext z; apply propext
      exact ⟨fun hz => Forced.trans (Forced.symm (Forced.enc e)) hz, fun hz => Forced.trans (Forced.enc e) hz⟩
    · intro d x y e1 e2; funext z; apply propext
      exact ⟨fun hz => Forced.trans (Forced.symm (Forced.view d e1 e2)) hz, fun hz => Forced.trans (Forced.view d e1 e2) hz⟩
    · intro d x y hr hl
      have hx : Forced S R Q x x := Forced.refl x
      have e : Forced S R Q x x = Forced S R Q y x := congrFun hl x
      have hy : Forced S R Q y x := e ▸ hx
      exact h d x y (Forced.symm hy) hr
/-- Release.md, second claim: "A specified finite alphabet suffices exactly when the graph of classes, with an edge for
    each conflict, can be colored with that many labels." Here for any alphabet M: a legal message into M is exactly a
    coloring that is constant on forced classes and gives different colors to the two ends of every conflict. -/
theorem release_alphabet {M : Type} (L : X → M) :
    Legal S R Q L ↔ ((∀ x y, Forced S R Q x y → L x = L y) ∧
      (∀ d x y, R d x = R d y → Q d x ≠ Q d y → L x ≠ L y)) := by
  constructor
  · intro hL
    exact ⟨fun x y h => legal_const_on_forced S R Q L hL h,
      fun d x y hr hq hl => hq (hL.2.2 d x y hr hl)⟩
  · intro ⟨hc, hp⟩
    refine ⟨fun x y e => hc x y (Forced.enc e), fun d x y e1 e2 => hc x y (Forced.view d e1 e2), ?_⟩
    intro d x y hr hl
    exact Classical.byContradiction fun hq => hp d x y hr hq hl
end Release


/-! ## 10. Symmetry is recovery (sibling FRAMEWORK step 19; frame-query Q164 as a special case).
    Q is recoverable from R exactly when Q is unchanged by every bijection that preserves R. -/
def swap {X : Type} [DecidableEq X] (a b : X) (x : X) : X := if x = a then b else if x = b then a else x
theorem swap_swap {X : Type} [DecidableEq X] (a b x : X) : swap a b (swap a b x) = x := by
  unfold swap
  by_cases h1 : x = a
  · subst h1; by_cases h2 : b = x <;> simp_all
  · by_cases h2 : x = b
    · subst h2; simp_all
    · simp_all
theorem symmetry_is_recovery {X Y Z : Type} [DecidableEq X] (R : X → Y) (Q : X → Z) :
    (∀ x x', R x = R x' → Q x = Q x') ↔
    (∀ σ τ : X → X, (∀ x, τ (σ x) = x) → (∀ x, σ (τ x) = x) → (∀ x, R (σ x) = R x) → ∀ x, Q (σ x) = Q x) := by
  constructor
  · intro h σ τ _ _ hR x
    exact h _ _ (hR x)
  · intro h x x' hr
    have hR : ∀ z, R (swap x x' z) = R z := by
      intro z; unfold swap
      by_cases h1 : z = x
      · subst h1; simp [hr]
      · by_cases h2 : z = x'
        · subst h2; simp [h1, hr]
        · simp [h1, h2]
    have := h (swap x x') (swap x x') (swap_swap x x') (swap_swap x x') hR x
    have e : swap x x' x = x' := by unfold swap; simp
    rw [e] at this
    exact this.symm

/-! ## 11. The double perp (DICTIONARY §3.3: S ⊢ q ⇔ q ∈ S⊥⊥ ⇔ Covers(S, q)). Reads are indexed by any type I. -/
def Twin {X I B : Type} (S : I → X → B) (x y : X) : Prop := ∀ i, S i x = S i y
theorem perp_perp_iff_covers {X I B Z : Type} (S : I → X → B) (q : X → Z) :
    (∀ x y, Twin S x y → q x = q y) ↔ (∀ x y, (fun i => S i x) = (fun i => S i y) → q x = q y) := by
  constructor
  · intro h x y e; exact h x y (fun i => congrFun e i)
  · intro h x y t; exact h x y (funext t)

/-! ## 12. Critical.gap_iff (3-studies/exchange-and-witnesses/exponential-29199/Read.md): "For ideals A and B, the XOR
    A △ B is order-convex ... Conversely if C is convex, both ↓C and (↓C) minus C are ideals, and their difference is C."
    Sets are predicates; the order is any reflexive, transitive relation. -/
section Ideals
variable {P : Type} (le : P → P → Prop)
def Ideal (A : P → Prop) : Prop := ∀ x y, le x y → A y → A x
def Convex (C : P → Prop) : Prop := ∀ x y z, le x y → le y z → C x → C z → C y
def SymmDiff (A B : P → Prop) (x : P) : Prop := (A x ∧ ¬ B x) ∨ (B x ∧ ¬ A x)
theorem ideal_difference_convex (le_trans : ∀ x y z, le x y → le y z → le x z)
    (A B : P → Prop) (hA : Ideal le A) (hB : Ideal le B) :
    Convex le (SymmDiff A B) := by
  intro x y z hxy hyz hx hz
  have hxz : le x z := le_trans x y z hxy hyz
  rcases hx with ⟨hAx, hnBx⟩ | ⟨hBx, hnAx⟩ <;> rcases hz with ⟨hAz, hnBz⟩ | ⟨hBz, hnAz⟩
  · exact Or.inl ⟨hA y z hyz hAz, fun hBy => hnBx (hB x y hxy hBy)⟩
  · exact absurd (hB x z hxz hBz) hnBx
  · exact absurd (hA x z hxz hAz) hnAx
  · exact Or.inr ⟨hB y z hyz hBz, fun hAy => hnAx (hA x y hxy hAy)⟩
def Down (C : P → Prop) (x : P) : Prop := ∃ c, C c ∧ le x c
theorem convex_is_difference (le_refl : ∀ x, le x x) (le_trans : ∀ x y z, le x y → le y z → le x z)
    (C : P → Prop) (hC : Convex le C) :
    Ideal le (Down le C) ∧ Ideal le (fun x => Down le C x ∧ ¬ C x) ∧
    (∀ x, C x ↔ SymmDiff (Down le C) (fun x => Down le C x ∧ ¬ C x) x) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y hxy ⟨c, hc, hyc⟩; exact ⟨c, hc, le_trans x y c hxy hyc⟩
  · intro x y hxy ⟨⟨c, hc, hyc⟩, hny⟩
    refine ⟨⟨c, hc, le_trans x y c hxy hyc⟩, fun hx => hny ?_⟩
    exact hC x y c hxy hyc hx hc
  · intro x
    constructor
    · intro hx; exact Or.inl ⟨⟨x, hx, le_refl x⟩, fun h => h.2 hx⟩
    · intro h
      rcases h with ⟨_, hn⟩ | ⟨⟨_, hnc⟩, hnd⟩
      · exact Classical.byContradiction fun hx => hn ⟨‹Down le C x›, hx⟩
      · exact absurd ‹Down le C x› hnd
end Ideals

/-! ## 13. Garbage-free reversible execution (UnifiedDots.lean `zero_record_reversible_iff`, DICTIONARY §3.3):
    the action of a step on record values is well defined and injective exactly when equal records stay equal
    and unequal records stay unequal. -/
theorem reversible_quotient_iff {X Y : Type} (W : X → Y) (δ : X → X) :
    (∃ f : Y → Y, (∀ x, f (W x) = W (δ x)) ∧ (∀ x y, f (W x) = f (W y) → W x = W y)) ↔
    (∀ x y, W x = W y ↔ W (δ x) = W (δ y)) := by
  constructor
  · intro ⟨f, hf, hinj⟩ x y
    constructor
    · intro h; rw [← hf x, ← hf y, h]
    · intro h; exact hinj x y (by rw [hf x, hf y, h])
  · intro h
    haveI := Classical.propDecidable
    refine ⟨fun w => if hw : ∃ x, W x = w then W (δ (Classical.choose hw)) else w, ?_, ?_⟩
    · intro x
      have hw : ∃ x', W x' = W x := ⟨x, rfl⟩
      dsimp only
      rw [dif_pos hw]
      exact (h _ _).mp (Classical.choose_spec hw)
    · intro x y e
      have hx : ∃ x', W x' = W x := ⟨x, rfl⟩
      have hy : ∃ y', W y' = W y := ⟨y, rfl⟩
      dsimp only at e
      rw [dif_pos hx, dif_pos hy] at e
      have e1 : W (Classical.choose hx) = W (Classical.choose hy) := (h _ _).mpr e
      rw [← Classical.choose_spec hx, ← Classical.choose_spec hy, e1]

/-! ## 14. compile is the coarsest sufficient record (DICTIONARY row 17, Myhill–Nerode; sibling step 10 `least_state`):
    any record that determines all future replies and is preserved by every step refines the same-future relation,
    and the same-future relation itself is such a record. -/
theorem sufficient_record_refines_future {S I O R : Type} (step : S → I → S) (out : S → O) (r : S → R)
    (hout : ∀ s s', r s = r s' → out s = out s')
    (hstep : ∀ s s' i, r s = r s' → r (step s i) = r (step s' i)) :
    ∀ s s', r s = r s' → future step out s = future step out s' := by
  intro s s' h
  funext w
  induction w generalizing s s' with
  | nil => exact hout s s' h
  | cons i w ih => exact ih (step s i) (step s' i) (hstep s s' i h)

/-! ## 15. Conservation for inquiry (obl-final-20261220/Conservation.md): with a deterministic policy that chooses
    each request from the transcript so far, and a left inverse for every request, the transcript and the final state
    together determine the starting state. -/
section Conservation
variable {P Rq A : Type} (π : List (Rq × A) → Rq) (ans : P → Rq → A) (act : P → Rq → P)
def run : Nat → List (Rq × A) → P → List (Rq × A) × P
  | 0, h, p => (h, p)
  | n + 1, h, p => run n (h ++ [(π h, ans p (π h))]) (act p (π h))
theorem run_prefix : ∀ (n : Nat) (h : List (Rq × A)) (p : P), ∃ t, (run π ans act n h p).1 = h ++ t := by
  intro n
  induction n with
  | zero => intro h p; exact ⟨[], by simp [run]⟩
  | succ n ih =>
    intro h p
    obtain ⟨t, ht⟩ := ih (h ++ [(π h, ans p (π h))]) (act p (π h))
    exact ⟨(π h, ans p (π h)) :: t, by simp [run, ht]⟩
theorem conservation (inv : Rq → P → P) (hinv : ∀ p r, inv r (act p r) = p) :
    ∀ (n : Nat) (h : List (Rq × A)) (p q : P), run π ans act n h p = run π ans act n h q → p = q := by
  intro n
  induction n with
  | zero => intro h p q e; simpa [run] using congrArg Prod.snd e
  | succ n ih =>
    intro h p q e
    obtain ⟨t1, ht1⟩ := run_prefix π ans act n (h ++ [(π h, ans p (π h))]) (act p (π h))
    obtain ⟨t2, ht2⟩ := run_prefix π ans act n (h ++ [(π h, ans q (π h))]) (act q (π h))
    have e1 : (run π ans act n (h ++ [(π h, ans p (π h))]) (act p (π h))).1 =
              (run π ans act n (h ++ [(π h, ans q (π h))]) (act q (π h))).1 := by
      simpa [run] using congrArg Prod.fst e
    rw [ht1, ht2] at e1
    simp only [List.append_assoc, List.singleton_append] at e1
    have e3 := List.append_cancel_left e1
    have ea : ans p (π h) = ans q (π h) := by
      injection e3 with e4 _
      injection e4
    have e2 : run π ans act n (h ++ [(π h, ans p (π h))]) (act p (π h)) =
              run π ans act n (h ++ [(π h, ans p (π h))]) (act q (π h)) := by
      have := e; simp only [run] at this; rw [ea] at this ⊢; exact this
    have := ih _ _ _ e2
    rw [← hinv p (π h), ← hinv q (π h), this]
end Conservation

/-! ## 16. Two meanings of "least collision" (contradiction 4: Rust and Core return different pairs).
    On R = [0,1,1,0], q = [0,0,1,1]: (0,3) is the lexicographically least collision; (1,2) is the collision found
    first by arrival order (least j). Both are collisions and they differ. -/
def Rex : Fin 4 → Nat := fun i => [0,1,1,0].getD i.val 0
def qex : Fin 4 → Nat := fun i => [0,0,1,1].getD i.val 0
def Coll (i j : Fin 4) : Bool := decide (i.val < j.val) && decide (Rex i = Rex j) && decide (qex i ≠ qex j)
theorem lex_least_is_0_3 : Coll 0 3 = true ∧ ∀ i j : Fin 4, Coll i j = true →
    (i.val > 0 ∨ (i.val = 0 ∧ j.val ≥ 3)) ∨ (i.val = 0 ∧ j.val = 3) := by decide
theorem arrival_least_is_1_2 : Coll 1 2 = true ∧ ∀ i j : Fin 4, Coll i j = true → j.val ≥ 2 := by decide

/-! ## 17. The dictionary's four-valued Force fold, proved correct with least witnesses (DICTIONARY §3.2).
    ForceDictionary.lean proves only the infeasible case (`evalForce_infeasible_iff`); this proves all four. -/
inductive FV | infeasible | forcedFalse (i : Nat) | forcedTrue (j : Nat) | free (i j : Nat)
def observe : FV → Nat → Bool → FV
  | .infeasible, i, false => .forcedFalse i
  | .infeasible, i, true => .forcedTrue i
  | .forcedFalse i0, _, false => .forcedFalse i0
  | .forcedFalse i0, i, true => .free i0 i
  | .forcedTrue j0, _, true => .forcedTrue j0
  | .forcedTrue j0, i, false => .free i j0
  | .free i0 j0, _, _ => .free i0 j0
section ForceFold
variable {R : Type} [DecidableEq R] (W : Nat → R) (w : R) (q : Nat → Bool)
def fold : Nat → FV
  | 0 => .infeasible
  | n + 1 => if W n = w then observe (fold n) n (q n) else fold n
def Inv (n : Nat) : FV → Prop
  | .infeasible => ∀ i < n, W i ≠ w
  | .forcedFalse i0 => i0 < n ∧ W i0 = w ∧ q i0 = false ∧ (∀ i < n, W i = w → q i = false) ∧ (∀ i < i0, W i ≠ w)
  | .forcedTrue j0 => j0 < n ∧ W j0 = w ∧ q j0 = true ∧ (∀ i < n, W i = w → q i = true) ∧ (∀ i < j0, W i ≠ w)
  | .free i0 j0 => i0 < n ∧ j0 < n ∧ W i0 = w ∧ q i0 = false ∧ W j0 = w ∧ q j0 = true ∧
      (∀ i < i0, W i = w → q i = true) ∧ (∀ j < j0, W j = w → q j = false)
theorem fold_inv : ∀ n, Inv W w q n (fold W w q n) := by
  intro n
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    simp only [fold]
    by_cases hw : W n = w
    · rw [if_pos hw]
      cases hacc : fold W w q n with
      | infeasible =>
        rw [hacc] at ih
        cases hq : q n with
        | false =>
          refine ⟨by omega, hw, hq, ?_, ih⟩
          intro i hi hwi
          by_cases e : i = n
          · subst e; exact hq
          · exact absurd hwi (ih i (by omega))
        | true =>
          refine ⟨by omega, hw, hq, ?_, ih⟩
          intro i hi hwi
          by_cases e : i = n
          · subst e; exact hq
          · exact absurd hwi (ih i (by omega))
      | forcedFalse i0 =>
        rw [hacc] at ih
        obtain ⟨h1, h2, h3, h4, h5⟩ := ih
        cases hq : q n with
        | false =>
          refine ⟨by omega, h2, h3, ?_, h5⟩
          intro i hi hwi
          by_cases e : i = n
          · subst e; exact hq
          · exact h4 i (by omega) hwi
        | true =>
          refine ⟨by omega, by omega, h2, h3, hw, hq, ?_, ?_⟩
          · intro i hi hwi; exact absurd hwi (h5 i hi)
          · intro j hj hwj; exact h4 j hj hwj
      | forcedTrue j0 =>
        rw [hacc] at ih
        obtain ⟨h1, h2, h3, h4, h5⟩ := ih
        cases hq : q n with
        | true =>
          refine ⟨by omega, h2, h3, ?_, h5⟩
          intro i hi hwi
          by_cases e : i = n
          · subst e; exact hq
          · exact h4 i (by omega) hwi
        | false =>
          refine ⟨by omega, by omega, hw, hq, h2, h3, ?_, ?_⟩
          · intro i hi hwi; exact h4 i hi hwi
          · intro j hj hwj; exact absurd hwj (h5 j hj)
      | free i0 j0 =>
        rw [hacc] at ih
        obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := ih
        exact ⟨by omega, by omega, h3, h4, h5, h6, h7, h8⟩
    · rw [if_neg hw]
      cases hacc : fold W w q n with
      | infeasible =>
        rw [hacc] at ih; intro i hi
        by_cases e : i = n
        · subst e; exact hw
        · exact ih i (by omega)
      | forcedFalse i0 =>
        rw [hacc] at ih; obtain ⟨h1, h2, h3, h4, h5⟩ := ih
        refine ⟨by omega, h2, h3, ?_, h5⟩
        intro i hi hwi
        by_cases e : i = n
        · subst e; exact absurd hwi hw
        · exact h4 i (by omega) hwi
      | forcedTrue j0 =>
        rw [hacc] at ih; obtain ⟨h1, h2, h3, h4, h5⟩ := ih
        refine ⟨by omega, h2, h3, ?_, h5⟩
        intro i hi hwi
        by_cases e : i = n
        · subst e; exact absurd hwi hw
        · exact h4 i (by omega) hwi
      | free i0 j0 =>
        rw [hacc] at ih; obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := ih
        exact ⟨by omega, by omega, h3, h4, h5, h6, h7, h8⟩
end ForceFold

/-! ## 18. Contradiction 5, the constant 1, settled by proof. Formulas built from reads, `other` (XOR), `change` (AND)
    and 0 derive exactly the targets that answer 0 on the all-zero record. With 1 also available, every covered
    target is derived (the record's `deriveFormula_sound_complete`, whose `Formula` has `bit : Bool`). -/
inductive CF (k : Nat) where
  | zero : CF k
  | read : Fin k → CF k
  | other : CF k → CF k → CF k
  | change : CF k → CF k → CF k
namespace CF
def eval {k : Nat} : CF k → (Fin k → Bool) → Bool
  | zero, _ => false
  | read i, ρ => ρ i
  | other a b, ρ => xor (eval a ρ) (eval b ρ)
  | change a b, ρ => eval a ρ && eval b ρ
theorem eval_zero {k : Nat} : ∀ f : CF k, f.eval (fun _ => false) = false
  | zero => rfl
  | read _ => rfl
  | other a b => by simp [eval, eval_zero a, eval_zero b]
  | change a b => by simp [eval, eval_zero a]
def lift {k : Nat} : CF k → CF (k + 1)
  | zero => zero
  | read i => read i.castSucc
  | other a b => other (lift a) (lift b)
  | change a b => change (lift a) (lift b)
theorem lift_eval {k : Nat} (x : Fin (k + 1) → Bool) : ∀ f : CF k, (lift f).eval x = f.eval (fun i => x i.castSucc)
  | zero => rfl
  | read _ => rfl
  | other a b => by simp [lift, eval, lift_eval x a, lift_eval x b]
  | change a b => by simp [lift, eval, lift_eval x a, lift_eval x b]
end CF
def ext {k : Nat} (y : Fin k → Bool) (b : Bool) : Fin (k + 1) → Bool :=
  fun i => if h : i.val < k then y ⟨i.val, h⟩ else b
theorem ext_restrict {k : Nat} (x : Fin (k + 1) → Bool) : ext (fun i => x i.castSucc) (x (Fin.last k)) = x := by
  funext i
  unfold ext
  by_cases h : i.val < k
  · rw [dif_pos h]; congr
  · rw [dif_neg h]; congr; apply Fin.ext; simp; omega
theorem ext_zero {k : Nat} : ext (fun _ : Fin k => false) false = (fun _ => false) := by
  funext i; unfold ext; by_cases h : i.val < k <;> simp [h]
theorem cf_complete : ∀ (k : Nat) (g : (Fin k → Bool) → Bool),
    ∃ f : CF k, ∀ x, f.eval x = xor (g x) (g (fun _ => false)) := by
  intro k
  induction k with
  | zero =>
    intro g
    refine ⟨CF.zero, fun x => ?_⟩
    have : x = (fun _ => false) := funext (fun i => i.elim0)
    rw [this]; simp [CF.eval]
  | succ k ih =>
    intro g
    obtain ⟨f0, hf0⟩ := ih (fun y => g (ext y false))
    obtain ⟨fh, hfh⟩ := ih (fun y => xor (g (ext y false)) (g (ext y true)))
    have key : ∀ x : Fin (k + 1) → Bool, g x = xor (g (ext (fun i => x i.castSucc) false))
        ((x (Fin.last k)) && xor (g (ext (fun i => x i.castSucc) false)) (g (ext (fun i => x i.castSucc) true))) := by
      intro x
      have hx := ext_restrict x
      cases hb : x (Fin.last k)
      · rw [hb] at hx; conv => lhs; rw [← hx]
        simp
      · rw [hb] at hx; conv => lhs; rw [← hx]
        cases g (ext (fun i => x i.castSucc) false) <;> simp
    have z : g (fun _ => false) = g (ext (fun _ => false) false) := by rw [ext_zero]
    cases hd : xor (g (ext (fun _ => false) false)) (g (ext (fun _ => false) true)) with
    | false =>
      refine ⟨CF.other (CF.lift f0) (CF.change (CF.read (Fin.last k)) (CF.lift fh)), fun x => ?_⟩
      simp only [CF.eval, CF.lift_eval, hf0, hfh]
      rw [key x, z, hd]
      cases x (Fin.last k) <;> cases g (ext (fun i => x i.castSucc) false) <;>
        cases g (ext (fun i => x i.castSucc) true) <;> cases g (ext (fun _ => false) false) <;> rfl
    | true =>
      refine ⟨CF.other (CF.other (CF.lift f0) (CF.read (Fin.last k))) (CF.change (CF.read (Fin.last k)) (CF.lift fh)),
        fun x => ?_⟩
      simp only [CF.eval, CF.lift_eval, hf0, hfh]
      rw [key x, z, hd]
      cases x (Fin.last k) <;> cases g (ext (fun i => x i.castSucc) false) <;>
        cases g (ext (fun i => x i.castSucc) true) <;> cases g (ext (fun _ => false) false) <;> rfl
theorem derive_without_one {X : Type} {k : Nat} (reads : X → Fin k → Bool) (target : X → Bool) :
    (∃ f : CF k, ∀ n, f.eval (reads n) = target n) ↔
    ((∀ n m, reads n = reads m → target n = target m) ∧ ∀ n, reads n = (fun _ => false) → target n = false) := by
  constructor
  · intro ⟨f, hf⟩
    refine ⟨fun n m e => by rw [← hf n, ← hf m, e], fun n e => by rw [← hf n, e, CF.eval_zero]⟩
  · intro ⟨hc, hz⟩
    haveI := Classical.propDecidable
    let g : (Fin k → Bool) → Bool := fun ρ => if h : ∃ n, reads n = ρ then target (Classical.choose h) else false
    have g0 : g (fun _ => false) = false := by
      show (if h : ∃ n, reads n = (fun _ => false) then target (Classical.choose h) else false) = false
      by_cases h : ∃ n, reads n = (fun _ => false)
      · rw [dif_pos h]; exact hz _ (Classical.choose_spec h)
      · rw [dif_neg h]
    obtain ⟨f, hf⟩ := cf_complete k g
    refine ⟨f, fun n => ?_⟩
    rw [hf, g0]
    have h : ∃ m, reads m = reads n := ⟨n, rfl⟩
    show xor (if h : ∃ m, reads m = reads n then target (Classical.choose h) else false) false = target n
    rw [dif_pos h]; simp
    exact hc _ _ (Classical.choose_spec h)
theorem derive_with_one {X : Type} {k : Nat} (reads : X → Fin k → Bool) (target : X → Bool) :
    (∃ (f : CF k) (c : Bool), ∀ n, xor (f.eval (reads n)) c = target n) ↔
    (∀ n m, reads n = reads m → target n = target m) := by
  constructor
  · intro ⟨f, c, hf⟩ n m e; rw [← hf n, ← hf m, e]
  · intro hc
    haveI := Classical.propDecidable
    let g : (Fin k → Bool) → Bool := fun ρ => if h : ∃ n, reads n = ρ then target (Classical.choose h) else false
    obtain ⟨f, hf⟩ := cf_complete k g
    refine ⟨f, g (fun _ => false), fun n => ?_⟩
    rw [hf]
    have h : ∃ m, reads m = reads n := ⟨n, rfl⟩
    show xor (xor (if h : ∃ m, reads m = reads n then target (Classical.choose h) else false) _) _ = target n
    rw [dif_pos h, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]
    exact hc _ _ (Classical.choose_spec h)

/-! ## 19. The Cycle Parity Theorem (3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md, "The Cycle
    Parity Theorem"): on a connected graph, "Every closed return agrees between them exactly when δ is a cut."
    The record's Transfer.lean takes this as the hypothesis `same`; here it is proved, for any graph, finite or not. -/
section CycleParity
variable {V : Type} (adj : V → V → Prop)
inductive Walk : V → V → Type
  | nil (v : V) : Walk v v
  | cons {u v w : V} (h : adj u v) (p : Walk v w) : Walk u w
variable {adj}
def Walk.sum (δ : V → V → Bool) : {u w : V} → Walk adj u w → Bool
  | _, _, .nil _ => false
  | u, _, @Walk.cons _ _ _ v _ _ p => xor (δ u v) (p.sum δ)
def Walk.append : {u v w : V} → Walk adj u v → Walk adj v w → Walk adj u w
  | _, _, _, .nil _, q => q
  | _, _, _, .cons h p, q => .cons h (p.append q)
theorem Walk.sum_append (δ : V → V → Bool) : ∀ {u v w : V} (p : Walk adj u v) (q : Walk adj v w),
    (p.append q).sum δ = xor (p.sum δ) (q.sum δ)
  | _, _, _, .nil _, q => by simp [Walk.append, Walk.sum]
  | _, _, _, .cons h p, q => by simp [Walk.append, Walk.sum, Walk.sum_append δ p q, Bool.xor_assoc]
def Walk.reverse (hs : ∀ a b, adj a b → adj b a) : {u v : V} → Walk adj u v → Walk adj v u
  | _, _, .nil v => .nil v
  | _, _, .cons h p => (p.reverse hs).append (.cons (hs _ _ h) (.nil _))
theorem Walk.sum_reverse (hs : ∀ a b, adj a b → adj b a) (δ : V → V → Bool) (hδ : ∀ a b, δ a b = δ b a) :
    ∀ {u v : V} (p : Walk adj u v), (p.reverse hs).sum δ = p.sum δ
  | _, _, .nil _ => rfl
  | u, _, @Walk.cons _ _ _ v _ h p => by
    simp only [Walk.reverse, Walk.sum_append, Walk.sum_reverse hs δ hδ p, Walk.sum, hδ v u, Bool.xor_false]
    cases p.sum δ <;> cases δ u v <;> rfl
theorem Walk.sum_cut (δ : V → V → Bool) (r : V → Bool) (hr : ∀ a b, adj a b → δ a b = xor (r a) (r b)) :
    ∀ {u w : V} (p : Walk adj u w), p.sum δ = xor (r u) (r w)
  | _, _, .nil _ => by simp [Walk.sum]
  | u, w, @Walk.cons _ _ _ v _ h p => by
    simp only [Walk.sum, Walk.sum_cut δ r hr p, hr u v h]
    cases r u <;> cases r v <;> cases r w <;> rfl
theorem cycle_parity (hs : ∀ a b, adj a b → adj b a) (δ : V → V → Bool) (hδ : ∀ a b, δ a b = δ b a)
    (root : V) (conn : ∀ v, Nonempty (Walk adj root v)) :
    (∀ v (c : Walk adj v v), c.sum δ = false) ↔ ∃ r : V → Bool, ∀ a b, adj a b → δ a b = xor (r a) (r b) := by
  constructor
  · intro h
    refine ⟨fun v => (Classical.choice (conn v)).sum δ, fun a b hab => ?_⟩
    let p := Classical.choice (conn a)
    let q := Classical.choice (conn b)
    have hc := h root (p.append ((Walk.cons hab (Walk.nil b)).append (q.reverse hs)))
    rw [Walk.sum_append, Walk.sum_append, Walk.sum_reverse hs δ hδ] at hc
    simp only [Walk.sum, Bool.xor_false] at hc
    show δ a b = xor (p.sum δ) (q.sum δ)
    revert hc; cases p.sum δ <;> cases δ a b <;> cases q.sum δ <;> simp
  · intro ⟨r, hr⟩ v c
    rw [Walk.sum_cut δ r hr c]; simp
/-- The Transfer Theorem (same file, "Some transfer with boundary b is silent ⇔ Lr = b has a solution"), for any
    boundary map ∂ that reads only the edges. With L r := ∂ (cut r), as L = B Bᵀ in the source. -/
theorem transfer_theorem {B : Type} (hs : ∀ a b, adj a b → adj b a) (root : V) (conn : ∀ v, Nonempty (Walk adj root v))
    (bd : (V → V → Bool) → B) (local_bd : ∀ δ δ', (∀ a b, adj a b → δ a b = δ' a b) → bd δ = bd δ') (b : B) :
    (∃ δ : V → V → Bool, (∀ a b, δ a b = δ b a) ∧ bd δ = b ∧ ∀ v (c : Walk adj v v), c.sum δ = false) ↔
    (∃ r : V → Bool, bd (fun x y => xor (r x) (r y)) = b) := by
  constructor
  · intro ⟨δ, hδ, hb, hsil⟩
    obtain ⟨r, hr⟩ := (cycle_parity hs δ hδ root conn).mp hsil
    exact ⟨r, by rw [← hb]; exact local_bd _ _ (fun a b h => (hr a b h).symm)⟩
  · intro ⟨r, hr⟩
    refine ⟨fun x y => xor (r x) (r y), fun a b => Bool.xor_comm _ _, hr, ?_⟩
    exact (cycle_parity hs _ (fun a b => Bool.xor_comm _ _) root conn).mpr ⟨r, fun _ _ _ => rfl⟩
/-- Cycle parity for any graph, connected or not (the Parity Obstruction Theorem of
    3-studies/otherness/minimality-from-otherness/README.md: "The requested raw equalities can hold exactly when every
    closed walk has even parity."). Each component's base point is the same choice for all of its vertices. -/
theorem walk_cast_sum (δ : V → V → Bool) {b : V} : ∀ (x y : V) (e : x = y) (q : Walk adj y b),
    (e ▸ q : Walk adj x b).sum δ = q.sum δ := by
  intro x y e q; subst e; rfl
theorem cycle_parity_general (hs : ∀ a b, adj a b → adj b a) (δ : V → V → Bool) (hδ : ∀ a b, δ a b = δ b a) :
    (∀ v (c : Walk adj v v), c.sum δ = false) ↔ ∃ r : V → Bool, ∀ a b, adj a b → δ a b = xor (r a) (r b) := by
  constructor
  · intro h
    let base : V → V := fun v => @Classical.epsilon V ⟨v⟩ (fun w => Nonempty (Walk adj w v))
    have hb : ∀ v, Nonempty (Walk adj (base v) v) := fun v =>
      @Classical.epsilon_spec V (fun w => Nonempty (Walk adj w v)) ⟨v, ⟨Walk.nil v⟩⟩
    have same : ∀ a b, adj a b → base a = base b := by
      intro a b hab
      have : (fun w => Nonempty (Walk adj w a)) = (fun w => Nonempty (Walk adj w b)) := by
        funext w; apply propext
        exact ⟨fun ⟨p⟩ => ⟨p.append (Walk.cons hab (Walk.nil b))⟩, fun ⟨p⟩ => ⟨p.append (Walk.cons (hs a b hab) (Walk.nil a))⟩⟩
      show @Classical.epsilon V ⟨a⟩ _ = @Classical.epsilon V ⟨b⟩ _
      rw [this]
    refine ⟨fun v => (Classical.choice (hb v)).sum δ, fun a b hab => ?_⟩
    let p := Classical.choice (hb a)
    let q := Classical.choice (hb b)
    let q' : Walk adj (base a) b := (same a b hab) ▸ q
    have hc := h (base a) (p.append ((Walk.cons hab (Walk.nil b)).append (q'.reverse hs)))
    rw [Walk.sum_append, Walk.sum_append, Walk.sum_reverse hs δ hδ, walk_cast_sum δ _ _ (same a b hab) q] at hc
    simp only [Walk.sum, Bool.xor_false] at hc
    show δ a b = xor (p.sum δ) (q.sum δ)
    revert hc; cases p.sum δ <;> cases δ a b <;> cases q.sum δ <;> simp
  · intro ⟨r, hr⟩ v c
    rw [Walk.sum_cut δ r hr c]; simp
/-- "The only remaining answer freedom is one common flip per component": two solutions differ by a constant along
    every walk. And "A difference is forced precisely when a connecting path has that parity": along any walk from a to
    b, r a + r b is the walk's sum. -/
theorem parity_freedom (δ : V → V → Bool) (r r' : V → Bool) (hr : ∀ a b, adj a b → δ a b = xor (r a) (r b))
    (hr' : ∀ a b, adj a b → δ a b = xor (r' a) (r' b)) :
    ∀ {u w : V}, Walk adj u w → xor (r u) (r' u) = xor (r w) (r' w) := by
  intro u w p
  have h1 := Walk.sum_cut δ r hr p
  have h2 := Walk.sum_cut δ r' hr' p
  rw [h1] at h2
  revert h2; cases r u <;> cases r w <;> cases r' u <;> cases r' w <;> simp
theorem parity_forced (δ : V → V → Bool) (r : V → Bool) (hr : ∀ a b, adj a b → δ a b = xor (r a) (r b))
    {a b : V} (p : Walk adj a b) : xor (r a) (r b) = p.sum δ :=
  (Walk.sum_cut δ r hr p).symm
end CycleParity

/-! ## 20. The Moving Reference threshold (3-studies/memory-and-records/exchange-visibility/mutual-reference/Results.md,
    lines 5 and 75): two clean arrays share an observation under at most t unknown substitutions exactly when they
    differ on at most 2t positions; so a correct decoder that changes the anchor needs a step of at least 2t+1.
    Registers take values in any type with decidable equality. -/
section MovingReference
variable {α : Type} [DecidableEq α]
def hd : List α → List α → Nat
  | a :: xs, b :: ys => (if a = b then 0 else 1) + hd xs ys
  | _, _ => 0
theorem hd_symm : ∀ xs ys : List α, hd xs ys = hd ys xs
  | [], [] => rfl
  | [], _ :: _ => rfl
  | _ :: _, [] => rfl
  | a :: xs, b :: ys => by
    simp only [hd, hd_symm xs ys]
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (fun e => h e.symm)]
theorem hd_triangle : ∀ xs ys zs : List α, ys.length = xs.length → zs.length = xs.length →
    hd xs ys ≤ hd xs zs + hd zs ys
  | [], [], [], _, _ => by simp [hd]
  | a :: xs, b :: ys, c :: zs, h1, h2 => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h1 h2
    have ih := hd_triangle xs ys zs h1 h2
    simp only [hd]
    by_cases hab : a = b <;> by_cases hac : a = c <;> by_cases hcb : c = b <;> simp_all <;> omega
  | [], _ :: _, _, h1, _ => by simp at h1
  | _ :: _, [], _, h1, _ => by simp at h1
  | [], [], _ :: _, _, h2 => by simp at h2
  | _ :: _, _ :: _, [], _, h2 => by simp at h2
theorem hd_midpoint : ∀ (xs ys : List α), ys.length = xs.length → ∀ i j, hd xs ys ≤ i + j →
    ∃ zs : List α, zs.length = xs.length ∧ hd xs zs ≤ i ∧ hd zs ys ≤ j
  | [], [], _, i, j, _ => ⟨[], rfl, by simp [hd], by simp [hd]⟩
  | a :: xs, b :: ys, hl, i, j, h => by
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
    simp only [hd] at h
    by_cases hab : a = b
    · subst hab
      have h' : hd xs ys ≤ i + j := by simpa using h
      obtain ⟨zs, hz, h1, h2⟩ := hd_midpoint xs ys hl i j h'
      exact ⟨a :: zs, by simp [hz], by simp [hd, h1], by simp [hd, h2]⟩
    · rw [if_neg hab] at h
      by_cases hi : 0 < i
      · obtain ⟨zs, hz, h1, h2⟩ := hd_midpoint xs ys hl (i - 1) j (by omega)
        refine ⟨b :: zs, by simp [hz], ?_, ?_⟩
        · simp only [hd, if_neg hab]; omega
        · have e : hd (b :: zs) (b :: ys) = hd zs ys := by simp [hd]
          rw [e]; omega
      · obtain ⟨zs, hz, h1, h2⟩ := hd_midpoint xs ys hl 0 (j - 1) (by omega)
        refine ⟨a :: zs, by simp [hz], ?_, ?_⟩
        · have e : hd (a :: xs) (a :: zs) = hd xs zs := by simp [hd]
          rw [e]; omega
        · simp only [hd, if_neg hab]; omega
  | [], _ :: _, hl, _, _, _ => by simp at hl
  | _ :: _, [], hl, _, _, _ => by simp at hl
theorem common_observation_iff (xs ys : List α) (hl : ys.length = xs.length) (t : Nat) :
    (∃ zs : List α, zs.length = xs.length ∧ hd xs zs ≤ t ∧ hd ys zs ≤ t) ↔ hd xs ys ≤ 2 * t := by
  constructor
  · intro ⟨zs, hz, h1, h2⟩
    have := hd_triangle xs ys zs hl hz
    rw [hd_symm zs ys] at this; omega
  · intro h
    obtain ⟨zs, hz, h1, h2⟩ := hd_midpoint xs ys hl t t (by omega)
    exact ⟨zs, hz, h1, by rw [hd_symm]; exact h2⟩
theorem anchor_move_threshold {A : Type} (dec : List α → A) (anchor : List α → A) (t : Nat)
    (correct : ∀ x z : List α, z.length = x.length → hd x z ≤ t → dec z = anchor x)
    (x y : List α) (hl : y.length = x.length) (hne : anchor x ≠ anchor y) : 2 * t + 1 ≤ hd x y := by
  apply Nat.lt_of_not_le
  intro h
  obtain ⟨z, hz, h1, h2⟩ := (common_observation_iff x y hl t).mpr h
  exact hne ((correct x z hz h1).symm.trans (correct y z (by rw [hz, hl]) h2))
end MovingReference

/-! ## 21. The spec's random-trial claims, proved in general (sources/spec/D4, F4, F5, F8). -/
/-- spec/D4: determinable queries are closed under `other` and `change` ("Verified over 2000 random R"), and the
    partition by joint outcomes is the coarsest sufficient record ("Verified exhaustively on 21 trials only"). -/
theorem determinable_closed {X R : Type} (r : X → R) (p q : X → Bool)
    (hp : ∀ x x', r x = r x' → p x = p x') (hq : ∀ x x', r x = r x' → q x = q x') :
    (∀ x x', r x = r x' → xor (p x) (q x) = xor (p x') (q x')) ∧ (∀ x x', r x = r x' → (p x && q x) = (p x' && q x')) :=
  ⟨fun x x' e => by rw [hp x x' e, hq x x' e], fun x x' e => by rw [hp x x' e, hq x x' e]⟩
theorem joint_outcomes_coarsest {X I Y R : Type} (Q : I → X → Y) (r : X → R) :
    (∀ i x x', (fun j => Q j x) = (fun j => Q j x') → Q i x = Q i x') ∧
    ((∀ i x x', r x = r x' → Q i x = Q i x') ↔ (∀ x x', r x = r x' → (fun j => Q j x) = (fun j => Q j x'))) :=
  ⟨fun i _ _ e => congrFun e i,
   ⟨fun h x x' e => funext (fun j => h j x x' e), fun h i x x' e => congrFun (h x x' e) i⟩⟩

section Pairing
variable {U : Type} (D : U → U → Bool)
def xs (l : List U) (f : U → Bool) : Bool := l.foldr (fun b acc => xor (f b) acc) false
theorem xs_congr (l : List U) (f g : U → Bool) (h : ∀ b, f b = g b) : xs l f = xs l g := by
  rw [funext h]
theorem xs_xor (l : List U) (f g : U → Bool) : xs l (fun b => xor (f b) (g b)) = xor (xs l f) (xs l g) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [xs, List.foldr] at ih ⊢; rw [ih]
    cases f a <;> cases g a <;> cases List.foldr (fun b acc => xor (f b) acc) false l <;>
      cases List.foldr (fun b acc => xor (g b) acc) false l <;> rfl
theorem xs_swap (as bs : List U) (F : U → U → Bool) :
    xs as (fun a => xs bs (fun b => F a b)) = xs bs (fun b => xs as (fun a => F a b)) := by
  induction as with
  | nil => simp only [xs, List.foldr]; induction bs with
    | nil => rfl
    | cons b bs ih => simp only [List.foldr] at ih ⊢; rw [← ih]; rfl
  | cons a as ih =>
    have e : xs (a :: as) (fun a => xs bs (fun b => F a b)) = xor (xs bs (fun b => F a b)) (xs as (fun a => xs bs (fun b => F a b))) := rfl
    rw [e, ih, ← xs_xor]; rfl
/-- profile of a sum of anchors, and the pairing as the double sum ⊕_{i,j} D(a_i, b_j) (spec/F8). -/
def prof (as : List U) (x : U) : Bool := xs as (fun a => D a x)
def Bd (as bs : List U) : Bool := xs as (fun a => xs bs (fun b => D a b))
theorem Bd_well_defined (as as' bs : List U) (h : prof D as = prof D as') : Bd D as bs = Bd D as' bs := by
  unfold Bd; rw [xs_swap, xs_swap as']
  have : ∀ b, xs as (fun a => D a b) = xs as' (fun a => D a b) := fun b => congrFun h b
  simp only [this]
theorem Bd_symm (hs : ∀ a b, D a b = D b a) (as bs : List U) : Bd D as bs = Bd D bs as := by
  unfold Bd; rw [xs_swap]; simp only [hs]
theorem Bd_alternating (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false) : ∀ as : List U, Bd D as as = false := by
  intro as
  induction as with
  | nil => rfl
  | cons a as ih =>
    unfold Bd at ih ⊢
    have e1 : xs (a :: as) (fun c => xs (a :: as) (fun b => D c b)) =
        xor (xor (D a a) (xs as (fun b => D a b))) (xs as (fun c => xor (D c a) (xs as (fun b => D c b)))) := rfl
    rw [e1, xs_xor, ih, h0]
    have e2 : xs as (fun c => D c a) = xs as (fun b => D a b) := by simp only [hs]
    rw [e2]; cases xs as (fun b => D a b) <;> rfl
theorem Bd_eval (as : List U) (x : U) : Bd D as [x] = prof D as x := by
  unfold Bd prof; simp only [xs, List.foldr, Bool.xor_false]
/-- spec/F8 "Non-degenerate on V": pairing with a generator is evaluation at its probe. -/
theorem Bd_nondegenerate (as : List U) (x : U) (hx : prof D as x = true) : Bd D as [x] = true := by
  rw [Bd_eval]; exact hx
/-- spec/F5: for a positive pair, A = D(a,-), B = D(b,-), [A,B] and [A,A] give the four profiles on probes (a,b). -/
theorem four_profiles (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false) (a b : U) (hab : D a b = true) :
    (D a a, D a b) = (false, true) ∧ (D b a, D b b) = (true, false) ∧
    (xor (D a a) (D b a), xor (D a b) (D b b)) = (true, true) ∧
    (xor (D a a) (D a a), xor (D a b) (D a b)) = (false, false) := by
  have hba : D b a = true := by rw [hs]; exact hab
  simp [h0, hab, hba]
/-- spec/F4: "_Constant 1 depends on D:_ reachable for K_n with n even, not for n odd." On the complete graph over
    any type listed without repeats by l, some anchor set t gives the constant 1 exactly when l has even length. -/
theorem xs_drop (l : List U) [DecidableEq U] (t : U → Bool) (x : U) (hx : x ∉ l) :
    xs l (fun a => t a && decide (a ≠ x)) = xs l t := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hax : a ≠ x := fun e => hx (e ▸ List.mem_cons_self a l)
    have hxl : x ∉ l := fun h => hx (List.mem_cons_of_mem a h)
    simp only [xs, List.foldr] at ih ⊢
    rw [ih hxl]; simp [hax]
theorem xs_remove (l : List U) [DecidableEq U] (hnd : l.Nodup) (t : U → Bool) (x : U) (hx : x ∈ l) :
    xs l (fun a => t a && decide (a ≠ x)) = xor (xs l t) (t x) := by
  induction l with
  | nil => exact absurd hx (List.not_mem_nil x)
  | cons a l ih =>
    rw [List.nodup_cons] at hnd
    by_cases hax : a = x
    · subst hax
      have e : xs (a :: l) (fun c => t c && decide (c ≠ a)) = xor (t a && decide (a ≠ a)) (xs l (fun c => t c && decide (c ≠ a))) := rfl
      rw [e, xs_drop l t a hnd.1]
      have e2 : xs (a :: l) t = xor (t a) (xs l t) := rfl
      rw [e2]; cases t a <;> cases xs l t <;> simp
    · have hxl : x ∈ l := by
        cases List.mem_cons.mp hx with
        | inl h => exact absurd h.symm hax
        | inr h => exact h
      have e : xs (a :: l) (fun c => t c && decide (c ≠ x)) = xor (t a && decide (a ≠ x)) (xs l (fun c => t c && decide (c ≠ x))) := rfl
      rw [e, ih hnd.2 hxl]
      have e2 : xs (a :: l) t = xor (t a) (xs l t) := rfl
      rw [e2]; cases t a <;> cases xs l t <;> cases t x <;> simp [hax]
theorem xs_const (l : List U) (c : Bool) : xs l (fun _ => c) = (c && decide (l.length % 2 = 1)) := by
  induction l with
  | nil => cases c <;> rfl
  | cons a l ih =>
    have e : xs (a :: l) (fun _ => c) = xor c (xs l (fun _ => c)) := rfl
    rw [e, ih]; simp only [List.length_cons]
    cases c
    · rfl
    · by_cases h : l.length % 2 = 1
      · have h2 : ¬ ((l.length + 1) % 2 = 1) := by omega
        simp [h, h2]
      · have h2 : (l.length + 1) % 2 = 1 := by omega
        simp [h, h2]
theorem complete_graph_constant [DecidableEq U] (l : List U) (hnd : l.Nodup) (hall : ∀ x, x ∈ l) :
    (∃ t : U → Bool, ∀ x, xs l (fun a => t a && decide (a ≠ x)) = true) ↔ l.length % 2 = 0 := by
  constructor
  · intro ⟨t, ht⟩
    have hc : ∀ x, t x = !(xs l t) := by
      intro x; have := ht x; rw [xs_remove l hnd t x (hall x)] at this
      revert this; cases xs l t <;> cases t x <;> simp
    have hconst : xs l t = xs l (fun _ => !(xs l t)) := xs_congr l t _ hc
    rw [xs_const] at hconst
    cases hs : xs l t <;> rw [hs] at hconst <;> simp at hconst ⊢ <;> omega
  · intro h
    refine ⟨fun _ => true, fun x => ?_⟩
    rw [xs_remove l hnd _ x (hall x), xs_const]
    simp; omega
end Pairing

/-! ## 22. spec/F21 "Bounded futures suffice": with n states, continuations of length ≤ n − 1 already decide `~`
    (the spec claims ≤ n, on 300 random machines). Any state type listed by l (repeats allowed), any inputs and views. -/
section BoundedFutures
attribute [local instance] Classical.propDecidable
variable {S A O : Type} (δ : S → A → S) (out : S → O)
def runW : S → List A → S
  | s, [] => s
  | s, a :: w => runW (δ s a) w
def Eqk : Nat → S → S → Prop
  | 0, s, t => out s = out t
  | k + 1, s, t => Eqk k s t ∧ ∀ a, Eqk k (δ s a) (δ t a)
theorem eqk_words : ∀ k (s t : S), Eqk δ out k s t ↔ ∀ w : List A, w.length ≤ k → out (runW δ s w) = out (runW δ t w) := by
  intro k
  induction k with
  | zero =>
    intro s t
    constructor
    · intro h w hw
      have : w = [] := List.eq_nil_of_length_eq_zero (by omega)
      subst this; exact h
    · intro h; exact h [] (by simp)
  | succ k ih =>
    intro s t
    constructor
    · intro ⟨h1, h2⟩ w hw
      cases w with
      | nil => exact (ih s t).mp h1 [] (by simp)
      | cons a w => exact (ih _ _).mp (h2 a) w (by simp at hw; omega)
    · intro h
      refine ⟨(ih s t).mpr (fun w hw => h w (by omega)), fun a => (ih _ _).mpr (fun w hw => ?_)⟩
      exact h (a :: w) (by simp; omega)
theorem eqk_refl : ∀ k (s : S), Eqk δ out k s s
  | 0, _ => rfl
  | k + 1, s => ⟨eqk_refl k s, fun a => eqk_refl k (δ s a)⟩
theorem eqk_symm : ∀ k (s t : S), Eqk δ out k s t → Eqk δ out k t s
  | 0, _, _, h => h.symm
  | k + 1, s, t, ⟨h1, h2⟩ => ⟨eqk_symm k s t h1, fun a => eqk_symm k _ _ (h2 a)⟩
theorem eqk_trans : ∀ k (s t u : S), Eqk δ out k s t → Eqk δ out k t u → Eqk δ out k s u
  | 0, _, _, _, h, g => h.trans g
  | k + 1, s, t, u, ⟨h1, h2⟩, ⟨g1, g2⟩ => ⟨eqk_trans k s t u h1 g1, fun a => eqk_trans k _ _ _ (h2 a) (g2 a)⟩
theorem eqk_mono_le : ∀ d k (s t : S), Eqk δ out (k + d) s t → Eqk δ out k s t
  | 0, _, _, _, h => h
  | d + 1, k, s, t, h => eqk_mono_le d k s t h.1
theorem eqk_stable (k : Nat) (hk : ∀ s t : S, Eqk δ out k s t → Eqk δ out (k + 1) s t) :
    ∀ m (s t : S), Eqk δ out k s t → Eqk δ out (k + m) s t := by
  intro m
  induction m with
  | zero => intro s t h; exact h
  | succ m ih => intro s t h; exact ⟨ih s t h, fun a => ih _ _ ((hk s t h).2 a)⟩
noncomputable def cls (R : S → S → Prop) : List S → Nat
  | [] => 0
  | x :: xs => (if ∃ y ∈ xs, R x y then 0 else 1) + cls R xs
theorem cls_le_length (R : S → S → Prop) : ∀ l : List S, cls R l ≤ l.length
  | [] => by simp [cls]
  | x :: xs => by
    have := cls_le_length R xs
    simp only [cls, List.length_cons]; split <;> omega
theorem cls_pos (R : S → S → Prop) : ∀ (x : S) (xs : List S), 1 ≤ cls R (x :: xs)
  | x, [] => by simp [cls]
  | x, y :: ys => by
    have := cls_pos R y ys
    simp only [cls] at this ⊢; split <;> omega
theorem cls_mono (R R' : S → S → Prop) (hsub : ∀ x y, R' x y → R x y) : ∀ l : List S, cls R l ≤ cls R' l
  | [] => by simp [cls]
  | x :: xs => by
    have ih := cls_mono R R' hsub xs
    simp only [cls]
    by_cases h' : ∃ y ∈ xs, R' x y
    · have h : ∃ y ∈ xs, R x y := let ⟨y, hy, r⟩ := h'; ⟨y, hy, hsub x y r⟩
      rw [if_pos h, if_pos h']; omega
    · rw [if_neg h']; split <;> omega
theorem cls_strict (R R' : S → S → Prop) (hsub : ∀ x y, R' x y → R x y)
    (Rs : ∀ x y, R x y → R y x) (Rt : ∀ x y z, R x y → R y z → R x z)
    (R's : ∀ x y, R' x y → R' y x) (R't : ∀ x y z, R' x y → R' y z → R' x z) (R'r : ∀ x, R' x x) :
    ∀ l : List S, (∃ x ∈ l, ∃ y ∈ l, R x y ∧ ¬ R' x y) → cls R l < cls R' l
  | [], ⟨_, hx, _⟩ => absurd hx (List.not_mem_nil _)
  | x :: xs, ⟨u, hu, v, hv, huv, hnuv⟩ => by
    have mono := cls_mono R R' hsub xs
    have head : ∀ y ∈ xs, R x y → ¬ R' x y → cls R (x :: xs) < cls R' (x :: xs) := by
      intro y hy hxy hnxy
      simp only [cls]
      rw [if_pos ⟨y, hy, hxy⟩]
      by_cases h' : ∃ z ∈ xs, R' x z
      · obtain ⟨z, hz, rz⟩ := h'
        rw [if_pos ⟨z, hz, rz⟩]
        have := cls_strict R R' hsub Rs Rt R's R't R'r xs
          ⟨z, hz, y, hy, Rt z x y (Rs x z (hsub x z rz)) hxy, fun hzy => hnxy (R't x z y rz hzy)⟩
        omega
      · rw [if_neg h']; omega
    rcases List.mem_cons.mp hu with rfl | hu' <;> rcases List.mem_cons.mp hv with rfl | hv'
    · exact absurd (R'r _) hnuv
    · exact head v hv' huv hnuv
    · exact head u hu' (Rs _ _ huv) (fun h => hnuv (R's _ _ h))
    · have := cls_strict R R' hsub Rs Rt R's R't R'r xs ⟨u, hu', v, hv', huv, hnuv⟩
      simp only [cls]
      by_cases h' : ∃ y ∈ xs, R' x y
      · have h : ∃ y ∈ xs, R x y := let ⟨y, hy, r⟩ := h'; ⟨y, hy, hsub x y r⟩
        rw [if_pos h, if_pos h']; omega
      · rw [if_neg h']; split <;> omega
theorem bounded_futures (l : List S) (hall : ∀ s, s ∈ l) (s t : S)
    (h : Eqk δ out (l.length - 1) s t) : ∀ m, Eqk δ out m s t := by
  have hl : 0 < l.length := List.length_pos_of_mem (hall s)
  have grow : (∀ j, j < l.length → ∃ x y, Eqk δ out j x y ∧ ¬ Eqk δ out (j + 1) x y) →
      ∀ j, j ≤ l.length → j + 1 ≤ cls (Eqk δ out j) l := by
    intro hs j
    induction j with
    | zero =>
      intro _
      cases l with
      | nil => simp at hl
      | cons x xs => exact cls_pos _ x xs
    | succ j ih =>
      intro hj
      obtain ⟨x, y, hxy, hn⟩ := hs j (by omega)
      have := cls_strict (Eqk δ out j) (Eqk δ out (j + 1)) (fun a b hab => hab.1)
        (eqk_symm δ out j) (eqk_trans δ out j) (eqk_symm δ out (j + 1)) (eqk_trans δ out (j + 1)) (eqk_refl δ out (j + 1))
        l ⟨x, hall x, y, hall y, hxy, hn⟩
      have := ih (by omega); omega
  have stab : ∃ j, j < l.length ∧ ∀ x y, Eqk δ out j x y → Eqk δ out (j + 1) x y := by
    apply Classical.byContradiction
    intro hno
    have hs : ∀ j, j < l.length → ∃ x y, Eqk δ out j x y ∧ ¬ Eqk δ out (j + 1) x y := by
      intro j hj
      apply Classical.byContradiction
      intro hne
      exact hno ⟨j, hj, fun x y hxy => Classical.byContradiction fun hn => hne ⟨x, y, hxy, hn⟩⟩
    have h1 := grow hs l.length (Nat.le_refl _)
    have h2 := cls_le_length (Eqk δ out l.length) l
    omega
  obtain ⟨j, hj, hk⟩ := stab
  have hjs : Eqk δ out j s t := eqk_mono_le δ out (l.length - 1 - j) j s t (by rw [show j + (l.length - 1 - j) = l.length - 1 by omega]; exact h)
  intro m
  by_cases hm : m ≤ j
  · exact eqk_mono_le δ out (j - m) m s t (by rw [show m + (j - m) = j by omega]; exact hjs)
  · have := eqk_stable δ out j hk (m - j) s t hjs
    rwa [show j + (m - j) = m by omega] at this
theorem bounded_futures_words (l : List S) (hall : ∀ s, s ∈ l) (s t : S)
    (h : ∀ w : List A, w.length ≤ l.length - 1 → out (runW δ s w) = out (runW δ t w)) :
    ∀ w : List A, out (runW δ s w) = out (runW δ t w) := by
  intro w
  have hk := bounded_futures δ out l hall s t ((eqk_words δ out _ s t).mpr h) w.length
  exact (eqk_words δ out _ s t).mp hk w (Nat.le_refl _)
end BoundedFutures

/-! ## 23. The Fredholm alternative over GF(2), and the transfer theorem's witness direction
    (two_histories/Synthesis.md: "A transfer from u to v must appear exactly when some binary vertex marking h satisfies
    Lh = 0 and hᵤ ≠ hᵥ."). Coordinates are listed by l without repeats; columns are any list of vectors. -/
section Fredholm
attribute [local instance] Classical.propDecidable
variable {I : Type} (l : List I)
def dot (h b : I → Bool) : Bool := xs l (fun i => h i && b i)
inductive InSpan : List (I → Bool) → (I → Bool) → Prop
  | nil (b : I → Bool) : (∀ i ∈ l, b i = false) → InSpan [] b
  | skip (c : I → Bool) (cs : List (I → Bool)) (b : I → Bool) : InSpan cs b → InSpan (c :: cs) b
  | take (c : I → Bool) (cs : List (I → Bool)) (b : I → Bool) : InSpan cs (fun i => xor (b i) (c i)) → InSpan (c :: cs) b
theorem xs_zero (f : I → Bool) : ∀ l : List I, (∀ i ∈ l, f i = false) → xs l f = false
  | [], _ => rfl
  | a :: l, h => by
    have e : xs (a :: l) f = xor (f a) (xs l f) := rfl
    rw [e, h a (List.mem_cons_self a l), xs_zero f l (fun i hi => h i (List.mem_cons_of_mem a hi))]; rfl
theorem dot_xor_right (h b c : I → Bool) : dot l h (fun i => xor (b i) (c i)) = xor (dot l h b) (dot l h c) := by
  unfold dot
  have : (fun i => h i && xor (b i) (c i)) = fun i => xor (h i && b i) (h i && c i) := by
    funext i; cases h i <;> cases b i <;> cases c i <;> rfl
  rw [this, xs_xor]
theorem dot_xor_left (h h' b : I → Bool) : dot l (fun i => xor (h i) (h' i)) b = xor (dot l h b) (dot l h' b) := by
  unfold dot
  have : (fun i => xor (h i) (h' i) && b i) = fun i => xor (h i && b i) (h' i && b i) := by
    funext i; cases h i <;> cases h' i <;> cases b i <;> rfl
  rw [this, xs_xor]
theorem dot_comm (h b : I → Bool) : dot l h b = dot l b h := by
  unfold dot; simp only [Bool.and_comm]
theorem dot_indicator [DecidableEq I] (hnd : l.Nodup) (i : I) (hi : i ∈ l) (b : I → Bool) :
    dot l (fun j => decide (j = i)) b = b i := by
  induction l with
  | nil => exact absurd hi (List.not_mem_nil i)
  | cons a l ih =>
    rw [List.nodup_cons] at hnd
    unfold dot at ih ⊢
    have e : xs (a :: l) (fun j => decide (j = i) && b j) = xor (decide (a = i) && b a) (xs l (fun j => decide (j = i) && b j)) := rfl
    rw [e]
    by_cases hai : a = i
    · subst hai
      rw [xs_zero _ l (fun j hj => by have : j ≠ a := fun e => hnd.1 (e ▸ hj); simp [this])]
      simp
    · have hil : i ∈ l := by
        cases List.mem_cons.mp hi with
        | inl h => exact absurd h.symm hai
        | inr h => exact h
      rw [ih hnd.2 hil]; simp [hai]
theorem fredholm_exclusive (h : I → Bool) : ∀ {cs : List (I → Bool)} {b : I → Bool}, InSpan l cs b →
    (∀ c ∈ cs, dot l h c = false) → dot l h b = false := by
  intro cs b hs
  induction hs with
  | nil b hb => intro _; exact xs_zero _ l (fun i hi => by rw [hb i hi]; cases h i <;> rfl)
  | skip c cs b _ ih => intro hp; exact ih (fun c' hc' => hp c' (List.mem_cons_of_mem c hc'))
  | take c cs b _ ih =>
    intro hp
    have h1 := ih (fun c' hc' => hp c' (List.mem_cons_of_mem c hc'))
    rw [dot_xor_right, hp c (List.mem_cons_self c cs)] at h1
    simpa using h1
theorem fredholm [DecidableEq I] (hnd : l.Nodup) : ∀ (cs : List (I → Bool)) (b : I → Bool),
    InSpan l cs b ∨ ∃ h : I → Bool, (∀ c ∈ cs, dot l h c = false) ∧ dot l h b = true := by
  intro cs
  induction cs with
  | nil =>
    intro b
    by_cases hb : ∀ i ∈ l, b i = false
    · exact Or.inl (InSpan.nil b hb)
    · right
      have : ∃ i ∈ l, b i = true := Classical.byContradiction fun hn =>
        hb (fun i hi => by cases hbi : b i; rfl; exact absurd ⟨i, hi, hbi⟩ hn)
      obtain ⟨i, hi, hbi⟩ := this
      exact ⟨fun j => decide (j = i), fun c hc => absurd hc (List.not_mem_nil c), by rw [dot_indicator l hnd i hi, hbi]⟩
  | cons c cs ih =>
    intro b
    rcases ih b with hs | ⟨h, hp, hb⟩
    · exact Or.inl (InSpan.skip c cs b hs)
    · by_cases hc : dot l h c = false
      · right; refine ⟨h, fun c' hc' => ?_, hb⟩
        rcases List.mem_cons.mp hc' with rfl | hc'' ; exact hc; exact hp c' hc''
      · have hc1 : dot l h c = true := by cases e : dot l h c; exact absurd e hc; rfl
        rcases ih (fun i => xor (b i) (c i)) with hs' | ⟨h', hp', hb'⟩
        · exact Or.inl (InSpan.take c cs b hs')
        · rw [dot_xor_right] at hb'
          by_cases hc' : dot l h' c = false
          · right; refine ⟨h', fun c' hc'' => ?_, ?_⟩
            · rcases List.mem_cons.mp hc'' with rfl | h3; exact hc'; exact hp' c' h3
            · rw [hc'] at hb'; simpa using hb'
          · have hc'1 : dot l h' c = true := by cases e : dot l h' c; exact absurd e hc'; rfl
            right; refine ⟨fun i => xor (h i) (h' i), fun c' hc'' => ?_, ?_⟩
            · rw [dot_xor_left]
              rcases List.mem_cons.mp hc'' with rfl | h3
              · rw [hc1, hc'1]; rfl
              · rw [hp c' h3, hp' c' h3]; rfl
            · rw [dot_xor_left, hb]; rw [hc'1] at hb'
              revert hb'; cases dot l h' b <;> simp
/-- The record's witness form. With the columns col w of L, the condition "h is orthogonal to every column" is Lᵀh = 0,
    which is Lh = 0 for the symmetric Laplacian. The pair boundary e_u + e_v is outside the image of L exactly when such
    an h has h u ≠ h v. No symmetry is needed for the proof. -/
theorem transfer_witness [DecidableEq I] (hnd : l.Nodup) (col : I → I → Bool) (u v : I) (hu : u ∈ l) (hv : v ∈ l) :
    ¬ InSpan l (l.map col) (fun i => xor (decide (i = u)) (decide (i = v))) ↔
    ∃ h : I → Bool, (∀ w ∈ l, dot l h (col w) = false) ∧ xor (h u) (h v) = true := by
  have pair : ∀ h : I → Bool, dot l h (fun i => xor (decide (i = u)) (decide (i = v))) = xor (h u) (h v) := by
    intro h
    rw [dot_comm, dot_xor_left, dot_indicator l hnd u hu, dot_indicator l hnd v hv]
  constructor
  · intro hn
    rcases fredholm l hnd (l.map col) _ with hs | ⟨h, hp, hb⟩
    · exact absurd hs hn
    · refine ⟨h, fun w hw => hp (col w) (List.mem_map_of_mem col hw), ?_⟩
      rw [← pair]; exact hb
  · intro ⟨h, hp, hh⟩ hs
    have := fredholm_exclusive l h hs (fun c hc => by
      obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hc; exact hp w hw)
    rw [pair, hh] at this; exact absurd this (by decide)
/-- The dictionary's `cancel` word (DICTIONARY.md row 23: even-weight subsets on which every record column cancels;
    "|S|=2 collisions, |S|=4 χ"), as the complete obstruction to XOR-only derivation: a target is an XOR of record
    columns, plus optionally the constant 1, exactly when it sums to 0 on every even set S that cancels all columns. -/
theorem cancel_complete [DecidableEq I] (hnd : l.Nodup) (cs : List (I → Bool)) (q : I → Bool) :
    InSpan l ((fun _ => true) :: cs) q ↔
    ∀ h : I → Bool, dot l h (fun _ => true) = false → (∀ c ∈ cs, dot l h c = false) → dot l h q = false := by
  constructor
  · intro hs h heven hcan
    exact fredholm_exclusive l h hs (fun c hc => by
      rcases List.mem_cons.mp hc with rfl | h2; exact heven; exact hcan c h2)
  · intro hall
    rcases fredholm l hnd ((fun _ => true) :: cs) q with hs | ⟨h, hp, hq⟩
    · exact hs
    · have := hall h (hp _ (List.mem_cons_self _ _)) (fun c hc => hp c (List.mem_cons_of_mem _ hc))
      rw [hq] at this; exact absurd this (by decide)
/-- A cancelling set of size two is exactly an ordinary collision: two cases with equal records. -/
theorem cancel_pair [DecidableEq I] (hnd : l.Nodup) (cs : List (I → Bool)) (i j : I) (hi : i ∈ l) (hj : j ∈ l) :
    (∀ c ∈ cs, dot l (fun x => xor (decide (x = i)) (decide (x = j))) c = false) ↔ ∀ c ∈ cs, c i = c j := by
  have e : ∀ c : I → Bool, dot l (fun x => xor (decide (x = i)) (decide (x = j))) c = xor (c i) (c j) := by
    intro c; rw [dot_xor_left, dot_indicator l hnd i hi, dot_indicator l hnd j hj]
  constructor
  · intro h c hc; have := h c hc; rw [e] at this; revert this; cases c i <;> cases c j <;> simp
  · intro h c hc; rw [e, h c hc]; cases c j <;> rfl
/-- b = L r puts b in the span of the columns of L: (L r)_i = Σ_w r_w · col_w(i). -/
theorem inspan_of_combination (col : I → I → Bool) (r : I → Bool) (b : I → Bool) :
    ∀ ws : List I, (∀ i ∈ l, b i = xs ws (fun w => r w && col w i)) → InSpan l (ws.map col) b
  | [], h => InSpan.nil b h
  | w :: ws, h => by
    by_cases hr : r w = true
    · apply InSpan.take
      apply inspan_of_combination col r _ ws
      intro i hi
      have e : xs (w :: ws) (fun w => r w && col w i) = xor (r w && col w i) (xs ws (fun w => r w && col w i)) := rfl
      rw [h i hi, e, hr]; cases col w i <;> cases xs ws (fun w => r w && col w i) <;> rfl
    · apply InSpan.skip
      apply inspan_of_combination col r _ ws
      intro i hi
      have e : xs (w :: ws) (fun w => r w && col w i) = xor (r w && col w i) (xs ws (fun w => r w && col w i)) := rfl
      rw [h i hi, e]; simp [hr]
/-- The GF(2) Laplacian of the complete graph on the sites listed by l: 1 off the diagonal, n − 1 mod 2 on it. -/
def completeCol [DecidableEq I] (w i : I) : Bool := if i = w then decide (l.length % 2 = 0) else true
/-- The Complete Graph Theorem (two_histories/Synthesis.md): "When n is odd, Jb = 0 for every even boundary. Therefore
    Lb = b, and the cut selected by the endpoints themselves hides the transfer." -/
theorem complete_graph_odd [DecidableEq I] (hnd : l.Nodup) (hodd : l.length % 2 = 1) (u v : I) (hu : u ∈ l) (hv : v ∈ l) :
    InSpan l (l.map (completeCol l)) (fun i => xor (decide (i = u)) (decide (i = v))) := by
  apply inspan_of_combination l (completeCol l) (fun w => xor (decide (w = u)) (decide (w = v)))
  intro i _
  have e := dot_xor_left l (fun w => decide (w = u)) (fun w => decide (w = v)) (fun w => completeCol l w i)
  unfold dot at e
  rw [show (fun w => xor (decide (w = u)) (decide (w = v)) && completeCol l w i) =
      (fun w => (xor (decide (w = u)) (decide (w = v)) && (fun w => completeCol l w i) w)) from rfl, e]
  have e1 := dot_indicator l hnd u hu (fun w => completeCol l w i)
  have e2 := dot_indicator l hnd v hv (fun w => completeCol l w i)
  unfold dot at e1 e2
  rw [e1, e2]
  unfold completeCol
  have hne : ¬ (l.length % 2 = 0) := by omega
  by_cases h1 : i = u <;> by_cases h2 : i = v <;> simp [h1, h2, hne]
/-- and "When n is even it reduces to J. With at least four vertices every endpoint pair must then change a closed
    return." Here: any third site w gives the marking h = e_u + e_w with L h = 0 and h u ≠ h v. -/
theorem complete_graph_even [DecidableEq I] (hnd : l.Nodup) (heven : l.length % 2 = 0) (u v w : I)
    (hu : u ∈ l) (hv : v ∈ l) (hw : w ∈ l) (huv : u ≠ v) (hwu : w ≠ u) (hwv : w ≠ v) :
    ¬ InSpan l (l.map (completeCol l)) (fun i => xor (decide (i = u)) (decide (i = v))) := by
  rw [transfer_witness l hnd (completeCol l) u v hu hv]
  refine ⟨fun i => xor (decide (i = u)) (decide (i = w)), fun x _ => ?_, ?_⟩
  · rw [dot_xor_left, dot_indicator l hnd u hu, dot_indicator l hnd w hw]
    unfold completeCol; simp [heven]
  · simp [huv, hwu, hwv, Ne.symm huv, Ne.symm hwv, Ne.symm hwu]
end Fredholm

/-! ## 24. The minimum repair's alphabet (spec/archive/F23-F24-rolled-back.md, F24: "the minimum supplementary alphabet
    size is" K = max_r |q(R⁻¹(r))|). Alphabet-free form, for any alphabet M: an extra label into M repairs the record
    exactly when, for every record value r, the answers attained in r's fibre inject into M. So the least alphabet is the
    largest number of distinct answers in one fibre, which is K. -/
theorem repair_alphabet {X Rv Z M : Type} (R : X → Rv) (q : X → Z) :
    (∃ w : X → M, ∀ x y, R x = R y → w x = w y → q x = q y) ↔
    (∀ r : Rv, ∃ f : {z : Z // ∃ x, R x = r ∧ q x = z} → M, ∀ a b, f a = f b → a = b) := by
  constructor
  · intro ⟨w, hw⟩ r
    refine ⟨fun a => w (Classical.choose a.2), fun a b hab => ?_⟩
    have ha := Classical.choose_spec a.2
    have hb := Classical.choose_spec b.2
    apply Subtype.ext
    rw [← ha.2, ← hb.2]
    exact hw _ _ (ha.1.trans hb.1.symm) hab
  · intro h
    have h' : ∀ r, Nonempty {f : {z : Z // ∃ x, R x = r ∧ q x = z} → M // ∀ a b, f a = f b → a = b} :=
      fun r => let ⟨f, hf⟩ := h r; ⟨⟨f, hf⟩⟩
    let F := fun r => Classical.choice (h' r)
    have move : ∀ (r r' : Rv) (e : r = r') (z : Z) (p : ∃ x, R x = r ∧ q x = z),
        (F r).1 ⟨z, p⟩ = (F r').1 ⟨z, e ▸ p⟩ := by
      intro r r' e; subst e; intros; rfl
    refine ⟨fun x => (F (R x)).1 ⟨q x, x, rfl, rfl⟩, fun x y hr hw => ?_⟩
    simp only at hw
    rw [move (R x) (R y) hr] at hw
    exact congrArg Subtype.val ((F (R y)).2 _ _ hw)

/-! ## 25. The Two Cliques Theorem (witness-composition/REPORT.md, line 89): with D(A,B) = 1, the two-anchor cross
    matrix ⟨A+i, B+j⟩ = 1 ⊕ D(A,j) ⊕ D(i,B) ⊕ D(i,j) is the identity exactly when each remaining name compares equally to
    the two anchors, and two distinct remaining names compare positively exactly when they answer A alike.
    For any table with zero diagonal; the Two Anchors duality ⟨a_i, b_j⟩ = δ_ij on inequality is a case. -/
theorem two_cliques {U : Type} (D : U → U → Bool) (A B : U) (hAB : D A B = true)
    (h0 : ∀ x, D x x = false) (rest : U → Prop) :
    (∀ i j, rest i → rest j → (xor (xor (D A B) (D A j)) (xor (D i B) (D i j)) = true ↔ i = j)) ↔
    ((∀ i, rest i → D A i = D i B) ∧ (∀ i j, rest i → rest j → i ≠ j → (D i j = true ↔ D A i = D A j))) := by
  rw [hAB]
  constructor
  · intro h
    have diag : ∀ i, rest i → D A i = D i B := by
      intro i hi
      have := (h i i hi hi).mpr rfl
      rw [h0] at this
      revert this; cases D A i <;> cases D i B <;> simp
    refine ⟨diag, fun i j hi hj hij => ?_⟩
    have := h i j hi hj
    rw [← diag i hi] at this
    have hf : xor (xor true (D A j)) (xor (D A i) (D i j)) = false := by
      cases e : xor (xor true (D A j)) (xor (D A i) (D i j)); rfl; exact absurd (this.mp e) hij
    revert hf; cases D A i <;> cases D A j <;> cases D i j <;> simp
  · intro ⟨diag, off⟩ i j hi hj
    rw [← diag i hi]
    by_cases hij : i = j
    · subst hij; rw [h0]; simp
    · simp only [hij, iff_false]
      have := off i j hi hj hij
      revert this; cases D A i <;> cases D A j <;> cases D i j <;> simp

/-! ## 26. The spec's profile space as a comparison space (joining rows 25 and 35). For a symmetric table D with zero
    diagonal on anchors listed by l without repeats, the profiles P s = Σ_a s_a D(a,·) form a separating comparison
    space. So by the symplectic basis, they correspond one-to-one to m bit-pairs: spec F4's "rank(D) is always even" and
    "their number is exactly 2^rank(D)", for every such D. -/
section ProfileSpace
attribute [local instance] Classical.propDecidable
variable {U : Type} (l : List U) (D : U → U → Bool)
def P (s : U → Bool) (x : U) : Bool := xs l (fun a => s a && D a x)
def PV := {v : U → Bool // ∃ s, v = P l D s}
noncomputable def coef (v : PV l D) : U → Bool := Classical.choose v.2
theorem coef_spec (v : PV l D) : v.1 = P l D (coef l D v) := Classical.choose_spec v.2
theorem and_xs (c : Bool) (f : U → Bool) : ∀ l : List U, (c && xs l f) = xs l (fun x => c && f x)
  | [] => by cases c <;> rfl
  | a :: l => by
    have e : ∀ g : U → Bool, xs (a :: l) g = xor (g a) (xs l g) := fun g => rfl
    rw [e, e, ← and_xs c f l]; cases c <;> simp
theorem xs_filter (t f : U → Bool) : ∀ l : List U, xs l (fun a => t a && f a) = xs (l.filter t) f
  | [] => rfl
  | a :: l => by
    have e : ∀ (m : List U) (g : U → Bool) (b : U), xs (b :: m) g = xor (g b) (xs m g) := fun _ _ _ => rfl
    cases ht : t a
    · rw [List.filter_cons_of_neg (by simp [ht]), e, ht, xs_filter t f l]; simp
    · rw [List.filter_cons_of_pos ht, e, e, ht, xs_filter t f l]; simp
theorem P_xor (s t : U → Bool) (x : U) : P l D (fun a => xor (s a) (t a)) x = xor (P l D s x) (P l D t x) := by
  unfold P
  rw [show (fun a => xor (s a) (t a) && D a x) = (fun a => xor (s a && D a x) (t a && D a x)) from by
    funext a; cases s a <;> cases t a <;> cases D a x <;> rfl, xs_xor]
theorem P_zero (x : U) : P l D (fun _ => false) x = false := by
  unfold P; exact xs_zero _ l (fun _ _ => rfl)
theorem swap_sym (hs : ∀ a b, D a b = D b a) (s t : U → Bool) :
    xs l (fun b => t b && P l D s b) = xs l (fun a => s a && P l D t a) := by
  unfold P
  simp only [and_xs]
  rw [xs_swap]
  congr 1; funext a; congr 1; funext b
  rw [hs b a]; cases s a <;> cases t b <;> rfl
noncomputable def Bform (u v : PV l D) : Bool := xs l (fun b => coef l D v b && u.1 b)
theorem Bform_rep (hs : ∀ a b, D a b = D b a) (u v : PV l D) (s : U → Bool) (hu : u.1 = P l D s) :
    Bform l D u v = xs l (fun a => s a && v.1 a) := by
  unfold Bform
  rw [hu, swap_sym l D hs s (coef l D v), ← coef_spec]
noncomputable def profileComparison (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false) : Comparison (PV l D) where
  add u v := ⟨fun x => xor (u.1 x) (v.1 x), ⟨fun a => xor (coef l D u a) (coef l D v a), by
    funext x; rw [P_xor, ← coef_spec, ← coef_spec]⟩⟩
  zero := ⟨fun _ => false, ⟨fun _ => false, by funext x; rw [P_zero]⟩⟩
  add_comm u v := Subtype.ext (funext fun x => Bool.xor_comm _ _)
  add_assoc u v w := Subtype.ext (funext fun x => Bool.xor_assoc _ _ _)
  add_zero u := Subtype.ext (funext fun x => Bool.xor_false _)
  add_self u := Subtype.ext (funext fun x => Bool.xor_self _)
  B := Bform l D
  B_add_left u v w := by
    unfold Bform
    rw [show (fun b => coef l D w b && xor (u.1 b) (v.1 b)) =
      (fun b => xor (coef l D w b && u.1 b) (coef l D w b && v.1 b)) from by
        funext b; cases coef l D w b <;> cases u.1 b <;> cases v.1 b <;> rfl, xs_xor]
  B_symm u v := by
    rw [Bform_rep l D hs u v (coef l D u) (coef_spec l D u)]; rfl
  B_self u := by
    rw [Bform_rep l D hs u u (coef l D u) (coef_spec l D u), xs_filter, coef_spec l D u]
    unfold P
    rw [show (fun a => xs l (fun b => coef l D u b && D b a)) = (fun a => xs (l.filter (coef l D u)) (fun b => D b a)) from by
      funext a; exact xs_filter _ _ l]
    have := Bd_alternating D hs h0 (l.filter (coef l D u))
    unfold Bd at this
    rw [← this]; congr 1; funext a; congr 1; funext b; exact hs b a
theorem profile_separating [DecidableEq U] (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false)
    (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (v : PV l D)
    (h : ∀ w, (profileComparison l D hs h0).B w v = false) : v = (profileComparison l D hs h0).zero := by
  apply Subtype.ext; funext x
  let w : PV l D := ⟨P l D (fun a => decide (a = x)), ⟨_, rfl⟩⟩
  have hw := h w
  show v.1 x = false
  rw [← hw]
  show v.1 x = Bform l D w v
  rw [Bform_rep l D hs w v (fun a => decide (a = x)) rfl]
  exact (dot_indicator l hnd x (hall x) v.1).symm
theorem profile_sumList_val (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false) (y : U) :
    ∀ L : List (PV l D), ((profileComparison l D hs h0).sumList L).1 y = L.foldr (fun g acc => xor (g.1 y) acc) false
  | [] => rfl
  | g :: L => by
    show xor (g.1 y) (((profileComparison l D hs h0).sumList L).1 y) = _
    rw [profile_sumList_val hs h0 y L]; rfl
theorem foldr_map_xs {W : Type} (f : U → W) (r : W → Bool) : ∀ M : List U,
    (M.map f).foldr (fun g acc => xor (r g) acc) false = xs M (fun x => r (f x))
  | [] => rfl
  | a :: M => by simp only [List.map, List.foldr]; rw [foldr_map_xs f r M]; rfl
/-- spec F4/F7 for the profile space itself: for every symmetric D with zero diagonal on finitely many anchors, the
    profiles correspond one-to-one to lists of m bit-pairs, for some m. So rank(D) = 2m is even and there are 2^(2m)
    distinct profiles (queries). -/
theorem profile_even_rank [DecidableEq U] (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false)
    (hnd : l.Nodup) (hall : ∀ x, x ∈ l) :
    ∃ (m : Nat) (ps : List (PV l D × PV l D)), ps.length = m ∧ (profileComparison l D hs h0).Ortho ps ∧
      (∀ v : PV l D, ∃ cs : List (Bool × Bool), cs.length = m ∧ v = (profileComparison l D hs h0).sumPairs ps cs) ∧
      (∀ cs cs' : List (Bool × Bool), cs.length = m → cs'.length = m →
        (profileComparison l D hs h0).sumPairs ps cs = (profileComparison l D hs h0).sumPairs ps cs' → cs = cs') := by
  let C := profileComparison l D hs h0
  let single : U → PV l D := fun x => ⟨P l D (fun a => decide (a = x)), ⟨_, rfl⟩⟩
  have hsingle : ∀ x y, (single x).1 y = D x y := fun x y =>
    dot_indicator l hnd x (hall x) (fun a => D a y)
  obtain ⟨m, ps, hm, ho, _, hsp, huniq⟩ := Comparison.even_rank C (fun _ => True) (l.map single) trivial
    (fun _ _ _ _ => trivial) (fun _ _ => trivial)
    (fun v _ => ⟨(l.filter (coef l D v)).map single, fun x hx => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
        exact List.mem_map.mpr ⟨y, (List.mem_filter.mp hy).1, rfl⟩, by
        apply Subtype.ext; funext y
        rw [profile_sumList_val l D hs h0 y, foldr_map_xs single (fun g => g.1 y)]
        have key : ∀ a, P l D (fun a_1 => decide (a_1 = a)) y = D a y := fun a => hsingle a y
        simp only [key]
        rw [← xs_filter, coef_spec l D v]; rfl⟩)
    (fun w _ hw => profile_separating l D hs h0 hnd hall w (fun s => hw s trivial))
  exact ⟨m, ps, hm, ho, fun v => hsp v trivial, huniq⟩
/-- The row of a single name x, as an element of the profile space. -/
def single [DecidableEq U] (x : U) : PV l D := ⟨P l D (fun a => decide (a = x)), ⟨_, rfl⟩⟩
theorem single_val [DecidableEq U] (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (x y : U) : (single l D x).1 y = D x y :=
  dot_indicator l hnd x (hall x) (fun a => D a y)
/-- Comparing two single names gives back the otherness table: B(x, y) = D(x, y). -/
theorem single_pairing [DecidableEq U] (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false)
    (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (x y : U) :
    (profileComparison l D hs h0).B (single l D x) (single l D y) = D x y := by
  show Bform l D (single l D x) (single l D y) = D x y
  rw [Bform_rep l D hs (single l D x) (single l D y) (fun a => decide (a = x)) rfl]
  rw [show (fun a => decide (a = x) && (single l D y).1 a) = (fun a => decide (a = x) && D y a) from by
    funext a; rw [single_val l D hnd hall]]
  rw [show xs l (fun a => decide (a = x) && D y a) = dot l (fun a => decide (a = x)) (fun a => D y a) from rfl,
    dot_indicator l hnd x (hall x), hs]
theorem profile_span [DecidableEq U] (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false)
    (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (v : PV l D) :
    ∃ L : List (PV l D), (∀ g ∈ L, g ∈ l.map (single l D)) ∧ v = (profileComparison l D hs h0).sumList L := by
  refine ⟨(l.filter (coef l D v)).map (single l D), fun g hg => ?_, ?_⟩
  · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hg
    exact List.mem_map.mpr ⟨y, (List.mem_filter.mp hy).1, rfl⟩
  · apply Subtype.ext; funext y
    rw [profile_sumList_val l D hs h0 y, foldr_map_xs (single l D) (fun g => g.1 y)]
    simp only [single_val l D hnd hall]
    rw [← xs_filter, coef_spec l D v]; rfl
/-- The Four-Name Theorem on raw names, as the source states it (witness-composition/REPORT.md, line 23): for an
    otherness table D (symmetric, zero diagonal) on finitely many names and D(d,p) = 1, an extra independent pair silent
    to d and p exists in the comparison space exactly when two names x, y give D(x,y) ⊕ D(x,d)D(p,y) ⊕ D(x,p)D(d,y) = 1.
    The comparison space is built from D (row 37), not supplied. -/
theorem four_name_raw [DecidableEq U] (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false)
    (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (d p : U) (hdp : D d p = true) :
    (∃ a b : PV l D, (profileComparison l D hs h0).B (single l D d) a = false ∧
      (profileComparison l D hs h0).B (single l D p) a = false ∧
      (profileComparison l D hs h0).B (single l D d) b = false ∧
      (profileComparison l D hs h0).B (single l D p) b = false ∧ (profileComparison l D hs h0).B a b = true) ↔
    ∃ x y : U, xor (D x y) (xor (D x d && D p y) (D x p && D d y)) = true := by
  have sp := single_pairing l D hs h0 hnd hall
  rw [Comparison.four_name_theorem (profileComparison l D hs h0) (single l D d) (single l D p) (by rw [sp]; exact hdp)
    (l.map (single l D)) (profile_span l D hs h0 hnd hall)]
  constructor
  · intro ⟨g, hg, g', hg', h⟩
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp hg
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hg'
    exact ⟨x, y, by rw [sp, sp, sp, sp, sp] at h; exact h⟩
  · intro ⟨x, y, h⟩
    exact ⟨single l D x, List.mem_map.mpr ⟨x, hall x, rfl⟩, single l D y, List.mem_map.mpr ⟨y, hall y, rfl⟩,
      by rw [sp, sp, sp, sp, sp]; exact h⟩
/-- and the Transport Dichotomy (row 36) on the comparison space of any otherness table. -/
theorem transport_dichotomy_raw [DecidableEq U] {Y : Type} (hs : ∀ a b, D a b = D b a) (h0 : ∀ a, D a a = false)
    (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (g : PV l D → Y)
    (cont : ∀ a x y, x ≠ (profileComparison l D hs h0).zero → y ≠ (profileComparison l D hs h0).zero →
      g x = g y → g ((profileComparison l D hs h0).T a x) = g ((profileComparison l D hs h0).T a y)) :
    (∀ x y, x ≠ (profileComparison l D hs h0).zero → y ≠ (profileComparison l D hs h0).zero → g x = g y) ∨
    (∀ x y, x ≠ (profileComparison l D hs h0).zero → y ≠ (profileComparison l D hs h0).zero → g x = g y → x = y) :=
  Comparison.transport_dichotomy (profileComparison l D hs h0)
    (fun v hv => profile_separating l D hs h0 hnd hall v hv) g cont
end ProfileSpace

/-! ## 27. The Coupled Margin Theorem (relationship-quotient/obelisk-lcs-reduction/eight-rows/Partial.md, line 21):
    "Bx=d is solvable exactly when the sum of d over every connected component is zero." There it is checked "for all
    simple graphs on at most five vertices"; here for every finite graph, by the Fredholm theorem of section 23. -/
section CoupledMargin
attribute [local instance] Classical.propDecidable
variable {I : Type} [DecidableEq I] (l : List I) (es : List (I × I))
def edgeCol (e : I × I) : I → Bool := fun i => xor (decide (i = e.1)) (decide (i = e.2))
def eadj (u v : I) : Prop := (u, v) ∈ es ∨ (v, u) ∈ es
theorem dot_edgeCol (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (h : I → Bool) (e : I × I) :
    dot l h (edgeCol e) = xor (h e.1) (h e.2) := by
  unfold edgeCol; rw [dot_comm, dot_xor_left, dot_indicator l hnd _ (hall _), dot_indicator l hnd _ (hall _)]
/-- First form: Bx = d is solvable exactly when d has even sum on every set h that no edge leaves. -/
theorem margin_fredholm (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (d : I → Bool) :
    InSpan l (es.map edgeCol) d ↔ ∀ h : I → Bool, (∀ e ∈ es, h e.1 = h e.2) → dot l h d = false := by
  constructor
  · intro hs h hc
    exact fredholm_exclusive l h hs (fun c hc' => by
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp hc'
      rw [dot_edgeCol l hnd hall, hc e he]; cases h e.2 <;> rfl)
  · intro hall' 
    rcases fredholm l hnd (es.map edgeCol) d with hs | ⟨h, hp, hd⟩
    · exact hs
    · have := hall' h (fun e he => by
        have := hp (edgeCol e) (List.mem_map_of_mem edgeCol he)
        rw [dot_edgeCol l hnd hall] at this
        revert this; cases h e.1 <;> cases h e.2 <;> simp)
      rw [hd] at this; exact absurd this (by decide)
omit [DecidableEq I] in
theorem walk_const (h : I → Bool) (hc : ∀ e ∈ es, h e.1 = h e.2) :
    ∀ {u v : I}, Walk (eadj es) u v → h u = h v
  | _, _, .nil _ => rfl
  | _, _, .cons hadj p => by
    rcases hadj with he | he
    · exact (hc _ he).trans (walk_const h hc p)
    · exact (hc _ he).symm.trans (walk_const h hc p)
theorem filter_length_lt_of_sub (g g' : I → Bool) (hsub : ∀ x, g' x = true → g x = true) (v0 : I)
    (hg : g v0 = true) (hg' : g' v0 = false) : ∀ m : List I, v0 ∈ m → (m.filter g').length < (m.filter g).length
  | [], h => absurd h (List.not_mem_nil _)
  | a :: m, h => by
    have le : ∀ k : List I, (k.filter g').length ≤ (k.filter g).length := by
      intro k; induction k with
      | nil => exact Nat.le_refl _
      | cons b k ih =>
        cases hb' : g' b
        · rw [List.filter_cons_of_neg (by simp [hb'])]
          cases hb : g b
          · rw [List.filter_cons_of_neg (by simp [hb])]; exact ih
          · rw [List.filter_cons_of_pos hb]; simp only [List.length_cons]; exact Nat.le_succ_of_le ih
        · rw [List.filter_cons_of_pos hb', List.filter_cons_of_pos (hsub b hb')]
          simp only [List.length_cons]; exact Nat.succ_le_succ ih
    by_cases ha : a = v0
    · subst ha
      rw [List.filter_cons_of_neg (by simp [hg']), List.filter_cons_of_pos hg]
      simp only [List.length_cons]; exact Nat.lt_succ_of_le (le m)
    · have hm : v0 ∈ m := by
        cases List.mem_cons.mp h with
        | inl e => exact absurd e.symm ha
        | inr e => exact e
      have ih := filter_length_lt_of_sub g g' hsub v0 hg hg' m hm
      cases ha' : g' a
      · rw [List.filter_cons_of_neg (by simp [ha'])]
        cases hga : g a
        · rw [List.filter_cons_of_neg (by simp [hga])]; exact ih
        · rw [List.filter_cons_of_pos hga]; simp only [List.length_cons]; exact Nat.lt_succ_of_lt ih
      · rw [List.filter_cons_of_pos ha', List.filter_cons_of_pos (hsub a ha')]
        simp only [List.length_cons]; exact Nat.succ_lt_succ ih
/-- The Coupled Margin Theorem: Bx = d is solvable exactly when d sums to 0 on every connected component
    (the vertices reachable from each v₀). -/
theorem coupled_margin (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (d : I → Bool) :
    InSpan l (es.map edgeCol) d ↔
    ∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d = false := by
  rw [margin_fredholm l es hnd hall d]
  have comp_const : ∀ v0, ∀ e ∈ es, decide (Nonempty (Walk (eadj es) v0 e.1)) = decide (Nonempty (Walk (eadj es) v0 e.2)) := by
    intro v0 e he
    apply decide_eq_decide.mpr
    constructor
    · intro ⟨p⟩; exact ⟨p.append (Walk.cons (Or.inl he) (Walk.nil _))⟩
    · intro ⟨p⟩; exact ⟨p.append (Walk.cons (Or.inr he) (Walk.nil _))⟩
  constructor
  · intro h v0; exact h _ (comp_const v0)
  · intro hcomp
    -- induction on the number of listed vertices where h is true
    have key : ∀ n (h : I → Bool), (l.filter h).length ≤ n → (∀ e ∈ es, h e.1 = h e.2) → dot l h d = false := by
      intro n
      induction n with
      | zero =>
        intro h hn hc
        have hz : ∀ i ∈ l, h i = false := fun i hi => by
          cases hh : h i
          · rfl
          · have : i ∈ l.filter h := List.mem_filter.mpr ⟨hi, hh⟩
            have := List.length_pos_of_mem this; omega
        unfold dot; exact xs_zero _ l (fun i hi => by rw [hz i hi]; rfl)
      | succ n ih =>
        intro h hn hc
        by_cases hex : ∃ v0, h v0 = true
        · obtain ⟨v0, hv0⟩ := hex
          let c : I → Bool := fun v => decide (Nonempty (Walk (eadj es) v0 v))
          have hcsub : ∀ v, c v = true → h v = true := fun v hv => by
            have ⟨p⟩ : Nonempty (Walk (eadj es) v0 v) := of_decide_eq_true hv
            rw [← walk_const es h hc p]; exact hv0
          let h' : I → Bool := fun v => xor (h v) (c v)
          have hc' : ∀ e ∈ es, h' e.1 = h' e.2 := fun e he => by
            show xor (h e.1) (c e.1) = xor (h e.2) (c e.2)
            rw [hc e he]; show xor (h e.2) (decide _) = xor (h e.2) (decide _); rw [comp_const v0 e he]
          have hsub : ∀ v, h' v = true → h v = true := fun v hv => by
            show h v = true
            cases hcv : c v
            · simp only [h', hcv, Bool.xor_false] at hv; exact hv
            · exact hcsub v hcv
          have hcv0 : c v0 = true := decide_eq_true ⟨Walk.nil v0⟩
          have hlt := filter_length_lt_of_sub h h' hsub v0 hv0 (by simp only [h', hv0, hcv0]; rfl) l (hall v0)
          have e1 := ih h' (by omega) hc'
          have split : dot l h d = xor (dot l h' d) (dot l c d) := by
            rw [← dot_xor_left]; congr 1; funext v; simp only [h']; cases h v <;> cases c v <;> rfl
          rw [split, e1, hcomp v0]; rfl
        · have hz : ∀ v, h v = false := fun v => by
            cases hh : h v; rfl; exact absurd ⟨v, hh⟩ hex
          unfold dot; exact xs_zero _ l (fun i _ => by rw [hz i]; rfl)
    exact fun h hc => key _ h (Nat.le_refl _) hc
end CoupledMargin

/-! ## 28. The Conflicting Changes Theorem (3-studies/otherness/minimality-from-otherness/README.md, line 43): "A compatible
    instrument exists **if and only if** no joined histories have opposing observed bits for the same ordered next pair."
    Histories are lists of questions, latest first; asking i after u gives i :: u. The change bit after u, asking i then
    j, is R u i XOR R (i :: u) j. Joined is the equivalence closure of the proposed equalities, also appending the same
    question on both sides. -/
section ConflictingChanges
attribute [local instance] Classical.propDecidable
variable {Qn : Type} (prop : List Qn → List Qn → Prop) (obs : List Qn → Qn → Qn → Option Bool)
inductive Joined : List Qn → List Qn → Prop
  | base {u v : List Qn} : prop u v → Joined u v
  | app {u v : List Qn} (i : Qn) : Joined u v → Joined (i :: u) (i :: v)
  | refl (u : List Qn) : Joined u u
  | symm {u v : List Qn} : Joined u v → Joined v u
  | trans {u v w : List Qn} : Joined u v → Joined v w → Joined u w
def Compatible (R : List Qn → Qn → Bool) : Prop :=
  (∀ u i j b, obs u i j = some b → xor (R u i) (R (i :: u) j) = b) ∧
  (∀ u v, Joined prop u v → ∀ i j, xor (R u i) (R (i :: u) j) = xor (R v i) (R (i :: v) j))
noncomputable def classBit (u : List Qn) (i j : Qn) : Bool :=
  if h : ∃ wb : List Qn × Bool, Joined prop u wb.1 ∧ obs wb.1 i j = some wb.2 then (Classical.choose h).2 else false
noncomputable def answers (prop : List Qn → List Qn → Prop) (obs : List Qn → Qn → Qn → Option Bool) : List Qn → Qn → Bool
  | [], _ => false
  | i :: u, j => xor (answers prop obs u i) (classBit prop obs u i j)
theorem conflicting_changes :
    (∃ R, Compatible prop obs R) ↔
    (∀ u v, Joined prop u v → ∀ i j b b', obs u i j = some b → obs v i j = some b' → b = b') := by
  constructor
  · intro ⟨R, hobs, hj⟩ u v huv i j b b' hb hb'
    rw [← hobs u i j b hb, ← hobs v i j b' hb', hj u v huv i j]
  · intro hno
    have val : ∀ u w b i j, Joined prop u w → obs w i j = some b → classBit prop obs u i j = b := by
      intro u w b i j huw hw
      have h : ∃ wb : List Qn × Bool, Joined prop u wb.1 ∧ obs wb.1 i j = some wb.2 := ⟨(w, b), huw, hw⟩
      unfold classBit; rw [dif_pos h]
      have hs := Classical.choose_spec h
      exact hno _ _ (Joined.trans (Joined.symm hs.1) huw) i j _ _ hs.2 hw
    have cls : ∀ u v i j, Joined prop u v → classBit prop obs u i j = classBit prop obs v i j := by
      intro u v i j huv
      by_cases h : ∃ wb : List Qn × Bool, Joined prop u wb.1 ∧ obs wb.1 i j = some wb.2
      · obtain ⟨⟨w, b⟩, huw, hw⟩ := h
        rw [val u w b i j huw hw, val v w b i j (Joined.trans (Joined.symm huv) huw) hw]
      · have h' : ¬ ∃ wb : List Qn × Bool, Joined prop v wb.1 ∧ obs wb.1 i j = some wb.2 :=
          fun ⟨wb, hv, hw⟩ => h ⟨wb, Joined.trans huv hv, hw⟩
        unfold classBit; rw [dif_neg h, dif_neg h']
    have change : ∀ u i j, xor (answers prop obs u i) (answers prop obs (i :: u) j) = classBit prop obs u i j := by
      intro u i j
      show xor (answers prop obs u i) (xor (answers prop obs u i) (classBit prop obs u i j)) = _
      cases answers prop obs u i <;> simp
    refine ⟨answers prop obs, fun u i j b hb => ?_, fun u v huv i j => ?_⟩
    · rw [change]; exact val u u b i j (Joined.refl u) hb
    · rw [change, change]; exact cls u v i j huv
/-- An instrument R fits the evidence, and gives u and v the same future: equal change bits after every continuation
    w (histories are latest first, so w after u is w ++ u). -/
def Fits (R : List Qn → Qn → Bool) : Prop := ∀ u i j b, obs u i j = some b → xor (R u i) (R (i :: u) j) = b
def SameFut (R : List Qn → Qn → Bool) (u v : List Qn) : Prop :=
  ∀ w i j, xor (R (w ++ u) i) (R (i :: (w ++ u)) j) = xor (R (w ++ v) i) (R (i :: (w ++ v)) j)
/-- possibly equal: some fitting instrument gives the same future. D, "every instrument fitting the evidence gives u and
    v different futures", is its complement. -/
def PossEq (u v : List Qn) : Prop := ∃ R, Fits obs R ∧ SameFut R u v
/-- The Cotransitivity Theorem (same README, line 19): "For any consistent set of change observations, a single
    instrument can realize every individually possible future merger exactly when D(u,w) implies D(u,v) or D(v,w)". -/
theorem cotransitivity (consistent : ∃ R, Fits obs R) :
    (∃ R, Fits obs R ∧ ∀ u v, PossEq obs u v → SameFut R u v) ↔
    (∀ u v w, ¬ PossEq obs u w → ¬ PossEq obs u v ∨ ¬ PossEq obs v w) := by
  have sf_trans : ∀ (R : List Qn → Qn → Bool) (u v w : List Qn), SameFut R u v → SameFut R v w → SameFut R u w :=
    fun R u v w h1 h2 x i j => (h1 x i j).trans (h2 x i j)
  constructor
  · intro ⟨R0, hfit, hall⟩ u v w hnot
    apply Classical.byContradiction
    intro hboth
    have huv : PossEq obs u v := Classical.byContradiction fun h => hboth (Or.inl h)
    have hvw : PossEq obs v w := Classical.byContradiction fun h => hboth (Or.inr h)
    exact hnot ⟨R0, hfit, sf_trans R0 u v w (hall u v huv) (hall v w hvw)⟩
  · intro hcot
    have ptrans : ∀ u v w, PossEq obs u v → PossEq obs v w → PossEq obs u w := fun u v w h1 h2 =>
      Classical.byContradiction fun hn => (hcot u v w hn).elim (fun h => h h1) (fun h => h h2)
    obtain ⟨R1, hR1⟩ := consistent
    have prefl : ∀ u, PossEq obs u u := fun u => ⟨R1, hR1, fun _ _ _ => rfl⟩
    have psymm : ∀ u v, PossEq obs u v → PossEq obs v u := fun u v ⟨R, hf, hs⟩ => ⟨R, hf, fun w i j => (hs w i j).symm⟩
    have papp : ∀ u v i, PossEq obs u v → PossEq obs (i :: u) (i :: v) := fun u v i ⟨R, hf, hs⟩ =>
      ⟨R, hf, fun w a b => by
        have := hs (w ++ [i]) a b
        simp only [List.append_assoc, List.singleton_append] at this
        exact this⟩
    have joined_poss : ∀ u v, Joined (PossEq obs) u v → PossEq obs u v := by
      intro u v h
      induction h with
      | base hp => exact hp
      | app i _ ih => exact papp _ _ i ih
      | refl u => exact prefl u
      | symm _ ih => exact psymm _ _ ih
      | trans _ _ ih1 ih2 => exact ptrans _ _ _ ih1 ih2
    obtain ⟨R, hobs, hj⟩ := (conflicting_changes (PossEq obs) obs).mpr (by
      intro u v huv i j b b' hb hb'
      obtain ⟨R, hf, hs⟩ := joined_poss u v huv
      have := hs [] i j
      simp only [List.nil_append] at this
      rw [← hf u i j b hb, ← hf v i j b' hb', this])
    refine ⟨R, hobs, fun u v huv w i j => hj (w ++ u) (w ++ v) ?_ i j⟩
    induction w with
    | nil => exact Joined.base huv
    | cons a w ih => exact Joined.app a ih
end ConflictingChanges

/-! ## 29. The Reversible Capacity Theorem, lower bound (3-studies/exchange-and-witnesses/transport-cost/README.md,
    "The Reversible Capacity Theorem"), and the Repeated Erasure Theorem. A machine has internal states Q, a readout ρ,
    one clean preparation per visible state, and one injective map per command. It must give the correct visible result
    for every word of length at most T from every clean preparation. Then it has at least Σ_y c_T(y) states, with
    c₀(y) = 1 and c_{t+1}(y) = max(1, max over commands f of Σ_{x : f(x) = y} c_t(x)). -/
section Capacity
attribute [local instance] Classical.propDecidable
/-- a nodup list of elements of lQ is no longer than lQ (pigeonhole). -/
theorem nodup_length_le {Q : Type} : ∀ (L lQ : List Q), L.Nodup → (∀ q ∈ L, q ∈ lQ) → L.length ≤ lQ.length
  | [], _, _, _ => Nat.zero_le _
  | a :: L, lQ, hn, hs => by
    rw [List.nodup_cons] at hn
    have ha : a ∈ lQ := hs a (List.mem_cons_self a L)
    have hsub : ∀ q ∈ L, q ∈ lQ.erase a := fun q hq => by
      have hne : q ≠ a := fun e => hn.1 (e ▸ hq)
      exact (List.mem_erase_of_ne hne).mpr (hs q (List.mem_cons_of_mem a hq))
    have := nodup_length_le L (lQ.erase a) hn.2 hsub
    rw [List.length_erase_of_mem ha] at this
    have hpos : 0 < lQ.length := List.length_pos_of_mem ha
    simp only [List.length_cons]; omega
theorem nodup_append_of {Q : Type} : ∀ (l1 l2 : List Q), l1.Nodup → l2.Nodup → (∀ q ∈ l1, q ∉ l2) → (l1 ++ l2).Nodup
  | [], _, _, h2, _ => h2
  | a :: l1, l2, h1, h2, hd => by
    rw [List.nodup_cons] at h1
    show (a :: (l1 ++ l2)).Nodup
    rw [List.nodup_cons]
    refine ⟨fun h => ?_, nodup_append_of l1 l2 h1.2 h2 (fun q hq => hd q (List.mem_cons_of_mem a hq))⟩
    rcases List.mem_append.mp h with h | h
    · exact h1.1 h
    · exact hd a (List.mem_cons_self a l1) h
def catMap {I Q : Type} (g : I → List Q) : List I → List Q
  | [] => []
  | x :: l => g x ++ catMap g l
theorem mem_catMap {I Q : Type} (g : I → List Q) (q : Q) : ∀ l : List I, q ∈ catMap g l ↔ ∃ x ∈ l, q ∈ g x
  | [] => by simp [catMap]
  | x :: l => by
    simp only [catMap, List.mem_append, mem_catMap g q l, List.mem_cons]
    constructor
    · rintro (h | ⟨y, hy, hq⟩); exact ⟨x, Or.inl rfl, h⟩; exact ⟨y, Or.inr hy, hq⟩
    · rintro ⟨y, rfl | hy, hq⟩; exact Or.inl hq; exact Or.inr ⟨y, hy, hq⟩
theorem length_catMap {I Q : Type} (g : I → List Q) : ∀ l : List I, (catMap g l).length = (l.map (fun x => (g x).length)).sum
  | [] => rfl
  | x :: l => by simp only [catMap, List.length_append, length_catMap g l, List.map, List.sum_cons]
theorem nodup_catMap {I Q : Type} (g : I → List Q) : ∀ l : List I, l.Nodup → (∀ x ∈ l, (g x).Nodup) →
    (∀ x ∈ l, ∀ y ∈ l, x ≠ y → ∀ q ∈ g x, q ∉ g y) → (catMap g l).Nodup
  | [], _, _, _ => List.nodup_nil
  | x :: l, hn, hg, hd => by
    rw [List.nodup_cons] at hn
    simp only [catMap]
    refine nodup_append_of _ _ (hg x (List.mem_cons_self x l)) (nodup_catMap g l hn.2 (fun y hy => hg y (List.mem_cons_of_mem x hy))
      (fun a ha b hb hab => hd a (List.mem_cons_of_mem x ha) b (List.mem_cons_of_mem x hb) hab)) ?_
    intro q hq hq'
    obtain ⟨y, hy, hqy⟩ := (mem_catMap g q l).mp hq'
    have hxy : x ≠ y := fun e => hn.1 (e ▸ hy)
    exact hd x (List.mem_cons_self x l) y (List.mem_cons_of_mem x hy) hxy q hq hqy
theorem sum_le_sum {I : Type} (a b : I → Nat) (h : ∀ x, a x ≤ b x) : ∀ l : List I, (l.map a).sum ≤ (l.map b).sum
  | [] => Nat.le_refl _
  | x :: l => by simp only [List.map, List.sum_cons]; exact Nat.add_le_add (h x) (sum_le_sum a b h l)
variable {X A Q : Type} (lX : List X) (lA : List A) (f : A → X → X)
/-- Σ over the predecessors of y under command a of the counts c. -/
noncomputable def predSum (c : X → Nat) (a : A) (y : X) : Nat := ((lX.filter (fun x => decide (f a x = y))).map c).sum
noncomputable def cap : Nat → X → Nat
  | 0, _ => 1
  | t + 1, y => max 1 (lA.foldr (fun a m => max (predSum lX f (cap t) a y) m) 0)
variable (ρ : Q → X) (prep : X → Q) (π : A → Q → Q)
def runQ (w : List A) (q : Q) : Q := w.foldl (fun q a => π a q) q
def runX (w : List A) (x : X) : X := w.foldl (fun x a => f a x) x
def Reach (t : Nat) (q : Q) : Prop := ∃ (w : List A) (x : X), w.length ≤ t ∧ runQ π w (prep x) = q
theorem reach_mono (t : Nat) (q : Q) (h : Reach prep π t q) : Reach prep π (t + 1) q :=
  let ⟨w, x, hw, hq⟩ := h; ⟨w, x, Nat.le_succ_of_le hw, hq⟩
theorem reach_step (T t : Nat) (ht : t < T)
    (correct : ∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x)
    (q : Q) (hq : Reach prep π t q) (a : A) :
    Reach prep π (t + 1) (π a q) ∧ ρ (π a q) = f a (ρ q) := by
  obtain ⟨w, x, hw, rfl⟩ := hq
  have e1 : runQ π (w ++ [a]) (prep x) = π a (runQ π w (prep x)) := by unfold runQ; rw [List.foldl_append]; rfl
  refine ⟨⟨w ++ [a], x, by simp; omega, e1⟩, ?_⟩
  rw [← e1, correct (w ++ [a]) x (by simp; omega), correct w x (by omega)]
  unfold runX; rw [List.foldl_append]; rfl
theorem nodup_single {Q : Type} (q : Q) : [q].Nodup := List.nodup_cons.mpr ⟨List.not_mem_nil q, List.nodup_nil⟩
theorem nodup_map_inj {Q : Type} (g : Q → Q) (hg : ∀ q q', g q = g q' → q = q') : ∀ l : List Q, l.Nodup → (l.map g).Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => by
    rw [List.nodup_cons] at h
    show (g a :: l.map g).Nodup
    rw [List.nodup_cons]
    refine ⟨fun hm => ?_, nodup_map_inj g hg l h.2⟩
    obtain ⟨b, hb, e⟩ := List.mem_map.mp hm
    exact h.1 (hg b a e ▸ hb)
theorem max_candidates (G : A → Nat) (P : List Q → Prop) (hbase : ∃ L, P L ∧ 1 ≤ L.length)
    (hA : ∀ a, ∃ L, P L ∧ G a ≤ L.length) :
    ∀ l : List A, ∃ L, P L ∧ max 1 (l.foldr (fun a m => max (G a) m) 0) ≤ L.length
  | [] => by obtain ⟨L, hL, h1⟩ := hbase; exact ⟨L, hL, by simpa using h1⟩
  | a :: l => by
    obtain ⟨L1, hL1, h1⟩ := max_candidates G P hbase hA l
    obtain ⟨L2, hL2, h2⟩ := hA a
    simp only [List.foldr]
    by_cases hc : L2.length ≤ L1.length
    · exact ⟨L1, hL1, by omega⟩
    · exact ⟨L2, hL2, by omega⟩
theorem capacity_lists (hX : lX.Nodup) (T : Nat) (hπ : ∀ a q q', π a q = π a q' → q = q') (hprep : ∀ x, ρ (prep x) = x)
    (correct : ∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x) :
    ∀ t, t ≤ T → ∀ y, ∃ L : List Q, L.Nodup ∧ (∀ q ∈ L, Reach prep π t q ∧ ρ q = y) ∧ cap lX lA f t y ≤ L.length := by
  intro t
  induction t with
  | zero =>
    intro _ y
    refine ⟨[prep y], nodup_single _, fun q hq => ?_, by simp [cap]⟩
    rw [List.mem_singleton] at hq; subst hq
    exact ⟨⟨[], y, Nat.le_refl _, rfl⟩, hprep y⟩
  | succ t ih =>
    intro ht y
    have good : ∀ x, ∃ L : List Q, L.Nodup ∧ (∀ q ∈ L, Reach prep π t q ∧ ρ q = x) ∧ cap lX lA f t x ≤ L.length :=
      ih (by omega)
    let pick : X → List Q := fun x => Classical.choose (good x)
    have hpick : ∀ x, (pick x).Nodup ∧ (∀ q ∈ pick x, Reach prep π t q ∧ ρ q = x) ∧ cap lX lA f t x ≤ (pick x).length :=
      fun x => Classical.choose_spec (good x)
    let P : List Q → Prop := fun L => L.Nodup ∧ ∀ q ∈ L, Reach prep π (t + 1) q ∧ ρ q = y
    have key : ∃ L, P L ∧ max 1 (lA.foldr (fun a m => max (predSum lX f (cap lX lA f t) a y) m) 0) ≤ L.length := by
      apply max_candidates (predSum lX f (cap lX lA f t) · y) P
      · refine ⟨[prep y], ⟨nodup_single _, fun q hq => ?_⟩, by simp⟩
        rw [List.mem_singleton] at hq; subst hq
        exact ⟨⟨[], y, Nat.zero_le _, rfl⟩, hprep y⟩
      · intro a
        let src := lX.filter (fun x => decide (f a x = y))
        have hsrc : src.Nodup := hX.sublist (List.filter_sublist lX)
        refine ⟨(catMap pick src).map (π a), ⟨?_, fun q hq => ?_⟩, ?_⟩
        · apply nodup_map_inj (π a) (hπ a)
          apply nodup_catMap pick src hsrc (fun x _ => (hpick x).1)
          intro x _ x' _ hne q hq hq'
          exact hne (((hpick x).2.1 q hq).2.symm.trans ((hpick x').2.1 q hq').2)
        · obtain ⟨q0, hq0, rfl⟩ := List.mem_map.mp hq
          obtain ⟨x, hx, hq0x⟩ := (mem_catMap pick q0 src).mp hq0
          have hfx : f a x = y := by simpa using (List.mem_filter.mp hx).2
          obtain ⟨hr, hρ⟩ := (hpick x).2.1 q0 hq0x
          have st := reach_step f ρ prep π T t (by omega) correct q0 hr a
          exact ⟨st.1, by rw [st.2, hρ, hfx]⟩
        · rw [List.length_map, length_catMap]
          exact sum_le_sum _ _ (fun x => (hpick x).2.2) src
    obtain ⟨L, hP, hlen⟩ := key
    exact ⟨L, hP.1, hP.2, by simp only [cap]; exact hlen⟩
/-- The lower bound: any machine correct for every word of length at most T has at least Σ_y c_T(y) states. -/
theorem capacity_lower_bound (hX : lX.Nodup) (lQ : List Q) (hQ : ∀ q, q ∈ lQ) (T : Nat)
    (hπ : ∀ a q q', π a q = π a q' → q = q') (hprep : ∀ x, ρ (prep x) = x)
    (correct : ∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x) :
    (lX.map (cap lX lA f T)).sum ≤ lQ.length := by
  have good := capacity_lists lX lA f ρ prep π hX T hπ hprep correct T (Nat.le_refl T)
  let pick : X → List Q := fun y => Classical.choose (good y)
  have hpick := fun y => Classical.choose_spec (good y)
  have hn : (catMap pick lX).Nodup := nodup_catMap pick lX hX (fun y _ => (hpick y).1)
    (fun y _ y' _ hne q hq hq' => hne (((hpick y).2.1 q hq).2.symm.trans ((hpick y').2.1 q hq').2))
  have hlen := nodup_length_le (catMap pick lX) lQ hn (fun q _ => hQ q)
  rw [length_catMap] at hlen
  exact Nat.le_trans (sum_le_sum _ _ (fun y => (hpick y).2.2) lX) hlen
theorem cap_pos : ∀ t (y : X), 1 ≤ cap lX lA f t y
  | 0, _ => Nat.le_refl 1
  | t + 1, y => by simp only [cap]; exact Nat.le_max_left _ _
theorem sum_filter_ite {I : Type} (p : I → Bool) (c : I → Nat) : ∀ l : List I,
    ((l.filter p).map c).sum = (l.map (fun x => if p x = true then c x else 0)).sum
  | [] => rfl
  | x :: l => by
    cases hp : p x
    · rw [List.filter_cons_of_neg (by simp [hp])]; simp only [List.map, List.sum_cons, hp, sum_filter_ite p c l]; simp
    · rw [List.filter_cons_of_pos hp]; simp only [List.map, List.sum_cons, hp, sum_filter_ite p c l]; simp
theorem sum_map_zero {I : Type} (F : I → Nat) : ∀ l : List I, (∀ y ∈ l, F y = 0) → (l.map F).sum = 0
  | [], _ => rfl
  | a :: l, h => by
    simp only [List.map, List.sum_cons, h a (List.mem_cons_self a l),
      sum_map_zero F l (fun y hy => h y (List.mem_cons_of_mem a hy))]
theorem sum_add_map {I : Type} (g h : I → Nat) : ∀ l : List I, (l.map (fun y => g y + h y)).sum = (l.map g).sum + (l.map h).sum
  | [] => rfl
  | a :: l => by simp only [List.map, List.sum_cons, sum_add_map g h l]; omega
theorem sum_const_one {I : Type} : ∀ l : List I, (l.map (fun _ => 1)).sum = l.length
  | [] => rfl
  | a :: l => by simp only [List.map, List.sum_cons, List.length_cons, sum_const_one l]; omega
theorem sum_ite_one {I : Type} (p : I → Bool) : ∀ l : List I, (l.map (fun y => if p y = true then 1 else 0)).sum = (l.filter p).length
  | [] => rfl
  | a :: l => by
    cases hp : p a
    · rw [List.filter_cons_of_neg (by simp [hp])]; simp only [List.map, List.sum_cons, hp]; rw [sum_ite_one p l]; simp
    · rw [List.filter_cons_of_pos hp]; simp only [List.map, List.sum_cons, List.length_cons, hp]; rw [sum_ite_one p l]; simp; omega
theorem le_sum_of_mem' {I : Type} (c : I → Nat) (x : I) : ∀ l : List I, x ∈ l → c x ≤ (l.map c).sum
  | [], h => absurd h (List.not_mem_nil x)
  | a :: l, h => by
    simp only [List.map, List.sum_cons]
    cases List.mem_cons.mp h with
    | inl e => subst e; omega
    | inr e => have := le_sum_of_mem' c x l e; omega
theorem sum_swap {I J : Type} (F : I → J → Nat) : ∀ (L1 : List I) (L2 : List J),
    (L1.map (fun y => (L2.map (fun x => F y x)).sum)).sum = (L2.map (fun x => (L1.map (fun y => F y x)).sum)).sum
  | [], L2 => by
    simp only [List.map, List.sum_nil]
    exact (sum_map_zero (fun _ => 0) L2 (fun _ _ => rfl)).symm
  | a :: L1, L2 => by
    simp only [List.map, List.sum_cons]
    rw [sum_swap F L1 L2, ← sum_add_map]
theorem sum_point {I : Type} (k : Nat) (v : I) : ∀ l : List I, l.Nodup → v ∈ l →
    (l.map (fun y => if v = y then k else 0)).sum = k
  | [], _, h => absurd h (List.not_mem_nil v)
  | a :: l, hn, h => by
    rw [List.nodup_cons] at hn
    simp only [List.map, List.sum_cons]
    by_cases hva : v = a
    · subst hva
      rw [if_pos rfl, sum_map_zero _ l (fun y hy => if_neg (fun (e : v = y) => hn.1 (e ▸ hy)))]
      exact Nat.add_zero k
    · have hl : v ∈ l := by
        cases List.mem_cons.mp h with
        | inl e => exact absurd e hva
        | inr e => exact e
      rw [if_neg hva, sum_point k v l hn.2 hl, Nat.zero_add]
/-- Regrouping by image: Σ_y Σ_{x : g x = y} c x = Σ_x c x, when every image lies in the list. -/
theorem regroup (g : X → X) (c : X → Nat) (hX : lX.Nodup) (hcov : ∀ x, g x ∈ lX) :
    (lX.map (fun y => ((lX.filter (fun x => decide (g x = y))).map c).sum)).sum = (lX.map c).sum := by
  have e1 : (fun y => ((lX.filter (fun x => decide (g x = y))).map c).sum) =
      (fun y => (lX.map (fun x => if g x = y then c x else 0)).sum) := by
    funext y; rw [sum_filter_ite]; congr 1; apply List.map_congr_left; intro x _; simp
  rw [e1, sum_swap (fun y x => if g x = y then c x else 0)]
  congr 1
  apply List.map_congr_left
  intro x _
  exact sum_point (c x) (g x) lX hX (hcov x)
/-- The Repeated Erasure Theorem: for a single command a, the counts sum to n + r·t, where r is the number of labels
    outside the image of a. -/
theorem repeated_erasure (a : A) (hX : lX.Nodup) (hcov : ∀ x, x ∈ lX) : ∀ t,
    (lX.map (cap lX [a] f t)).sum = lX.length + (lX.filter (fun y => decide (¬ ∃ x, f a x = y))).length * t := by
  intro t
  induction t with
  | zero =>
    simp only [Nat.mul_zero, Nat.add_zero]
    exact sum_const_one lX
  | succ t ih =>
    have step : ∀ y, cap lX [a] f (t + 1) y =
        predSum lX f (cap lX [a] f t) a y + (if decide (¬ ∃ x, f a x = y) = true then 1 else 0) := by
      intro y
      simp only [cap, List.foldr]
      by_cases hy : ∃ x, f a x = y
      · obtain ⟨x, hx⟩ := hy
        have hpos : 1 ≤ predSum lX f (cap lX [a] f t) a y := by
          unfold predSum
          have hmem : x ∈ lX.filter (fun x => decide (f a x = y)) := List.mem_filter.mpr ⟨hcov x, by simp [hx]⟩
          have := cap_pos lX [a] f t x
          have hle : cap lX [a] f t x ≤ ((lX.filter (fun x => decide (f a x = y))).map (cap lX [a] f t)).sum :=
            le_sum_of_mem' _ x _ hmem
          omega
        simp [show ∃ x, f a x = y from ⟨x, hx⟩]; omega
      · have hz : predSum lX f (cap lX [a] f t) a y = 0 := by
          unfold predSum
          have : lX.filter (fun x => decide (f a x = y)) = [] := List.filter_eq_nil_iff.mpr (fun x _ => by simp; exact fun h => hy ⟨x, h⟩)
          rw [this]; rfl
        simp [hz, hy]
    have sum_split : (lX.map (cap lX [a] f (t + 1))).sum =
        (lX.map (fun y => predSum lX f (cap lX [a] f t) a y)).sum +
        (lX.map (fun y => if decide (¬ ∃ x, f a x = y) = true then 1 else 0)).sum := by
      rw [show cap lX [a] f (t + 1) = fun y => _ from funext step]
      exact sum_add_map _ _ lX
    have hr : (lX.map (fun y => if decide (¬ ∃ x, f a x = y) = true then 1 else 0)).sum =
        (lX.filter (fun y => decide (¬ ∃ x, f a x = y))).length := by
      exact sum_ite_one _ lX
    rw [sum_split, hr]
    unfold predSum
    rw [regroup lX (f a) (cap lX [a] f t) hX (fun x => hcov (f a x)), ih, Nat.mul_succ]
    omega
theorem foldr_max_ge (G : A → Nat) (a : A) : ∀ l : List A, a ∈ l → G a ≤ l.foldr (fun b m => max (G b) m) 0
  | [], h => absurd h (List.not_mem_nil a)
  | b :: l, h => by
    simp only [List.foldr]
    cases List.mem_cons.mp h with
    | inl e => subst e; exact Nat.le_max_left _ _
    | inr e => exact Nat.le_trans (foldr_max_ge G a l e) (Nat.le_max_right _ _)
/-- A larger menu never needs fewer states: the one-command counts are below the menu's counts. -/
theorem cap_mono_menu (a : A) (ha : a ∈ lA) : ∀ t (y : X), cap lX [a] f t y ≤ cap lX lA f t y
  | 0, _ => Nat.le_refl 1
  | t + 1, y => by
    simp only [cap, List.foldr]
    have h1 : predSum lX f (cap lX [a] f t) a y ≤ predSum lX f (cap lX lA f t) a y :=
      sum_le_sum _ _ (fun x => cap_mono_menu a ha t x) _
    have h2 := foldr_max_ge (fun b => predSum lX f (cap lX lA f t) b y) a lA ha
    simp only at h2
    have : max (predSum lX f (cap lX [a] f t) a y) 0 ≤ lA.foldr (fun b m => max (predSum lX f (cap lX lA f t) b y) m) 0 := by
      rw [Nat.max_le]; exact ⟨Nat.le_trans h1 h2, Nat.zero_le _⟩
    omega
theorem two_le_length {Q : Type} (L : List Q) (x1 x2 : Q) (h1 : x1 ∈ L) (h2 : x2 ∈ L) (hne : x1 ≠ x2) :
    2 ≤ L.length := by
  have hm : x2 ∈ L.erase x1 := (List.mem_erase_of_ne (Ne.symm hne)).mpr h2
  have := List.length_pos_of_mem hm
  rw [List.length_erase_of_mem h1] at this
  omega
theorem sum_le_sum_mem {I : Type} (a b : I → Nat) : ∀ l : List I, (∀ y ∈ l, a y ≤ b y) → (l.map a).sum ≤ (l.map b).sum
  | [], _ => Nat.le_refl _
  | x :: l, h => by
    simp only [List.map, List.sum_cons]
    exact Nat.add_le_add (h x (List.mem_cons_self x l)) (sum_le_sum_mem a b l (fun y hy => h y (List.mem_cons_of_mem x hy)))
theorem sum_ge_succ {I : Type} (F : I → Nat) (ys : I) : ∀ l : List I, (∀ y ∈ l, 1 ≤ F y) → ys ∈ l → 2 ≤ F ys →
    (l.map (fun _ => 1)).sum + 1 ≤ (l.map F).sum
  | [], _, h, _ => absurd h (List.not_mem_nil ys)
  | a :: l, hall, h, h2 => by
    simp only [List.map, List.sum_cons]
    have hl : ∀ y ∈ l, 1 ≤ F y := fun y hy => hall y (List.mem_cons_of_mem a hy)
    have ha := hall a (List.mem_cons_self a l)
    cases List.mem_cons.mp h with
    | inl e =>
      subst e
      have := sum_le_sum_mem (fun _ => 1) F l hl
      omega
    | inr e =>
      have := sum_ge_succ F ys l hl e h2
      omega
/-- A command that is not injective on the listed states misses some label (pigeonhole, by regrouping). -/
theorem noninjective_misses (g : X → X) (hX : lX.Nodup) (hcov : ∀ x, x ∈ lX) (x1 x2 : X) (hne : x1 ≠ x2)
    (heq : g x1 = g x2) : ∃ y, ¬ ∃ x, g x = y := by
  apply Classical.byContradiction
  intro hno
  have surj : ∀ y, ∃ x, g x = y := fun y => Classical.byContradiction fun h => hno ⟨y, h⟩
  let F : X → Nat := fun y => ((lX.filter (fun x => decide (g x = y))).map (fun _ => 1)).sum
  have hsum : (lX.map F).sum = (lX.map (fun _ => 1)).sum := regroup lX g (fun _ => 1) hX (fun x => hcov (g x))
  have hF : ∀ y, F y = (lX.filter (fun x => decide (g x = y))).length := fun y => sum_const_one _
  have h1 : ∀ y ∈ lX, 1 ≤ F y := fun y _ => by
    obtain ⟨x, hx⟩ := surj y
    rw [hF]; exact List.length_pos_of_mem (List.mem_filter.mpr ⟨hcov x, by simp [hx]⟩)
  have h2 : 2 ≤ F (g x1) := by
    rw [hF]
    exact two_le_length _ x1 x2
      (List.mem_filter.mpr ⟨hcov x1, by simp⟩) (List.mem_filter.mpr ⟨hcov x2, by simp [heq]⟩) hne
  have := sum_ge_succ F (g x1) lX h1 (hcov _) h2
  omega
/-- The Repeated Erasure corollary (transport-cost/README.md): "No fixed finite internally reversible machine reproduces
    a noninjective visible command forever from every clean start." This holds for any menu containing that command. -/
theorem no_finite_machine_forever (hX : lX.Nodup) (hcov : ∀ x, x ∈ lX) (a : A) (ha : a ∈ lA) (x1 x2 : X)
    (hne : x1 ≠ x2) (heq : f a x1 = f a x2) (lQ : List Q) (hQ : ∀ q, q ∈ lQ)
    (hπ : ∀ b q q', π b q = π b q' → q = q') (hprep : ∀ x, ρ (prep x) = x) :
    ¬ ∀ T (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x := by
  intro hall
  let T := lQ.length
  have lower := capacity_lower_bound lX lA f ρ prep π hX lQ hQ T hπ hprep (hall T)
  have mono : (lX.map (cap lX [a] f T)).sum ≤ (lX.map (cap lX lA f T)).sum :=
    sum_le_sum _ _ (fun y => cap_mono_menu lX lA f a ha T y) lX
  rw [repeated_erasure lX f a hX hcov T] at mono
  obtain ⟨y0, hy0⟩ := noninjective_misses lX (f a) hX hcov x1 x2 hne heq
  have hr : 1 ≤ (lX.filter (fun y => decide (¬ ∃ x, f a x = y))).length :=
    List.length_pos_of_mem (List.mem_filter.mpr ⟨hcov y0, by simp only [decide_eq_true_eq]; exact hy0⟩)
  have hrT : T ≤ (lX.filter (fun y => decide (¬ ∃ x, f a x = y))).length * T := Nat.le_mul_of_pos_left T hr
  have hn : 1 ≤ lX.length := List.length_pos_of_mem (hcov x1)
  omega
end Capacity

/-! ## 30. The Reversible Capacity Theorem, construction (same README: "**Construction.** ... This attains the bound").
    General list tools first: positions in a list, numbering by horizon, and extending a partial injection. -/
section CapacityConstruction
attribute [local instance] Classical.propDecidable
def pos {E : Type} [DecidableEq E] : List E → E → Nat
  | [], _ => 0
  | a :: l, q => if a = q then 0 else pos l q + 1
theorem pos_lt {E : Type} [DecidableEq E] (q : E) : ∀ l : List E, q ∈ l → pos l q < l.length
  | [], h => absurd h (List.not_mem_nil q)
  | a :: l, h => by
    simp only [pos, List.length_cons]
    by_cases ha : a = q
    · rw [if_pos ha]; omega
    · rw [if_neg ha]
      have : q ∈ l := by
        cases List.mem_cons.mp h with
        | inl e => exact absurd e.symm ha
        | inr e => exact e
      have := pos_lt q l this; omega
theorem getD_pos {E : Type} [DecidableEq E] (q d : E) : ∀ l : List E, q ∈ l → l.getD (pos l q) d = q
  | [], h => absurd h (List.not_mem_nil q)
  | a :: l, h => by
    simp only [pos]
    by_cases ha : a = q
    · rw [if_pos ha, List.getD_cons_zero]; exact ha
    · rw [if_neg ha, List.getD_cons_succ]
      exact getD_pos q d l (by
        cases List.mem_cons.mp h with
        | inl e => exact absurd e.symm ha
        | inr e => exact e)
theorem pos_inj {E : Type} [DecidableEq E] (l : List E) (q q' : E) (hq : q ∈ l) (hq' : q' ∈ l)
    (h : pos l q = pos l q') : q = q' := by
  have e1 := getD_pos q q l hq
  have e2 := getD_pos q' q l hq'
  rw [h] at e1; exact e1.symm.trans e2
theorem getD_mem {E : Type} (d : E) : ∀ (l : List E) (i : Nat), i < l.length → l.getD i d ∈ l
  | [], _, h => absurd h (Nat.not_lt_zero _)
  | a :: l, 0, _ => by rw [List.getD_cons_zero]; exact List.mem_cons_self a l
  | a :: l, i + 1, h => by
    rw [List.getD_cons_succ]
    exact List.mem_cons_of_mem a (getD_mem d l i (by simp at h; omega))
theorem getD_inj {E : Type} (d : E) : ∀ (l : List E), l.Nodup → ∀ i j, i < l.length → j < l.length →
    l.getD i d = l.getD j d → i = j
  | [], _, _, _, h, _, _ => absurd h (Nat.not_lt_zero _)
  | a :: l, hn, i, j, hi, hj, e => by
    rw [List.nodup_cons] at hn
    cases i with
    | zero =>
      cases j with
      | zero => rfl
      | succ j =>
        rw [List.getD_cons_zero, List.getD_cons_succ] at e
        exact absurd (e ▸ getD_mem d l j (by simp at hj; omega)) hn.1
    | succ i =>
      cases j with
      | zero =>
        rw [List.getD_cons_zero, List.getD_cons_succ] at e
        exact absurd (e.symm ▸ getD_mem d l i (by simp at hi; omega)) hn.1
      | succ j =>
        rw [List.getD_cons_succ, List.getD_cons_succ] at e
        have := getD_inj d l hn.2 i j (by simp at hi; omega) (by simp at hj; omega) e
        omega
theorem filter_len_mono {E : Type} (p q : E → Bool) (h : ∀ e, p e = true → q e = true) :
    ∀ l : List E, (l.filter p).length ≤ (l.filter q).length
  | [] => Nat.le_refl _
  | a :: l => by
    have ih := filter_len_mono p q h l
    cases hp : p a
    · rw [List.filter_cons_of_neg (by simp [hp])]
      cases hq : q a
      · rw [List.filter_cons_of_neg (by simp [hq])]; exact ih
      · rw [List.filter_cons_of_pos hq]; simp only [List.length_cons]; omega
    · rw [List.filter_cons_of_pos hp, List.filter_cons_of_pos (h a hp)]; simp only [List.length_cons]; omega
theorem filter_split {E : Type} (h : E → Nat) (H : Nat) : ∀ l : List E,
    (l.filter (fun e => decide (h e ≤ H))).length =
      (l.filter (fun e => decide (h e < H))).length + (l.filter (fun e => decide (h e = H))).length
  | [] => rfl
  | a :: l => by
    have ih := filter_split h H l
    by_cases h1 : h a < H
    · rw [List.filter_cons_of_pos (by simp; omega), List.filter_cons_of_pos (by simp; omega),
        List.filter_cons_of_neg (by simp; omega)]
      simp only [List.length_cons]; omega
    · by_cases h2 : h a = H
      · rw [List.filter_cons_of_pos (by simp; omega), List.filter_cons_of_neg (by simp; omega),
          List.filter_cons_of_pos (by simp; omega)]
        simp only [List.length_cons]; omega
      · rw [List.filter_cons_of_neg (by simp; omega), List.filter_cons_of_neg (by simp; omega),
          List.filter_cons_of_neg (by simp; omega)]
        exact ih
/-- Numbering by horizon: on a list without repeats, with h the horizon of each element, number each element by the
    elements of smaller horizon plus its place among equal horizons. The numbering is injective, and an element of
    horizon at most t gets a number below the count of elements of horizon at most t. -/
def horNum {E : Type} [DecidableEq E] (L : List E) (h : E → Nat) (e : E) : Nat :=
  (L.filter (fun e' => decide (h e' < h e))).length + pos (L.filter (fun e' => decide (h e' = h e))) e
theorem horNum_lt {E : Type} [DecidableEq E] (L : List E) (h : E → Nat) (e : E) (he : e ∈ L) (t : Nat) (ht : h e ≤ t) :
    horNum L h e < (L.filter (fun e' => decide (h e' ≤ t))).length := by
  unfold horNum
  have hp := pos_lt e (L.filter (fun e' => decide (h e' = h e))) (List.mem_filter.mpr ⟨he, by simp⟩)
  have hs := filter_split h (h e) L
  have hm := filter_len_mono (fun e' => decide (h e' ≤ h e)) (fun e' => decide (h e' ≤ t))
    (fun e' h1 => by simp at h1 ⊢; omega) L
  omega
theorem horNum_inj {E : Type} [DecidableEq E] (L : List E) (h : E → Nat) (e e' : E) (he : e ∈ L) (he' : e' ∈ L)
    (heq : horNum L h e = horNum L h e') : e = e' := by
  by_cases hh : h e = h e'
  · unfold horNum at heq
    rw [hh] at heq
    have : pos (L.filter (fun x => decide (h x = h e'))) e = pos (L.filter (fun x => decide (h x = h e'))) e' := by omega
    exact pos_inj _ e e' (List.mem_filter.mpr ⟨he, by simp [hh]⟩) (List.mem_filter.mpr ⟨he', by simp⟩) this
  · exfalso
    rcases Nat.lt_or_gt_of_ne hh with hl | hl
    · have a1 := horNum_lt L h e he (h e) (Nat.le_refl _)
      have a2 := filter_len_mono (fun x => decide (h x ≤ h e)) (fun x => decide (h x < h e')) (fun x h1 => by simp at h1 ⊢; omega) L
      unfold horNum at heq a1; omega
    · have a1 := horNum_lt L h e' he' (h e') (Nat.le_refl _)
      have a2 := filter_len_mono (fun x => decide (h x ≤ h e')) (fun x => decide (h x < h e)) (fun x h1 => by simp at h1 ⊢; omega) L
      unfold horNum at heq a1; omega
theorem getD_irrel {E : Type} (d d' : E) : ∀ (l : List E) (i : Nat), i < l.length → l.getD i d = l.getD i d'
  | [], _, h => absurd h (Nat.not_lt_zero _)
  | a :: l, 0, _ => by rw [List.getD_cons_zero, List.getD_cons_zero]
  | a :: l, i + 1, h => by
    rw [List.getD_cons_succ, List.getD_cons_succ]; exact getD_irrel d d' l i (by simp at h; omega)
theorem filter_compl_len {E : Type} (p : E → Bool) : ∀ l : List E,
    (l.filter p).length + (l.filter (fun e => !p e)).length = l.length
  | [] => rfl
  | a :: l => by
    have ih := filter_compl_len p l
    cases hp : p a
    · rw [List.filter_cons_of_neg (by simp [hp]), List.filter_cons_of_pos (by simp [hp])]; simp only [List.length_cons]; omega
    · rw [List.filter_cons_of_pos hp, List.filter_cons_of_neg (by simp [hp])]; simp only [List.length_cons]; omega
theorem nodup_map_on {E F : Type} (g : E → F) : ∀ l : List E, (∀ q ∈ l, ∀ q' ∈ l, g q = g q' → q = q') →
    l.Nodup → (l.map g).Nodup
  | [], _, _ => List.nodup_nil
  | a :: l, hg, hn => by
    rw [List.nodup_cons] at hn
    show (g a :: l.map g).Nodup
    rw [List.nodup_cons]
    refine ⟨fun hm => ?_, nodup_map_on g l (fun q hq q' hq' => hg q (List.mem_cons_of_mem a hq) q' (List.mem_cons_of_mem a hq')) hn.2⟩
    obtain ⟨b, hb, e⟩ := List.mem_map.mp hm
    exact hn.1 (hg b (List.mem_cons_of_mem a hb) a (List.mem_cons_self a l) e ▸ hb)
/-- On a finite type, an injective partial map extends to an injective total map (pair the unused sources with the
    unused targets in order). -/
theorem extend_injection {Q : Type} [DecidableEq Q] (lQ : List Q) (hn : lQ.Nodup) (hall : ∀ q, q ∈ lQ)
    (D : Q → Prop) (σ : Q → Q) (hσ : ∀ q q', D q → D q' → σ q = σ q' → q = q') :
    ∃ π : Q → Q, (∀ q q', π q = π q' → q = q') ∧ ∀ q, D q → π q = σ q := by
  let dom := lQ.filter (fun q => decide (D q))
  let U := lQ.filter (fun q => !decide (D q))
  let img := lQ.filter (fun q => decide (∃ q', D q' ∧ σ q' = q))
  let V := lQ.filter (fun q => !decide (∃ q', D q' ∧ σ q' = q))
  have hdomU : dom.length + U.length = lQ.length := filter_compl_len _ lQ
  have himgV : img.length + V.length = lQ.length := filter_compl_len _ lQ
  have hdm : (dom.map σ).Nodup := nodup_map_on σ dom
    (fun q hq q' hq' e => hσ q q' (by simpa using (List.mem_filter.mp hq).2) (by simpa using (List.mem_filter.mp hq').2) e)
    (hn.sublist (List.filter_sublist lQ))
  have h1 : (dom.map σ).length ≤ img.length := nodup_length_le _ _ hdm (fun q hq => by
    obtain ⟨q0, hq0, rfl⟩ := List.mem_map.mp hq
    exact List.mem_filter.mpr ⟨hall _, by simpa using ⟨q0, by simpa using (List.mem_filter.mp hq0).2, rfl⟩⟩)
  have h2 : img.length ≤ (dom.map σ).length := nodup_length_le _ _ (hn.sublist (List.filter_sublist lQ)) (fun q hq => by
    have := (List.mem_filter.mp hq).2
    simp only [decide_eq_true_eq] at this
    obtain ⟨q0, hd, rfl⟩ := this
    exact List.mem_map.mpr ⟨q0, List.mem_filter.mpr ⟨hall q0, by simpa using hd⟩, rfl⟩)
  rw [List.length_map] at h1 h2
  have hUV : U.length = V.length := by omega
  have hVn : V.Nodup := hn.sublist (List.filter_sublist lQ)
  refine ⟨fun q => if D q then σ q else V.getD (pos U q) q, ?_, fun q hq => by simp [hq]⟩
  have inV : ∀ q, ¬ D q → V.getD (pos U q) q ∈ V := fun q hq =>
    getD_mem q V (pos U q) (hUV ▸ pos_lt q U (List.mem_filter.mpr ⟨hall q, by simpa using hq⟩))
  intro q q' e
  by_cases hq : D q <;> by_cases hq' : D q' <;> simp only [hq, hq', if_true, if_false] at e
  · exact hσ q q' hq hq' e
  · exfalso
    have := (List.mem_filter.mp (inV q' hq')).2
    simp only [Bool.not_eq_true', decide_eq_false_iff_not] at this
    exact this ⟨q, hq, e⟩
  · exfalso
    have := (List.mem_filter.mp (inV q hq)).2
    simp only [Bool.not_eq_true', decide_eq_false_iff_not] at this
    exact this ⟨q', hq', e.symm⟩
  · have hU : ∀ x, ¬ D x → x ∈ U := fun x hx => List.mem_filter.mpr ⟨hall x, by simpa using hx⟩
    have hi := getD_inj q V hVn (pos U q) (pos U q') (hUV ▸ pos_lt q U (hU q hq)) (hUV ▸ pos_lt q' U (hU q' hq'))
      (by rw [e]; exact getD_irrel q' q V (pos U q') (hUV ▸ pos_lt q' U (hU q' hq')))
    exact pos_inj U q q' (hU q hq) (hU q' hq') hi
theorem foldr_max_mono {A : Type} (G G' : A → Nat) (h : ∀ a, G a ≤ G' a) : ∀ l : List A,
    l.foldr (fun a m => max (G a) m) 0 ≤ l.foldr (fun a m => max (G' a) m) 0
  | [] => Nat.le_refl _
  | a :: l => by
    simp only [List.foldr]
    have := foldr_max_mono G G' h l
    have := h a
    omega
variable {X A : Type} (lX : List X) (lA : List A) (f : A → X → X)
/-- "The counts are nondecreasing by monotonicity." -/
theorem cap_step_mono : ∀ t (y : X), cap lX lA f t y ≤ cap lX lA f (t + 1) y
  | 0, y => by simp only [cap]; exact Nat.le_max_left _ _
  | t + 1, y => by
    have hm : ∀ a, predSum lX f (cap lX lA f t) a y ≤ predSum lX f (cap lX lA f (t + 1)) a y :=
      fun a => sum_le_sum _ _ (fun x => cap_step_mono t x) _
    have := foldr_max_mono _ _ hm lA
    show max 1 _ ≤ max 1 _
    omega
theorem cap_mono_le (s t : Nat) (hst : s ≤ t) (y : X) : cap lX lA f s y ≤ cap lX lA f t y := by
  induction t with
  | zero => have : s = 0 := by omega
            subst this; exact Nat.le_refl _
  | succ t ih =>
    by_cases h : s = t + 1
    · subst h; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega)) (cap_step_mono lX lA f t y)
theorem pred_le_cap (a : A) (ha : a ∈ lA) (t : Nat) (y : X) :
    predSum lX f (cap lX lA f t) a y ≤ cap lX lA f (t + 1) y := by
  have := foldr_max_ge (fun b => predSum lX f (cap lX lA f t) b y) a lA ha
  show _ ≤ max 1 _
  simp only at this
  omega
/-- For a predicate that stays true once true, the number of failures below T is the first success. -/
theorem count_fail_iff (P : Nat → Prop) (hP : ∀ s t, s ≤ t → P s → P t) (T : Nat) :
    ∀ t, t < T → (P t ↔ ((List.range T).filter (fun s => !decide (P s))).length ≤ t) := by
  intro t ht
  constructor
  · intro hpt
    rw [show t = (List.range t).length from (List.length_range t).symm]
    apply nodup_length_le _ (List.range t) ((List.nodup_range T).sublist (List.filter_sublist _))
    intro s hs
    have hs2 := (List.mem_filter.mp hs).2
    simp only [Bool.not_eq_true', decide_eq_false_iff_not] at hs2
    rw [List.mem_range]
    exact Classical.byContradiction fun hn => hs2 (hP t s (by omega) hpt)
  · intro hc
    apply Classical.byContradiction
    intro hnp
    have := nodup_length_le (List.range (t + 1)) ((List.range T).filter (fun s => !decide (P s))) (List.nodup_range _)
      (fun s hs => by
        rw [List.mem_range] at hs
        exact List.mem_filter.mpr ⟨List.mem_range.mpr (by omega), by
          simp only [Bool.not_eq_true', decide_eq_false_iff_not]; exact fun hps => hnp (hP s t (by omega) hps)⟩)
    simp only [List.length_range] at this
    omega
theorem filter_range_lt (n : Nat) : ∀ m : Nat, ((List.range m).filter (fun k => decide (k < n))).length = min m n
  | 0 => by simp
  | m + 1 => by
    rw [List.range_succ, List.filter_append, List.length_append, filter_range_lt n m]
    by_cases h : m < n
    · rw [List.filter_cons_of_pos (by simp [h])]; simp only [List.filter_nil, List.length_cons, List.length_nil]; omega
    · rw [List.filter_cons_of_neg (by simp [h])]; simp only [List.filter_nil, List.length_nil]; omega
theorem length_filter_catMap {I E : Type} (g : I → List E) (p : E → Bool) : ∀ l : List I,
    ((catMap g l).filter p).length = (l.map (fun x => ((g x).filter p).length)).sum
  | [] => rfl
  | x :: l => by
    simp only [catMap, List.filter_append, List.length_append, List.map, List.sum_cons, length_filter_catMap g p l]
/-- The predecessor slots of target y under command a, block by block. -/
noncomputable def srcList (T : Nat) (a : A) (y : X) : List (X × Nat) :=
  catMap (fun x => (List.range (cap lX lA f (T - 1) x)).map (fun k => (x, k))) (lX.filter (fun x => decide (f a x = y)))
/-- The horizon of a slot: the number of steps below T at which it is not yet needed. -/
noncomputable def hor (T : Nat) (e : X × Nat) : Nat :=
  ((List.range T).filter (fun s => !decide (e.2 < cap lX lA f s e.1))).length
theorem mem_srcList (T : Nat) (a : A) (y : X) (e : X × Nat) :
    e ∈ srcList lX lA f T a y ↔ e.1 ∈ lX ∧ f a e.1 = y ∧ e.2 < cap lX lA f (T - 1) e.1 := by
  unfold srcList
  rw [mem_catMap]
  constructor
  · intro ⟨x, hx, he⟩
    obtain ⟨k, hk, rfl⟩ := List.mem_map.mp he
    have := List.mem_filter.mp hx
    exact ⟨this.1, by simpa using this.2, List.mem_range.mp hk⟩
  · intro ⟨h1, h2, h3⟩
    exact ⟨e.1, List.mem_filter.mpr ⟨h1, by simp [h2]⟩, List.mem_map.mpr ⟨e.2, List.mem_range.mpr h3, rfl⟩⟩
theorem nodup_srcList (hX : lX.Nodup) (T : Nat) (a : A) (y : X) : (srcList lX lA f T a y).Nodup := by
  unfold srcList
  apply nodup_catMap _ _ (hX.sublist (List.filter_sublist lX))
  · intro x _
    exact nodup_map_on (fun k => (x, k)) _ (fun k _ k' _ e => by simpa using e) (List.nodup_range _)
  · intro x _ x' _ hne q hq hq'
    obtain ⟨k, _, rfl⟩ := List.mem_map.mp hq
    obtain ⟨k', _, e⟩ := List.mem_map.mp hq'
    exact hne (congrArg Prod.fst e).symm
theorem hor_iff (T : Nat) (e : X × Nat) (t : Nat) (ht : t < T) :
    e.2 < cap lX lA f t e.1 ↔ hor lX lA f T e ≤ t := by
  have h := count_fail_iff (fun s => e.2 < cap lX lA f s e.1)
    (fun s t' hst h => Nat.lt_of_lt_of_le h (cap_mono_le lX lA f s t' hst e.1)) T t ht
  unfold hor
  have e2 : (List.range T).filter (fun s => !decide (e.2 < cap lX lA f s e.1)) =
      (List.range T).filter (fun s => !@decide (e.2 < cap lX lA f s e.1) (Classical.propDecidable _)) :=
    List.filter_congr (fun s _ => by congr 1; exact decide_eq_decide.mpr Iff.rfl)
  rw [e2]; exact h
/-- The slots of y's predecessors needed by step t number exactly Σ_{x : f a x = y} c_t(x). -/
theorem count_needed (T : Nat) (a : A) (y : X) (t : Nat) (ht : t < T) :
    ((srcList lX lA f T a y).filter (fun e => decide (hor lX lA f T e ≤ t))).length =
      predSum lX f (cap lX lA f t) a y := by
  unfold srcList predSum
  rw [length_filter_catMap]
  congr 1
  apply List.map_congr_left
  intro x _
  rw [List.filter_map, List.length_map]
  have : (List.range (cap lX lA f (T - 1) x)).filter ((fun e => decide (hor lX lA f T e ≤ t)) ∘ fun k => (x, k)) =
      (List.range (cap lX lA f (T - 1) x)).filter (fun k => decide (k < cap lX lA f t x)) := by
    apply List.filter_congr
    intro k _
    simp only [Function.comp]
    exact decide_eq_decide.mpr (hor_iff lX lA f T (x, k) t ht).symm
  rw [this, filter_range_lt]
  have := cap_mono_le lX lA f t (T - 1) (by omega) x
  omega
theorem nodup_filterMap_inj {E F : Type} (g : E → Option F) (hg : ∀ a a' b, g a = some b → g a' = some b → a = a') :
    ∀ l : List E, l.Nodup → (l.filterMap g).Nodup
  | [], _ => List.nodup_nil
  | a :: l, hn => by
    rw [List.nodup_cons] at hn
    have ih := nodup_filterMap_inj g hg l hn.2
    cases ha : g a with
    | none => rw [List.filterMap_cons_none ha]; exact ih
    | some b =>
      rw [List.filterMap_cons_some ha, List.nodup_cons]
      refine ⟨fun hb => ?_, ih⟩
      obtain ⟨a', ha', e⟩ := List.mem_filterMap.mp hb
      exact hn.1 (hg a' a b e ha ▸ ha')
theorem length_filterMap_all {E F : Type} (g : E → Option F) : ∀ l : List E, (∀ a ∈ l, (g a).isSome) →
    (l.filterMap g).length = l.length
  | [], _ => rfl
  | a :: l, h => by
    have ih := length_filterMap_all g l (fun x hx => h x (List.mem_cons_of_mem a hx))
    have ha := h a (List.mem_cons_self a l)
    cases e : g a with
    | none => rw [e] at ha; cases ha
    | some b => rw [List.filterMap_cons_some e]; simp only [List.length_cons, ih]
/-- The construction's states: one slot (y, k) for each k below c_T(y). -/
def Slot (T : Nat) := {p : X × Nat // p.2 < cap lX lA f T p.1}
noncomputable def slotPairs (T : Nat) : List (X × Nat) :=
  catMap (fun y => (List.range (cap lX lA f T y)).map (fun k => (y, k))) lX
noncomputable def toSlot (T : Nat) (p : X × Nat) : Option (Slot lX lA f T) :=
  if h : p.2 < cap lX lA f T p.1 then some ⟨p, h⟩ else none
noncomputable def slotList (T : Nat) : List (Slot lX lA f T) := (slotPairs lX lA f T).filterMap (toSlot lX lA f T)
def isSource (T : Nat) (q : Slot lX lA f T) : Prop := 1 ≤ T ∧ q.1.2 < cap lX lA f (T - 1) q.1.1
theorem sigma_bound (hcov : ∀ x, x ∈ lX) (hA : ∀ a, a ∈ lA) (T : Nat) (a : A) (q : Slot lX lA f T) (s : Nat)
    (hs : s < T) (hq : q.1.2 < cap lX lA f s q.1.1) :
    horNum (srcList lX lA f T a (f a q.1.1)) (hor lX lA f T) q.1 < cap lX lA f (s + 1) (f a q.1.1) := by
  have hqT : q.1.2 < cap lX lA f (T - 1) q.1.1 := Nat.lt_of_lt_of_le hq (cap_mono_le lX lA f s (T - 1) (by omega) _)
  have hm : q.1 ∈ srcList lX lA f T a (f a q.1.1) := (mem_srcList lX lA f T a _ q.1).mpr ⟨hcov _, rfl, hqT⟩
  have hh : hor lX lA f T q.1 ≤ s := (hor_iff lX lA f T q.1 s hs).mp hq
  have h1 := horNum_lt _ (hor lX lA f T) q.1 hm s hh
  rw [count_needed lX lA f T a (f a q.1.1) s hs] at h1
  exact Nat.lt_of_lt_of_le h1 (pred_le_cap lX lA f a (hA a) s _)
noncomputable def sigma (hcov : ∀ x, x ∈ lX) (hA : ∀ a, a ∈ lA) (T : Nat) (a : A) (q : Slot lX lA f T) : Slot lX lA f T :=
  if hD : isSource lX lA f T q then
    ⟨(f a q.1.1, horNum (srcList lX lA f T a (f a q.1.1)) (hor lX lA f T) q.1), by
      have := sigma_bound lX lA f hcov hA T a q (T - 1) (by have := hD.1; omega) hD.2
      rwa [show T - 1 + 1 = T by have := hD.1; omega] at this⟩
  else q
theorem sigma_inj (hcov : ∀ x, x ∈ lX) (hA : ∀ a, a ∈ lA) (T : Nat) (a : A)
    (q q' : Slot lX lA f T) (hq : isSource lX lA f T q) (hq' : isSource lX lA f T q')
    (e : sigma lX lA f hcov hA T a q = sigma lX lA f hcov hA T a q') : q = q' := by
  unfold sigma at e
  rw [dif_pos hq, dif_pos hq'] at e
  have e1 := congrArg (fun z : Slot lX lA f T => z.1.1) e
  have e2 := congrArg (fun z : Slot lX lA f T => z.1.2) e
  simp only at e1 e2
  rw [← e1] at e2
  apply Subtype.ext
  exact horNum_inj _ _ q.1 q'.1 ((mem_srcList lX lA f T a _ q.1).mpr ⟨hcov _, rfl, hq.2⟩)
    ((mem_srcList lX lA f T a _ q'.1).mpr ⟨hcov _, e1.symm, hq'.2⟩) e2
/-- The Reversible Capacity Theorem, construction: Σ_y c_T(y) states suffice. There is a machine with exactly that
    many states, one injective map per command, a readout and clean preparations, correct for every word of length at
    most T from every clean start. -/
theorem capacity_attained (hX : lX.Nodup) (hcov : ∀ x, x ∈ lX) (hA : ∀ a, a ∈ lA) (T : Nat) :
    ∃ (Q : Type) (lQ : List Q) (ρ : Q → X) (prep : X → Q) (π : A → Q → Q),
      lQ.Nodup ∧ (∀ q, q ∈ lQ) ∧ lQ.length = (lX.map (cap lX lA f T)).sum ∧
      (∀ a q q', π a q = π a q' → q = q') ∧ (∀ x, ρ (prep x) = x) ∧
      (∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x) := by
  have hpairs : (slotPairs lX lA f T).Nodup := by
    unfold slotPairs
    apply nodup_catMap _ _ hX
    · intro y _; exact nodup_map_on (fun k => (y, k)) _ (fun k _ k' _ e => by simpa using e) (List.nodup_range _)
    · intro y _ y' _ hne q hq hq'
      obtain ⟨k, _, rfl⟩ := List.mem_map.mp hq
      obtain ⟨k', _, e⟩ := List.mem_map.mp hq'
      exact hne (congrArg Prod.fst e).symm
  have hn : (slotList lX lA f T).Nodup := by
    unfold slotList
    apply nodup_filterMap_inj _ _ _ hpairs
    intro p p' b h1 h2
    unfold toSlot at h1 h2
    split at h1 <;> split at h2 <;> simp_all
    rw [← h1] at h2; exact (congrArg Subtype.val h2).symm
  have hall : ∀ q, q ∈ slotList lX lA f T := by
    intro q
    unfold slotList
    rw [List.mem_filterMap]
    refine ⟨q.1, ?_, by unfold toSlot; rw [dif_pos q.2]; rfl⟩
    unfold slotPairs
    rw [mem_catMap]
    exact ⟨q.1.1, hcov _, List.mem_map.mpr ⟨q.1.2, List.mem_range.mpr q.2, rfl⟩⟩
  have hlen : (slotList lX lA f T).length = (lX.map (cap lX lA f T)).sum := by
    unfold slotList
    rw [length_filterMap_all]
    · unfold slotPairs; rw [length_catMap]
      congr 1; apply List.map_congr_left; intro y _; simp
    · intro p hp
      unfold slotPairs at hp
      obtain ⟨y, _, hpy⟩ := (mem_catMap _ p lX).mp hp
      obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hpy
      unfold toSlot; rw [dif_pos (List.mem_range.mp hk)]; rfl
  have hext : ∀ a, ∃ π : Slot lX lA f T → Slot lX lA f T, (∀ q q', π q = π q' → q = q') ∧
      ∀ q, isSource lX lA f T q → π q = sigma lX lA f hcov hA T a q :=
    fun a => extend_injection _ hn hall (isSource lX lA f T) (sigma lX lA f hcov hA T a)
      (fun q q' hq hq' e => sigma_inj lX lA f hcov hA T a q q' hq hq' e)
  let π : A → Slot lX lA f T → Slot lX lA f T := fun a => Classical.choose (hext a)
  have hπ : ∀ a, (∀ q q', π a q = π a q' → q = q') ∧ ∀ q, isSource lX lA f T q → π a q = sigma lX lA f hcov hA T a q :=
    fun a => Classical.choose_spec (hext a)
  let prep : X → Slot lX lA f T := fun x => ⟨(x, 0), Nat.lt_of_lt_of_le Nat.zero_lt_one (cap_pos lX lA f T x)⟩
  have run_inv : ∀ (w : List A) (q : Slot lX lA f T) (s : Nat), q.1.2 < cap lX lA f s q.1.1 → s + w.length ≤ T →
      (runQ π w q).1.1 = runX f w q.1.1 ∧ (runQ π w q).1.2 < cap lX lA f (s + w.length) (runX f w q.1.1) := by
    intro w
    induction w with
    | nil => intro q s hq _; exact ⟨rfl, by simpa using hq⟩
    | cons a w ih =>
      intro q s hq hs
      simp only [List.length_cons] at hs
      have hsT : s < T := by omega
      have hD : isSource lX lA f T q :=
        ⟨by omega, Nat.lt_of_lt_of_le hq (cap_mono_le lX lA f s (T - 1) (by omega) _)⟩
      have hpa := (hπ a).2 q hD
      have h1 : (π a q).1.1 = f a q.1.1 := by rw [hpa]; unfold sigma; rw [dif_pos hD]
      have h2 : (π a q).1.2 < cap lX lA f (s + 1) (f a q.1.1) := by
        rw [hpa]; unfold sigma; rw [dif_pos hD]
        exact sigma_bound lX lA f hcov hA T a q s hsT hq
      have := ih (π a q) (s + 1) (by rw [h1]; exact h2) (by omega)
      rw [h1] at this
      show (runQ π w (π a q)).1.1 = runX f w (f a q.1.1) ∧
        (runQ π w (π a q)).1.2 < cap lX lA f (s + (w.length + 1)) (runX f w (f a q.1.1))
      rw [show s + (w.length + 1) = s + 1 + w.length by omega]
      exact this
  refine ⟨Slot lX lA f T, slotList lX lA f T, fun q => q.1.1, prep, π, hn, hall, hlen,
    fun a => (hπ a).1, fun x => rfl, fun w x hw => ?_⟩
  have := run_inv w (prep x) 0 (by show 0 < cap lX lA f 0 x; exact Nat.lt_of_lt_of_le Nat.zero_lt_one (cap_pos lX lA f 0 x))
    (by omega)
  exact this.1
/-- The Reversible Capacity Theorem, both halves: "The exact minimum total number of machine states is
    N_T = Σ_y c_T(y)". Every machine correct up to T has at least that many states, and one has exactly that many. -/
theorem capacity_exact (hX : lX.Nodup) (hcov : ∀ x, x ∈ lX) (hA : ∀ a, a ∈ lA) (T : Nat) :
    (∀ (Q : Type) (lQ : List Q) (ρ : Q → X) (prep : X → Q) (π : A → Q → Q), (∀ q, q ∈ lQ) →
      (∀ a q q', π a q = π a q' → q = q') → (∀ x, ρ (prep x) = x) →
      (∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x) →
      (lX.map (cap lX lA f T)).sum ≤ lQ.length) ∧
    (∃ (Q : Type) (lQ : List Q) (ρ : Q → X) (prep : X → Q) (π : A → Q → Q),
      lQ.Nodup ∧ (∀ q, q ∈ lQ) ∧ lQ.length = (lX.map (cap lX lA f T)).sum ∧
      (∀ a q q', π a q = π a q' → q = q') ∧ (∀ x, ρ (prep x) = x) ∧
      (∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x)) :=
  ⟨fun _ lQ ρ prep π hQ hπ hprep correct => capacity_lower_bound lX lA f ρ prep π hX lQ hQ T hπ hprep correct,
   capacity_attained lX lA f hX hcov hA T⟩
/-- The Repeated Erasure Theorem as an exact minimum: with a single command a, the least machine correct up to T has
    exactly n + r·T states, where r is the number of labels outside the image of a ("N_T = n + rT"). -/
theorem repeated_erasure_exact (a : A) (hA : ∀ b, b ∈ [a]) (hX : lX.Nodup) (hcov : ∀ x, x ∈ lX) (T : Nat) :
    (∀ (Q : Type) (lQ : List Q) (ρ : Q → X) (prep : X → Q) (π : A → Q → Q), (∀ q, q ∈ lQ) →
      (∀ b q q', π b q = π b q' → q = q') → (∀ x, ρ (prep x) = x) →
      (∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x) →
      lX.length + (lX.filter (fun y => decide (¬ ∃ x, f a x = y))).length * T ≤ lQ.length) ∧
    (∃ (Q : Type) (lQ : List Q) (ρ : Q → X) (prep : X → Q) (π : A → Q → Q),
      lQ.Nodup ∧ (∀ q, q ∈ lQ) ∧ lQ.length = lX.length + (lX.filter (fun y => decide (¬ ∃ x, f a x = y))).length * T ∧
      (∀ b q q', π b q = π b q' → q = q') ∧ (∀ x, ρ (prep x) = x) ∧
      (∀ (w : List A) (x : X), w.length ≤ T → ρ (runQ π w (prep x)) = runX f w x)) := by
  have e := repeated_erasure lX f a hX hcov T
  have h := capacity_exact lX [a] f hX hcov hA T
  rw [e] at h
  exact h
end CapacityConstruction

/-! ## 31. The Junction Theorem, transport layer (3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md,
    "Proof · Transport"). In the frame where the minority reads 1 and the majority reads 0 or 2, a state is the minority
    position x and a bit per site (0 or 2). A request on edge (p, o), pivot first, acts exactly when x is an endpoint:
    B(a,b) = (2a−b, a) mod 4 then moves the minority across the edge, and the token crossing it changes its bit exactly
    when it came from the non-pivot end. A sensor (u, v) reads equality of the two values: false when either end holds
    the minority. Two starts are equivalent when every request word gives the same legality and sensor readings. -/
section JunctionTransport
variable {V : Type} [DecidableEq V]
/-- One request, from the crossing (2a−b, a) mod 4 in the normalized frame. -/
def jmove (e : V × V) (s : V × (V → Bool)) : V × (V → Bool) :=
  if s.1 = e.1 then (e.2, fun z => if z = e.1 then !s.2 e.2 else s.2 z)
  else if s.1 = e.2 then (e.1, fun z => if z = e.2 then s.2 e.1 else s.2 z)
  else s
/-- The same request carrying a difference pattern: nothing flips, since a flip changes both starts alike. -/
def dmove (e : V × V) (s : V × (V → Bool)) : V × (V → Bool) :=
  if s.1 = e.1 then (e.2, fun z => if z = e.1 then s.2 e.2 else s.2 z)
  else if s.1 = e.2 then (e.1, fun z => if z = e.2 then s.2 e.1 else s.2 z)
  else s
def jrun (w : List (V × V)) (s : V × (V → Bool)) : V × (V → Bool) := w.foldl (fun s e => jmove e s) s
def drun (w : List (V × V)) (s : V × (V → Bool)) : V × (V → Bool) := w.foldl (fun s e => dmove e s) s
def legalAt (x : V) (e : V × V) : Bool := decide (x = e.1 ∨ x = e.2)
def reading (s : V × (V → Bool)) (σ : V × V) : Bool :=
  if s.1 = σ.1 ∨ s.1 = σ.2 then false else decide (s.2 σ.1 = s.2 σ.2)
/-- Two starts are equivalent: every word of requests gives the same legality of every request and the same reading of
    every sensor. -/
def JEquiv (es sensors : List (V × V)) (s s' : V × (V → Bool)) : Prop :=
  ∀ w : List (V × V), (∀ e ∈ w, e ∈ es) →
    (∀ e ∈ es, legalAt (jrun w s).1 e = legalAt (jrun w s').1 e) ∧
    (∀ σ ∈ sensors, reading (jrun w s) σ = reading (jrun w s') σ)
/-- Transport: two starts with the same minority position keep the same position, and their bit difference is
    carried exactly by the flip-free moves. -/
theorem transport_difference : ∀ (w : List (V × V)) (x : V) (β₁ β₂ : V → Bool),
    (jrun w (x, β₁)).1 = (drun w (x, fun z => xor (β₁ z) (β₂ z))).1 ∧
    (jrun w (x, β₂)).1 = (drun w (x, fun z => xor (β₁ z) (β₂ z))).1 ∧
    ∀ z, xor ((jrun w (x, β₁)).2 z) ((jrun w (x, β₂)).2 z) = (drun w (x, fun z => xor (β₁ z) (β₂ z))).2 z := by
  intro w
  induction w with
  | nil => intro x β₁ β₂; exact ⟨rfl, rfl, fun z => rfl⟩
  | cons e w ih =>
    intro x β₁ β₂
    show (jrun w (jmove e (x, β₁))).1 = (drun w (dmove e (x, _))).1 ∧
      (jrun w (jmove e (x, β₂))).1 = (drun w (dmove e (x, _))).1 ∧
      ∀ z, xor ((jrun w (jmove e (x, β₁))).2 z) ((jrun w (jmove e (x, β₂))).2 z) = (drun w (dmove e (x, _))).2 z
    unfold jmove dmove
    simp only
    by_cases h1 : x = e.1
    · simp only [h1, if_true]
      have := ih e.2 (fun z => if z = e.1 then !β₁ e.2 else β₁ z) (fun z => if z = e.1 then !β₂ e.2 else β₂ z)
      have hfun : (fun z => xor (if z = e.1 then !β₁ e.2 else β₁ z) (if z = e.1 then !β₂ e.2 else β₂ z)) =
          (fun z => if z = e.1 then xor (β₁ e.2) (β₂ e.2) else xor (β₁ z) (β₂ z)) := by
        funext z; by_cases hz : z = e.1 <;> simp [hz]
      rw [hfun] at this; exact this
    · simp only [h1, if_false]
      by_cases h2 : x = e.2
      · simp only [h2, if_true]
        have := ih e.1 (fun z => if z = e.2 then β₁ e.1 else β₁ z) (fun z => if z = e.2 then β₂ e.1 else β₂ z)
        have hfun : (fun z => xor (if z = e.2 then β₁ e.1 else β₁ z) (if z = e.2 then β₂ e.1 else β₂ z)) =
            (fun z => if z = e.2 then xor (β₁ e.1) (β₂ e.1) else xor (β₁ z) (β₂ z)) := by
          funext z; by_cases hz : z = e.2 <;> simp [hz]
        rw [hfun] at this; exact this
      · simp only [h2, if_false]
        exact ih x β₁ β₂
/-- The Junction Theorem's reduction: two starts with the same minority position are equivalent exactly when their bit
    difference, carried along any request word, agrees at the two ends of every sensor not touching the minority. -/
theorem junction_reduction (es sensors : List (V × V)) (x : V) (β₁ β₂ : V → Bool) :
    JEquiv es sensors (x, β₁) (x, β₂) ↔
    ∀ w : List (V × V), (∀ e ∈ w, e ∈ es) → ∀ σ ∈ sensors,
      (drun w (x, fun z => xor (β₁ z) (β₂ z))).1 ≠ σ.1 → (drun w (x, fun z => xor (β₁ z) (β₂ z))).1 ≠ σ.2 →
      (drun w (x, fun z => xor (β₁ z) (β₂ z))).2 σ.1 = (drun w (x, fun z => xor (β₁ z) (β₂ z))).2 σ.2 := by
  constructor
  · intro h w hw σ hσ hu hv
    have hr := (h w hw).2 σ hσ
    obtain ⟨e1, e2, e3⟩ := transport_difference w x β₁ β₂
    unfold reading at hr
    rw [e1, e2] at hr
    simp only [hu, hv, or_self, if_false] at hr
    rw [← e3, ← e3]
    revert hr
    cases (jrun w (x, β₁)).2 σ.1 <;> cases (jrun w (x, β₁)).2 σ.2 <;>
      cases (jrun w (x, β₂)).2 σ.1 <;> cases (jrun w (x, β₂)).2 σ.2 <;> simp
  · intro h w hw
    obtain ⟨e1, e2, e3⟩ := transport_difference w x β₁ β₂
    refine ⟨fun e _ => by rw [e1, e2], fun σ hσ => ?_⟩
    unfold reading
    rw [e1, e2]
    by_cases hu : (drun w (x, fun z => xor (β₁ z) (β₂ z))).1 = σ.1
    · simp [hu]
    · by_cases hv : (drun w (x, fun z => xor (β₁ z) (β₂ z))).1 = σ.2
      · simp [hv]
      · simp only [hu, hv, or_self, if_false]
        have := h w hw σ hσ hu hv
        rw [← e3, ← e3] at this
        revert this
        cases (jrun w (x, β₁)).2 σ.1 <;> cases (jrun w (x, β₁)).2 σ.2 <;>
          cases (jrun w (x, β₂)).2 σ.1 <;> cases (jrun w (x, β₂)).2 σ.2 <;> simp
theorem drun_append (w1 w2 : List (V × V)) (s : V × (V → Bool)) : drun (w1 ++ w2) s = drun w2 (drun w1 s) :=
  List.foldl_append _ _ _ _
def jupd (δ : V → Bool) (a : V) (c : Bool) : V → Bool := fun z => if z = a then c else δ z
/-- Adjacent sites: distinct, and joined by a named request in either orientation. -/
def JAdj (es : List (V × V)) (a b : V) : Prop := a ≠ b ∧ ((a, b) ∈ es ∨ (b, a) ∈ es)
omit [DecidableEq V] in
theorem jadj_symm (es : List (V × V)) (a b : V) (h : JAdj es a b) : JAdj es b a :=
  ⟨fun e => h.1 e.symm, h.2.symm⟩
/-- One step of the vacancy from a to an adjacent b: the token at b moves to a. The pivot does not matter. -/
theorem dstep (es : List (V × V)) (a b : V) (h : JAdj es a b) :
    ∃ e ∈ es, ∀ δ : V → Bool, dmove e (a, δ) = (b, jupd δ a (δ b)) := by
  obtain ⟨hne, h | h⟩ := h
  · exact ⟨(a, b), h, fun δ => by simp [dmove]; rfl⟩
  · exact ⟨(b, a), h, fun δ => by simp [dmove, hne]; rfl⟩
/-- A walk of the vacancy: a list of sites, each adjacent to the one before. -/
def JWalk (es : List (V × V)) : V → List V → Prop
  | _, [] => True
  | a, b :: l => JAdj es a b ∧ JWalk es b l
def lastV : V → List V → V
  | a, [] => a
  | _, b :: l => lastV b l
def walkPat : (V → Bool) → V → List V → (V → Bool)
  | δ, _, [] => δ
  | δ, a, b :: l => walkPat (jupd δ a (δ b)) b l
theorem walk_word (es : List (V × V)) : ∀ (l : List V) (a : V), JWalk es a l →
    ∃ w : List (V × V), (∀ e ∈ w, e ∈ es) ∧ ∀ δ, drun w (a, δ) = (lastV a l, walkPat δ a l)
  | [], a, _ => ⟨[], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩
  | b :: l, a, hc => by
    obtain ⟨e, he, hstep⟩ := dstep es a b hc.1
    obtain ⟨w, hw, hrun⟩ := walk_word es l b hc.2
    refine ⟨e :: w, fun x hx => ?_, fun δ => ?_⟩
    · cases List.mem_cons.mp hx with
      | inl h => exact h ▸ he
      | inr h => exact hw x h
    · show drun w (dmove e (a, δ)) = _
      rw [hstep δ]; exact hrun _
omit [DecidableEq V] in
theorem walk_append (es : List (V × V)) : ∀ (m : List V) (a b : V), JWalk es a m → JAdj es (lastV a m) b →
    JWalk es a (m ++ [b])
  | [], _, _, _, h => ⟨h, trivial⟩
  | c :: m, _, b, hw, h => ⟨hw.1, walk_append es m c b hw.2 h⟩
omit [DecidableEq V] in
theorem lastV_append : ∀ (m : List V) (a b : V), lastV a (m ++ [b]) = b
  | [], _, _ => rfl
  | c :: m, _, b => lastV_append m c b
theorem walkPat_off : ∀ (l : List V) (a : V) (δ : V → Bool) (z : V), z ∉ a :: l → walkPat δ a l z = δ z
  | [], _, _, _, _ => rfl
  | b :: l, a, δ, z, hz => by
    show walkPat (jupd δ a (δ b)) b l z = δ z
    have h1 : z ≠ a := fun e => hz (e ▸ List.mem_cons_self z _)
    have h2 : z ∉ b :: l := fun h => hz (List.mem_cons_of_mem a h)
    rw [walkPat_off l b _ z h2]; simp [jupd, h1]
/-- Walking the vacancy along a simple path a, m, b shifts each token one place back along it. -/
theorem walk_shift : ∀ (m : List V) (a b : V) (δ : V → Bool), (a :: (m ++ [b])).Nodup →
    (a :: m).map (walkPat δ a (m ++ [b])) = (m ++ [b]).map δ
  | [], a, b, δ, _ => by simp [walkPat, jupd]
  | c :: m, a, b, δ, hn => by
    have hn' := List.nodup_cons.mp hn
    have hW : walkPat δ a ((c :: m) ++ [b]) = walkPat (jupd δ a (δ c)) c (m ++ [b]) := rfl
    rw [hW]
    show walkPat (jupd δ a (δ c)) c (m ++ [b]) a :: (c :: m).map (walkPat (jupd δ a (δ c)) c (m ++ [b])) =
      δ c :: (m ++ [b]).map δ
    rw [walkPat_off (m ++ [b]) c _ a hn'.1, walk_shift m c b _ hn'.2]
    have ha : a ∉ m ++ [b] := fun h => hn'.1 (List.mem_cons_of_mem c h)
    have e1 : jupd δ a (δ c) a = δ c := by simp [jupd]
    rw [e1]
    congr 1
    apply List.map_congr_left
    intro z hz
    have : z ≠ a := fun e => ha (e ▸ hz)
    simp [jupd, this]
omit [DecidableEq V] in
theorem nodup_last_not_mem : ∀ (m : List V) (b : V), (m ++ [b]).Nodup → b ∉ m
  | [], _, _ => List.not_mem_nil _
  | c :: m, b, hn => by
    have hn' := List.nodup_cons.mp hn
    intro hb
    cases List.mem_cons.mp hb with
    | inl e => exact hn'.1 (e ▸ List.mem_append_right m (List.mem_singleton_self b))
    | inr h => exact nodup_last_not_mem m b hn'.2 h
/-- One lap: walk a, m, b and close the cycle back to a. -/
def lapPat (δ : V → Bool) (a : V) (m : List V) (b : V) : V → Bool :=
  jupd (walkPat δ a (m ++ [b])) b (walkPat δ a (m ++ [b]) a)
theorem lap_word (es : List (V × V)) (a b : V) (m : List V) (hw : JWalk es a (m ++ [b])) (hba : JAdj es b a) :
    ∃ w : List (V × V), (∀ e ∈ w, e ∈ es) ∧ ∀ δ, drun w (a, δ) = (a, lapPat δ a m b) := by
  obtain ⟨w1, hw1, hr1⟩ := walk_word es (m ++ [b]) a hw
  obtain ⟨e, he, hstep⟩ := dstep es b a hba
  refine ⟨w1 ++ [e], fun x hx => ?_, fun δ => ?_⟩
  · rcases List.mem_append.mp hx with h | h
    · exact hw1 x h
    · rw [List.mem_singleton.mp h]; exact he
  · rw [drun_append, hr1, lastV_append]
    show dmove e (b, _) = _
    rw [hstep]; rfl
theorem lap_off (δ : V → Bool) (a b : V) (m : List V) (z : V) (hz : z ∉ a :: (m ++ [b])) :
    lapPat δ a m b z = δ z := by
  have hb : z ≠ b := fun e => hz (List.mem_cons_of_mem a (List.mem_append_right m (List.mem_singleton.mpr e)))
  simp only [lapPat, jupd, hb, if_false]
  exact walkPat_off _ a δ z hz
/-- After a lap the tokens on the cycle are rotated by one place. -/
theorem lap_shift (δ : V → Bool) (a b h : V) (m t : List V) (hn : (a :: (m ++ [b])).Nodup) (hht : m ++ [b] = h :: t) :
    (m ++ [b]).map (lapPat δ a m b) = t.map δ ++ [δ h] ∧ lapPat δ a m b b = δ h := by
  have hs := walk_shift m a b δ hn
  rw [show (m ++ [b]).map δ = (h :: t).map δ by rw [hht]] at hs
  simp only [List.map_cons] at hs
  have hbm : b ∉ m := nodup_last_not_mem m b (List.nodup_cons.mp hn).2
  have e1 : lapPat δ a m b b = δ h := by simp only [lapPat, jupd, if_true]; exact (List.cons.inj hs).1
  refine ⟨?_, e1⟩
  rw [List.map_append, ← (List.cons.inj hs).2]
  simp only [List.map_cons, List.map_nil, e1]
  congr 1
  apply List.map_congr_left
  intro z hz
  have : z ≠ b := fun e => hbm (e ▸ hz)
  simp [lapPat, jupd, this]
/-- A difference pattern is invisible: along every word, every sensor clear of the vacancy reads the same on both starts. -/
def JInv (es S : List (V × V)) (x : V) (δ : V → Bool) : Prop :=
  ∀ w : List (V × V), (∀ e ∈ w, e ∈ es) → ∀ σ ∈ S,
    (drun w (x, δ)).1 ≠ σ.1 → (drun w (x, δ)).1 ≠ σ.2 → (drun w (x, δ)).2 σ.1 = (drun w (x, δ)).2 σ.2
theorem jinv_run (es S : List (V × V)) (x y : V) (δ δ' : V → Bool) (h : JInv es S x δ) (w : List (V × V))
    (hw : ∀ e ∈ w, e ∈ es) (hr : drun w (x, δ) = (y, δ')) : JInv es S y δ' := by
  intro w2 hw2 σ hσ
  have e : drun (w ++ w2) (x, δ) = drun w2 (y, δ') := by rw [drun_append, hr]
  have := h (w ++ w2) (fun e he => by
    rcases List.mem_append.mp he with h1 | h1
    · exact hw e h1
    · exact hw2 e h1) σ hσ
  rw [e] at this; exact this
/-- The sensor σ joins a and s, in either order. -/
def SPair (σ : V × V) (a s : V) : Prop := (σ.1 = a ∧ σ.2 = s) ∨ (σ.1 = s ∧ σ.2 = a)
theorem read_now (es S : List (V × V)) (y : V) (δ : V → Bool) (h : JInv es S y δ) (σ : V × V) (hσ : σ ∈ S)
    (a s : V) (hp : SPair σ a s) (hya : y ≠ a) (hys : y ≠ s) : δ a = δ s := by
  have := h [] (fun _ h => absurd h (List.not_mem_nil _)) σ hσ
  simp only [drun, List.foldl] at this
  rcases hp with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [h1, h2] at this; exact this hya hys
  · rw [h1, h2] at this; exact (this hys hya).symm
/-- The first comparison: with the vacancy at a and a sensor from a to s, one step to h brings h's token to a. -/
theorem first_step (es S : List (V × V)) (a s h : V) (δ : V → Bool) (hinv : JInv es S a δ) (σ : V × V) (hσ : σ ∈ S)
    (hp : SPair σ a s) (has : a ≠ s) (hah : JAdj es a h) (hhs : h ≠ s) : δ h = δ s := by
  obtain ⟨e, he, hstep⟩ := dstep es a h hah
  have hi := jinv_run es S a h δ _ hinv [e] (fun x hx => by rw [List.mem_singleton.mp hx]; exact he) (hstep δ)
  have := read_now es S h _ hi σ hσ a s hp (fun e => hah.1 e.symm) hhs
  simp only [jupd, if_true, has.symm, if_false] at this
  simpa using this
/-- The lap argument: repeating "one lap, then one step" compares, in turn, every token of the cycle with the
    sensor's other end. -/
theorem lap_core (es S : List (V × V)) (a b s h : V) (m t : List V)
    (hn : (a :: (m ++ [b])).Nodup) (hw : JWalk es a (m ++ [b])) (hba : JAdj es b a) (hht : m ++ [b] = h :: t)
    (σ : V × V) (hσ : σ ∈ S) (hp : SPair σ a s) (has : a ≠ s) (hF : h ≠ s)
    (hG : ∀ δ, JInv es S a δ → lapPat δ a m b s = δ s) :
    ∀ δ, JInv es S a δ → ∀ z ∈ m ++ [b], δ z = δ s := by
  have hah : JAdj es a h := by rw [hht] at hw; exact hw.1
  have F : ∀ δ, JInv es S a δ → δ h = δ s := fun δ hi => first_step es S a s h δ hi σ hσ hp has hah hF
  obtain ⟨w, hwes, hrun⟩ := lap_word es a b m hw hba
  have hlen : (m ++ [b]).length = t.length + 1 := by rw [hht]; rfl
  have Q : ∀ j, j ≤ (m ++ [b]).length → ∀ δ, JInv es S a δ → ∀ z ∈ (m ++ [b]).take j, δ z = δ s := by
    intro j
    induction j with
    | zero => intro _ δ _ z hz; simp at hz
    | succ j ih =>
      intro hj δ hi z hz
      have hi2 := jinv_run es S a a δ _ hi w hwes (hrun δ)
      have ih2 := ih (by omega) _ hi2
      rw [hht, List.take_succ_cons] at hz
      cases List.mem_cons.mp hz with
      | inl e => rw [e]; exact F δ hi
      | inr hz2 =>
        have hm : δ z ∈ (List.take j (m ++ [b])).map (lapPat δ a m b) := by
          rw [List.map_take, (lap_shift δ a b h m t hn hht).1, List.take_append_of_le_length (by simp; omega),
            ← List.map_take]
          exact List.mem_map.mpr ⟨z, hz2, rfl⟩
        obtain ⟨z', hz', e⟩ := List.mem_map.mp hm
        rw [← e, ih2 z' hz', hG δ hi]
  intro δ hi z hz
  exact Q _ (Nat.le_refl _) δ hi z (by rw [List.take_length]; exact hz)
/-- The block structure of a connected graph, as the source's proof uses it. For a vacancy x, blk x z names the block
    whose non-entrance sites include z ("each block B has a unique entrance e_B ... The sites B minus e_B partition all
    sites except x"). These are standard facts of block decompositions; cyc is Whitney's theorem (in a block with three
    or more sites, an edge and any third site lie on a common cycle). They are supplied, not proved here. -/
structure JBlocks (es : List (V × V)) (K : Type) where
  mem : K → V → Prop
  blk : V → V → K
  tok_mem : ∀ x z, z ≠ x → mem (blk x z) z
  ent_self : ∀ x C z, mem C x → mem C z → z ≠ x → blk x z = C
  ent_keep : ∀ x y, JAdj es x y → ∀ z, z ≠ x → z ≠ y → blk y z = blk x z
  adj_mem : ∀ x y, JAdj es x y → mem (blk x y) x
  meet : ∀ C C', C ≠ C' → ∀ a b, mem C a → mem C' a → mem C b → mem C' b → a = b
  nbr : ∀ C a z, mem C a → mem C z → z ≠ a → ∃ b, mem C b ∧ JAdj es a b
  cyc : ∀ C a b, mem C a → mem C b → JAdj es a b → ∀ w, mem C w → w ≠ a → w ≠ b →
    ∃ m : List V, (a :: (m ++ [b])).Nodup ∧ JWalk es a (m ++ [b]) ∧ w ∈ m ∧ ∀ y ∈ m, mem C y
variable {es S : List (V × V)} {K : Type} (G : JBlocks es K)
omit [DecidableEq V] in
/-- "A step in B changes only its own entrance and moves one of its tokens from the new entrance to the old one." -/
theorem blk_swap (x y : V) (h : JAdj es x y) : G.blk y x = G.blk x y :=
  G.ent_self y _ x (G.tok_mem x y (fun e => h.1 e.symm)) (G.adj_mem x y h) h.1
/-- The tokens a sensor can ever see, for vacancy x: those whose block contains an end of the sensor. -/
def TokP (x : V) (σ : V × V) (z : V) : Prop := z ≠ x ∧ (G.mem (G.blk x z) σ.1 ∨ G.mem (G.blk x z) σ.2)
def JConst (x : V) (σ : V × V) (δ : V → Bool) : Prop :=
  ∀ z z', TokP G x σ z → TokP G x σ z' → δ z = δ z'
theorem tok_fw (x y : V) (h : JAdj es x y) (σ : V × V) (δ : V → Bool) (z : V) (hz : TokP G y σ z) :
    ∃ z₀, TokP G x σ z₀ ∧ jupd δ x (δ y) z = δ z₀ := by
  by_cases hzx : z = x
  · subst hzx
    refine ⟨y, ⟨fun e => h.1 e.symm, ?_⟩, by simp [jupd]⟩
    rw [← blk_swap G z y h]; exact hz.2
  · have hzy : z ≠ y := hz.1
    refine ⟨z, ⟨hzx, ?_⟩, by simp [jupd, hzx]⟩
    rw [← G.ent_keep x y h z hzx hzy]; exact hz.2
theorem tok_pb (x y : V) (h : JAdj es x y) (σ : V × V) (δ : V → Bool) (z : V) (hz : TokP G x σ z) :
    ∃ z₁, TokP G y σ z₁ ∧ δ z = jupd δ x (δ y) z₁ := by
  by_cases hzy : z = y
  · subst hzy
    refine ⟨x, ⟨h.1, ?_⟩, by simp [jupd]⟩
    rw [blk_swap G x z h]; exact hz.2
  · have hzx : z ≠ x := hz.1
    refine ⟨z, ⟨hzy, ?_⟩, by simp [jupd, hzx]⟩
    rw [G.ent_keep x y h z hzx hzy]; exact hz.2
theorem const_fw (x y : V) (h : JAdj es x y) (σ : V × V) (δ : V → Bool) (hc : JConst G x σ δ) :
    JConst G y σ (jupd δ x (δ y)) := by
  intro z z' hz hz'
  obtain ⟨a, ha, ea⟩ := tok_fw G x y h σ δ z hz
  obtain ⟨b, hb, eb⟩ := tok_fw G x y h σ δ z' hz'
  rw [ea, eb]; exact hc a b ha hb
theorem const_pb (x y : V) (h : JAdj es x y) (σ : V × V) (δ : V → Bool) (hc : JConst G y σ (jupd δ x (δ y))) :
    JConst G x σ δ := by
  intro z z' hz hz'
  obtain ⟨a, ha, ea⟩ := tok_pb G x y h σ δ z hz
  obtain ⟨b, hb, eb⟩ := tok_pb G x y h σ δ z' hz'
  rw [ea, eb]; exact hc a b ha hb
theorem const_walk_pb (σ : V × V) : ∀ (l : List V) (x : V) (δ : V → Bool), JWalk es x l →
    JConst G (lastV x l) σ (walkPat δ x l) → JConst G x σ δ
  | [], _, _, _, h => h
  | b :: l, x, δ, hw, h => const_pb G x b hw.1 σ δ (const_walk_pb σ l b _ hw.2 h)
/-- Token confinement and the collisions: a pattern constant on each sensor's tokens stays so along every word, so
    no sensor ever tells the two starts apart. -/
theorem junction_collision (hes : ∀ e ∈ es, e.1 ≠ e.2) (x : V) (δ : V → Bool)
    (hc : ∀ σ ∈ S, JConst G x σ δ) : JInv es S x δ := by
  have step : ∀ (e : V × V), e ∈ es → ∀ (y : V) (d : V → Bool), (∀ σ ∈ S, JConst G y σ d) →
      ∀ σ ∈ S, JConst G (dmove e (y, d)).1 σ (dmove e (y, d)).2 := by
    intro e he y d hd σ hσ
    have hne := hes e he
    by_cases h1 : y = e.1
    · have hA : JAdj es y e.2 := ⟨by rw [h1]; exact hne, Or.inl (by rw [h1]; exact he)⟩
      have : dmove e (y, d) = (e.2, jupd d y (d e.2)) := by simp [dmove, h1]; rfl
      rw [this]; exact const_fw G y e.2 hA σ d (hd σ hσ)
    · by_cases h2 : y = e.2
      · have hA : JAdj es y e.1 := ⟨by rw [h2]; exact fun e' => hne e'.symm, Or.inr (by rw [h2]; exact he)⟩
        have : dmove e (y, d) = (e.1, jupd d y (d e.1)) := by
          simp only [dmove]; rw [if_neg h1, if_pos h2]; subst h2; rfl
        rw [this]; exact const_fw G y e.1 hA σ d (hd σ hσ)
      · have : dmove e (y, d) = (y, d) := by simp [dmove, h1, h2]
        rw [this]; exact hd σ hσ
  have run : ∀ (w : List (V × V)), (∀ e ∈ w, e ∈ es) → ∀ (y : V) (d : V → Bool), (∀ σ ∈ S, JConst G y σ d) →
      ∀ σ ∈ S, JConst G (drun w (y, d)).1 σ (drun w (y, d)).2 := by
    intro w
    induction w with
    | nil => intro _ y d hd; exact hd
    | cons e w ih =>
      intro hw y d hd
      show ∀ σ ∈ S, JConst G (drun w (dmove e (y, d))).1 σ (drun w (dmove e (y, d))).2
      have := step e (hw e (List.mem_cons_self e w)) y d hd
      exact ih (fun x hx => hw x (List.mem_cons_of_mem e hx)) _ _ this
  intro w hw σ hσ h1 h2
  have hc2 := run w hw x δ hc σ hσ
  exact hc2 σ.1 σ.2 ⟨fun e => h1 e.symm, Or.inl (G.tok_mem _ σ.1 (fun e => h1 e.symm))⟩
    ⟨fun e => h2 e.symm, Or.inr (G.tok_mem _ σ.2 (fun e => h2 e.symm))⟩
omit [DecidableEq V] in
theorem split_last (m : List V) (b : V) : ∃ h t, m ++ [b] = h :: t := by
  cases m with
  | nil => exact ⟨b, [], rfl⟩
  | cons c m' => exact ⟨c, m' ++ [b], rfl⟩
/-- A block at the vacancy a that does not contain the sensor's other end s: every token of the block is compared
    with s ("Each token in C can be brought to u, while v is unchanged"). -/
theorem out_block (a s : V) (σ : V × V) (hσ : σ ∈ S) (hp : SPair σ a s) (has : a ≠ s) (C : K)
    (hCa : G.mem C a) (hCs : ¬ G.mem C s) (z : V) (hCz : G.mem C z) (hza : z ≠ a)
    (δ : V → Bool) (hi : JInv es S a δ) : δ z = δ s := by
  obtain ⟨b, hCb, hab⟩ := G.nbr C a z hCa hCz hza
  have hbs : b ≠ s := fun e => hCs (e ▸ hCb)
  by_cases hzb : z = b
  · rw [hzb]; exact first_step es S a s b δ hi σ hσ hp has hab hbs
  · obtain ⟨m, hn, hw, hzm, hmC⟩ := G.cyc C a b hCa hCb hab z hCz hza hzb
    obtain ⟨h, t, hht⟩ := split_last m b
    have hmemC : ∀ y ∈ m ++ [b], G.mem C y := by
      intro y hy
      rcases List.mem_append.mp hy with h1 | h1
      · exact hmC y h1
      · rw [List.mem_singleton.mp h1]; exact hCb
    have hsout : s ∉ a :: (m ++ [b]) := by
      intro hm
      cases List.mem_cons.mp hm with
      | inl e => exact has e.symm
      | inr e => exact hCs (hmemC s e)
    have hF : h ≠ s := fun e => hCs (e ▸ hmemC h (by rw [hht]; exact List.mem_cons_self h t))
    exact lap_core es S a b s h m t hn hw (jadj_symm es a b hab) hht σ hσ hp has hF
      (fun δ' _ => lap_off δ' a b m s hsout) δ hi z (List.mem_append_left _ hzm)
/-- The sensor's own block: a cycle through the sensor edge and any third site of the block compares all its tokens
    ("A full lap cyclically permutes the other tokens of the cycle. Repeating the lap and first step gives a connected
    cycle of comparisons on those tokens."). -/
theorem same_block (a s : V) (σ : V × V) (hσ : σ ∈ S) (hp : SPair σ a s) (has : JAdj es a s) (C : K)
    (hCa : G.mem C a) (hCs : G.mem C s) (z : V) (hCz : G.mem C z) (hza : z ≠ a) (hzs : z ≠ s)
    (δ : V → Bool) (hi : JInv es S a δ) : δ z = δ s := by
  obtain ⟨m, hn, hw, hzm, _⟩ := G.cyc C a s hCa hCs has z hCz hza hzs
  obtain ⟨h, t, hht⟩ := split_last m s
  have hsm : s ∉ m := nodup_last_not_mem m s (List.nodup_cons.mp hn).2
  have hhm : h ∈ m := by
    cases m with
    | nil => exact absurd hzm (List.not_mem_nil z)
    | cons c m' => cases hht; exact List.mem_cons_self _ _
  have hF : h ≠ s := fun e => hsm (e ▸ hhm)
  have hah : JAdj es a h := by rw [hht] at hw; exact hw.1
  exact lap_core es S a s s h m t hn hw (jadj_symm es a s has) hht σ hσ hp has.1 hF
    (fun δ' hi' => by
      rw [(lap_shift δ' a s h m t hn hht).2]
      exact first_step es S a s h δ' hi' σ hσ hp has.1 hah hF) δ hi z (List.mem_append_left _ hzm)
/-- With the vacancy at one end of a sensor, every token it can ever see is compared with its other end. -/
theorem pos_core (σ : V × V) (hσ : σ ∈ S) (hsens : JAdj es σ.1 σ.2) (δ : V → Bool) (hi : JInv es S σ.1 δ)
    (z : V) (hz : TokP G σ.1 σ z) : δ z = δ σ.2 := by
  have hp : SPair σ σ.1 σ.2 := Or.inl ⟨rfl, rfl⟩
  have hzu : z ≠ σ.1 := hz.1
  have hCz := G.tok_mem σ.1 z hzu
  by_cases hCu : G.mem (G.blk σ.1 z) σ.1
  · by_cases hCv : G.mem (G.blk σ.1 z) σ.2
    · by_cases hzv : z = σ.2
      · rw [hzv]
      · exact same_block G σ.1 σ.2 σ hσ hp hsens _ hCu hCv z hCz hzu hzv δ hi
    · exact out_block G σ.1 σ.2 σ hσ hp hsens.1 _ hCu hCv z hCz hzu δ hi
  · have hCv : G.mem (G.blk σ.1 z) σ.2 := by
      rcases hz.2 with h | h
      · exact absurd h hCu
      · exact h
    by_cases hzv : z = σ.2
    · rw [hzv]
    · obtain ⟨e, he, hstep⟩ := dstep es σ.1 σ.2 hsens
      have hi2 := jinv_run es S σ.1 σ.2 δ _ hi [e] (fun x hx => by rw [List.mem_singleton.mp hx]; exact he) (hstep δ)
      have := out_block G σ.2 σ.1 σ hσ (Or.inr ⟨rfl, rfl⟩) (fun e => hsens.1 e.symm) _ hCv hCu z hCz hzv _ hi2
      simpa [jupd, hzu] using this
/-- Every sensor sees all the tokens of its blocks: an invisible pattern is constant on them. -/
theorem junction_seen (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (x : V) (δ : V → Bool) (hi : JInv es S x δ) :
    ∀ σ ∈ S, JConst G x σ δ := by
  intro σ hσ
  obtain ⟨l, hw, hl⟩ := hconn x σ.1
  obtain ⟨w, hwes, hrun⟩ := walk_word es l x hw
  have hi2 := jinv_run es S x _ δ _ hi w hwes (hrun δ)
  rw [hl] at hi2
  apply const_walk_pb G σ l x δ hw
  rw [hl]
  intro z z' hz hz'
  rw [pos_core G σ hσ (hsens σ hσ) _ hi2 z hz, pos_core G σ hσ (hsens σ hσ) _ hi2 z' hz']
/-- The Junction Theorem, exact form. Two starts with the same vacancy give the same answer to every request word
    exactly when their bit difference is constant on the tokens each sensor can see: the tokens whose block contains
    an end of that sensor. -/
theorem junction_exact (hes : ∀ e ∈ es, e.1 ≠ e.2) (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (x : V) (β₁ β₂ : V → Bool) :
    JEquiv es S (x, β₁) (x, β₂) ↔ ∀ σ ∈ S, JConst G x σ (fun z => xor (β₁ z) (β₂ z)) := by
  rw [junction_reduction]
  exact ⟨fun h => junction_seen G hsens hconn x _ h, fun h => junction_collision G hes x _ h⟩
omit [DecidableEq V] in
theorem walk_first_nbr (a z : V) (hza : z ≠ a) (l : List V) (hw : JWalk es a l) (hl : lastV a l = z) :
    ∃ b, JAdj es a b := by
  cases l with
  | nil => exact absurd hl.symm hza
  | cons b l' => exact ⟨b, hw.1⟩
/-- "If there are no cut vertices, any one edge suffices." When every edge and every third site lie on a common cycle
    (2-connectivity in Whitney's form), one sensor on any edge recovers every relative state: two starts with the same
    vacancy are equivalent exactly when their bits agree up to common complement. -/
theorem junction_no_cut (hes : ∀ e ∈ es, e.1 ≠ e.2) (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hS : S ≠ [])
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (hcyc : ∀ a b, JAdj es a b → ∀ w, w ≠ a → w ≠ b →
      ∃ m : List V, (a :: (m ++ [b])).Nodup ∧ JWalk es a (m ++ [b]) ∧ w ∈ m)
    (x : V) (β₁ β₂ : V → Bool) :
    JEquiv es S (x, β₁) (x, β₂) ↔ ∀ z z', z ≠ x → z' ≠ x → xor (β₁ z) (β₂ z) = xor (β₁ z') (β₂ z') := by
  let G1 : JBlocks es Unit :=
    { mem := fun _ _ => True, blk := fun _ _ => (), tok_mem := fun _ _ _ => trivial,
      ent_self := fun _ _ _ _ _ _ => rfl, ent_keep := fun _ _ _ _ _ _ => rfl, adj_mem := fun _ _ _ => trivial,
      meet := fun C C' h => absurd rfl h,
      nbr := fun _ a z _ _ hza => by
        obtain ⟨l, hw, hl⟩ := hconn a z
        obtain ⟨b, hb⟩ := walk_first_nbr a z hza l hw hl
        exact ⟨b, trivial, hb⟩,
      cyc := fun _ a b _ _ hab w _ hwa hwb => by
        obtain ⟨m, h1, h2, h3⟩ := hcyc a b hab w hwa hwb
        exact ⟨m, h1, h2, h3, fun _ _ => trivial⟩ }
  rw [junction_exact G1 hes hsens hconn]
  constructor
  · intro h z z' hz hz'
    obtain ⟨σ, hσ⟩ : ∃ σ, σ ∈ S := by
      cases S with
      | nil => exact absurd rfl hS
      | cons σ _ => exact ⟨σ, List.mem_cons_self σ _⟩
    exact h σ hσ z z' ⟨hz, Or.inl trivial⟩ ⟨hz', Or.inl trivial⟩
  · intro h σ _ z z' hz hz'
    exact h z z' hz.1 hz'.1
omit [DecidableEq V] in
theorem walk_enter (T : V → Prop) : ∀ (l : List V) (c : V), JWalk es c l → ¬ T c → T (lastV c l) →
    ∃ p q, JAdj es p q ∧ ¬ T p ∧ T q
  | [], _, _, hc, hl => absurd hl hc
  | b :: l, c, hw, hc, hl => by
    by_cases hb : T b
    · exact ⟨c, b, hw.1, hc, hb⟩
    · exact walk_enter T l b hw.2 hb hl
/-- "The position is determined by the set of legal edges, its star. Distinct stars cannot coincide on a connected
    simple graph with at least three sites." -/
theorem junction_position (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (x x' : V) (hxx : x ≠ x') (β β' : V → Bool) :
    ¬ JEquiv es S (x, β) (x', β') := by
  intro h
  have legal := fun e (he : e ∈ es) => (h [] (fun _ h => absurd h (List.not_mem_nil _))).1 e he
  have key : ∀ p q, JAdj es p q → (q = x ∧ p ≠ x') ∨ (q = x' ∧ p ≠ x) → False := by
    intro p q hpq hcase
    rcases hpq.2 with he | he
    · have := legal (p, q) he
      simp only [jrun, List.foldl, legalAt] at this
      rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · subst h1; simp [h2, Ne.symm hxx, Ne.symm hpq.1] at this <;> first | exact h2 this.symm | exact h2 this
      · subst h1; simp [h2, hxx, Ne.symm hpq.1] at this <;> first | exact h2 this.symm | exact h2 this
    · have := legal (q, p) he
      simp only [jrun, List.foldl, legalAt] at this
      rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · subst h1; simp [h2, Ne.symm hxx, Ne.symm hpq.1] at this <;> first | exact h2 this.symm | exact h2 this
      · subst h1; simp [h2, hxx, Ne.symm hpq.1] at this <;> first | exact h2 this.symm | exact h2 this
  obtain ⟨l, hw, hl⟩ := hconn x x'
  obtain ⟨y, hxy⟩ := walk_first_nbr x x' (Ne.symm hxx) l hw hl
  by_cases hyx : y = x'
  · subst hyx
    obtain ⟨z, hz1, hz2⟩ := h3 x y
    obtain ⟨l2, hw2, hl2⟩ := hconn z x
    obtain ⟨p, q, hpq, hp, hq⟩ := walk_enter (fun v => v = x ∨ v = y) l2 z hw2 (by simp [hz1, hz2]) (Or.inl hl2)
    simp only [not_or] at hp
    rcases hq with hq | hq
    · exact key p q hpq (Or.inl ⟨hq, hp.2⟩)
    · exact key p q hpq (Or.inr ⟨hq, hp.1⟩)
  · exact key y x (jadj_symm es x y hxy) (Or.inl ⟨rfl, hyx⟩)
/-- The Junction Theorem's classification of all starts: two starts are equivalent exactly when the vacancy is the same
    and the bit difference is constant on the tokens each sensor can see. -/
theorem junction_classes (hes : ∀ e ∈ es, e.1 ≠ e.2) (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b)
    (x x' : V) (β₁ β₂ : V → Bool) :
    JEquiv es S (x, β₁) (x', β₂) ↔ x = x' ∧ ∀ σ ∈ S, JConst G x σ (fun z => xor (β₁ z) (β₂ z)) := by
  constructor
  · intro h
    by_cases hx : x = x'
    · subst hx; exact ⟨rfl, (junction_exact G hes hsens hconn x β₁ β₂).mp h⟩
    · exact absurd h (junction_position hconn h3 x x' hx β₁ β₂)
  · intro ⟨hx, hc⟩
    subst hx; exact (junction_exact G hes hsens hconn x β₁ β₂).mpr hc
end JunctionTransport

/-! ## 32. The block structure, built from the graph. A block is a class of edges: two edges are in one block when they
    are the same edge or lie on a common simple cycle (the standard definition, with every bridge a two-site block). -/
section JunctionGraph
theorem nodup_app {Q : Type} : ∀ (A B : List Q), (A ++ B).Nodup ↔ A.Nodup ∧ B.Nodup ∧ ∀ x ∈ A, x ∉ B
  | [], B => by simp
  | a :: A, B => by
    rw [List.cons_append, List.nodup_cons, List.nodup_cons, nodup_app A B]
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      refine ⟨⟨fun h => h1 (List.mem_append_left B h), h2⟩, h3, fun x hx => ?_⟩
      cases List.mem_cons.mp hx with
      | inl e => subst e; exact fun h => h1 (List.mem_append_right A h)
      | inr e => exact h4 x e
    · rintro ⟨⟨h1, h2⟩, h3, h4⟩
      refine ⟨fun h => ?_, h2, h3, fun x hx => h4 x (List.mem_cons_of_mem a hx)⟩
      rcases List.mem_append.mp h with h | h
      · exact h1 h
      · exact h4 a (List.mem_cons_self a A) h
theorem nodup_rev {Q : Type} : ∀ L : List Q, L.reverse.Nodup ↔ L.Nodup
  | [] => Iff.rfl
  | a :: L => by
    rw [List.nodup_cons, List.reverse_cons, nodup_app, nodup_rev L]
    constructor
    · rintro ⟨h1, _, h3⟩
      exact ⟨fun h => h3 a (List.mem_reverse.mpr h) (List.mem_singleton_self a), h1⟩
    · rintro ⟨h1, h2⟩
      exact ⟨h2, nodup_single a, fun x hx hx' => h1 (List.mem_singleton.mp hx' ▸ List.mem_reverse.mp hx)⟩
theorem nodup_rot {Q : Type} (a : Q) (L : List Q) (h : (a :: L).Nodup) : (L ++ [a]).Nodup := by
  rw [List.nodup_cons] at h
  exact (nodup_app L [a]).mpr ⟨h.2, nodup_single a, fun x hx hx' => h.1 (List.mem_singleton.mp hx' ▸ hx)⟩
theorem concat_inj {Q : Type} (A B : List Q) (x y : Q) (h : A ++ [x] = B ++ [y]) : A = B ∧ x = y := by
  have h2 : (A ++ [x]).reverse = (B ++ [y]).reverse := by rw [h]
  rw [List.reverse_append, List.reverse_append] at h2
  have h3 : x :: A.reverse = y :: B.reverse := h2
  exact ⟨List.reverse_inj.mp (List.cons.inj h3).2, (List.cons.inj h3).1⟩
theorem last_of_suffix {Q : Type} (A Y m : List Q) (y b : Q) (h : A ++ y :: Y = m ++ [b]) :
    ∃ Y0, y :: Y = Y0 ++ [b] := by
  rcases List.eq_nil_or_concat (y :: Y) with h0 | ⟨L, c, hc⟩
  · cases h0
  · rw [List.concat_eq_append] at hc
    rw [hc, ← List.append_assoc] at h
    exact ⟨L, by rw [hc, (concat_inj _ _ _ _ h).2]⟩
theorem first_hit {Q : Type} (T : Q → Prop) : ∀ L : List Q, (∃ x ∈ L, T x) →
    ∃ A y B, L = A ++ y :: B ∧ T y ∧ ∀ x ∈ A, ¬ T x
  | [], ⟨x, hx, _⟩ => absurd hx (List.not_mem_nil x)
  | a :: L, ⟨x, hx, hT⟩ => by
    by_cases ha : T a
    · exact ⟨[], a, L, rfl, ha, fun _ h => absurd h (List.not_mem_nil _)⟩
    · have : ∃ x ∈ L, T x := by
        cases List.mem_cons.mp hx with
        | inl e => exact absurd (e ▸ hT) ha
        | inr e => exact ⟨x, e, hT⟩
      obtain ⟨A, y, B, h1, h2, h3⟩ := first_hit T L this
      refine ⟨a :: A, y, B, by rw [h1]; rfl, h2, fun z hz => ?_⟩
      cases List.mem_cons.mp hz with
      | inl e => exact e ▸ ha
      | inr e => exact h3 z e
variable {V : Type} [DecidableEq V] {es : List (V × V)}
/-- A walk as a whole list: each site adjacent to the next. -/
def Chn (es : List (V × V)) : List V → Prop
  | [] => True
  | [_] => True
  | a :: b :: l => JAdj es a b ∧ Chn es (b :: l)
omit [DecidableEq V] in
theorem chn_walk : ∀ (a : V) (l : List V), Chn es (a :: l) ↔ JWalk es a l
  | a, [] => by simp [Chn, JWalk]
  | a, b :: l => by
    show (JAdj es a b ∧ Chn es (b :: l)) ↔ (JAdj es a b ∧ JWalk es b l)
    rw [chn_walk b l]
omit [DecidableEq V] in
theorem chn_split : ∀ (A : List V) (x : V) (B : List V), Chn es (A ++ x :: B) ↔ Chn es (A ++ [x]) ∧ Chn es (x :: B)
  | [], x, B => by simp [Chn]
  | [a], x, B => by simp [Chn]
  | a :: a' :: A, x, B => by
    show (JAdj es a a' ∧ Chn es ((a' :: A) ++ x :: B)) ↔ (JAdj es a a' ∧ Chn es ((a' :: A) ++ [x])) ∧ Chn es (x :: B)
    rw [chn_split (a' :: A) x B]
    constructor
    · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2⟩, h3⟩
    · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h2, h3⟩
omit [DecidableEq V] in
theorem chn_reverse : ∀ L : List V, Chn es L → Chn es L.reverse
  | [], _ => trivial
  | [_], _ => trivial
  | a :: b :: l, h => by
    have ih := chn_reverse (b :: l) h.2
    rw [List.reverse_cons, List.reverse_cons] at *
    rw [List.append_assoc]
    exact (chn_split (l.reverse) b [a]).mpr ⟨ih, jadj_symm es a b h.1, trivial⟩
/-- c is followed by d somewhere in L. -/
def Cons2 (L : List V) (c d : V) : Prop := ∃ A B, L = A ++ c :: d :: B
/-- c and d are consecutive in L, in either order. -/
def ECons (L : List V) (c d : V) : Prop := Cons2 L c d ∨ Cons2 L d c
omit [DecidableEq V] in
theorem cons2_cons (x y : V) (L : List V) (c d : V) :
    Cons2 (x :: y :: L) c d ↔ (x = c ∧ y = d) ∨ Cons2 (y :: L) c d := by
  constructor
  · rintro ⟨A, B, h⟩
    cases A with
    | nil => simp at h; exact Or.inl ⟨h.1, h.2.1⟩
    | cons a A' => exact Or.inr ⟨A', B, by simp at h; exact h.2⟩
  · rintro (⟨rfl, rfl⟩ | ⟨A, B, h⟩)
    · exact ⟨[], L, rfl⟩
    · exact ⟨x :: A, B, by rw [h]; rfl⟩
omit [DecidableEq V] in
theorem cons2_short (x c d : V) : ¬ Cons2 [x] c d := by
  rintro ⟨A, B, h⟩
  cases A with
  | nil => cases h
  | cons a A' => simp at h
omit [DecidableEq V] in
theorem cons2_mem (L : List V) (c d : V) (h : Cons2 L c d) : c ∈ L ∧ d ∈ L := by
  obtain ⟨A, B, rfl⟩ := h
  exact ⟨List.mem_append_right A (List.mem_cons_self c _),
    List.mem_append_right A (List.mem_cons_of_mem c (List.mem_cons_self d B))⟩
omit [DecidableEq V] in
theorem cons2_chn (L : List V) (c d : V) (hc : Chn es L) (h : Cons2 L c d) : JAdj es c d := by
  obtain ⟨A, B, rfl⟩ := h
  exact ((chn_split A c (d :: B)).mp hc).2.1
omit [DecidableEq V] in
theorem cons2_infix (A B C : List V) (c d : V) (h : Cons2 B c d) : Cons2 (A ++ B ++ C) c d := by
  obtain ⟨X, Y, rfl⟩ := h
  exact ⟨A ++ X, Y ++ C, by simp⟩
omit [DecidableEq V] in
theorem cons2_append_pair : ∀ (M : List V) (x y c d : V),
    Cons2 (M ++ [x, y]) c d ↔ Cons2 (M ++ [x]) c d ∨ (x = c ∧ y = d)
  | [], x, y, c, d => by
    show Cons2 [x, y] c d ↔ Cons2 [x] c d ∨ (x = c ∧ y = d)
    rw [cons2_cons]
    constructor
    · rintro (h | h)
      · exact Or.inr h
      · exact absurd h (cons2_short y c d)
    · rintro (h | h)
      · exact absurd h (cons2_short x c d)
      · exact Or.inl h
  | [m], x, y, c, d => by
    show Cons2 (m :: x :: [y]) c d ↔ Cons2 [m, x] c d ∨ (x = c ∧ y = d)
    rw [cons2_cons m x [y], cons2_cons x y [], cons2_cons m x []]
    constructor
    · rintro (h | h | h)
      · exact Or.inl (Or.inl h)
      · exact Or.inr h
      · exact absurd h (cons2_short y c d)
    · rintro ((h | h) | h)
      · exact Or.inl h
      · exact absurd h (cons2_short x c d)
      · exact Or.inr (Or.inl h)
  | m :: m' :: M, x, y, c, d => by
    show Cons2 (m :: m' :: (M ++ [x, y])) c d ↔ Cons2 (m :: m' :: (M ++ [x])) c d ∨ (x = c ∧ y = d)
    rw [cons2_cons, cons2_cons]
    have ih := cons2_append_pair (m' :: M) x y c d
    have e1 : (m' :: M) ++ [x, y] = m' :: (M ++ [x, y]) := rfl
    have e2 : (m' :: M) ++ [x] = m' :: (M ++ [x]) := rfl
    rw [e1, e2] at ih
    rw [ih]
    constructor
    · rintro (h | h | h)
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h
    · rintro ((h | h) | h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
omit [DecidableEq V] in
theorem cons2_reverse (L : List V) (c d : V) (h : Cons2 L c d) : Cons2 L.reverse d c := by
  obtain ⟨A, B, rfl⟩ := h
  exact ⟨B.reverse, A.reverse, by simp [List.reverse_append]⟩
omit [DecidableEq V] in
theorem cons2_lastV : ∀ (x : V) (A : List V) (z : V) (R : List V), Cons2 (x :: (A ++ z :: R)) (lastV x A) z
  | x, [], z, R => ⟨[], R, rfl⟩
  | x, b :: A, z, R => by
    obtain ⟨X, Y, h⟩ := cons2_lastV b A z R
    exact ⟨x :: X, Y, by show x :: b :: (A ++ z :: R) = x :: (X ++ lastV b A :: z :: Y); rw [← h]⟩
omit [DecidableEq V] in
theorem cons2_of_mem (h0 : V) (L : List V) (x : V) (hx : x ∈ L) : ∃ y, Cons2 (L ++ [h0]) x y := by
  obtain ⟨A, B, rfl⟩ := List.append_of_mem hx
  cases B with
  | nil => exact ⟨h0, A, [], by simp⟩
  | cons b B => exact ⟨b, A, B ++ [h0], by simp⟩
/-- A simple cycle, as a closed walk a, M, a: the sites a and M distinct, at least three of them. -/
def CycW (es : List (V × V)) (a : V) (M : List V) : Prop :=
  (a :: M).Nodup ∧ 2 ≤ M.length ∧ Chn es (a :: (M ++ [a]))
omit [DecidableEq V] in
theorem cyc_rot1 (a t : V) (X : List V) (h : CycW es a (t :: X)) :
    CycW es t (X ++ [a]) ∧ ∀ c d, Cons2 (a :: ((t :: X) ++ [a])) c d ↔ Cons2 (t :: ((X ++ [a]) ++ [t])) c d := by
  obtain ⟨hn, hl, hc⟩ := h
  have h1 : JAdj es a t := hc.1
  have h2 : Chn es (t :: (X ++ [a])) := hc.2
  have e1 : t :: ((X ++ [a]) ++ [t]) = (t :: X) ++ [a, t] := by simp
  refine ⟨⟨nodup_rot a (t :: X) hn, by simp at hl ⊢; omega, ?_⟩, fun c d => ?_⟩
  · rw [e1]
    exact (chn_split (t :: X) a [t]).mpr ⟨h2, h1, trivial⟩
  · have e0 : a :: ((t :: X) ++ [a]) = a :: t :: (X ++ [a]) := rfl
    rw [e0, cons2_cons, e1, cons2_append_pair]
    exact ⟨fun h => h.elim Or.inr Or.inl, fun h => h.elim Or.inr Or.inl⟩
omit [DecidableEq V] in
/-- Rotating a cycle so that a chosen pair of consecutive sites comes first keeps its edges. -/
theorem cyc_rot_first (c d : V) : ∀ (A : List V) (a : V) (M B : List V), CycW es a M →
    a :: (M ++ [a]) = A ++ c :: d :: B →
    ∃ X, CycW es c (d :: X) ∧ ∀ p q, Cons2 (a :: (M ++ [a])) p q ↔ Cons2 (c :: ((d :: X) ++ [c])) p q
  | [], a, M, B, h, e => by
    cases M with
    | nil => exact absurd h.2.1 (by simp)
    | cons t X =>
      have e' : a :: t :: (X ++ [a]) = c :: d :: B := e
      obtain ⟨rfl, e2⟩ := List.cons.inj e'
      obtain ⟨rfl, _⟩ := List.cons.inj e2
      exact ⟨X, h, fun _ _ => Iff.rfl⟩
  | a0 :: A, a, M, B, h, e => by
    have e' := (List.cons.inj e).2
    cases M with
    | nil => exact absurd h.2.1 (by simp)
    | cons t X =>
      obtain ⟨h1, h2⟩ := cyc_rot1 a t X h
      have e3 : t :: ((X ++ [a]) ++ [t]) = A ++ c :: d :: (B ++ [t]) := by
        rw [show t :: ((X ++ [a]) ++ [t]) = ((t :: X) ++ [a]) ++ [t] by simp, e']; simp
      obtain ⟨Y, hY, hp⟩ := cyc_rot_first c d A t (X ++ [a]) (B ++ [t]) h1 e3
      exact ⟨Y, hY, fun p q => (h2 p q).trans (hp p q)⟩
omit [DecidableEq V] in
theorem cyc_rev (a : V) (M : List V) (h : CycW es a M) :
    CycW es a M.reverse ∧ ∀ p q, Cons2 (a :: (M ++ [a])) p q ↔ Cons2 (a :: (M.reverse ++ [a])) q p := by
  obtain ⟨hn, hl, hc⟩ := h
  have er : (a :: (M ++ [a])).reverse = a :: (M.reverse ++ [a]) := by simp [List.reverse_append]
  refine ⟨⟨?_, by simp; exact hl, ?_⟩, fun p q => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [List.nodup_cons] at hn ⊢
    exact ⟨fun h => hn.1 (List.mem_reverse.mp h), (nodup_rev M).mpr hn.2⟩
  · rw [← er]; exact chn_reverse _ hc
  · have := cons2_reverse _ p q h; rwa [er] at this
  · rw [← er] at h
    have := cons2_reverse _ q p h
    rwa [List.reverse_reverse] at this
omit [DecidableEq V] in
/-- A cycle can be started at any of its sites, keeping its edges. -/
theorem cyc_start (a : V) (M : List V) (h : CycW es a M) (x : V) (hx : x ∈ a :: M) :
    ∃ y X, CycW es x (y :: X) ∧ ∀ p q, Cons2 (a :: (M ++ [a])) p q ↔ Cons2 (x :: ((y :: X) ++ [x])) p q := by
  obtain ⟨y, A, B, e⟩ := cons2_of_mem a (a :: M) x hx
  obtain ⟨X, hX, hp⟩ := cyc_rot_first x y A a M B h e
  exact ⟨y, X, hX, hp⟩
omit [DecidableEq V] in
theorem lastV_concat : ∀ (a : V) (l : List V), l ≠ [] → ∃ m, l = m ++ [lastV a l]
  | _, [], h => absurd rfl h
  | _, [_], _ => ⟨[], rfl⟩
  | _, b :: c :: l, _ => by
    obtain ⟨m, hm⟩ := lastV_concat b (c :: l) (List.cons_ne_nil c l)
    exact ⟨b :: m, by show b :: c :: l = b :: (m ++ [lastV b (c :: l)]); rw [← hm]⟩
omit [DecidableEq V] in
theorem lastV_mem : ∀ (a : V) (l : List V), lastV a l ∈ a :: l
  | a, [] => List.mem_cons_self a []
  | a, b :: l => List.mem_cons_of_mem a (lastV_mem b l)
omit [DecidableEq V] in
theorem chn_prefix : ∀ (A B : List V), Chn es (A ++ B) → Chn es A
  | [], _, _ => trivial
  | [_], _, _ => trivial
  | _ :: a' :: A, B, h => ⟨h.1, chn_prefix (a' :: A) B h.2⟩
omit [DecidableEq V] in
theorem chn_tail : ∀ (a : V) (L : List V), Chn es (a :: L) → Chn es L
  | _, [], _ => trivial
  | _, _ :: _, h => h.2
omit [DecidableEq V] in
theorem chn_suffix : ∀ (A B : List V), Chn es (A ++ B) → Chn es B
  | [], _, h => h
  | a :: A, B, h => chn_suffix A B (chn_tail a _ h)
omit [DecidableEq V] in
theorem lastV_split' (a y : V) : ∀ B C : List V, lastV a (B ++ y :: C) = lastV y C
  | [], _ => rfl
  | b :: B, C => lastV_split' b y B C
omit [DecidableEq V] in
theorem rev_lastV (x : V) (m : List V) : ∃ R, (x :: m).reverse = lastV x m :: R := by
  cases m with
  | nil => exact ⟨[], rfl⟩
  | cons b m =>
    obtain ⟨m0, hm⟩ := lastV_concat x (b :: m) (List.cons_ne_nil b m)
    refine ⟨(x :: m0).reverse, ?_⟩
    have e : x :: b :: m = (x :: m0) ++ [lastV x (b :: m)] := by
      show x :: b :: m = x :: (m0 ++ [lastV x (b :: m)]); rw [← hm]
    rw [e]; simp
theorem not_nodup_split {Q : Type} [DecidableEq Q] : ∀ L : List Q, ¬ L.Nodup →
    ∃ A y B C, L = A ++ y :: (B ++ y :: C)
  | [], h => absurd List.nodup_nil h
  | a :: L, h => by
    by_cases ha : a ∈ L
    · obtain ⟨B, C, rfl⟩ := List.append_of_mem ha
      exact ⟨[], a, B, C, rfl⟩
    · have : ¬ L.Nodup := fun hL => h (List.nodup_cons.mpr ⟨ha, hL⟩)
      obtain ⟨A, y, B, C, rfl⟩ := not_nodup_split L this
      exact ⟨a :: A, y, B, C, rfl⟩
/-- Every walk between two distinct sites shortens to a simple path. -/
theorem walk_to_path (x z : V) (hxz : x ≠ z) (n : Nat) : ∀ (l : List V), l.length ≤ n → JWalk es x l →
    lastV x l = z → ∃ m, (x :: (m ++ [z])).Nodup ∧ JWalk es x (m ++ [z]) := by
  induction n with
  | zero =>
    intro l hn _ hl
    have : l = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst this; exact absurd hl hxz
  | succ n ih =>
    intro l hn hw hl
    by_cases hnd : (x :: l).Nodup
    · have hne : l ≠ [] := by rintro rfl; exact hxz hl
      obtain ⟨m, hm⟩ := lastV_concat x l hne
      rw [hl] at hm
      exact ⟨m, hm ▸ hnd, hm ▸ hw⟩
    · obtain ⟨A, y, B, C, e⟩ := not_nodup_split (x :: l) hnd
      rw [← chn_walk] at hw
      cases A with
      | nil =>
        have e' : x :: l = y :: (B ++ y :: C) := e
        obtain ⟨rfl, e2⟩ := List.cons.inj e'
        subst e2
        have hw2 : Chn es (x :: C) := ((chn_split (x :: B) x C).mp hw).2
        apply ih C (by simp at hn; omega) ((chn_walk x C).mp hw2)
        rw [← hl, lastV_split']
      | cons x' A' =>
        have e' : x :: l = x' :: (A' ++ y :: (B ++ y :: C)) := e
        obtain ⟨rfl, e2⟩ := List.cons.inj e'
        subst e2
        have hw' := (chn_split (x :: A') y (B ++ y :: C)).mp hw
        have hw2 : Chn es (y :: C) := ((chn_split (y :: B) y C).mp hw'.2).2
        have hw3 : Chn es ((x :: A') ++ y :: C) := (chn_split (x :: A') y C).mpr ⟨hw'.1, hw2⟩
        apply ih (A' ++ y :: C) (by simp at hn ⊢; omega) ((chn_walk x _).mp hw3)
        rw [← hl, lastV_split', lastV_split', lastV_split']
omit [DecidableEq V] in
theorem two_le_of_ne (M : List V) (p q : V) (hp : p ∈ M) (hq : q ∈ M) (hpq : p ≠ q) : 2 ≤ M.length := by
  match M, hp, hq with
  | [], hp, _ => exact absurd hp (List.not_mem_nil p)
  | [a], hp, hq => exact absurd ((List.mem_singleton.mp hp).trans (List.mem_singleton.mp hq).symm) hpq
  | _ :: _ :: _, _, _ => simp
/-- Two simple paths from x to z end in edges of one block: the same edge, or two edges of one simple cycle. -/
theorem two_paths (x z : V) (m1 m2 : List V)
    (h1 : (x :: (m1 ++ [z])).Nodup) (w1 : JWalk es x (m1 ++ [z]))
    (h2 : (x :: (m2 ++ [z])).Nodup) (w2 : JWalk es x (m2 ++ [z])) :
    lastV x m1 = lastV x m2 ∨ ∃ M, CycW es z M ∧ Cons2 (z :: (M ++ [z])) z (lastV x m1) ∧
      Cons2 (z :: (M ++ [z])) (lastV x m2) z := by
  by_cases hpq : lastV x m1 = lastV x m2
  · exact Or.inl hpq
  right
  have c1 : Chn es (x :: (m1 ++ [z])) := (chn_walk x _).mpr w1
  have c2 : Chn es (x :: (m2 ++ [z])) := (chn_walk x _).mpr w2
  have hpz : JAdj es (lastV x m1) z := cons2_chn _ _ _ c1 (cons2_lastV x m1 z [])
  have e1 : x :: (m1 ++ [z]) = (x :: m1) ++ [z] := rfl
  have e2 : x :: (m2 ++ [z]) = (x :: m2) ++ [z] := rfl
  have hn1 : (x :: m1).Nodup := (List.sublist_append_left (x :: m1) [z]).nodup h1
  have hn2 : (x :: m2).Nodup := (List.sublist_append_left (x :: m2) [z]).nodup h2
  have hz1 : z ∉ x :: m1 := fun h => ((nodup_app (x :: m1) [z]).mp h1).2.2 z h (List.mem_singleton_self z)
  have hz2 : z ∉ x :: m2 := fun h => ((nodup_app (x :: m2) [z]).mp h2).2.2 z h (List.mem_singleton_self z)
  obtain ⟨R, hR⟩ := rev_lastV x m1
  have hxR : x ∈ lastV x m1 :: R := by rw [← hR]; exact List.mem_reverse.mpr (List.mem_cons_self x m1)
  obtain ⟨X, y, Y, hXY, hy, hX⟩ := first_hit (fun w => w ∈ x :: m2) (lastV x m1 :: R) ⟨x, hxR, List.mem_cons_self x m2⟩
  obtain ⟨U, W, hU⟩ := List.append_of_mem hy
  have hq : lastV x m2 = lastV y W := by
    cases U with
    | nil =>
      have hU' : x :: m2 = y :: W := hU
      obtain ⟨rfl, rfl⟩ := List.cons.inj hU'
      rfl
    | cons u U' =>
      have hU' : x :: m2 = u :: (U' ++ y :: W) := hU
      rw [(List.cons.inj hU').2, lastV_split']
  have hrevn : (lastV x m1 :: R).Nodup := by rw [← hR]; exact (nodup_rev _).mpr hn1
  have hXn : X.Nodup := (List.sublist_append_left X (y :: Y)).nodup (hXY ▸ hrevn)
  have hyW : (y :: W).Nodup := (List.sublist_append_right U (y :: W)).nodup (hU ▸ hn2)
  have hyWsub : ∀ w ∈ y :: W, w ∈ x :: m2 := fun w hw => by rw [hU]; exact List.mem_append_right U hw
  have hXsub : ∀ w ∈ X, w ∈ (x :: m1).reverse := fun w hw => by rw [hR, hXY]; exact List.mem_append_left _ hw
  have hhead : ∃ M', X ++ y :: W = lastV x m1 :: M' := by
    cases X with
    | nil => exact ⟨W, by rw [(List.cons.inj hXY).1]; rfl⟩
    | cons p' X' => exact ⟨X' ++ y :: W, by rw [(List.cons.inj hXY).1]; rfl⟩
  obtain ⟨M', hM'⟩ := hhead
  refine ⟨X ++ y :: W, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · rw [List.nodup_cons]
    refine ⟨fun hz => ?_, (nodup_app X (y :: W)).mpr ⟨hXn, hyW, fun w hw hw' => hX w hw (hyWsub w hw')⟩⟩
    rcases List.mem_append.mp hz with h | h
    · exact hz1 (List.mem_reverse.mp (hXsub z h))
    · exact hz2 (hyWsub z h)
  · rw [hM']
    apply two_le_of_ne _ (lastV x m1) (lastV x m2) (List.mem_cons_self _ _) _ hpq
    rw [← hM', hq]; exact List.mem_append_right X (lastV_mem y W)
  · have hc1 : Chn es (X ++ [y]) := by
      have : Chn es (lastV x m1 :: R) := by rw [← hR]; exact chn_reverse _ (chn_prefix (x :: m1) [z] c1)
      rw [hXY] at this
      exact chn_prefix (X ++ [y]) Y (by simpa using this)
    have hc2 : Chn es (y :: (W ++ [z])) := by
      have : x :: (m2 ++ [z]) = U ++ y :: (W ++ [z]) := by rw [e2, hU]; simp
      rw [this] at c2
      exact chn_suffix U _ c2
    have hc3 : Chn es (X ++ y :: (W ++ [z])) := (chn_split X y (W ++ [z])).mpr ⟨hc1, hc2⟩
    have eq : (X ++ y :: W) ++ [z] = X ++ y :: (W ++ [z]) := by simp
    have hM'' : X ++ y :: (W ++ [z]) = lastV x m1 :: (M' ++ [z]) := by rw [← eq, hM']; rfl
    rw [eq, hM'']
    rw [hM''] at hc3
    exact ⟨jadj_symm es _ _ hpz, hc3⟩
  · rw [hM']; exact ⟨[], M' ++ [z], rfl⟩
  · rw [hq]
    have := cons2_infix (z :: X) (y :: (W ++ [z])) [] (lastV y W) z (cons2_lastV y W z [])
    simpa using this
theorem nodup_unrot {Q : Type} (a : Q) (L : List Q) (h : (L ++ [a]).Nodup) : (a :: L).Nodup := by
  obtain ⟨h1, _, h3⟩ := (nodup_app L [a]).mp h
  exact List.nodup_cons.mpr ⟨fun ha => h3 a ha (List.mem_singleton_self a), h1⟩
theorem nodup_infix {Q : Type} (A B C : List Q) (h : (A ++ B ++ C).Nodup) : B.Nodup :=
  ((nodup_app B C).mp ((nodup_app A (B ++ C)).mp (by simpa using h)).2.1).1
theorem nodup_replace {Q : Type} (A M I C : List Q) (h : (A ++ M ++ C).Nodup) (hI : I.Nodup)
    (hoff : ∀ w ∈ I, w ∉ A ++ M ++ C) : (A ++ I ++ C).Nodup := by
  have h' := (nodup_app A (M ++ C)).mp (by simpa using h)
  have hMC := (nodup_app M C).mp h'.2.1
  rw [List.append_assoc]
  refine (nodup_app A (I ++ C)).mpr ⟨h'.1, (nodup_app I C).mpr ⟨hI, hMC.2.1, fun w hw hwC => ?_⟩, fun w hw hw2 => ?_⟩
  · exact hoff w hw (by simp [hwC])
  · rcases List.mem_append.mp hw2 with h2 | h2
    · exact hoff w h2 (by simp [hw])
    · exact h'.2.2 w hw (List.mem_append_right M h2)
theorem head_mem_part {Q : Type} (A Y T : List Q) (y h : Q) (e : A ++ y :: Y = h :: T) : h ∈ A ++ [y] := by
  cases A with
  | nil => have := (List.cons.inj e).1; subst this; simp
  | cons a A => have := (List.cons.inj e).1; subst this; simp
theorem splice_ends {Q : Type} (b a α β : Q) (X L1 Mid L2 I : List Q)
    (hP : b :: (X ++ [a]) = L1 ++ α :: (Mid ++ β :: L2)) : ∃ X', L1 ++ α :: (I ++ β :: L2) = b :: (X' ++ [a]) := by
  have hs : (L1 ++ α :: Mid) ++ β :: L2 = (b :: X) ++ [a] := by
    rw [show (b :: X) ++ [a] = b :: (X ++ [a]) from rfl, hP]; simp
  obtain ⟨Y0, hY0⟩ := last_of_suffix _ L2 _ β a hs
  cases L1 with
  | nil =>
    have e : b :: (X ++ [a]) = α :: (Mid ++ β :: L2) := hP
    rw [← (List.cons.inj e).1, hY0]
    exact ⟨I ++ Y0, by simp⟩
  | cons l L1 =>
    have e : b :: (X ++ [a]) = l :: (L1 ++ α :: (Mid ++ β :: L2)) := hP
    rw [← (List.cons.inj e).1, hY0]
    exact ⟨L1 ++ α :: (I ++ Y0), by simp⟩
variable {V : Type} [DecidableEq V] {es : List (V × V)}
/-- The same edge, in either orientation. -/
def SameE (e f : V × V) : Prop := e = f ∨ e = (f.2, f.1)
/-- Two edges lie on a common simple cycle. -/
def OnCyc (es : List (V × V)) (e f : V × V) : Prop :=
  ∃ a M, CycW es a M ∧ ECons (a :: (M ++ [a])) e.1 e.2 ∧ ECons (a :: (M ++ [a])) f.1 f.2
/-- Two edges are in one block: the same edge, or on a common simple cycle. -/
def BRel (es : List (V × V)) (e f : V × V) : Prop := SameE e f ∨ OnCyc es e f
omit [DecidableEq V] in
theorem ecns_symm (L : List V) (c d : V) : ECons L c d ↔ ECons L d c := Or.comm
omit [DecidableEq V] in
theorem samee_symm (e f : V × V) (h : SameE e f) : SameE f e := by
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl
omit [DecidableEq V] in
theorem samee_trans (e f g : V × V) (h1 : SameE e f) (h2 : SameE f g) : SameE e g := by
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact Or.inr rfl
  · exact Or.inl rfl
omit [DecidableEq V] in
theorem samee_ecns (L : List V) (f f' : V × V) (h : SameE f f') : ECons L f.1 f.2 ↔ ECons L f'.1 f'.2 := by
  rcases h with rfl | rfl
  · exact Iff.rfl
  · exact ecns_symm _ _ _
omit [DecidableEq V] in
theorem oncyc_symm (e f : V × V) (h : OnCyc es e f) : OnCyc es f e := by
  obtain ⟨a, M, h1, h2, h3⟩ := h
  exact ⟨a, M, h1, h3, h2⟩
omit [DecidableEq V] in
theorem oncyc_samee (e f f' : V × V) (h : OnCyc es e f) (hs : SameE f f') : OnCyc es e f' := by
  obtain ⟨a, M, h1, h2, h3⟩ := h
  exact ⟨a, M, h1, h2, (samee_ecns _ f f' hs).mp h3⟩
omit [DecidableEq V] in
theorem brel_samee (e f f' : V × V) (h : BRel es e f) (hs : SameE f f') : BRel es e f' := by
  rcases h with h | h
  · exact Or.inl (samee_trans _ _ _ h hs)
  · exact Or.inr (oncyc_samee e f f' h hs)
omit [DecidableEq V] in
/-- Rotating, and if needed reversing, a cycle so that a chosen edge comes first, in a chosen orientation. -/
theorem cyc_first_edge (a : V) (M : List V) (h : CycW es a M) (c d : V) (hcd : ECons (a :: (M ++ [a])) c d) :
    ∃ X, CycW es c (d :: X) ∧ ∀ p q, ECons (a :: (M ++ [a])) p q ↔ ECons (c :: ((d :: X) ++ [c])) p q := by
  rcases hcd with ⟨A, B, e⟩ | hdc
  · obtain ⟨X, hX, hp⟩ := cyc_rot_first c d A a M B h e
    exact ⟨X, hX, fun p q => ⟨fun h => h.elim (fun h => Or.inl ((hp p q).mp h)) (fun h => Or.inr ((hp q p).mp h)),
      fun h => h.elim (fun h => Or.inl ((hp p q).mpr h)) (fun h => Or.inr ((hp q p).mpr h))⟩⟩
  · obtain ⟨hr, hrp⟩ := cyc_rev a M h
    obtain ⟨A, B, e⟩ := (hrp d c).mp hdc
    obtain ⟨X, hX, hp⟩ := cyc_rot_first c d A a M.reverse B hr e
    refine ⟨X, hX, fun p q => ?_⟩
    have h1 : ECons (a :: (M ++ [a])) p q ↔ ECons (a :: (M.reverse ++ [a])) p q :=
      ⟨fun h => h.elim (fun h => Or.inr ((hrp p q).mp h)) (fun h => Or.inl ((hrp q p).mp h)),
       fun h => h.elim (fun h => Or.inr ((hrp q p).mpr h)) (fun h => Or.inl ((hrp p q).mpr h))⟩
    rw [h1]
    exact ⟨fun h => h.elim (fun h => Or.inl ((hp p q).mp h)) (fun h => Or.inr ((hp q p).mp h)),
      fun h => h.elim (fun h => Or.inl ((hp p q).mpr h)) (fun h => Or.inr ((hp q p).mpr h))⟩
omit [DecidableEq V] in
/-- Splicing: replacing the part of the cycle a, b, X1, a between α and β by a detour through new sites. -/
theorem splice_cycle (a b : V) (X1 : List V) (h1 : CycW es a (b :: X1)) (L1 Mid L2 I : List V) (α β : V)
    (hP : b :: (X1 ++ [a]) = L1 ++ α :: (Mid ++ β :: L2))
    (hIn : (α :: (I ++ [β])).Nodup) (hIc : Chn es (α :: (I ++ [β])))
    (hIoff : ∀ w ∈ I, w ∉ b :: (X1 ++ [a])) (u v : V) (huv : Cons2 (α :: (I ++ [β])) u v) :
    BRel es (a, b) (u, v) := by
  obtain ⟨hn, _, hc⟩ := h1
  have hab : JAdj es a b := hc.1
  have hPc : Chn es (b :: (X1 ++ [a])) := hc.2
  have hPn : (b :: (X1 ++ [a])).Nodup := nodup_rot a (b :: X1) hn
  obtain ⟨X', hX'⟩ := splice_ends b a α β X1 L1 Mid L2 I hP
  have eP : b :: (X1 ++ [a]) = (L1 ++ [α]) ++ Mid ++ (β :: L2) := by rw [hP]; simp
  have eP' : L1 ++ α :: (I ++ β :: L2) = (L1 ++ [α]) ++ I ++ (β :: L2) := by simp
  have hIn' : I.Nodup := ((nodup_app I [β]).mp (List.nodup_cons.mp hIn).2).1
  have hn' : (b :: (X' ++ [a])).Nodup := by
    rw [← hX', eP']
    exact nodup_replace _ Mid I _ (eP ▸ hPn) hIn' (fun w hw hw' => hIoff w hw (eP ▸ hw'))
  have hc' : Chn es (b :: (X' ++ [a])) := by
    rw [← hX']
    rw [hP] at hPc
    have s1 := (chn_split L1 α (Mid ++ β :: L2)).mp hPc
    have s2 := (chn_split (α :: Mid) β L2).mp s1.2
    have s3 : Chn es ((α :: I) ++ β :: L2) := (chn_split (α :: I) β L2).mpr ⟨hIc, s2.2⟩
    exact (chn_split L1 α (I ++ β :: L2)).mpr ⟨s1.1, s3⟩
  have huv' : Cons2 (b :: (X' ++ [a])) u v := by
    rw [← hX', show L1 ++ α :: (I ++ β :: L2) = L1 ++ (α :: (I ++ [β])) ++ L2 by simp]
    exact cons2_infix _ _ _ u v huv
  cases X' with
  | nil =>
    left
    rcases (cons2_cons b a [] u v).mp huv' with ⟨rfl, rfl⟩ | h
    · exact Or.inr rfl
    · exact absurd h (cons2_short a u v)
  | cons x X'' =>
    right
    refine ⟨a, b :: x :: X'', ⟨nodup_unrot a _ hn', by simp, ⟨hab, hc'⟩⟩, Or.inl ⟨[], _, rfl⟩, Or.inl ?_⟩
    obtain ⟨A, B, e⟩ := huv'
    exact ⟨a :: A, B, by rw [show a :: ((b :: x :: X'') ++ [a]) = a :: (b :: (x :: X'' ++ [a])) by rfl, e]; rfl⟩
omit [DecidableEq V] in
/-- Merging two cycles that share an edge: the detour of the second cycle through an edge g, spliced into the first,
    gives a cycle through e and g. -/
theorem merge_core (a b : V) (X1 : List V) (h1 : CycW es a (b :: X1)) (R1 R2 : List V) (u v : V)
    (hRn : (R1 ++ u :: v :: R2).Nodup) (hRc : Chn es (R1 ++ u :: v :: R2))
    (hfa : ∃ w ∈ R1 ++ [u], w ∈ b :: (X1 ++ [a])) (hfb : ∃ w ∈ v :: R2, w ∈ b :: (X1 ++ [a])) :
    BRel es (a, b) (u, v) := by
  obtain ⟨Xb, β, Yb, hb1, hβ, hXb⟩ := first_hit (fun w => w ∈ b :: (X1 ++ [a])) (v :: R2) hfb
  have hfa' : ∃ w ∈ (R1 ++ [u]).reverse, w ∈ b :: (X1 ++ [a]) := by
    obtain ⟨w, hw, hw'⟩ := hfa; exact ⟨w, List.mem_reverse.mpr hw, hw'⟩
  obtain ⟨Xa, α, Ya, ha1, hα, hXa⟩ := first_hit (fun w => w ∈ b :: (X1 ++ [a])) _ hfa'
  have ha2 : R1 ++ [u] = Ya.reverse ++ α :: Xa.reverse := by
    have := congrArg List.reverse ha1
    rw [List.reverse_reverse] at this; rw [this]; simp
  have hsplit : R1 ++ u :: v :: R2 = Ya.reverse ++ (α :: ((Xa.reverse ++ Xb) ++ [β])) ++ Yb := by
    rw [show R1 ++ u :: v :: R2 = (R1 ++ [u]) ++ v :: R2 by simp, ha2, hb1]; simp
  have hSn : (α :: ((Xa.reverse ++ Xb) ++ [β])).Nodup := nodup_infix _ _ _ (hsplit ▸ hRn)
  have hSc : Chn es (α :: ((Xa.reverse ++ Xb) ++ [β])) := by
    rw [hsplit] at hRc
    exact chn_prefix _ Yb (chn_suffix Ya.reverse _ (by simpa using hRc))
  have hoff : ∀ w ∈ Xa.reverse ++ Xb, w ∉ b :: (X1 ++ [a]) := by
    intro w hw
    rcases List.mem_append.mp hw with h | h
    · exact hXa w (List.mem_reverse.mp h)
    · exact hXb w h
  have huv : Cons2 (α :: ((Xa.reverse ++ Xb) ++ [β])) u v := by
    obtain ⟨Y0, hY0⟩ := last_of_suffix _ _ _ α u ha2.symm
    have hvb : ∃ B', Xb ++ [β] = v :: B' := by
      cases Xb with
      | nil => exact ⟨[], by rw [(List.cons.inj hb1).1]; rfl⟩
      | cons x Xb' => exact ⟨Xb' ++ [β], by rw [(List.cons.inj hb1).1]; rfl⟩
    obtain ⟨B', hB'⟩ := hvb
    refine ⟨Y0, B', ?_⟩
    rw [show α :: ((Xa.reverse ++ Xb) ++ [β]) = (α :: Xa.reverse) ++ (Xb ++ [β]) by simp, hY0, hB']; simp
  have hne : α ≠ β := by
    intro e; rw [List.nodup_cons] at hSn; exact hSn.1 (by rw [e]; simp)
  obtain ⟨U1, U2, hU⟩ := List.append_of_mem hα
  have hβU : β ∈ U1 ∨ β ∈ U2 := by
    rw [hU] at hβ
    rcases List.mem_append.mp hβ with h | h
    · exact Or.inl h
    · rcases List.mem_cons.mp h with h | h
      · exact absurd h.symm hne
      · exact Or.inr h
  rcases hβU with hb | hb
  · obtain ⟨L1, Mid, hL⟩ := List.append_of_mem hb
    have hP : b :: (X1 ++ [a]) = L1 ++ β :: (Mid ++ α :: U2) := by rw [hU, hL]; simp
    have h' := splice_cycle a b X1 h1 L1 Mid U2 (Xa.reverse ++ Xb).reverse β α hP
      (by have := (nodup_rev _).mpr hSn; simpa [List.reverse_append] using this)
      (by have := chn_reverse _ hSc; simpa [List.reverse_append] using this)
      (fun w hw => hoff w (List.mem_reverse.mp hw)) v u
      (by have := cons2_reverse _ u v huv; simpa [List.reverse_append] using this)
    exact brel_samee _ _ _ h' (Or.inr rfl)
  · obtain ⟨Mid, L2, hL⟩ := List.append_of_mem hb
    have hP : b :: (X1 ++ [a]) = U1 ++ α :: (Mid ++ β :: L2) := by rw [hU, hL]
    exact splice_cycle a b X1 h1 U1 Mid L2 (Xa.reverse ++ Xb) α β hP hSn hSc hoff u v huv
omit [DecidableEq V] in
theorem pair_eq (p q : V × V) (h1 : p.1 = q.1) (h2 : p.2 = q.2) : p = q := by
  cases p; cases q; simp at h1 h2; subst h1; subst h2; rfl
omit [DecidableEq V] in
/-- Transitivity of "on a common cycle", up to the same edge: the cycle-merging lemma. -/
theorem oncyc_trans (e f g : V × V) (h1 : OnCyc es e f) (h2 : OnCyc es f g) : BRel es e g := by
  have h1' := h1
  obtain ⟨a1, M1, c1, he1, hf1⟩ := h1'
  obtain ⟨X1, hX1, hp1⟩ := cyc_first_edge a1 M1 c1 e.1 e.2 he1
  have hf : ECons (e.1 :: ((e.2 :: X1) ++ [e.1])) f.1 f.2 := (hp1 f.1 f.2).mp hf1
  have key : ∀ p q, Cons2 (e.1 :: e.2 :: (X1 ++ [e.1])) p q →
      (p = e.1 ∧ q = e.2) ∨ (p ∈ e.2 :: (X1 ++ [e.1]) ∧ q ∈ e.2 :: (X1 ++ [e.1])) := by
    intro p q h
    rcases (cons2_cons _ _ _ p q).mp h with ⟨h1, h2⟩ | h
    · exact Or.inl ⟨h1.symm, h2.symm⟩
    · exact Or.inr (cons2_mem _ _ _ h)
  have hfP : SameE f e ∨ (f.1 ∈ e.2 :: (X1 ++ [e.1]) ∧ f.2 ∈ e.2 :: (X1 ++ [e.1])) := by
    rcases hf with h | h
    · rcases key _ _ h with ⟨h1, h2⟩ | h
      · exact Or.inl (Or.inl (pair_eq _ _ h1 h2))
      · exact Or.inr h
    · rcases key _ _ h with ⟨h1, h2⟩ | h
      · exact Or.inl (Or.inr (pair_eq _ _ h2 h1))
      · exact Or.inr ⟨h.2, h.1⟩
  rcases hfP with hs | ⟨hf1P, hf2P⟩
  · exact Or.inr (oncyc_symm _ _ (oncyc_samee g f e (oncyc_symm _ _ h2) hs))
  · obtain ⟨a2, M2, c2, hf2, hg2⟩ := h2
    obtain ⟨X2, hX2, hp2⟩ := cyc_first_edge a2 M2 c2 f.1 f.2 hf2
    have hg : ECons (f.1 :: ((f.2 :: X2) ++ [f.1])) g.1 g.2 := (hp2 g.1 g.2).mp hg2
    have hRn : (f.2 :: (X2 ++ [f.1])).Nodup := nodup_rot f.1 (f.2 :: X2) hX2.1
    have hRc : Chn es (f.2 :: (X2 ++ [f.1])) := hX2.2.2.2
    have main : ∀ p q, Cons2 (f.2 :: (X2 ++ [f.1])) p q → BRel es e (p, q) := by
      intro p q hpq
      obtain ⟨R1, R2, hR⟩ := hpq
      have hlast : f.1 ∈ q :: R2 := by
        have hs : (R1 ++ [p]) ++ q :: R2 = (f.2 :: X2) ++ [f.1] := by
          rw [show (f.2 :: X2) ++ [f.1] = f.2 :: (X2 ++ [f.1]) from rfl, hR]; simp
        obtain ⟨Y0, hY0⟩ := last_of_suffix _ R2 _ q f.1 hs
        rw [hY0]; simp
      exact merge_core e.1 e.2 X1 hX1 R1 R2 p q (hR ▸ hRn) (hR ▸ hRc)
        ⟨f.2, head_mem_part R1 (q :: R2) _ p f.2 hR.symm, hf2P⟩ ⟨f.1, hlast, hf1P⟩
    have hof : OnCyc es e f := h1
    rcases hg with h | h
    · rcases (cons2_cons _ _ _ _ _).mp h with ⟨h1, h2⟩ | h
      · exact brel_samee e f g (Or.inr hof) (Or.inl (pair_eq _ _ h1 h2))
      · exact brel_samee _ _ _ (main _ _ h) (Or.inl rfl)
    · rcases (cons2_cons _ _ _ _ _).mp h with ⟨h1, h2⟩ | h
      · exact brel_samee e f g (Or.inr hof) (Or.inr (pair_eq _ _ h1 h2))
      · exact brel_samee _ _ _ (main _ _ h) (Or.inr rfl)
omit [DecidableEq V] in
theorem brel_refl (e : V × V) : BRel es e e := Or.inl (Or.inl rfl)
omit [DecidableEq V] in
theorem brel_symm (e f : V × V) (h : BRel es e f) : BRel es f e :=
  h.elim (fun h => Or.inl (samee_symm _ _ h)) (fun h => Or.inr (oncyc_symm _ _ h))
omit [DecidableEq V] in
/-- "In one block" is an equivalence relation on edges. -/
theorem brel_trans (e f g : V × V) (h1 : BRel es e f) (h2 : BRel es f g) : BRel es e g := by
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact Or.inl (samee_trans _ _ _ h1 h2)
  · exact Or.inr (oncyc_symm _ _ (oncyc_samee g f e (oncyc_symm _ _ h2) (samee_symm _ _ h1)))
  · exact Or.inr (oncyc_samee e f g h1 h2)
  · exact oncyc_trans e f g h1 h2
/-- The block of an edge, named by its first edge (in either orientation) in the list of requests. -/
noncomputable def canon (es : List (V × V)) (e : V × V) : V × V :=
  match es.find? (fun f => @decide (BRel es e f) (Classical.propDecidable _)) with
  | some f => f
  | none => e
omit [DecidableEq V] in
theorem canon_spec (e : V × V) (he : JAdj es e.1 e.2) :
    ∃ f, es.find? (fun f => @decide (BRel es e f) (Classical.propDecidable _)) = some f := by
  cases h : es.find? (fun f => @decide (BRel es e f) (Classical.propDecidable _)) with
  | some f => exact ⟨f, rfl⟩
  | none =>
    rw [List.find?_eq_none] at h
    rcases he.2 with he | he
    · exact absurd (@decide_eq_true _ (Classical.propDecidable _) (show BRel es e (e.1, e.2) from Or.inl (Or.inl rfl))) (h _ he)
    · exact absurd (@decide_eq_true _ (Classical.propDecidable _) (show BRel es e (e.2, e.1) from Or.inl (Or.inr rfl))) (h _ he)
omit [DecidableEq V] in
theorem canon_rel (e : V × V) (he : JAdj es e.1 e.2) : BRel es e (canon es e) := by
  obtain ⟨f, hf⟩ := canon_spec e he
  unfold canon; rw [hf]
  show BRel es e f
  have := List.find?_some hf
  exact @of_decide_eq_true _ (Classical.propDecidable _) this
omit [DecidableEq V] in
theorem canon_mem (e : V × V) (he : JAdj es e.1 e.2) : canon es e ∈ es := by
  obtain ⟨f, hf⟩ := canon_spec e he
  unfold canon; rw [hf]
  exact List.mem_of_find?_eq_some hf
omit [DecidableEq V] in
theorem canon_eq (e e' : V × V) (he : JAdj es e.1 e.2) (h : BRel es e e') : canon es e = canon es e' := by
  obtain ⟨f, hf⟩ := canon_spec e he
  have hp : (fun f => @decide (BRel es e f) (Classical.propDecidable _)) =
      (fun f => @decide (BRel es e' f) (Classical.propDecidable _)) :=
    funext fun g => decide_eq_decide.mpr ⟨fun h' => brel_trans _ _ _ (brel_symm _ _ h) h', fun h' => brel_trans _ _ _ h h'⟩
  have hf' : es.find? (fun f => @decide (BRel es e' f) (Classical.propDecidable _)) = some f := hp ▸ hf
  unfold canon; rw [hf, hf']
omit [DecidableEq V] in
theorem jadj_of_mem (hes : ∀ e ∈ es, e.1 ≠ e.2) (e : V × V) (he : e ∈ es) : JAdj es e.1 e.2 :=
  ⟨hes e he, Or.inl he⟩
omit [DecidableEq V] in
theorem canon_adj (hes : ∀ e ∈ es, e.1 ≠ e.2) (e : V × V) (he : JAdj es e.1 e.2) :
    JAdj es (canon es e).1 (canon es e).2 := jadj_of_mem hes _ (canon_mem e he)
omit [DecidableEq V] in
theorem canon_canon (hes : ∀ e ∈ es, e.1 ≠ e.2) (e : V × V) (he : JAdj es e.1 e.2) :
    canon es (canon es e) = canon es e :=
  canon_eq _ _ (canon_adj hes e he) (brel_symm _ _ (canon_rel e he))
/-- A simple path from x to z: the sites x, m, z distinct, each adjacent to the next. -/
def SPath (es : List (V × V)) (x z : V) (m : List V) : Prop := (x :: (m ++ [z])).Nodup ∧ JWalk es x (m ++ [z])
open Classical in
/-- The last edge of a chosen simple path from x to z. -/
noncomputable def lastEdge (es : List (V × V)) (x z : V) : V × V :=
  if h : ∃ m, SPath es x z m then (lastV x (Classical.choose h), z) else (x, z)
/-- For the vacancy x, the block of the token at z: the block of the last edge of a simple path from x to z. -/
noncomputable def gblk (es : List (V × V)) (x z : V) : V × V := canon es (lastEdge es x z)
omit [DecidableEq V] in
theorem spath_adj (x z : V) (m : List V) (h : SPath es x z m) : JAdj es (lastV x m) z :=
  cons2_chn _ _ _ ((chn_walk x _).mpr h.2) (cons2_lastV x m z [])
/-- The block of a token does not depend on the path chosen (the two-paths lemma). -/
theorem gblk_path (x z : V) (m : List V) (hm : SPath es x z m) : gblk es x z = canon es (lastV x m, z) := by
  have h : ∃ m, SPath es x z m := ⟨m, hm⟩
  unfold gblk lastEdge; rw [dif_pos h]
  have hm0 := Classical.choose_spec h
  rcases two_paths x z (Classical.choose h) m hm0.1 hm0.2 hm.1 hm.2 with e | ⟨M, hc, h1, h2⟩
  · rw [e]
  · exact canon_eq _ _ (spath_adj x z _ hm0) (Or.inr ⟨z, M, hc, Or.inr h1, Or.inl h2⟩)
theorem exists_spath (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (x z : V) (hxz : x ≠ z) :
    ∃ m, SPath es x z m := by
  obtain ⟨l, hw, hl⟩ := hconn x z
  exact walk_to_path x z hxz l.length l (Nat.le_refl _) hw hl
/-- Membership of a site in a block: the block is named canonically and contains an edge at the site. -/
def GMem (es : List (V × V)) (C : V × V) (v : V) : Prop :=
  canon es C = C ∧ JAdj es C.1 C.2 ∧ ∃ f : V × V, JAdj es f.1 f.2 ∧ BRel es C f ∧ (f.1 = v ∨ f.2 = v)
omit [DecidableEq V] in
theorem gmem_of_edge (hes : ∀ e ∈ es, e.1 ≠ e.2) (f : V × V) (hf : JAdj es f.1 f.2) (v : V) (hv : f.1 = v ∨ f.2 = v) :
    GMem es (canon es f) v :=
  ⟨canon_canon hes f hf, canon_adj hes f hf, f, hf, brel_symm _ _ (canon_rel f hf), hv⟩
omit [DecidableEq V] in
theorem mem_closed (a v : V) (M : List V) (h : v ∈ a :: (M ++ [a])) : v ∈ a :: M := by
  rcases List.mem_cons.mp h with h | h
  · rw [h]; exact List.mem_cons_self a M
  · rcases List.mem_append.mp h with h | h
    · exact List.mem_cons_of_mem a h
    · rw [List.mem_singleton.mp h]; exact List.mem_cons_self a M
omit [DecidableEq V] in
/-- Two sites of one block are joined by a simple path whose last edge is in the block. -/
theorem path_in_class (f1 f2 : V × V) (hf1 : JAdj es f1.1 f1.2) (h12 : BRel es f1 f2) (x z : V)
    (hx : f1.1 = x ∨ f1.2 = x) (hz : f2.1 = z ∨ f2.2 = z) (hxz : x ≠ z) :
    ∃ m, SPath es x z m ∧ BRel es f1 (lastV x m, z) := by
  rcases h12 with hs | ⟨a, M, hc, he1, he2⟩
  · have hz' : f1.1 = z ∨ f1.2 = z := by
      rcases hs with rfl | rfl
      · exact hz
      · exact hz.symm
    have hcase : (f1.1 = x ∧ f1.2 = z) ∨ (f1.1 = z ∧ f1.2 = x) := by
      rcases hx with hx | hx <;> rcases hz' with hz' | hz'
      · exact absurd (hx.symm.trans hz') hxz
      · exact Or.inl ⟨hx, hz'⟩
      · exact Or.inr ⟨hz', hx⟩
      · exact absurd (hx.symm.trans hz') hxz
    have hadj : JAdj es x z := by
      rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · rw [← h1, ← h2]; exact hf1
      · rw [← h1, ← h2]; exact jadj_symm es _ _ hf1
    refine ⟨[], ⟨List.nodup_cons.mpr ⟨by simpa using hxz, nodup_single z⟩, ⟨hadj, trivial⟩⟩, Or.inl ?_⟩
    rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl (pair_eq _ _ h1 h2)
    · exact Or.inr (pair_eq _ _ h1 h2)
  · have hx' : x ∈ a :: M := by
      apply mem_closed a x M
      rcases he1 with h | h <;> rcases hx with hx | hx
      all_goals first | exact hx ▸ (cons2_mem _ _ _ h).1 | exact hx ▸ (cons2_mem _ _ _ h).2
    obtain ⟨y, X, hX, hp⟩ := cyc_start a M hc x hx'
    have hzr : z ∈ x :: ((y :: X) ++ [x]) := by
      rcases he2 with h | h <;> rcases hz with hz | hz
      all_goals first | exact hz ▸ (cons2_mem _ _ _ ((hp _ _).mp h)).1 | exact hz ▸ (cons2_mem _ _ _ ((hp _ _).mp h)).2
    have hzX : z ∈ y :: X := by
      rcases List.mem_cons.mp (mem_closed x z (y :: X) hzr) with h | h
      · exact absurd h hxz.symm
      · exact h
    obtain ⟨A, B, hAB⟩ := List.append_of_mem hzX
    have eW : x :: ((y :: X) ++ [x]) = x :: (A ++ z :: (B ++ [x])) := by rw [hAB]; simp
    refine ⟨A, ⟨?_, ?_⟩, Or.inr ⟨a, M, hc, he1, Or.inl ((hp _ _).mpr ?_)⟩⟩
    · have hn := hX.1
      rw [hAB] at hn
      exact (List.sublist_append_left (x :: (A ++ [z])) B).nodup (by simpa using hn)
    · have hch := hX.2.2
      rw [eW] at hch
      exact (chn_walk x _).mp (chn_prefix (x :: (A ++ [z])) (B ++ [x]) (by simpa using hch))
    · rw [eW]; exact cons2_lastV x A z (B ++ [x])
omit [DecidableEq V] in
theorem spath_pair (x y : V) (h : JAdj es x y) : SPath es x y [] :=
  ⟨List.nodup_cons.mpr ⟨by simpa using h.1, nodup_single y⟩, ⟨h, trivial⟩⟩
theorem gb_tok_mem (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x z : V) (hzx : z ≠ x) : GMem es (gblk es x z) z := by
  obtain ⟨m, hm⟩ := exists_spath hconn x z (Ne.symm hzx)
  rw [gblk_path x z m hm]
  exact gmem_of_edge hes _ (spath_adj x z m hm) z (Or.inr rfl)
theorem gb_ent_self (x : V) (C : V × V) (z : V) (hx : GMem es C x) (hz : GMem es C z)
    (hzx : z ≠ x) : gblk es x z = C := by
  obtain ⟨hcC, hCadj, f1, hf1, hC1, hx1⟩ := hx
  obtain ⟨_, _, f2, _, hC2, hz2⟩ := hz
  obtain ⟨m, hm, hrel⟩ := path_in_class f1 f2 hf1 (brel_trans _ _ _ (brel_symm _ _ hC1) hC2) x z hx1 hz2 (Ne.symm hzx)
  rw [gblk_path x z m hm, ← canon_eq _ _ hf1 hrel, ← canon_eq _ _ hCadj hC1, hcC]
theorem gb_ent_keep (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (x y : V) (hxy : JAdj es x y) (z : V)
    (hzx : z ≠ x) (hzy : z ≠ y) : gblk es y z = gblk es x z := by
  obtain ⟨m, hm⟩ := exists_spath hconn x z (Ne.symm hzx)
  rw [gblk_path x z m hm]
  by_cases hy : y ∈ m
  · obtain ⟨A, B, rfl⟩ := List.append_of_mem hy
    have hB : SPath es y z B := by
      refine ⟨?_, ?_⟩
      · have := hm.1
        rw [show x :: ((A ++ y :: B) ++ [z]) = (x :: A) ++ (y :: (B ++ [z])) by simp] at this
        exact (List.sublist_append_right _ _).nodup this
      · have := (chn_walk x _).mpr hm.2
        rw [show x :: ((A ++ y :: B) ++ [z]) = (x :: A) ++ (y :: (B ++ [z])) by simp] at this
        exact (chn_walk y _).mp (chn_suffix _ _ this)
    rw [gblk_path y z B hB, lastV_split']
  · have hyx : y ≠ x := fun e => hxy.1 e.symm
    have hP : SPath es y z (x :: m) := by
      refine ⟨List.nodup_cons.mpr ⟨fun h => ?_, hm.1⟩, ⟨jadj_symm es x y hxy, hm.2⟩⟩
      rcases List.mem_cons.mp h with h | h
      · exact hyx h
      · rcases List.mem_append.mp h with h | h
        · exact hy h
        · exact hzy (List.mem_singleton.mp h).symm
    rw [gblk_path y z (x :: m) hP]; rfl
theorem gb_adj_mem (hes : ∀ e ∈ es, e.1 ≠ e.2) (x y : V) (h : JAdj es x y) : GMem es (gblk es x y) x := by
  rw [gblk_path x y [] (spath_pair x y h)]
  exact gmem_of_edge hes _ h x (Or.inl rfl)
theorem gb_meet (C C' : V × V) (hne : C ≠ C') (a b : V)
    (h1 : GMem es C a) (h2 : GMem es C' a) (h3 : GMem es C b) (h4 : GMem es C' b) : a = b := by
  apply Classical.byContradiction
  intro hab
  exact hne ((gb_ent_self a C b h1 h3 (Ne.symm hab)).symm.trans (gb_ent_self a C' b h2 h4 (Ne.symm hab)))
omit [DecidableEq V] in
theorem gb_nbr (C : V × V) (a z : V) (ha : GMem es C a) (_ : GMem es C z) (_ : z ≠ a) :
    ∃ b, GMem es C b ∧ JAdj es a b := by
  obtain ⟨hcC, hCadj, f, hf, hCf, hfa⟩ := ha
  rcases hfa with h | h
  · exact ⟨f.2, ⟨hcC, hCadj, f, hf, hCf, Or.inr rfl⟩, h ▸ hf⟩
  · exact ⟨f.1, ⟨hcC, hCadj, f, hf, hCf, Or.inl rfl⟩, h ▸ jadj_symm es _ _ hf⟩
/-- Whitney's cycle, proved: in a block, an edge and any third site lie on a common simple cycle. -/
theorem gb_cyc (C : V × V) (a b : V) (ha : GMem es C a) (hb : GMem es C b)
    (hab : JAdj es a b) (w : V) (hw : GMem es C w) (hwa : w ≠ a) (hwb : w ≠ b) :
    ∃ m : List V, (a :: (m ++ [b])).Nodup ∧ JWalk es a (m ++ [b]) ∧ w ∈ m ∧ ∀ y ∈ m, GMem es C y := by
  have hCab : BRel es C (a, b) := by
    have e1 := gb_ent_self a C b ha hb (Ne.symm hab.1)
    rw [gblk_path a b [] (spath_pair a b hab)] at e1
    rw [← e1]; exact brel_symm _ _ (canon_rel (a, b) hab)
  obtain ⟨hcC, hCadj, fw, hfw, hCw, hwf⟩ := hw
  rcases brel_trans _ _ _ (brel_symm _ _ hCab) hCw with hs | ⟨c0, M, hc, hab_e, hw_e⟩
  · exfalso
    rcases hs with hs | hs
    · subst hs
      rcases hwf with h | h
      · exact hwa h.symm
      · exact hwb h.symm
    · have h1 : a = fw.2 := congrArg Prod.fst hs
      have h2 : b = fw.1 := congrArg Prod.snd hs
      rcases hwf with h | h
      · exact hwb (h.symm.trans h2.symm)
      · exact hwa (h.symm.trans h1.symm)
  · obtain ⟨X, hX, hp⟩ := cyc_first_edge c0 M hc b a ((ecns_symm _ _ _).mp hab_e)
    obtain ⟨hX2, hp2⟩ := cyc_rot1 b a X hX
    refine ⟨X, hX2.1, ?_, ?_, ?_⟩
    · have hch := hX2.2.2
      exact (chn_walk a _).mp (chn_prefix (a :: (X ++ [b])) [a] (by simpa using hch))
    · have hwm : w ∈ b :: ((a :: X) ++ [b]) := by
        rcases (hp _ _).mp hw_e with h | h <;> rcases hwf with hw' | hw'
        all_goals first | exact hw' ▸ (cons2_mem _ _ _ h).1 | exact hw' ▸ (cons2_mem _ _ _ h).2
      have := mem_closed b w (a :: X) hwm
      rcases List.mem_cons.mp this with h | h
      · exact absurd h hwb
      · rcases List.mem_cons.mp h with h | h
        · exact absurd h hwa
        · exact h
    · intro y hy
      obtain ⟨y', hy'⟩ := cons2_of_mem b (b :: a :: X) y (List.mem_cons_of_mem b (List.mem_cons_of_mem a hy))
      have hcy : Cons2 (b :: ((a :: X) ++ [b])) y y' := hy'
      have hadj : JAdj es y y' := cons2_chn _ _ _ hX.2.2 hcy
      have hon : OnCyc es (a, b) (y, y') := ⟨c0, M, hc, hab_e, (hp y y').mpr (Or.inl hcy)⟩
      exact ⟨hcC, hCadj, (y, y'), hadj, brel_trans _ _ _ hCab (Or.inr hon), Or.inl rfl⟩
/-- The block structure of any connected simple network, built from the graph alone. -/
noncomputable def graphBlocks (es : List (V × V)) (hes : ∀ e ∈ es, e.1 ≠ e.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) : JBlocks es (V × V) where
  mem := GMem es
  blk := gblk es
  tok_mem := gb_tok_mem hes hconn
  ent_self := gb_ent_self
  ent_keep := gb_ent_keep hconn
  adj_mem := gb_adj_mem hes
  meet := gb_meet
  nbr := gb_nbr
  cyc := gb_cyc
/-- The Junction Theorem's exact rule of collision for every connected simple network, with its standard blocks built
    from the graph (nothing supplied). Two starts with the same vacancy x are equivalent exactly when their bit
    difference is constant on the tokens each sensor can see: the tokens z whose block, for the vacancy x, contains an
    end of the sensor. -/
theorem junction_exact_graph (hes : ∀ e ∈ es, e.1 ≠ e.2) {S : List (V × V)} (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (x : V) (β₁ β₂ : V → Bool) :
    JEquiv es S (x, β₁) (x, β₂) ↔ ∀ σ ∈ S, ∀ z z', z ≠ x → z' ≠ x →
      (GMem es (gblk es x z) σ.1 ∨ GMem es (gblk es x z) σ.2) →
      (GMem es (gblk es x z') σ.1 ∨ GMem es (gblk es x z') σ.2) →
      xor (β₁ z) (β₂ z) = xor (β₁ z') (β₂ z') := by
  rw [junction_exact (graphBlocks es hes hconn) hes hsens hconn x β₁ β₂]
  exact ⟨fun h σ hσ z z' hz hz' h1 h2 => h σ hσ z z' ⟨hz, h1⟩ ⟨hz', h2⟩,
    fun h σ hσ z z' hz hz' => h σ hσ z z' hz.1 hz'.1 hz.2 hz'.2⟩
omit [DecidableEq V] in
theorem lastV_of_split (x w : V) (mp A R0 : List V) (h : x :: mp = A ++ w :: R0) : lastV x mp = lastV w R0 := by
  cases A with
  | nil => obtain ⟨rfl, rfl⟩ := List.cons.inj h; rfl
  | cons a A =>
    have h' : x :: mp = a :: (A ++ w :: R0) := h
    rw [(List.cons.inj h').2, lastV_split']
omit [DecidableEq V] in
theorem split_last_eq (A R L : List V) (w v : V) (hwv : w ≠ v) (h : A ++ w :: R = L ++ [v]) :
    ∃ R0, R = R0 ++ [v] ∧ L = A ++ w :: R0 := by
  rcases List.eq_nil_or_concat R with rfl | ⟨R0, r, hr⟩
  · exact absurd (concat_inj _ _ _ _ h).2 hwv
  · rw [List.concat_eq_append] at hr
    subst hr
    have h2 := concat_inj (A ++ w :: R0) L r v (by rw [← h]; simp)
    exact ⟨R0, by rw [h2.2], h2.1.symm⟩
theorem block_entrance (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x : V) (B : V × V) (v0 : V) (hv0 : GMem es B v0) :
    ∃ e, GMem es B e ∧ ¬ (e ≠ x ∧ gblk es x e = B) ∧ ∀ v, GMem es B v → v ≠ e → v ≠ x ∧ gblk es x v = B := by
  by_cases hxB : GMem es B x
  · exact ⟨x, hxB, fun h => h.1 rfl, fun v hv hvx => ⟨hvx, gb_ent_self x B v hxB hv hvx⟩⟩
  -- a non-token: the first site of B on a path from x
  have hv0x : v0 ≠ x := fun e => hxB (e ▸ hv0)
  obtain ⟨m, hm⟩ := exists_spath hconn x v0 (Ne.symm hv0x)
  obtain ⟨A, w, R, hAR, hw, hA⟩ := first_hit (fun y => GMem es B y) (x :: (m ++ [v0]))
    ⟨v0, by simp, hv0⟩
  have hAne : A ≠ [] := by
    rintro rfl
    exact hxB ((List.cons.inj hAR).1 ▸ hw)
  obtain ⟨A', hA'⟩ : ∃ A', A = x :: A' := by
    cases A with
    | nil => exact absurd rfl hAne
    | cons a A' => exact ⟨A', by rw [(List.cons.inj hAR).1]⟩
  subst hA'
  have hwpath : SPath es x w A' := by
    have e0 : x :: (m ++ [v0]) = (x :: (A' ++ [w])) ++ R := by rw [hAR]; simp
    refine ⟨?_, ?_⟩
    · exact (List.sublist_append_left _ R).nodup (e0 ▸ hm.1)
    · have := (chn_walk x _).mpr hm.2
      rw [e0] at this
      exact (chn_walk x _).mp (chn_prefix _ R this)
  have hwx : w ≠ x := fun e => hxB (e ▸ hw)
  have hwnt : ¬ (w ≠ x ∧ gblk es x w = B) := by
    rintro ⟨_, hg⟩
    rw [gblk_path x w A' hwpath] at hg
    have hp : GMem es (canon es (lastV x A', w)) (lastV x A') :=
      gmem_of_edge hes _ (spath_adj x w A' hwpath) _ (Or.inl rfl)
    rw [hg] at hp
    exact hA (lastV x A') (lastV_mem x A') hp
  refine ⟨w, hw, hwnt, fun v hv hvw => ⟨fun e => hxB (e ▸ hv), ?_⟩⟩
  apply Classical.byContradiction
  intro hgv
  have hvx : v ≠ x := fun e => hxB (e ▸ hv)
  obtain ⟨hcB, hBadj, fv, hfv, hBv, hvf⟩ := hv
  obtain ⟨_, _, fw, hfw, hBw, hwf⟩ := hw
  -- a path P from x to v, and Q from v to w with last edge in B
  obtain ⟨mp, hmp⟩ := exists_spath hconn x v (Ne.symm hvx)
  have hPv : canon es (lastV x mp, v) ≠ B := by rw [← gblk_path x v mp hmp]; exact hgv
  obtain ⟨mq, hmq, hrq⟩ := path_in_class fv fw hfv (brel_trans _ _ _ (brel_symm _ _ hBv) hBw) v w hvf hwf hvw
  have hQB : canon es (lastV v mq, w) = B := by
    rw [← canon_eq _ _ hfv hrq, ← canon_eq _ _ hBadj hBv]
    exact hcB
  have hgw : gblk es x w ≠ B := fun h => hwnt ⟨hwx, h⟩
  obtain ⟨A, y, R, hPAR, hyQ, hAQ⟩ := first_hit (fun y => y ∈ v :: (mq ++ [w])) (x :: (mp ++ [v]))
    ⟨v, by simp, List.mem_cons_self v _⟩
  obtain ⟨U, W, hUW⟩ := List.append_of_mem hyQ
  have hPn := hmp.1
  have hPc := (chn_walk x _).mpr hmp.2
  have hQn := hmq.1
  have hQc := (chn_walk v _).mpr hmq.2
  by_cases hyw : y = w
  · subst hyw
    obtain ⟨R0, hR0, hxm⟩ := split_last_eq A R (x :: mp) y v hvw.symm (by rw [← hPAR]; rfl)
    have hsuf : x :: (mp ++ [v]) = A ++ (y :: (R0 ++ [v])) := by rw [hPAR, hR0]
    have hR : SPath es y v R0 := ⟨(List.sublist_append_right A _).nodup (hsuf ▸ hPn),
      (chn_walk y _).mp (chn_suffix A _ (hsuf ▸ hPc))⟩
    obtain ⟨mq', hmq', hrq'⟩ := path_in_class fw fv hfw (brel_trans _ _ _ (brel_symm _ _ hBw) hBv) y v hwf hvf hvw.symm
    have hQ'B : canon es (lastV y mq', v) = B := by
      rw [← canon_eq _ _ hfw hrq', ← canon_eq _ _ hBadj hBw]; exact hcB
    apply hPv
    rw [lastV_of_split x y mp A R0 hxm, ← hQ'B]
    rcases two_paths y v R0 mq' hR.1 hR.2 hmq'.1 hmq'.2 with e | ⟨M, hc, h1, h2⟩
    · rw [e]
    · exact canon_eq _ _ (spath_adj y v R0 hR) (Or.inr ⟨v, M, hc, Or.inr h1, Or.inl h2⟩)
  · obtain ⟨W0, hW0, hvm⟩ := split_last_eq U W (v :: mq) y w hyw (by rw [← hUW]; rfl)
    have hlast : lastV v mq = lastV y W0 := lastV_of_split v y mq U W0 hvm
    have hyW : (y :: (W0 ++ [w])).Nodup := by
      have : v :: (mq ++ [w]) = U ++ (y :: (W0 ++ [w])) := by rw [hUW, hW0]
      exact (List.sublist_append_right U _).nodup (this ▸ hQn)
    have hyWc : Chn es (y :: (W0 ++ [w])) := by
      have : v :: (mq ++ [w]) = U ++ (y :: (W0 ++ [w])) := by rw [hUW, hW0]
      exact chn_suffix U _ (this ▸ hQc)
    have hyWsub : ∀ z ∈ y :: (W0 ++ [w]), z ∈ v :: (mq ++ [w]) := by
      intro z hz; rw [hUW, hW0]; exact List.mem_append_right U hz
    apply hgw
    cases A with
    | nil =>
      have hyx : y = x := (List.cons.inj hPAR).1.symm
      subst hyx
      rw [gblk_path y w W0 ⟨hyW, (chn_walk y _).mp hyWc⟩, ← hlast, hQB]
    | cons a A' =>
      have hax : a = x := (List.cons.inj hPAR).1.symm
      subst hax
      have hpre : Chn es ((a :: A') ++ [y]) := by
        have : a :: (mp ++ [v]) = ((a :: A') ++ [y]) ++ R := by rw [hPAR]; simp
        exact chn_prefix _ R (this ▸ hPc)
      have hAn : (a :: A').Nodup := by
        have : a :: (mp ++ [v]) = (a :: A') ++ (y :: R) := hPAR
        exact (List.sublist_append_left _ _).nodup (this ▸ hPn)
      have hnew : SPath es a w (A' ++ y :: W0) := by
        refine ⟨?_, ?_⟩
        · have e : a :: ((A' ++ y :: W0) ++ [w]) = (a :: A') ++ (y :: (W0 ++ [w])) := by simp
          rw [e]
          exact (nodup_app _ _).mpr ⟨hAn, hyW, fun z hz hz' => hAQ z hz (hyWsub z hz')⟩
        · have e : a :: ((A' ++ y :: W0) ++ [w]) = (a :: A') ++ y :: (W0 ++ [w]) := by simp
          apply (chn_walk a _).mp
          rw [e]
          exact (chn_split (a :: A') y (W0 ++ [w])).mpr ⟨hpre, hyWc⟩
      rw [gblk_path a w _ hnew, lastV_split', ← hlast, hQB]
open Classical in
/-- The entrance of block B for the vacancy x: its one site that is not its token (x itself if B contains x). -/
noncomputable def bent (es : List (V × V)) (x : V) (B : V × V) : V :=
  if h : ∃ e, GMem es B e ∧ ¬ (e ≠ x ∧ gblk es x e = B) then Classical.choose h else x
theorem bent_spec (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x : V) (B : V × V) (v0 : V) (hv0 : GMem es B v0) :
    GMem es B (bent es x B) ∧ ¬ (bent es x B ≠ x ∧ gblk es x (bent es x B) = B) ∧
    ∀ v, GMem es B v → v ≠ bent es x B → v ≠ x ∧ gblk es x v = B := by
  obtain ⟨e, he, hnt, htok⟩ := block_entrance hes hconn x B v0 hv0
  have h : ∃ e, GMem es B e ∧ ¬ (e ≠ x ∧ gblk es x e = B) := ⟨e, he, hnt⟩
  have hb : bent es x B = Classical.choose h := by unfold bent; rw [dif_pos h]
  have hc := Classical.choose_spec h
  have heq : Classical.choose h = e := by
    apply Classical.byContradiction; intro hne
    exact hc.2 (htok _ hc.1 hne)
  rw [hb, heq]
  exact ⟨he, hnt, htok⟩
theorem bent_uniq (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x : V) (B : V × V) (v : V) (hv : GMem es B v) (hnt : ¬ (v ≠ x ∧ gblk es x v = B)) : v = bent es x B := by
  apply Classical.byContradiction; intro hne
  exact hnt ((bent_spec hes hconn x B v hv).2.2 v hv hne)
theorem bent_self (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x : V) (B : V × V) (hx : GMem es B x) : bent es x B = x :=
  (bent_uniq hes hconn x B x hx (fun h => h.1 rfl)).symm
open Classical in
/-- The block through which a site v is reached from the vacancy x (for v = x: a fixed block at x). -/
noncomputable def pblk (es : List (V × V)) (x v : V) : V × V :=
  if v = x then (match es.find? (fun f => decide (f.1 = x ∨ f.2 = x)) with
    | some f => canon es f | none => (x, x)) else gblk es x v
theorem pblk_mem (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (x v : V) : GMem es (pblk es x v) v := by
  unfold pblk
  by_cases hv : v = x
  · rw [if_pos hv]; subst hv
    obtain ⟨z, hz⟩ := h3 v
    obtain ⟨l, hw, hl⟩ := hconn v z
    obtain ⟨b, hb⟩ := walk_first_nbr v z hz l hw hl
    have hex : ∃ f ∈ es, (f.1 = v ∨ f.2 = v) := by
      rcases hb.2 with h | h
      · exact ⟨(v, b), h, Or.inl rfl⟩
      · exact ⟨(b, v), h, Or.inr rfl⟩
    cases hf : es.find? (fun f => decide (f.1 = v ∨ f.2 = v)) with
    | none =>
      rw [List.find?_eq_none] at hf
      obtain ⟨f, hfe, hfv⟩ := hex
      exact absurd (decide_eq_true hfv) (hf f hfe)
    | some f =>
      have hfe := List.mem_of_find?_eq_some hf
      have hfv : f.1 = v ∨ f.2 = v := by have := List.find?_some hf; simpa using this
      exact gmem_of_edge hes f (jadj_of_mem hes f hfe) v hfv
  · rw [if_neg hv]; exact gb_tok_mem hes hconn x v hv
/-- A block that does not start the record: its entrance is a sensor end and it is not the block through which that
    end is reached. Its parent is that block. -/
def NonRoot (es : List (V × V)) (D : V → Prop) (x : V) (C : V × V) : Prop :=
  D (bent es x C) ∧ C ≠ pblk es x (bent es x C)
noncomputable def parB (es : List (V × V)) (x : V) (C : V × V) : V × V := pblk es x (bent es x C)
inductive Anc (es : List (V × V)) (D : V → Prop) (x : V) : V × V → V × V → Prop
  | refl (C : V × V) : Anc es D x C C
  | step (C R : V × V) : NonRoot es D x C → Anc es D x (parB es x C) R → Anc es D x C R
theorem anc_unique (D : V → Prop) (x : V) (C R1 R2 : V × V) (h1 : Anc es D x C R1) (h2 : Anc es D x C R2)
    (r1 : ¬ NonRoot es D x R1) (r2 : ¬ NonRoot es D x R2) : R1 = R2 := by
  induction h1 with
  | refl C =>
    cases h2 with
    | refl => rfl
    | step _ _ hn _ => exact absurd hn r1
  | step C R hn _ ih =>
    cases h2 with
    | refl => exact absurd hn r2
    | step _ _ _ h' => exact ih h' r1
/-- Every site of a sensor's block set links to the block through which that site is reached: either it is that
    block, or it is a non-root whose parent is that block. -/
theorem link_pblk (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (D : V → Prop) (x v : V) (hD : D v) (C : V × V) (hC : GMem es C v) :
    C = pblk es x v ∨ (NonRoot es D x C ∧ parB es x C = pblk es x v ∧ bent es x C = v) := by
  by_cases hv : v = x
  · subst hv
    have hb := bent_self hes hconn v C hC
    by_cases hc : C = pblk es v v
    · exact Or.inl hc
    · exact Or.inr ⟨⟨by rw [hb]; exact hD, by rw [hb]; exact hc⟩, by unfold parB; rw [hb], hb⟩
  · have hp : pblk es x v = gblk es x v := by unfold pblk; rw [if_neg hv]
    by_cases hc : C = gblk es x v
    · exact Or.inl (hc.trans hp.symm)
    · have hb := bent_uniq hes hconn x C v hC (fun h => hc h.2.symm)
      exact Or.inr ⟨⟨by rw [← hb]; exact hD, by rw [← hb, hp]; exact hc⟩, by unfold parB; rw [← hb], hb.symm⟩
/-- The first site of a block reached along a simple path from x is its entrance, and lies strictly before any of its
    tokens. -/
theorem path_through_entrance (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x v : V) (m : List V) (hm : SPath es x v m) (hvx : v ≠ x) (hxG : ¬ GMem es (gblk es x v) x) :
    ∃ m', SPath es x (bent es x (gblk es x v)) m' ∧ m'.length < m.length := by
  have hvG := gb_tok_mem hes hconn x v hvx
  obtain ⟨A, w, R, hAR, hw, hA⟩ := first_hit (fun y => GMem es (gblk es x v) y) (x :: (m ++ [v]))
    ⟨v, by simp, hvG⟩
  obtain ⟨A', hA'⟩ : ∃ A', A = x :: A' := by
    cases A with
    | nil => exact absurd ((List.cons.inj hAR).1 ▸ hw) hxG
    | cons a A' => exact ⟨A', by rw [(List.cons.inj hAR).1]⟩
  subst hA'
  have e0 : x :: (m ++ [v]) = (x :: (A' ++ [w])) ++ R := by rw [hAR]; simp
  have hwpath : SPath es x w A' := by
    refine ⟨(List.sublist_append_left _ R).nodup (e0 ▸ hm.1), ?_⟩
    have := (chn_walk x _).mpr hm.2
    rw [e0] at this
    exact (chn_walk x _).mp (chn_prefix _ R this)
  have hwnt : ¬ (w ≠ x ∧ gblk es x w = gblk es x v) := by
    rintro ⟨_, hg⟩
    rw [gblk_path x w A' hwpath] at hg
    have hp : GMem es (canon es (lastV x A', w)) (lastV x A') :=
      gmem_of_edge hes _ (spath_adj x w A' hwpath) _ (Or.inl rfl)
    rw [hg] at hp
    exact hA (lastV x A') (lastV_mem x A') hp
  have hwb := bent_uniq hes hconn x _ w hw hwnt
  refine ⟨A', hwb ▸ hwpath, ?_⟩
  have hl := congrArg List.length hAR
  simp at hl
  rcases List.eq_nil_or_concat R with rfl | ⟨R0, r, hr⟩
  · exfalso
    have := concat_inj (x :: m) (x :: A') v w (by rw [show (x :: m) ++ [v] = x :: (m ++ [v]) from rfl, hAR])
    have hvb : v = bent es x (gblk es x v) := this.2.trans hwb
    exact (bent_spec hes hconn x _ v hvG).2.1 (by rw [← hvb]; exact ⟨hvx, rfl⟩)
  · rw [List.concat_eq_append] at hr; subst hr; simp at hl; omega
theorem pblk_root (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (D : V → Prop) (x : V) : ¬ NonRoot es D x (pblk es x x) := by
  intro ⟨_, hne⟩
  rw [bent_self hes hconn x _ (pblk_mem hes hconn h3 x x)] at hne
  exact hne rfl
/-- Following parents always ends at a root (strong induction on the length of a path to the entrance). -/
theorem anc_exists (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (D : V → Prop) (x : V) (C : V × V) (hC : ∃ v, GMem es C v) :
    ∃ R, Anc es D x C R ∧ ¬ NonRoot es D x R ∧ ∃ v, GMem es R v := by
  have base : ∀ C, (∃ v, GMem es C v) → bent es x C = x →
      ∃ R, Anc es D x C R ∧ ¬ NonRoot es D x R ∧ ∃ v, GMem es R v := by
    intro C hC hb
    by_cases hn : NonRoot es D x C
    · exact ⟨pblk es x x, Anc.step C _ hn (by unfold parB; rw [hb]; exact Anc.refl _),
        pblk_root hes hconn h3 D x, x, pblk_mem hes hconn h3 x x⟩
    · exact ⟨C, Anc.refl C, hn, hC⟩
  have main : ∀ k : Nat, ∀ C : V × V, (∃ v, GMem es C v) →
      (bent es x C = x ∨ ∃ m, SPath es x (bent es x C) m ∧ m.length < k) →
      ∃ R, Anc es D x C R ∧ ¬ NonRoot es D x R ∧ ∃ v, GMem es R v := by
    intro k
    induction k with
    | zero =>
      intro C hC h
      rcases h with hb | ⟨m, _, hlt⟩
      · exact base C hC hb
      · exact absurd hlt (Nat.not_lt_zero _)
    | succ k ih =>
      intro C hC h
      rcases h with hb | ⟨m, hm, hlt⟩
      · exact base C hC hb
      · by_cases hn : NonRoot es D x C
        · by_cases hbx : bent es x C = x
          · exact base C hC hbx
          · have hG : parB es x C = gblk es x (bent es x C) := by unfold parB pblk; rw [if_neg hbx]
            have hbG : GMem es (parB es x C) (bent es x C) := by rw [hG]; exact gb_tok_mem hes hconn x _ hbx
            have hgood : bent es x (parB es x C) = x ∨
                ∃ m', SPath es x (bent es x (parB es x C)) m' ∧ m'.length < k := by
              rw [hG]
              by_cases hxG : GMem es (gblk es x (bent es x C)) x
              · exact Or.inl (bent_self hes hconn x _ hxG)
              · obtain ⟨m', hm', hlt'⟩ := path_through_entrance hes hconn x _ m hm hbx hxG
                exact Or.inr ⟨m', hm', by omega⟩
            obtain ⟨R, hR, hr, hRb⟩ := ih (parB es x C) ⟨_, hbG⟩ hgood
            exact ⟨R, Anc.step C R hn hR, hr, hRb⟩
        · exact ⟨C, Anc.refl C, hn, hC⟩
  by_cases hb : bent es x C = x
  · exact main 0 C hC (Or.inl hb)
  · obtain ⟨m, hm⟩ := exists_spath hconn x (bent es x C) (Ne.symm hb)
    exact main (m.length + 1) C hC (Or.inr ⟨m, hm, Nat.lt_succ_self _⟩)
theorem anc_par_inv (D : V → Prop) (x : V) (C R : V × V) (hn : NonRoot es D x C) (h : Anc es D x C R)
    (hr : ¬ NonRoot es D x R) : Anc es D x (parB es x C) R := by
  cases h with
  | refl => exact absurd hn hr
  | step _ _ _ h' => exact h'
/-- Blocks that share a sensor end have the same root. -/
theorem link_same_root (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (D : V → Prop) (x v : V) (hD : D v) (C C' R R' : V × V) (hC : GMem es C v) (hC' : GMem es C' v)
    (hR : Anc es D x C R) (hr : ¬ NonRoot es D x R) (hR' : Anc es D x C' R') (hr' : ¬ NonRoot es D x R') : R = R' := by
  have toP : ∀ B Q, GMem es B v → Anc es D x B Q → ¬ NonRoot es D x Q → Anc es D x (pblk es x v) Q := by
    intro B Q hB hQ hq
    rcases link_pblk hes hconn D x v hD B hB with e | ⟨hn, hp, _⟩
    · exact e ▸ hQ
    · exact hp ▸ anc_par_inv D x B Q hn hQ hq
  exact anc_unique D x _ R R' (toP C R hC hR hr) (toP C' R' hC' hR' hr') hr hr'
theorem block_token (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x : V) (C : V × V) (v : V) (hv : GMem es C v) : ∃ t, t ≠ x ∧ gblk es x t = C := by
  obtain ⟨hcC, hCadj, f, hf, hCf, _⟩ := hv
  have m1 : GMem es C f.1 := ⟨hcC, hCadj, f, hf, hCf, Or.inl rfl⟩
  have m2 : GMem es C f.2 := ⟨hcC, hCadj, f, hf, hCf, Or.inr rfl⟩
  have tok := (bent_spec hes hconn x C f.1 m1).2.2
  by_cases h1 : f.1 = bent es x C
  · have h2 : f.2 ≠ bent es x C := fun e => hf.1 (h1.trans e.symm)
    exact ⟨f.2, (tok f.2 m2 h2).1, (tok f.2 m2 h2).2⟩
  · exact ⟨f.1, (tok f.1 m1 h1).1, (tok f.1 m1 h1).2⟩
/-- The sensor ends. -/
def DS (S : List (V × V)) (v : V) : Prop := ∃ σ ∈ S, σ.1 = v ∨ σ.2 = v
open Classical in
/-- The root of a block's group. -/
noncomputable def rootOf (es S : List (V × V)) (x : V) (C : V × V) : V × V :=
  if h : ∃ R, Anc es (DS S) x C R ∧ ¬ NonRoot es (DS S) x R then Classical.choose h else C
theorem rootOf_spec (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (x : V) (C : V × V) (hC : ∃ v, GMem es C v) :
    Anc es (DS S) x C (rootOf es S x C) ∧ ¬ NonRoot es (DS S) x (rootOf es S x C) ∧
      ∃ v, GMem es (rootOf es S x C) v := by
  obtain ⟨R, hR, hr, hRv⟩ := anc_exists hes hconn h3 (DS S) x C hC
  have h : ∃ R, Anc es (DS S) x C R ∧ ¬ NonRoot es (DS S) x R := ⟨R, hR, hr⟩
  have e : rootOf es S x C = Classical.choose h := by unfold rootOf; rw [dif_pos h]
  have hc := Classical.choose_spec h
  have hu : Classical.choose h = R := anc_unique _ x C _ R hc.1 hR hc.2 hr
  rw [e]
  exact ⟨hc.1, hc.2, hu ▸ hRv⟩
theorem same_root_link (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (x v : V) (hD : DS S v) (C C' : V × V)
    (hC : GMem es C v) (hC' : GMem es C' v) : rootOf es S x C = rootOf es S x C' := by
  have s1 := rootOf_spec hes hconn h3 S x C ⟨v, hC⟩
  have s2 := rootOf_spec hes hconn h3 S x C' ⟨v, hC'⟩
  exact link_same_root hes hconn (DS S) x v hD C C' _ _ hC hC' s1.1 s1.2.1 s2.1 s2.2.1
/-- A token is seen when its block contains a sensor end. -/
def Seen (es S : List (V × V)) (x z : V) : Prop := z ≠ x ∧ ∃ v, DS S v ∧ GMem es (gblk es x z) v
theorem anc_const (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (x : V) (δ : V → Bool)
    (hc : ∀ σ ∈ S, JConst (graphBlocks es hes hconn) x σ δ) (C R : V × V) (h : Anc es (DS S) x C R) :
    (∃ v, DS S v ∧ GMem es C v) → ∀ t t', t ≠ x → gblk es x t = C → t' ≠ x → gblk es x t' = R → δ t = δ t' := by
  induction h with
  | refl C =>
    rintro ⟨v, ⟨σ, hσ, hv⟩, hCv⟩ t t' ht htC ht' ht'C
    have tok : ∀ u, u ≠ x → gblk es x u = C → TokP (graphBlocks es hes hconn) x σ u := by
      intro u hu huC
      refine ⟨hu, ?_⟩
      show GMem es (gblk es x u) σ.1 ∨ GMem es (gblk es x u) σ.2
      rw [huC]
      rcases hv with e | e
      · exact Or.inl (e ▸ hCv)
      · exact Or.inr (e ▸ hCv)
    exact hc σ hσ t t' (tok t ht htC) (tok t' ht' ht'C)
  | step C R hn _ ih =>
    rintro ⟨v, _, hCv⟩ t t' ht htC ht' ht'C
    obtain ⟨σ, hσ, hw⟩ := hn.1
    have hCw : GMem es C (bent es x C) := (bent_spec hes hconn x C v hCv).1
    have hPw : GMem es (parB es x C) (bent es x C) := pblk_mem hes hconn h3 x _
    obtain ⟨t'', ht'', ht''P⟩ := block_token hes hconn x _ _ hPw
    have tokw : ∀ u B, u ≠ x → gblk es x u = B → GMem es B (bent es x C) →
        TokP (graphBlocks es hes hconn) x σ u := by
      intro u B hu huB hB
      refine ⟨hu, ?_⟩
      show GMem es (gblk es x u) σ.1 ∨ GMem es (gblk es x u) σ.2
      rw [huB]
      rcases hw with e | e
      · exact Or.inl (e ▸ hB)
      · exact Or.inr (e ▸ hB)
    have e1 := hc σ hσ t t'' (tokw t C ht htC hCw) (tokw t'' _ ht'' ht''P hPw)
    rw [e1]
    exact ih ⟨bent es x C, ⟨σ, hσ, hw⟩, hPw⟩ t'' t' ht'' ht''P ht' ht'C
/-- The exact rule in group form: two starts with the same vacancy are equivalent exactly when their bit difference
    is constant on each group of seen tokens (tokens whose blocks have the same root). -/
theorem junction_groups (hes : ∀ e ∈ es, e.1 ≠ e.2) {S : List (V × V)} (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a : V, ∃ z, z ≠ a) (x : V) (β₁ β₂ : V → Bool) :
    JEquiv es S (x, β₁) (x, β₂) ↔ ∀ z z', Seen es S x z → Seen es S x z' →
      rootOf es S x (gblk es x z) = rootOf es S x (gblk es x z') → xor (β₁ z) (β₂ z) = xor (β₁ z') (β₂ z') := by
  rw [junction_exact (graphBlocks es hes hconn) hes hsens hconn x β₁ β₂]
  constructor
  · intro hc z z' ⟨hz, v, hDv, hv⟩ ⟨hz', v', hDv', hv'⟩ hroot
    have s1 := rootOf_spec hes hconn h3 S x _ ⟨v, hv⟩
    have s2 := rootOf_spec hes hconn h3 S x _ ⟨v', hv'⟩
    obtain ⟨w, hw⟩ := s1.2.2
    obtain ⟨tR, htR, htRR⟩ := block_token hes hconn x _ _ hw
    have e1 := anc_const hes hconn h3 S x _ hc _ _ s1.1 ⟨v, hDv, hv⟩ z tR hz rfl htR htRR
    have e2 := anc_const hes hconn h3 S x _ hc _ _ s2.1 ⟨v', hDv', hv'⟩ z' tR hz' rfl htR (htRR.trans hroot)
    rw [e1, e2]
  · intro hg σ hσ z z' hz hz'
    have hE1 : GMem es (gblk es σ.1 σ.2) σ.1 := gb_adj_mem hes σ.1 σ.2 (hsens σ hσ)
    have hE2 : GMem es (gblk es σ.1 σ.2) σ.2 := gb_tok_mem hes hconn σ.1 σ.2 (fun e => (hsens σ hσ).1 e.symm)
    have toE : ∀ u, TokP (graphBlocks es hes hconn) x σ u →
        Seen es S x u ∧ rootOf es S x (gblk es x u) = rootOf es S x (gblk es σ.1 σ.2) := by
      intro u ⟨hu, hm⟩
      rcases hm with hm | hm
      · exact ⟨⟨hu, σ.1, ⟨σ, hσ, Or.inl rfl⟩, hm⟩,
          same_root_link hes hconn h3 S x σ.1 ⟨σ, hσ, Or.inl rfl⟩ _ _ hm hE1⟩
      · exact ⟨⟨hu, σ.2, ⟨σ, hσ, Or.inr rfl⟩, hm⟩,
          same_root_link hes hconn h3 S x σ.2 ⟨σ, hσ, Or.inr rfl⟩ _ _ hm hE2⟩
    obtain ⟨h1, r1⟩ := toE z hz
    obtain ⟨h2, r2⟩ := toE z' hz'
    exact hg z z' h1 h2 (r1.trans r2.symm)
end JunctionGraph

/-! ## 33. The Junction Theorem's count: N = n·2^{r(S)}. -/
section JunctionCount
open Classical
theorem sum_ind {J : Type} [DecidableEq J] (j : J) : ∀ Ks : List J, Ks.Nodup → j ∈ Ks →
    (Ks.map (fun k => if j = k then 1 else 0)).sum = 1
  | [], _, h => absurd h (List.not_mem_nil j)
  | k :: Ks, hn, h => by
    rw [List.nodup_cons] at hn
    simp only [List.map, List.sum_cons]
    by_cases hjk : j = k
    · subst hjk
      rw [if_pos rfl, sum_map_zero _ Ks (fun y hy => if_neg (fun (e : j = y) => hn.1 (e ▸ hy)))]
    · rw [if_neg hjk, sum_ind j Ks hn.2 (by rcases List.mem_cons.mp h with e | e; exact absurd e hjk; exact e)]
/-- Counting by keys: the elements of a list, sorted by a key into a list of distinct keys. -/
theorem count_by_key {I J : Type} [DecidableEq J] (g : I → J) (Ks : List J) (hK : Ks.Nodup) :
    ∀ L : List I, (∀ i ∈ L, g i ∈ Ks) → (Ks.map (fun k => (L.filter (fun i => decide (g i = k))).length)).sum = L.length
  | [], _ => sum_map_zero _ Ks (fun _ _ => rfl)
  | i :: L, h => by
    have ih := count_by_key g Ks hK L (fun j hj => h j (List.mem_cons_of_mem i hj))
    have e : (fun k => ((i :: L).filter (fun i => decide (g i = k))).length) =
        (fun k => (if g i = k then 1 else 0) + (L.filter (fun i => decide (g i = k))).length) := by
      funext k
      by_cases hk : g i = k
      · rw [List.filter_cons_of_pos (by simp [hk]), if_pos hk]; simp only [List.length_cons]; omega
      · rw [List.filter_cons_of_neg (by simp [hk]), if_neg hk]; simp
    rw [e, sum_add_map, ih, sum_ind (g i) Ks hK (h i (List.mem_cons_self i L))]
    simp only [List.length_cons]; omega
/-- A filter missing exactly one element of another. -/
theorem filter_succ {I : Type} (p q : I → Bool) (e : I) : ∀ L : List I, L.Nodup → e ∈ L → p e = true → q e = false →
    (∀ y ∈ L, q y = true → p y = true) → (∀ y ∈ L, p y = true → q y = true ∨ y = e) →
    (L.filter q).length + 1 = (L.filter p).length
  | [], _, h, _, _, _, _ => absurd h (List.not_mem_nil e)
  | a :: L, hn, he, hpe, hqe, hqp, hpq => by
    rw [List.nodup_cons] at hn
    have hiff : ∀ y ∈ L, y ≠ e → (p y = true ↔ q y = true) := fun y hy hye =>
      ⟨fun h => (hpq y (List.mem_cons_of_mem a hy) h).resolve_right hye, hqp y (List.mem_cons_of_mem a hy)⟩
    by_cases hae : a = e
    · subst hae
      rw [List.filter_cons_of_neg (by simp [hqe]), List.filter_cons_of_pos hpe, List.length_cons]
      have : L.filter q = L.filter p := List.filter_congr (fun y hy => by
        have := hiff y hy (fun e => hn.1 (e ▸ hy))
        cases hp : p y <;> cases hq : q y <;> simp_all)
      rw [this]
    · have he' : e ∈ L := by rcases List.mem_cons.mp he with h | h; exact absurd h.symm hae; exact h
      have ih := filter_succ p q e L hn.2 he' hpe hqe (fun y hy => hqp y (List.mem_cons_of_mem a hy))
        (fun y hy => hpq y (List.mem_cons_of_mem a hy))
      have ha := (hpq a (List.mem_cons_self a L))
      cases hpa : p a
      · have hqa : q a = false := by
          cases hq : q a
          · rfl
          · rw [hqp a (List.mem_cons_self a L) hq] at hpa; cases hpa
        rw [List.filter_cons_of_neg (by simp [hqa]), List.filter_cons_of_neg (by simp [hpa])]; exact ih
      · have hqa : q a = true := ((hpq a (List.mem_cons_self a L) hpa).resolve_right hae)
        rw [List.filter_cons_of_pos hqa, List.filter_cons_of_pos hpa]; simp only [List.length_cons]; omega
variable {V : Type} [DecidableEq V] {es : List (V × V)}
/-- The blocks: their canonical names (first edge of the block in the list of requests). -/
noncomputable def blocksL (es : List (V × V)) : List (V × V) := es.filter (fun e => decide (canon es e = e))
noncomputable def bsize (es : List (V × V)) (lV : List V) (C : V × V) : Nat :=
  (lV.filter (fun v => decide (GMem es C v))).length
noncomputable def bdeg (es : List (V × V)) (v : V) : Nat := ((blocksL es).filter (fun C => decide (GMem es C v))).length
theorem mem_blocksL (hes : ∀ e ∈ es, e.1 ≠ e.2) (C : V × V) : C ∈ blocksL es ↔ ∃ v, GMem es C v := by
  unfold blocksL
  rw [List.mem_filter]
  constructor
  · rintro ⟨hC, hc⟩
    have hc' : canon es C = C := of_decide_eq_true hc
    have := gmem_of_edge hes C (jadj_of_mem hes C hC) C.1 (Or.inl rfl)
    rw [hc'] at this
    exact ⟨C.1, this⟩
  · rintro ⟨v, hcC, hCadj, _⟩
    exact ⟨hcC ▸ canon_mem C hCadj, decide_eq_true hcC⟩
theorem nodup_blocksL (hesn : es.Nodup) : (blocksL es).Nodup := (List.filter_sublist es).nodup hesn
/-- From any vacancy, a block B has exactly |B| − 1 tokens. -/
theorem token_count (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) (C : V × V) (v0 : V) (hv0 : GMem es C v0) :
    (lV.filter (fun z => decide (z ≠ x ∧ gblk es x z = C))).length + 1 = bsize es lV C := by
  obtain ⟨hbm, hbnt, htok⟩ := bent_spec hes hconn x C v0 hv0
  unfold bsize
  apply filter_succ _ _ (bent es x C) lV hVn (hVall _) (decide_eq_true hbm) (by simpa using hbnt)
  · intro y _ hy
    have hy' : y ≠ x ∧ gblk es x y = C := of_decide_eq_true hy
    exact decide_eq_true (hy'.2 ▸ gb_tok_mem hes hconn x y hy'.1)
  · intro y _ hy
    by_cases hyb : y = bent es x C
    · exact Or.inr hyb
    · exact Or.inl (decide_eq_true (htok y (of_decide_eq_true hy) hyb))
/-- The sensor ends, the blocks meeting them, and the source's r(S). -/
noncomputable def Dl (S : List (V × V)) (lV : List V) : List V := lV.filter (fun v => decide (DS S v))
noncomputable def BD (es S : List (V × V)) : List (V × V) :=
  (blocksL es).filter (fun C => decide (∃ v, DS S v ∧ GMem es C v))
/-- "r(S) = Σ over blocks B meeting D of (|B|−2) + Σ over vertices v in A ∩ D of (d(v)−1)", with A the sites in two or
    more blocks (the cut vertices). -/
noncomputable def rS (es S : List (V × V)) (lV : List V) : Nat :=
  ((BD es S).map (fun C => bsize es lV C - 2)).sum +
    (((Dl S lV).filter (fun v => decide (2 ≤ bdeg es v))).map (fun v => bdeg es v - 1)).sum
theorem seen_count (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (S : List (V × V)) (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) :
    (lV.filter (fun z => decide (Seen es S x z))).length = ((BD es S).map (fun C => bsize es lV C - 1)).sum := by
  have hBDn : (BD es S).Nodup := (List.filter_sublist _).nodup (nodup_blocksL hesn)
  rw [← count_by_key (gblk es x) (BD es S) hBDn (lV.filter (fun z => decide (Seen es S x z))) (fun z hz => by
    have hs : Seen es S x z := of_decide_eq_true (List.mem_filter.mp hz).2
    obtain ⟨hzx, v, hDv, hv⟩ := hs
    exact List.mem_filter.mpr ⟨(mem_blocksL hes _).mpr ⟨z, gb_tok_mem hes hconn x z hzx⟩, decide_eq_true ⟨v, hDv, hv⟩⟩)]
  apply congrArg List.sum
  apply List.map_congr_left
  intro C hC
  obtain ⟨hCb, hCD⟩ := List.mem_filter.mp hC
  obtain ⟨v, hDv, hv⟩ := of_decide_eq_true hCD
  have e : (lV.filter (fun z => decide (Seen es S x z))).filter (fun z => decide (gblk es x z = C)) =
      lV.filter (fun z => decide (z ≠ x ∧ gblk es x z = C)) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro z _
    by_cases h : z ≠ x ∧ gblk es x z = C
    · have : Seen es S x z := ⟨h.1, v, hDv, h.2 ▸ hv⟩
      simp [h.2, this, h]
    · by_cases h2 : gblk es x z = C
      · have h1 : z = x := Classical.byContradiction fun h1 => h ⟨h1, h2⟩
        have : ¬ Seen es S x z := fun hs => hs.1 h1
        subst h1
        simp [h2, this]
      · simp [h2, h]
  rw [e]
  have := token_count hes hconn lV hVn hVall x C v hv
  omega
theorem nonroot_count (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) :
    ((BD es S).filter (fun C => decide (NonRoot es (DS S) x C))).length = ((Dl S lV).map (fun v => bdeg es v - 1)).sum := by
  have hDn : (Dl S lV).Nodup := (List.filter_sublist _).nodup hVn
  have hblk : ∀ C ∈ BD es S, ∃ v, GMem es C v := fun C hC => (mem_blocksL hes C).mp (List.mem_filter.mp hC).1
  rw [← count_by_key (bent es x) (Dl S lV) hDn _ (fun C hC => by
    have hn : NonRoot es (DS S) x C := of_decide_eq_true (List.mem_filter.mp hC).2
    exact List.mem_filter.mpr ⟨hVall _, decide_eq_true hn.1⟩)]
  apply congrArg List.sum
  apply List.map_congr_left
  intro v hv
  have hDv : DS S v := of_decide_eq_true (List.mem_filter.mp hv).2
  have hpm := pblk_mem hes hconn h3 x v
  have key := filter_succ (fun C => decide (GMem es C v)) (fun C => decide (NonRoot es (DS S) x C ∧ bent es x C = v))
    (pblk es x v) (blocksL es) (nodup_blocksL hesn) ((mem_blocksL hes _).mpr ⟨v, hpm⟩) (decide_eq_true hpm)
    (by
      simp only [decide_eq_false_iff_not]
      rintro ⟨⟨_, hne⟩, hb⟩
      rw [hb] at hne; exact hne rfl)
    (fun y hy hq => by
      have hq' := of_decide_eq_true hq
      obtain ⟨w, hw⟩ := (mem_blocksL hes y).mp hy
      exact decide_eq_true (hq'.2 ▸ (bent_spec hes hconn x y w hw).1))
    (fun y _ hp => by
      rcases link_pblk hes hconn (DS S) x v hDv y (of_decide_eq_true hp) with e | ⟨hn, _, hb⟩
      · exact Or.inr e
      · exact Or.inl (decide_eq_true ⟨hn, hb⟩))
  have e : ((BD es S).filter (fun C => decide (NonRoot es (DS S) x C))).filter (fun C => decide (bent es x C = v)) =
      (blocksL es).filter (fun C => decide (NonRoot es (DS S) x C ∧ bent es x C = v)) := by
    unfold BD
    rw [List.filter_filter, List.filter_filter]
    apply List.filter_congr
    intro C hC
    by_cases h : NonRoot es (DS S) x C ∧ bent es x C = v
    · obtain ⟨w, hw⟩ := (mem_blocksL hes C).mp hC
      have hm : ∃ v, DS S v ∧ GMem es C v := ⟨bent es x C, h.1.1, (bent_spec hes hconn x C w hw).1⟩
      simp [h.1, h.2, hm]
    · by_cases h1 : NonRoot es (DS S) x C
      · have h2 : bent es x C ≠ v := fun e => h ⟨h1, e⟩
        simp [h1, h2]
      · simp [h1]
  rw [e]
  unfold bdeg
  omega
/-- The reference token of a block: a chosen token of it. -/
noncomputable def tokR (es : List (V × V)) (x : V) (C : V × V) : V :=
  if h : ∃ t, t ≠ x ∧ gblk es x t = C then Classical.choose h else x
theorem tokR_spec (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (x : V) (C : V × V) (v : V) (hv : GMem es C v) : tokR es x C ≠ x ∧ gblk es x (tokR es x C) = C := by
  have h := block_token hes hconn x C v hv
  unfold tokR; rw [dif_pos h]; exact Classical.choose_spec h
theorem anc_meets (S : List (V × V)) (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (x : V) (C R : V × V) (h : Anc es (DS S) x C R) :
    (∃ v, DS S v ∧ GMem es C v) → ∃ v, DS S v ∧ GMem es R v := by
  induction h with
  | refl => exact id
  | step C R hn _ ih => exact fun _ => ih ⟨bent es x C, hn.1, pblk_mem hes hconn h3 x _⟩
theorem rootOf_self (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (x : V) (R : V × V) (v : V) (hv : GMem es R v)
    (hr : ¬ NonRoot es (DS S) x R) : rootOf es S x R = R := by
  have s := rootOf_spec hes hconn h3 S x R ⟨v, hv⟩
  exact anc_unique _ x R _ R s.1 (Anc.refl R) s.2.1 hr
/-- A free token: seen, and not the reference token of its group. -/
def FreeT (es S : List (V × V)) (x z : V) : Prop := Seen es S x z ∧ tokR es x (rootOf es S x (gblk es x z)) ≠ z
omit [DecidableEq V] in
theorem two_le_bsize (lV : List V) (hVall : ∀ v, v ∈ lV) (C : V × V) (v : V) (hv : GMem es C v) : 2 ≤ bsize es lV C := by
  obtain ⟨hcC, hCadj, f, hf, hCf, _⟩ := hv
  unfold bsize
  exact two_le_of_ne _ f.1 f.2 (List.mem_filter.mpr ⟨hVall _, decide_eq_true ⟨hcC, hCadj, f, hf, hCf, Or.inl rfl⟩⟩)
    (List.mem_filter.mpr ⟨hVall _, decide_eq_true ⟨hcC, hCadj, f, hf, hCf, Or.inr rfl⟩⟩) hf.1
theorem sum_sub_one {I : Type} (c : I → Nat) : ∀ l : List I, (∀ y ∈ l, 1 ≤ c y) →
    (l.map c).sum = (l.map (fun y => c y - 1)).sum + l.length
  | [], _ => rfl
  | a :: l, h => by
    have := sum_sub_one c l (fun y hy => h y (List.mem_cons_of_mem a hy))
    have ha := h a (List.mem_cons_self a l)
    simp only [List.map, List.sum_cons, List.length_cons]; omega
/-- For every vacancy, the free tokens number exactly r(S). -/
theorem free_count (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) :
    (lV.filter (fun z => decide (FreeT es S x z))).length = rS es S lV := by
  let lS := lV.filter (fun z => decide (Seen es S x z))
  let q : V → Bool := fun z => decide (tokR es x (rootOf es S x (gblk es x z)) = z)
  have hsplit := filter_compl_len q lS
  have hfree : lS.filter (fun z => !q z) = lV.filter (fun z => decide (FreeT es S x z)) := by
    show (lV.filter _).filter _ = _
    rw [List.filter_filter]
    apply List.filter_congr
    intro z _
    by_cases h1 : Seen es S x z <;> by_cases h2 : tokR es x (rootOf es S x (gblk es x z)) = z <;> simp [q, FreeT, h1, h2]
  -- references correspond to roots
  let roots := (BD es S).filter (fun C => !decide (NonRoot es (DS S) x C))
  have hBDn : (BD es S).Nodup := (List.filter_sublist _).nodup (nodup_blocksL hesn)
  have hrefs : (lS.filter q).length = roots.length := by
    have hblkz : ∀ z ∈ lS.filter q, Seen es S x z ∧ tokR es x (rootOf es S x (gblk es x z)) = z := by
      intro z hz
      obtain ⟨hz1, hz2⟩ := List.mem_filter.mp hz
      exact ⟨of_decide_eq_true (List.mem_filter.mp hz1).2, of_decide_eq_true hz2⟩
    have hg : ∀ z ∈ lS.filter q, gblk es x z = rootOf es S x (gblk es x z) ∧
        rootOf es S x (gblk es x z) ∈ roots := by
      intro z hz
      obtain ⟨⟨hzx, v, hDv, hv⟩, hr⟩ := hblkz z hz
      have s := rootOf_spec hes hconn h3 S x _ ⟨v, hv⟩
      obtain ⟨w, hw⟩ := s.2.2
      have e : gblk es x z = rootOf es S x (gblk es x z) := by
        conv => lhs; rw [← hr]
        exact (tokR_spec hes hconn x _ w hw).2
      refine ⟨e, List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨(mem_blocksL hes _).mpr ⟨w, hw⟩,
        decide_eq_true (anc_meets S hes hconn h3 x _ _ s.1 ⟨v, hDv, hv⟩)⟩, by simp [s.2.1]⟩⟩
    apply Nat.le_antisymm
    · have hn := nodup_map_on (gblk es x) (lS.filter q) (fun z hz z' hz' e => by
        rw [← (hblkz z hz).2, ← (hblkz z' hz').2, e]) ((List.filter_sublist _).nodup ((List.filter_sublist _).nodup hVn))
      have := nodup_length_le _ roots hn (fun C hC => by
        obtain ⟨z, hz, rfl⟩ := List.mem_map.mp hC
        rw [(hg z hz).1]; exact (hg z hz).2)
      rwa [List.length_map] at this
    · have hrb : ∀ C ∈ roots, (∃ v, GMem es C v) ∧ (∃ v, DS S v ∧ GMem es C v) ∧ ¬ NonRoot es (DS S) x C := by
        intro C hC
        obtain ⟨hC1, hC2⟩ := List.mem_filter.mp hC
        obtain ⟨hC3, hC4⟩ := List.mem_filter.mp hC1
        exact ⟨(mem_blocksL hes C).mp hC3, of_decide_eq_true hC4, by simpa using hC2⟩
      have hn := nodup_map_on (tokR es x) roots (fun C hC C' hC' e => by
        obtain ⟨⟨v, hv⟩, _, _⟩ := hrb C hC
        obtain ⟨⟨v', hv'⟩, _, _⟩ := hrb C' hC'
        rw [← (tokR_spec hes hconn x C v hv).2, ← (tokR_spec hes hconn x C' v' hv').2, e])
        ((List.filter_sublist _).nodup hBDn)
      have := nodup_length_le _ (lS.filter q) hn (fun t ht => by
        obtain ⟨C, hC, rfl⟩ := List.mem_map.mp ht
        obtain ⟨⟨v, hv⟩, ⟨w, hDw, hw⟩, hr⟩ := hrb C hC
        have ts := tokR_spec hes hconn x C v hv
        refine List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨hVall _, decide_eq_true ⟨ts.1, w, hDw, by rw [ts.2]; exact hw⟩⟩, ?_⟩
        show decide (tokR es x (rootOf es S x (gblk es x (tokR es x C))) = tokR es x C) = true
        rw [ts.2, rootOf_self hes hconn h3 S x C v hv hr]; simp)
      rwa [List.length_map] at this
  have hroots := filter_compl_len (fun C => decide (NonRoot es (DS S) x C)) (BD es S)
  have hnr := nonroot_count hes hesn hconn h3 S lV hVn hVall x
  have hseen := seen_count hes hesn hconn S lV hVn hVall x
  have hb2 : ∀ C ∈ BD es S, 1 ≤ bsize es lV C - 1 := by
    intro C hC
    obtain ⟨v, hv⟩ := (mem_blocksL hes C).mp (List.mem_filter.mp hC).1
    have := two_le_bsize lV hVall C v hv; omega
  have hs1 := sum_sub_one (fun C => bsize es lV C - 1) (BD es S) hb2
  have hfilt : (((Dl S lV).filter (fun v => decide (2 ≤ bdeg es v))).map (fun v => bdeg es v - 1)).sum =
      ((Dl S lV).map (fun v => bdeg es v - 1)).sum := by
    rw [sum_filter_ite]
    apply congrArg List.sum
    apply List.map_congr_left
    intro v _
    by_cases h : 2 ≤ bdeg es v
    · simp [h]
    · simp [h]; omega
  have hA : (lS.filter (fun z => !q z)).length = (lV.filter (fun z => decide (FreeT es S x z))).length := by
    rw [hfree]
  have hR : ((BD es S).filter (fun C => decide (NonRoot es (DS S) x C))).length + roots.length = (BD es S).length :=
    filter_compl_len _ _
  have hsum2 : ((BD es S).map (fun C => bsize es lV C - 2)).sum =
      ((BD es S).map (fun C => bsize es lV C - 1 - 1)).sum := by
    apply congrArg List.sum; apply List.map_congr_left; intro C _; omega
  have hs1' : ((BD es S).map (fun C => bsize es lV C - 1)).sum =
      ((BD es S).map (fun C => bsize es lV C - 1 - 1)).sum + (BD es S).length := hs1
  have hlS : lS.length = ((BD es S).map (fun C => bsize es lV C - 1)).sum := hseen
  unfold rS
  rw [hsum2, hfilt]
  omega
/-- All assignments of bits to the sites of a list, false elsewhere. -/
def allAssign : List V → List (V → Bool)
  | [] => [fun _ => false]
  | f :: F => (allAssign F).map (fun a => jupd a f false) ++ (allAssign F).map (fun a => jupd a f true)
theorem allAssign_len : ∀ F : List V, (allAssign F).length = 2 ^ F.length
  | [] => rfl
  | f :: F => by
    simp only [allAssign, List.length_append, List.length_map, allAssign_len F, List.length_cons, Nat.pow_succ]
    omega
theorem allAssign_off : ∀ (F : List V) (a : V → Bool), a ∈ allAssign F → ∀ z, z ∉ F → a z = false
  | [], a, ha, z, _ => by simp [allAssign] at ha; rw [ha]
  | f :: F, a, ha, z, hz => by
    have hzf : z ≠ f := fun e => hz (e ▸ List.mem_cons_self f F)
    have hzF : z ∉ F := fun h => hz (List.mem_cons_of_mem f h)
    rcases List.mem_append.mp ha with h | h <;> obtain ⟨a0, ha0, rfl⟩ := List.mem_map.mp h <;>
      simp [jupd, hzf, allAssign_off F a0 ha0 z hzF]
theorem allAssign_cover : ∀ (F : List V) (β : V → Bool), ∃ a ∈ allAssign F, ∀ z ∈ F, a z = β z
  | [], _ => ⟨fun _ => false, List.mem_singleton_self _, fun _ h => absurd h (List.not_mem_nil _)⟩
  | f :: F, β => by
    obtain ⟨a0, ha0, h0⟩ := allAssign_cover F β
    refine ⟨jupd a0 f (β f), ?_, fun z hz => ?_⟩
    · cases hb : β f
      · exact List.mem_append_left _ (List.mem_map.mpr ⟨a0, ha0, rfl⟩)
      · exact List.mem_append_right _ (List.mem_map.mpr ⟨a0, ha0, rfl⟩)
    · by_cases hzf : z = f
      · subst hzf; simp [jupd]
      · simp only [jupd, hzf, if_false]
        exact h0 z (by rcases List.mem_cons.mp hz with e | e; exact absurd e hzf; exact e)
theorem allAssign_ext (F : List V) (a a' : V → Bool) (ha : a ∈ allAssign F) (ha' : a' ∈ allAssign F)
    (h : ∀ z ∈ F, a z = a' z) : a = a' := by
  funext z
  by_cases hz : z ∈ F
  · exact h z hz
  · rw [allAssign_off F a ha z hz, allAssign_off F a' ha' z hz]
theorem allAssign_nodup : ∀ F : List V, F.Nodup → (allAssign F).Nodup
  | [], _ => nodup_single _
  | f :: F, hn => by
    rw [List.nodup_cons] at hn
    have hih := allAssign_nodup F hn.2
    have inj : ∀ c : Bool, ∀ a ∈ allAssign F, ∀ a' ∈ allAssign F, jupd a f c = jupd a' f c → a = a' := by
      intro c a ha a' ha' e
      funext z
      by_cases hzf : z = f
      · subst hzf; rw [allAssign_off F a ha z hn.1, allAssign_off F a' ha' z hn.1]
      · have := congrFun e z; simpa [jupd, hzf] using this
    refine (nodup_app _ _).mpr ⟨nodup_map_on _ _ (inj false) hih, nodup_map_on _ _ (inj true) hih, ?_⟩
    intro b hb hb'
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hb
    obtain ⟨a', _, e⟩ := List.mem_map.mp hb'
    have := congrFun e f; simp [jupd] at this
theorem sum_const_mul {I : Type} (c : Nat) : ∀ l : List I, (l.map (fun _ => c)).sum = l.length * c
  | [] => by simp
  | _ :: l => by simp only [List.map, List.sum_cons, sum_const_mul c l, List.length_cons, Nat.succ_mul]; omega
/-- The Junction Theorem's count, for every connected simple network, every pivot choice and every sensor set:
    "Exact number of live predictive states N = n · 2^r(S)". There is a list of n·2^r(S) distinct starts, no two of
    them equivalent, and every start is equivalent to one of them. -/
theorem junction_count (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) {S : List (V × V)}
    (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) :
    ∃ reps : List (V × (V → Bool)), reps.Nodup ∧ reps.length = lV.length * 2 ^ rS es S lV ∧
      (∀ s ∈ reps, ∀ s' ∈ reps, JEquiv es S s s' → s = s') ∧
      ∀ s : V × (V → Bool), ∃ s' ∈ reps, JEquiv es S s s' := by
  have h1 : ∀ a : V, ∃ z, z ≠ a := fun a => by obtain ⟨z, hz, _⟩ := h3 a a; exact ⟨z, hz⟩
  let Fx : V → List V := fun x => lV.filter (fun z => decide (FreeT es S x z))
  have hFn : ∀ x, (Fx x).Nodup := fun x => (List.filter_sublist _).nodup hVn
  let g : V → List (V × (V → Bool)) := fun x => (allAssign (Fx x)).map (fun a => (x, a))
  have hmem : ∀ s, s ∈ catMap g lV ↔ s.2 ∈ allAssign (Fx s.1) := by
    intro s
    rw [mem_catMap]
    constructor
    · rintro ⟨x, _, hs⟩
      obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hs
      exact ha
    · intro hs
      exact ⟨s.1, hVall _, List.mem_map.mpr ⟨s.2, hs, rfl⟩⟩
  -- the reference token of a free token's group is seen, in the same group, and not free
  have href : ∀ x z, Seen es S x z → Seen es S x (tokR es x (rootOf es S x (gblk es x z))) ∧
      rootOf es S x (gblk es x (tokR es x (rootOf es S x (gblk es x z)))) = rootOf es S x (gblk es x z) ∧
      tokR es x (rootOf es S x (gblk es x (tokR es x (rootOf es S x (gblk es x z))))) =
        tokR es x (rootOf es S x (gblk es x z)) := by
    intro x z ⟨hzx, v, hDv, hv⟩
    have s := rootOf_spec hes hconn h1 S x _ ⟨v, hv⟩
    obtain ⟨w, hw⟩ := s.2.2
    have ts := tokR_spec hes hconn x _ w hw
    have hr := rootOf_self hes hconn h1 S x _ w hw s.2.1
    obtain ⟨u, hDu, hu⟩ := anc_meets S hes hconn h1 x _ _ s.1 ⟨v, hDv, hv⟩
    refine ⟨⟨ts.1, u, hDu, by rw [ts.2]; exact hu⟩, by rw [ts.2, hr], by rw [ts.2, hr]⟩
  refine ⟨catMap g lV, ?_, ?_, ?_, ?_⟩
  · apply nodup_catMap g lV hVn
    · intro x _
      exact nodup_map_on _ _ (fun a _ a' _ e => (Prod.mk.inj e).2) (allAssign_nodup _ (hFn x))
    · intro x _ y _ hxy q hq hq'
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hq
      obtain ⟨a', _, e⟩ := List.mem_map.mp hq'
      exact hxy (Prod.mk.inj e).1.symm
  · rw [length_catMap]
    have : (lV.map (fun x => (g x).length)) = lV.map (fun _ => 2 ^ rS es S lV) := by
      apply List.map_congr_left; intro x _
      show ((allAssign (Fx x)).map _).length = _
      rw [List.length_map, allAssign_len, free_count hes hesn hconn h1 S lV hVn hVall x]
    rw [this, sum_const_mul]
  · rintro ⟨x, a⟩ hs ⟨x', a'⟩ hs' he
    have ha := (hmem _).mp hs
    have ha' := (hmem _).mp hs'
    have hxx : x = x' := Classical.byContradiction fun h => junction_position hconn h3 x x' h a a' he
    subst hxx
    have hg := (junction_groups hes hsens hconn h1 x a a').mp he
    congr 1
    apply allAssign_ext _ a a' ha ha'
    intro z hz
    have hfz : FreeT es S x z := of_decide_eq_true (List.mem_filter.mp hz).2
    obtain ⟨hst, hrt, htt⟩ := href x z hfz.1
    have e := hg z _ hfz.1 hst hrt.symm
    have hnf : tokR es x (rootOf es S x (gblk es x z)) ∉ Fx x := by
      intro h
      exact (of_decide_eq_true (List.mem_filter.mp h).2 : FreeT es S x _).2 htt
    rw [allAssign_off _ a ha _ hnf, allAssign_off _ a' ha' _ hnf] at e
    cases h1 : a z <;> cases h2 : a' z <;> simp_all
  · rintro ⟨x, β⟩
    obtain ⟨a, ha, hagree⟩ := allAssign_cover (Fx x) (fun z => xor (β z) (β (tokR es x (rootOf es S x (gblk es x z)))))
    refine ⟨(x, a), (hmem _).mpr ha, ?_⟩
    apply (junction_groups hes hsens hconn h1 x β a).mpr
    have key : ∀ z, Seen es S x z → xor (β z) (a z) = β (tokR es x (rootOf es S x (gblk es x z))) := by
      intro z hz
      by_cases hf : z ∈ Fx x
      · rw [hagree z hf]; cases β z <;> cases β (tokR es x (rootOf es S x (gblk es x z))) <;> rfl
      · have hnot : ¬ FreeT es S x z := fun h => hf (List.mem_filter.mpr ⟨hVall _, decide_eq_true h⟩)
        have ht : tokR es x (rootOf es S x (gblk es x z)) = z :=
          Classical.byContradiction fun h => hnot ⟨hz, h⟩
        rw [allAssign_off _ a ha z hf, ht]; cases β z <;> rfl
    intro z z' hz hz' hr
    rw [key z hz, key z' hz', hr]
/-- A walk from a to b that never visits v. -/
def AvoidWalk (es : List (V × V)) (v a b : V) : Prop := ∃ l, JWalk es a l ∧ lastV a l = b ∧ ∀ y ∈ a :: l, y ≠ v
/-- v is a cut vertex: removing it disconnects two other sites. -/
def CutV (es : List (V × V)) (v : V) : Prop := ∃ a b, a ≠ v ∧ b ≠ v ∧ ¬ AvoidWalk es v a b
omit [DecidableEq V] in
theorem walk_concat : ∀ (a : V) (l1 l2 : List V), JWalk es a l1 → JWalk es (lastV a l1) l2 →
    JWalk es a (l1 ++ l2) ∧ lastV a (l1 ++ l2) = lastV (lastV a l1) l2
  | _, [], _, _, h2 => ⟨h2, rfl⟩
  | _, b :: l1, l2, h1, h2 => ⟨⟨h1.1, (walk_concat b l1 l2 h1.2 h2).1⟩, (walk_concat b l1 l2 h1.2 h2).2⟩
/-- Shortening a walk keeps it inside the sites it visited. -/
theorem walk_to_path_sub (x z : V) (hxz : x ≠ z) (n : Nat) : ∀ (l : List V), l.length ≤ n → JWalk es x l →
    lastV x l = z → ∃ m, (x :: (m ++ [z])).Nodup ∧ JWalk es x (m ++ [z]) ∧ ∀ y ∈ m, y ∈ l := by
  induction n with
  | zero =>
    intro l hn _ hl
    have : l = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst this; exact absurd hl hxz
  | succ n ih =>
    intro l hn hw hl
    by_cases hnd : (x :: l).Nodup
    · have hne : l ≠ [] := by rintro rfl; exact hxz hl
      obtain ⟨m, hm⟩ := lastV_concat x l hne
      rw [hl] at hm
      exact ⟨m, hm ▸ hnd, hm ▸ hw, fun y hy => by rw [hm]; exact List.mem_append_left _ hy⟩
    · obtain ⟨A, y, B, C, e⟩ := not_nodup_split (x :: l) hnd
      rw [← chn_walk] at hw
      cases A with
      | nil =>
        have e' : x :: l = y :: (B ++ y :: C) := e
        obtain ⟨rfl, e2⟩ := List.cons.inj e'
        subst e2
        have hw2 : Chn es (x :: C) := ((chn_split (x :: B) x C).mp hw).2
        obtain ⟨m, h1, h2, h3⟩ := ih C (by simp at hn; omega) ((chn_walk x C).mp hw2) (by rw [← hl, lastV_split'])
        exact ⟨m, h1, h2, fun w hw' => by have := h3 w hw'; simp [this]⟩
      | cons x' A' =>
        have e' : x :: l = x' :: (A' ++ y :: (B ++ y :: C)) := e
        obtain ⟨rfl, e2⟩ := List.cons.inj e'
        subst e2
        have hw' := (chn_split (x :: A') y (B ++ y :: C)).mp hw
        have hw2 : Chn es (y :: C) := ((chn_split (y :: B) y C).mp hw'.2).2
        have hw3 : Chn es ((x :: A') ++ y :: C) := (chn_split (x :: A') y C).mpr ⟨hw'.1, hw2⟩
        obtain ⟨m, h1, h2, h3⟩ := ih (A' ++ y :: C) (by simp at hn ⊢; omega) ((chn_walk x _).mp hw3)
          (by rw [← hl, lastV_split', lastV_split', lastV_split'])
        refine ⟨m, h1, h2, fun w hw' => ?_⟩
        have := h3 w hw'
        simp at this ⊢
        rcases this with h | h | h <;> simp [h]
omit [DecidableEq V] in
/-- In a cycle written from v, the only edges at v are the first and the last. -/
theorem cyc_edges_at (v : V) (M : List V) (hc : CycW es v M) (c : V) :
    (Cons2 (v :: (M ++ [v])) c v → c = lastV v M) ∧ (Cons2 (v :: (M ++ [v])) v c → ∃ M', M = c :: M') := by
  obtain ⟨hn, hl, _⟩ := hc
  have hvM : v ∉ M := (List.nodup_cons.mp hn).1
  constructor
  · rintro ⟨A, B, e⟩
    cases A with
    | nil =>
      have e' : v :: (M ++ [v]) = c :: v :: B := e
      cases M with
      | nil => simp at hl
      | cons m M => exact absurd ((List.cons.inj (List.cons.inj e').2).1 ▸ List.mem_cons_self m M) hvM
    | cons a A =>
      have e' : M ++ [v] = (A ++ [c]) ++ v :: B := by rw [(List.cons.inj e).2]; simp
      cases B with
      | nil =>
        have := concat_inj M (A ++ [c]) v v e'
        rw [this.1, show lastV v (A ++ [c]) = c from lastV_append A v c]
      | cons b B =>
        exfalso
        obtain ⟨Y0, hY0⟩ := last_of_suffix (A ++ [c]) (b :: B) M v v e'.symm
        have : v ∈ M := by
          have h2 : M ++ [v] = (A ++ [c]) ++ (Y0 ++ [v]) := by rw [e', hY0]
          rw [← List.append_assoc] at h2
          have := (concat_inj _ _ _ _ h2).1
          rw [this]
          cases Y0 with
          | nil => simp at hY0
          | cons y Y0 => rw [(List.cons.inj hY0).1]; simp
        exact hvM this
  · rintro ⟨A, B, e⟩
    cases A with
    | nil =>
      have e' : v :: (M ++ [v]) = v :: c :: B := e
      cases M with
      | nil => simp at hl
      | cons m M => exact ⟨M, by rw [(List.cons.inj (List.cons.inj e').2).1]⟩
    | cons a A =>
      exfalso
      have e' : M ++ [v] = A ++ v :: c :: B := (List.cons.inj e).2
      obtain ⟨Y0, hY0⟩ := last_of_suffix (A ++ [v]) B M c v (by rw [e']; simp)
      have h2 : M ++ [v] = (A ++ v :: Y0) ++ [v] := by rw [e', show c :: B = Y0 ++ [v] from hY0]; simp
      have := (concat_inj _ _ _ _ h2).1
      exact hvM (by rw [this]; simp)
omit [DecidableEq V] in
theorem lastV_cons_eq (c y : V) (R L : List V) (h : c :: R = L ++ [y]) : lastV c R = y := by
  cases L with
  | nil => obtain ⟨rfl, rfl⟩ := List.cons.inj h; rfl
  | cons l L => rw [(List.cons.inj h).2]; exact lastV_append L c y
/-- A site in two or more blocks is a cut vertex. -/
theorem cut_of_two_blocks (hesn : es.Nodup) (v : V) (h2 : 2 ≤ bdeg es v) : CutV es v := by
  unfold bdeg at h2
  obtain ⟨C1, C2, hC1, hC2, hne⟩ : ∃ C1 C2, C1 ∈ (blocksL es).filter (fun C => decide (GMem es C v)) ∧
      C2 ∈ (blocksL es).filter (fun C => decide (GMem es C v)) ∧ C1 ≠ C2 := by
    have hn : ((blocksL es).filter (fun C => decide (GMem es C v))).Nodup :=
      (List.filter_sublist _).nodup (nodup_blocksL hesn)
    match hL : (blocksL es).filter (fun C => decide (GMem es C v)), hn with
    | c1 :: c2 :: _, hn =>
      exact ⟨c1, c2, List.mem_cons_self _ _, List.mem_cons_of_mem _ (List.mem_cons_self _ _),
        fun e => (List.nodup_cons.mp hn).1 (e ▸ List.mem_cons_self _ _)⟩
    | [], _ => rw [hL] at h2; simp at h2
    | [_], _ => rw [hL] at h2; simp at h2
  have other : ∀ C, GMem es C v → ∃ a, JAdj es v a ∧ C = canon es (v, a) := by
    intro C ⟨hc, hadj, f, hf, hr, hv⟩
    have key : ∀ a, SameE f (v, a) → JAdj es v a → ∃ a, JAdj es v a ∧ C = canon es (v, a) := fun a hs ha =>
      ⟨a, ha, by rw [← hc]; exact canon_eq _ _ hadj (brel_samee _ _ _ hr hs)⟩
    rcases hv with h | h
    · exact key f.2 (Or.inl (pair_eq _ _ h rfl)) (by rw [← h]; exact hf)
    · exact key f.1 (Or.inr (pair_eq _ _ rfl h)) (by rw [← h]; exact jadj_symm es _ _ hf)
  obtain ⟨a, hva, ea⟩ := other C1 (of_decide_eq_true (List.mem_filter.mp hC1).2)
  obtain ⟨b, hvb, eb⟩ := other C2 (of_decide_eq_true (List.mem_filter.mp hC2).2)
  refine ⟨a, b, fun e => hva.1 e.symm, fun e => hvb.1 e.symm, ?_⟩
  rintro ⟨l, hw, hl, hav⟩
  by_cases hab : a = b
  · subst hab; exact hne (ea.trans eb.symm)
  obtain ⟨m, hmn, hmw, hms⟩ := walk_to_path_sub a b hab l.length l (Nat.le_refl _) hw hl
  have hvout : v ∉ a :: (m ++ [b]) := by
    intro h
    rcases List.mem_cons.mp h with h | h
    · exact hav a (List.mem_cons_self a l) h.symm
    · rcases List.mem_append.mp h with h | h
      · exact hav v (List.mem_cons_of_mem a (hms v h)) rfl
      · exact hvb.1 (List.mem_singleton.mp h)
  have hcyc : CycW es v (a :: (m ++ [b])) := by
    refine ⟨List.nodup_cons.mpr ⟨hvout, hmn⟩, by simp, ?_⟩
    have hc := (chn_walk a _).mpr hmw
    have hc2 : Chn es ((a :: m) ++ b :: [v]) := (chn_split (a :: m) b [v]).mpr ⟨hc, jadj_symm es v b hvb, trivial⟩
    have e : v :: ((a :: (m ++ [b])) ++ [v]) = v :: ((a :: m) ++ b :: [v]) := by simp
    rw [e]
    exact ⟨hva, hc2⟩
  have hon : OnCyc es (v, a) (v, b) :=
    ⟨v, a :: (m ++ [b]), hcyc, Or.inl ⟨[], m ++ [b] ++ [v], rfl⟩, Or.inr ⟨v :: a :: m, [], by simp⟩⟩
  exact hne (ea.trans ((canon_eq _ _ hva (Or.inr hon)).trans eb.symm))
/-- A cut vertex lies in two or more blocks. -/
theorem two_blocks_of_cut (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (v : V) (hcut : CutV es v) : 2 ≤ bdeg es v := by
  obtain ⟨a, b, hav, hbv, hno⟩ := hcut
  have hab : a ≠ b := by
    rintro rfl
    exact hno ⟨[], trivial, rfl, fun y hy => by rw [List.mem_singleton.mp hy]; exact hav⟩
  obtain ⟨m, hm⟩ := exists_spath hconn a b hab
  have hvm : v ∈ m := by
    apply Classical.byContradiction; intro hvm
    refine hno ⟨m ++ [b], hm.2, lastV_append m a b, fun y hy => ?_⟩
    rcases List.mem_cons.mp hy with h | h
    · rw [h]; exact hav
    · rcases List.mem_append.mp h with h | h
      · exact fun e => hvm (e ▸ h)
      · rw [List.mem_singleton.mp h]; exact hbv
  obtain ⟨A, B, rfl⟩ := List.append_of_mem hvm
  obtain ⟨q, B', hqB⟩ := split_last B b
  have hP : a :: ((A ++ v :: B) ++ [b]) = (a :: A) ++ v :: q :: B' := by rw [← hqB]; simp
  have hPn : ((a :: A) ++ v :: q :: B').Nodup := hP ▸ hm.1
  have hPc : Chn es ((a :: A) ++ v :: q :: B') := hP ▸ (chn_walk a _).mpr hm.2
  have hpv : JAdj es (lastV a A) v := cons2_chn _ _ _ hPc (cons2_lastV a A v (q :: B'))
  have hs := (chn_split (a :: A) v (q :: B')).mp hPc
  have hvq : JAdj es v q := hs.2.1
  obtain ⟨hn1, hn2, hn3⟩ := (nodup_app _ _).mp hPn
  have hpout := hn3 _ (lastV_mem a A)
  have hpv' : lastV a A ≠ v := fun e => hpout (by rw [e]; exact List.mem_cons_self v _)
  have hpq : lastV a A ≠ q := fun e => hpout (by rw [e]; exact List.mem_cons_of_mem v (List.mem_cons_self q _))
  have hAv : ∀ y ∈ a :: A, y ≠ v := fun y hy e => hn3 y hy (e ▸ List.mem_cons_self v _)
  have hBv : ∀ y ∈ q :: B', y ≠ v := fun y hy e => (List.nodup_cons.mp hn2).1 (e ▸ hy)
  have hwA : JWalk es a A := (chn_walk a A).mp (chn_prefix (a :: A) [v] hs.1)
  have hwB : JWalk es q B' := (chn_walk q B').mp (chn_tail v _ hs.2)
  have hlB : lastV q B' = b := lastV_cons_eq q b B' B hqB.symm
  -- an avoiding walk from p to q would give one from a to b
  have finish : ∀ l, JWalk es (lastV a A) l → lastV (lastV a A) l = q → (∀ y ∈ l, y ≠ v) → False := by
    intro l hw hl hlv
    have c1 := walk_concat a A l hwA hw
    have c2 := walk_concat a (A ++ l) B' c1.1 (by rw [c1.2, hl]; exact hwB)
    refine hno ⟨(A ++ l) ++ B', c2.1, by rw [c2.2, c1.2, hl, hlB], fun y hy => ?_⟩
    simp only [List.mem_cons, List.mem_append] at hy
    rcases hy with h | (h | h) | h
    · exact hAv y (by rw [h]; exact List.mem_cons_self a A)
    · exact hAv y (List.mem_cons_of_mem a h)
    · exact hlv y h
    · exact hBv y (List.mem_cons_of_mem q h)
  have hne : canon es (lastV a A, v) ≠ canon es (v, q) := by
    intro e
    have hrel : BRel es (lastV a A, v) (v, q) := by
      have r1 := canon_rel (lastV a A, v) hpv
      have r2 := brel_symm _ _ (canon_rel (v, q) hvq)
      rw [← e] at r2
      exact brel_trans _ _ _ r1 r2
    rcases hrel with hsm | ⟨c0, M, hc, h1, h2⟩
    · rcases hsm with hsm | hsm
      · exact hpv' (congrArg Prod.fst hsm)
      · exact hpq (congrArg Prod.fst hsm)
    · have hvZ : v ∈ c0 :: M := by
        apply mem_closed c0 v M
        rcases h1 with h | h
        · exact (cons2_mem _ _ _ h).2
        · exact (cons2_mem _ _ _ h).1
      obtain ⟨y, X, hX, hpe⟩ := cyc_start c0 M hc v hvZ
      have E := cyc_edges_at v (y :: X) hX
      have side : ∀ c, ECons (c0 :: (M ++ [c0])) c v → c = y ∨ c = lastV y X := by
        intro c h
        rcases h with h | h
        · exact Or.inr ((E c).1 ((hpe _ _).mp h))
        · obtain ⟨M', hM'⟩ := (E c).2 ((hpe _ _).mp h)
          exact Or.inl (List.cons.inj hM').1.symm
      have hpS := side (lastV a A) h1
      have hqS := side q ((ecns_symm _ _ _).mp h2)
      have hyX : (v :: y :: X).Nodup := hX.1
      have hXv : ∀ w ∈ y :: X, w ≠ v := fun w hw e => (List.nodup_cons.mp hyX).1 (e ▸ hw)
      have hcy : Chn es (y :: X) := chn_prefix (y :: X) [v] (chn_tail v _ hX.2.2)
      obtain ⟨R, hR⟩ := rev_lastV y X
      have hRc : Chn es (lastV y X :: R) := by rw [← hR]; exact chn_reverse _ hcy
      have hRl : lastV (lastV y X) R = y := by
        apply lastV_cons_eq _ y R X.reverse
        rw [← hR]; simp
      have hRv : ∀ w ∈ R, w ≠ v := fun w hw => hXv w (by
        have : w ∈ (y :: X).reverse := by rw [hR]; exact List.mem_cons_of_mem _ hw
        exact List.mem_reverse.mp this)
      rcases hpS with hp | hp <;> rcases hqS with hq | hq
      · exact hpq (hp.trans hq.symm)
      · apply finish X (by rw [hp]; exact (chn_walk y X).mp hcy) (by rw [hp, hq])
        exact fun w hw => hXv w (List.mem_cons_of_mem y hw)
      · apply finish R (by rw [hp]; exact (chn_walk _ R).mp hRc) (by rw [hp, hRl, hq])
        exact hRv
      · exact hpq (hp.trans hq.symm)
  unfold bdeg
  have m1 : canon es (lastV a A, v) ∈ (blocksL es).filter (fun C => decide (GMem es C v)) :=
    List.mem_filter.mpr ⟨(mem_blocksL hes _).mpr ⟨v, gmem_of_edge hes (lastV a A, v) hpv v (Or.inr rfl)⟩,
      decide_eq_true (gmem_of_edge hes (lastV a A, v) hpv v (Or.inr rfl))⟩
  have m2 : canon es (v, q) ∈ (blocksL es).filter (fun C => decide (GMem es C v)) :=
    List.mem_filter.mpr ⟨(mem_blocksL hes _).mpr ⟨v, gmem_of_edge hes (v, q) hvq v (Or.inl rfl)⟩,
      decide_eq_true (gmem_of_edge hes (v, q) hvq v (Or.inl rfl))⟩
  exact two_le_of_ne _ _ _ m1 m2 hne
/-- The cut vertices are exactly the sites in two or more blocks, so r(S) is the source's quantity. -/
theorem cut_iff (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (v : V) : 2 ≤ bdeg es v ↔ CutV es v :=
  ⟨cut_of_two_blocks hesn v, two_blocks_of_cut hes hconn v⟩
/-- r(S) with A read literally as the cut vertices: the same number. -/
theorem rS_cut (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (S : List (V × V)) (lV : List V) :
    rS es S lV = ((BD es S).map (fun C => bsize es lV C - 2)).sum +
      (((Dl S lV).filter (fun v => decide (CutV es v))).map (fun v => bdeg es v - 1)).sum := by
  unfold rS
  congr 3
  apply List.filter_congr
  intro v _
  exact decide_eq_decide.mpr (cut_iff hes hesn hconn v)
theorem bdeg_two (hes : ∀ e ∈ es, e.1 ≠ e.2) (v : V) (C C' : V × V) (h : GMem es C v) (h' : GMem es C' v)
    (hne : C ≠ C') : 2 ≤ bdeg es v := by
  unfold bdeg
  exact two_le_of_ne _ C C' (List.mem_filter.mpr ⟨(mem_blocksL hes C).mpr ⟨v, h⟩, decide_eq_true h⟩)
    (List.mem_filter.mpr ⟨(mem_blocksL hes C').mpr ⟨v, h'⟩, decide_eq_true h'⟩) hne
theorem two_blocks_at (hesn : es.Nodup) (v : V) (h2 : 2 ≤ bdeg es v) :
    ∃ C1 C2, GMem es C1 v ∧ GMem es C2 v ∧ C1 ≠ C2 := by
  unfold bdeg at h2
  have hn : ((blocksL es).filter (fun C => decide (GMem es C v))).Nodup :=
    (List.filter_sublist _).nodup (nodup_blocksL hesn)
  match hL : (blocksL es).filter (fun C => decide (GMem es C v)), hn with
  | c1 :: c2 :: _, hn =>
    have m1 : c1 ∈ (blocksL es).filter (fun C => decide (GMem es C v)) := by rw [hL]; exact List.mem_cons_self _ _
    have m2 : c2 ∈ (blocksL es).filter (fun C => decide (GMem es C v)) := by
      rw [hL]; exact List.mem_cons_of_mem _ (List.mem_cons_self _ _)
    exact ⟨c1, c2, of_decide_eq_true (List.mem_filter.mp m1).2, of_decide_eq_true (List.mem_filter.mp m2).2,
      fun e => (List.nodup_cons.mp hn).1 (e ▸ List.mem_cons_self _ _)⟩
  | [], _ => rw [hL] at h2; simp at h2
  | [_], _ => rw [hL] at h2; simp at h2
omit [DecidableEq V] in
/-- A walk that starts in a block and leaves it passes through a site of the block that lies in another block. -/
theorem block_leaves (hes : ∀ e ∈ es, e.1 ≠ e.2) (C : V × V) :
    ∀ (l : List V) (a : V), JWalk es a l → GMem es C a → (∃ y ∈ l, ¬ GMem es C y) →
      ∃ v C', GMem es C v ∧ GMem es C' v ∧ C' ≠ C
  | [], _, _, _, ⟨y, hy, _⟩ => absurd hy (List.not_mem_nil y)
  | b :: l, a, hw, ha, ⟨y, hy, hyC⟩ => by
    by_cases hb : GMem es C b
    · have hy' : y ∈ l := by
        rcases List.mem_cons.mp hy with e | e
        · exact absurd (e ▸ hb) hyC
        · exact e
      exact block_leaves hes C l b hw.2 hb ⟨y, hy', hyC⟩
    · refine ⟨a, canon es (a, b), ha, gmem_of_edge hes (a, b) hw.1 a (Or.inl rfl), fun e => hb ?_⟩
      rw [← e]; exact gmem_of_edge hes (a, b) hw.1 b (Or.inr rfl)
/-- Every block contains a cut vertex, unless it is the whole network. -/
theorem block_cut_or_all (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (C : V × V) (a : V) (ha : GMem es C a) :
    (∃ v, GMem es C v ∧ CutV es v) ∨ ∀ y, GMem es C y := by
  by_cases h : ∀ y, GMem es C y
  · exact Or.inr h
  · left
    obtain ⟨y, hy⟩ : ∃ y, ¬ GMem es C y := Classical.byContradiction fun h' => h fun y =>
      Classical.byContradiction fun hy => h' ⟨y, hy⟩
    obtain ⟨l, hw, hl⟩ := hconn a y
    obtain ⟨v, C', hv, hv', hne⟩ := block_leaves hes C l a hw ha ⟨y, by
      have := lastV_mem a l
      rw [hl] at this
      rcases List.mem_cons.mp this with e | e
      · exact absurd (e ▸ ha) hy
      · exact e, hy⟩
    exact ⟨v, hv, (cut_iff hes hesn hconn v).mp (bdeg_two hes v C C' hv hv' hne.symm)⟩
/-- The sensors recover the relative state: equivalent starts have the same vacancy, and bits equal up to common
    complement off it. -/
def Recovers (es S : List (V × V)) : Prop :=
  ∀ x x' β₁ β₂, JEquiv es S (x, β₁) (x', β₂) →
    x = x' ∧ ∀ z z', z ≠ x → z' ≠ x → xor (β₁ z) (β₂ z) = xor (β₁ z') (β₂ z')
/-- The Minimum Placement Theorem: "For connected G, a sensor set recovers X iff it is nonempty and its endpoints
    include every cut vertex." -/
theorem minimum_placement (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) {S : List (V × V)}
    (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (x0 : V) :
    Recovers es S ↔ S ≠ [] ∧ ∀ v, CutV es v → DS S v := by
  have h1 : ∀ a : V, ∃ z, z ≠ a := fun a => by obtain ⟨z, hz, _⟩ := h3 a a; exact ⟨z, hz⟩
  constructor
  · intro hrec
    refine ⟨fun hS => ?_, fun v hcut => ?_⟩
    · -- no sensor: nothing is seen, so any two bit patterns collide
      obtain ⟨z0, hz0⟩ := h1 x0
      obtain ⟨z1, hz1, hz10⟩ := h3 x0 z0
      have he : JEquiv es S (x0, fun _ => false) (x0, fun z => decide (z = z0)) := by
        apply (junction_groups hes hsens hconn h1 x0 _ _).mpr
        intro z _ hz _ _
        obtain ⟨_, v, ⟨σ, hσ, _⟩, _⟩ := hz
        rw [hS] at hσ; exact absurd hσ (List.not_mem_nil σ)
      have := (hrec x0 x0 _ _ he).2 z0 z1 hz0 hz1
      simp [hz10] at this
    · -- an uncovered cut vertex: two of its blocks are separate roots
      apply Classical.byContradiction; intro hD
      obtain ⟨C1, C2, hC1, hC2, hne⟩ := two_blocks_at hesn v ((cut_iff hes hesn hconn v).mpr hcut)
      have root : ∀ C, GMem es C v → rootOf es S v C = C := fun C hC =>
        rootOf_self hes hconn h1 S v C v hC (fun hn => hD (by have := hn.1; rwa [bent_self hes hconn v C hC] at this))
      let δ : V → Bool := fun z => decide (rootOf es S v (gblk es v z) = C1)
      have he : JEquiv es S (v, fun _ => false) (v, δ) := by
        apply (junction_groups hes hsens hconn h1 v _ _).mpr
        intro z z' _ _ hr
        show xor false (decide (rootOf es S v (gblk es v z) = C1)) = xor false (decide (rootOf es S v (gblk es v z') = C1))
        rw [hr]
      obtain ⟨t1, ht1, ht1C⟩ := block_token hes hconn v C1 v hC1
      obtain ⟨t2, ht2, ht2C⟩ := block_token hes hconn v C2 v hC2
      have := (hrec v v _ _ he).2 t1 t2 ht1 ht2
      have d1 : δ t1 = true := by show decide (rootOf es S v (gblk es v t1) = C1) = true; rw [ht1C, root C1 hC1]; simp
      have d2 : δ t2 = false := by
        show decide (rootOf es S v (gblk es v t2) = C1) = false; rw [ht2C, root C2 hC2]; simp [Ne.symm hne]
      rw [d1, d2] at this
      simp at this
  · rintro ⟨hS, hcov⟩
    -- every block meets the sensor ends
    have hmeet : ∀ C, (∃ a, GMem es C a) → ∃ v, DS S v ∧ GMem es C v := by
      intro C ⟨a, ha⟩
      rcases block_cut_or_all hes hesn hconn C a ha with ⟨v, hv, hc⟩ | hall
      · exact ⟨v, hcov v hc, hv⟩
      · obtain ⟨σ, hσ⟩ : ∃ σ, σ ∈ S := by
          cases S with
          | nil => exact absurd rfl hS
          | cons σ _ => exact ⟨σ, List.mem_cons_self σ _⟩
        exact ⟨σ.1, ⟨σ, hσ, Or.inl rfl⟩, hall σ.1⟩
    -- every block other than the fixed block at the vacancy is a non-root
    have hnr : ∀ x C, (∃ a, GMem es C a) → C ≠ pblk es x x → NonRoot es (DS S) x C := by
      intro x C ⟨a, ha⟩ hC
      by_cases hx : GMem es C x
      · have hb := bent_self hes hconn x C hx
        refine ⟨?_, by rw [hb]; exact hC⟩
        rw [hb]
        exact hcov x ((cut_iff hes hesn hconn x).mp (bdeg_two hes x C _ hx (pblk_mem hes hconn h1 x x) hC))
      · have hbs := bent_spec hes hconn x C a ha
        have hbx : bent es x C ≠ x := fun e => hx (e ▸ hbs.1)
        have hg : gblk es x (bent es x C) ≠ C := fun e => hbs.2.1 ⟨hbx, e⟩
        have hp : pblk es x (bent es x C) = gblk es x (bent es x C) := by unfold pblk; rw [if_neg hbx]
        refine ⟨hcov _ ((cut_iff hes hesn hconn _).mp (bdeg_two hes _ C _ hbs.1
          (gb_tok_mem hes hconn x _ hbx) (Ne.symm hg))), by rw [hp]; exact Ne.symm hg⟩
    have hroot : ∀ x C, (∃ a, GMem es C a) → rootOf es S x C = pblk es x x := by
      intro x C hC
      have s := rootOf_spec hes hconn h1 S x C hC
      apply Classical.byContradiction; intro hne
      exact s.2.1 (hnr x _ s.2.2 hne)
    intro x x' β₁ β₂ he
    have hxx : x = x' := Classical.byContradiction fun h => junction_position hconn h3 x x' h β₁ β₂ he
    subst hxx
    refine ⟨rfl, fun z z' hz hz' => ?_⟩
    have hg := (junction_groups hes hsens hconn h1 x β₁ β₂).mp he
    have seen : ∀ u, u ≠ x → Seen es S x u := fun u hu =>
      ⟨hu, hmeet _ ⟨u, gb_tok_mem hes hconn x u hu⟩⟩
    exact hg z z' (seen z hz) (seen z' hz')
      ((hroot x _ ⟨z, gb_tok_mem hes hconn x z hz⟩).trans (hroot x _ ⟨z', gb_tok_mem hes hconn x z' hz'⟩).symm)
/-- A matching among the cut vertices: edges joining two cut vertices, no two sharing a site. -/
def CutMatching (es : List (V × V)) (M : List (V × V)) : Prop :=
  (∀ m ∈ M, JAdj es m.1 m.2 ∧ CutV es m.1 ∧ CutV es m.2) ∧ M.Nodup ∧
    ∀ m ∈ M, ∀ m' ∈ M, m ≠ m' → m.1 ≠ m'.1 ∧ m.1 ≠ m'.2 ∧ m.2 ≠ m'.1 ∧ m.2 ≠ m'.2
omit [DecidableEq V] in
theorem matching_ends (M : List (V × V)) (hM : CutMatching es M) : (M.map Prod.fst ++ M.map Prod.snd).Nodup ∧
    (M.map Prod.fst ++ M.map Prod.snd).length = 2 * M.length := by
  refine ⟨?_, by simp; omega⟩
  obtain ⟨h1, h2, h3⟩ := hM
  refine (nodup_app _ _).mpr ⟨nodup_map_on _ _ (fun m hm m' hm' e => Classical.byContradiction fun hne =>
      (h3 m hm m' hm' hne).1 e) h2, nodup_map_on _ _ (fun m hm m' hm' e => Classical.byContradiction fun hne =>
      (h3 m hm m' hm' hne).2.2.2 e) h2, fun a ha ha' => ?_⟩
  obtain ⟨m, hm, rfl⟩ := List.mem_map.mp ha
  obtain ⟨m', hm', e⟩ := List.mem_map.mp ha'
  by_cases hmm : m = m'
  · subst hmm; exact (h1 m hm).1.1 e.symm
  · exact (h3 m hm m' hm' hmm).2.1 e.symm
/-- A largest matching exists (sizes are bounded). -/
theorem exists_max_nat (P : Nat → Prop) (h0 : P 0) : ∀ B, (∀ k, P k → k ≤ B) → ∃ k, P k ∧ ∀ j, P j → j ≤ k
  | 0, hB => ⟨0, h0, fun j hj => hB j hj⟩
  | B + 1, hB => by
    by_cases h : P (B + 1)
    · exact ⟨B + 1, h, hB⟩
    · exact exists_max_nat P h0 B (fun k hk => by
        have := hB k hk
        rcases Nat.lt_or_eq_of_le this with h' | h'
        · omega
        · exact absurd (h' ▸ hk) h)
/-- Removing repeats from a list, keeping its members. -/
def dedupL {Q : Type} [DecidableEq Q] : List Q → List Q
  | [] => []
  | a :: l => if a ∈ l then dedupL l else a :: dedupL l
theorem dedupL_mem {Q : Type} [DecidableEq Q] (q : Q) : ∀ l : List Q, q ∈ dedupL l ↔ q ∈ l
  | [] => Iff.rfl
  | a :: l => by
    unfold dedupL
    by_cases ha : a ∈ l
    · rw [if_pos ha, dedupL_mem q l]
      exact ⟨List.mem_cons_of_mem a, fun h => by rcases List.mem_cons.mp h with e | e; exact e ▸ ha; exact e⟩
    · rw [if_neg ha, List.mem_cons, List.mem_cons, dedupL_mem q l]
theorem dedupL_nodup {Q : Type} [DecidableEq Q] : ∀ l : List Q, (dedupL l).Nodup
  | [] => List.nodup_nil
  | a :: l => by
    unfold dedupL
    by_cases ha : a ∈ l
    · rw [if_pos ha]; exact dedupL_nodup l
    · rw [if_neg ha]; exact List.nodup_cons.mpr ⟨fun h => ha ((dedupL_mem a l).mp h), dedupL_nodup l⟩
theorem dedupL_len {Q : Type} [DecidableEq Q] : ∀ l : List Q, (dedupL l).length ≤ l.length
  | [] => Nat.le_refl _
  | a :: l => by
    unfold dedupL
    have := dedupL_len l
    by_cases ha : a ∈ l
    · rw [if_pos ha]; simp; omega
    · rw [if_neg ha]; simp; omega
/-- The cut vertices, listed. -/
noncomputable def cutL (es : List (V × V)) (lV : List V) : List V := lV.filter (fun v => decide (CutV es v))
omit [DecidableEq V] in
theorem matching_le (lV : List V) (hVall : ∀ v, v ∈ lV) (M : List (V × V)) (hM : CutMatching es M) :
    2 * M.length ≤ (cutL es lV).length := by
  obtain ⟨hn, hl⟩ := matching_ends M hM
  rw [← hl]
  apply nodup_length_le _ _ hn
  intro a ha
  refine List.mem_filter.mpr ⟨hVall a, decide_eq_true ?_⟩
  rcases List.mem_append.mp ha with h | h <;> obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h
  · exact (hM.1 m hm).2.1
  · exact (hM.1 m hm).2.2
/-- The first listed edge at a site (assigning each site one selected incident edge). -/
def asgF (G : List (V × V)) (v : V) : V × V :=
  match G.find? (fun f => decide (f.1 = v ∨ f.2 = v)) with
  | some f => f
  | none => (v, v)
/-- Lower bound: a recovering bank has at least max(1, |A| − |M|) edges, for a matching M of the cut vertices built
    from it ("assign each required vertex to one selected incident edge. Edges assigned two vertices form a
    matching"). -/
theorem placement_lower (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (x0 : V)
    (lV : List V) (hVn : lV.Nodup) (F : List (V × V)) (hF : ∀ σ ∈ F, JAdj es σ.1 σ.2)
    (hrec : Recovers es F) : ∃ M, CutMatching es M ∧ max 1 ((cutL es lV).length - M.length) ≤ F.length := by
  obtain ⟨hFne, hcov⟩ := (minimum_placement hes hesn hF hconn h3 x0).mp hrec
  let G := dedupL F
  have hGn : G.Nodup := dedupL_nodup F
  have hGF : ∀ f, f ∈ G ↔ f ∈ F := fun f => dedupL_mem f F
  have hasg : ∀ v, CutV es v → asgF G v ∈ G ∧ ((asgF G v).1 = v ∨ (asgF G v).2 = v) := by
    intro v hv
    obtain ⟨σ, hσ, hσv⟩ := hcov v hv
    cases h : G.find? (fun f => decide (f.1 = v ∨ f.2 = v)) with
    | none =>
      rw [List.find?_eq_none] at h
      exact absurd (decide_eq_true hσv) (h σ ((hGF σ).mpr hσ))
    | some f =>
      have e : asgF G v = f := by unfold asgF; rw [h]
      rw [e]
      exact ⟨List.mem_of_find?_eq_some h, by have := List.find?_some h; simpa using this⟩
  let A := cutL es lV
  have hAcut : ∀ v ∈ A, CutV es v := fun v hv => of_decide_eq_true (List.mem_filter.mp hv).2
  let c : V × V → Nat := fun f => (A.filter (fun (v : V) => decide (asgF G v = f))).length
  have hsum : (G.map c).sum = A.length :=
    count_by_key (asgF G) G hGn A (fun v hv => (hasg v (hAcut v hv)).1)
  have hsub : ∀ f : V × V, ∀ v ∈ A.filter (fun (v : V) => decide (asgF G v = f)), v ∈ [f.1, f.2] := by
    intro f v hv
    obtain ⟨hvA, hvf⟩ := List.mem_filter.mp hv
    have e : asgF G v = f := of_decide_eq_true hvf
    rcases (hasg v (hAcut v hvA)).2 with h | h
    · rw [e] at h; rw [← h]; simp
    · rw [e] at h; rw [← h]; simp
  have hAn : A.Nodup := (List.filter_sublist _).nodup hVn
  have hc2 : ∀ f : V × V, c f ≤ 2 := fun f =>
    nodup_length_le _ [f.1, f.2] ((List.filter_sublist _).nodup hAn) (hsub f)
  let M := G.filter (fun f => decide (c f = 2))
  have both : ∀ f ∈ M, asgF G f.1 = f ∧ asgF G f.2 = f ∧ f.1 ∈ A ∧ f.2 ∈ A := by
    intro f hf
    have h2 : c f = 2 := of_decide_eq_true (List.mem_filter.mp hf).2
    have hn : (A.filter (fun (v : V) => decide (asgF G v = f))).Nodup := (List.filter_sublist _).nodup hAn
    have mem : ∀ w, w ∉ A.filter (fun (v : V) => decide (asgF G v = f)) → w = f.1 ∨ w = f.2 → False := by
      intro w hw hw'
      have : (A.filter (fun (v : V) => decide (asgF G v = f))).length ≤ 1 := by
        rcases hw' with rfl | rfl
        · exact nodup_length_le _ [f.2] hn (fun v hv => by
            rcases List.mem_cons.mp (hsub f v hv) with e | e
            · exact absurd (e ▸ hv) hw
            · exact e)
        · exact nodup_length_le _ [f.1] hn (fun v hv => by
            rcases List.mem_cons.mp (hsub f v hv) with e | e
            · exact List.mem_singleton.mpr e
            · exact absurd ((List.mem_singleton.mp e) ▸ hv) hw)
      have : c f ≤ 1 := this
      omega
    have m1 : f.1 ∈ A.filter (fun (v : V) => decide (asgF G v = f)) :=
      Classical.byContradiction fun h => mem f.1 h (Or.inl rfl)
    have m2 : f.2 ∈ A.filter (fun (v : V) => decide (asgF G v = f)) :=
      Classical.byContradiction fun h => mem f.2 h (Or.inr rfl)
    exact ⟨of_decide_eq_true (List.mem_filter.mp m1).2, of_decide_eq_true (List.mem_filter.mp m2).2,
      (List.mem_filter.mp m1).1, (List.mem_filter.mp m2).1⟩
  refine ⟨M, ⟨fun m hm => ⟨hF m ((hGF m).mp (List.mem_filter.mp hm).1), hAcut _ (both m hm).2.2.1,
    hAcut _ (both m hm).2.2.2⟩, (List.filter_sublist _).nodup hGn, fun m hm m' hm' hne => ?_⟩, ?_⟩
  · obtain ⟨a1, a2, _, _⟩ := both m hm
    obtain ⟨b1, b2, _, _⟩ := both m' hm'
    refine ⟨fun e => hne ?_, fun e => hne ?_, fun e => hne ?_, fun e => hne ?_⟩
    · rw [← a1, ← b1, e]
    · rw [← a1, ← b2, e]
    · rw [← a2, ← b1, e]
    · rw [← a2, ← b2, e]
  · have hle : (G.map c).sum ≤ (G.map (fun f => 1 + (if decide (c f = 2) = true then 1 else 0))).sum :=
      sum_le_sum _ _ (fun f => by
        have := hc2 f
        by_cases h : c f = 2
        · simp [h]
        · simp [h]; omega) G
    rw [sum_add_map, sum_const_mul, sum_ite_one] at hle
    have hGl : G.length ≤ F.length := dedupL_len F
    have hFl : 1 ≤ F.length := by
      cases F with
      | nil => exact absurd rfl hFne
      | cons _ _ => simp
    have hM : M.length = (G.filter (fun f => decide (c f = 2))).length := rfl
    show max 1 (A.length - M.length) ≤ F.length
    omega
/-- Upper bound: a matching M of the cut vertices, plus one edge at each unmatched cut vertex, recovers with
    max(1, |A| − |M|) edges ("Use a maximum matching of the graph induced by the cut vertices, then cover each unmatched
    cut vertex by any incident edge."). -/
theorem placement_upper (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (x0 : V)
    (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (M : List (V × V)) (hM : CutMatching es M) :
    ∃ F, (∀ σ ∈ F, JAdj es σ.1 σ.2) ∧ Recovers es F ∧ F.length = max 1 ((cutL es lV).length - M.length) := by
  have h1 : ∀ a : V, ∃ z, z ≠ a := fun a => by obtain ⟨z, hz, _⟩ := h3 a a; exact ⟨z, hz⟩
  have hnb : ∀ v, ∃ b, JAdj es v b := fun v => by
    obtain ⟨z, hz⟩ := h1 v
    obtain ⟨l, hw, hl⟩ := hconn v z
    exact walk_first_nbr v z hz l hw hl
  let inc : V → V × V := fun v => (v, Classical.choose (hnb v))
  have hinc : ∀ v, JAdj es (inc v).1 (inc v).2 := fun v => Classical.choose_spec (hnb v)
  let Ep := M.map Prod.fst ++ M.map Prod.snd
  obtain ⟨hEn, hEl⟩ := matching_ends M hM
  have hEsub : ∀ a ∈ Ep, a ∈ cutL es lV := by
    intro a ha
    refine List.mem_filter.mpr ⟨hVall a, decide_eq_true ?_⟩
    rcases List.mem_append.mp ha with h | h <;> obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h
    · exact (hM.1 m hm).2.1
    · exact (hM.1 m hm).2.2
  let U := (cutL es lV).filter (fun v => !decide (v ∈ Ep))
  have hcutn : (cutL es lV).Nodup := (List.filter_sublist _).nodup hVn
  have hEcount : ((cutL es lV).filter (fun v => decide (v ∈ Ep))).length = Ep.length := by
    apply Nat.le_antisymm
    · exact nodup_length_le _ Ep ((List.filter_sublist _).nodup hcutn)
        (fun a ha => of_decide_eq_true (List.mem_filter.mp ha).2)
    · exact nodup_length_le Ep _ hEn (fun a ha => List.mem_filter.mpr ⟨hEsub a ha, decide_eq_true ha⟩)
  have hU : U.length + 2 * M.length = (cutL es lV).length := by
    have hc : ((cutL es lV).filter (fun v => decide (v ∈ Ep))).length + U.length = (cutL es lV).length :=
      filter_compl_len _ _
    have hEl' : Ep.length = 2 * M.length := hEl
    omega
  have hcut : ∀ v, CutV es v → v ∈ cutL es lV := fun v hv => List.mem_filter.mpr ⟨hVall v, decide_eq_true hv⟩
  by_cases h0 : (cutL es lV).length - M.length = 0
  · refine ⟨[inc x0], fun σ hσ => by rw [List.mem_singleton.mp hσ]; exact hinc x0, ?_, by rw [h0]; rfl⟩
    refine (minimum_placement hes hesn (fun σ hσ => by rw [List.mem_singleton.mp hσ]; exact hinc x0) hconn h3 x0).mpr
      ⟨List.cons_ne_nil _ _, fun v hv => ?_⟩
    have hl : (cutL es lV).length = 0 := by have := matching_le lV hVall M hM; omega
    have := hcut v hv
    rw [List.eq_nil_of_length_eq_zero hl] at this
    exact absurd this (List.not_mem_nil v)
  · have hF : ∀ σ ∈ M ++ U.map inc, JAdj es σ.1 σ.2 := by
      intro σ hσ
      rcases List.mem_append.mp hσ with h | h
      · exact (hM.1 σ h).1
      · obtain ⟨v, _, rfl⟩ := List.mem_map.mp h; exact hinc v
    have hlen : (M ++ U.map inc).length = (cutL es lV).length - M.length := by
      simp only [List.length_append, List.length_map]; omega
    refine ⟨M ++ U.map inc, hF, ?_, by rw [hlen]; omega⟩
    refine (minimum_placement hes hesn hF hconn h3 x0).mpr ⟨fun h => h0 (by rw [← hlen, h]; rfl), fun v hv => ?_⟩
    by_cases hvE : v ∈ Ep
    · rcases List.mem_append.mp hvE with h | h <;> obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h
      · exact ⟨m, List.mem_append_left _ hm, Or.inl rfl⟩
      · exact ⟨m, List.mem_append_left _ hm, Or.inr rfl⟩
    · exact ⟨inc v, List.mem_append_right _ (List.mem_map.mpr ⟨v, List.mem_filter.mpr ⟨hcut v hv, by simp [hvE]⟩, rfl⟩),
        Or.inl rfl⟩
/-- The Minimum Placement Theorem's count: "The exact minimum number of sensed edges is max(1, |A| − ν(G[A]))". A
    largest matching M₀ of the cut vertices exists; every recovering bank has at least max(1, |A| − |M₀|) edges; and
    some recovering bank has exactly that many. -/
theorem placement_minimum (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (x0 : V)
    (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) :
    ∃ M₀, CutMatching es M₀ ∧ (∀ M, CutMatching es M → M.length ≤ M₀.length) ∧
      (∀ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) → Recovers es F →
        max 1 ((cutL es lV).length - M₀.length) ≤ F.length) ∧
      ∃ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) ∧ Recovers es F ∧
        F.length = max 1 ((cutL es lV).length - M₀.length) := by
  obtain ⟨k, ⟨M₀, hM₀, hk⟩, hmax⟩ := exists_max_nat (fun k => ∃ M, CutMatching es M ∧ M.length = k)
    ⟨[], ⟨fun _ h => absurd h (List.not_mem_nil _), List.nodup_nil, fun _ h => absurd h (List.not_mem_nil _)⟩, rfl⟩
    (cutL es lV).length (fun k ⟨M, hM, hl⟩ => by have := matching_le lV hVall M hM; omega)
  subst hk
  refine ⟨M₀, hM₀, fun M hM => hmax _ ⟨M, hM, rfl⟩, fun F hF hrec => ?_,
    placement_upper hes hesn hconn h3 x0 lV hVn hVall M₀ hM₀⟩
  obtain ⟨M, hM, hle⟩ := placement_lower hes hesn hconn h3 x0 lV hVn F hF hrec
  have := hmax _ ⟨M, hM, rfl⟩
  omega
/-- The reference token of a seen token's group is seen, has the same root, and is its own reference. -/
theorem ref_spec (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h1 : ∀ a : V, ∃ z, z ≠ a) (S : List (V × V)) (x z : V) (hz : Seen es S x z) :
    Seen es S x (tokR es x (rootOf es S x (gblk es x z))) ∧
      rootOf es S x (gblk es x (tokR es x (rootOf es S x (gblk es x z)))) = rootOf es S x (gblk es x z) ∧
      tokR es x (rootOf es S x (gblk es x (tokR es x (rootOf es S x (gblk es x z))))) =
        tokR es x (rootOf es S x (gblk es x z)) := by
  obtain ⟨hzx, v, hDv, hv⟩ := hz
  have s := rootOf_spec hes hconn h1 S x _ ⟨v, hv⟩
  obtain ⟨w, hw⟩ := s.2.2
  have ts := tokR_spec hes hconn x _ w hw
  have hr := rootOf_self hes hconn h1 S x _ w hw s.2.1
  obtain ⟨u, hDu, hu⟩ := anc_meets S hes hconn h1 x _ _ s.1 ⟨v, hDv, hv⟩
  exact ⟨⟨ts.1, u, hDu, by rw [ts.2]; exact hu⟩, by rw [ts.2, hr], by rw [ts.2, hr]⟩
theorem filter_ne_len (lV : List V) (hVn : lV.Nodup) (x : V) (hx : x ∈ lV) :
    (lV.filter (fun z => decide (z ≠ x))).length + 1 = lV.length := by
  have := filter_succ (fun _ => true) (fun z => decide (z ≠ x)) x lV hVn hx rfl (by simp) (fun _ _ _ => rfl)
    (fun y _ _ => by by_cases h : y = x; exact Or.inr h; exact Or.inl (by simp [h]))
  have e : ∀ l : List V, l.filter (fun _ => true) = l := fun l => by
    induction l with
    | nil => rfl
    | cons a l ih => rw [List.filter_cons_of_pos rfl, ih]
  rw [e] at this; exact this
theorem allAssign_mem_of (F : List V) (a : V → Bool) (h : ∀ z, z ∉ F → a z = false) : a ∈ allAssign F := by
  obtain ⟨a', ha', hag⟩ := allAssign_cover F a
  have : a' = a := by
    funext z
    by_cases hz : z ∈ F
    · exact hag z hz
    · rw [allAssign_off F a' ha' z hz, h z hz]
  exact this ▸ ha'
/-- The residual fibres: from any start, the bit patterns (bit false at the vacancy) giving the same answers as it
    number exactly 2^(n−1−r(S)). -/
theorem junction_fibre (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) {S : List (V × V)}
    (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h1 : ∀ a : V, ∃ z, z ≠ a) (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) (β : V → Bool) :
    ((allAssign (lV.filter (fun z => decide (z ≠ x)))).filter (fun a => decide (JEquiv es S (x, β) (x, a)))).length =
      2 ^ (lV.length - 1 - rS es S lV) := by
  let T := lV.filter (fun z => decide (z ≠ x))
  let Q := T.filter (fun z => !decide (FreeT es S x z))
  let ref : V → V := fun z => tokR es x (rootOf es S x (gblk es x z))
  have hTn : T.Nodup := (List.filter_sublist _).nodup hVn
  have hQn : Q.Nodup := (List.filter_sublist _).nodup hTn
  have memT : ∀ z, z ∈ T ↔ z ≠ x := fun z => by
    simp only [T, List.mem_filter, decide_eq_true_eq]; exact ⟨fun h => h.2, fun h => ⟨hVall z, h⟩⟩
  have memQ : ∀ z, z ∈ Q ↔ z ≠ x ∧ ¬ FreeT es S x z := fun z => by
    simp only [Q, List.mem_filter, memT]; simp
  -- the size of Q
  have hQl : Q.length = lV.length - 1 - rS es S lV := by
    have hc : (T.filter (fun z => decide (FreeT es S x z))).length + Q.length = T.length := filter_compl_len _ _
    have hTF : T.filter (fun z => decide (FreeT es S x z)) = lV.filter (fun z => decide (FreeT es S x z)) := by
      show (lV.filter _).filter _ = _
      rw [List.filter_filter]
      apply List.filter_congr
      intro z _
      by_cases hf : FreeT es S x z
      · have : z ≠ x := hf.1.1
        simp [hf, this]
      · simp [hf]
    rw [hTF, free_count hes hesn hconn h1 S lV hVn hVall x] at hc
    have := filter_ne_len lV hVn x (hVall x)
    show Q.length = _
    have hTl : T.length + 1 = lV.length := this
    omega
  let inFib : (V → Bool) → Bool := fun a => decide (JEquiv es S (x, β) (x, a))
  let Fib := (allAssign T).filter inFib
  have hFibn : Fib.Nodup := (List.filter_sublist _).nodup (allAssign_nodup T hTn)
  have hgroups := junction_groups hes hsens hconn h1 x β
  -- restriction to Q, and its inverse
  let Φ : (V → Bool) → (V → Bool) := fun a z => if z ∈ Q then a z else false
  let Ψ : (V → Bool) → (V → Bool) := fun b z =>
    if z = x then false else if FreeT es S x z then xor (xor (β z) (β (ref z))) (b (ref z)) else b z
  have refQ : ∀ z, Seen es S x z → ref z ∈ Q := by
    intro z hz
    obtain ⟨hs, _, htt⟩ := ref_spec hes hconn h1 S x z hz
    exact (memQ _).mpr ⟨hs.1, fun hf => hf.2 htt⟩
  have Ψin : ∀ b, Ψ b ∈ Fib := by
    intro b
    refine List.mem_filter.mpr ⟨allAssign_mem_of T _ (fun z hz => ?_), decide_eq_true ?_⟩
    · have : z = x := Classical.byContradiction fun h => hz ((memT z).mpr h)
      simp [Ψ, this]
    · apply (hgroups (Ψ b)).mpr
      have key : ∀ z, Seen es S x z → xor (β z) (Ψ b z) = xor (β (ref z)) (b (ref z)) := by
        intro z hz
        have hzx : z ≠ x := hz.1
        by_cases hf : FreeT es S x z
        · simp only [Ψ, hzx, hf, if_false, if_true]
          cases β z <;> cases β (ref z) <;> cases b (ref z) <;> rfl
        · have hr : ref z = z := Classical.byContradiction fun h => hf ⟨hz, h⟩
          simp only [Ψ, hzx, hf, if_false]; rw [hr]
      intro z z' hz hz' hr
      rw [key z hz, key z' hz']
      show xor (β (tokR es x (rootOf es S x (gblk es x z)))) (b (tokR es x (rootOf es S x (gblk es x z)))) =
        xor (β (tokR es x (rootOf es S x (gblk es x z')))) (b (tokR es x (rootOf es S x (gblk es x z'))))
      rw [hr]
  have ΦΨ : ∀ b ∈ allAssign Q, Φ (Ψ b) = b := by
    intro b hb
    funext z
    by_cases hzQ : z ∈ Q
    · obtain ⟨hzx, hf⟩ := (memQ z).mp hzQ
      simp [Φ, Ψ, hzQ, hzx, hf]
    · simp only [Φ, hzQ, if_false]; exact (allAssign_off Q b hb z hzQ).symm
  have ΨΦ : ∀ a ∈ Fib, Ψ (Φ a) = a := by
    intro a ha
    obtain ⟨haT, haE⟩ := List.mem_filter.mp ha
    have he : JEquiv es S (x, β) (x, a) := of_decide_eq_true haE
    have hg := (hgroups a).mp he
    funext z
    by_cases hzx : z = x
    · subst hzx; simp only [Ψ, if_true]
      exact (allAssign_off T a haT z (fun h => ((memT z).mp h) rfl)).symm
    · by_cases hf : FreeT es S x z
      · obtain ⟨hs, hrr, _⟩ := ref_spec hes hconn h1 S x z hf.1
        have e := hg z (ref z) hf.1 hs hrr.symm
        have hrQ : ref z ∈ Q := refQ z hf.1
        simp only [Ψ, Φ, hzx, hf, hrQ, if_false, if_true]
        revert e; cases β z <;> cases a z <;> cases β (ref z) <;> cases a (ref z) <;> simp
      · have hzQ : z ∈ Q := (memQ z).mpr ⟨hzx, hf⟩
        simp [Ψ, Φ, hzx, hf, hzQ]
  have Φin : ∀ a, Φ a ∈ allAssign Q := fun a =>
    allAssign_mem_of Q _ (fun z hz => by simp [Φ, hz])
  rw [← hQl, ← allAssign_len Q]
  apply Nat.le_antisymm
  · have hn := nodup_map_on Φ Fib (fun a ha a' ha' e => by rw [← ΨΦ a ha, ← ΨΦ a' ha', e]) hFibn
    have := nodup_length_le _ (allAssign Q) hn (fun c hc => by
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hc; exact Φin a)
    rwa [List.length_map] at this
  · have hn := nodup_map_on Ψ (allAssign Q) (fun b hb b' hb' e => by rw [← ΦΨ b hb, ← ΦΨ b' hb', e])
      (allAssign_nodup Q hQn)
    have := nodup_length_le _ Fib hn (fun c hc => by obtain ⟨b, _, rfl⟩ := List.mem_map.mp hc; exact Ψin b)
    rwa [List.length_map] at this
/-- "Exact labels in each residual fibre 2^k", with k = n−2−r(S). A relative state is a bit pattern up to common
    complement (bit false at the vacancy); R lists one pattern per relative state of the fibre of (x, β): every pattern
    of the fibre is in R or has its complement in R, no two members of R are complementary, and R has 2^(n−2−r(S))
    members. -/
theorem junction_fibre_states (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) {S : List (V × V)}
    (hsens : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h1 : ∀ a : V, ∃ z, z ≠ a) (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) (β : V → Bool) :
    let T := lV.filter (fun z => decide (z ≠ x))
    let comp : (V → Bool) → (V → Bool) := fun a z => if z = x then false else !a z
    ∃ R : List (V → Bool), R.Nodup ∧ R.length = 2 ^ (lV.length - 2 - rS es S lV) ∧
      (∀ a ∈ R, a ∈ allAssign T ∧ JEquiv es S (x, β) (x, a)) ∧
      (∀ a ∈ allAssign T, JEquiv es S (x, β) (x, a) → a ∈ R ∨ comp a ∈ R) ∧
      (∀ a ∈ R, comp a ∉ R) := by
  intro T comp
  let Fib := (allAssign T).filter (fun a => decide (JEquiv es S (x, β) (x, a)))
  have hTn : T.Nodup := (List.filter_sublist _).nodup hVn
  have hFibn : Fib.Nodup := (List.filter_sublist _).nodup (allAssign_nodup T hTn)
  have hlen : Fib.length = 2 ^ (lV.length - 1 - rS es S lV) := junction_fibre hes hesn hsens hconn h1 lV hVn hVall x β
  have hgroups := junction_groups hes hsens hconn h1 x β
  obtain ⟨t0, ht0⟩ := h1 x
  have ht0T : t0 ∈ T := List.mem_filter.mpr ⟨hVall t0, decide_eq_true ht0⟩
  have compF : ∀ a ∈ Fib, comp a ∈ Fib := by
    intro a ha
    obtain ⟨haT, haE⟩ := List.mem_filter.mp ha
    have hg := (hgroups a).mp (of_decide_eq_true haE)
    refine List.mem_filter.mpr ⟨allAssign_mem_of T _ (fun z hz => ?_), decide_eq_true ((hgroups (comp a)).mpr ?_)⟩
    · have : z = x := Classical.byContradiction fun h => hz (List.mem_filter.mpr ⟨hVall z, decide_eq_true h⟩)
      simp [comp, this]
    · intro z z' hz hz' hr
      have e := hg z z' hz hz' hr
      simp only [comp, hz.1, hz'.1, if_false]
      revert e; cases β z <;> cases a z <;> cases β z' <;> cases a z' <;> simp
  have compc : ∀ a, comp (comp a) t0 = a t0 ∧ comp a t0 = !a t0 := fun a => by simp [comp, ht0]
  have compinv : ∀ a ∈ Fib, comp (comp a) = a := by
    intro a ha
    funext z
    by_cases hz : z = x
    · subst hz; simp only [comp, if_true]
      exact (allAssign_off T a (List.mem_filter.mp ha).1 z (fun h => (of_decide_eq_true (List.mem_filter.mp h).2) rfl)).symm
    · simp [comp, hz]
  let R := Fib.filter (fun a => !a t0)
  let R1 := Fib.filter (fun a => a t0)
  have hsplit : R1.length + R.length = Fib.length := filter_compl_len _ _
  have hR1R : R1.length = R.length := by
    apply Nat.le_antisymm
    · have hn := nodup_map_on comp R1 (fun a ha a' ha' e => by
        rw [← compinv a (List.mem_filter.mp ha).1, ← compinv a' (List.mem_filter.mp ha').1, e])
        ((List.filter_sublist _).nodup hFibn)
      have := nodup_length_le _ R hn (fun c hc => by
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hc
        obtain ⟨haF, hat⟩ := List.mem_filter.mp ha
        exact List.mem_filter.mpr ⟨compF a haF, by simp [(compc a).2, hat]⟩)
      rwa [List.length_map] at this
    · have hn := nodup_map_on comp R (fun a ha a' ha' e => by
        rw [← compinv a (List.mem_filter.mp ha).1, ← compinv a' (List.mem_filter.mp ha').1, e])
        ((List.filter_sublist _).nodup hFibn)
      have := nodup_length_le _ R1 hn (fun c hc => by
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hc
        obtain ⟨haF, hat⟩ := List.mem_filter.mp ha
        exact List.mem_filter.mpr ⟨compF a haF, by simpa [(compc a).2] using hat⟩)
      rwa [List.length_map] at this
  -- the exponent n − 1 − r(S) is at least 1
  have hpos : 1 ≤ lV.length - 1 - rS es S lV := by
    apply Classical.byContradiction; intro h
    have h0 : lV.length - 1 - rS es S lV = 0 := by omega
    rw [h0] at hlen
    -- a fibre with one pattern: but a pattern and its complement are both in it, and differ at t0
    have hβ : ∃ a ∈ Fib, True := by
      obtain ⟨a, ha, hag⟩ := allAssign_cover T β
      refine ⟨a, List.mem_filter.mpr ⟨ha, decide_eq_true ((hgroups a).mpr (fun z z' hz hz' _ => ?_))⟩, trivial⟩
      have e1 := hag z (List.mem_filter.mpr ⟨hVall z, decide_eq_true hz.1⟩)
      have e2 := hag z' (List.mem_filter.mpr ⟨hVall z', decide_eq_true hz'.1⟩)
      rw [e1, e2]; cases β z <;> cases β z' <;> rfl
    obtain ⟨a, ha, _⟩ := hβ
    have hca := compF a ha
    have hne : a ≠ comp a := fun e => by
      have := congrFun e t0
      rw [(compc a).2] at this
      cases h : a t0 <;> simp [h] at this
    have := two_le_of_ne Fib a (comp a) ha hca hne
    simp at hlen
    omega
  refine ⟨R, (List.filter_sublist _).nodup hFibn, ?_, ?_, ?_, ?_⟩
  · have h2 : 2 ^ (lV.length - 1 - rS es S lV) = 2 * 2 ^ (lV.length - 2 - rS es S lV) := by
      rw [show lV.length - 1 - rS es S lV = (lV.length - 2 - rS es S lV) + 1 by omega, Nat.pow_succ]; omega
    omega
  · intro a ha
    obtain ⟨haF, _⟩ := List.mem_filter.mp ha
    obtain ⟨haT, haE⟩ := List.mem_filter.mp haF
    exact ⟨haT, of_decide_eq_true haE⟩
  · intro a ha he
    have haF : a ∈ Fib := List.mem_filter.mpr ⟨ha, decide_eq_true he⟩
    cases hat : a t0
    · exact Or.inl (List.mem_filter.mpr ⟨haF, by simp [hat]⟩)
    · exact Or.inr (List.mem_filter.mpr ⟨compF a haF, by simp [(compc a).2, hat]⟩)
  · intro a ha hca
    have h1' := (List.mem_filter.mp ha).2
    have h2' := (List.mem_filter.mp hca).2
    rw [(compc a).2] at h2'
    cases hat : a t0 <;> simp [hat] at h1' h2'
theorem jequiv_refl (S : List (V × V)) (s : V × (V → Bool)) : JEquiv es S s s := fun _ _ => ⟨fun _ _ => rfl, fun _ _ => rfl⟩
theorem jequiv_symm (S : List (V × V)) (s t : V × (V → Bool)) (h : JEquiv es S s t) : JEquiv es S t s :=
  fun w hw => ⟨fun e he => ((h w hw).1 e he).symm, fun σ hσ => ((h w hw).2 σ hσ).symm⟩
theorem jequiv_trans (S : List (V × V)) (s t r : V × (V → Bool)) (h1 : JEquiv es S s t) (h2 : JEquiv es S t r) :
    JEquiv es S s r :=
  fun w hw => ⟨fun e he => ((h1 w hw).1 e he).trans ((h2 w hw).1 e he),
    fun σ hσ => ((h1 w hw).2 σ hσ).trans ((h2 w hw).2 σ hσ)⟩
/-- The record of two banks together is the pair of their records. -/
theorem jequiv_append (S T : List (V × V)) (s t : V × (V → Bool)) :
    JEquiv es (S ++ T) s t ↔ JEquiv es S s t ∧ JEquiv es T s t := by
  constructor
  · intro h
    exact ⟨fun w hw => ⟨(h w hw).1, fun σ hσ => (h w hw).2 σ (List.mem_append_left T hσ)⟩,
      fun w hw => ⟨(h w hw).1, fun σ hσ => (h w hw).2 σ (List.mem_append_right S hσ)⟩⟩
  · intro ⟨h1, h2⟩ w hw
    refine ⟨(h1 w hw).1, fun σ hσ => ?_⟩
    rcases List.mem_append.mp hσ with h | h
    · exact (h1 w hw).2 σ h
    · exact (h2 w hw).2 σ h
/-- Dynamic descent: equal records stay equal under a common request. -/
theorem jequiv_step (S : List (V × V)) (s t : V × (V → Bool)) (h : JEquiv es S s t) (e : V × V) (he : e ∈ es) :
    JEquiv es S (jmove e s) (jmove e t) := fun w hw => by
  have := h (e :: w) (fun f hf => by
    rcases List.mem_cons.mp hf with h | h
    · exact h ▸ he
    · exact hw f h)
  exact this
/-- The two records commute: a common start for an S-report and a T-report exists in either order. Two starts with
    the same vacancy are joined S-then-T exactly when they are joined T-then-S. -/
theorem records_commute (S T : List (V × V)) (x : V) (β β' : V → Bool) :
    (∃ u, JEquiv es S (x, β) (x, u) ∧ JEquiv es T (x, u) (x, β')) →
      ∃ u, JEquiv es T (x, β) (x, u) ∧ JEquiv es S (x, u) (x, β') := by
  rintro ⟨u, h1, h2⟩
  let u' : V → Bool := fun z => xor (β z) (xor (u z) (β' z))
  refine ⟨u', ?_, ?_⟩
  · rw [junction_reduction] at h2 ⊢
    have e : (fun z => xor (β z) (u' z)) = (fun z => xor (u z) (β' z)) := by
      funext z; show xor (β z) (xor (β z) (xor (u z) (β' z))) = _; cases β z <;> cases u z <;> cases β' z <;> rfl
    rw [e]; exact h2
  · rw [junction_reduction] at h1 ⊢
    have e : (fun z => xor (u' z) (β' z)) = (fun z => xor (β z) (u z)) := by
      funext z; show xor (xor (β z) (xor (u z) (β' z))) (β' z) = _; cases β z <;> cases u z <;> cases β' z <;> rfl
    rw [e]; exact h1
/-- The common record C of two banks: starts joined through a common start. -/
def JoinRec (es S T : List (V × V)) (s t : V × (V → Bool)) : Prop :=
  ∃ u, JEquiv es S s u ∧ JEquiv es T u t
/-- The Simultaneous Descent Theorem, in the form of commuting records: for any two banks on a connected network with
    at least three sites, the common record is an equivalence; two reports have a common start exactly when they are
    joined in it; any target that both records recover is recovered by it; and it is stable under common requests. -/
theorem simultaneous_descent (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (S T : List (V × V)) :
    (∀ s, JoinRec es S T s s) ∧ (∀ s t, JoinRec es S T s t → JoinRec es S T t s) ∧
      (∀ s t r, JoinRec es S T s t → JoinRec es S T t r → JoinRec es S T s r) ∧
      (∀ s t, JoinRec es S T s t ↔ ∃ u, JEquiv es S u s ∧ JEquiv es T u t) ∧
      (∀ (α : Type) (f : V × (V → Bool) → α), (∀ s t, JEquiv es S s t → f s = f t) →
        (∀ s t, JEquiv es T s t → f s = f t) → ∀ s t, JoinRec es S T s t → f s = f t) ∧
      (∀ s t e, e ∈ es → JoinRec es S T s t → JoinRec es S T (jmove e s) (jmove e t)) := by
  have pos : ∀ (B : List (V × V)) (s t : V × (V → Bool)), JEquiv es B s t → s.1 = t.1 := fun B s t h =>
    Classical.byContradiction fun hne => junction_position hconn h3 s.1 t.1 hne s.2 t.2 h
  have comm : ∀ s t, JoinRec es S T s t → JoinRec es T S s t := by
    rintro ⟨x, β⟩ ⟨x', β'⟩ ⟨⟨y, u⟩, h1, h2⟩
    have e1 := pos S _ _ h1
    have e2 := pos T _ _ h2
    simp only at e1 e2
    subst e1; subst e2
    obtain ⟨u', h3', h4⟩ := records_commute S T x β β' ⟨u, h1, h2⟩
    exact ⟨(x, u'), h3', h4⟩
  have comm' : ∀ s t, JoinRec es T S s t → JoinRec es S T s t := by
    rintro ⟨x, β⟩ ⟨x', β'⟩ ⟨⟨y, u⟩, h1, h2⟩
    have e1 := pos T _ _ h1
    have e2 := pos S _ _ h2
    simp only at e1 e2
    subst e1; subst e2
    obtain ⟨u', h3', h4⟩ := records_commute T S x β β' ⟨u, h1, h2⟩
    exact ⟨(x, u'), h3', h4⟩
  have paste : ∀ s t, JoinRec es S T s t ↔ ∃ u, JEquiv es S u s ∧ JEquiv es T u t := by
    intro s t
    constructor
    · rintro ⟨u, h1, h2⟩; exact ⟨u, jequiv_symm S s u h1, h2⟩
    · rintro ⟨u, h1, h2⟩; exact ⟨u, jequiv_symm S u s h1, h2⟩
  refine ⟨fun s => ⟨s, jequiv_refl S s, jequiv_refl T s⟩, fun s t h => ?_, fun s t r h1 h2 => ?_, paste,
    fun α f hS hT s t ⟨u, h1, h2⟩ => (hS s u h1).trans (hT u t h2),
    fun s t e he ⟨u, h1, h2⟩ => ⟨jmove e u, jequiv_step S s u h1 e he, jequiv_step T u t h2 e he⟩⟩
  · obtain ⟨u, h1, h2⟩ := comm s t h
    exact ⟨u, jequiv_symm S u t h2, jequiv_symm T s u h1⟩
  · obtain ⟨u, hsu, hut⟩ := h1
    obtain ⟨v, htv, hvr⟩ := h2
    obtain ⟨w, huw, hwv⟩ := comm' u v ⟨t, hut, htv⟩
    exact ⟨w, jequiv_trans S s u w hsu huw, jequiv_trans T w v r hwv hvr⟩
omit [DecidableEq V] in
theorem ds_append (S T : List (V × V)) (v : V) : DS (S ++ T) v ↔ DS S v ∨ DS T v := by
  unfold DS
  constructor
  · rintro ⟨σ, hσ, h⟩
    rcases List.mem_append.mp hσ with h' | h'
    · exact Or.inl ⟨σ, h', h⟩
    · exact Or.inr ⟨σ, h', h⟩
  · rintro (⟨σ, hσ, h⟩ | ⟨σ, hσ, h⟩)
    · exact ⟨σ, List.mem_append_left T hσ, h⟩
    · exact ⟨σ, List.mem_append_right S hσ, h⟩
theorem rS_ind (S : List (V × V)) (lV : List V) :
    rS es S lV = ((blocksL es).map (fun C => if decide (∃ v, DS S v ∧ GMem es C v) = true then
        bsize es lV C - 2 else 0)).sum +
      (lV.map (fun v => if decide (DS S v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum := by
  unfold rS BD Dl
  rw [sum_filter_ite, sum_filter_ite, sum_filter_ite]
/-- "a sensor's marginal gain can only decrease when more sensors are already installed": the binary rank r is
    submodular. For banks S ⊆ S' (by sensor ends) and any bank T, r(S' ∪ T) − r(S') ≤ r(S ∪ T) − r(S). -/
theorem rS_submodular (S S' T : List (V × V)) (lV : List V) (h : ∀ v, DS S v → DS S' v) :
    rS es (S' ++ T) lV + rS es S lV ≤ rS es (S ++ T) lV + rS es S' lV := by
  rw [rS_ind, rS_ind, rS_ind, rS_ind]
  have meets : ∀ (B : List (V × V)) (C : V × V), (∃ v, DS (B ++ T) v ∧ GMem es C v) ↔
      (∃ v, DS B v ∧ GMem es C v) ∨ (∃ v, DS T v ∧ GMem es C v) := by
    intro B C
    constructor
    · rintro ⟨v, hv, hC⟩
      rcases (ds_append B T v).mp hv with h' | h'
      · exact Or.inl ⟨v, h', hC⟩
      · exact Or.inr ⟨v, h', hC⟩
    · rintro (⟨v, hv, hC⟩ | ⟨v, hv, hC⟩)
      · exact ⟨v, (ds_append B T v).mpr (Or.inl hv), hC⟩
      · exact ⟨v, (ds_append B T v).mpr (Or.inr hv), hC⟩
  have hb : ((blocksL es).map (fun C => if decide (∃ v, DS (S' ++ T) v ∧ GMem es C v) = true then
        bsize es lV C - 2 else 0)).sum +
      ((blocksL es).map (fun C => if decide (∃ v, DS S v ∧ GMem es C v) = true then bsize es lV C - 2 else 0)).sum ≤
      ((blocksL es).map (fun C => if decide (∃ v, DS (S ++ T) v ∧ GMem es C v) = true then
        bsize es lV C - 2 else 0)).sum +
      ((blocksL es).map (fun C => if decide (∃ v, DS S' v ∧ GMem es C v) = true then bsize es lV C - 2 else 0)).sum := by
    rw [← sum_add_map, ← sum_add_map]
    apply sum_le_sum
    intro C
    have m1 := meets S' C
    have m2 := meets S C
    by_cases ha : ∃ v, DS S v ∧ GMem es C v
    · have ha' : ∃ v, DS S' v ∧ GMem es C v := by obtain ⟨v, hv, hC⟩ := ha; exact ⟨v, h v hv, hC⟩
      have e1 : ∃ v, DS (S' ++ T) v ∧ GMem es C v := m1.mpr (Or.inl ha')
      have e2 : ∃ v, DS (S ++ T) v ∧ GMem es C v := m2.mpr (Or.inl ha)
      simp [ha, ha', e1, e2]
    · by_cases ht : ∃ v, DS T v ∧ GMem es C v
      · have e1 : ∃ v, DS (S' ++ T) v ∧ GMem es C v := m1.mpr (Or.inr ht)
        have e2 : ∃ v, DS (S ++ T) v ∧ GMem es C v := m2.mpr (Or.inr ht)
        by_cases ha' : ∃ v, DS S' v ∧ GMem es C v <;> simp [ha, ha', e1, e2]
      · have e2 : ¬ ∃ v, DS (S ++ T) v ∧ GMem es C v := fun h' => (m2.mp h').elim ha ht
        by_cases ha' : ∃ v, DS S' v ∧ GMem es C v
        · have e1 : ∃ v, DS (S' ++ T) v ∧ GMem es C v := m1.mpr (Or.inl ha')
          simp [ha, ha', e1, e2]
        · have e1 : ¬ ∃ v, DS (S' ++ T) v ∧ GMem es C v := fun h' => (m1.mp h').elim ha' ht
          simp [ha, ha', e1, e2]
  have hv : (lV.map (fun v => if decide (DS (S' ++ T) v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum +
      (lV.map (fun v => if decide (DS S v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum ≤
      (lV.map (fun v => if decide (DS (S ++ T) v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum +
      (lV.map (fun v => if decide (DS S' v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum := by
    rw [← sum_add_map, ← sum_add_map]
    apply sum_le_sum
    intro v
    have d1 := ds_append S' T v
    have d2 := ds_append S T v
    by_cases ha : DS S v
    · have ha' := h v ha
      simp [ha, ha', d1.mpr (Or.inl ha'), d2.mpr (Or.inl ha)]
    · by_cases ht : DS T v
      · by_cases ha' : DS S' v <;> simp [ha, ha', ht, d1.mpr (Or.inr ht), d2.mpr (Or.inr ht)]
      · have e2 : ¬ DS (S ++ T) v := fun h' => (d2.mp h').elim ha ht
        by_cases ha' : DS S' v
        · simp [ha, ha', e2, d1.mpr (Or.inl ha')]
        · have e1 : ¬ DS (S' ++ T) v := fun h' => (d1.mp h').elim ha' ht
          simp [ha, ha', e1, e2]
  omega
/-- The coordinates two banks share: internal coordinates of blocks both banks meet, and junction coordinates at
    common sensor ends that are cut vertices (|F(S) ∩ F(T)| in the source's tree coordinates). -/
noncomputable def rShared (es S T : List (V × V)) (lV : List V) : Nat :=
  ((blocksL es).map (fun C => if decide ((∃ v, DS S v ∧ GMem es C v) ∧ (∃ v, DS T v ∧ GMem es C v)) = true then
      bsize es lV C - 2 else 0)).sum +
    (lV.map (fun v => if decide (DS S v ∧ DS T v) = true then
      (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum
/-- Inclusion–exclusion for two banks: r(S ∪ T) + r_shared(S, T) = r(S) + r(T). -/
theorem rS_incl_excl (S T : List (V × V)) (lV : List V) :
    rS es (S ++ T) lV + rShared es S T lV = rS es S lV + rS es T lV := by
  rw [rS_ind, rS_ind, rS_ind]
  unfold rShared
  have meets : ∀ C : V × V, (∃ v, DS (S ++ T) v ∧ GMem es C v) ↔
      (∃ v, DS S v ∧ GMem es C v) ∨ (∃ v, DS T v ∧ GMem es C v) := by
    intro C
    constructor
    · rintro ⟨v, hv, hC⟩
      rcases (ds_append S T v).mp hv with h' | h'
      · exact Or.inl ⟨v, h', hC⟩
      · exact Or.inr ⟨v, h', hC⟩
    · rintro (⟨v, hv, hC⟩ | ⟨v, hv, hC⟩)
      · exact ⟨v, (ds_append S T v).mpr (Or.inl hv), hC⟩
      · exact ⟨v, (ds_append S T v).mpr (Or.inr hv), hC⟩
  have hb : ((blocksL es).map (fun C => if decide (∃ v, DS (S ++ T) v ∧ GMem es C v) = true then
        bsize es lV C - 2 else 0)).sum +
      ((blocksL es).map (fun C => if decide ((∃ v, DS S v ∧ GMem es C v) ∧ (∃ v, DS T v ∧ GMem es C v)) = true then
        bsize es lV C - 2 else 0)).sum =
      ((blocksL es).map (fun C => if decide (∃ v, DS S v ∧ GMem es C v) = true then bsize es lV C - 2 else 0)).sum +
      ((blocksL es).map (fun C => if decide (∃ v, DS T v ∧ GMem es C v) = true then bsize es lV C - 2 else 0)).sum := by
    rw [← sum_add_map, ← sum_add_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro C _
    have m := meets C
    by_cases ha : ∃ v, DS S v ∧ GMem es C v <;> by_cases ht : ∃ v, DS T v ∧ GMem es C v
    · simp [ha, ht, m.mpr (Or.inl ha)]
    · simp [ha, ht, m.mpr (Or.inl ha)]
    · simp [ha, ht, m.mpr (Or.inr ht)]
    · have : ¬ ∃ v, DS (S ++ T) v ∧ GMem es C v := fun h => (m.mp h).elim ha ht
      simp [ha, ht, this]
  have hv : (lV.map (fun v => if decide (DS (S ++ T) v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum +
      (lV.map (fun v => if decide (DS S v ∧ DS T v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum =
      (lV.map (fun v => if decide (DS S v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum +
      (lV.map (fun v => if decide (DS T v) = true then
        (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum := by
    rw [← sum_add_map, ← sum_add_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro v _
    have d := ds_append S T v
    by_cases ha : DS S v <;> by_cases ht : DS T v
    · simp [ha, ht, d.mpr (Or.inl ha)]
    · simp [ha, ht, d.mpr (Or.inl ha)]
    · simp [ha, ht, d.mpr (Or.inr ht)]
    · have : ¬ DS (S ++ T) v := fun h => (d.mp h).elim ha ht
      simp [ha, ht, this]
  omega
end JunctionCount
/-! ## 34. The Coupled Margin Theorem's dimension count (eight-rows/Partial.md: "When it is solvable, the solutions form
    an affine space of dimension |E|-|V|+c, where c is the number of connected components, including isolated
    vertices."). -/
section MarginCount
open Classical
variable {I : Type} [DecidableEq I] (l : List I) (es : List (I × I))
/-- u and v lie in one connected component. -/
def Conn (u v : I) : Prop := Nonempty (Walk (eadj es) u v)
omit [DecidableEq I] in
theorem conn_symm (u v : I) (h : Conn es u v) : Conn es v u := by
  obtain ⟨p⟩ := h; exact ⟨p.reverse (fun _ _ hab => Or.symm hab)⟩
omit [DecidableEq I] in
theorem conn_trans (u v w : I) (h1 : Conn es u v) (h2 : Conn es v w) : Conn es u w := by
  obtain ⟨p⟩ := h1; obtain ⟨q⟩ := h2; exact ⟨p.append q⟩
/-- The representative of a component: its first listed vertex. -/
noncomputable def crep (v : I) : I := (l.find? (fun u => decide (Conn es u v))).getD v
omit [DecidableEq I] in
theorem crep_spec (hall : ∀ x, x ∈ l) (v : I) : Conn es (crep l es v) v := by
  unfold crep
  cases h : l.find? (fun u => decide (Conn es u v)) with
  | none =>
    rw [List.find?_eq_none] at h
    exact absurd (decide_eq_true (⟨Walk.nil v⟩ : Conn es v v)) (h v (hall v))
  | some u =>
    show Conn es u v
    have := List.find?_some h
    simpa using this
omit [DecidableEq I] in
theorem crep_eq (hall : ∀ x, x ∈ l) (v w : I) (h : Conn es v w) : crep l es v = crep l es w := by
  unfold crep
  have : (fun u => decide (Conn es u v)) = (fun u => decide (Conn es u w)) :=
    funext fun u => decide_eq_decide.mpr ⟨fun h' => conn_trans es u v w h' h,
      fun h' => conn_trans es u w v h' (conn_symm es v w h)⟩
  rw [this]
  cases h' : l.find? (fun u => decide (Conn es u w)) with
  | none =>
    exfalso; rw [List.find?_eq_none] at h'
    exact h' w (hall w) (decide_eq_true ⟨Walk.nil w⟩)
  | some u => rfl
/-- The number of connected components, isolated vertices included. -/
noncomputable def ncomp : Nat := (l.filter (fun v => decide (crep l es v = v))).length
omit [DecidableEq I] in
theorem dot_congr' (h b b' : I → Bool) (hb : ∀ i, h i = true → b i = b' i) : dot l h b = dot l h b' := by
  unfold dot
  apply xs_congr
  intro i
  cases hi : h i
  · rfl
  · rw [hb i hi]
theorem dot_split (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (h : I → Bool) (r : I) (hr : h r = true) (b : I → Bool) :
    dot l h b = xor (b r) (dot l (fun w => h w && decide (w ≠ r)) b) := by
  have e : h = fun w => xor (decide (w = r)) (h w && decide (w ≠ r)) := by
    funext w; by_cases hw : w = r
    · subst hw; simp [hr]
    · simp [hw]
  conv => lhs; rw [e]
  rw [dot_xor_left, dot_indicator l hnd r (hall r)]
/-- The solvable demands number 2^(|V| − c): free off one representative per component. -/
theorem solvable_count (hnd : l.Nodup) (hall : ∀ x, x ∈ l) :
    ((allAssign l).filter (fun d => decide (∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d = false))).length =
      2 ^ (l.length - ncomp l es) := by
  let cind : I → I → Bool := fun v0 v => decide (Nonempty (Walk (eadj es) v0 v))
  let NR := l.filter (fun v => !decide (crep l es v = v))
  have hNRn : NR.Nodup := (List.filter_sublist _).nodup hnd
  have memNR : ∀ v, v ∈ NR ↔ crep l es v ≠ v := fun v => by simp [NR, hall v]
  have hNRl : NR.length = l.length - ncomp l es := by
    have : (l.filter (fun v => decide (crep l es v = v))).length + NR.length = l.length := filter_compl_len _ _
    unfold ncomp; omega
  let Ψ : (I → Bool) → (I → Bool) := fun a v =>
    if crep l es v = v then dot l (fun w => cind v w && decide (w ≠ v)) a else a v
  let Φ : (I → Bool) → (I → Bool) := fun d v => if crep l es v = v then false else d v
  have cind_rep : ∀ v0 w, cind v0 w = cind (crep l es v0) w := fun v0 w =>
    decide_eq_decide.mpr ⟨fun h => conn_trans es _ _ _ (crep_spec l es hall v0) h,
      fun h => conn_trans es _ _ _ (conn_symm es _ _ (crep_spec l es hall v0)) h⟩
  have rep_unique : ∀ r w, crep l es r = r → cind r w = true → w ≠ r → crep l es w ≠ w := by
    intro r w hr hw hne hw'
    have : crep l es r = crep l es w := crep_eq l es hall r w (of_decide_eq_true hw)
    exact hne (by rw [← hw', ← this, hr])
  have hcond : ∀ d, (∀ v0, dot l (cind v0) d = false) ↔
      ∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d = false := fun _ => Iff.rfl
  have Ψin : ∀ a, Ψ a ∈ (allAssign l).filter (fun d => decide (∀ v0 : I,
      dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d = false)) := by
    intro a
    refine List.mem_filter.mpr ⟨allAssign_mem_of l _ (fun z hz => absurd (hall z) hz), decide_eq_true ?_⟩
    intro v0
    show dot l (cind v0) (Ψ a) = false
    let r := crep l es v0
    have hr : crep l es r = r := (crep_eq l es hall _ _ (crep_spec l es hall v0)).trans rfl
    have e1 : dot l (cind v0) (Ψ a) = dot l (cind r) (Ψ a) := by
      unfold dot; apply xs_congr; intro w; rw [cind_rep v0 w]
    rw [e1, dot_split l hnd hall (cind r) r (decide_eq_true ⟨Walk.nil r⟩) (Ψ a)]
    have e2 : Ψ a r = dot l (fun w => cind r w && decide (w ≠ r)) a := by simp only [Ψ, hr, if_true]
    have e3 : dot l (fun w => cind r w && decide (w ≠ r)) (Ψ a) = dot l (fun w => cind r w && decide (w ≠ r)) a := by
      apply dot_congr'
      intro w hw
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hw
      have := rep_unique r w hr (by simpa using hw.1) hw.2
      simp only [Ψ, this, if_false]
    rw [e2, e3]; cases dot l (fun w => cind r w && decide (w ≠ r)) a <;> rfl
  have Φin : ∀ d, Φ d ∈ allAssign NR := fun d => allAssign_mem_of NR _ (fun z hz => by
    have : crep l es z = z := Classical.byContradiction fun h => hz ((memNR z).mpr h)
    simp [Φ, this])
  have ΦΨ : ∀ a ∈ allAssign NR, Φ (Ψ a) = a := by
    intro a ha
    funext v
    by_cases hv : crep l es v = v
    · simp only [Φ, hv, if_true]
      exact (allAssign_off NR a ha v (fun h => (memNR v).mp h hv)).symm
    · simp [Φ, Ψ, hv]
  have ΨΦ : ∀ d ∈ (allAssign l).filter (fun d => decide (∀ v0 : I,
      dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d = false)), Ψ (Φ d) = d := by
    intro d hd
    have hc : ∀ v0, dot l (cind v0) d = false := of_decide_eq_true (List.mem_filter.mp hd).2
    funext v
    by_cases hv : crep l es v = v
    · simp only [Ψ, hv, if_true]
      have e1 : dot l (fun w => cind v w && decide (w ≠ v)) (Φ d) = dot l (fun w => cind v w && decide (w ≠ v)) d := by
        apply dot_congr'
        intro w hw
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hw
        have := rep_unique v w hv (by simpa using hw.1) hw.2
        simp only [Φ, this, if_false]
      rw [e1]
      have := hc v
      rw [dot_split l hnd hall (cind v) v (decide_eq_true ⟨Walk.nil v⟩) d] at this
      revert this; cases d v <;> cases dot l (fun w => cind v w && decide (w ≠ v)) d <;> simp
    · simp [Ψ, Φ, hv]
  rw [← hNRl, ← allAssign_len NR]
  apply Nat.le_antisymm
  · have hn := nodup_map_on Φ _ (fun a ha a' ha' e => by rw [← ΨΦ a ha, ← ΨΦ a' ha', e])
      ((List.filter_sublist _).nodup (allAssign_nodup l hnd))
    have := nodup_length_le _ (allAssign NR) hn (fun c hc => by obtain ⟨a, _, rfl⟩ := List.mem_map.mp hc; exact Φin a)
    rwa [List.length_map] at this
  · have hn := nodup_map_on Ψ (allAssign NR) (fun b hb b' hb' e => by rw [← ΦΨ b hb, ← ΦΨ b' hb', e])
      (allAssign_nodup NR hNRn)
    have := nodup_length_le _ _ hn (fun c hc => by obtain ⟨b, _, rfl⟩ := List.mem_map.mp hc; exact Ψin b)
    rwa [List.length_map] at this
/-- B x at v: the parity of the chosen edges at v. -/
def bmul (x : I × I → Bool) (v : I) : Bool := xs es (fun e => x e && edgeCol e v)
theorem xs_congr_mem {U : Type} (f g : U → Bool) : ∀ l : List U, (∀ b ∈ l, f b = g b) → xs l f = xs l g
  | [], _ => rfl
  | a :: l, h => by
    show xor (f a) (xs l f) = xor (g a) (xs l g)
    rw [h a (List.mem_cons_self a l), xs_congr_mem f g l (fun b hb => h b (List.mem_cons_of_mem a hb))]
/-- Bx = d has a solution exactly when d is in the span of the edge columns. -/
theorem inspan_iff : ∀ (es : List (I × I)), es.Nodup → ∀ d : I → Bool,
    InSpan l (es.map edgeCol) d ↔ ∃ x : I × I → Bool, ∀ v ∈ l, bmul es x v = d v
  | [], _, d => by
    constructor
    · intro h
      cases h with
      | nil _ h0 => exact ⟨fun _ => false, fun v hv => (h0 v hv).symm⟩
    · rintro ⟨x, hx⟩
      exact InSpan.nil d (fun i hi => (hx i hi).symm)
  | e :: es, hn, d => by
    rw [List.nodup_cons] at hn
    have upd : ∀ (x' : I × I → Bool) (c : Bool) (v : I),
        bmul (e :: es) (fun f => if f = e then c else x' f) v = xor (c && edgeCol e v) (bmul es x' v) := by
      intro x' c v
      show xor ((if e = e then c else x' e) && edgeCol e v) (xs es _) = _
      rw [if_pos rfl]
      congr 1
      apply xs_congr_mem
      intro f hf
      have : f ≠ e := fun h => hn.1 (h ▸ hf)
      simp [this]
    constructor
    · intro h
      cases h with
      | skip _ _ _ h' =>
        obtain ⟨x', hx'⟩ := (inspan_iff es hn.2 d).mp h'
        exact ⟨fun f => if f = e then false else x' f, fun v hv => by rw [upd, hx' v hv]; simp⟩
      | take _ _ _ h' =>
        obtain ⟨x', hx'⟩ := (inspan_iff es hn.2 _).mp h'
        refine ⟨fun f => if f = e then true else x' f, fun v hv => ?_⟩
        rw [upd, hx' v hv]
        show xor (true && edgeCol e v) (xor (d v) (edgeCol e v)) = d v
        cases d v <;> cases edgeCol e v <;> rfl
    · rintro ⟨x, hx⟩
      have hsplit : ∀ v, bmul (e :: es) x v = xor (x e && edgeCol e v) (bmul es x v) := fun v => rfl
      cases hxe : x e
      · apply InSpan.skip
        exact (inspan_iff es hn.2 d).mpr ⟨x, fun v hv => by have := hx v hv; rw [hsplit, hxe] at this; simpa using this⟩
      · apply InSpan.take
        refine (inspan_iff es hn.2 _).mpr ⟨x, fun v hv => ?_⟩
        have := hx v hv
        rw [hsplit, hxe] at this
        rw [← this]
        show bmul es x v = xor (xor (true && edgeCol e v) (bmul es x v)) (edgeCol e v)
        cases edgeCol e v <;> cases bmul es x v <;> rfl
theorem pow2_eq (a b K : Nat) (h : 2 ^ a = 2 ^ b * K) : K = 2 ^ (a - b) := by
  have hK : 1 ≤ K := by
    rcases Nat.eq_zero_or_pos K with h0 | h0
    · rw [h0, Nat.mul_zero] at h; exact absurd h (Nat.pos_iff_ne_zero.mp (Nat.two_pow_pos a))
    · exact h0
  have hba : b ≤ a := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp (by
    calc 2 ^ b = 2 ^ b * 1 := (Nat.mul_one _).symm
      _ ≤ 2 ^ b * K := Nat.mul_le_mul_left _ hK
      _ = 2 ^ a := h.symm)
  apply Nat.eq_of_mul_eq_mul_left (Nat.two_pow_pos b)
  rw [← h, ← Nat.pow_add, Nat.add_sub_cancel' hba]
/-- The solutions of Bx = d, as edge assignments. -/
noncomputable def solsL (d : I → Bool) : List (I × I → Bool) :=
  (allAssign es).filter (fun x => decide (∀ v ∈ l, bmul es x v = d v))
theorem bmul_xor (x y : I × I → Bool) (v : I) :
    bmul es (fun e => xor (x e) (y e)) v = xor (bmul es x v) (bmul es y v) := by
  unfold bmul; rw [← xs_xor]; apply xs_congr; intro e
  show (xor (x e) (y e) && edgeCol e v) = xor (x e && edgeCol e v) (y e && edgeCol e v)
  cases x e <;> cases y e <;> cases edgeCol e v <;> rfl
/-- Every solvable demand has as many solutions as the homogeneous system (translate by one solution). -/
theorem sols_translate (hesn : es.Nodup) (d : I → Bool) (x0 : I × I → Bool) (hx0 : x0 ∈ solsL l es d) :
    (solsL l es d).length = (solsL l es (fun _ => false)).length := by
  obtain ⟨hx0A, hx0d⟩ := List.mem_filter.mp hx0
  have hx0d' : ∀ v ∈ l, bmul es x0 v = d v := of_decide_eq_true hx0d
  let τ : (I × I → Bool) → (I × I → Bool) := fun x e => xor (x e) (x0 e)
  have ττ : ∀ x, τ (τ x) = x := fun x => funext fun e => by simp only [τ]; cases x e <;> cases x0 e <;> rfl
  have τA : ∀ x ∈ allAssign es, τ x ∈ allAssign es := fun x hx => allAssign_mem_of es _ (fun z hz => by
    simp only [τ]; rw [allAssign_off es x hx z hz, allAssign_off es x0 hx0A z hz]; rfl)
  have hAn := allAssign_nodup es hesn
  apply Nat.le_antisymm
  · have hn := nodup_map_on τ (solsL l es d) (fun a _ a' _ e => by rw [← ττ a, ← ττ a', e])
      ((List.filter_sublist _).nodup hAn)
    have := nodup_length_le _ (solsL l es (fun _ => false)) hn (fun c hc => by
      obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hc
      obtain ⟨hxA, hxd⟩ := List.mem_filter.mp hx
      have hxd' : ∀ v ∈ l, bmul es x v = d v := of_decide_eq_true hxd
      refine List.mem_filter.mpr ⟨τA x hxA, decide_eq_true fun v hv => ?_⟩
      show bmul es (fun e => xor (x e) (x0 e)) v = false
      rw [bmul_xor, hxd' v hv, hx0d' v hv]; cases d v <;> rfl)
    rwa [List.length_map] at this
  · have hn := nodup_map_on τ (solsL l es (fun _ => false)) (fun a _ a' _ e => by rw [← ττ a, ← ττ a', e])
      ((List.filter_sublist _).nodup hAn)
    have := nodup_length_le _ (solsL l es d) hn (fun c hc => by
      obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hc
      obtain ⟨hxA, hxd⟩ := List.mem_filter.mp hx
      have hxd' : ∀ v ∈ l, bmul es x v = false := of_decide_eq_true hxd
      refine List.mem_filter.mpr ⟨τA x hxA, decide_eq_true fun v hv => ?_⟩
      show bmul es (fun e => xor (x e) (x0 e)) v = d v
      rw [bmul_xor, hxd' v hv, hx0d' v hv]; cases d v <;> rfl)
    rwa [List.length_map] at this
/-- The Coupled Margin Theorem's dimension count: when Bx = d is solvable, it has exactly 2^(|E| − |V| + c)
    solutions, an affine space of dimension |E| − |V| + c. -/
theorem margin_dimension (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (hesn : es.Nodup) (d : I → Bool)
    (hs : ∃ x : I × I → Bool, ∀ v ∈ l, bmul es x v = d v) :
    (solsL l es d).length = 2 ^ (es.length + ncomp l es - l.length) := by
  -- a solution among the edge assignments
  have norm : ∀ (d' : I → Bool), (∃ x : I × I → Bool, ∀ v ∈ l, bmul es x v = d' v) →
      ∃ x0, x0 ∈ solsL l es d' := by
    rintro d' ⟨x, hx⟩
    refine ⟨fun e => if e ∈ es then x e else false, List.mem_filter.mpr ⟨allAssign_mem_of es _ (fun z hz => by
      simp [hz]), decide_eq_true fun v hv => ?_⟩⟩
    rw [← hx v hv]
    apply xs_congr_mem
    intro e he; simp [he]
  let K := (solsL l es (fun _ => false)).length
  let cond : (I → Bool) → Bool := fun d' => decide (∀ v0 : I,
    dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d' = false)
  have hsize : ∀ d' : I → Bool, (solsL l es d').length = if cond d' = true then K else 0 := by
    intro d'
    by_cases hc : cond d' = true
    · rw [if_pos hc]
      have hc' : ∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj es) v0 v))) d' = false := of_decide_eq_true hc
      have hspan := (coupled_margin l es hnd hall d').mpr hc'
      obtain ⟨x0, hx0⟩ := norm d' ((inspan_iff l es hesn d').mp hspan)
      exact sols_translate l es hesn d' x0 hx0
    · rw [if_neg hc]
      cases h : solsL l es d' with
      | nil => rfl
      | cons x rest =>
        exfalso
        have hx : x ∈ solsL l es d' := by rw [h]; exact List.mem_cons_self x rest
        have hxd : ∀ v ∈ l, bmul es x v = d' v := of_decide_eq_true (List.mem_filter.mp hx).2
        have hspan := (inspan_iff l es hesn d').mpr ⟨x, hxd⟩
        exact hc (decide_eq_true ((coupled_margin l es hnd hall d').mp hspan))
  -- all edge assignments, sorted by their demand
  have htotal : ((allAssign l).map (fun d' => (solsL l es d').length)).sum = 2 ^ es.length := by
    rw [← allAssign_len es]
    rw [← count_by_key (fun x v => bmul es x v) (allAssign l) (allAssign_nodup l hnd) (allAssign es)
      (fun x _ => allAssign_mem_of l _ (fun z hz => absurd (hall z) hz))]
    apply congrArg List.sum
    apply List.map_congr_left
    intro d' _
    unfold solsL
    congr 1
    apply List.filter_congr
    intro x _
    apply decide_eq_decide.mpr
    exact ⟨fun h => funext fun v => h v (hall v), fun h v _ => congrFun h v⟩
  have hsum : ((allAssign l).map (fun d' => (solsL l es d').length)).sum =
      ((allAssign l).filter cond).length * K := by
    rw [List.map_congr_left (fun d' _ => hsize d'), ← sum_filter_ite, sum_const_mul]
  have hcount : ((allAssign l).filter cond).length = 2 ^ (l.length - ncomp l es) := solvable_count l es hnd hall
  rw [htotal, hcount] at hsum
  have hK := pow2_eq _ _ _ hsum
  obtain ⟨x0, hx0⟩ := norm d hs
  rw [sols_translate l es hesn d x0 hx0]
  show K = _
  rw [hK]
  have hc : ncomp l es ≤ l.length := by unfold ncomp; exact List.length_filter_le _ _
  have hle : l.length - ncomp l es ≤ es.length := by
    have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp (show 2 ^ (l.length - ncomp l es) ≤ 2 ^ es.length by
      have hKpos : 1 ≤ K := by
        have := List.length_pos.mpr (List.ne_nil_of_mem hx0)
        rw [sols_translate l es hesn d x0 hx0] at this; exact this
      rw [hsum]; exact Nat.le_mul_of_pos_right _ hKpos)
    exact this
  congr 1
  omega
/-- The three blocks of free exchange pairs: both, neither, or exactly one endpoint selected. -/
def E11 (t : I → Bool) : List (I × I) := es.filter (fun e => t e.1 && t e.2)
def E00 (t : I → Bool) : List (I × I) := es.filter (fun e => !t e.1 && !t e.2)
def E10 (t : I → Bool) : List (I × I) := es.filter (fun e => xor (t e.1) (t e.2))
/-- The parities of the chosen pairs from v to its selected and to its unselected neighbours. -/
def sSum (Δ : I × I → Bool) (t : I → Bool) (v : I) : Bool :=
  xs es (fun e => Δ e && xor (decide (v = e.1) && t e.2) (decide (v = e.2) && t e.1))
def uSum (Δ : I × I → Bool) (t : I → Bool) (v : I) : Bool :=
  xs es (fun e => Δ e && xor (decide (v = e.1) && !t e.2) (decide (v = e.2) && !t e.1))
omit [DecidableEq I] in
theorem xs_and_const {U : Type} (c : Bool) (f : U → Bool) (l : List U) : xs l (fun e => c && f e) = (c && xs l f) := by
  cases c
  · exact xs_zero _ l (fun _ _ => rfl)
  · rfl
omit [DecidableEq I] in
theorem xs_split3 (f : I × I → Bool) (t : I → Bool) :
    xs es f = xor (xs (E11 es t) f) (xor (xs (E00 es t) f) (xs (E10 es t) f)) := by
  unfold E11 E00 E10
  rw [← xs_filter, ← xs_filter, ← xs_filter, ← xs_xor, ← xs_xor]
  apply xs_congr; intro e
  cases t e.1 <;> cases t e.2 <;> cases f e <;> rfl
theorem edgeCol_val (e : I × I) (v : I) : edgeCol e v = xor (decide (v = e.1)) (decide (v = e.2)) := rfl
/-- On each block the neighbour sums are incidence columns. -/
theorem sSum_split (Δ : I × I → Bool) (t : I → Bool) (v : I) :
    sSum es Δ t v = xor (bmul (E11 es t) Δ v) (!t v && bmul (E10 es t) Δ v) := by
  unfold sSum bmul
  rw [xs_split3 es _ t, ← xs_and_const]
  have h11 : xs (E11 es t) (fun e => Δ e && xor (decide (v = e.1) && t e.2) (decide (v = e.2) && t e.1)) =
      xs (E11 es t) (fun e => Δ e && edgeCol e v) := by
    apply xs_congr_mem; intro e he
    have hp := (List.mem_filter.mp he).2
    rw [edgeCol_val]
    cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
  have h00 : xs (E00 es t) (fun e => Δ e && xor (decide (v = e.1) && t e.2) (decide (v = e.2) && t e.1)) = false := by
    apply xs_zero; intro e he
    have hp := (List.mem_filter.mp he).2
    cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
  have h10 : xs (E10 es t) (fun e => Δ e && xor (decide (v = e.1) && t e.2) (decide (v = e.2) && t e.1)) =
      xs (E10 es t) (fun e => !t v && (Δ e && edgeCol e v)) := by
    apply xs_congr_mem; intro e he
    have hp := (List.mem_filter.mp he).2
    rw [edgeCol_val]
    by_cases hv1 : v = e.1 <;> by_cases hv2 : v = e.2
    · subst hv1; rw [hv2] at hp; cases t e.2 <;> simp at hp
    · subst hv1; cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
    · subst hv2; cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
    · simp [hv1, hv2]
  rw [h11, h00, h10]; simp
theorem uSum_split (Δ : I × I → Bool) (t : I → Bool) (v : I) :
    uSum es Δ t v = xor (bmul (E00 es t) Δ v) (t v && bmul (E10 es t) Δ v) := by
  unfold uSum bmul
  rw [xs_split3 es _ t, ← xs_and_const]
  have h11 : xs (E11 es t) (fun e => Δ e && xor (decide (v = e.1) && !t e.2) (decide (v = e.2) && !t e.1)) = false := by
    apply xs_zero; intro e he
    have hp := (List.mem_filter.mp he).2
    cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
  have h00 : xs (E00 es t) (fun e => Δ e && xor (decide (v = e.1) && !t e.2) (decide (v = e.2) && !t e.1)) =
      xs (E00 es t) (fun e => Δ e && edgeCol e v) := by
    apply xs_congr_mem; intro e he
    have hp := (List.mem_filter.mp he).2
    rw [edgeCol_val]
    cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
  have h10 : xs (E10 es t) (fun e => Δ e && xor (decide (v = e.1) && !t e.2) (decide (v = e.2) && !t e.1)) =
      xs (E10 es t) (fun e => t v && (Δ e && edgeCol e v)) := by
    apply xs_congr_mem; intro e he
    have hp := (List.mem_filter.mp he).2
    rw [edgeCol_val]
    by_cases hv1 : v = e.1 <;> by_cases hv2 : v = e.2
    · subst hv1; rw [hv2] at hp; cases t e.2 <;> simp at hp
    · subst hv1; cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
    · subst hv2; cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
    · simp [hv1, hv2]
  rw [h11, h00, h10]; simp
theorem bmul_E11_off (Δ : I × I → Bool) (t : I → Bool) (v : I) (hv : t v = false) : bmul (E11 es t) Δ v = false := by
  apply xs_zero; intro e he
  have hp := (List.mem_filter.mp he).2
  rw [edgeCol_val]
  by_cases hv1 : v = e.1
  · subst hv1; simp_all
  · by_cases hv2 : v = e.2
    · subst hv2; simp_all
    · simp [hv1, hv2]
theorem bmul_E00_off (Δ : I × I → Bool) (t : I → Bool) (v : I) (hv : t v = true) : bmul (E00 es t) Δ v = false := by
  apply xs_zero; intro e he
  have hp := (List.mem_filter.mp he).2
  rw [edgeCol_val]
  by_cases hv1 : v = e.1
  · subst hv1; simp_all
  · by_cases hv2 : v = e.2
    · subst hv2; simp_all
    · simp [hv1, hv2]
/-- The Three-Block Radical Completion Theorem, decoupled: a correction Δ on the free pairs with Δ1 = 0 and Δt = b
    (every vertex's sums to its selected and to its unselected neighbours both equal b) exists exactly when three
    independent incidence systems are solvable: E11 with demand b on selected vertices, E00 with demand b on unselected
    vertices, and E10 with demand b everywhere. -/
theorem three_block_decouple (t b : I → Bool) :
    (∃ Δ : I × I → Bool, ∀ v ∈ l, sSum es Δ t v = b v ∧ uSum es Δ t v = b v) ↔
      (∃ x, ∀ v ∈ l, bmul (E11 es t) x v = (t v && b v)) ∧ (∃ x, ∀ v ∈ l, bmul (E00 es t) x v = (!t v && b v)) ∧
        (∃ x, ∀ v ∈ l, bmul (E10 es t) x v = b v) := by
  constructor
  · rintro ⟨Δ, hΔ⟩
    refine ⟨⟨Δ, fun v hv => ?_⟩, ⟨Δ, fun v hv => ?_⟩, ⟨Δ, fun v hv => ?_⟩⟩ <;>
      have h1 := (hΔ v hv).1 <;> have h2 := (hΔ v hv).2 <;> rw [sSum_split] at h1 <;> rw [uSum_split] at h2 <;>
      cases ht : t v
    · rw [bmul_E11_off es Δ t v ht]; rfl
    · rw [ht, bmul_E00_off es Δ t v ht] at h2; rw [ht] at h1; simpa using h1
    · rw [ht, bmul_E11_off es Δ t v ht] at h1; rw [ht] at h2; simpa using h2
    · rw [bmul_E00_off es Δ t v ht]; rfl
    · rw [ht, bmul_E11_off es Δ t v ht] at h1; simpa using h1
    · rw [ht, bmul_E00_off es Δ t v ht] at h2; simpa using h2
  · rintro ⟨⟨x11, h11⟩, ⟨x00, h00⟩, ⟨x10, h10⟩⟩
    let Δ : I × I → Bool := fun e => if t e.1 && t e.2 then x11 e else if !t e.1 && !t e.2 then x00 e else x10 e
    have e11 : ∀ v, bmul (E11 es t) Δ v = bmul (E11 es t) x11 v := fun v => by
      apply xs_congr_mem; intro e he
      have hp := (List.mem_filter.mp he).2
      simp only [Δ, hp, if_true]
    have e00 : ∀ v, bmul (E00 es t) Δ v = bmul (E00 es t) x00 v := fun v => by
      apply xs_congr_mem; intro e he
      have hp := (List.mem_filter.mp he).2
      have hn : (t e.1 && t e.2) = false := by cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
      simp only [Δ, hn, hp, if_true, if_false]; rfl
    have e10 : ∀ v, bmul (E10 es t) Δ v = bmul (E10 es t) x10 v := fun v => by
      apply xs_congr_mem; intro e he
      have hp := (List.mem_filter.mp he).2
      have hn1 : (t e.1 && t e.2) = false := by cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
      have hn2 : (!t e.1 && !t e.2) = false := by cases h1 : t e.1 <;> cases h2 : t e.2 <;> simp_all
      simp only [Δ, hn1, hn2, if_false]; rfl
    refine ⟨Δ, fun v hv => ⟨?_, ?_⟩⟩
    · rw [sSum_split, e11, e10, h11 v hv, h10 v hv]; cases t v <;> cases b v <;> rfl
    · rw [uSum_split, e00, e10, h00 v hv, h10 v hv]; cases t v <;> cases b v <;> rfl
/-- The Three-Block Radical Completion Theorem: "a correction exists exactly when the sum of b on every component of
    each following graph vanishes" (the three blocks, with their demands), for every finite graph. -/
theorem three_block (hnd : l.Nodup) (hall : ∀ x, x ∈ l) (hesn : es.Nodup) (t b : I → Bool) :
    (∃ Δ : I × I → Bool, ∀ v ∈ l, sSum es Δ t v = b v ∧ uSum es Δ t v = b v) ↔
      (∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj (E11 es t)) v0 v))) (fun v => t v && b v) = false) ∧
      (∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj (E00 es t)) v0 v))) (fun v => !t v && b v) = false) ∧
      (∀ v0 : I, dot l (fun v => decide (Nonempty (Walk (eadj (E10 es t)) v0 v))) b = false) := by
  rw [three_block_decouple]
  have n11 : (E11 es t).Nodup := (List.filter_sublist _).nodup hesn
  have n00 : (E00 es t).Nodup := (List.filter_sublist _).nodup hesn
  have n10 : (E10 es t).Nodup := (List.filter_sublist _).nodup hesn
  rw [← inspan_iff l _ n11, ← inspan_iff l _ n00, ← inspan_iff l _ n10, coupled_margin l _ hnd hall,
    coupled_margin l _ hnd hall, coupled_margin l _ hnd hall]
end MarginCount
/-! ## 35. The Simultaneous Descent Theorem's count: the common record of two banks. -/
section DescentCount
open Classical
variable {V : Type} [DecidableEq V] {es : List (V × V)}
/-- Equivalence depends only on the bit difference. -/
theorem jequiv_shift (X : List (V × V)) (x : V) (β₁ β₂ γ : V → Bool) :
    JEquiv es X (x, β₁) (x, β₂) ↔ JEquiv es X (x, fun z => xor (β₁ z) (γ z)) (x, fun z => xor (β₂ z) (γ z)) := by
  rw [junction_reduction, junction_reduction]
  have e : (fun z => xor (xor (β₁ z) (γ z)) (xor (β₂ z) (γ z))) = (fun z => xor (β₁ z) (β₂ z)) :=
    funext fun z => by cases β₁ z <;> cases β₂ z <;> cases γ z <;> rfl
  simp only [] at *
  rw [e]
/-- The bit at the vacancy is never read. -/
theorem jequiv_xbit (hes : ∀ e ∈ es, e.1 ≠ e.2) (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y)
    (X : List (V × V)) (x : V) (β β' : V → Bool) (h : ∀ z, z ≠ x → β z = β' z) : JEquiv es X (x, β) (x, β') := by
  rw [junction_reduction]
  exact junction_collision (graphBlocks es hes hconn) hes x _ (fun σ _ z z' hz hz' => by
    show xor (β z) (β' z) = xor (β z') (β' z')
    rw [h z hz.1, h z' hz'.1]; cases β' z <;> cases β' z' <;> rfl)
/-- The common record of two banks has exactly 2^(n−1−r_shared) patterns in the class of a start (the zero start;
    by translation every class has this size), so 2^(r_shared) classes per position: Q(S ∪ T) ≅ Q(S) ×_C Q(T) with C
    of rank r_shared = |F(S) ∩ F(T)|. -/
theorem descent_count (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) {S T : List (V × V)}
    (hsS : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hsT : ∀ σ ∈ T, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b)
    (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) :
    ((allAssign (lV.filter (fun z => decide (z ≠ x)))).filter
      (fun a => decide (JoinRec es S T (x, fun _ => false) (x, a)))).length = 2 ^ (lV.length - 1 - rShared es S T lV) := by
  have h1 : ∀ a : V, ∃ z, z ≠ a := fun a => by obtain ⟨z, hz, _⟩ := h3 a a; exact ⟨z, hz⟩
  let Tk := lV.filter (fun z => decide (z ≠ x))
  have hTn : Tk.Nodup := (List.filter_sublist _).nodup hVn
  let z0 : V → Bool := fun _ => false
  let W : List (V × V) → List (V → Bool) := fun X =>
    (allAssign Tk).filter (fun a => decide (JEquiv es X (x, z0) (x, a)))
  let xr : (V → Bool) → (V → Bool) → (V → Bool) := fun a b z => xor (a z) (b z)
  have xrA : ∀ a ∈ allAssign Tk, ∀ b ∈ allAssign Tk, xr a b ∈ allAssign Tk := fun a ha b hb =>
    allAssign_mem_of Tk _ (fun z hz => by simp only [xr]; rw [allAssign_off Tk a ha z hz, allAssign_off Tk b hb z hz]; rfl)
  have memW : ∀ X a, a ∈ W X ↔ a ∈ allAssign Tk ∧ JEquiv es X (x, z0) (x, a) := fun X a => by
    simp only [W, List.mem_filter, decide_eq_true_eq]
  have shift0 : ∀ X (a b : V → Bool), JEquiv es X (x, z0) (x, b) → JEquiv es X (x, a) (x, xr b a) := by
    intro X a b h
    have := (jequiv_shift X x z0 b a).mp h
    have e1 : (fun z => xor (z0 z) (a z)) = a := funext fun z => by simp [z0]
    rw [e1] at this; exact this
  have Wxor : ∀ X a b, a ∈ W X → b ∈ W X → xr a b ∈ W X := by
    intro X a b ha hb
    obtain ⟨haA, ha'⟩ := (memW X a).mp ha
    obtain ⟨hbA, hb'⟩ := (memW X b).mp hb
    have e : xr b a = xr a b := funext fun z => by simp only [xr]; cases a z <;> cases b z <;> rfl
    refine (memW X _).mpr ⟨xrA a haA b hbA, jequiv_trans X _ _ _ ha' ?_⟩
    rw [← e]; exact shift0 X a b hb'
  have hW : ∀ X, (∀ σ ∈ X, JAdj es σ.1 σ.2) → (W X).length = 2 ^ (lV.length - 1 - rS es X lV) :=
    fun X hX => junction_fibre hes hesn hX hconn h1 lV hVn hVall x z0
  have hsST : ∀ σ ∈ S ++ T, JAdj es σ.1 σ.2 := fun σ hσ => by
    rcases List.mem_append.mp hσ with h | h
    · exact hsS σ h
    · exact hsT σ h
  let J := (allAssign Tk).filter (fun a => decide (JoinRec es S T (x, z0) (x, a)))
  have hJn : J.Nodup := (List.filter_sublist _).nodup (allAssign_nodup Tk hTn)
  let P := catMap (fun u => (W T).map (fun w => (u, w))) (W S)
  have hWn : ∀ X, (W X).Nodup := fun X => (List.filter_sublist _).nodup (allAssign_nodup Tk hTn)
  have hPn : P.Nodup := by
    apply nodup_catMap _ _ (hWn S)
    · intro u _; exact nodup_map_on _ _ (fun w _ w' _ e => (Prod.mk.inj e).2) (hWn T)
    · intro u _ u' _ hne q hq hq'
      obtain ⟨w, _, rfl⟩ := List.mem_map.mp hq
      obtain ⟨w', _, e⟩ := List.mem_map.mp hq'
      exact hne (Prod.mk.inj e).1.symm
  have memP : ∀ p, p ∈ P ↔ p.1 ∈ W S ∧ p.2 ∈ W T := by
    intro p
    rw [mem_catMap]
    constructor
    · rintro ⟨u, hu, hp⟩
      obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hp
      exact ⟨hu, hw⟩
    · rintro ⟨h1', h2'⟩
      exact ⟨p.1, h1', List.mem_map.mpr ⟨p.2, h2', rfl⟩⟩
  let k : (V → Bool) × (V → Bool) → (V → Bool) := fun p => xr p.1 p.2
  have keyJ : ∀ p ∈ P, k p ∈ J := by
    intro p hp
    obtain ⟨hu, hw⟩ := (memP p).mp hp
    obtain ⟨huA, hu'⟩ := (memW S _).mp hu
    obtain ⟨hwA, hw'⟩ := (memW T _).mp hw
    refine List.mem_filter.mpr ⟨xrA _ huA _ hwA, decide_eq_true ⟨(x, p.1), hu', ?_⟩⟩
    have e : xr p.2 p.1 = xr p.1 p.2 := funext fun z => by simp only [xr]; cases p.1 z <;> cases p.2 z <;> rfl
    show JEquiv es T (x, p.1) (x, xr p.1 p.2)
    rw [← e]; exact shift0 T p.1 p.2 hw'
  have hsum := count_by_key k J hJn P keyJ
  -- every fibre of the key has the size of the joint record's invisible set
  have fibre : ∀ c ∈ J, (P.filter (fun p => decide (k p = c))).length = (W (S ++ T)).length := by
    intro c hc
    obtain ⟨hcA, hcJ⟩ := List.mem_filter.mp hc
    obtain ⟨u, hu1, hu2⟩ := of_decide_eq_true hcJ
    have hux : u.1 = x := (Classical.byContradiction fun h =>
      junction_position hconn h3 x u.1 (Ne.symm h) z0 u.2 hu1)
    let u0 : V → Bool := fun z => if z = x then false else u.2 z
    have hu0A : u0 ∈ allAssign Tk := allAssign_mem_of Tk _ (fun z hz => by
      have : z = x := Classical.byContradiction fun h => hz (List.mem_filter.mpr ⟨hVall z, decide_eq_true h⟩)
      simp [u0, this])
    have hxb : JEquiv es S (x, u.2) (x, u0) ∧ JEquiv es T (x, u0) (x, u.2) := by
      constructor
      · exact jequiv_xbit hes hconn S x _ _ (fun z hz => by simp [u0, hz])
      · exact jequiv_xbit hes hconn T x _ _ (fun z hz => by simp [u0, hz])
    have hu1' : JEquiv es S (x, z0) (x, u.2) := by
      have : u = (x, u.2) := by rw [← hux]
      rw [this] at hu1; exact hu1
    have hu2' : JEquiv es T (x, u.2) (x, c) := by
      have : u = (x, u.2) := by rw [← hux]
      rw [this] at hu2; exact hu2
    have hu0S : u0 ∈ W S := (memW S u0).mpr ⟨hu0A, jequiv_trans S _ _ _ hu1' hxb.1⟩
    have hcu0T : xr c u0 ∈ W T := by
      have h' : JEquiv es T (x, u0) (x, c) := jequiv_trans T _ _ _ hxb.2 hu2'
      have := (jequiv_shift T x u0 c u0).mp h'
      have e1 : (fun z => xor (u0 z) (u0 z)) = z0 := funext fun z => by simp [z0]
      rw [e1] at this
      exact (memW T _).mpr ⟨xrA c hcA u0 hu0A, this⟩
    let φ : (V → Bool) × (V → Bool) → (V → Bool) := fun p => xr p.1 u0
    let ψ : (V → Bool) → (V → Bool) × (V → Bool) := fun z => (xr z u0, xr (xr z u0) c)
    have WST : ∀ a, a ∈ W (S ++ T) ↔ a ∈ W S ∧ a ∈ W T := fun a => by
      rw [memW, memW, memW, jequiv_append]
      exact ⟨fun ⟨hA, hS', hT'⟩ => ⟨⟨hA, hS'⟩, hA, hT'⟩, fun ⟨⟨hA, hS'⟩, _, hT'⟩ => ⟨hA, hS', hT'⟩⟩
    have φin : ∀ p ∈ P.filter (fun p => decide (k p = c)), φ p ∈ W (S ++ T) := by
      intro p hp
      obtain ⟨hpP, hpk⟩ := List.mem_filter.mp hp
      have hk : k p = c := of_decide_eq_true hpk
      obtain ⟨hu, hw⟩ := (memP p).mp hpP
      refine (WST _).mpr ⟨Wxor S _ _ hu hu0S, ?_⟩
      have e : φ p = xr p.2 (xr c u0) := funext fun z => by
        have := congrFun hk z
        simp only [φ, xr, k] at this ⊢
        rw [← this]; cases p.1 z <;> cases p.2 z <;> cases u0 z <;> rfl
      rw [e]; exact Wxor T _ _ hw hcu0T
    have ψin : ∀ z ∈ W (S ++ T), ψ z ∈ P.filter (fun p => decide (k p = c)) := by
      intro z hz
      obtain ⟨hzS, hzT⟩ := (WST z).mp hz
      have e : xr (xr z u0) c = xr z (xr c u0) := funext fun y => by
        simp only [xr]; cases z y <;> cases u0 y <;> cases c y <;> rfl
      refine List.mem_filter.mpr ⟨(memP _).mpr ⟨Wxor S _ _ hzS hu0S, ?_⟩, decide_eq_true ?_⟩
      · show xr (xr z u0) c ∈ W T
        rw [e]; exact Wxor T _ _ hzT hcu0T
      · funext y; simp only [k, ψ, xr]; cases z y <;> cases u0 y <;> cases c y <;> rfl
    have hFn : (P.filter (fun p => decide (k p = c))).Nodup := (List.filter_sublist _).nodup hPn
    apply Nat.le_antisymm
    · have hn := nodup_map_on φ _ (fun p hp p' hp' e => by
        obtain ⟨_, hpk⟩ := List.mem_filter.mp hp
        obtain ⟨_, hpk'⟩ := List.mem_filter.mp hp'
        have hk : k p = c := of_decide_eq_true hpk
        have hk' : k p' = c := of_decide_eq_true hpk'
        have e1 : p.1 = p'.1 := funext fun z => by
          have := congrFun e z; simp only [φ, xr] at this; revert this; cases p.1 z <;> cases p'.1 z <;> cases u0 z <;> simp
        have e2 : p.2 = p'.2 := funext fun z => by
          have a1 := congrFun hk z; have a2 := congrFun hk' z
          simp only [k, xr] at a1 a2; rw [e1] at a1; rw [← a2] at a1
          revert a1; cases p'.1 z <;> cases p.2 z <;> cases p'.2 z <;> simp
        exact Prod.ext e1 e2) hFn
      have := nodup_length_le _ (W (S ++ T)) hn (fun a ha => by
        obtain ⟨p, hp, rfl⟩ := List.mem_map.mp ha; exact φin p hp)
      rwa [List.length_map] at this
    · have hn := nodup_map_on ψ (W (S ++ T)) (fun z _ z' _ e => funext fun y => by
        have := congrFun (Prod.mk.inj e).1 y; simp only [xr] at this; revert this
        cases z y <;> cases z' y <;> cases u0 y <;> simp) (hWn (S ++ T))
      have := nodup_length_le _ _ hn (fun q hq => by obtain ⟨z, hz, rfl⟩ := List.mem_map.mp hq; exact ψin z hz)
      rwa [List.length_map] at this
  rw [List.map_congr_left fibre, sum_const_mul] at hsum
  have hPl : P.length = (W S).length * (W T).length := by
    rw [length_catMap]
    have : (W S).map (fun u => ((W T).map (fun w => (u, w))).length) = (W S).map (fun _ => (W T).length) :=
      List.map_congr_left (fun u _ => List.length_map _ _)
    rw [this, sum_const_mul]
  rw [hPl, hW S hsS, hW T hsT, hW (S ++ T) hsST, ← Nat.pow_add] at hsum
  have hJ := pow2_eq _ _ _ (hsum.symm.trans (Nat.mul_comm _ _))
  show J.length = _
  rw [hJ]
  -- the exponent
  have hie := rS_incl_excl (es := es) S T lV
  have bound : ∀ X, rS es X lV ≤ lV.length - 1 := by
    intro X
    rw [← free_count hes hesn hconn h1 X lV hVn hVall x]
    have hm := filter_len_mono (fun z => decide (FreeT es X x z)) (fun z => decide (z ≠ x))
      (fun z hz => decide_eq_true (of_decide_eq_true hz : FreeT es X x z).1.1) lV
    have := filter_ne_len lV hVn x (hVall x)
    omega
  have b1 := bound S; have b2 := bound T; have b3 := bound (S ++ T)
  congr 1
  omega
theorem joinrec_shift (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b)
    (S T : List (V × V)) (x : V) (β₁ β₂ γ : V → Bool) (h : JoinRec es S T (x, β₁) (x, β₂)) :
    JoinRec es S T (x, fun z => xor (β₁ z) (γ z)) (x, fun z => xor (β₂ z) (γ z)) := by
  obtain ⟨⟨y, u⟩, h1, h2⟩ := h
  have hy : y = x := Classical.byContradiction fun hne => junction_position hconn h3 x y (Ne.symm hne) β₁ u h1
  subst hy
  exact ⟨(y, fun z => xor (u z) (γ z)), (jequiv_shift S y β₁ u γ).mp h1, (jequiv_shift T y u β₂ γ).mp h2⟩
/-- Every class of the common record at a position has 2^(n−1−r_shared) patterns (bit false at the vacancy); with
    2^(n−1) patterns in all, the common record has 2^(r_shared) classes per position. -/
theorem descent_count_any (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup) {S T : List (V × V)}
    (hsS : ∀ σ ∈ S, JAdj es σ.1 σ.2) (hsT : ∀ σ ∈ T, JAdj es σ.1 σ.2)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b)
    (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (x : V) (β : V → Bool)
    (hβ : β ∈ allAssign (lV.filter (fun z => decide (z ≠ x)))) :
    ((allAssign (lV.filter (fun z => decide (z ≠ x)))).filter
      (fun a => decide (JoinRec es S T (x, β) (x, a)))).length = 2 ^ (lV.length - 1 - rShared es S T lV) := by
  rw [← descent_count hes hesn hsS hsT hconn h3 lV hVn hVall x]
  let Tk := lV.filter (fun z => decide (z ≠ x))
  have hTn : Tk.Nodup := (List.filter_sublist _).nodup hVn
  let τ : (V → Bool) → (V → Bool) := fun a z => xor (a z) (β z)
  have ττ : ∀ a, τ (τ a) = a := fun a => funext fun z => by simp only [τ]; cases a z <;> cases β z <;> rfl
  have τA : ∀ a ∈ allAssign Tk, τ a ∈ allAssign Tk := fun a ha => allAssign_mem_of Tk _ (fun z hz => by
    simp only [τ]; rw [allAssign_off Tk a ha z hz, allAssign_off Tk β hβ z hz]; rfl)
  have e0 : (fun z => xor (β z) (β z)) = (fun _ : V => false) := funext fun z => by cases β z <;> rfl
  have e1 : (fun z => xor ((fun _ : V => false) z) (β z)) = β := funext fun z => by cases β z <;> rfl
  have hn : ∀ L : List (V → Bool), L.Nodup → (L.map τ).Nodup := fun L hL =>
    nodup_map_on τ L (fun a _ a' _ e => by rw [← ττ a, ← ττ a', e]) hL
  apply Nat.le_antisymm
  · have := nodup_length_le _ ((allAssign Tk).filter (fun a => decide (JoinRec es S T (x, fun _ => false) (x, a))))
      (hn _ ((List.filter_sublist _).nodup (allAssign_nodup Tk hTn))) (fun c hc => by
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hc
        obtain ⟨haA, haJ⟩ := List.mem_filter.mp ha
        have := joinrec_shift hconn h3 S T x β a β (of_decide_eq_true haJ)
        rw [e0] at this
        exact List.mem_filter.mpr ⟨τA a haA, decide_eq_true this⟩)
    rwa [List.length_map] at this
  · have := nodup_length_le _ ((allAssign Tk).filter (fun a => decide (JoinRec es S T (x, β) (x, a))))
      (hn _ ((List.filter_sublist _).nodup (allAssign_nodup Tk hTn))) (fun c hc => by
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hc
        obtain ⟨haA, haJ⟩ := List.mem_filter.mp ha
        have := joinrec_shift hconn h3 S T x (fun _ => false) a β (of_decide_eq_true haJ)
        rw [e1] at this
        exact List.mem_filter.mpr ⟨τA a haA, decide_eq_true this⟩)
    rwa [List.length_map] at this
/-- A matching inside a set P of sites: edges joining two sites of P, no two sharing a site. -/
def PMatching (es : List (V × V)) (P : V → Prop) (M : List (V × V)) : Prop :=
  (∀ m ∈ M, JAdj es m.1 m.2 ∧ P m.1 ∧ P m.2) ∧ M.Nodup ∧
    ∀ m ∈ M, ∀ m' ∈ M, m ≠ m' → m.1 ≠ m'.1 ∧ m.1 ≠ m'.2 ∧ m.2 ≠ m'.1 ∧ m.2 ≠ m'.2
omit [DecidableEq V] in
theorem pmatching_ends (P : V → Prop) (M : List (V × V)) (hM : PMatching es P M) :
    (M.map Prod.fst ++ M.map Prod.snd).Nodup := by
  obtain ⟨h1, h2, h3⟩ := hM
  refine (nodup_app _ _).mpr ⟨nodup_map_on _ _ (fun m hm m' hm' e => Classical.byContradiction fun hne =>
      (h3 m hm m' hm' hne).1 e) h2, nodup_map_on _ _ (fun m hm m' hm' e => Classical.byContradiction fun hne =>
      (h3 m hm m' hm' hne).2.2.2 e) h2, fun a ha ha' => ?_⟩
  obtain ⟨m, hm, rfl⟩ := List.mem_map.mp ha
  obtain ⟨m', hm', e⟩ := List.mem_map.mp ha'
  by_cases hmm : m = m'
  · subst hmm; exact (h1 m hm).1.1 e.symm
  · exact (h3 m hm m' hm' hmm).2.1 e.symm
/-- Covering a set of required sites: any covering bank of edges is at least (number of sites) − (size of a matching
    built from it). -/
theorem cover_lower (P : V → Prop) (W : List V) (hWn : W.Nodup) (hWP : ∀ v, v ∈ W ↔ P v)
    (F : List (V × V)) (hF : ∀ σ ∈ F, JAdj es σ.1 σ.2) (hcov : ∀ v, P v → DS F v) :
    ∃ M, PMatching es P M ∧ W.length - M.length ≤ F.length := by
  let G := dedupL F
  have hGn : G.Nodup := dedupL_nodup F
  have hGF : ∀ f, f ∈ G ↔ f ∈ F := fun f => dedupL_mem f F
  have hasg : ∀ v, P v → asgF G v ∈ G ∧ ((asgF G v).1 = v ∨ (asgF G v).2 = v) := by
    intro v hv
    obtain ⟨σ, hσ, hσv⟩ := hcov v hv
    cases h : G.find? (fun f => decide (f.1 = v ∨ f.2 = v)) with
    | none =>
      rw [List.find?_eq_none] at h
      exact absurd (decide_eq_true hσv) (h σ ((hGF σ).mpr hσ))
    | some f =>
      have e : asgF G v = f := by unfold asgF; rw [h]
      rw [e]
      exact ⟨List.mem_of_find?_eq_some h, by have := List.find?_some h; simpa using this⟩
  let c : V × V → Nat := fun f => (W.filter (fun (v : V) => decide (asgF G v = f))).length
  have hsum : (G.map c).sum = W.length :=
    count_by_key (asgF G) G hGn W (fun v hv => (hasg v ((hWP v).mp hv)).1)
  have hsub : ∀ f : V × V, ∀ v ∈ W.filter (fun (v : V) => decide (asgF G v = f)), v ∈ [f.1, f.2] := by
    intro f v hv
    obtain ⟨hvW, hvf⟩ := List.mem_filter.mp hv
    have e : asgF G v = f := of_decide_eq_true hvf
    rcases (hasg v ((hWP v).mp hvW)).2 with h | h
    · rw [e] at h; rw [← h]; simp
    · rw [e] at h; rw [← h]; simp
  have hc2 : ∀ f : V × V, c f ≤ 2 := fun f =>
    nodup_length_le _ [f.1, f.2] ((List.filter_sublist _).nodup hWn) (hsub f)
  let M := G.filter (fun f => decide (c f = 2))
  have both : ∀ f ∈ M, asgF G f.1 = f ∧ asgF G f.2 = f ∧ f.1 ∈ W ∧ f.2 ∈ W := by
    intro f hf
    have h2 : c f = 2 := of_decide_eq_true (List.mem_filter.mp hf).2
    have hn : (W.filter (fun (v : V) => decide (asgF G v = f))).Nodup := (List.filter_sublist _).nodup hWn
    have mem : ∀ w, w ∉ W.filter (fun (v : V) => decide (asgF G v = f)) → w = f.1 ∨ w = f.2 → False := by
      intro w hw hw'
      have : (W.filter (fun (v : V) => decide (asgF G v = f))).length ≤ 1 := by
        rcases hw' with rfl | rfl
        · exact nodup_length_le _ [f.2] hn (fun v hv => by
            rcases List.mem_cons.mp (hsub f v hv) with e | e
            · exact absurd (e ▸ hv) hw
            · exact e)
        · exact nodup_length_le _ [f.1] hn (fun v hv => by
            rcases List.mem_cons.mp (hsub f v hv) with e | e
            · exact List.mem_singleton.mpr e
            · exact absurd ((List.mem_singleton.mp e) ▸ hv) hw)
      have : c f ≤ 1 := this
      omega
    have m1 : f.1 ∈ W.filter (fun (v : V) => decide (asgF G v = f)) :=
      Classical.byContradiction fun h => mem f.1 h (Or.inl rfl)
    have m2 : f.2 ∈ W.filter (fun (v : V) => decide (asgF G v = f)) :=
      Classical.byContradiction fun h => mem f.2 h (Or.inr rfl)
    exact ⟨of_decide_eq_true (List.mem_filter.mp m1).2, of_decide_eq_true (List.mem_filter.mp m2).2,
      (List.mem_filter.mp m1).1, (List.mem_filter.mp m2).1⟩
  refine ⟨M, ⟨fun m hm => ⟨hF m ((hGF m).mp (List.mem_filter.mp hm).1), (hWP _).mp (both m hm).2.2.1,
    (hWP _).mp (both m hm).2.2.2⟩, (List.filter_sublist _).nodup hGn, fun m hm m' hm' hne => ?_⟩, ?_⟩
  · obtain ⟨a1, a2, _, _⟩ := both m hm
    obtain ⟨b1, b2, _, _⟩ := both m' hm'
    refine ⟨fun e => hne ?_, fun e => hne ?_, fun e => hne ?_, fun e => hne ?_⟩
    · rw [← a1, ← b1, e]
    · rw [← a1, ← b2, e]
    · rw [← a2, ← b1, e]
    · rw [← a2, ← b2, e]
  · have hle : (G.map c).sum ≤ (G.map (fun f => 1 + (if decide (c f = 2) = true then 1 else 0))).sum :=
      sum_le_sum _ _ (fun f => by
        have := hc2 f
        by_cases h : c f = 2
        · simp [h]
        · simp [h]; omega) G
    rw [sum_add_map, sum_const_mul, sum_ite_one] at hle
    have hGl : G.length ≤ F.length := dedupL_len F
    have hM : M.length = (G.filter (fun f => decide (c f = 2))).length := rfl
    omega
/-- Covering a set of required sites with a matching inside it plus one edge per unmatched site. -/
theorem cover_upper (P : V → Prop) (W : List V) (hWn : W.Nodup) (hWP : ∀ v, v ∈ W ↔ P v)
    (hnb : ∀ v, ∃ b, JAdj es v b) (M : List (V × V)) (hM : PMatching es P M) :
    ∃ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) ∧ (∀ v, P v → DS F v) ∧ F.length = W.length - M.length := by
  let inc : V → V × V := fun v => (v, Classical.choose (hnb v))
  have hinc : ∀ v, JAdj es (inc v).1 (inc v).2 := fun v => Classical.choose_spec (hnb v)
  let Ep := M.map Prod.fst ++ M.map Prod.snd
  have hEn := pmatching_ends P M hM
  have hEl : Ep.length = 2 * M.length := by simp [Ep]; omega
  have hEsub : ∀ a ∈ Ep, a ∈ W := by
    intro a ha
    rcases List.mem_append.mp ha with h | h <;> obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h
    · exact (hWP _).mpr (hM.1 m hm).2.1
    · exact (hWP _).mpr (hM.1 m hm).2.2
  let U := W.filter (fun v => !decide (v ∈ Ep))
  have hEcount : (W.filter (fun v => decide (v ∈ Ep))).length = Ep.length := by
    apply Nat.le_antisymm
    · exact nodup_length_le _ Ep ((List.filter_sublist _).nodup hWn)
        (fun a ha => of_decide_eq_true (List.mem_filter.mp ha).2)
    · exact nodup_length_le Ep _ hEn (fun a ha => List.mem_filter.mpr ⟨hEsub a ha, decide_eq_true ha⟩)
  have hU : U.length + 2 * M.length = W.length := by
    have hc : (W.filter (fun v => decide (v ∈ Ep))).length + U.length = W.length := filter_compl_len _ _
    omega
  refine ⟨M ++ U.map inc, fun σ hσ => ?_, fun v hv => ?_, by simp only [List.length_append, List.length_map]; omega⟩
  · rcases List.mem_append.mp hσ with h | h
    · exact (hM.1 σ h).1
    · obtain ⟨v, _, rfl⟩ := List.mem_map.mp h; exact hinc v
  · by_cases hvE : v ∈ Ep
    · rcases List.mem_append.mp hvE with h | h <;> obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h
      · exact ⟨m, List.mem_append_left _ hm, Or.inl rfl⟩
      · exact ⟨m, List.mem_append_left _ hm, Or.inr rfl⟩
    · exact ⟨inc v, List.mem_append_right _ (List.mem_map.mpr ⟨v, List.mem_filter.mpr
        ⟨(hWP v).mpr hv, by simp [hvE]⟩, rfl⟩), Or.inl rfl⟩
/-- "For a nonempty installed bank the exact further count is |U|−ν(G[U]) for the uncovered cut vertices U." A
    largest matching M₀ among the uncovered cut vertices exists; every bank F completing the installed bank S₀ to a
    recovering one has at least |U| − |M₀| edges; and some completion has exactly that many. -/
theorem installed_minimum (hes : ∀ e ∈ es, e.1 ≠ e.2) (hesn : es.Nodup)
    (hconn : ∀ x y : V, ∃ l, JWalk es x l ∧ lastV x l = y) (h3 : ∀ a b : V, ∃ z, z ≠ a ∧ z ≠ b) (x0 : V)
    (lV : List V) (hVn : lV.Nodup) (hVall : ∀ v, v ∈ lV) (S₀ : List (V × V)) (hS₀ : S₀ ≠ [])
    (hs₀ : ∀ σ ∈ S₀, JAdj es σ.1 σ.2) :
    let P : V → Prop := fun v => CutV es v ∧ ¬ DS S₀ v
    let U := lV.filter (fun v => decide (P v))
    ∃ M₀, PMatching es P M₀ ∧ (∀ M, PMatching es P M → M.length ≤ M₀.length) ∧
      (∀ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) → Recovers es (S₀ ++ F) → U.length - M₀.length ≤ F.length) ∧
      ∃ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) ∧ Recovers es (S₀ ++ F) ∧ F.length = U.length - M₀.length := by
  intro P U
  have h1 : ∀ a : V, ∃ z, z ≠ a := fun a => by obtain ⟨z, hz, _⟩ := h3 a a; exact ⟨z, hz⟩
  have hnb : ∀ v, ∃ b, JAdj es v b := fun v => by
    obtain ⟨z, hz⟩ := h1 v
    obtain ⟨l, hw, hl⟩ := hconn v z
    exact walk_first_nbr v z hz l hw hl
  have hUn : U.Nodup := (List.filter_sublist _).nodup hVn
  have hUP : ∀ v, v ∈ U ↔ P v := fun v => by simp [U, hVall v]
  have hsens : ∀ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) → ∀ σ ∈ S₀ ++ F, JAdj es σ.1 σ.2 :=
    fun F hF σ hσ => by
      rcases List.mem_append.mp hσ with h | h
      · exact hs₀ σ h
      · exact hF σ h
  -- recovery of S₀ ++ F means F covers the uncovered cut vertices
  have rec_iff : ∀ F : List (V × V), (∀ σ ∈ F, JAdj es σ.1 σ.2) → (Recovers es (S₀ ++ F) ↔ ∀ v, P v → DS F v) := by
    intro F hF
    rw [minimum_placement hes hesn (hsens F hF) hconn h3 x0]
    constructor
    · rintro ⟨_, h⟩ v ⟨hc, hn⟩
      rcases (ds_append S₀ F v).mp (h v hc) with h' | h'
      · exact absurd h' hn
      · exact h'
    · intro h
      refine ⟨fun e => hS₀ (List.append_eq_nil.mp e).1, fun v hc => ?_⟩
      by_cases hd : DS S₀ v
      · exact (ds_append S₀ F v).mpr (Or.inl hd)
      · exact (ds_append S₀ F v).mpr (Or.inr (h v ⟨hc, hd⟩))
  have hbound : ∀ M, PMatching es P M → 2 * M.length ≤ U.length := fun M hM => by
    have := nodup_length_le _ U (pmatching_ends P M hM) (fun a ha => by
      rcases List.mem_append.mp ha with h | h <;> obtain ⟨m, hm, rfl⟩ := List.mem_map.mp h
      · exact (hUP _).mpr (hM.1 m hm).2.1
      · exact (hUP _).mpr (hM.1 m hm).2.2)
    simp at this; omega
  obtain ⟨k, ⟨M₀, hM₀, hk⟩, hmax⟩ := exists_max_nat (fun k => ∃ M, PMatching es P M ∧ M.length = k)
    ⟨[], ⟨fun _ h => absurd h (List.not_mem_nil _), List.nodup_nil, fun _ h => absurd h (List.not_mem_nil _)⟩, rfl⟩
    U.length (fun k ⟨M, hM, hl⟩ => by have := hbound M hM; omega)
  subst hk
  refine ⟨M₀, hM₀, fun M hM => hmax _ ⟨M, hM, rfl⟩, fun F hF hrec => ?_, ?_⟩
  · obtain ⟨M, hM, hle⟩ := cover_lower P U hUn hUP F hF ((rec_iff F hF).mp hrec)
    have := hmax _ ⟨M, hM, rfl⟩
    omega
  · obtain ⟨F, hF, hcov, hlen⟩ := cover_upper P U hUn hUP hnb M₀ hM₀
    exact ⟨F, hF, (rec_iff F hF).mpr hcov, hlen⟩
/-- All sub-families of a list. -/
def subsL {α : Type} : List α → List (List α)
  | [] => [[]]
  | a :: l => subsL l ++ (subsL l).map (fun J => a :: J)
theorem isum_zero {α : Type} : ∀ l : List α, (l.map (fun _ => (0 : Int))).sum = 0
  | [] => rfl
  | _ :: l => by simp only [List.map, List.sum_cons, isum_zero l]; rfl
theorem isum_append : ∀ (l1 l2 : List Int), (l1 ++ l2).sum = l1.sum + l2.sum
  | [], l2 => by simp
  | x :: l1, l2 => by simp only [List.cons_append, List.sum_cons, isum_append l1 l2]; omega
theorem isum_add {α : Type} (f g : α → Int) : ∀ l : List α, (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum
  | [] => by simp
  | x :: l => by simp only [List.map, List.sum_cons, isum_add f g l]; omega
theorem isum_mul {α : Type} (c : Int) (f : α → Int) : ∀ l : List α, (l.map (fun x => c * f x)).sum = c * (l.map f).sum
  | [] => by simp
  | x :: l => by simp only [List.map, List.sum_cons, isum_mul c f l, Int.mul_add]
theorem isum_swap {α β : Type} (F : α → β → Int) : ∀ (A : List α) (B : List β),
    (A.map (fun a => (B.map (fun b => F a b)).sum)).sum = (B.map (fun b => (A.map (fun a => F a b)).sum)).sum
  | [], B => by simp only [List.map, List.sum_nil]; exact (isum_zero B).symm
  | a :: A, B => by
    simp only [List.map, List.sum_cons, isum_swap F A B]
    rw [← isum_add]
theorem isum_congr {α : Type} (f g : α → Int) (h : ∀ x, f x = g x) (l : List α) : (l.map f).sum = (l.map g).sum := by
  rw [List.map_congr_left (fun x _ => h x)]
/-- Σ over sub-families J of (−1)^|J| · [no member of J has a] = [every member of L has a]. -/
theorem alt_prod {α : Type} (a : α → Bool) : ∀ L : List α,
    ((subsL L).map (fun J => (-1 : Int) ^ J.length * (if J.all (fun j => !a j) then 1 else 0))).sum =
      (if L.all a then 1 else 0)
  | [] => by simp [subsL]
  | x :: L => by
    have ih := alt_prod a L
    have e : ∀ J : List α, ((fun J => (-1 : Int) ^ J.length * (if J.all (fun j => !a j) then 1 else 0)) ∘
        (fun J => x :: J)) J =
        (if a x then (0 : Int) else -1) * ((-1 : Int) ^ J.length * (if J.all (fun j => !a j) then 1 else 0)) := by
      intro J
      simp only [Function.comp, List.all_cons, List.length_cons, Int.pow_succ]
      by_cases h : a x = true
      · simp [h]
      · have h' : a x = false := by cases hh : a x <;> simp_all
        by_cases hj : J.all (fun j => !a j) = true <;> simp [h', hj, Int.mul_comm]
    rw [show subsL (x :: L) = subsL L ++ (subsL L).map (fun J => x :: J) from rfl, List.map_append, isum_append,
      List.map_map]
    rw [isum_congr _ _ e (subsL L), isum_mul, ih]
    simp only [List.all_cons]
    by_cases h1 : a x = true <;> by_cases h2 : L.all a = true <;> simp [h1, h2]
/-- Inclusion–exclusion for coverage: over the nonempty sub-families J, the alternating sum of [some member of J
    covers] is [every member covers]. -/
theorem incl_excl_bool {α : Type} (a : α → Bool) (L : List α) (hL : L ≠ []) :
    ((subsL L).map (fun J => (-1 : Int) ^ (J.length + 1) * (if J.any a then 1 else 0))).sum =
      (if L.all a then 1 else 0) := by
  have h1 := alt_prod a L
  have hall0 : L.all (fun _ => false) = false := by
    cases L with
    | nil => exact absurd rfl hL
    | cons _ _ => rfl
  have h0' : ((subsL L).map (fun J => (-1 : Int) ^ J.length)).sum = 0 := by
    have h0 := alt_prod (fun _ => false) L
    rw [hall0] at h0
    have t : ∀ J : List α, (-1 : Int) ^ J.length * (if J.all (fun j => !(fun (_ : α) => false) j) then 1 else 0) =
        (-1 : Int) ^ J.length := by
      intro J
      have : J.all (fun j => !(fun (_ : α) => false) j) = true := by simp
      rw [this]; simp
    rw [isum_congr _ _ t] at h0
    simpa using h0
  have e : ∀ J : List α, (-1 : Int) ^ (J.length + 1) * (if J.any a then 1 else 0) =
      (-1 : Int) ^ J.length * (if J.all (fun j => !a j) then 1 else 0) - (-1 : Int) ^ J.length := by
    intro J
    have hc : J.any a = !J.all (fun j => !a j) := by
      induction J with
      | nil => rfl
      | cons y J ih => simp only [List.any_cons, List.all_cons, ih]; cases a y <;> simp
    rw [hc, Int.pow_succ]
    cases hj : J.all (fun j => !a j) <;> simp [Int.mul_comm]
  rw [isum_congr _ _ e]
  have hsub : ∀ l : List (List α), (l.map (fun J => (-1 : Int) ^ J.length * (if J.all (fun j => !a j) then 1 else 0) -
      (-1 : Int) ^ J.length)).sum = (l.map (fun J => (-1 : Int) ^ J.length * (if J.all (fun j => !a j) then 1 else 0))).sum -
      (l.map (fun J => (-1 : Int) ^ J.length)).sum := by
    intro l; induction l with
    | nil => simp
    | cons J l ih => simp only [List.map, List.sum_cons, ih]; omega
  rw [hsub, h1, h0']; simp
theorem cast_sum_map {α : Type} (f : α → Nat) : ∀ l : List α,
    (((l.map f).sum : Nat) : Int) = (l.map (fun x => ((f x : Nat) : Int))).sum
  | [] => rfl
  | x :: l => by
    have ih := cast_sum_map f l
    simp only [List.map, List.sum_cons]
    omega
/-- The weight activated by every bank of a family: blocks met by all, and cut-vertex ends shared by all. -/
noncomputable def rInter (es : List (V × V)) (L : List (List (V × V))) (lV : List V) : Nat :=
  ((blocksL es).map (fun C => if decide (∀ S ∈ L, ∃ v, DS S v ∧ GMem es C v) = true then bsize es lV C - 2 else 0)).sum +
    (lV.map (fun v => if decide (∀ S ∈ L, DS S v) = true then
      (if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) else 0)).sum
theorem ite_cast (p : Prop) [Decidable p] (n : Nat) : (((if p then n else 0 : Nat)) : Int) = if p then (n : Int) else 0 := by
  by_cases h : p <;> simp [h]
/-- "For any nonempty list of sensors the alternating inclusion–exclusion intersection weight counts coordinates
    activated by all of them": over the nonempty sub-families J of a family L of banks, the alternating sum of the
    ranks of their unions is the weight activated by every bank of L. -/
theorem rS_family (L : List (List (V × V))) (hL : L ≠ []) (lV : List V) :
    ((subsL L).map (fun J => (-1 : Int) ^ (J.length + 1) * (rS es J.flatten lV : Int))).sum = (rInter es L lV : Int) := by
  let wB : V × V → Int := fun C => ((bsize es lV C - 2 : Nat) : Int)
  let wV : V → Int := fun v => (((if decide (2 ≤ bdeg es v) = true then bdeg es v - 1 else 0) : Nat) : Int)
  let mB : List (V × V) → V × V → Bool := fun S C => decide (∃ v, DS S v ∧ GMem es C v)
  let mV : List (V × V) → V → Bool := fun S v => decide (DS S v)
  have flatB : ∀ (J : List (List (V × V))) C, decide (∃ v, DS J.flatten v ∧ GMem es C v) = J.any (fun S => mB S C) := by
    intro J C
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq, List.any_eq_true, mB]
    constructor
    · rintro ⟨v, ⟨σ, hσ, hv⟩, hC⟩
      obtain ⟨S, hS, hσS⟩ := List.mem_flatten.mp hσ
      exact ⟨S, hS, ⟨v, ⟨σ, hσS, hv⟩, hC⟩⟩
    · rintro ⟨S, hS, ⟨v, ⟨σ, hσ, hv⟩, hC⟩⟩
      exact ⟨v, ⟨σ, List.mem_flatten.mpr ⟨S, hS, hσ⟩, hv⟩, hC⟩
  have flatV : ∀ (J : List (List (V × V))) v, decide (DS J.flatten v) = J.any (fun S => mV S v) := by
    intro J v
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq, List.any_eq_true, mV]
    constructor
    · rintro ⟨σ, hσ, hv⟩
      obtain ⟨S, hS, hσS⟩ := List.mem_flatten.mp hσ
      exact ⟨S, hS, ⟨σ, hσS, hv⟩⟩
    · rintro ⟨S, hS, ⟨σ, hσ, hv⟩⟩
      exact ⟨σ, List.mem_flatten.mpr ⟨S, hS, hσ⟩, hv⟩
  have hr : ∀ J : List (List (V × V)), (rS es J.flatten lV : Int) =
      ((blocksL es).map (fun C => wB C * (if J.any (fun S => mB S C) then 1 else 0))).sum +
      (lV.map (fun v => wV v * (if J.any (fun S => mV S v) then 1 else 0))).sum := by
    intro J
    rw [rS_ind]
    rw [Int.ofNat_add, cast_sum_map, cast_sum_map]
    congr 1
    · apply isum_congr; intro C; rw [ite_cast, flatB]; cases J.any (fun S => mB S C) <;> simp [wB]
    · apply isum_congr; intro v; rw [ite_cast, flatV]; cases J.any (fun S => mV S v) <;> simp [wV]
  have hi : (rInter es L lV : Int) =
      ((blocksL es).map (fun C => wB C * (if L.all (fun S => mB S C) then 1 else 0))).sum +
      (lV.map (fun v => wV v * (if L.all (fun S => mV S v) then 1 else 0))).sum := by
    unfold rInter
    rw [Int.ofNat_add, cast_sum_map, cast_sum_map]
    have allB : ∀ C, decide (∀ S ∈ L, ∃ v, DS S v ∧ GMem es C v) = L.all (fun S => mB S C) := fun C => by
      apply Bool.eq_iff_iff.mpr; simp [mB, List.all_eq_true]
    have allV : ∀ v, decide (∀ S ∈ L, DS S v) = L.all (fun S => mV S v) := fun v => by
      apply Bool.eq_iff_iff.mpr; simp [mV, List.all_eq_true]
    congr 1
    · apply isum_congr; intro C; rw [ite_cast, allB]; cases L.all (fun S => mB S C) <;> simp [wB]
    · apply isum_congr; intro v; rw [ite_cast, allV]; cases L.all (fun S => mV S v) <;> simp [wV]
  rw [hi, isum_congr _ _ (fun J => by rw [hr J, Int.mul_add]), isum_add]
  have pB : ((subsL L).map (fun J => (-1 : Int) ^ (J.length + 1) *
      ((blocksL es).map (fun C => wB C * (if J.any (fun S => mB S C) then 1 else 0))).sum)).sum =
      ((blocksL es).map (fun C => wB C * (if L.all (fun S => mB S C) then 1 else 0))).sum := by
    rw [isum_congr _ _ (fun J => (isum_mul _ _ _).symm), isum_swap]
    apply isum_congr; intro C
    rw [← incl_excl_bool (fun S => mB S C) L hL, ← isum_mul]
    apply isum_congr; intro J
    rw [Int.mul_left_comm]
  have pV : ((subsL L).map (fun J => (-1 : Int) ^ (J.length + 1) *
      (lV.map (fun v => wV v * (if J.any (fun S => mV S v) then 1 else 0))).sum)).sum =
      (lV.map (fun v => wV v * (if L.all (fun S => mV S v) then 1 else 0))).sum := by
    rw [isum_congr _ _ (fun J => (isum_mul _ _ _).symm), isum_swap]
    apply isum_congr; intro v
    rw [← incl_excl_bool (fun S => mV S v) L hL, ← isum_mul]
    apply isum_congr; intro J
    rw [Int.mul_left_comm]
  rw [pB, pV]
end DescentCount
/-! ## 36. The One Bit Witness Theorem (transport-cost/README.md), in the standard binary symplectic space: coordinates
    l paired by a fixed-point-free involution J, with B(x, y) = Σ x_i y_(J i), and L one coordinate from each pair. -/
section OneBit
open Classical
variable {I : Type} [DecidableEq I] (l : List I) (J : I → I) (L : List I)
omit [DecidableEq I] in
theorem xs_count (f : I → Bool) : ∀ l : List I, xs l f = decide ((l.filter f).length % 2 = 1)
  | [] => rfl
  | a :: l => by
    have ih := xs_count f l
    show xor (f a) (xs l f) = _
    rw [ih]
    cases h : f a
    · rw [List.filter_cons_of_neg (by simp [h])]; simp
    · rw [List.filter_cons_of_pos h, List.length_cons]
      by_cases hp : (l.filter f).length % 2 = 1
      · have : (l.filter f).length + 1 = (l.filter f).length - 1 + 2 := by omega
        simp [hp]; omega
      · simp [hp]; omega
omit [DecidableEq I] in
/-- Counting through the involution J. -/
theorem count_inv (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (p q : I → Bool)
    (hpq : ∀ i, p i = true → q (J i) = true) (hqp : ∀ i, q i = true → p (J i) = true) :
    (l.filter p).length = (l.filter q).length := by
  have inj : ∀ (L' : List I), ∀ x ∈ L', ∀ y ∈ L', J x = J y → x = y := fun _ x _ y _ e => by rw [← hJ x, ← hJ y, e]
  apply Nat.le_antisymm
  · have := nodup_length_le ((l.filter p).map J) (l.filter q) (nodup_map_on J _ (inj _) ((List.filter_sublist _).nodup hnd))
      (fun c hc => by
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hc
        exact List.mem_filter.mpr ⟨hall _, hpq x (List.mem_filter.mp hx).2⟩)
    rwa [List.length_map] at this
  · have := nodup_length_le ((l.filter q).map J) (l.filter p) (nodup_map_on J _ (inj _) ((List.filter_sublist _).nodup hnd))
      (fun c hc => by
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hc
        exact List.mem_filter.mpr ⟨hall _, hqp x (List.mem_filter.mp hx).2⟩)
    rwa [List.length_map] at this
omit [DecidableEq I] in
theorem xs_reindex (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (f : I → Bool) :
    xs l (fun i => f (J i)) = xs l f := by
  rw [xs_count, xs_count, count_inv l J hnd hall hJ (fun i => f (J i)) f (fun i h => h) (fun i h => by simpa [hJ] using h)]
/-- The standard pairing B(x, y) = Σ x_i y_(J i). -/
def sB (x y : I → Bool) : Bool := xs l (fun i => x i && y (J i))
theorem two_L (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (hLn : L.Nodup)
    (hL : ∀ i, i ∈ L ↔ J i ∉ L) : l.length = 2 * L.length := by
  have h1 : (l.filter (fun i => decide (i ∈ L))).length = L.length := by
    apply Nat.le_antisymm
    · exact nodup_length_le _ L ((List.filter_sublist _).nodup hnd) (fun i hi => of_decide_eq_true (List.mem_filter.mp hi).2)
    · exact nodup_length_le L _ hLn (fun i hi => List.mem_filter.mpr ⟨hall i, decide_eq_true hi⟩)
  have h2 : (l.filter (fun i => !decide (i ∈ L))).length = (l.filter (fun i => decide (i ∈ L))).length :=
    count_inv l J hnd hall hJ _ _ (fun i h => by
        have : i ∉ L := by simpa using h
        have : J i ∈ L := Classical.byContradiction fun h' => this ((hL i).mpr h')
        simpa using this)
      (fun i h => by
        have : i ∈ L := by simpa using h
        have : J i ∉ L := (hL i).mp this
        simpa using this)
  have := filter_compl_len (fun i => decide (i ∈ L)) l
  omega
theorem sB_self (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (hL : ∀ i, i ∈ L ↔ J i ∉ L)
    (x : I → Bool) : sB l J x x = false := by
  unfold sB
  rw [xs_count]
  let g : I → Bool := fun i => x i && x (J i)
  have hg : ∀ i, g (J i) = g i := fun i => by simp only [g, hJ]; cases x i <;> cases x (J i) <;> rfl
  have hsplit : (l.filter g).length = ((l.filter g).filter (fun i => decide (i ∈ L))).length +
      ((l.filter g).filter (fun i => !decide (i ∈ L))).length := (filter_compl_len _ _).symm
  rw [List.filter_filter, List.filter_filter] at hsplit
  have heq : (l.filter (fun i => !decide (i ∈ L) && g i)).length = (l.filter (fun i => decide (i ∈ L) && g i)).length :=
    count_inv l J hnd hall hJ _ _ (fun i h => by
        simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not] at h
        have : J i ∈ L := Classical.byContradiction fun h' => h.1 ((hL i).mpr h')
        simp [this, hg, h.2])
      (fun i h => by
        simp only [Bool.and_eq_true, decide_eq_true_eq] at h
        have : J i ∉ L := (hL i).mp h.1
        simp [this, hg, h.2])
  show decide ((l.filter g).length % 2 = 1) = false
  rw [hsplit, heq]
  simp; omega
def vadd (x y : I → Bool) : I → Bool := fun i => xor (x i) (y i)
/-- The turn about a: T_a(x) = x + B(a, x) a. -/
def tT (a x : I → Bool) : I → Bool := if sB l J a x then vadd x a else x
omit [DecidableEq I] in
theorem sB_add_left (x y z : I → Bool) : sB l J (vadd x y) z = xor (sB l J x z) (sB l J y z) := by
  unfold sB vadd; rw [← xs_xor]; apply xs_congr; intro i
  show (xor (x i) (y i) && z (J i)) = xor (x i && z (J i)) (y i && z (J i))
  cases x i <;> cases y i <;> cases z (J i) <;> rfl
omit [DecidableEq I] in
theorem sB_symm (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (x y : I → Bool) :
    sB l J x y = sB l J y x := by
  unfold sB
  rw [← xs_reindex l J hnd hall hJ (fun i => y i && x (J i))]
  apply xs_congr; intro i
  show (x i && y (J i)) = (y (J i) && x (J (J i)))
  rw [hJ]; cases x i <;> cases y (J i) <;> rfl
omit [DecidableEq I] in
theorem sB_add_right (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (x y z : I → Bool) :
    sB l J z (vadd x y) = xor (sB l J z x) (sB l J z y) := by
  rw [sB_symm l J hnd hall hJ, sB_add_left, sB_symm l J hnd hall hJ x, sB_symm l J hnd hall hJ y]
/-- The translated triple: if c is perpendicular to a positive pair a, b and one of c + a, c + b, c + a + b is
    marked, while the marks are mutually perpendicular, some start reads differently after the two orders. -/
theorem triple_witness (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (hL : ∀ i, i ∈ L ↔ J i ∉ L)
    (a b c : I → Bool) (hab : sB l J a b = true) (hca : sB l J c a = false) (hcb : sB l J c b = false)
    (M : List (I → Bool)) (hM : ∀ m ∈ M, ∀ m' ∈ M, sB l J m m' = false)
    (hmark : vadd c a ∈ M ∨ vadd c b ∈ M ∨ vadd c (vadd a b) ∈ M) :
    ∃ x : I → Bool, (∃ i, x i = true) ∧
      decide (tT l J a (tT l J b x) ∈ M) ≠ decide (tT l J b (tT l J a x) ∈ M) := by
  have symm := sB_symm l J hnd hall hJ
  have self := sB_self l J L hnd hall hJ hL
  have addR := sB_add_right l J hnd hall hJ
  have hba : sB l J b a = true := by rw [symm]; exact hab
  let x1 := vadd c a
  let x2 := vadd c b
  let x3 := vadd c (vadd a b)
  have v1 : sB l J a x1 = false := by rw [addR, symm, hca, self]; rfl
  have v2 : sB l J a x2 = true := by rw [addR, symm, hca, hab]; rfl
  have v3 : sB l J a x3 = true := by rw [addR, addR, symm a c, hca, self, hab]; rfl
  have w1 : sB l J b x1 = true := by rw [addR, symm, hcb, hba]; rfl
  have w2 : sB l J b x2 = false := by rw [addR, symm, hcb, self]; rfl
  have w3 : sB l J b x3 = true := by rw [addR, addR, symm b c, hcb, hba, self]; rfl
  have e23 : vadd x2 a = x3 := funext fun i => by simp only [vadd, x2, x3]; cases a i <;> cases b i <;> cases c i <;> rfl
  have e32 : vadd x3 a = x2 := funext fun i => by simp only [vadd, x2, x3]; cases a i <;> cases b i <;> cases c i <;> rfl
  have e13 : vadd x1 b = x3 := funext fun i => by simp only [vadd, x1, x3]; cases a i <;> cases b i <;> cases c i <;> rfl
  have e31 : vadd x3 b = x1 := funext fun i => by simp only [vadd, x1, x3]; cases a i <;> cases b i <;> cases c i <;> rfl
  have ta1 : tT l J a x1 = x1 := by simp only [tT, v1]; rfl
  have ta2 : tT l J a x2 = x3 := by simp only [tT, v2, if_true]; exact e23
  have ta3 : tT l J a x3 = x2 := by simp only [tT, v3, if_true]; exact e32
  have tb1 : tT l J b x1 = x3 := by simp only [tT, w1, if_true]; exact e13
  have tb2 : tT l J b x2 = x2 := by simp only [tT, w2]; rfl
  have tb3 : tT l J b x3 = x1 := by simp only [tT, w3, if_true]; exact e31
  have nz : ∀ (y : I → Bool) (p : I → Bool), y = vadd c p → (sB l J p a = true ∨ sB l J p b = true) → ∃ i, y i = true := by
    intro y p hy hp
    apply Classical.byContradiction; intro hno
    have hcp : c = p := funext fun i => by
      have : y i = false := by cases h : y i; rfl; exact absurd ⟨i, h⟩ hno
      rw [hy] at this; simp only [vadd] at this; revert this; cases c i <;> cases p i <;> simp
    rw [← hcp] at hp; rcases hp with hp | hp
    · rw [hca] at hp; cases hp
    · rw [hcb] at hp; cases hp
  apply Classical.byContradiction
  intro hall3
  have d1 : decide (x2 ∈ M) = decide (x3 ∈ M) := by
    have := Classical.byContradiction fun h => hall3 ⟨x1, nz x1 a rfl (Or.inr hab), by rw [tb1, ta3, ta1, tb1]; exact h⟩
    exact this
  have d2 : decide (x3 ∈ M) = decide (x1 ∈ M) := by
    have := Classical.byContradiction fun h => hall3 ⟨x2, nz x2 b rfl (Or.inl hba), by rw [tb2, ta2, tb3]; exact h⟩
    exact this
  have hall' : x1 ∈ M ∧ x2 ∈ M ∧ x3 ∈ M := by
    rcases hmark with h | h | h
    · have h3 : x3 ∈ M := of_decide_eq_true (d2.trans (decide_eq_true h))
      exact ⟨h, of_decide_eq_true (d1.trans (decide_eq_true h3)), h3⟩
    · have h3 : x3 ∈ M := of_decide_eq_true (d1.symm.trans (decide_eq_true h))
      exact ⟨of_decide_eq_true (d2.symm.trans (decide_eq_true h3)), h, h3⟩
    · exact ⟨of_decide_eq_true (d2.symm.trans (decide_eq_true h)), of_decide_eq_true (d1.trans (decide_eq_true h)), h⟩
  obtain ⟨m1, m2, m3⟩ := hall'
  have ea : a = vadd x3 x2 := funext fun i => by simp only [vadd, x2, x3]; cases a i <;> cases b i <;> cases c i <;> rfl
  have eb : b = vadd x3 x1 := funext fun i => by simp only [vadd, x1, x3]; cases a i <;> cases b i <;> cases c i <;> rfl
  have gen : ∀ p q r : I → Bool, p ∈ M → q ∈ M → r ∈ M → sB l J (vadd p q) (vadd p r) = false := by
    intro p q r hp hq hr
    rw [sB_add_left, addR, addR, hM p hp p hp, hM p hp r hr, hM q hq p hp, hM q hq r hr]; rfl
  have key : sB l J (vadd x3 x2) (vadd x3 x1) = false := gen x3 x2 x1 m3 m2 m1
  have : sB l J a b = sB l J (vadd x3 x2) (vadd x3 x1) := by rw [← ea, ← eb]
  rw [this, key] at hab; cases hab
def unitV (i : I) : I → Bool := fun j => decide (j = i)
theorem sB_unit (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (i : I) (y : I → Bool) : sB l J (unitV i) y = y (J i) := by
  show dot l (fun j => decide (j = i)) (fun j => y (J j)) = y (J i)
  rw [dot_indicator l hnd i (hall i)]
/-- One final detector, reading 1 on the marked states, recovers the order comparison: for every positive pair
    some preparation gives different readings after the two orders. -/
def Witness (M : List (I → Bool)) : Prop :=
  ∀ a b : I → Bool, sB l J a b = true → ∃ x : I → Bool, (∃ i, x i = true) ∧
    decide (tT l J a (tT l J b x) ∈ M) ≠ decide (tT l J b (tT l J a x) ∈ M)
/-- m marks suffice: one unit vector from each coordinate pair. -/
theorem witness_upper (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (hL : ∀ i, i ∈ L ↔ J i ∉ L) :
    Witness l J (L.map unitV) := by
  intro a b hab
  have symm := sB_symm l J hnd hall hJ
  have self := sB_self l J L hnd hall hJ hL
  have addR := sB_add_right l J hnd hall hJ
  have hba : sB l J b a = true := by rw [symm]; exact hab
  have hM : ∀ m ∈ L.map unitV, ∀ m' ∈ L.map unitV, sB l J m m' = false := by
    intro m hm m' hm'
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hm
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hm'
    rw [sB_unit l J hnd hall]
    have : J i ≠ j := fun e => (hL i).mp hi (e ▸ hj)
    simp [unitV, this]
  have step1 : ∃ i ∈ L, a (J i) = true ∨ b (J i) = true := by
    apply Classical.byContradiction; intro h
    have h' : ∀ i ∈ L, a (J i) = false ∧ b (J i) = false := fun i hi => by
      constructor
      · cases hh : a (J i); rfl; exact absurd ⟨i, hi, Or.inl hh⟩ h
      · cases hh : b (J i); rfl; exact absurd ⟨i, hi, Or.inr hh⟩ h
    have : sB l J a b = false := by
      apply xs_zero; intro j _
      by_cases hj : j ∈ L
      · simp [(h' j hj).2]
      · have hJj : J j ∈ L := Classical.byContradiction fun h2 => hj ((hL j).mpr h2)
        have := (h' (J j) hJj).1
        rw [hJ] at this; simp [this]
    rw [hab] at this; cases this
  obtain ⟨i, hi, hab'⟩ := step1
  have hmem : unitV i ∈ L.map unitV := List.mem_map.mpr ⟨i, hi, rfl⟩
  have u1 : sB l J (unitV i) a = a (J i) := sB_unit l J hnd hall i a
  have u2 : sB l J (unitV i) b = b (J i) := sB_unit l J hnd hall i b
  have cancel : ∀ p : I → Bool, vadd (vadd (unitV i) p) p = unitV i := fun p => funext fun j => by
    simp only [vadd]; cases unitV i j <;> cases p j <;> rfl
  cases h1 : a (J i) <;> cases h2 : b (J i)
  · rw [h1, h2] at hab'; simp at hab'
  · apply triple_witness l J L hnd hall hJ hL a b (vadd (unitV i) a) hab
      (by rw [sB_add_left, u1, h1, self]; rfl) (by rw [sB_add_left, u2, h2, hab]; rfl) _ hM
    exact Or.inl (by rw [cancel]; exact hmem)
  · apply triple_witness l J L hnd hall hJ hL a b (vadd (unitV i) b) hab
      (by rw [sB_add_left, u1, h1, hba]; rfl) (by rw [sB_add_left, u2, h2, self]; rfl) _ hM
    exact Or.inr (Or.inl (by rw [cancel]; exact hmem))
  · apply triple_witness l J L hnd hall hJ hL a b (vadd (unitV i) (vadd a b)) hab
      (by rw [sB_add_left, u1, h1, sB_add_left, self, hba]; rfl)
      (by rw [sB_add_left, u2, h2, sB_add_left, hab, self]; rfl) _ hM
    exact Or.inr (Or.inr (by rw [cancel]; exact hmem))
/-- The states perpendicular to every mark. -/
noncomputable def Perp (M : List (I → Bool)) : List (I → Bool) :=
  (allAssign l).filter (fun y => decide (∀ w ∈ M, sB l J y w = false))
/-- All sums of sub-lists. -/
def combos : List (I → Bool) → List (I → Bool)
  | [] => [fun _ => false]
  | c :: cs => combos cs ++ (combos cs).map (fun y => vadd y c)
omit [DecidableEq I] in
theorem combos_len : ∀ cs : List (I → Bool), (combos cs).length = 2 ^ cs.length
  | [] => rfl
  | c :: cs => by simp only [combos, List.length_append, List.length_map, combos_len cs, List.length_cons, Nat.pow_succ]; omega
omit [DecidableEq I] in
theorem inspan_combos (hall : ∀ i, i ∈ l) : ∀ {cs : List (I → Bool)} {b : I → Bool}, InSpan l cs b → b ∈ combos cs := by
  intro cs b h
  induction h with
  | nil b h0 =>
    have : b = fun _ => false := funext fun i => h0 i (hall i)
    rw [this]; exact List.mem_singleton_self _
  | skip c cs b _ ih => exact List.mem_append_left _ ih
  | take c cs b _ ih =>
    refine List.mem_append_right _ (List.mem_map.mpr ⟨_, ih, funext fun i => ?_⟩)
    simp only [vadd]; cases b i <;> cases c i <;> rfl
theorem perp_half (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (w : I → Bool) (M : List (I → Bool)) :
    (Perp l J M).length ≤ 2 * (Perp l J (w :: M)).length := by
  let A := (Perp l J M).filter (fun y => decide (sB l J y w = false))
  let Bt := (Perp l J M).filter (fun y => !decide (sB l J y w = false))
  have hsplit : A.length + Bt.length = (Perp l J M).length := filter_compl_len _ _
  have hA : A.length = (Perp l J (w :: M)).length := by
    apply Nat.le_antisymm
    · apply nodup_length_le _ _ ((List.filter_sublist _).nodup ((List.filter_sublist _).nodup (allAssign_nodup l hnd)))
      intro y hy
      obtain ⟨hyP, hyw⟩ := List.mem_filter.mp hy
      obtain ⟨hyA, hyM⟩ := List.mem_filter.mp hyP
      have hyM' : ∀ w' ∈ M, sB l J y w' = false := of_decide_eq_true hyM
      refine List.mem_filter.mpr ⟨hyA, decide_eq_true fun w' hw' => ?_⟩
      rcases List.mem_cons.mp hw' with e | e
      · rw [e]; exact of_decide_eq_true hyw
      · exact hyM' w' e
    · apply nodup_length_le _ _ ((List.filter_sublist _).nodup (allAssign_nodup l hnd))
      intro y hy
      obtain ⟨hyA, hyM⟩ := List.mem_filter.mp hy
      have hyM' : ∀ w' ∈ w :: M, sB l J y w' = false := of_decide_eq_true hyM
      exact List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨hyA, decide_eq_true fun w' hw' => hyM' w' (List.mem_cons_of_mem w hw')⟩,
        decide_eq_true (hyM' w (List.mem_cons_self w M))⟩
  have hB : Bt.length ≤ A.length := by
    cases hBt : Bt with
    | nil => simp
    | cons y0 rest =>
      have hy0 : y0 ∈ Bt := by rw [hBt]; exact List.mem_cons_self y0 rest
      obtain ⟨hy0P, hy0w⟩ := List.mem_filter.mp hy0
      obtain ⟨hy0A, hy0M⟩ := List.mem_filter.mp hy0P
      have hy0w' : sB l J y0 w = true := by simpa using hy0w
      rw [← hBt]
      have hn := nodup_map_on (fun y => vadd y y0) Bt (fun a _ a' _ e => funext fun i => by
          have := congrFun e i; simp only [vadd] at this; revert this; cases a i <;> cases a' i <;> cases y0 i <;> simp)
        ((List.filter_sublist _).nodup ((List.filter_sublist _).nodup (allAssign_nodup l hnd)))
      have := nodup_length_le _ A hn (fun z hz => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
        obtain ⟨hyP, hyw⟩ := List.mem_filter.mp hy
        obtain ⟨hyA, hyM⟩ := List.mem_filter.mp hyP
        have hyw' : sB l J y w = true := by simpa using hyw
        have hyM' : ∀ w' ∈ M, sB l J y w' = false := of_decide_eq_true hyM
        have hy0M' : ∀ w' ∈ M, sB l J y0 w' = false := of_decide_eq_true hy0M
        refine List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨allAssign_mem_of l _ (fun z hz => absurd (hall z) hz),
          decide_eq_true fun w' hw' => ?_⟩, decide_eq_true ?_⟩
        · rw [sB_add_left, hyM' w' hw', hy0M' w' hw']; rfl
        · rw [sB_add_left, hyw', hy0w']; rfl)
      rwa [List.length_map] at this
  omega
theorem perp_size (hnd : l.Nodup) (hall : ∀ i, i ∈ l) : ∀ M : List (I → Bool),
    2 ^ l.length ≤ 2 ^ M.length * (Perp l J M).length
  | [] => by
    have : Perp l J [] = allAssign l := by
      unfold Perp
      have : ∀ L' : List (I → Bool), L'.filter (fun y => decide (∀ w ∈ ([] : List (I → Bool)), sB l J y w = false)) = L' := by
        intro L'; induction L' with
        | nil => rfl
        | cons y L' ih => rw [List.filter_cons_of_pos (by simp), ih]
      exact this _
    rw [this, allAssign_len]; simp
  | w :: M => by
    have ih := perp_size hnd hall M
    have := perp_half l J hnd hall w M
    simp only [List.length_cons, Nat.pow_succ]
    calc 2 ^ l.length ≤ 2 ^ M.length * (Perp l J M).length := ih
      _ ≤ 2 ^ M.length * (2 * (Perp l J (w :: M)).length) := Nat.mul_le_mul_left _ this
      _ = 2 ^ M.length * 2 * (Perp l J (w :: M)).length := by rw [Nat.mul_assoc]
/-- Fewer than m marks miss some positive pair: the states perpendicular to every mark contain a positive pair, and
    both orders of its turns fix every mark. -/
theorem witness_lower (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (hLn : L.Nodup)
    (hL : ∀ i, i ∈ L ↔ J i ∉ L) (M : List (I → Bool)) (hM : M.length < L.length) : ¬ Witness l J M := by
  intro hw
  have self := sB_self l J L hnd hall hJ hL
  -- a positive pair perpendicular to every mark
  have hpair : ∃ a ∈ Perp l J M, ∃ b ∈ Perp l J M, sB l J a b = true := by
    apply Classical.byContradiction; intro hno
    have iso : ∀ a ∈ Perp l J M, ∀ b ∈ Perp l J M, sB l J a b = false := fun a ha b hb => by
      cases h : sB l J a b; rfl; exact absurd ⟨a, ha, b, hb, h⟩ hno
    have sub : ∀ y ∈ Perp l J M, y ∈ combos M := by
      intro y hy
      rcases fredholm l hnd M y with hs | ⟨h, hh, hhy⟩
      · exact inspan_combos l hall hs
      · exfalso
        let Jh : I → Bool := fun i => h (J i)
        have hJh : ∀ z, sB l J Jh z = dot l h z := fun z => by
          show xs l (fun i => h (J i) && z (J i)) = xs l (fun i => h i && z i)
          exact xs_reindex l J hnd hall hJ (fun i => h i && z i)
        have hJhP : Jh ∈ Perp l J M := List.mem_filter.mpr ⟨allAssign_mem_of l _ (fun z hz => absurd (hall z) hz),
          decide_eq_true fun w hw' => by rw [hJh]; exact hh w hw'⟩
        have := iso Jh hJhP y hy
        rw [hJh, hhy] at this; cases this
    have hle : (Perp l J M).length ≤ 2 ^ M.length := by
      rw [← combos_len M]
      exact nodup_length_le _ _ ((List.filter_sublist _).nodup (allAssign_nodup l hnd)) sub
    have hs := perp_size l J hnd hall M
    have h2 : 2 ^ l.length ≤ 2 ^ (2 * M.length) := by
      calc 2 ^ l.length ≤ 2 ^ M.length * (Perp l J M).length := hs
        _ ≤ 2 ^ M.length * 2 ^ M.length := Nat.mul_le_mul_left _ hle
        _ = 2 ^ (2 * M.length) := by rw [← Nat.pow_add]; congr 1; omega
    have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h2
    have := two_L l J L hnd hall hJ hLn hL
    omega
  obtain ⟨a, ha, b, hb, hab⟩ := hpair
  have haM : ∀ m ∈ M, sB l J a m = false := of_decide_eq_true (List.mem_filter.mp ha).2
  have hbM : ∀ m ∈ M, sB l J b m = false := of_decide_eq_true (List.mem_filter.mp hb).2
  -- turns perpendicular to every mark fix every mark, so they keep the marked set
  have keep : ∀ c : I → Bool, (∀ m ∈ M, sB l J c m = false) → ∀ z, (tT l J c z ∈ M ↔ z ∈ M) := by
    intro c hc z
    have inv : tT l J c (tT l J c z) = z := by
      unfold tT
      by_cases h : sB l J c z = true
      · rw [if_pos h]
        have : sB l J c (vadd z c) = true := by
          rw [sB_add_right l J hnd hall hJ, h, self]; rfl
        rw [if_pos this]
        funext i; simp only [vadd]; cases z i <;> cases c i <;> rfl
      · have h' : sB l J c z = false := by cases hh : sB l J c z; rfl; exact absurd hh h
        simp only [h', Bool.false_eq_true, if_false]
    have fix : ∀ m ∈ M, tT l J c m = m := fun m hm => by simp [tT, hc m hm]
    constructor
    · intro h
      have := fix _ h
      rw [inv] at this
      rw [this]; exact h
    · intro h; rw [fix z h]; exact h
  obtain ⟨x, _, hx⟩ := hw a b hab
  apply hx
  apply decide_eq_decide.mpr
  rw [keep a haM, keep b hbM, keep b hbM, keep a haM]
/-- The One Bit Witness Theorem: in dimension 2m, the smallest number of marked states for which one final detector
    recovers the order comparison of the turns is m. -/
theorem one_bit_witness (hnd : l.Nodup) (hall : ∀ i, i ∈ l) (hJ : ∀ i, J (J i) = i) (hLn : L.Nodup)
    (hL : ∀ i, i ∈ L ↔ J i ∉ L) :
    l.length = 2 * L.length ∧
      (Witness l J (L.map unitV) ∧ (L.map unitV).length = L.length ∧ ∀ m ∈ L.map unitV, ∃ i, m i = true) ∧
      ∀ M : List (I → Bool), M.length < L.length → ¬ Witness l J M :=
  ⟨two_L l J L hnd hall hJ hLn hL,
    ⟨witness_upper l J L hnd hall hJ hL, List.length_map _ _, fun m hm => by
      obtain ⟨i, _, rfl⟩ := List.mem_map.mp hm; exact ⟨i, by simp [unitV]⟩⟩,
    fun M hM => witness_lower l J L hnd hall hJ hLn hL M hM⟩
end OneBit
/-! ## 37. The Single Orbit Theorem from grid positions (3-studies/exchange-and-witnesses/clock-free/Grid.md). Rows are
    the nonzero grid points y = j/D, D = (3^n - 1)/2, n odd; test t reads the cell ⌊18 {3^t y}⌋ = 18 (3^t j mod D) / D.
    The record's own Lean starts from the coded tests; here the bridge from the grid to the code is proved too. -/
section SingleOrbit
def tri (D r : Nat) : Nat := 3 * r % D
def rt (D j : Nat) : Nat → Nat
  | 0 => j % D
  | t + 1 => tri D (rt D j t)
def hb (M r : Nat) : Nat := 4 * r / M
def Ac (M r : Nat) : Nat := 4 * r % M
def dg (M r : Nat) : Nat := 3 * Ac M r / M
def cell (D r : Nat) : Nat := 18 * r / D

theorem dm (x M q a : Nat) (hM : 0 < M) (ha : a < M) (hx : x = a + q * M) : x / M = q ∧ x % M = a := by
  subst hx
  constructor
  · rw [Nat.add_mul_div_right _ _ hM, Nat.div_eq_of_lt ha, Nat.zero_add]
  · rw [Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ha]

theorem code_facts (M r : Nat) (hM : 0 < M) : 4 * r = Ac M r + hb M r * M ∧ Ac M r < M ∧
    3 * Ac M r = 3 * Ac M r % M + dg M r * M ∧ 3 * Ac M r % M < M := by
  have h1 := Nat.div_add_mod (4 * r) M
  have h2 := Nat.div_add_mod (3 * Ac M r) M
  refine ⟨?_, Nat.mod_lt _ hM, ?_, Nat.mod_lt _ hM⟩
  · show 4 * r = 4 * r % M + 4 * r / M * M
    rw [Nat.mul_comm (4 * r / M)]; omega
  · show 3 * Ac M r = 3 * Ac M r % M + 3 * Ac M r / M * M
    rw [Nat.mul_comm (3 * Ac M r / M)]; omega

theorem hb_lt (M D r : Nat) (hD : M = 2 * D) (hr : r < D) : hb M r < 2 :=
  (Nat.div_lt_iff_lt_mul (by omega)).mpr (by omega)
theorem dg_lt (M r : Nat) (hM : 0 < M) : dg M r < 3 :=
  (Nat.div_lt_iff_lt_mul hM).mpr (by have := Nat.mod_lt (4 * r) hM; unfold Ac; omega)

theorem tri_code (M D r : Nat) (hD : M = 2 * D) (hr : r < D) :
    hb M (tri D r) = (hb M r + dg M r) % 2 ∧ Ac M (tri D r) = 3 * Ac M r % M := by
  have hDp : 0 < D := by omega
  have hM : 0 < M := by omega
  obtain ⟨f1, f2, f3, f4⟩ := code_facts M r hM
  have hb1 := hb_lt M D r hD hr
  have hd1 := dg_lt M r hM
  have t1 := Nat.div_add_mod (3 * r) D
  have hu : 3 * r / D < 3 := (Nat.div_lt_iff_lt_mul hDp).mpr (by omega)
  have hw := Nat.mod_lt (3 * r) hDp
  have key : 4 * tri D r = 3 * Ac M r % M + ((hb M r + dg M r) % 2) * M := by
    unfold tri
    generalize 3 * r / D = u at t1 hu
    generalize 3 * r % D = w at t1 hw ⊢
    generalize hb M r = h at f1 hb1 ⊢
    generalize dg M r = e at f3 hd1 ⊢
    generalize Ac M r = a at f1 f2 f3 f4 ⊢
    generalize 3 * a % M = a1 at f3 f4 ⊢
    rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;>
    rcases (show e = 0 ∨ e = 1 ∨ e = 2 by omega) with rfl | rfl | rfl <;>
    rcases (show u = 0 ∨ u = 1 ∨ u = 2 by omega) with rfl | rfl | rfl <;> omega
  have hq : (hb M r + dg M r) % 2 < 2 := Nat.mod_lt _ (by decide)
  exact dm _ M _ _ hM f4 key
/-- The cell at a test is 9 b_t + 3 d_t + d_(t+1). -/
theorem cell_code (M D r : Nat) (hD : M = 2 * D) (hr : r < D) :
    cell D r = 9 * hb M r + 3 * dg M r + dg M (tri D r) := by
  have hM : 0 < M := by omega
  obtain ⟨f1, f2, f3, f4⟩ := code_facts M r hM
  obtain ⟨_, g2⟩ := tri_code M D r hD hr
  obtain ⟨_, _, g3, g4⟩ := code_facts M (tri D r) hM
  rw [g2] at g3 g4
  have hb1 := hb_lt M D r hD hr
  have hd1 := dg_lt M r hM
  have hd2 := dg_lt M (tri D r) hM
  have e36 : cell D r = 36 * r / M := by
    unfold cell; rw [hD, show 36 * r = 2 * (18 * r) by omega, Nat.mul_div_mul_left _ _ (by decide)]
  rw [e36]
  apply (dm (36 * r) M _ (3 * (3 * Ac M r % M) % M) hM (Nat.mod_lt _ hM) _).1
  generalize hb M r = h at f1 hb1 ⊢
  generalize dg M r = e at f3 hd1 ⊢
  generalize dg M (tri D r) = e1 at g3 hd2 ⊢
  generalize Ac M r = a at f1 f2 f3 f4 g3 g4 ⊢
  generalize 3 * a % M = a1 at f3 f4 g3 g4 ⊢
  generalize 3 * a1 % M = a2 at g3 ⊢
  rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;>
  rcases (show e = 0 ∨ e = 1 ∨ e = 2 by omega) with rfl | rfl | rfl <;>
  rcases (show e1 = 0 ∨ e1 = 1 ∨ e1 = 2 by omega) with rfl | rfl | rfl <;> omega
theorem rt_lt (D j t : Nat) (hD : 0 < D) : rt D j t < D := by
  cases t with
  | zero => exact Nat.mod_lt _ hD
  | succ t => exact Nat.mod_lt _ hD
theorem rt_pow (D j : Nat) : ∀ t, rt D j t = 3 ^ t * j % D
  | 0 => by simp [rt]
  | t + 1 => by
    show 3 * rt D j t % D = _
    rw [rt_pow D j t, Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, Nat.pow_succ, Nat.mul_comm (3 ^ t) 3, Nat.mul_assoc]
theorem rt_period (n D j t : Nat) (hn : 3 ^ n = 2 * D + 1) (hD1 : 1 < D) : rt D j (t + n) = rt D j t := by
  rw [rt_pow, rt_pow, Nat.pow_add, Nat.mul_right_comm, Nat.mul_mod, hn]
  have : (2 * D + 1) % D = 1 := by
    rw [show 2 * D + 1 = 1 + D * 2 by omega, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hD1]
  rw [this, Nat.mul_one, Nat.mod_mod]
theorem rt_mod (n D j : Nat) (hn : 3 ^ n = 2 * D + 1) (hD1 : 1 < D) (t : Nat) : rt D j t = rt D j (t % n) := by
  have hc : ∀ c s, rt D j (s + n * c) = rt D j s := by
    intro c; induction c with
    | zero => intro s; rfl
    | succ c ih => intro s; rw [Nat.mul_succ, ← Nat.add_assoc, rt_period n D j _ hn hD1, ih]
  conv => lhs; rw [← Nat.mod_add_div t n]
  exact hc _ _
def horner (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => 3 * horner f m + f m
theorem horner_shift (M D j : Nat) (hD : M = 2 * D) (hDp : 0 < D) (t : Nat) : ∀ m,
    3 ^ m * Ac M (rt D j t) = Ac M (rt D j (t + m)) + M * horner (fun k => dg M (rt D j (t + k))) m
  | 0 => by simp [horner]
  | m + 1 => by
    have hM : 0 < M := by omega
    have ih := horner_shift M D j hD hDp t m
    have hr := rt_lt D j (t + m) (by omega)
    obtain ⟨_, _, f3, _⟩ := code_facts M (rt D j (t + m)) hM
    have g := (tri_code M D _ hD hr).2
    have e : rt D j (t + (m + 1)) = tri D (rt D j (t + m)) := rfl
    rw [e, g]
    simp only [horner]
    rw [Nat.pow_succ, Nat.mul_comm (3 ^ m) 3, Nat.mul_assoc, ih, Nat.mul_add, Nat.mul_add, Nat.mul_left_comm M 3,
      Nat.mul_comm M (dg M _)]
    omega
/-- The ternary value: A_t is the number with digits d_t, d_(t+1), ..., d_(t+n-1), most significant first. -/
theorem code_value (n M D j t : Nat) (hn : 3 ^ n = M + 1) (hD : M = 2 * D) (hD1 : 1 < D) :
    Ac M (rt D j t) = horner (fun k => dg M (rt D j (t + k))) n := by
  have h := horner_shift M D j hD (by omega) t n
  rw [rt_period n D j t (by omega) hD1, hn, Nat.add_mul, Nat.one_mul] at h
  exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < M) (by omega)
theorem horner_congr (f g : Nat → Nat) : ∀ m, (∀ k < m, f k = g k) → horner f m = horner g m
  | 0, _ => rfl
  | m + 1, h => by
    simp only [horner]
    rw [horner_congr f g m (fun k hk => h k (by omega)), h m (by omega)]
theorem horner_diff (f g : Nat → Nat) (k0 : Nat) : ∀ m, k0 < m → (∀ k < m, k ≠ k0 → f k = g k) →
    (horner f m : Int) = horner g m + ((f k0 : Int) - g k0) * ((3 ^ (m - 1 - k0) : Nat) : Int)
  | 0, h, _ => absurd h (Nat.not_lt_zero _)
  | m + 1, hk, h => by
    simp only [horner]
    by_cases e : k0 = m
    · subst e
      rw [horner_congr f g k0 (fun k hk' => h k (by omega) (by omega)), show k0 + 1 - 1 - k0 = 0 by omega]
      simp only [Nat.pow_zero, Int.ofNat_add, Int.ofNat_mul]
      omega
    · have ih := horner_diff f g k0 m (by omega) (fun k hk' hne => h k (by omega) hne)
      rw [h m (by omega) (Ne.symm e), show m + 1 - 1 - k0 = (m - 1 - k0) + 1 by omega, Nat.pow_succ]
      simp only [Int.ofNat_add, Int.ofNat_mul] at ih ⊢
      rw [ih]
      generalize ((f k0 : Int) - g k0) = δ
      rw [show δ * ((3 ^ (m - 1 - k0) : Nat) * (3 : Nat) : Int) = (δ * ((3 ^ (m - 1 - k0) : Nat) : Int)) * 3 by
        rw [Int.mul_assoc]; rfl]
      omega
theorem pow3_mod4 : ∀ x, 3 ^ x % 4 = 1 ∨ 3 ^ x % 4 = 3
  | 0 => by decide
  | x + 1 => by rw [Nat.pow_succ]; have := pow3_mod4 x; omega
theorem pow3_odd_mod4 (n : Nat) (h : n % 2 = 1) : 3 ^ n % 4 = 3 := by
  have : ∀ m, 3 ^ (2 * m + 1) % 4 = 3 := by
    intro m; induction m with
    | zero => decide
    | succ m ih =>
      rw [show 2 * (m + 1) + 1 = (2 * m + 1) + 2 by omega, Nat.pow_add]; simp only [Nat.reducePow]; omega
  rw [show n = 2 * (n / 2) + 1 by omega]; exact this _
theorem digit_eq (a b Hf Hg P : Nat) (ha : a ≤ 2) (hb : b ≤ 2) (hP : P % 4 = 1 ∨ P % 4 = 3)
    (hm : Hf % 4 = Hg % 4) (hd : (Hf : Int) = Hg + ((a : Int) - b) * (P : Int)) : a = b := by
  rcases (show a = 0 ∨ a = 1 ∨ a = 2 by omega) with rfl | rfl | rfl <;>
  rcases (show b = 0 ∨ b = 1 ∨ b = 2 by omega) with rfl | rfl | rfl <;> simp at hd <;> omega
theorem A_mod4 (M D r : Nat) (hD : M = 2 * D) (hM4 : M % 4 = 2) (hr : r < D) :
    Ac M r % 4 = 2 * hb M r % 4 := by
  obtain ⟨f1, _, _, _⟩ := code_facts M r (by omega)
  have := hb_lt M D r hD hr
  generalize hb M r = h at f1 this ⊢
  rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;> omega
theorem mod_two (x n : Nat) (h : x < 2 * n) : x % n = if x < n then x else x - n := by
  split
  · exact Nat.mod_eq_of_lt (by assumption)
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
theorem rt_same (D j j' s : Nat) (h : rt D j s = rt D j' s) : ∀ k, rt D j (s + k) = rt D j' (s + k)
  | 0 => h
  | k + 1 => by show tri D (rt D j (s + k)) = tri D (rt D j' (s + k)); rw [rt_same D j j' s h k]
/-- Position q is read by some selected test: a test t reads digits t and t + 1 (mod n). -/
def Covered (n : Nat) (S : List Nat) (q : Nat) : Prop := ∃ t ∈ S, q = t ∨ q = (t + 1) % n
def AtMostOneMissed (n : Nat) (S : List Nat) : Prop :=
  ∀ p q, p < n → q < n → ¬ Covered n S p → ¬ Covered n S q → p = q
/-- The selected tests identify every nonzero grid row j/D, 0 < j < D, from the cells ⌊18 {3^t j / D}⌋. -/
def GridIdentifies (D : Nat) (S : List Nat) : Prop :=
  ∀ j j', 0 < j → j < D → 0 < j' → j' < D → (∀ t ∈ S, cell D (rt D j t) = cell D (rt D j' t)) → j = j'
theorem facts_n (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D) :
    M % 4 = 2 ∧ 12 < D := by
  have h4 := pow3_odd_mod4 n hodd
  have h27 : 3 ^ 3 ≤ 3 ^ n := Nat.pow_le_pow_right (by decide) hn3
  simp only [Nat.reducePow] at h27
  omega
theorem identifies_of_cover (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) (hc : AtMostOneMissed n S) : GridIdentifies D S := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hMp : 0 < M := by omega
  have hn' : 3 ^ n = 2 * D + 1 := by omega
  intro j j' _ hj _ hj' heq
  let d := fun (i t : Nat) => dg M (rt D i t)
  -- each selected test gives b_t, d_t and d_(t+1)
  have read : ∀ t ∈ S, hb M (rt D j t) = hb M (rt D j' t) ∧ d j t = d j' t ∧ d j (t + 1) = d j' (t + 1) := by
    intro t ht
    have e := heq t ht
    rw [cell_code M D _ hD (rt_lt D j t (by omega)), cell_code M D _ hD (rt_lt D j' t (by omega))] at e
    have := hb_lt M D _ hD (rt_lt D j t (by omega)); have := hb_lt M D _ hD (rt_lt D j' t (by omega))
    have := dg_lt M (rt D j t) hMp; have := dg_lt M (rt D j' t) hMp
    have := dg_lt M (tri D (rt D j t)) hMp; have := dg_lt M (tri D (rt D j' t)) hMp
    show _ ∧ dg M (rt D j t) = dg M (rt D j' t) ∧ dg M (tri D (rt D j t)) = dg M (tri D (rt D j' t))
    omega
  have dmod : ∀ i t, d i t = d i (t % n) := fun i t => by show dg M _ = dg M _; rw [rt_mod n D i hn' (by omega) t]
  have cov : ∀ q, q < n → Covered n S q → d j q = d j' q := by
    rintro q _ ⟨t, ht, h | h⟩
    · rw [h]; exact (read t ht).2.1
    · rw [h, ← dmod, ← dmod]; exact (read t ht).2.2
  -- a selected test s exists, since at most one position is missed and n ≥ 3
  obtain ⟨s, hs⟩ : ∃ s, s ∈ S := by
    cases S with
    | nil => exact absurd (hc 0 1 (by omega) (by omega) (fun ⟨_, h, _⟩ => absurd h (List.not_mem_nil _))
        (fun ⟨_, h, _⟩ => absurd h (List.not_mem_nil _))) (by decide)
    | cons s _ => exact ⟨s, List.mem_cons_self _ _⟩
  have hsn := hS s hs
  -- every digit agrees: covered ones directly, the at most one missed one by the residue mod 4
  have pos : ∀ k, k < n → (s + k) % n < n := fun k _ => Nat.mod_lt _ (by omega)
  have alld : ∀ k, k < n → d j (s + k) = d j' (s + k) := by
    by_cases hall : ∀ q, q < n → Covered n S q
    · intro k hk; rw [dmod, dmod j']; exact cov _ (pos k hk) (hall _ (pos k hk))
    · have ⟨p, hp, hpc⟩ : ∃ p, p < n ∧ ¬ Covered n S p :=
        Classical.byContradiction fun h' => hall fun q hq => Classical.byContradiction fun h2 => h' ⟨q, hq, h2⟩
      let k0 := if s ≤ p then p - s else p + n - s
      have hk0 : k0 < n := by simp only [k0]; split <;> omega
      have hsk0 : (s + k0) % n = p := by
        rw [mod_two _ _ (by simp only [k0]; split <;> omega)]; simp only [k0]; split <;> split <;> omega
      have other : ∀ k, k < n → k ≠ k0 → d j (s + k) = d j' (s + k) := by
        intro k hk hne
        rw [dmod, dmod j']
        apply cov _ (pos k hk)
        apply Classical.byContradiction; intro hq
        have := hc _ _ (pos k hk) hp hq hpc
        rw [← hsk0, mod_two _ _ (by omega), mod_two _ _ (by omega)] at this
        apply hne; split at this <;> split at this <;> omega
      have hA := code_value n M D j s hM hD (by omega)
      have hA' := code_value n M D j' s hM hD (by omega)
      have h4 := A_mod4 M D _ hD hM4 (rt_lt D j s (by omega))
      have h4' := A_mod4 M D _ hD hM4 (rt_lt D j' s (by omega))
      rw [(read s hs).1] at h4
      have hdiff := horner_diff (fun k => d j (s + k)) (fun k => d j' (s + k)) k0 n hk0 other
      have heq0 : d j (s + k0) = d j' (s + k0) := by
        apply digit_eq _ _ _ _ _ (Nat.le_of_lt_succ (dg_lt M _ hMp)) (Nat.le_of_lt_succ (dg_lt M _ hMp))
          (pow3_mod4 (n - 1 - k0)) _ hdiff
        show horner (fun k => dg M (rt D j (s + k))) n % 4 = horner (fun k => dg M (rt D j' (s + k))) n % 4
        rw [← hA, ← hA', h4, h4']
      intro k hk
      by_cases e : k = k0
      · rw [e]; exact heq0
      · exact other k hk e
  -- so A_s and b_s agree, hence r_s, hence (going round the cycle) j
  have hAs : Ac M (rt D j s) = Ac M (rt D j' s) := by
    rw [code_value n M D j s hM hD (by omega), code_value n M D j' s hM hD (by omega)]
    exact horner_congr _ _ n alld
  have hrs : rt D j s = rt D j' s := by
    have f := (code_facts M (rt D j s) hMp).1
    have f' := (code_facts M (rt D j' s) hMp).1
    rw [hAs, (read s hs).1] at f
    omega
  have hn0 := rt_same D j j' s hrs (n - s)
  rw [show s + (n - s) = 0 + n by omega, rt_period n D j 0 hn' (by omega), rt_period n D j' 0 hn' (by omega)] at hn0
  simp only [rt, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hj'] at hn0
  exact hn0
theorem succ_mod (x n : Nat) (hn : 1 < n) : (x + 1) % n = if x % n = n - 1 then 0 else x % n + 1 := by
  rw [Nat.add_mod, Nat.mod_eq_of_lt hn]
  have := Nat.mod_lt x (show 0 < n by omega)
  split
  · rw [show x % n + 1 = n by omega, Nat.mod_self]
  · exact Nat.mod_eq_of_lt (by omega)
/-- The spike row for position p: half-bit 1 and a single digit 2 at p. -/
def spike (n M p : Nat) : Nat := (M + 2 * 3 ^ (n - 1 - p)) / 4
theorem pow3_lt (a b : Nat) (h : a < b) : 3 ^ a < 3 ^ b := by
  have h1 : 3 ^ (a + 1) ≤ 3 ^ b := Nat.pow_le_pow_right (by decide) h
  rw [Nat.pow_succ] at h1
  have : 0 < 3 ^ a := Nat.pos_pow_of_pos a (by decide)
  omega
theorem spike_seq (n M D p : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (hp : p < n) : ∀ t, hb M (rt D (spike n M p) t) = 1 ∧
      Ac M (rt D (spike n M p) t) = 2 * 3 ^ ((n - 1 - p + t) % n) ∧
      dg M (rt D (spike n M p) t) = (if (n - 1 - p + t) % n = n - 1 then 2 else 0) := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hMp : 0 < M := by omega
  have top : 3 ^ n = 3 ^ (n - 1) * 3 := by
    have e : n = (n - 1) + 1 := by omega
    conv => lhs; rw [e]
    rw [Nat.pow_succ]
  have small : ∀ k, k < n - 1 → 2 * 3 ^ (k + 1) < M := fun k hk => by
    have := Nat.pow_le_pow_right (by decide : 3 > 0) (show k + 1 ≤ n - 1 by omega)
    have : 1 < 3 ^ (n - 1) := by
      have := pow3_lt 0 (n - 1) (by omega); simpa using this
    omega
  have hlt : ∀ k, k < n → 2 * 3 ^ k < M := fun k hk => by
    rcases Nat.lt_or_ge k (n - 1) with h | h
    · have := small k h; have := pow3_lt k (k + 1) (by omega); omega
    · have e : k = n - 1 := by omega
      subst e
      have : 1 < 3 ^ (n - 1) := by have := pow3_lt 0 (n - 1) (by omega); simpa using this
      omega
  -- the digit and next state from A = 2 * 3^k
  have dstep : ∀ r, r < D → hb M r = 1 → ∀ k, k < n → Ac M r = 2 * 3 ^ k →
      dg M r = (if k = n - 1 then 2 else 0) ∧ hb M (tri D r) = 1 ∧
      Ac M (tri D r) = 2 * 3 ^ (if k = n - 1 then 0 else k + 1) := by
    intro r hr hh k hk hA
    obtain ⟨_, _, f3, f4⟩ := code_facts M r hMp
    have g := tri_code M D r hD hr
    rw [hA] at f3 f4 g
    by_cases e : k = n - 1
    · subst e
      have h3 : 3 * (2 * 3 ^ (n - 1)) = 2 + 2 * M := by omega
      have := dm (3 * (2 * 3 ^ (n - 1))) M 2 2 hMp (by omega) (by omega)
      have hdg : dg M r = 2 := by unfold dg; rw [hA]; exact this.1
      refine ⟨by simp [hdg], ?_, ?_⟩
      · rw [g.1, hh, hdg]
      · rw [g.2, this.2]; simp
    · have h3 : 3 * (2 * 3 ^ k) = 2 * 3 ^ (k + 1) := by rw [Nat.pow_succ]; omega
      have := dm (3 * (2 * 3 ^ k)) M 0 (2 * 3 ^ (k + 1)) hMp (small k (by omega)) (by omega)
      have hdg : dg M r = 0 := by unfold dg; rw [hA]; exact this.1
      refine ⟨by simp [hdg, e], ?_, ?_⟩
      · rw [g.1, hh, hdg]
      · rw [g.2, this.2]; simp [e]
  have base : hb M (rt D (spike n M p) 0) = 1 ∧ Ac M (rt D (spike n M p) 0) = 2 * 3 ^ ((n - 1 - p + 0) % n) := by
    have h4 : (M + 2 * 3 ^ (n - 1 - p)) % 4 = 0 := by have := pow3_mod4 (n - 1 - p); omega
    have hj : 4 * spike n M p = 2 * 3 ^ (n - 1 - p) + 1 * M := by unfold spike; omega
    have hjD : spike n M p < D := by have := hlt (n - 1 - p) (by omega); omega
    have : rt D (spike n M p) 0 = spike n M p := Nat.mod_eq_of_lt hjD
    rw [this, Nat.add_zero, Nat.mod_eq_of_lt (show n - 1 - p < n by omega)]
    exact dm _ M 1 _ hMp (hlt _ (by omega)) hj
  have main : ∀ t, hb M (rt D (spike n M p) t) = 1 ∧ Ac M (rt D (spike n M p) t) = 2 * 3 ^ ((n - 1 - p + t) % n) := by
    intro t; induction t with
    | zero => exact base
    | succ t ih =>
      have hr := rt_lt D (spike n M p) t (by omega)
      have hk := Nat.mod_lt (n - 1 - p + t) (show 0 < n by omega)
      obtain ⟨_, h2, h3⟩ := dstep _ hr ih.1 _ hk ih.2
      refine ⟨h2, ?_⟩
      show Ac M (tri D _) = _
      rw [h3, show n - 1 - p + (t + 1) = (n - 1 - p + t) + 1 by omega, succ_mod _ _ (by omega)]
  intro t
  have hk := Nat.mod_lt (n - 1 - p + t) (show 0 < n by omega)
  exact ⟨(main t).1, (main t).2, (dstep _ (rt_lt D _ t (by omega)) (main t).1 _ hk (main t).2).1⟩
theorem spike_bounds (n M D p : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (hp : p < n) : 4 * spike n M p = M + 2 * 3 ^ (n - 1 - p) ∧ 0 < spike n M p ∧ spike n M p < D := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have h4 : (M + 2 * 3 ^ (n - 1 - p)) % 4 = 0 := by have := pow3_mod4 (n - 1 - p); omega
  have hle := Nat.pow_le_pow_right (by decide : 3 > 0) (show n - 1 - p ≤ n - 1 by omega)
  have top : 3 ^ n = 3 ^ (n - 1) * 3 := by
    have e : n = (n - 1) + 1 := by omega
    conv => lhs; rw [e]
    rw [Nat.pow_succ]
  have : 1 < 3 ^ (n - 1) := by have := pow3_lt 0 (n - 1) (by omega); simpa using this
  unfold spike; omega
theorem spike_cell (n M D p t : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (hp : p < n) (ht : t < n) :
    cell D (rt D (spike n M p) t) = 9 + 3 * (if t = p then 2 else 0) + (if (t + 1) % n = p then 2 else 0) := by
  obtain ⟨_, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have s0 := spike_seq n M D p hn3 hodd hM hD hp t
  have s1 := spike_seq n M D p hn3 hodd hM hD hp (t + 1)
  rw [cell_code M D _ hD (rt_lt D _ t (by omega)), s0.1, s0.2.2]
  show 9 * 1 + 3 * _ + dg M (rt D (spike n M p) (t + 1)) = _
  rw [s1.2.2]
  have e0 : ((n - 1 - p + t) % n = n - 1) ↔ t = p := by
    rw [mod_two _ _ (by omega)]; split <;> omega
  have e1 : ((n - 1 - p + (t + 1)) % n = n - 1) ↔ (t + 1) % n = p := by
    rw [mod_two _ _ (by omega), mod_two (t + 1) n (by omega)]; split <;> split <;> omega
  simp only [e0, e1]
/-- Necessity: two missed positions give two different rows with the same cells at every selected test. -/
theorem cover_of_identifies (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) (hg : GridIdentifies D S) : AtMostOneMissed n S := by
  intro p q hp hq hpc hqc
  obtain ⟨ep, p0, pD⟩ := spike_bounds n M D p hn3 hodd hM hD hp
  obtain ⟨eq, q0, qD⟩ := spike_bounds n M D q hn3 hodd hM hD hq
  have same := hg _ _ p0 pD q0 qD (fun t ht => by
    rw [spike_cell n M D p t hn3 hodd hM hD hp (hS t ht), spike_cell n M D q t hn3 hodd hM hD hq (hS t ht)]
    have a1 : ¬ t = p := fun h => hpc ⟨t, ht, Or.inl h.symm⟩
    have a2 : ¬ (t + 1) % n = p := fun h => hpc ⟨t, ht, Or.inr h.symm⟩
    have a3 : ¬ t = q := fun h => hqc ⟨t, ht, Or.inl h.symm⟩
    have a4 : ¬ (t + 1) % n = q := fun h => hqc ⟨t, ht, Or.inr h.symm⟩
    simp [a1, a2, a3, a4])
  rw [same] at ep
  have e3 : 3 ^ (n - 1 - p) = 3 ^ (n - 1 - q) := by omega
  rcases Nat.lt_trichotomy (n - 1 - p) (n - 1 - q) with h | h | h
  · have := pow3_lt _ _ h; omega
  · omega
  · have := pow3_lt _ _ h; omega
/-- The Single Orbit Theorem, from grid positions: the selected tests identify every nonzero grid row exactly when
    their adjacent digit pairs miss at most one position. -/
theorem single_orbit (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) : GridIdentifies D S ↔ AtMostOneMissed n S :=
  ⟨cover_of_identifies n M D hn3 hodd hM hD S hS, identifies_of_cover n M D hn3 hodd hM hD S hS⟩
/-- The same criterion holds on the n spike rows alone. -/
def SpikeIdentifies (n M D : Nat) (S : List Nat) : Prop :=
  ∀ p q, p < n → q < n → (∀ t ∈ S, cell D (rt D (spike n M p) t) = cell D (rt D (spike n M q) t)) → p = q
theorem spike_orbit_criterion (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) : SpikeIdentifies n M D S ↔ AtMostOneMissed n S := by
  constructor
  · intro hs p q hp hq hpc hqc
    apply hs p q hp hq
    intro t ht
    rw [spike_cell n M D p t hn3 hodd hM hD hp (hS t ht), spike_cell n M D q t hn3 hodd hM hD hq (hS t ht)]
    have a1 : ¬ t = p := fun h => hpc ⟨t, ht, Or.inl h.symm⟩
    have a2 : ¬ (t + 1) % n = p := fun h => hpc ⟨t, ht, Or.inr h.symm⟩
    have a3 : ¬ t = q := fun h => hqc ⟨t, ht, Or.inl h.symm⟩
    have a4 : ¬ (t + 1) % n = q := fun h => hqc ⟨t, ht, Or.inr h.symm⟩
    simp [a1, a2, a3, a4]
  · intro hc p q hp hq hagree
    apply Classical.byContradiction; intro hne
    have unc : ∀ x y, x < n → y < n → x ≠ y → (∀ t ∈ S, cell D (rt D (spike n M x) t) = cell D (rt D (spike n M y) t)) →
        ¬ Covered n S x := by
      rintro x y hx hy hxy hag ⟨t, ht, hcov⟩
      have := hag t ht
      rw [spike_cell n M D x t hn3 hodd hM hD hx (hS t ht), spike_cell n M D y t hn3 hodd hM hD hy (hS t ht)] at this
      rcases hcov with h | h <;> (split at this <;> split at this <;> split at this <;> split at this <;> omega)
    exact hne (hc p q hp hq (unc p q hp hq hne hagree) (unc q p hq hp (Ne.symm hne) (fun t ht => (hagree t ht).symm)))
/-- The spike rows are the orbit of j0 = (D + 1)/2 under multiplication by 9 modulo D. -/
theorem spike_orbit (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (p : Nat) (hp : p < n) : spike n M (n - 1) = (D + 1) / 2 ∧ ∃ k, k < n ∧ spike n M p = 9 ^ k * ((D + 1) / 2) % D := by
  obtain ⟨_, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hn' : 3 ^ n = 2 * D + 1 := by omega
  have j0 : spike n M (n - 1) = (D + 1) / 2 := by
    have := (spike_bounds n M D (n - 1) hn3 hodd hM hD (by omega)).1
    rw [show n - 1 - (n - 1) = 0 by omega] at this; simp at this; omega
  refine ⟨j0, ?_⟩
  -- spike p is the orbit element at step e = n - 1 - p
  have step : spike n M p = rt D (spike n M (n - 1)) (n - 1 - p) := by
    have s := spike_seq n M D (n - 1) hn3 hodd hM hD (by omega) (n - 1 - p)
    have f := (code_facts M (rt D (spike n M (n - 1)) (n - 1 - p)) (by omega)).1
    rw [s.1, s.2.1, show n - 1 - (n - 1) + (n - 1 - p) = n - 1 - p by omega, Nat.mod_eq_of_lt (show n - 1 - p < n by omega)] at f
    have := (spike_bounds n M D p hn3 hodd hM hD hp).1
    omega
  let e := n - 1 - p
  let k := if e % 2 = 0 then e / 2 else (e + n) / 2
  have hk : k < n := by simp only [k]; split <;> omega
  have h2k : rt D (spike n M (n - 1)) (2 * k) = rt D (spike n M (n - 1)) e := by
    simp only [k]; split
    · rw [show 2 * (e / 2) = e by omega]
    · rw [show 2 * ((e + n) / 2) = e + n by omega, rt_period n D _ e hn' (by omega)]
  refine ⟨k, hk, ?_⟩
  rw [step, ← h2k, rt_pow, j0, Nat.pow_mul]
/-- At most one missed position is the count |S ∪ (S + 1)| ≥ n - 1. -/
theorem missed_count (n : Nat) (S : List Nat) :
    AtMostOneMissed n S ↔ n - 1 ≤ ((List.range n).filter (fun q => @decide (Covered n S q) (Classical.propDecidable _))).length := by
  let c := fun q => @decide (Covered n S q) (Classical.propDecidable _)
  have hsplit := filter_compl_len c (List.range n)
  rw [List.length_range] at hsplit
  have hnd : ((List.range n).filter (fun q => !c q)).Nodup := (List.filter_sublist _).nodup (List.nodup_range n)
  have memm : ∀ q, q ∈ (List.range n).filter (fun q => !c q) ↔ q < n ∧ ¬ Covered n S q := fun q => by
    simp [c, List.mem_filter, List.mem_range]
  show _ ↔ n - 1 ≤ ((List.range n).filter c).length
  constructor
  · intro h
    have : ((List.range n).filter (fun q => !c q)).length ≤ 1 := by
      generalize hl : (List.range n).filter (fun q => !c q) = l at hnd memm
      match l, hnd, memm with
      | [], _, _ => simp
      | [_], _, _ => simp
      | a :: b :: _, hn, hm =>
        have ha := (hm a).mp (by simp); have hb := (hm b).mp (by simp)
        have := h a b ha.1 hb.1 ha.2 hb.2
        subst this
        exact absurd (List.mem_cons_self a _) (List.nodup_cons.mp hn).1
    omega
  · intro h p q hp hq hpc hqc
    have hle : ((List.range n).filter (fun q => !c q)).length ≤ 1 := by omega
    have mp := (memm p).mpr ⟨hp, hpc⟩; have mq := (memm q).mpr ⟨hq, hqc⟩
    generalize (List.range n).filter (fun q => !c q) = l at mp mq hle
    match l, mp, mq, hle with
    | [_], mp, mq, _ => rw [List.mem_singleton] at mp mq; rw [mp, mq]
    | a :: b :: _, _, _, hle => simp at hle
/-- n = 33, M = 3^33 - 1, D = M/2 = 2,779,530,283,277,761: the tests 0, 2, ..., 30 identify every row. -/
theorem thirty_three : 3 ^ 33 = 5559060566555522 + 1 ∧ 5559060566555522 = 2 * 2779530283277761 ∧
    GridIdentifies 2779530283277761 [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30] := by
  refine ⟨by decide, by decide, ?_⟩
  apply identifies_of_cover 33 5559060566555522 _ (by decide) (by decide) (by decide) (by decide)
  · intro t ht; simp at ht; omega
  · intro p q hp hq hpc hqc
    have key : ∀ x, x < 33 → ¬ Covered 33 [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30] x → x = 32 := by
      intro x hx hxc
      apply Classical.byContradiction; intro hne
      apply hxc
      by_cases ev : x % 2 = 0
      · exact ⟨x, by simp; omega, Or.inl rfl⟩
      · exact ⟨x - 1, by simp; omega, Or.inr (by rw [Nat.mod_eq_of_lt (by omega)]; omega)⟩
    rw [key p hp hpc, key q hq hqc]
/-- Control: fifteen tests 0, 2, ..., 28 miss positions 30, 31 and 32, so two rows collide. -/
theorem fifteen_fail : ¬ GridIdentifies 2779530283277761 [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28] := by
  intro h
  have := (single_orbit 33 5559060566555522 _ (by decide) (by decide) (by decide) (by decide) _
    (fun t ht => by simp at ht; omega)).mp h 30 31 (by decide) (by decide)
  apply absurd (this ?_ ?_) (by decide)
  · rintro ⟨t, ht, h | h⟩ <;> simp at ht <;> omega
  · rintro ⟨t, ht, h | h⟩ <;> simp at ht <;> omega
end SingleOrbit

/-! ## 38. The width-w panel cost J_w (`encode`), with the dictionary's Build recursion
    (1-obl-language/.../fundamental-9d56c052/DICTIONARY.md, section 3.4). `other` is free; each `change` a ∧ b costs 1. -/
section PanelCost
open Classical
/-- An affine combination of wires: a constant plus the sum of the listed wires. -/
def affv {X : Type} (c : Bool) (U : List (X → Bool)) (x : X) : Bool := xor c (xs U (fun v => v x))
def Aff {X : Type} (V : List (X → Bool)) (t : X → Bool) : Prop := ∃ c U, (∀ v ∈ U, v ∈ V) ∧ ∀ x, t x = affv c U x
/-- Build(0, V, T) iff T ⊆ Aff(V); Build(k + 1, V, T) iff some a, b ∈ Aff(V) give Build(k, V ∪ {a ∧ b}, T). -/
def Build {X : Type} : Nat → List (X → Bool) → List (X → Bool) → Prop
  | 0, V, T => ∀ t ∈ T, Aff V t
  | k + 1, V, T => ∃ a b, Aff V a ∧ Aff V b ∧ Build k (V ++ [fun x => a x && b x]) T
/-- Covers(Q, f): equal panel readings force equal answers; the decoder is free. -/
def PCovers {X : Type} (Q : List (X → Bool)) (f : X → Bool) : Prop :=
  ∀ x y, Q.map (fun q => q x) = Q.map (fun q => q y) → f x = f y
theorem xs_map {U W : Type} (h : U → W) (f : W → Bool) : ∀ L : List U, xs (L.map h) f = xs L (fun u => f (h u))
  | [] => rfl
  | a :: L => by show xor (f (h a)) (xs (L.map h) f) = xor (f (h a)) (xs L _); rw [xs_map h f L]
theorem xs_append {U : Type} (f : U → Bool) : ∀ A B : List U, xs (A ++ B) f = xor (xs A f) (xs B f)
  | [], B => by simp [xs]
  | a :: A, B => by
    show xor (f a) (xs (A ++ B) f) = xor (xor (f a) (xs A f)) (xs B f)
    rw [xs_append f A B, Bool.xor_assoc]
theorem aff_comp {X Y : Type} (φ : Y → X) (V : List (X → Bool)) (t : X → Bool) (h : Aff V t) :
    Aff (V.map (fun v => fun y => v (φ y))) (fun y => t (φ y)) := by
  obtain ⟨c, U, hU, ht⟩ := h
  refine ⟨c, U.map (fun v => fun y => v (φ y)), fun v hv => ?_, fun y => ?_⟩
  · obtain ⟨v', hv', rfl⟩ := List.mem_map.mp hv; exact List.mem_map.mpr ⟨v', hU v' hv', rfl⟩
  · show t (φ y) = _; rw [ht]; unfold affv; rw [xs_map]
theorem build_comp {X Y : Type} (φ : Y → X) : ∀ k (V T : List (X → Bool)), Build k V T →
    Build k (V.map (fun v => fun y => v (φ y))) (T.map (fun t => fun y => t (φ y)))
  | 0, V, T, h => fun t ht => by
    obtain ⟨t', ht', rfl⟩ := List.mem_map.mp ht; exact aff_comp φ V t' (h t' ht')
  | k + 1, V, T, ⟨a, b, ha, hb, h⟩ => by
    refine ⟨fun y => a (φ y), fun y => b (φ y), aff_comp φ V a ha, aff_comp φ V b hb, ?_⟩
    have := build_comp φ k _ T h
    rwa [List.map_append] at this
/-- On the cube of the coordinates l, t is affine: a constant plus a parity of coordinates. -/
def IsAffOn {I : Type} [DecidableEq I] (l : List I) (t : (I → Bool) → Bool) : Prop :=
  ∃ (c : Bool) (α : I → Bool), ∀ u ∈ allAssign l, t u = xor c (xs l (fun j => α j && u j))
theorem isaff_const {I : Type} [DecidableEq I] (l : List I) (c : Bool) : IsAffOn l (fun _ => c) :=
  ⟨c, fun _ => false, fun u _ => by
    show c = xor c (xs l (fun j => false && u j)); rw [xs_zero (fun j => false && u j) l (fun _ _ => rfl)]; simp⟩
theorem isaff_xor {I : Type} [DecidableEq I] (l : List I) (t1 t2 : (I → Bool) → Bool) (h1 : IsAffOn l t1)
    (h2 : IsAffOn l t2) : IsAffOn l (fun u => xor (t1 u) (t2 u)) := by
  obtain ⟨c1, α1, e1⟩ := h1; obtain ⟨c2, α2, e2⟩ := h2
  refine ⟨xor c1 c2, fun j => xor (α1 j) (α2 j), fun u hu => ?_⟩
  show xor (t1 u) (t2 u) = xor (xor c1 c2) (xs l (fun j => xor (α1 j) (α2 j) && u j))
  rw [e1 u hu, e2 u hu]
  have : xs l (fun j => xor (α1 j) (α2 j) && u j) = xor (xs l (fun j => α1 j && u j)) (xs l (fun j => α2 j && u j)) := by
    rw [← xs_xor]; apply xs_congr; intro j; cases α1 j <;> cases α2 j <;> cases u j <;> rfl
  rw [this]; cases c1 <;> cases c2 <;> cases xs l (fun j => α1 j && u j) <;> cases xs l (fun j => α2 j && u j) <;> rfl
theorem isaff_of_aff {I : Type} [DecidableEq I] (l : List I) (V : List ((I → Bool) → Bool))
    (hV : ∀ v ∈ V, IsAffOn l v) (t : (I → Bool) → Bool) (ht : Aff V t) : IsAffOn l t := by
  obtain ⟨c, U, hU, e⟩ := ht
  have key : ∀ U : List ((I → Bool) → Bool), (∀ v ∈ U, v ∈ V) → ∀ c, IsAffOn l (fun u => affv c U u) := by
    intro U; induction U with
    | nil => intro _ c; exact ⟨c, fun _ => false, fun u _ => by
        show xor c (xs [] (fun (v : (I → Bool) → Bool) => v u)) = xor c (xs l (fun j => false && u j))
        rw [xs_zero (fun j => false && u j) l (fun _ _ => rfl)]; rfl⟩
    | cons v U ih =>
      intro hU c
      have h1 := ih (fun w hw => hU w (List.mem_cons_of_mem v hw)) c
      have h2 := hV v (hU v (List.mem_cons_self v U))
      obtain ⟨c3, α3, e3⟩ := isaff_xor l _ _ h1 h2
      refine ⟨c3, α3, fun u hu => ?_⟩
      rw [← e3 u hu]
      show xor c (xor (v u) (xs U (fun w => w u))) = xor (xor c (xs U (fun w => w u))) (v u)
      cases c <;> cases v u <;> cases xs U (fun w => w u) <;> rfl
  obtain ⟨c', α', e'⟩ := key U hU c
  exact ⟨c', α', fun u hu => by rw [e u]; exact e' u hu⟩
/-- Involution counting: a σ that is an involution on a nodup list and swaps p with q equalizes their counts. -/
theorem filter_invol {Y : Type} (L : List Y) (hnd : L.Nodup) (σ : Y → Y) (hσ : ∀ y ∈ L, σ y ∈ L)
    (hinv : ∀ y ∈ L, σ (σ y) = y) (p q : Y → Bool) (hpq : ∀ y ∈ L, p y = true → q (σ y) = true)
    (hqp : ∀ y ∈ L, q y = true → p (σ y) = true) : (L.filter p).length = (L.filter q).length := by
  have inj : ∀ (r : Y → Bool), ∀ y ∈ L.filter r, ∀ y' ∈ L.filter r, σ y = σ y' → y = y' := fun r y hy y' hy' e => by
    rw [← hinv y (List.mem_filter.mp hy).1, ← hinv y' (List.mem_filter.mp hy').1, e]
  apply Nat.le_antisymm
  · have := nodup_length_le ((L.filter p).map σ) (L.filter q) (nodup_map_on σ _ (inj p) ((List.filter_sublist _).nodup hnd))
      (fun z hz => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
        obtain ⟨hyL, hyp⟩ := List.mem_filter.mp hy
        exact List.mem_filter.mpr ⟨hσ y hyL, hpq y hyL hyp⟩)
    rwa [List.length_map] at this
  · have := nodup_length_le ((L.filter q).map σ) (L.filter p) (nodup_map_on σ _ (inj q) ((List.filter_sublist _).nodup hnd))
      (fun z hz => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
        obtain ⟨hyL, hyq⟩ := List.mem_filter.mp hy
        exact List.mem_filter.mpr ⟨hσ y hyL, hqp y hyL hyq⟩)
    rwa [List.length_map] at this
/-- A parity sum is unchanged by an involution of the list. -/
theorem xs_invol {Y : Type} (L : List Y) (hnd : L.Nodup) (σ : Y → Y) (hσ : ∀ y ∈ L, σ y ∈ L)
    (hinv : ∀ y ∈ L, σ (σ y) = y) (G : Y → Bool) : xs L (fun y => G (σ y)) = xs L G := by
  rw [xs_count, xs_count, filter_invol L hnd σ hσ hinv (fun y => G (σ y)) G (fun y _ h => h)
    (fun y hy h => by show G (σ (σ y)) = true; rw [hinv y hy]; exact h)]
/-- A parity sum vanishes when a fixed-point-free involution keeps G and flips a side bit s. -/
theorem xs_pair_zero {Y : Type} (L : List Y) (hnd : L.Nodup) (σ : Y → Y) (hσ : ∀ y ∈ L, σ y ∈ L)
    (hinv : ∀ y ∈ L, σ (σ y) = y) (G s : Y → Bool) (hG : ∀ y ∈ L, G (σ y) = G y) (hs : ∀ y ∈ L, s (σ y) = !s y) :
    xs L G = false := by
  have e := filter_invol L hnd σ hσ hinv (fun y => G y && s y) (fun y => G y && !s y)
    (fun y hy h => by simp only [Bool.and_eq_true] at h ⊢; rw [hG y hy, hs y hy]; simp [h.1, h.2])
    (fun y hy h => by simp only [Bool.and_eq_true, Bool.not_eq_true'] at h ⊢; rw [hG y hy, hs y hy]; simp [h.1, h.2])
  have sp := filter_compl_len s (L.filter G)
  rw [List.filter_filter, List.filter_filter] at sp
  have e1 : (L.filter (fun y => s y && G y)) = L.filter (fun y => G y && s y) := by
    congr 1; funext y; exact Bool.and_comm _ _
  have e2 : (L.filter (fun y => !s y && G y)) = L.filter (fun y => G y && !s y) := by
    congr 1; funext y; exact Bool.and_comm _ _
  rw [e1, e2] at sp
  rw [xs_count]; simp; omega
/-- Parity sums over two nodup lists with the same members agree. -/
theorem xs_same_members {Y : Type} (L1 L2 : List Y) (h1 : L1.Nodup) (h2 : L2.Nodup) (hm : ∀ y, y ∈ L1 ↔ y ∈ L2)
    (G : Y → Bool) : xs L1 G = xs L2 G := by
  rw [xs_count, xs_count]
  have : (L1.filter G).length = (L2.filter G).length := Nat.le_antisymm
    (nodup_length_le _ _ ((List.filter_sublist _).nodup h1) (fun y hy => by
      obtain ⟨a, b⟩ := List.mem_filter.mp hy; exact List.mem_filter.mpr ⟨(hm y).mp a, b⟩))
    (nodup_length_le _ _ ((List.filter_sublist _).nodup h2) (fun y hy => by
      obtain ⟨a, b⟩ := List.mem_filter.mp hy; exact List.mem_filter.mpr ⟨(hm y).mpr a, b⟩))
  rw [this]
end PanelCost
section PanelCost2
open Classical
variable {I : Type} [DecidableEq I]
/-- Splitting off one coordinate of a parity sum. -/
theorem xs_split_at (l : List I) (hnd : l.Nodup) (i : I) (hi : i ∈ l) (F : I → Bool) :
    xs l F = xor (F i) (xs (l.filter (fun j => decide (j ≠ i))) F) := by
  have e : xs l F = xor (xs l (fun j => decide (j = i) && F j)) (xs l (fun j => decide (j ≠ i) && F j)) := by
    rw [← xs_xor]; apply xs_congr; intro j; by_cases h : j = i <;> simp [h]
  rw [e, show xs l (fun j => decide (j = i) && F j) = F i from dot_indicator l hnd i hi F, xs_filter]
theorem mem_allAssign_iff (l : List I) (u : I → Bool) : u ∈ allAssign l ↔ ∀ z, z ∉ l → u z = false :=
  ⟨fun h z hz => allAssign_off l u h z hz, fun h => allAssign_mem_of l u h⟩
theorem filter_ne_length (l : List I) (hnd : l.Nodup) (i : I) (hi : i ∈ l) :
    (l.filter (fun j => decide (j ≠ i))).length + 1 = l.length := by
  have h := filter_compl_len (fun j => decide (j ≠ i)) l
  have h1 : (l.filter (fun j => !decide (j ≠ i))).length = 1 := by
    apply Nat.le_antisymm
    · exact nodup_length_le _ [i] ((List.filter_sublist _).nodup hnd) (fun z hz => by
        have := (List.mem_filter.mp hz).2; simp at this; simp [this])
    · exact nodup_length_le [i] _ (nodup_single i) (fun z hz => by
        rw [List.mem_singleton] at hz; subst hz; exact List.mem_filter.mpr ⟨hi, by simp⟩)
  omega
/-- Substituting an affine function of the other coordinates for coordinate i keeps a wire affine. -/
theorem subst_aff (l : List I) (hnd : l.Nodup) (i : I) (hi : i ∈ l) (v h : (I → Bool) → Bool)
    (hv : IsAffOn l v) (hh : IsAffOn (l.filter (fun j => decide (j ≠ i))) h) :
    IsAffOn (l.filter (fun j => decide (j ≠ i))) (fun u => v (jupd u i (h u))) := by
  obtain ⟨cv, αv, ev⟩ := hv
  obtain ⟨ch, αh, eh⟩ := hh
  let l' := l.filter (fun j => decide (j ≠ i))
  refine ⟨xor cv (αv i && ch), fun j => xor (αv j) (αv i && αh j), fun u hu => ?_⟩
  have hz : jupd u i (h u) ∈ allAssign l := by
    rw [mem_allAssign_iff] at hu ⊢
    intro z hz
    have hzi : z ≠ i := fun e => hz (e ▸ hi)
    simp only [jupd, hzi, if_false]
    exact hu z (fun hm => hz (List.mem_filter.mp hm).1)
  show v (jupd u i (h u)) = _
  rw [ev _ hz, xs_split_at l hnd i hi]
  have e1 : jupd u i (h u) i = h u := by simp [jupd]
  have e2 : xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && jupd u i (h u) j) =
      xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && u j) := by
    apply xs_congr_mem; intro j hj
    have : j ≠ i := by have := (List.mem_filter.mp hj).2; simpa using this
    simp only [jupd, this, if_false]
  rw [e1, e2, eh u hu]
  have e3 : xs (l.filter (fun j => decide (j ≠ i))) (fun j => xor (αv j) (αv i && αh j) && u j) =
      xor (xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && u j))
        (αv i && xs (l.filter (fun j => decide (j ≠ i))) (fun j => αh j && u j)) := by
    rw [← xs_and_const, ← xs_xor]; apply xs_congr; intro j
    cases αv j <;> cases αv i <;> cases αh j <;> cases u j <;> rfl
  show _ = xor (xor cv (αv i && ch)) (xs (l.filter (fun j => decide (j ≠ i))) (fun j => xor (αv j) (αv i && αh j) && u j))
  rw [e3]
  generalize xs (l.filter (fun j => decide (j ≠ i))) (fun j => αh j && u j) = A
  generalize xs (l.filter (fun j => decide (j ≠ i))) (fun j => αv j && u j) = B
  cases cv <;> cases αv i <;> cases ch <;> cases A <;> cases B <;> rfl
/-- All Bool lists of length w. -/
def allBL : Nat → List (List Bool)
  | 0 => [[]]
  | w + 1 => (allBL w).map (fun z => false :: z) ++ (allBL w).map (fun z => true :: z)
theorem allBL_len : ∀ w, (allBL w).length = 2 ^ w
  | 0 => rfl
  | w + 1 => by simp only [allBL, List.length_append, List.length_map, allBL_len w, Nat.pow_succ]; omega
theorem mem_allBL : ∀ (z : List Bool), z ∈ allBL z.length
  | [] => List.mem_singleton_self _
  | b :: z => by
    cases b
    · exact List.mem_append_left _ (List.mem_map.mpr ⟨z, mem_allBL z, rfl⟩)
    · exact List.mem_append_right _ (List.mem_map.mpr ⟨z, mem_allBL z, rfl⟩)
/-- Pigeonhole: fewer readings than coordinates repeat on two different cube points. -/
theorem cube_collision (l : List I) (hnd : l.Nodup) (T : List ((I → Bool) → Bool)) (hT : T.length < l.length) :
    ∃ u ∈ allAssign l, ∃ u' ∈ allAssign l, u ≠ u' ∧ T.map (fun t => t u) = T.map (fun t => t u') := by
  apply Classical.byContradiction; intro hno
  have inj : ∀ u ∈ allAssign l, ∀ u' ∈ allAssign l, T.map (fun t => t u) = T.map (fun t => t u') → u = u' :=
    fun u hu u' hu' e => Classical.byContradiction fun hne => hno ⟨u, hu, u', hu', hne, e⟩
  have hle := nodup_length_le _ (allBL T.length) (nodup_map_on (fun u => T.map (fun t => t u)) _ inj (allAssign_nodup l hnd))
    (fun z hz => by obtain ⟨u, _, rfl⟩ := List.mem_map.mp hz; have := mem_allBL (T.map (fun t => t u)); rwa [List.length_map] at this)
  rw [List.length_map, allAssign_len, allBL_len] at hle
  have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hle
  omega
/-- With no products, w affine readings on a cube of more than w dimensions sum to zero under any decoder. -/
theorem cube_even_zero (l : List I) (hnd : l.Nodup) (T : List ((I → Bool) → Bool)) (hT : ∀ t ∈ T, IsAffOn l t)
    (hlen : T.length < l.length) (g : List Bool → Bool) :
    xs (allAssign l) (fun u => g (T.map (fun t => t u))) = false := by
  obtain ⟨u, hu, u', hu', hne, he⟩ := cube_collision l hnd T hlen
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ u' i := Classical.byContradiction fun h => hne (funext fun i =>
    Classical.byContradiction fun h' => h ⟨i, h'⟩)
  let δ := fun z => xor (u z) (u' z)
  let σ := fun (v : I → Bool) => fun z => xor (v z) (δ z)
  have hσ : ∀ v ∈ allAssign l, σ v ∈ allAssign l := fun v hv => by
    rw [mem_allAssign_iff] at hv hu hu' ⊢
    intro z hz; simp only [σ, δ, hv z hz, hu z hz, hu' z hz]; rfl
  have hinv : ∀ v ∈ allAssign l, σ (σ v) = v := fun v _ => funext fun z => by
    simp only [σ]; cases v z <;> cases δ z <;> rfl
  have keep : ∀ v ∈ allAssign l, T.map (fun t => t (σ v)) = T.map (fun t => t v) := by
    intro v hv
    apply List.map_congr_left; intro t ht
    obtain ⟨c, α, e⟩ := hT t ht
    have tu := e u hu; have tu' := e u' hu'
    have same : t u = t u' := (List.map_inj_left.mp he) t ht
    rw [e _ (hσ v hv), e v hv]
    have : xs l (fun j => α j && σ v j) = xor (xs l (fun j => α j && v j)) (xor (xs l (fun j => α j && u j)) (xs l (fun j => α j && u' j))) := by
      rw [← xs_xor, ← xs_xor]; apply xs_congr; intro j; simp only [σ, δ]
      cases α j <;> cases v j <;> cases u j <;> cases u' j <;> rfl
    rw [this]
    rw [tu, tu'] at same
    revert same
    generalize xs l (fun j => α j && u j) = A
    generalize xs l (fun j => α j && u' j) = B
    generalize xs l (fun j => α j && v j) = C
    cases c <;> cases A <;> cases B <;> cases C <;> decide
  apply xs_pair_zero (allAssign l) (allAssign_nodup l hnd) σ hσ hinv _ (fun v => v i)
  · intro v hv; show g (T.map (fun t => t (σ v))) = g (T.map (fun t => t v)); rw [keep v hv]
  · intro v _; show xor (v i) (xor (u i) (u' i)) = !v i
    cases hui : u i <;> cases hu'i : u' i <;> simp_all
end PanelCost2
section PanelCost3
open Classical
variable {I : Type} [DecidableEq I]
theorem isaff_congr (l : List I) (t1 t2 : (I → Bool) → Bool) (h : ∀ u ∈ allAssign l, t1 u = t2 u)
    (h1 : IsAffOn l t1) : IsAffOn l t2 := by
  obtain ⟨c, α, e⟩ := h1; exact ⟨c, α, fun u hu => by rw [← h u hu, e u hu]⟩
theorem jupd_mem (l : List I) (i : I) (hi : i ∈ l) (u : I → Bool) (b : Bool)
    (hu : ∀ z, z ∉ l → z ≠ i → u z = false) : jupd u i b ∈ allAssign l := by
  rw [mem_allAssign_iff]; intro z hz
  have hzi : z ≠ i := fun e => hz (e ▸ hi)
  simp only [jupd, hzi, if_false]; exact hu z hz hzi
/-- The Odd Cube Lemma: on a cube of d coordinates, wires built from affine inputs with k paid products and read by
    w outputs, k + w < d, give an even sum under every decoder. -/
theorem cube_even : ∀ (k : Nat) (l : List I) (V T : List ((I → Bool) → Bool)), l.Nodup → (∀ v ∈ V, IsAffOn l v) →
    Build k V T → T.length + k < l.length → ∀ g : List Bool → Bool,
    xs (allAssign l) (fun u => g (T.map (fun t => t u))) = false
  | 0, l, V, T, hnd, hV, hB, hlen, g =>
    cube_even_zero l hnd T (fun t ht => isaff_of_aff l V hV t (hB t ht)) (by omega) g
  | k + 1, l, V, T, hnd, hV, ⟨a, b, ha, hb, hB⟩, hlen, g => by
    have hbf := isaff_of_aff l V hV b hb
    obtain ⟨c, α, ea⟩ := isaff_of_aff l V hV a ha
    by_cases hα : ∃ i ∈ l, α i = true
    · obtain ⟨i, hi, hαi⟩ := hα
      have hl' := filter_ne_length l hnd i hi
      have hnd' : (l.filter (fun j => decide (j ≠ i))).Nodup := (List.filter_sublist _).nodup hnd
      let τ := fun (u : I → Bool) => jupd u i (a u)
      have offl : ∀ u ∈ allAssign l, ∀ z, z ∉ l → z ≠ i → u z = false := fun u hu z hz _ =>
        (mem_allAssign_iff l u).mp hu z hz
      have hτ : ∀ u ∈ allAssign l, τ u ∈ allAssign l := fun u hu => jupd_mem l i hi u _ (offl u hu)
      have ha_tau : ∀ u ∈ allAssign l, a (τ u) = u i := by
        intro u hu
        have s1 := ea u hu
        rw [ea _ (hτ u hu), xs_split_at l hnd i hi]
        rw [xs_split_at l hnd i hi] at s1
        have e2 : xs (l.filter (fun j => decide (j ≠ i))) (fun j => α j && τ u j) =
            xs (l.filter (fun j => decide (j ≠ i))) (fun j => α j && u j) := by
          apply xs_congr_mem; intro j hj
          have : j ≠ i := by have := (List.mem_filter.mp hj).2; simpa using this
          simp only [τ, jupd, this, if_false]
        have e1 : τ u i = a u := by simp [τ, jupd]
        rw [e2, e1, hαi, s1, hαi]
        generalize xs (l.filter (fun j => decide (j ≠ i))) (fun j => α j && u j) = S
        cases c <;> cases u i <;> cases S <;> rfl
      have hinv : ∀ u ∈ allAssign l, τ (τ u) = u := by
        intro u hu
        have := ha_tau u hu
        funext z
        show jupd (τ u) i (a (τ u)) z = u z
        rw [this]
        by_cases hz : z = i
        · subst hz; simp [jupd]
        · simp only [jupd, hz, if_false, τ]
      rw [← xs_invol (allAssign l) (allAssign_nodup l hnd) τ hτ hinv]
      have hmem : ∀ u, u ∈ allAssign l ↔ u ∈ allAssign (i :: l.filter (fun j => decide (j ≠ i))) := by
        intro u; rw [mem_allAssign_iff, mem_allAssign_iff]
        constructor
        · intro h z hz; apply h z; intro hzl
          by_cases e : z = i
          · exact hz (e ▸ List.mem_cons_self i _)
          · exact hz (List.mem_cons_of_mem i (List.mem_filter.mpr ⟨hzl, by simpa using e⟩))
        · intro h z hz; apply h z; intro hzl
          rcases List.mem_cons.mp hzl with e | e
          · exact hz (e ▸ hi)
          · exact hz (List.mem_filter.mp e).1
      have hnd2 : (i :: l.filter (fun j => decide (j ≠ i))).Nodup :=
        List.nodup_cons.mpr ⟨fun h => by have := (List.mem_filter.mp h).2; simp at this, hnd'⟩
      rw [xs_same_members (allAssign l) _ (allAssign_nodup l hnd) (allAssign_nodup _ hnd2) hmem]
      show xs ((allAssign (l.filter (fun j => decide (j ≠ i)))).map (fun a' => jupd a' i false) ++
        (allAssign (l.filter (fun j => decide (j ≠ i)))).map (fun a' => jupd a' i true)) _ = false
      rw [xs_append, xs_map, xs_map]
      have half : ∀ bb : Bool, xs (allAssign (l.filter (fun j => decide (j ≠ i))))
          (fun u' => g (T.map (fun t => t (τ (jupd u' i bb))))) = false := by
        intro bb
        let l' := l.filter (fun j => decide (j ≠ i))
        have hl2 : l'.length + 1 = l.length := hl'
        let ψ := fun (u' : I → Bool) => τ (jupd u' i bb)
        have cube' : ∀ u' ∈ allAssign l', jupd u' i bb ∈ allAssign l := fun u' hu' => jupd_mem l i hi u' bb
          (fun z hz hzi => (mem_allAssign_iff l' u').mp hu' z (fun hm => hz (List.mem_filter.mp hm).1))
        have hψ : ∀ u', ψ u' = jupd u' i (a (jupd u' i bb)) := fun u' => by
          funext z; simp only [ψ, τ, jupd]; split <;> rfl
        have hh : IsAffOn l' (fun u' => a (jupd u' i bb)) :=
          subst_aff l hnd i hi a (fun _ => bb) ⟨c, α, ea⟩ (isaff_const l' bb)
        have wire : ∀ v, IsAffOn l v → IsAffOn l' (fun u' => v (ψ u')) := fun v hv =>
          isaff_congr l' _ _ (fun u' _ => by rw [hψ u']) (subst_aff l hnd i hi v _ hv hh)
        have hV' : ∀ v ∈ (V ++ [fun x => a x && b x]).map (fun v => fun y => v (ψ y)), IsAffOn l' v := by
          intro v hv
          obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
          rcases List.mem_append.mp hw with hw | hw
          · exact wire w (hV w hw)
          · rw [List.mem_singleton] at hw; subst hw
            have e : ∀ u' ∈ allAssign l', (bb && b (ψ u')) = (a (ψ u') && b (ψ u')) := fun u' hu' => by
              rw [show a (ψ u') = bb from by
                show a (τ (jupd u' i bb)) = bb
                rw [ha_tau _ (cube' u' hu')]; simp [jupd]]
            apply isaff_congr l' _ _ e
            cases bb
            · exact isaff_congr l' (fun _ => false) _ (fun _ _ => rfl) (isaff_const l' false)
            · exact isaff_congr l' (fun u' => b (ψ u')) _ (fun _ _ => rfl) (wire b hbf)
        have := cube_even k l' _ _ hnd' hV' (build_comp ψ k _ T hB) (by rw [List.length_map]; omega) g
        rw [← this]; apply xs_congr; intro u'; simp only [List.map_map]; rfl
      rw [half false, half true]; rfl
    · have hconst : ∀ u ∈ allAssign l, a u = c := fun u hu => by
        rw [ea u hu, xs_zero (fun j => α j && u j) l (fun j hj => by
          have : α j ≠ true := fun h => hα ⟨j, hj, h⟩
          simp at this; simp [this])]; simp
      apply cube_even k l (V ++ [fun x => a x && b x]) T hnd _ hB (by omega) g
      intro v hv
      rcases List.mem_append.mp hv with hv | hv
      · exact hV v hv
      · rw [List.mem_singleton] at hv; subst hv
        cases c
        · exact isaff_congr l (fun _ => false) _ (fun u hu => by simp [hconst u hu]) (isaff_const l false)
        · exact isaff_congr l b _ (fun u hu => by simp [hconst u hu]) hbf
end PanelCost3
section PanelCost4
open Classical
/-- The Odd Cube Bound: if f has an odd sum on a cube on which the inputs read affinely, every panel that covers f
    satisfies d ≤ k + w (k paid products, w readings). -/
theorem odd_cube_bound {X I : Type} [DecidableEq I] (V Q : List (X → Bool)) (f : X → Bool) (φ : (I → Bool) → X)
    (l : List I) (hnd : l.Nodup) (hV : ∀ v ∈ V, IsAffOn l (fun u => v (φ u)))
    (hodd : xs (allAssign l) (fun u => f (φ u)) = true) (k : Nat) (hB : Build k V Q) (hc : PCovers Q f) :
    l.length ≤ k + Q.length := by
  apply Classical.byContradiction; intro hlt
  let g : List Bool → Bool := fun z => if h : ∃ x, Q.map (fun q => q x) = z then f h.choose else false
  have hg : ∀ x, f x = g (Q.map (fun q => q x)) := fun x => by
    have h : ∃ x', Q.map (fun q => q x') = Q.map (fun q => q x) := ⟨x, rfl⟩
    simp only [g, dif_pos h]
    exact hc x _ h.choose_spec.symm
  have hV' : ∀ v ∈ V.map (fun v => fun u => v (φ u)), IsAffOn l v := fun v hv => by
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv; exact hV w hw
  have z := cube_even k l _ _ hnd hV' (build_comp φ k V Q hB) (by rw [List.length_map]; omega) g
  have e : xs (allAssign l) (fun u => f (φ u)) =
      xs (allAssign l) (fun u => g (List.map (fun t => t u) (List.map (fun t y => t (φ y)) Q))) := by
    apply xs_congr; intro u; rw [hg (φ u), List.map_map]; rfl
  rw [e, z] at hodd; cases hodd
theorem aff_mono {X : Type} (V W : List (X → Bool)) (h : ∀ v ∈ V, v ∈ W) (t : X → Bool) (ht : Aff V t) : Aff W t := by
  obtain ⟨c, U, hU, e⟩ := ht; exact ⟨c, U, fun v hv => h v (hU v hv), e⟩
theorem build_mono {X : Type} : ∀ (k : Nat) (V W T : List (X → Bool)), (∀ v ∈ V, v ∈ W) → Build k V T → Build k W T
  | 0, V, W, T, h, hB => fun t ht => aff_mono V W h t (hB t ht)
  | k + 1, V, W, T, h, hB0 => by
    obtain ⟨a, b, ha, hb, hB⟩ := hB0
    exact ⟨a, b, aff_mono V W h a ha, aff_mono V W h b hb, build_mono k _ _ T (fun v hv => by
      rcases List.mem_append.mp hv with hv | hv
      · exact List.mem_append_left _ (h v hv)
      · exact List.mem_append_right _ hv) hB⟩
theorem aff_xor {X : Type} (V : List (X → Bool)) (t1 t2 : X → Bool) (h1 : Aff V t1) (h2 : Aff V t2) :
    Aff V (fun x => xor (t1 x) (t2 x)) := by
  obtain ⟨c1, U1, hU1, e1⟩ := h1; obtain ⟨c2, U2, hU2, e2⟩ := h2
  refine ⟨xor c1 c2, U1 ++ U2, fun v hv => ?_, fun x => ?_⟩
  · rcases List.mem_append.mp hv with hv | hv
    · exact hU1 v hv
    · exact hU2 v hv
  · show xor (t1 x) (t2 x) = xor (xor c1 c2) (xs (U1 ++ U2) (fun v => v x))
    rw [e1, e2, xs_append]; unfold affv
    cases c1 <;> cases c2 <;> cases xs U1 (fun v => v x) <;> cases xs U2 (fun v => v x) <;> rfl
theorem aff_trans {X : Type} (V T1 : List (X → Bool)) (h1 : ∀ t ∈ T1, Aff V t) (t : X → Bool) (ht : Aff (V ++ T1) t) :
    Aff V t := by
  obtain ⟨c, U, hU, e⟩ := ht
  have key : ∀ U : List (X → Bool), (∀ v ∈ U, v ∈ V ++ T1) → ∀ c, Aff V (fun x => affv c U x) := by
    intro U; induction U with
    | nil => intro _ c; exact ⟨c, [], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩
    | cons v U ih =>
      intro hU c
      have hv : Aff V v := by
        rcases List.mem_append.mp (hU v (List.mem_cons_self v U)) with h | h
        · exact ⟨false, [v], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact h,
            fun x => by show v x = xor false (xor (v x) false); cases v x <;> rfl⟩
        · exact h1 v h
      obtain ⟨c', U', hU', e'⟩ := aff_xor V _ _ (ih (fun w hw => hU w (List.mem_cons_of_mem v hw)) c) hv
      refine ⟨c', U', hU', fun x => ?_⟩
      rw [← e' x]
      show xor c (xor (v x) (xs U (fun w => w x))) = xor (xor c (xs U (fun w => w x))) (v x)
      cases c <;> cases v x <;> cases xs U (fun w => w x) <;> rfl
  obtain ⟨c', U', hU', e'⟩ := key U hU c
  exact ⟨c', U', hU', fun x => by rw [e x]; exact e' x⟩
/-- Retargeting: once T is built, anything affine in V ∪ T is built at the same cost. -/
theorem build_retarget {X : Type} : ∀ (k : Nat) (V T T' : List (X → Bool)), Build k V T →
    (∀ t ∈ T', Aff (V ++ T) t) → Build k V T'
  | 0, V, T, T', hB, h => fun t ht => aff_trans V T hB t (h t ht)
  | k + 1, V, T, T', hB0, h => by
    obtain ⟨a, b, ha, hb, hB⟩ := hB0
    exact ⟨a, b, ha, hb, build_retarget k _ T T' hB (fun t ht =>
      aff_mono _ _ (fun v hv => by
        rcases List.mem_append.mp hv with hv | hv
        · exact List.mem_append_left _ (List.mem_append_left _ hv)
        · exact List.mem_append_right _ hv) t (h t ht))⟩
theorem build_then {X : Type} : ∀ (k1 k2 : Nat) (V T1 T2 : List (X → Bool)), Build k1 V T1 →
    Build k2 (V ++ T1) T2 → Build (k1 + k2) V T2
  | 0, k2, V, T1, T2, h1, h2 => by
    rw [Nat.zero_add]
    -- every wire of T1 is affine in V, so the bank V already serves
    have key : ∀ (k : Nat) (W : List (X → Bool)), (∀ t ∈ T1, Aff W t) → Build k (W ++ T1) T2 → Build k W T2 := by
      intro k; induction k with
      | zero => exact fun W hW hb t ht => aff_trans W T1 hW t (hb t ht)
      | succ k ih =>
        intro W hW ⟨a, b, ha, hb, hB⟩
        refine ⟨a, b, aff_trans W T1 hW a ha, aff_trans W T1 hW b hb, ih _ (fun t ht => aff_mono W _
          (fun v hv => List.mem_append_left _ hv) t (hW t ht)) (build_mono k _ _ T2 (fun v hv => by
            rcases List.mem_append.mp hv with hv | hv
            · rcases List.mem_append.mp hv with hv | hv
              · exact List.mem_append_left _ (List.mem_append_left _ hv)
              · exact List.mem_append_right _ hv
            · exact List.mem_append_left _ (List.mem_append_right _ hv)) hB)⟩
    exact key k2 V h1 h2
  | k1 + 1, k2, V, T1, T2, h10, h2 => by
    obtain ⟨a, b, ha, hb, h1⟩ := h10
    rw [show k1 + 1 + k2 = (k1 + k2) + 1 by omega]
    exact ⟨a, b, ha, hb, build_then k1 k2 _ T1 T2 h1 (build_mono k2 _ _ T2 (fun v hv => by
      rcases List.mem_append.mp hv with hv | hv
      · exact List.mem_append_left _ (List.mem_append_left _ hv)
      · exact List.mem_append_right _ hv) h2)⟩
theorem build_join {X : Type} (k1 k2 : Nat) (V T1 T2 : List (X → Bool)) (h1 : Build k1 V T1) (h2 : Build k2 V T2) :
    Build (k1 + k2) V (T1 ++ T2) := by
  apply build_then k1 k2 V T1 _ h1
  apply build_retarget k2 _ T2 _ (build_mono k2 V _ T2 (fun v hv => List.mem_append_left _ hv) h2)
  intro t ht
  rcases List.mem_append.mp ht with ht | ht
  · exact ⟨false, [t], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_left _ (List.mem_append_right _ ht),
      fun x => by show t x = xor false (xor (t x) false); cases t x <;> rfl⟩
  · exact ⟨false, [t], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ ht,
      fun x => by show t x = xor false (xor (t x) false); cases t x <;> rfl⟩
theorem build_succ {X : Type} (k : Nat) (V T : List (X → Bool)) (h : Build k V T) : Build (k + 1) V T :=
  ⟨fun _ => false, fun _ => false, ⟨false, [], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩,
    ⟨false, [], fun _ h => absurd h (List.not_mem_nil _), fun _ => rfl⟩,
    build_mono k V _ T (fun _ hv => List.mem_append_left _ hv) h⟩
theorem build_le {X : Type} (k k' : Nat) (hk : k ≤ k') (V T : List (X → Bool)) (h : Build k V T) : Build k' V T := by
  induction hk with
  | refl => exact h
  | step _ ih => exact build_succ _ V T ih
/-- J_1 is the multiplicative complexity: one reading covering f costs exactly what computing f costs. -/
theorem panel_one {X : Type} (V : List (X → Bool)) (f : X → Bool) (k : Nat) :
    (∃ Q, Q.length ≤ 1 ∧ Build k V Q ∧ PCovers Q f) ↔ Build k V [f] := by
  constructor
  · rintro ⟨Q, hl, hB, hc⟩
    apply build_retarget k V Q [f] hB
    intro t ht; rw [List.mem_singleton] at ht; subst ht
    match Q, hl, hc with
    | [], _, hc =>
      refine ⟨if ex : ∃ _ : X, True then t ex.choose else false, [], fun _ h => absurd h (List.not_mem_nil _), fun x => ?_⟩
      have ex : ∃ _ : X, True := ⟨x, trivial⟩
      show t x = xor (if ex : ∃ _ : X, True then t ex.choose else false) false
      rw [dif_pos ex, hc x ex.choose rfl]; cases t ex.choose <;> rfl
    | [q], _, hc =>
      -- t is a function of q, and every function of one bit is affine in it
      have hq : ∀ x y, q x = q y → t x = t y := fun x y e => hc x y (by simp [e])
      let h : Bool → Bool := fun b => if ex : ∃ y, q y = b then t ex.choose else false
      have ht : ∀ x, t x = h (q x) := fun x => by
        have ex : ∃ y, q y = q x := ⟨x, rfl⟩
        simp only [h, dif_pos ex]; exact hq x _ ex.choose_spec.symm
      refine ⟨h false, if xor (h false) (h true) then [q] else [], fun w hw => ?_, fun x => ?_⟩
      · split at hw
        · rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ (List.mem_singleton_self _)
        · exact absurd hw (List.not_mem_nil _)
      · rw [ht x]
        cases hx : q x <;> cases h0 : h false <;> cases h1 : h true <;> simp [affv, xs, hx, h0, h1]
  · intro h; exact ⟨[f], Nat.le_refl 1, h, fun x y e => by simpa using e⟩
end PanelCost4
section PanelCost5
open Classical
/-- J_w(f) = J: some panel of width at most w built with J products covers f, and none with fewer. -/
def JwIs {X : Type} (V : List (X → Bool)) (w : Nat) (f : X → Bool) (J : Nat) : Prop :=
  (∃ Q, Q.length ≤ w ∧ Build J V Q ∧ PCovers Q f) ∧ ∀ k < J, ¬ ∃ Q, Q.length ≤ w ∧ Build k V Q ∧ PCovers Q f
/-- The threshold: every width-w panel with budget s fails exactly when s < J_w(f). -/
theorem panel_threshold {X : Type} (V : List (X → Bool)) (w : Nat) (f : X → Bool) (J : Nat) (hJ : JwIs V w f J)
    (s : Nat) : (¬ ∃ Q, Q.length ≤ w ∧ Build s V Q ∧ PCovers Q f) ↔ s < J := by
  constructor
  · intro h; apply Classical.byContradiction; intro hs
    obtain ⟨Q, hl, hB, hc⟩ := hJ.1
    exact h ⟨Q, hl, build_le J s (by omega) V Q hB, hc⟩
  · intro hs; exact hJ.2 s hs
/-- Subset incidence on 2D inputs: u_(2i) ≤ u_(2i+1) for every i < D. -/
def sinc (D : Nat) (u : Nat → Bool) : Bool := (List.range D).all (fun i => !u (2 * i) || u (2 * i + 1))
def cubeL : Nat → List Nat
  | 0 => []
  | D + 1 => (2 * D + 1) :: (2 * D) :: cubeL D
def rawV (D : Nat) : List ((Nat → Bool) → Bool) := (cubeL D).map (fun j => fun u => u j)
theorem cubeL_mem : ∀ D j, j ∈ cubeL D ↔ j < 2 * D
  | 0, j => by simp [cubeL]
  | D + 1, j => by simp only [cubeL, List.mem_cons, cubeL_mem D j]; omega
theorem cubeL_nodup : ∀ D, (cubeL D).Nodup
  | 0 => List.nodup_nil
  | D + 1 => by
    simp only [cubeL]
    refine List.nodup_cons.mpr ⟨?_, List.nodup_cons.mpr ⟨?_, cubeL_nodup D⟩⟩
    · rw [List.mem_cons, cubeL_mem]; omega
    · rw [cubeL_mem]; omega
theorem cubeL_len : ∀ D, (cubeL D).length = 2 * D
  | 0 => rfl
  | D + 1 => by simp only [cubeL, List.length_cons, cubeL_len D]; omega
theorem sinc_succ (D : Nat) (u : Nat → Bool) : sinc (D + 1) u = (sinc D u && (!u (2 * D) || u (2 * D + 1))) := by
  simp [sinc, List.range_succ, List.all_append]
theorem sinc_local : ∀ D (u u' : Nat → Bool), (∀ j, j < 2 * D → u j = u' j) → sinc D u = sinc D u'
  | 0, _, _, _ => rfl
  | D + 1, u, u', h => by
    rw [sinc_succ, sinc_succ, sinc_local D u u' (fun j hj => h j (by omega)), h (2 * D) (by omega), h (2 * D + 1) (by omega)]
theorem raw_aff (D : Nat) : ∀ v ∈ rawV D, IsAffOn (cubeL D) v := by
  intro v hv
  obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hv
  exact ⟨false, fun z => decide (z = j), fun u _ => by
    show u j = xor false (xs (cubeL D) (fun z => decide (z = j) && u z))
    rw [show xs (cubeL D) (fun z => decide (z = j) && u z) = u j from dot_indicator (cubeL D) (cubeL_nodup D) j hj u]
    cases u j <;> rfl⟩
/-- 3^D pairs (x, y) with x ⊆ y: an odd number, so the full cube sum is odd. -/
theorem sinc_odd : ∀ D, xs (allAssign (cubeL D)) (sinc D) = true
  | 0 => rfl
  | D + 1 => by
    have ih := sinc_odd D
    show xs ((allAssign ((2 * D) :: cubeL D)).map (fun a => jupd a (2 * D + 1) false) ++
      (allAssign ((2 * D) :: cubeL D)).map (fun a => jupd a (2 * D + 1) true)) (sinc (D + 1)) = true
    rw [xs_append, xs_map, xs_map]
    have quarter : ∀ a b : Bool, xs (allAssign (cubeL D)) (fun u => sinc (D + 1) (jupd (jupd u (2 * D) a) (2 * D + 1) b)) =
        ((!a || b) && xs (allAssign (cubeL D)) (sinc D)) := by
      intro a b
      rw [← xs_and_const]; apply xs_congr; intro u
      rw [sinc_succ, sinc_local D _ u (fun j hj => by simp only [jupd]; rw [if_neg (by omega), if_neg (by omega)])]
      simp only [jupd, if_pos rfl, if_neg (show 2 * D ≠ 2 * D + 1 by omega), if_true]
      cases sinc D u <;> cases a <;> cases b <;> rfl
    show xor (xs ((allAssign (cubeL D)).map (fun a => jupd a (2 * D) false) ++ (allAssign (cubeL D)).map (fun a => jupd a (2 * D) true)) _)
      (xs ((allAssign (cubeL D)).map (fun a => jupd a (2 * D) false) ++ (allAssign (cubeL D)).map (fun a => jupd a (2 * D) true)) _) = true
    rw [xs_append, xs_append, xs_map, xs_map, xs_map, xs_map, quarter, quarter, quarter, quarter, ih]
    rfl
/-- Lower bound: every panel covering subset incidence has 2D ≤ (paid products) + (width). -/
theorem sinc_lower (D k : Nat) (Q : List ((Nat → Bool) → Bool)) (hB : Build k (rawV D) Q) (hc : PCovers Q (sinc D)) :
    2 * D ≤ k + Q.length := by
  have := odd_cube_bound (rawV D) Q (sinc D) id (cubeL D) (cubeL_nodup D) (raw_aff D) (sinc_odd D) k hB hc
  rwa [cubeL_len] at this
theorem readings_split {X : Type} (A B : List (X → Bool)) (x y : X)
    (h : (A ++ B).map (fun q => q x) = (A ++ B).map (fun q => q y)) :
    A.map (fun q => q x) = A.map (fun q => q y) ∧ B.map (fun q => q x) = B.map (fun q => q y) := by
  rw [List.map_append, List.map_append] at h
  exact List.append_inj h (by simp)
theorem mem_aff {X : Type} (V : List (X → Bool)) (v : X → Bool) (h : v ∈ V) : Aff V v :=
  ⟨false, [v], fun w hw => by rw [List.mem_singleton] at hw; rw [hw]; exact h,
    fun x => by show v x = xor false (xor (v x) false); cases v x <;> rfl⟩
theorem raw_mono (D : Nat) : ∀ v ∈ rawV D, v ∈ rawV (D + 1) := by
  intro v hv; obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hv
  exact List.mem_map.mpr ⟨j, by rw [cubeL_mem] at hj ⊢; omega, rfl⟩
theorem raw_x (D : Nat) : (fun u : Nat → Bool => u (2 * D)) ∈ rawV (D + 1) :=
  List.mem_map.mpr ⟨2 * D, by rw [cubeL_mem]; omega, rfl⟩
theorem raw_y (D : Nat) : (fun u : Nat → Bool => u (2 * D + 1)) ∈ rawV (D + 1) :=
  List.mem_map.mpr ⟨2 * D + 1, by rw [cubeL_mem]; omega, rfl⟩
/-- One paid product gives the factor g_D = ¬x_D ∨ y_D = 1 ⊕ x_D ⊕ x_D y_D. -/
theorem build_factor (D : Nat) : Build 1 (rawV (D + 1)) [fun u => !u (2 * D) || u (2 * D + 1)] := by
  refine ⟨fun u => u (2 * D), fun u => u (2 * D + 1), mem_aff _ _ (raw_x D), mem_aff _ _ (raw_y D), ?_⟩
  intro t ht; rw [List.mem_singleton] at ht; subst ht
  refine ⟨true, [fun u => u (2 * D), fun u => u (2 * D) && u (2 * D + 1)], fun w hw => ?_, fun u => ?_⟩
  · rcases List.mem_cons.mp hw with h | h
    · rw [h]; exact List.mem_append_left _ (raw_x D)
    · rw [List.mem_singleton] at h; rw [h]; exact List.mem_append_right _ (List.mem_singleton_self _)
  · show (!u (2 * D) || u (2 * D + 1)) = xor true (xor (u (2 * D)) (xor (u (2 * D) && u (2 * D + 1)) false))
    cases u (2 * D) <;> cases u (2 * D + 1) <;> rfl
/-- The product chain: 2D + 1 products compute subset incidence on D + 1 pairs (multiplicative complexity bound). -/
theorem build_sinc : ∀ D, Build (2 * D + 1) (rawV (D + 1)) [sinc (D + 1)]
  | 0 => by
    apply build_retarget 1 _ _ _ (build_factor 0)
    intro t ht; rw [List.mem_singleton] at ht; subst ht
    refine ⟨false, [fun u => !u (2 * 0) || u (2 * 0 + 1)], fun w hw => ?_, fun u => ?_⟩
    · rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ (List.mem_singleton_self _)
    · show sinc 1 u = xor false (xor (!u (2 * 0) || u (2 * 0 + 1)) false)
      rw [sinc_succ]; simp [sinc]
  | D + 1 => by
    have h1 := build_mono _ _ _ _ (raw_mono (D + 1)) (build_sinc D)
    apply build_then (2 * D + 1) 2 _ _ _ h1
    -- m = x ∧ y, then sinc (D+1) ∧ (1 ⊕ x ⊕ m)
    let x := fun u : Nat → Bool => u (2 * (D + 1))
    let y := fun u : Nat → Bool => u (2 * (D + 1) + 1)
    let m := fun u : Nat → Bool => x u && y u
    let g := fun u : Nat → Bool => xor true (xor (x u) (xor (m u) false))
    refine ⟨x, y, mem_aff _ _ (List.mem_append_left _ (raw_x (D + 1))), mem_aff _ _ (List.mem_append_left _ (raw_y (D + 1))), ?_⟩
    refine ⟨sinc (D + 1), g, mem_aff _ _ (List.mem_append_left _ (List.mem_append_right _ (List.mem_singleton_self _))),
      ⟨true, [x, m], fun w hw => ?_, fun u => rfl⟩, ?_⟩
    · rcases List.mem_cons.mp hw with h | h
      · rw [h]; exact List.mem_append_left _ (List.mem_append_left _ (raw_x (D + 1)))
      · rw [List.mem_singleton] at h; rw [h]; exact List.mem_append_right _ (List.mem_singleton_self _)
    · intro t ht; rw [List.mem_singleton] at ht; subst ht
      refine ⟨false, [fun u => sinc (D + 1) u && g u], fun w hw => ?_, fun u => ?_⟩
      · rw [List.mem_singleton] at hw; rw [hw]; exact List.mem_append_right _ (List.mem_singleton_self _)
      · show sinc (D + 1 + 1) u = xor false (xor (sinc (D + 1) u && g u) false)
        rw [sinc_succ]; simp only [g, m, x, y]
        cases sinc (D + 1) u <;> cases u (2 * (D + 1)) <;> cases u (2 * (D + 1) + 1) <;> rfl
/-- Upper bound: for every width w ≥ 1 a panel of width at most w covers subset incidence with 2D - w products. -/
theorem sinc_upper : ∀ D w, 1 ≤ w → ∃ Q : List ((Nat → Bool) → Bool), Q.length ≤ w ∧ Build (2 * D - w) (rawV D) Q ∧
    PCovers Q (sinc D)
  | 0, w, _ => ⟨[], Nat.zero_le _, by rw [show 2 * 0 - w = 0 by omega]; exact fun _ h => absurd h (List.not_mem_nil _),
      fun _ _ _ => rfl⟩
  | D + 1, w, hw => by
    by_cases w1 : w = 1
    · subst w1
      refine ⟨[sinc (D + 1)], Nat.le_refl 1, by rw [show 2 * (D + 1) - 1 = 2 * D + 1 by omega]; exact build_sinc D,
        fun x y e => by simpa using e⟩
    by_cases w2 : w = 2 ∧ 1 ≤ D
    · obtain ⟨Q, hl, hB, hc⟩ := sinc_upper D 1 (Nat.le_refl 1)
      refine ⟨[fun u => !u (2 * D) || u (2 * D + 1)] ++ Q, by simp; omega, ?_, ?_⟩
      · have := build_join 1 (2 * D - 1) _ _ _ (build_factor D) (build_mono _ _ _ _ (raw_mono D) hB)
        rwa [show 1 + (2 * D - 1) = 2 * (D + 1) - w by omega] at this
      · intro x y e
        obtain ⟨e1, e2⟩ := readings_split _ _ x y e
        have eg : (!x (2 * D) || x (2 * D + 1)) = (!y (2 * D) || y (2 * D + 1)) := by simpa using e1
        rw [sinc_succ, sinc_succ, hc x y e2, eg]
    · -- forward x_D and y_D raw; the rest by the smaller case
      have raw2 : Build 0 (rawV (D + 1)) [fun u => u (2 * D), fun u => u (2 * D + 1)] := by
        intro t ht
        rcases List.mem_cons.mp ht with h | h
        · rw [h]; exact mem_aff _ _ (raw_x D)
        · rw [List.mem_singleton] at h; rw [h]; exact mem_aff _ _ (raw_y D)
      have cov2 : ∀ (Q : List ((Nat → Bool) → Bool)), PCovers Q (sinc D) →
          PCovers ([fun u => u (2 * D), fun u => u (2 * D + 1)] ++ Q) (sinc (D + 1)) := by
        intro Q hc x y e
        obtain ⟨e1, e2⟩ := readings_split _ _ x y e
        simp only [List.map_cons, List.map_nil, List.cons.injEq] at e1
        rw [sinc_succ, sinc_succ, hc x y e2, e1.1, e1.2.1]
      by_cases w3 : 3 ≤ w
      · obtain ⟨Q, hl, hB, hc⟩ := sinc_upper D (w - 2) (by omega)
        refine ⟨[fun u => u (2 * D), fun u => u (2 * D + 1)] ++ Q, by simp; omega, ?_, cov2 Q hc⟩
        have := build_join 0 (2 * D - (w - 2)) _ _ _ raw2 (build_mono _ _ _ _ (raw_mono D) hB)
        rwa [show 0 + (2 * D - (w - 2)) = 2 * (D + 1) - w by omega] at this
      · have hD : D = 0 := by omega
        have hw2 : w = 2 := by omega
        subst hD; subst hw2
        refine ⟨[fun u => u (2 * 0), fun u => u (2 * 0 + 1)] ++ [], by simp, by simpa using raw2,
          cov2 [] (fun _ _ _ => rfl)⟩
/-- The exact width curve for subset incidence: J_w = 2D - min(w, 2D) for every w ≥ 1. -/
theorem sinc_curve (D w : Nat) (hw : 1 ≤ w) : JwIs (rawV D) w (sinc D) (2 * D - w) := by
  refine ⟨sinc_upper D w hw, fun k hk => ?_⟩
  rintro ⟨Q, hl, hB, hc⟩
  have := sinc_lower D k Q hB hc
  omega
end PanelCost5
section PanelCost6
/-- The dictionary's example: for f(x, y) = x ∧ y, J_1(f) = 1 while J_2(f) = 0. -/
theorem and_curve : JwIs (rawV 1) 1 (fun u => u 0 && u 1) 1 ∧ JwIs (rawV 1) 2 (fun u => u 0 && u 1) 0 := by
  have h0 : (fun u : Nat → Bool => u 0) ∈ rawV 1 := raw_x 0
  have h1 : (fun u : Nat → Bool => u 1) ∈ rawV 1 := raw_y 0
  have low : ∀ k Q, Build k (rawV 1) Q → PCovers Q (fun u => u 0 && u 1) → 2 ≤ k + Q.length := fun k Q hB hc => by
    have := odd_cube_bound (rawV 1) Q (fun u => u 0 && u 1) id (cubeL 1) (cubeL_nodup 1) (raw_aff 1) rfl k hB hc
    rwa [cubeL_len] at this
  refine ⟨⟨⟨[fun u => u 0 && u 1], Nat.le_refl 1, ?_, fun x y e => by simpa using e⟩, fun k hk => ?_⟩,
    ⟨⟨[fun u => u 0, fun u => u 1], Nat.le_refl 2, ?_, fun x y e => ?_⟩, fun k hk => absurd hk (Nat.not_lt_zero _)⟩⟩
  · refine ⟨fun u => u 0, fun u => u 1, mem_aff _ _ h0, mem_aff _ _ h1, fun t ht => ?_⟩
    rw [List.mem_singleton] at ht; subst ht
    exact mem_aff _ _ (List.mem_append_right _ (List.mem_singleton_self _))
  · rintro ⟨Q, hl, hB, hc⟩; have := low k Q hB hc; omega
  · intro t ht
    rcases List.mem_cons.mp ht with h | h
    · rw [h]; exact mem_aff _ _ h0
    · rw [List.mem_singleton] at h; rw [h]; exact mem_aff _ _ h1
  · simp only [List.map_cons, List.map_nil, List.cons.injEq] at e; show (x 0 && x 1) = (y 0 && y 1); rw [e.1, e.2.1]
end PanelCost6

/-! ## 39. Only two comparison laws on wires (replay 19). An alternating binary bilinear form on the span of the wires
    e_i + e_j (the even vectors) that is unchanged by renaming endpoints is silence or the parity of shared incidence,
    for every n ≥ 3. Renamings that fix endpoint 0 already force this. -/
section WireForms
def wire (i j : Nat) : Nat → Bool := fun k => xor (decide (k = i)) (decide (k = j))
def vplus (u v : Nat → Bool) : Nat → Bool := fun k => xor (u k) (v k)
def EvenIn (n : Nat) (u : Nat → Bool) : Prop := (∀ k, n ≤ k → u k = false) ∧ xs (List.range n) u = false
def swapv (a b : Nat) (u : Nat → Bool) : Nat → Bool := fun k => u (if k = a then b else if k = b then a else k)
def vsumL (L : List Nat) : Nat → Bool := L.foldr (fun i acc => vplus (wire 0 i) acc) (fun _ => false)
def nz (n : Nat) : List Nat := (List.range n).filter (fun j => decide (j ≠ 0))
theorem xs_ind : ∀ (L : List Nat) (k : Nat), L.Nodup → xs L (fun i => decide (i = k)) = decide (k ∈ L)
  | [], _, _ => rfl
  | a :: L, k, hnd => by
    rw [List.nodup_cons] at hnd
    show xor (decide (a = k)) (xs L _) = _
    rw [xs_ind L k hnd.2]
    by_cases h : a = k
    · subst h; simp [hnd.1]
    · simp [h, List.mem_cons, Ne.symm h]
theorem xs_ind' (L : List Nat) (k : Nat) (hnd : L.Nodup) : xs L (fun i => decide (k = i)) = decide (k ∈ L) := by
  rw [← xs_ind L k hnd]; apply xs_congr; intro i; by_cases h : i = k
  · simp [h]
  · simp [h, Ne.symm h]
theorem vsumL_at (L : List Nat) (k : Nat) : vsumL L k = xs L (fun i => wire 0 i k) := by
  induction L with
  | nil => rfl
  | cons i L ih => show xor (wire 0 i k) (vsumL L k) = xor (wire 0 i k) (xs L _); rw [ih]
theorem even_wire (n i j : Nat) (hi : i < n) (hj : j < n) : EvenIn n (wire i j) := by
  refine ⟨fun k hk => by simp [wire]; omega, ?_⟩
  show xs (List.range n) (fun k => xor (decide (k = i)) (decide (k = j))) = false
  rw [xs_xor, xs_ind _ _ (List.nodup_range n), xs_ind _ _ (List.nodup_range n)]
  simp [List.mem_range, hi, hj]
theorem even_plus (n : Nat) (u v : Nat → Bool) (hu : EvenIn n u) (hv : EvenIn n v) : EvenIn n (vplus u v) :=
  ⟨fun k hk => by simp [vplus, hu.1 k hk, hv.1 k hk], by
    show xs (List.range n) (fun k => xor (u k) (v k)) = false; rw [xs_xor, hu.2, hv.2]; rfl⟩
theorem even_zero (n : Nat) : EvenIn n (fun _ => false) :=
  ⟨fun _ _ => rfl, xs_zero _ _ (fun _ _ => rfl)⟩
theorem even_vsumL (n : Nat) (hn : 1 ≤ n) : ∀ L : List Nat, (∀ i ∈ L, i < n) → EvenIn n (vsumL L)
  | [], _ => even_zero n
  | i :: L, h => even_plus n _ _ (even_wire n 0 i hn (h i (List.mem_cons_self i L)))
      (even_vsumL n hn L (fun j hj => h j (List.mem_cons_of_mem i hj)))
theorem nz_mem (n j : Nat) : j ∈ nz n ↔ j < n ∧ j ≠ 0 := by simp [nz, List.mem_filter, List.mem_range]
theorem nz_nodup (n : Nat) : (nz n).Nodup := (List.filter_sublist _).nodup (List.nodup_range n)
/-- Every even vector is the sum of the wires e_0 + e_i over the nonzero positions i where it is 1. -/
theorem decomp (n : Nat) (hn : 1 ≤ n) (u : Nat → Bool) (hu : EvenIn n u) : u = vsumL ((nz n).filter u) := by
  have hnd : ((nz n).filter u).Nodup := (List.filter_sublist _).nodup (nz_nodup n)
  funext k
  rw [vsumL_at]
  by_cases hk : k = 0
  · subst hk
    have h0 : xs ((nz n).filter u) (fun i => wire 0 i 0) = xs ((nz n).filter u) (fun _ => true) := by
      apply xs_congr_mem; intro i hi
      have := (nz_mem n i).mp (List.mem_filter.mp hi).1
      simp [wire, Ne.symm this.2]
    rw [h0, ← xs_filter u (fun _ => true) (nz n)]
    have hs := xs_split_at (List.range n) (List.nodup_range n) 0 (List.mem_range.mpr (by omega)) u
    rw [hu.2] at hs
    have : xs (nz n) (fun a => u a && true) = xs (nz n) u := by apply xs_congr; intro a; simp
    rw [this]; unfold nz
    cases h : u 0 <;> cases h' : xs ((List.range n).filter (fun j => decide (j ≠ 0))) u <;> simp_all
  · have e : xs ((nz n).filter u) (fun i => wire 0 i k) = xs ((nz n).filter u) (fun i => decide (k = i)) := by
      apply xs_congr; intro i; simp [wire, hk]
    rw [e, xs_ind' _ k hnd]
    by_cases hkn : k < n
    · by_cases hu' : u k = true
      · simp [List.mem_filter, nz_mem, hkn, hk, hu']
      · have : u k = false := by cases h : u k; rfl; exact absurd h hu'
        simp [List.mem_filter, nz_mem, this]
    · rw [hu.1 k (by omega)]; simp [List.mem_filter, nz_mem]; omega
end WireForms
section WireForms2
theorem u0_parity (n : Nat) (hn : 1 ≤ n) (u : Nat → Bool) (hu : EvenIn n u) :
    u 0 = xs ((nz n).filter u) (fun _ => true) := by
  have h := congrFun (decomp n hn u hu) 0
  rw [vsumL_at] at h
  rw [h]; apply xs_congr_mem; intro i hi
  have := (nz_mem n i).mp (List.mem_filter.mp hi).1
  simp [wire, Ne.symm this.2]
theorem swap_wire_fix (a b i : Nat) (ha : a ≠ 0) (hb : b ≠ 0) (hia : i ≠ a) (hib : i ≠ b) :
    swapv a b (wire 0 i) = wire 0 i := by
  funext k; simp only [swapv, wire]
  split
  · congr 1 <;> exact decide_eq_decide.mpr (by omega)
  · split
    · congr 1 <;> exact decide_eq_decide.mpr (by omega)
    · rfl
theorem swap_wire_move (a b : Nat) (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) : swapv a b (wire 0 a) = wire 0 b := by
  funext k; simp only [swapv, wire]
  split
  · congr 1 <;> exact decide_eq_decide.mpr (by omega)
  · split
    · congr 1 <;> exact decide_eq_decide.mpr (by omega)
    · congr 1 <;> exact decide_eq_decide.mpr (by omega)
/-- Only two comparison laws: silence, or the parity of shared incidence (the dot product on even vectors). -/
theorem wire_forms (n : Nat) (hn : 3 ≤ n) (f : (Nat → Bool) → (Nat → Bool) → Bool)
    (hl : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f (vplus u v) w = xor (f u w) (f v w))
    (hr : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f w (vplus u v) = xor (f w u) (f w v))
    (ha : ∀ u, EvenIn n u → f u u = false)
    (hs : ∀ a b u v, a ≠ 0 → a < n → b ≠ 0 → b < n → EvenIn n u → EvenIn n v →
      f (swapv a b u) (swapv a b v) = f u v) :
    (∀ u v, EvenIn n u → EvenIn n v → f u v = false) ∨
    (∀ u v, EvenIn n u → EvenIn n v → f u v = xs (List.range n) (fun k => u k && v k)) := by
  have hn1 : 1 ≤ n := by omega
  have z0 : vplus (fun _ => false) (fun _ => false) = (fun _ : Nat => false) := funext fun _ => rfl
  have fz : ∀ v, EvenIn n v → f (fun _ => false) v = false := fun v hv => by
    have := hl _ _ v (even_zero n) (even_zero n) hv; rw [z0] at this
    revert this; cases f (fun _ => false) v <;> simp
  have fz' : ∀ v, EvenIn n v → f v (fun _ => false) = false := fun v hv => by
    have := hr _ _ v (even_zero n) (even_zero n) hv; rw [z0] at this
    revert this; cases f v (fun _ => false) <;> simp
  have linL : ∀ L : List Nat, (∀ i ∈ L, i < n) → ∀ v, EvenIn n v → f (vsumL L) v = xs L (fun i => f (wire 0 i) v) := by
    intro L; induction L with
    | nil => intro _ v hv; exact fz v hv
    | cons i L ih =>
      intro h v hv
      show f (vplus (wire 0 i) (vsumL L)) v = xor (f (wire 0 i) v) (xs L _)
      rw [hl _ _ v (even_wire n 0 i hn1 (h i (List.mem_cons_self i L)))
        (even_vsumL n hn1 L (fun j hj => h j (List.mem_cons_of_mem i hj))) hv,
        ih (fun j hj => h j (List.mem_cons_of_mem i hj)) v hv]
  have linR : ∀ L : List Nat, (∀ i ∈ L, i < n) → ∀ u, EvenIn n u → f u (vsumL L) = xs L (fun j => f u (wire 0 j)) := by
    intro L; induction L with
    | nil => intro _ u hu; exact fz' u hu
    | cons i L ih =>
      intro h u hu
      show f u (vplus (wire 0 i) (vsumL L)) = xor (f u (wire 0 i)) (xs L _)
      rw [hr _ _ u (even_wire n 0 i hn1 (h i (List.mem_cons_self i L)))
        (even_vsumL n hn1 L (fun j hj => h j (List.mem_cons_of_mem i hj))) hu,
        ih (fun j hj => h j (List.mem_cons_of_mem i hj)) u hu]
  let g := fun i j => f (wire 0 i) (wire 0 j)
  have ew : ∀ i, i < n → EvenIn n (wire 0 i) := fun i hi => even_wire n 0 i hn1 hi
  have gsym : ∀ i j, i < n → j < n → g i j = g j i := by
    intro i j hi hj
    have e := ha _ (even_plus n _ _ (ew i hi) (ew j hj))
    rw [hl _ _ _ (ew i hi) (ew j hj) (even_plus n _ _ (ew i hi) (ew j hj)), hr _ _ _ (ew i hi) (ew j hj) (ew i hi),
      hr _ _ _ (ew i hi) (ew j hj) (ew j hj), ha _ (ew i hi), ha _ (ew j hj)] at e
    show f (wire 0 i) (wire 0 j) = f (wire 0 j) (wire 0 i)
    revert e; cases f (wire 0 i) (wire 0 j) <;> cases f (wire 0 j) (wire 0 i) <;> simp
  have gA : ∀ i j j', i ≠ 0 → i < n → j ≠ 0 → j < n → j' ≠ 0 → j' < n → j ≠ i → j' ≠ i → g i j = g i j' := by
    intro i j j' hi0 hi hj0 hj hj0' hj' hji hji'
    by_cases e : j = j'
    · rw [e]
    · have := hs j j' (wire 0 i) (wire 0 j) hj0 hj hj0' hj' (ew i hi) (ew j hj)
      rw [swap_wire_fix j j' i hj0 hj0' (Ne.symm hji) (Ne.symm hji'), swap_wire_move j j' hj0 hj0' e] at this
      exact this.symm
  have goff : ∀ i j, i ≠ 0 → i < n → j ≠ 0 → j < n → i ≠ j → g i j = g 1 2 := by
    intro i j hi0 hi hj0 hj hij
    by_cases h1 : i = 1
    · subst h1; exact gA 1 j 2 (by omega) hi hj0 hj (by omega) (by omega) (Ne.symm hij) (by omega)
    · rw [gA i j 1 hi0 hi hj0 hj (by omega) (by omega) (Ne.symm hij) (fun h => h1 h.symm), gsym i 1 hi (by omega)]
      exact gA 1 i 2 (by omega) (by omega) hi0 hi (by omega) (by omega) h1 (by omega)
  have expand : ∀ u v, EvenIn n u → EvenIn n v → f u v =
      xs ((nz n).filter u) (fun i => xs ((nz n).filter v) (fun j => g i j)) := by
    intro u v hu hv
    have mu : ∀ i ∈ (nz n).filter u, i < n := fun i hi => ((nz_mem n i).mp (List.mem_filter.mp hi).1).1
    have mv : ∀ i ∈ (nz n).filter v, i < n := fun i hi => ((nz_mem n i).mp (List.mem_filter.mp hi).1).1
    conv => lhs; rw [decomp n hn1 u hu, decomp n hn1 v hv]
    rw [linL _ mu _ (even_vsumL n hn1 _ mv)]
    apply xs_congr_mem; intro i hi
    rw [linR _ mv _ (ew i (mu i hi))]
  -- with a = g 1 2: f u v = a ∧ (dot product)
  have formula : ∀ u v, EvenIn n u → EvenIn n v → f u v = (g 1 2 && xs (List.range n) (fun k => u k && v k)) := by
    intro u v hu hv
    rw [expand u v hu hv]
    let Su := (nz n).filter u; let Sv := (nz n).filter v
    have hSv : Sv.Nodup := (List.filter_sublist _).nodup (nz_nodup n)
    have inner : ∀ i ∈ Su, xs Sv (fun j => g i j) = (g 1 2 && xor (xs Sv (fun _ => true)) (decide (i ∈ Sv))) := by
      intro i hi
      have hi' := (nz_mem n i).mp (List.mem_filter.mp hi).1
      have e1 : xs Sv (fun j => g i j) = xs Sv (fun j => g 1 2 && xor true (decide (i = j))) := by
        apply xs_congr_mem; intro j hj
        have hj' := (nz_mem n j).mp (List.mem_filter.mp hj).1
        by_cases e : i = j
        · subst e; simp [g, ha _ (ew i hi'.1)]
        · rw [goff i j hi'.2 hi'.1 hj'.2 hj'.1 e]; simp [e]
      rw [e1, xs_and_const, xs_xor, xs_ind' _ _ hSv]
    rw [xs_congr_mem _ _ Su inner, xs_and_const, xs_xor, xs_const]
    -- the dot product, split at position 0
    rw [xs_split_at (List.range n) (List.nodup_range n) 0 (List.mem_range.mpr hn1)]
    have d1 : xs ((List.range n).filter (fun j => decide (j ≠ 0))) (fun k => u k && v k) =
        xs Su (fun i => decide (i ∈ Sv)) := by
      show xs (nz n) (fun k => u k && v k) = _
      rw [xs_filter u v (nz n)]
      apply xs_congr_mem; intro i hi
      have hi' := (List.mem_filter.mp hi).1
      cases hv' : v i <;> simp [Sv, List.mem_filter, hi', hv']
    rw [d1, u0_parity n hn1 u hu, u0_parity n hn1 v hv, xs_const, xs_const]
    generalize xs Su (fun i => decide (i ∈ Sv)) = X
    generalize decide (Su.length % 2 = 1) = U
    generalize decide (Sv.length % 2 = 1) = W
    cases g 1 2 <;> cases X <;> cases U <;> cases W <;> rfl
  cases ha12 : g 1 2
  · exact Or.inl fun u v hu hv => by rw [formula u v hu hv, ha12]; rfl
  · exact Or.inr fun u v hu hv => by rw [formula u v hu hv, ha12]; rfl
end WireForms2
section WireForms3
/-- The converse: the parity of shared incidence is bilinear, alternating on even vectors and unchanged by every
    renaming of two endpoints, so both laws survive. -/
theorem dot_form_ok (n : Nat) :
    (∀ u v w : Nat → Bool, xs (List.range n) (fun k => vplus u v k && w k) =
      xor (xs (List.range n) (fun k => u k && w k)) (xs (List.range n) (fun k => v k && w k))) ∧
    (∀ u : Nat → Bool, EvenIn n u → xs (List.range n) (fun k => u k && u k) = false) ∧
    (∀ a b (u v : Nat → Bool), a < n → b < n →
      xs (List.range n) (fun k => swapv a b u k && swapv a b v k) = xs (List.range n) (fun k => u k && v k)) := by
  refine ⟨fun u v w => ?_, fun u hu => ?_, fun a b u v ha hb => ?_⟩
  · rw [← xs_xor]; apply xs_congr; intro k; simp only [vplus]; cases u k <;> cases v k <;> cases w k <;> rfl
  · rw [← hu.2]; apply xs_congr; intro k; cases u k <;> rfl
  · let τ := fun k : Nat => if k = a then b else if k = b then a else k
    have hτ : ∀ k ∈ List.range n, τ k ∈ List.range n := fun k hk => by
      rw [List.mem_range] at hk ⊢; simp only [τ]; split <;> (try split) <;> omega
    have hinv : ∀ k ∈ List.range n, τ (τ k) = k := fun k _ => by
      simp only [τ]; by_cases h1 : k = a <;> by_cases h2 : k = b <;> simp [h1, h2] <;> (try split) <;> (try split) <;> omega
    exact xs_invol (List.range n) (List.nodup_range n) τ hτ hinv (fun k => u k && v k)
end WireForms3

/-! ## 40. XOR is forced at fusion (replay 18), for arbitrary domains: two readings f(a,h), g(b,h) share a variable h
    that is essential to both. If a nonconstant decoder D(f, g) never depends on h, then D is XOR or its complement,
    and f and g carry one common field u(h). -/
section Fusion
variable {A B H : Type}
/-- h is essential to f: some private value sees two different h give different readings. -/
def Essential (f : A → H → Bool) : Prop := ∃ a h h', f a h ≠ f a h'
theorem bool_ne (x y : Bool) (h : x ≠ y) : y = !x := by cases x <;> cases y <;> simp_all
/-- The AND case collapses to a constant output. -/
theorem and_collapses (f : A → H → Bool) (g : B → H → Bool) (hf : Essential f) (hg : Essential g)
    (hind : ∀ a b h h', (f a h && g b h) = (f a h' && g b h')) : ∀ a b h, (f a h && g b h) = false := by
  obtain ⟨a0, h1, h2, e⟩ := hf
  -- a zero and a one of f at a0
  have ⟨hz, hp, ez, ep⟩ : ∃ hz hp, f a0 hz = false ∧ f a0 hp = true := by
    cases c : f a0 h1
    · exact ⟨h1, h2, c, by have := bool_ne _ _ e; rw [c] at this; simpa using this⟩
    · exact ⟨h2, h1, by have := bool_ne _ _ e; rw [c] at this; simpa using this, c⟩
  have gz : ∀ b, g b hp = false := fun b => by
    have := hind a0 b hp hz; rw [ep, ez] at this; simpa using this
  obtain ⟨b0, h3, h4, e'⟩ := hg
  have ⟨hq, eq⟩ : ∃ hq, g b0 hq = true := by
    cases c : g b0 h3
    · exact ⟨h4, by have := bool_ne _ _ e'; rw [c] at this; simpa using this⟩
    · exact ⟨h3, c⟩
  have fz : ∀ a, f a hq = false := fun a => by
    have := hind a b0 hq hp; rw [eq, gz b0] at this; simpa using this
  intro a b h
  rw [hind a b h hq, fz a]; rfl
theorem fusion_forced (f : A → H → Bool) (g : B → H → Bool) (D : Bool → Bool → Bool) (hf : Essential f)
    (hg : Essential g) (hind : ∀ a b h h', D (f a h) (g b h) = D (f a h') (g b h'))
    (hnc : ∃ a b h a' b' h', D (f a h) (g b h) ≠ D (f a' h') (g b' h')) :
    ((∀ x y, D x y = xor x y) ∨ (∀ x y, D x y = !xor x y)) ∧
    ∀ h0 : H, ∃ u : H → Bool, (∀ a h, f a h = xor (f a h0) (u h)) ∧ (∀ b h, g b h = xor (g b h0) (u h)) := by
  obtain ⟨a1, b1, k1, a2, b2, k2, hne⟩ := hnc
  -- a decoder that ignores its second argument is constant along f's essential variable, hence constant
  have no_x_only : ¬ ∀ x, D x false = D x true := by
    intro hy
    have dy : ∀ x y, D x y = D x false := fun x y => by cases y; rfl; exact (hy x).symm
    obtain ⟨a0, h1, h2, e⟩ := hf
    have := hind a0 b1 h1 h2; rw [dy, dy (f a0 h2)] at this
    have key : D true false = D false false := by
      cases c : f a0 h1
      · have c2 : f a0 h2 = true := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this.symm
      · have c2 : f a0 h2 = false := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this
    have dc : ∀ x, D x false = D false false := fun x => by cases x; rfl; exact key
    exact hne (by rw [dy, dy (f a2 k2), dc (f a1 k1), dc (f a2 k2)])
  have no_y_only : ¬ ∀ y, D false y = D true y := by
    intro hx
    have dx : ∀ x y, D x y = D false y := fun x y => by cases x; rfl; exact (hx y).symm
    obtain ⟨b0, h1, h2, e⟩ := hg
    have := hind a1 b0 h1 h2; rw [dx, dx (f a1 h2)] at this
    have key : D false true = D false false := by
      cases c : g b0 h1
      · have c2 : g b0 h2 = true := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this.symm
      · have c2 : g b0 h2 = false := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this
    have dc : ∀ y, D false y = D false false := fun y => by cases y; rfl; exact key
    exact hne (by rw [dx, dx (f a2 k2), dc (g b1 k1), dc (g b2 k2)])
  -- an AND-like decoder collapses
  have no_and : ∀ c1 c2 c3 : Bool, ¬ ∀ x y, D x y = xor (xor x c1 && xor y c2) c3 := by
    intro c1 c2 c3 hD
    have col := and_collapses (fun a h => xor (f a h) c1) (fun b h => xor (g b h) c2)
      (by obtain ⟨a, h, h', e⟩ := hf; exact ⟨a, h, h', fun q => e (by cases c1 <;> simpa using q)⟩)
      (by obtain ⟨b, h, h', e⟩ := hg; exact ⟨b, h, h', fun q => e (by cases c2 <;> simpa using q)⟩)
      (fun a b h h' => by
        have := hind a b h h'; rw [hD, hD] at this
        revert this; cases xor (f a h) c1 && xor (g b h) c2 <;> cases xor (f a h') c1 && xor (g b h') c2 <;> cases c3 <;> simp)
    exact hne (by rw [hD, hD, col a1 b1 k1, col a2 b2 k2])
  have hD : (∀ x y, D x y = xor x y) ∨ (∀ x y, D x y = !xor x y) := by
    cases e1 : D false false <;> cases e2 : D false true <;> cases e3 : D true false <;> cases e4 : D true true
    all_goals first
      | (left; intro x y; cases x <;> cases y <;> simp_all; done)
      | (right; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_x_only; intro x; cases x <;> simp_all; done)
      | (exfalso; apply no_y_only; intro y; cases y <;> simp_all; done)
      | (exfalso; apply no_and false false false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and false false true; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and false true false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and false true true; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true false false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true false true; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true true false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true true true; intro x y; cases x <;> cases y <;> simp_all; done)
  refine ⟨hD, fun h0 => ?_⟩
  -- with XOR (or its complement), f a h + g b h never depends on h
  have hx : ∀ a b h, xor (f a h) (g b h) = xor (f a h0) (g b h0) := by
    intro a b h
    rcases hD with d | d
    · have := hind a b h h0; rwa [d, d] at this
    · have := hind a b h h0; rw [d, d] at this; simpa using this
  refine ⟨fun h => xor (f a1 h) (f a1 h0), fun a h => ?_, fun b h => ?_⟩
  · show f a h = xor (f a h0) (xor (f a1 h) (f a1 h0))
    have e1 := hx a b1 h; have e2 := hx a1 b1 h
    revert e1 e2
    generalize f a h = p; generalize f a h0 = q; generalize f a1 h = r; generalize f a1 h0 = s
    generalize g b1 h = t; generalize g b1 h0 = w
    revert p q r s t w; decide
  · show g b h = xor (g b h0) (xor (f a1 h) (f a1 h0))
    have e1 := hx a1 b h
    revert e1
    generalize g b h = p; generalize g b h0 = q; generalize f a1 h = r; generalize f a1 h0 = s
    revert p q r s; decide
end Fusion
section Fusion2
variable {A B H : Type}
/-- The converse: readings with a common field, decoded by XOR, never depend on the shared variable. -/
theorem fusion_xor_works (F : A → Bool) (G : B → Bool) (u : H → Bool) :
    ∀ a b h h', xor (xor (F a) (u h)) (xor (G b) (u h)) = xor (xor (F a) (u h')) (xor (G b) (u h')) := by
  intro a b h h'; cases F a <;> cases G b <;> cases u h <;> cases u h' <;> rfl
end Fusion2

/-! ## 42. The Sharp Coherent Envelope's counting core (descent-3e80-ports, section 5): even subsets of k + 1
    components that are pairwise related by renamings fixing one component number at most C(k, ⌊k/2⌋). -/
section Envelope
/-- Binomial coefficients by Pascal's rule. -/
def bnm : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => bnm n k + bnm n (k + 1)
theorem bnm_zero_right (n : Nat) : bnm n 0 = 1 := by cases n <;> rfl
theorem bnm_succ (n k : Nat) : bnm (n + 1) (k + 1) = bnm n k + bnm n (k + 1) := rfl
theorem bnm_big : ∀ n k, n < k → bnm n k = 0
  | 0, k + 1, _ => rfl
  | n + 1, k + 1, h => by rw [bnm_succ, bnm_big n k (by omega), bnm_big n (k + 1) (by omega)]
  | _, 0, h => absurd h (Nat.not_lt_zero _)
theorem bnm_one : ∀ n, bnm n 1 = n
  | 0 => rfl
  | n + 1 => by rw [bnm_succ, bnm_zero_right, bnm_one n]; omega
/-- Absorption: (k + 1) C(n + 1, k + 1) = (n + 1) C(n, k). -/
theorem bnm_absorb : ∀ n k, (k + 1) * bnm (n + 1) (k + 1) = (n + 1) * bnm n k
  | 0, k => by
    rw [bnm_succ]; cases k
    · rfl
    · simp [bnm]
  | n + 1, 0 => by rw [bnm_one, bnm_zero_right]; omega
  | n + 1, k + 1 => by
    have h1 := bnm_absorb n k; have h2 := bnm_absorb n (k + 1)
    have e : bnm (n + 2) (k + 2) = bnm (n + 1) (k + 1) + bnm (n + 1) (k + 2) := rfl
    have e2 : bnm (n + 1) (k + 1) = bnm n k + bnm n (k + 1) := rfl
    rw [e]
    generalize bnm (n + 1) (k + 1) = X at h1 e2 ⊢
    generalize bnm (n + 1) (k + 2) = W at h2 ⊢
    generalize bnm n k = Y at h1 e2
    generalize bnm n (k + 1) = Z at h2 e2
    subst e2
    rw [Nat.mul_add, Nat.add_mul, Nat.add_mul] at *
    have : n * (Y + Z) = n * Y + n * Z := Nat.mul_add n Y Z
    rw [Nat.add_mul] at h1 h2
    simp only [Nat.one_mul, Nat.mul_add, Nat.add_mul] at *
    omega
/-- (j + 1) C(m, j + 1) + j C(m, j) = m C(m, j). -/
theorem bnm_step : ∀ m j, (j + 1) * bnm m (j + 1) + j * bnm m j = m * bnm m j
  | 0, j => by cases j <;> simp [bnm]
  | n + 1, 0 => by rw [bnm_one, bnm_zero_right]; omega
  | n + 1, j + 1 => by
    have a1 := bnm_absorb n (j + 1); have a2 := bnm_absorb n j
    have e : bnm (n + 1) (j + 1) = bnm n j + bnm n (j + 1) := rfl
    rw [a1, a2, e, Nat.mul_add]; omega
theorem bnm_up (m j : Nat) (h : 2 * j + 1 ≤ m) : bnm m j ≤ bnm m (j + 1) := by
  have s := bnm_step m j
  have hm : (2 * j + 1) * bnm m j ≤ m * bnm m j := Nat.mul_le_mul_right _ h
  have : (j + 1) * bnm m j ≤ (j + 1) * bnm m (j + 1) := by
    have e : (2 * j + 1) * bnm m j = (j + 1) * bnm m j + j * bnm m j := by
      rw [← Nat.add_mul]; congr 1; omega
    omega
  exact Nat.le_of_mul_le_mul_left this (by omega)
theorem bnm_down (m j : Nat) (h : m ≤ 2 * j + 1) : bnm m (j + 1) ≤ bnm m j := by
  have s := bnm_step m j
  have hm : m * bnm m j ≤ (2 * j + 1) * bnm m j := Nat.mul_le_mul_right _ h
  have : (j + 1) * bnm m (j + 1) ≤ (j + 1) * bnm m j := by
    have e : (2 * j + 1) * bnm m j = (j + 1) * bnm m j + j * bnm m j := by
      rw [← Nat.add_mul]; congr 1; omega
    omega
  exact Nat.le_of_mul_le_mul_left this (by omega)
/-- The middle binomial coefficient is the largest. -/
theorem bnm_mid (m j : Nat) : bnm m j ≤ bnm m (m / 2) := by
  rcases Nat.lt_or_ge j (m / 2) with h | h
  · -- climb from j to m/2
    have : ∀ d, j + d ≤ m / 2 → bnm m j ≤ bnm m (j + d) := by
      intro d; induction d with
      | zero => intro _; exact Nat.le_refl _
      | succ d ih => intro hd; exact Nat.le_trans (ih (by omega)) (bnm_up m (j + d) (by omega))
    have := this (m / 2 - j) (by omega)
    rwa [show j + (m / 2 - j) = m / 2 by omega] at this
  · have : ∀ d, m / 2 + d ≤ j → bnm m (m / 2 + d) ≤ bnm m (m / 2) := by
      intro d; induction d with
      | zero => intro _; exact Nat.le_refl _
      | succ d ih => intro hd; exact Nat.le_trans (bnm_down m (m / 2 + d) (by omega)) (ih (by omega))
    have := this (j - m / 2) (by omega)
    rwa [show m / 2 + (j - m / 2) = j by omega] at this
end Envelope
section Envelope2
/-- Subsets of a list by size: C(|L|, j) of them have j elements. -/
theorem count_weight : ∀ (L : List Nat), L.Nodup → ∀ j,
    ((allAssign L).filter (fun u => decide ((L.filter u).length = j))).length = bnm L.length j
  | [], _, j => by cases j <;> rfl
  | f :: F, hnd, j => by
    rw [List.nodup_cons] at hnd
    have w : ∀ (b : Bool) (u : Nat → Bool), ((f :: F).filter (jupd u f b)).length = (if b then 1 else 0) + (F.filter u).length := by
      intro b u
      have hF : F.filter (jupd u f b) = F.filter u := List.filter_congr (fun z hz => by
        have : z ≠ f := fun e => hnd.1 (e ▸ hz)
        simp [jupd, this])
      rw [List.filter_cons]
      cases b <;> simp [jupd, hF] <;> omega
    show ((((allAssign F).map (fun a => jupd a f false)) ++ ((allAssign F).map (fun a => jupd a f true))).filter _).length = _
    rw [List.filter_append, List.length_append, List.filter_map, List.filter_map, List.length_map, List.length_map]
    have e0 : (allAssign F).filter ((fun u => decide (((f :: F).filter u).length = j)) ∘ fun a => jupd a f false) =
        (allAssign F).filter (fun u => decide ((F.filter u).length = j)) :=
      List.filter_congr (fun u _ => by simp only [Function.comp, w]; simp)
    have e1 : (allAssign F).filter ((fun u => decide (((f :: F).filter u).length = j)) ∘ fun a => jupd a f true) =
        (allAssign F).filter (fun u => decide ((F.filter u).length + 1 = j)) :=
      List.filter_congr (fun u _ => by simp only [Function.comp, w]; simp [Nat.add_comm])
    rw [e0, e1, count_weight F hnd.2 j, List.length_cons]
    cases j with
    | zero =>
      have : (allAssign F).filter (fun u => decide ((F.filter u).length + 1 = 0)) = [] := by
        rw [List.filter_eq_nil_iff]; intro u _; simp
      rw [this, bnm_zero_right, bnm_zero_right]; rfl
    | succ j =>
      have : (allAssign F).filter (fun u => decide ((F.filter u).length + 1 = j + 1)) =
          (allAssign F).filter (fun u => decide ((F.filter u).length = j)) := List.filter_congr (fun u _ => by simp)
      rw [this, count_weight F hnd.2 j, bnm_succ]; omega
theorem nz_succ (k : Nat) : nz (k + 1) = (List.range k).map Nat.succ := by
  unfold nz
  rw [List.range_succ_eq_map, List.filter_cons_of_neg (by simp)]
  apply List.filter_eq_self.mpr
  intro a ha; obtain ⟨b, _, rfl⟩ := List.mem_map.mp ha; simp
theorem weight_split (k : Nat) (T : Nat → Bool) :
    ((List.range (k + 1)).filter T).length = (if T 0 then 1 else 0) + ((nz (k + 1)).filter T).length := by
  rw [nz_succ, List.range_succ_eq_map, List.filter_cons]
  cases T 0 <;> simp <;> omega
/-- Counting through a renaming with an inverse on the list. -/
theorem count_rename (L : List Nat) (hnd : L.Nodup) (π ρ : Nat → Nat)
    (h : ∀ x ∈ L, π x ∈ L ∧ ρ x ∈ L ∧ ρ (π x) = x ∧ π (ρ x) = x) (T : Nat → Bool) :
    (L.filter (fun x => T (π x))).length = (L.filter T).length := by
  apply Nat.le_antisymm
  · have := nodup_length_le ((L.filter (fun x => T (π x))).map π) (L.filter T)
      (nodup_map_on π _ (fun a ha b hb e => by
        rw [← (h a (List.mem_filter.mp ha).1).2.2.1, ← (h b (List.mem_filter.mp hb).1).2.2.1, e])
        ((List.filter_sublist _).nodup hnd))
      (fun y hy => by
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
        obtain ⟨hxL, hxT⟩ := List.mem_filter.mp hx
        exact List.mem_filter.mpr ⟨(h x hxL).1, hxT⟩)
    rwa [List.length_map] at this
  · have := nodup_length_le ((L.filter T).map ρ) (L.filter (fun x => T (π x)))
      (nodup_map_on ρ _ (fun a ha b hb e => by
        rw [← (h a (List.mem_filter.mp ha).1).2.2.2, ← (h b (List.mem_filter.mp hb).1).2.2.2, e])
        ((List.filter_sublist _).nodup hnd))
      (fun y hy => by
        obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
        obtain ⟨hxL, hxT⟩ := List.mem_filter.mp hx
        refine List.mem_filter.mpr ⟨(h x hxL).2.1, ?_⟩
        simp only [(h x hxL).2.2.2]; simpa using hxT)
    rwa [List.length_map] at this
/-- Even subsets of the components 0..k, pairwise related by renamings that fix component 0, number at most
    C(k, ⌊k/2⌋). (In the Sharp Coherent Envelope Theorem, component 0 holds a visible comparison and is fixed by every
    loop; the block orders are N times such orbit sizes.) -/
theorem envelope_bound (k : Nat) (F : List (Nat → Bool)) (hnd : F.Nodup)
    (hsupp : ∀ T ∈ F, ∀ z, k + 1 ≤ z → T z = false)
    (heven : ∀ T ∈ F, ((List.range (k + 1)).filter T).length % 2 = 0)
    (hrel : ∀ T ∈ F, ∀ T' ∈ F, ∃ π ρ : Nat → Nat, π 0 = 0 ∧
      (∀ x ∈ List.range (k + 1), π x ∈ List.range (k + 1) ∧ ρ x ∈ List.range (k + 1) ∧ ρ (π x) = x ∧ π (ρ x) = x) ∧
      ∀ x ∈ List.range (k + 1), T' x = T (π x)) :
    F.length ≤ bnm k (k / 2) := by
  cases F with
  | nil => exact Nat.zero_le _
  | cons T0 rest =>
    let F := T0 :: rest
    let j := ((nz (k + 1)).filter T0).length
    have same : ∀ T ∈ F, ((nz (k + 1)).filter T).length = j := by
      intro T hT
      obtain ⟨π, ρ, h0, hb, ht⟩ := hrel T0 (List.mem_cons_self _ _) T hT
      have hnz : ∀ x ∈ nz (k + 1), π x ∈ nz (k + 1) ∧ ρ x ∈ nz (k + 1) ∧ ρ (π x) = x ∧ π (ρ x) = x := by
        intro x hx
        obtain ⟨hxr, hx0⟩ := (nz_mem (k + 1) x).mp hx
        have hxR : x ∈ List.range (k + 1) := List.mem_range.mpr hxr
        obtain ⟨p1, p2, p3, p4⟩ := hb x hxR
        have h0R : (0 : Nat) ∈ List.range (k + 1) := List.mem_range.mpr (by omega)
        refine ⟨(nz_mem _ _).mpr ⟨List.mem_range.mp p1, fun e => hx0 ?_⟩, (nz_mem _ _).mpr ⟨List.mem_range.mp p2, fun e => hx0 ?_⟩, p3, p4⟩
        · have r0 : ρ 0 = 0 := by have := (hb 0 h0R).2.2.1; rwa [h0] at this
          rw [← p3, e, r0]
        · rw [← p4, e, h0]
      rw [List.filter_congr (fun x hx => ht x (List.mem_range.mpr ((nz_mem _ _).mp hx).1))]
      exact count_rename (nz (k + 1)) (nz_nodup _) π ρ hnz T0
    let r := fun (T : Nat → Bool) (z : Nat) => if z = 0 then false else T z
    have rmem : ∀ T ∈ F, r T ∈ (allAssign (nz (k + 1))).filter (fun u => decide (((nz (k + 1)).filter u).length = j)) := by
      intro T hT
      refine List.mem_filter.mpr ⟨allAssign_mem_of _ _ (fun z hz => ?_), ?_⟩
      · by_cases h0 : z = 0
        · simp [r, h0]
        · have : ¬ z < k + 1 := fun h => hz ((nz_mem _ _).mpr ⟨h, h0⟩)
          simp [r, h0, hsupp T hT z (by omega)]
      · rw [← same T hT]
        have : (nz (k + 1)).filter (r T) = (nz (k + 1)).filter T :=
          List.filter_congr (fun z hz => by simp [r, ((nz_mem _ _).mp hz).2])
        simp [this]
    have rinj : ∀ T ∈ F, ∀ T' ∈ F, r T = r T' → T = T' := by
      intro T hT T' hT' e
      have z0 : T 0 = T' 0 := by
        have a := weight_split k T; have b := weight_split k T'
        have pa := heven T hT; have pb := heven T' hT'
        rw [same T hT] at a; rw [same T' hT'] at b
        cases h1 : T 0 <;> cases h2 : T' 0 <;> simp_all <;> omega
      funext z
      by_cases h : z = 0
      · rw [h, z0]
      · have := congrFun e z; simpa [r, h] using this
    have := nodup_length_le (F.map r) _ (nodup_map_on r F rinj hnd) (fun u hu => by
      obtain ⟨T, hT, rfl⟩ := List.mem_map.mp hu; exact rmem T hT)
    rw [List.length_map, count_weight _ (nz_nodup _), show (nz (k + 1)).length = k by rw [nz_succ]; simp] at this
    exact Nat.le_trans this (bnm_mid k j)
end Envelope2
section Envelope3
/-- Rank zero: with no fixed component, a family pairwise related by renamings has one common weight j, and at most
    C(k + 1, j) members; j is even when the members are even subsets. -/
theorem envelope_bound0 (k : Nat) (F : List (Nat → Bool)) (hnd : F.Nodup) (T0 : Nat → Bool) (h0 : T0 ∈ F)
    (hsupp : ∀ T ∈ F, ∀ z, k + 1 ≤ z → T z = false)
    (hrel : ∀ T ∈ F, ∀ T' ∈ F, ∃ π ρ : Nat → Nat,
      (∀ x ∈ List.range (k + 1), π x ∈ List.range (k + 1) ∧ ρ x ∈ List.range (k + 1) ∧ ρ (π x) = x ∧ π (ρ x) = x) ∧
      ∀ x ∈ List.range (k + 1), T' x = T (π x)) :
    F.length ≤ bnm (k + 1) ((List.range (k + 1)).filter T0).length := by
  have same : ∀ T ∈ F, ((List.range (k + 1)).filter T).length = ((List.range (k + 1)).filter T0).length := by
    intro T hT
    obtain ⟨π, ρ, hb, ht⟩ := hrel T0 h0 T hT
    rw [List.filter_congr (fun x hx => ht x hx)]
    exact count_rename _ (List.nodup_range _) π ρ hb T0
  have := nodup_length_le F ((allAssign (List.range (k + 1))).filter
      (fun u => decide (((List.range (k + 1)).filter u).length = ((List.range (k + 1)).filter T0).length))) hnd
    (fun T hT => List.mem_filter.mpr ⟨allAssign_mem_of _ _ (fun z hz => hsupp T hT z (by
      have : ¬ z < k + 1 := fun h => hz (List.mem_range.mpr h)
      omega)), by simp [same T hT]⟩)
  rwa [count_weight _ (List.nodup_range _), List.length_range] at this
end Envelope3

/-! ## 43. The `word` values of the dictionary (DICTIONARY.md row 05) form a group: i^p X^x Z^z on n cells with
    product (x, z, p)(u, w, q) = (x + u, z + w, p + q + 2⟨z, u⟩ mod 4). The inverse and the dual of row 18 behave as
    the evaluator uses them, and X on every cell keeps exactly the words with an even number of Z-type letters. -/
section SignedWords
structure SW where
  x : Nat → Bool
  z : Nat → Bool
  p : Nat
/-- The parity ⟨a, b⟩ over the first n cells. -/
def sdot (n : Nat) (a b : Nat → Bool) : Bool := xs (List.range n) (fun i => a i && b i)
def two (d : Bool) : Nat := if d then 2 else 0
def swmul (n : Nat) (a b : SW) : SW :=
  ⟨fun i => xor (a.x i) (b.x i), fun i => xor (a.z i) (b.z i), (a.p + b.p + two (sdot n a.z b.x)) % 4⟩
def swone : SW := ⟨fun _ => false, fun _ => false, 0⟩
def swinv (n : Nat) (a : SW) : SW := ⟨a.x, a.z, (4 - a.p % 4 + two (sdot n a.z a.x)) % 4⟩
def swdual (n : Nat) (a : SW) : SW := ⟨a.z, a.x, (a.p + two (sdot n a.x a.z)) % 4⟩
theorem sdot_xor_left (n : Nat) (a b c : Nat → Bool) : sdot n (fun i => xor (a i) (b i)) c = xor (sdot n a c) (sdot n b c) := by
  unfold sdot; rw [← xs_xor]; apply xs_congr; intro i
  show (xor (a i) (b i) && c i) = xor (a i && c i) (b i && c i)
  cases a i <;> cases b i <;> cases c i <;> rfl
theorem sdot_xor_right (n : Nat) (a b c : Nat → Bool) : sdot n c (fun i => xor (a i) (b i)) = xor (sdot n c a) (sdot n c b) := by
  unfold sdot; rw [← xs_xor]; apply xs_congr; intro i
  show (c i && xor (a i) (b i)) = xor (c i && a i) (c i && b i)
  cases a i <;> cases b i <;> cases c i <;> rfl
theorem sdot_comm (n : Nat) (a b : Nat → Bool) : sdot n a b = sdot n b a := by
  unfold sdot; apply xs_congr; intro i; cases a i <;> cases b i <;> rfl
theorem sw_ext (a b : SW) (hx : ∀ i, a.x i = b.x i) (hz : ∀ i, a.z i = b.z i) (hp : a.p = b.p) : a = b := by
  cases a; cases b; simp only [SW.mk.injEq]; exact ⟨funext hx, funext hz, hp⟩
/-- Associativity: the phase rule is consistent. -/
theorem swmul_assoc (n : Nat) (a b c : SW) : swmul n (swmul n a b) c = swmul n a (swmul n b c) := by
  apply sw_ext
  · intro i; simp only [swmul]; cases a.x i <;> cases b.x i <;> cases c.x i <;> rfl
  · intro i; simp only [swmul]; cases a.z i <;> cases b.z i <;> cases c.z i <;> rfl
  · simp only [swmul]
    rw [sdot_xor_left, sdot_xor_right]
    generalize sdot n a.z b.x = d1; generalize sdot n a.z c.x = d2; generalize sdot n b.z c.x = d3
    cases d1 <;> cases d2 <;> cases d3 <;> simp [two] <;> omega
theorem swmul_one (n : Nat) (a : SW) (h : a.p < 4) : swmul n a swone = a ∧ swmul n swone a = a := by
  have z0 : ∀ v : Nat → Bool, sdot n v (fun _ => false) = false := fun v => xs_zero _ _ (fun i _ => by simp)
  have z0' : ∀ v : Nat → Bool, sdot n (fun _ => false) v = false := fun v => xs_zero _ _ (fun i _ => rfl)
  constructor
  · apply sw_ext <;> (try intro i) <;> simp [swmul, swone, z0, two]; omega
  · apply sw_ext <;> (try intro i) <;> simp [swmul, swone, z0', two]; omega
theorem swmul_inv (n : Nat) (a : SW) : swmul n a (swinv n a) = swone := by
  apply sw_ext
  · intro i; simp only [swmul, swinv, swone]; cases a.x i <;> rfl
  · intro i; simp only [swmul, swinv, swone]; cases a.z i <;> rfl
  · simp only [swmul, swinv, swone]
    cases sdot n a.z a.x <;> simp [two] <;> omega
theorem swdual_dual (n : Nat) (a : SW) (h : a.p < 4) : swdual n (swdual n a) = a := by
  apply sw_ext
  · intro i; rfl
  · intro i; rfl
  · simp only [swdual]; rw [sdot_comm n a.z a.x]; cases sdot n a.x a.z <;> simp [two] <;> omega
/-- X on every one of the n cells. -/
def allX (n : Nat) : SW := ⟨fun i => decide (i < n), fun _ => false, 0⟩
/-- A word on the n cells survives conjugation by X on every cell exactly when its count of Z-type letters
    (Z, Y, or the real J = XZ) is even (3-studies/memory-and-records/neutral-records/README.md, line 27). -/
theorem survives_flip (n : Nat) (a : SW) (h : a.p < 4) :
    (swmul n (swmul n (allX n) a) (allX n) = a) ↔ ((List.range n).filter a.z).length % 2 = 0 := by
  have hz0 : sdot n (fun _ => false) a.x = false := xs_zero _ _ (fun i _ => rfl)
  have hz1 : sdot n (fun _ => false) (fun i => decide (i < n)) = false := xs_zero _ _ (fun i _ => rfl)
  have hw : sdot n a.z (fun i => decide (i < n)) = decide (((List.range n).filter a.z).length % 2 = 1) := by
    unfold sdot
    rw [xs_congr_mem _ (fun i => a.z i) (List.range n) (fun i hi => by simp [List.mem_range.mp hi]), xs_count]
  have ex : ∀ i, xor (xor (decide (i < n)) (a.x i)) (decide (i < n)) = a.x i := fun i => by
    cases decide (i < n) <;> cases a.x i <;> rfl
  constructor
  · intro e
    have := congrArg SW.p e
    simp only [swmul, allX, hz0, hz1, sdot_xor_left, hw, Bool.false_xor] at this
    revert this; cases hc : decide (((List.range n).filter a.z).length % 2 = 1) <;> simp_all [two] <;> omega
  · intro hev
    apply sw_ext
    · intro i; simp only [swmul, allX]; exact ex i
    · intro i; simp only [swmul, allX]; cases a.z i <;> rfl
    · simp only [swmul, allX, hz0, hz1, sdot_xor_left, hw, Bool.false_xor]
      have : decide (((List.range n).filter a.z).length % 2 = 1) = false := by simp; omega
      rw [this]; simp [two]; omega
end SignedWords

/-! ## 44. The four wires report exactly the cell (clock-free/Grid.md, line 10): for a grid point y = a/D with D
    coprime to 18, the bins ⌊9{y}⌋, ⌊9{y + 1/2}⌋, ⌊9{−y}⌋, ⌊9{1/2 − y}⌋ and the cell ⌊18y⌋ determine each other. -/
section Wires
def wires (D a : Nat) : Nat × Nat × Nat × Nat :=
  (9 * a / D, 9 * ((2 * a + D) % (2 * D)) / (2 * D), 9 * ((D - a) % D) / D, 9 * ((3 * D - 2 * a) % (2 * D)) / (2 * D))
theorem div_lit (x D k : Nat) (h1 : k * D ≤ x) (h2 : x < (k + 1) * D) : x / D = k := by
  have hD : 0 < D := by
    rcases Nat.eq_zero_or_pos D with h | h
    · subst h; simp at h2
    · exact h
  exact (dm x D k (x - k * D) hD (by rw [Nat.add_mul, Nat.one_mul] at h2; omega) (by omega)).1
theorem wires_of_q (D a q ρ : Nat) (h : 18 * a = q * D + ρ) (hρ : 0 < ρ) (hρD : ρ < D) (hq : q < 18) (ha : a < D) :
    wires D a = (q / 2, (if q ≤ 8 then (q + 9) / 2 else (q - 9) / 2), (17 - q) / 2,
      (if q ≤ 8 then (8 - q) / 2 else (26 - q) / 2)) := by
  have hcases : q = 0 ∨ q = 1 ∨ q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 ∨ q = 6 ∨ q = 7 ∨ q = 8 ∨ q = 9 ∨ q = 10 ∨ q = 11 ∨
      q = 12 ∨ q = 13 ∨ q = 14 ∨ q = 15 ∨ q = 16 ∨ q = 17 := by omega
  unfold wires
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  (simp only [Prod.mk.injEq]
   refine ⟨div_lit _ _ _ (by omega) (by omega), ?_, ?_, ?_⟩
   · split
     · rw [Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
     · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
   · rw [Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
   · split
     · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega)
     · rw [Nat.mod_eq_of_lt (by omega)]; exact div_lit _ _ _ (by omega) (by omega))
end Wires
section Wires2
theorem cancel_mul_mod (D b c : Nat) (hc : c = 2 ∨ c = 3) (hD : D % c ≠ 0) (h : (c * b) % D = 0) : b % D = 0 := by
  have e := Nat.div_add_mod (c * b) D
  rw [h, Nat.add_zero] at e
  generalize c * b / D = k at e
  have hk : k % c = 0 := by
    have m := congrArg (· % c) e
    simp only at m
    rw [Nat.mul_mod, Nat.mul_mod_right] at m
    rcases hc with rfl | rfl
    · have : D % 2 = 1 := by omega
      rw [this] at m; omega
    · have h3 : D % 3 = 1 ∨ D % 3 = 2 := by omega
      rcases h3 with h3 | h3 <;> rw [h3] at m <;> omega
  have : k = c * (k / c) := by have := Nat.div_add_mod k c; omega
  rw [this, Nat.mul_left_comm] at e
  have hb : b = D * (k / c) := by
    rcases hc with rfl | rfl <;> omega
  rw [hb, Nat.mul_mod_right]
theorem rho_pos (D a : Nat) (hD2 : D % 2 = 1) (hD3 : D % 3 ≠ 0) (h0 : 0 < a) (h1 : a < D) : 0 < 18 * a % D := by
  apply Nat.pos_of_ne_zero; intro h
  have s1 : (9 * a) % D = 0 := cancel_mul_mod D (9 * a) 2 (Or.inl rfl) (by omega) (by rw [← Nat.mul_assoc]; exact h)
  have s2 : (3 * a) % D = 0 := cancel_mul_mod D (3 * a) 3 (Or.inr rfl) hD3 (by rw [← Nat.mul_assoc]; exact s1)
  have s3 : a % D = 0 := cancel_mul_mod D a 3 (Or.inr rfl) hD3 s2
  rw [Nat.mod_eq_of_lt h1] at s3; omega
/-- The four wires and the cell determine each other on the nonzero grid points of a modulus coprime to 18. -/
theorem wires_iff_cell (D a a' : Nat) (hD2 : D % 2 = 1) (hD3 : D % 3 ≠ 0) (h0 : 0 < a) (h1 : a < D)
    (h0' : 0 < a') (h1' : a' < D) : wires D a = wires D a' ↔ 18 * a / D = 18 * a' / D := by
  have hDp : 0 < D := by omega
  have fa := wires_of_q D a (18 * a / D) (18 * a % D) (by have := Nat.div_add_mod (18 * a) D; rw [Nat.mul_comm (18 * a / D) D]; omega)
    (rho_pos D a hD2 hD3 h0 h1) (Nat.mod_lt _ hDp) ((Nat.div_lt_iff_lt_mul hDp).mpr (by omega)) h1
  have fa' := wires_of_q D a' (18 * a' / D) (18 * a' % D) (by have := Nat.div_add_mod (18 * a') D; rw [Nat.mul_comm (18 * a' / D) D]; omega)
    (rho_pos D a' hD2 hD3 h0' h1') (Nat.mod_lt _ hDp) ((Nat.div_lt_iff_lt_mul hDp).mpr (by omega)) h1'
  rw [fa, fa']
  have hq : 18 * a / D < 18 := (Nat.div_lt_iff_lt_mul hDp).mpr (by omega)
  have hq' : 18 * a' / D < 18 := (Nat.div_lt_iff_lt_mul hDp).mpr (by omega)
  generalize 18 * a / D = q at hq ⊢
  generalize 18 * a' / D = q' at hq' ⊢
  constructor
  · intro e
    simp only [Prod.mk.injEq] at e
    obtain ⟨e1, e2, _, _⟩ := e
    split at e2 <;> split at e2 <;> omega
  · intro e; rw [e]
end Wires2
section Wires3
theorem rt_pos (D j : Nat) (hD3 : D % 3 ≠ 0) (h0 : 0 < j) (h1 : j < D) : ∀ t, 0 < rt D j t
  | 0 => by show 0 < j % D; rw [Nat.mod_eq_of_lt h1]; exact h0
  | t + 1 => by
    have ih := rt_pos D j hD3 h0 h1 t
    have hlt := rt_lt D j t (by omega)
    apply Nat.pos_of_ne_zero; intro h
    have := cancel_mul_mod D (rt D j t) 3 (Or.inr rfl) hD3 h
    rw [Nat.mod_eq_of_lt hlt] at this; omega
/-- The Single Orbit Theorem for the actual four-wire reports: the selected tests identify every nonzero grid row from
    their wire bins exactly when they miss at most one digit position. -/
theorem wire_single_orbit (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) :
    (∀ j j', 0 < j → j < D → 0 < j' → j' < D → (∀ t ∈ S, wires D (rt D j t) = wires D (rt D j' t)) → j = j') ↔
      AtMostOneMissed n S := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hD2 : D % 2 = 1 := by omega
  have hD3 : D % 3 ≠ 0 := by
    have : 3 ^ n % 3 = 0 := by
      rw [show n = (n - 1) + 1 by omega, Nat.pow_succ, Nat.mul_mod_left]
    omega
  rw [← single_orbit n M D hn3 hodd hM hD S hS]
  have key : ∀ j j', 0 < j → j < D → 0 < j' → j' < D → ∀ t,
      (wires D (rt D j t) = wires D (rt D j' t) ↔ cell D (rt D j t) = cell D (rt D j' t)) := by
    intro j j' h0 h1 h0' h1' t
    exact wires_iff_cell D _ _ hD2 hD3 (rt_pos D j hD3 h0 h1 t) (rt_lt D j t (by omega))
      (rt_pos D j' hD3 h0' h1' t) (rt_lt D j' t (by omega))
  constructor
  · intro h j j' h0 h1 h0' h1' hc
    exact h j j' h0 h1 h0' h1' (fun t ht => (key j j' h0 h1 h0' h1' t).mpr (hc t ht))
  · intro h j j' h0 h1 h0' h1' hw
    exact h j j' h0 h1 h0' h1' (fun t ht => (key j j' h0 h1 h0' h1' t).mp (hw t ht))
end Wires3

/-! ## 45. The Turn Forcing Theorem. In a comparison space whose comparison separates (B(v, ·) = 0 only for v = 0),
    any onto map that keeps every comparison and fixes everything silent with a is the identity or the turn T_a.
    The dictionary (row 12): "unique nonidentity B-symmetry fixing a^⊥". -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem zero_add' (v : V) : C.add C.zero v = v := by rw [C.add_comm]; exact C.add_zero v
theorem eq_of_add_zero (u v : V) (h : C.add u v = C.zero) : u = v := by
  have e : u = C.add (C.add u v) v := by rw [C.add_assoc, C.add_self, C.add_zero]
  rw [e, h, C.zero_add']
theorem add_ne_zero (u v : V) (h : u ≠ v) : C.add u v ≠ C.zero := fun e => h (C.eq_of_add_zero u v e)
/-- With a separating comparison, two distinct nonzero vectors can be given any pair of comparison values. -/
theorem prescribe (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (p q : V) (hp : p ≠ C.zero) (hq : q ≠ C.zero)
    (hpq : p ≠ q) (c1 c2 : Bool) : ∃ z, C.B z p = c1 ∧ C.B z q = c2 := by
  have one_zero : ∀ p q : V, p ≠ C.zero → q ≠ C.zero → p ≠ q → ∃ z, C.B z p = true ∧ C.B z q = false := by
    intro p q hp hq hpq
    obtain ⟨z1, h1⟩ := nondeg p hp
    cases e1 : C.B z1 q
    · exact ⟨z1, h1, e1⟩
    · obtain ⟨z2, h2⟩ := nondeg (C.add p q) (C.add_ne_zero p q hpq)
      rw [C.B_add_right] at h2
      cases e2 : C.B z2 p
      · rw [e2] at h2
        refine ⟨C.add z1 z2, ?_, ?_⟩
        · rw [C.B_add_left, h1, e2]; rfl
        · rw [C.B_add_left, e1]; simp at h2; rw [h2]; rfl
      · rw [e2] at h2
        exact ⟨z2, e2, by simpa using h2⟩
  obtain ⟨u, hu1, hu2⟩ := one_zero p q hp hq hpq
  obtain ⟨w, hw1, hw2⟩ := one_zero q p hq hp (Ne.symm hpq)
  cases c1 <;> cases c2
  · exact ⟨C.zero, C.B_zero_left p, C.B_zero_left q⟩
  · exact ⟨w, hw2, hw1⟩
  · exact ⟨u, hu1, hu2⟩
  · exact ⟨C.add u w, by rw [C.B_add_left, hu1, hw2]; rfl, by rw [C.B_add_left, hu2, hw1]; rfl⟩
/-- Everything that compares with nothing silent with a lies in {0, a}. -/
theorem perp_perp (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a v : V) (ha : a ≠ C.zero)
    (h : ∀ y, C.B a y = false → C.B v y = false) : v = C.zero ∨ v = a := by
  apply Classical.byContradiction; intro hn
  have hv : v ≠ C.zero := fun e => hn (Or.inl e)
  have hva : v ≠ a := fun e => hn (Or.inr e)
  obtain ⟨z, hz1, hz2⟩ := C.prescribe nondeg a v ha hv (Ne.symm hva) false true
  have := h z (by rw [C.B_symm]; exact hz1)
  rw [C.B_symm] at this; rw [this] at hz2; cases hz2
/-- The Turn Forcing Theorem. -/
theorem turn_forced (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a : V) (ha : a ≠ C.zero) (g : V → V)
    (hsurj : ∀ v, ∃ w, g w = v) (hB : ∀ x y, C.B (g x) (g y) = C.B x y)
    (hfix : ∀ x, C.B a x = false → g x = x) : (∀ x, g x = x) ∨ (∀ x, g x = C.T a x) := by
  -- keeping every comparison and being onto makes g additive
  have additive : ∀ x y, g (C.add x y) = C.add (g x) (g y) := by
    intro x y
    apply C.eq_of_add_zero
    apply Classical.byContradiction; intro hne
    obtain ⟨w0, hw0⟩ := nondeg _ hne
    obtain ⟨z, rfl⟩ := hsurj w0
    rw [C.B_add_right, C.B_add_right, hB, hB, hB, C.B_add_right] at hw0
    revert hw0; cases C.B z x <;> cases C.B z y <;> simp
  let d := fun x => C.add (g x) x
  have dperp : ∀ x y, C.B a y = false → C.B (d x) y = false := by
    intro x y hy
    show C.B (C.add (g x) x) y = false
    rw [C.B_add_left]
    have := hB x y; rw [hfix y hy] at this; rw [this]; cases C.B x y <;> rfl
  have dval : ∀ x, d x = C.zero ∨ d x = a := fun x => C.perp_perp nondeg a (d x) ha (fun y hy => dperp x y hy)
  have dadd : ∀ x y, d (C.add x y) = C.add (d x) (d y) := by
    intro x y
    show C.add (g (C.add x y)) (C.add x y) = C.add (C.add (g x) x) (C.add (g y) y)
    rw [additive, C.add_assoc, C.add_assoc]; congr 1
    rw [← C.add_assoc, ← C.add_assoc, C.add_comm x (g y), C.add_assoc]
  have gx : ∀ x, g x = C.add (d x) x := fun x => by
    show g x = C.add (C.add (g x) x) x
    rw [C.add_assoc, C.add_self, C.add_zero]
  by_cases hall : ∀ x, d x = C.zero
  · left; intro x; rw [gx, hall x, C.zero_add']
  · right
    obtain ⟨x1, hx1⟩ : ∃ x1, d x1 ≠ C.zero := Classical.byContradiction fun h => hall fun x =>
      Classical.byContradiction fun h' => h ⟨x, h'⟩
    have dx1 : d x1 = a := (dval x1).resolve_left hx1
    have fwd : ∀ x, d x = a → C.B a x = true := by
      intro x hx
      cases e : C.B a x
      · have : d x = C.zero := by show C.add (g x) x = C.zero; rw [hfix x e, C.add_self]
        rw [this] at hx; exact absurd hx.symm ha
      · rfl
    have bx1 := fwd x1 dx1
    intro x
    rw [gx]; unfold T
    cases e : C.B a x
    · simp only [Bool.false_eq_true, if_false]
      rw [show d x = C.zero by show C.add (g x) x = C.zero; rw [hfix x e, C.add_self], C.zero_add']
    · simp only [if_true]
      rcases dval x with h0 | ha'
      · exfalso
        have hs : C.B a (C.add x x1) = false := by rw [C.B_add_right, e, bx1]; rfl
        have h1 : d (C.add x x1) = C.zero := by show C.add (g _) _ = C.zero; rw [hfix _ hs, C.add_self]
        rw [dadd, h0, dx1, C.zero_add'] at h1; exact ha h1
      · rw [ha', C.add_comm]
end Comparison

/-! ## 46. The Production Forcing Theorem (DICTIONARY.md row 14: "Jacobi-unique positive production",
    F(x, y) = B(x, y)·(x + y), "128 → 56 → 1"). Part 1: produce cancels cyclically and respects every turn. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem sm_true (a : V) : C.sm true a = a := rfl
theorem sm_false (a : V) : C.sm false a = C.zero := rfl
/-- produce(x, y) = B(x, y)·(x + y). -/
def prod (x y : V) : V := C.sm (C.B x y) (C.add x y)
theorem T_by_zero (v : V) : C.T C.zero v = v := by unfold T; rw [C.B_zero_left]; rfl
theorem T_sm (a v : V) (b : Bool) : C.T a (C.sm b v) = C.sm b (C.T a v) := by
  cases b
  · exact C.T_zero a
  · rfl
/-- produce respects every turn. -/
theorem prod_turn (a x y : V) : C.prod (C.T a x) (C.T a y) = C.T a (C.prod x y) := by
  unfold prod; rw [C.T_preserves_B, ← C.T_linear, C.T_sm]
theorem add_three (u v w : V) : C.add (C.add u v) w = C.add u (C.add v w) := C.add_assoc u v w
/-- Cyclic cancellation: produce(produce(x, y), z) + produce(produce(y, z), x) + produce(produce(z, x), y) = 0. -/
theorem prod_jacobi (x y z : V) :
    C.add (C.add (C.prod (C.prod x y) z) (C.prod (C.prod y z) x)) (C.prod (C.prod z x) y) = C.zero := by
  -- each term is B-coefficient times x + y + z
  let s := C.add (C.add x y) z
  have term : ∀ (u v w : V), C.add (C.add u v) w = s ∨ True → C.prod (C.prod u v) w =
      C.sm (C.B u v && xor (C.B u w) (C.B v w)) (C.add (C.add u v) w) := by
    intro u v w _
    unfold prod
    cases h : C.B u v
    · show C.sm (C.B C.zero w) (C.add C.zero w) = C.zero
      rw [C.B_zero_left]; rfl
    · show C.sm (C.B (C.add u v) w) (C.add (C.add u v) w) = _
      rw [C.B_add_left]; rfl
  rw [term x y z (Or.inr trivial), term y z x (Or.inr trivial), term z x y (Or.inr trivial)]
  have e1 : C.add (C.add y z) x = s := by
    show C.add (C.add y z) x = C.add (C.add x y) z
    rw [C.add_comm (C.add y z) x, ← C.add_assoc]
  have e2 : C.add (C.add z x) y = s := by
    show C.add (C.add z x) y = C.add (C.add x y) z
    rw [C.add_assoc, C.add_comm x y, C.add_comm z, C.add_assoc]
  rw [e1, e2]
  rw [C.B_symm y x, C.B_symm z y, C.B_symm x z]
  generalize C.B x y = p; generalize C.B y z = q; generalize C.B z x = r
  cases p <;> cases q <;> cases r <;>
    simp only [Bool.and_false, Bool.and_true, Bool.xor_false, Bool.xor_true, Bool.not_false, Bool.not_true,
      Bool.false_and, Bool.true_and, sm_true, sm_false] <;>
    simp only [C.add_zero, C.zero_add', C.add_self]
end Comparison

namespace Comparison
variable {V : Type} (C : Comparison V)
theorem B_sm_right (b : Bool) (u r : V) : C.B r (C.sm b u) = (b && C.B r u) := by
  rw [C.B_symm, C.B_sm_left, C.B_symm]
theorem zero_of_perp (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (v : V) (h : ∀ z, C.B z v = false) :
    v = C.zero := Classical.byContradiction fun hv => by
  obtain ⟨y, hy⟩ := nondeg v hv; rw [h y] at hy; cases hy
/-- Three-way prescription: if r is outside the span of two distinct nonzero p, q, some z is silent with p and q and
    active with r. -/
theorem prescribe3 (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (p q r : V) (hp : p ≠ C.zero) (hq : q ≠ C.zero)
    (hpq : p ≠ q) (hr : ∀ c1 c2 : Bool, C.add (C.sm c1 p) (C.sm c2 q) ≠ r) :
    ∃ z, C.B z p = false ∧ C.B z q = false ∧ C.B z r = true := by
  apply Classical.byContradiction; intro hno
  have H : ∀ z, C.B z p = false → C.B z q = false → C.B z r = false := fun z h1 h2 => by
    cases h3 : C.B z r; rfl; exact absurd ⟨z, h1, h2, h3⟩ hno
  obtain ⟨u, hu1, hu2⟩ := C.prescribe nondeg p q hp hq hpq true false
  obtain ⟨w, hw1, hw2⟩ := C.prescribe nondeg p q hp hq hpq false true
  have law : ∀ z, C.B z r = xor (C.B z p && C.B u r) (C.B z q && C.B w r) := by
    intro z
    let z' := C.add (C.add z (C.sm (C.B z p) u)) (C.sm (C.B z q) w)
    have e1 : C.B z' p = false := by
      simp only [z', C.B_add_left, C.B_sm_left, hu1, hw1]; cases C.B z p <;> cases C.B z q <;> rfl
    have e2 : C.B z' q = false := by
      simp only [z', C.B_add_left, C.B_sm_left, hu2, hw2]; cases C.B z p <;> cases C.B z q <;> rfl
    have := H z' e1 e2
    simp only [z', C.B_add_left, C.B_sm_left] at this
    revert this; cases C.B z r <;> cases C.B z p <;> cases C.B z q <;> cases C.B u r <;> cases C.B w r <;> simp
  have hv := C.zero_of_perp nondeg (C.add r (C.add (C.sm (C.B u r) p) (C.sm (C.B w r) q))) (fun z => by
    rw [C.B_add_right, C.B_add_right, C.B_sm_right, C.B_sm_right, law z]
    cases C.B z p <;> cases C.B z q <;> cases C.B u r <;> cases C.B w r <;> rfl)
  exact hr _ _ (C.eq_of_add_zero _ _ hv).symm
theorem span2 (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x y v : V) (hx : x ≠ C.zero) (hy : y ≠ C.zero)
    (hxy : x ≠ y) (h : ∀ a, C.B a x = false → C.B a y = false → C.B a v = false) :
    ∃ c1 c2 : Bool, v = C.add (C.sm c1 x) (C.sm c2 y) := by
  apply Classical.byContradiction; intro hno
  obtain ⟨z, h1, h2, h3⟩ := C.prescribe3 nondeg x y v hx hy hxy (fun c1 c2 e => hno ⟨c1, c2, e.symm⟩)
  rw [h z h1 h2] at h3; cases h3
theorem turn_fixes (a v : V) (ha : a ≠ C.zero) (h : C.T a v = v) : C.B a v = false := by
  unfold T at h
  cases e : C.B a v
  · rfl
  · rw [e] at h; simp only [if_true] at h
    have e := congrArg (C.add v) h
    rw [← C.add_assoc, C.add_self, C.zero_add'] at e
    exact absurd e ha
theorem turn_moves (x x' : V) (h : C.B x x' = true) : C.T (C.add x x') x = x' := by
  unfold T
  rw [C.B_add_left, C.B_self, C.B_symm, h]
  simp only [Bool.false_xor, if_true]
  rw [← C.add_assoc, C.add_self, C.zero_add']
theorem turn_keeps (a v : V) (h : C.B a v = false) : C.T a v = v := by unfold T; rw [h]; rfl
/-- Turns act transitively on nonzero vectors (at most two turns). -/
theorem vec_trans (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) :
    ∃ a b, C.T a (C.T b x) = x' := by
  by_cases e : x = x'
  · exact ⟨C.zero, C.zero, by rw [C.T_by_zero, C.T_by_zero, e]⟩
  cases hb : C.B x x'
  · obtain ⟨z, hz1, hz2⟩ := C.prescribe nondeg x x' hx hx' e true true
    refine ⟨C.add z x', C.add x z, ?_⟩
    rw [C.turn_moves x z (by rw [C.B_symm]; exact hz1), C.turn_moves z x' hz2]
  · exact ⟨C.add x x', C.zero, by rw [C.T_by_zero, C.turn_moves x x' hb]⟩
end Comparison

/-! ## 47. Production forcing, part 2: turn sequences, pair transitivity, and the coefficient form of any
    turn-respecting operation. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- Apply a list of turns, the last one first. -/
def turns : List V → V → V
  | [], v => v
  | a :: l, v => C.T a (turns l v)
theorem turns_append (l1 l2 : List V) (v : V) : C.turns (l1 ++ l2) v = C.turns l1 (C.turns l2 v) := by
  induction l1 with
  | nil => rfl
  | cons a l ih => show C.T a (C.turns (l ++ l2) v) = C.T a (C.turns l (C.turns l2 v)); rw [ih]
theorem turns_add (l : List V) (u v : V) : C.turns l (C.add u v) = C.add (C.turns l u) (C.turns l v) := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.T a _ = C.add (C.T a _) (C.T a _); rw [ih, C.T_linear]
theorem turns_sm (l : List V) (b : Bool) (v : V) : C.turns l (C.sm b v) = C.sm b (C.turns l v) := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.T a _ = C.sm b (C.T a _); rw [ih, C.T_sm]
theorem turns_B (l : List V) (u v : V) : C.B (C.turns l u) (C.turns l v) = C.B u v := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.B (C.T a _) (C.T a _) = _; rw [C.T_preserves_B, ih]
theorem turns_inj (l : List V) (u v : V) (h : C.turns l u = C.turns l v) : u = v := by
  induction l with
  | nil => exact h
  | cons a l ih =>
    apply ih
    have := congrArg (C.T a) h
    simp only [turns] at this
    rwa [C.T_invol, C.T_invol] at this
theorem turns_zero (l : List V) : C.turns l C.zero = C.zero := by
  induction l with
  | nil => rfl
  | cons a l ih => show C.T a _ = _; rw [ih, C.T_zero]
/-- An operation that respects every turn respects every turn sequence. -/
theorem turns_equiv (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y)) (l : List V) (x y : V) :
    F (C.turns l x) (C.turns l y) = C.turns l (F x y) := by
  induction l with
  | nil => rfl
  | cons a l ih => show F (C.T a _) (C.T a _) = C.T a _; rw [hF, ih]
/-- x and y are nonzero and distinct. -/
def Ind2 (x y : V) : Prop := x ≠ C.zero ∧ y ≠ C.zero ∧ x ≠ y
theorem vec_trans_l (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x x' : V) (hx : x ≠ C.zero)
    (hx' : x' ≠ C.zero) : ∃ l, C.turns l x = x' := by
  obtain ⟨a, b, h⟩ := C.vec_trans nondeg x x' hx hx'
  exact ⟨[a, b], h⟩
/-- Turns that fix x' carry y1 to y' whenever both pairs are independent with the same comparison. -/
theorem fix_move (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x' y1 y' : V) (h1 : C.Ind2 x' y1)
    (h2 : C.Ind2 x' y') (hb : C.B x' y1 = C.B x' y') : ∃ l, C.turns l x' = x' ∧ C.turns l y1 = y' := by
  by_cases e : y1 = y'
  · exact ⟨[], rfl, e⟩
  cases hyy : C.B y1 y'
  · -- two steps through a vector z
    obtain ⟨z0, hz1, hz2⟩ := C.prescribe nondeg x' y1 h1.1 h1.2.1 h1.2.2 (C.B x' y1) true
    have getz : ∃ z, C.B z x' = C.B x' y1 ∧ C.B z y1 = true ∧ C.B z y' = true := by
      cases hz3 : C.B z0 y'
      · by_cases hs : ∃ c1 c2 : Bool, C.add (C.sm c1 x') (C.sm c2 y1) = y'
        · exfalso
          obtain ⟨c1, c2, hc⟩ := hs
          cases c1 <;> cases c2
          · exact h2.2.1 (by rw [← hc, sm_false, sm_false, C.add_self])
          · exact e (by rw [← hc, sm_false, sm_true, C.zero_add'])
          · exact h2.2.2 (by rw [← hc, sm_false, sm_true, C.add_zero])
          · rw [← hc, sm_true, sm_true] at hz3 hyy
            rw [C.B_add_right, C.B_self, C.B_symm y1 x'] at hyy
            rw [C.B_add_right, hz1, hz2] at hz3
            revert hyy hz3; cases C.B x' y1 <;> simp
        · obtain ⟨w, hw1, hw2, hw3⟩ := C.prescribe3 nondeg x' y1 y' h1.1 h1.2.1 h1.2.2
            (fun c1 c2 hc => hs ⟨c1, c2, hc⟩)
          refine ⟨C.add z0 w, ?_, ?_, ?_⟩
          · rw [C.B_add_left, hz1, hw1]; cases C.B x' y1 <;> rfl
          · rw [C.B_add_left, hz2, hw2]; rfl
          · rw [C.B_add_left, hz3, hw3]; rfl
      · exact ⟨z0, hz1, hz2, hz3⟩
    obtain ⟨z, hzx, hzy1, hzy'⟩ := getz
    refine ⟨[C.add z y', C.add y1 z], ?_, ?_⟩
    · show C.T (C.add z y') (C.T (C.add y1 z) x') = x'
      rw [C.turn_keeps (C.add y1 z) x' (by rw [C.B_add_left, C.B_symm y1, hzx]; cases C.B x' y1 <;> rfl),
        C.turn_keeps (C.add z y') x' (by rw [C.B_add_left, hzx, C.B_symm y', ← hb]; cases C.B x' y1 <;> rfl)]
    · show C.T (C.add z y') (C.T (C.add y1 z) y1) = y'
      rw [C.turn_moves y1 z (by rw [C.B_symm]; exact hzy1), C.turn_moves z y' hzy']
  · refine ⟨[C.add y1 y'], ?_, ?_⟩
    · show C.T (C.add y1 y') x' = x'
      exact C.turn_keeps _ x' (by rw [C.B_add_left, C.B_symm y1, C.B_symm y', hb]; cases C.B x' y' <;> rfl)
    · exact C.turn_moves y1 y' hyy
/-- Turn sequences act transitively on independent ordered pairs with the same comparison. -/
theorem pair_trans (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x y x' y' : V) (h1 : C.Ind2 x y)
    (h2 : C.Ind2 x' y') (hb : C.B x y = C.B x' y') : ∃ l, C.turns l x = x' ∧ C.turns l y = y' := by
  obtain ⟨l0, hl0⟩ := C.vec_trans_l nondeg x x' h1.1 h2.1
  have i1 : C.Ind2 x' (C.turns l0 y) := by
    refine ⟨h2.1, fun e => h1.2.1 ?_, fun e => h1.2.2 ?_⟩
    · exact C.turns_inj l0 _ _ (by rw [e, C.turns_zero])
    · exact C.turns_inj l0 _ _ (by rw [hl0, e])
  obtain ⟨l1, hf, hm⟩ := C.fix_move nondeg x' (C.turns l0 y) y' i1 h2 (by rw [← hl0, C.turns_B, hl0]; exact hb)
  exact ⟨l1 ++ l0, by rw [C.turns_append, hl0, hf], by rw [C.turns_append, hm]⟩
theorem fixed_perp (a v : V) (h : C.T a v = v) : C.B a v = false := by
  by_cases ha : a = C.zero
  · rw [ha]; exact C.B_zero_left v
  · exact C.turn_fixes a v ha h
section Forms
variable (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
  (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true)
include hF nondeg
theorem form00 : F C.zero C.zero = C.zero :=
  C.zero_of_perp nondeg _ fun a => C.fixed_perp a _ (by have := hF a C.zero C.zero; rw [C.T_zero] at this; exact this.symm)
theorem form_x0 (x : V) (hx : x ≠ C.zero) : F x C.zero = C.zero ∨ F x C.zero = x :=
  C.perp_perp nondeg x _ hx fun y hy => by
    rw [C.B_symm]; apply C.fixed_perp
    have := hF y x C.zero
    rw [C.turn_keeps y x (by rw [C.B_symm]; exact hy), C.T_zero] at this; exact this.symm
theorem form_0y (y : V) (hy : y ≠ C.zero) : F C.zero y = C.zero ∨ F C.zero y = y :=
  C.perp_perp nondeg y _ hy fun z hz => by
    rw [C.B_symm]; apply C.fixed_perp
    have := hF z C.zero y
    rw [C.turn_keeps z y (by rw [C.B_symm]; exact hz), C.T_zero] at this; exact this.symm
theorem form_xx (x : V) (hx : x ≠ C.zero) : F x x = C.zero ∨ F x x = x :=
  C.perp_perp nondeg x _ hx fun y hy => by
    rw [C.B_symm]; apply C.fixed_perp
    have := hF y x x
    rw [C.turn_keeps y x (by rw [C.B_symm]; exact hy)] at this; exact this.symm
theorem form_pair (x y : V) (h : C.Ind2 x y) : ∃ c1 c2 : Bool, F x y = C.add (C.sm c1 x) (C.sm c2 y) :=
  C.span2 nondeg x y _ h.1 h.2.1 h.2.2 fun a ha1 ha2 => C.fixed_perp a _ (by
    have := hF a x y; rw [C.turn_keeps a x ha1, C.turn_keeps a y ha2] at this; exact this.symm)
/-- The coefficients are the same on every independent pair with the same comparison. -/
theorem pair_invariant (x y x' y' : V) (h1 : C.Ind2 x y) (h2 : C.Ind2 x' y') (hb : C.B x y = C.B x' y')
    (c1 c2 : Bool) (hc : F x y = C.add (C.sm c1 x) (C.sm c2 y)) : F x' y' = C.add (C.sm c1 x') (C.sm c2 y') := by
  obtain ⟨l, hl1, hl2⟩ := C.pair_trans nondeg x y x' y' h1 h2 hb
  rw [← hl1, ← hl2, C.turns_equiv F hF, hc, C.turns_add, C.turns_sm, C.turns_sm]
theorem x0_invariant (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) (c : Bool) (hc : F x C.zero = C.sm c x) :
    F x' C.zero = C.sm c x' := by
  obtain ⟨l, hl⟩ := C.vec_trans_l nondeg x x' hx hx'
  rw [← hl, ← C.turns_zero l, C.turns_equiv F hF, hc, C.turns_sm]
theorem y0_invariant (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) (c : Bool) (hc : F C.zero x = C.sm c x) :
    F C.zero x' = C.sm c x' := by
  obtain ⟨l, hl⟩ := C.vec_trans_l nondeg x x' hx hx'
  rw [← hl, ← C.turns_zero l, C.turns_equiv F hF, hc, C.turns_sm]
theorem xx_invariant (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) (c : Bool) (hc : F x x = C.sm c x) :
    F x' x' = C.sm c x' := by
  obtain ⟨l, hl⟩ := C.vec_trans_l nondeg x x' hx hx'
  rw [← hl, C.turns_equiv F hF, hc, C.turns_sm]
end Forms
end Comparison

/-! ## 48. Production forcing, part 3: coordinates on an independent triple, and the theorems. -/
namespace ProdCo
abbrev Co := Bool × Bool × Bool
def cz : Co := (false, false, false)
def cx (c d : Co) : Co := (xor c.1 d.1, xor c.2.1 d.2.1, xor c.2.2 d.2.2)
def cs (b : Bool) (c : Co) : Co := (b && c.1, b && c.2.1, b && c.2.2)
/-- The comparison of two coordinate vectors, from the three comparisons B(x,y), B(y,z), B(z,x). -/
def gr (gxy gyz gzx : Bool) (c d : Co) : Bool :=
  xor (xor (xor (c.1 && (d.2.1 && gxy)) (c.2.1 && (d.1 && gxy)))
    (xor (c.2.1 && (d.2.2 && gyz)) (c.2.2 && (d.2.1 && gyz))))
    (xor (c.2.2 && (d.1 && gzx)) (c.1 && (d.2.2 && gzx)))
/-- A seven-bit rule with the three edge bits already zero, read in coordinates. -/
def sF (p0 q0 p1 q1 gxy gyz gzx : Bool) (c d : Co) : Co :=
  if c = cz ∨ d = cz ∨ c = d then cz
  else if gr gxy gyz gzx c d = true then cx (cs p1 c) (cs q1 d) else cx (cs p0 c) (cs q0 d)
def sJ (p0 q0 p1 q1 gxy gyz gzx : Bool) (a b c : Co) : Co :=
  let f := sF p0 q0 p1 q1 gxy gyz gzx
  cx (cx (f (f a b) c) (f (f b c) a)) (f (f c a) b)
def ex : Co := (true, false, false)
def ey : Co := (false, true, false)
def ez : Co := (false, false, true)
def exy : Co := (true, true, false)
theorem cx_eq (c d : Co) (h : cx c d = cz) : c = d := by
  obtain ⟨c1, c2, c3⟩ := c; obtain ⟨d1, d2, d3⟩ := d
  revert h; revert c1 c2 c3 d1 d2 d3; decide
/-- The finite core: on x, y silent and z active with x only, the two triples leave silence and produce. -/
theorem two_triples : ∀ p0 q0 p1 q1 : Bool, sJ p0 q0 p1 q1 false false true ex ey ez = cz →
    sJ p0 q0 p1 q1 false false true ex exy ez = cz → p0 = false ∧ q0 = false ∧ p1 = q1 := by decide
end ProdCo
namespace Comparison
open ProdCo
variable {V : Type} (C : Comparison V)
def L (x y z : V) (c : Co) : V := C.add (C.add (C.sm c.1 x) (C.sm c.2.1 y)) (C.sm c.2.2 z)
theorem sm_xor (a b : Bool) (v : V) : C.sm (xor a b) v = C.add (C.sm a v) (C.sm b v) := by
  cases a <;> cases b
  · show C.zero = C.add C.zero C.zero; rw [C.add_zero]
  · show v = C.add C.zero v; rw [C.zero_add']
  · show v = C.add v C.zero; rw [C.add_zero]
  · show C.zero = C.add v v; rw [C.add_self]
theorem L_cx (x y z : V) (c d : Co) : C.L x y z (cx c d) = C.add (C.L x y z c) (C.L x y z d) := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  simp only [L, cx, C.sm_xor]
  ac_rfl
theorem L_cs (x y z : V) (b : Bool) (c : Co) : C.L x y z (cs b c) = C.sm b (C.L x y z c) := by
  cases b
  · show C.add (C.add C.zero C.zero) C.zero = C.zero; rw [C.add_zero, C.add_zero]
  · rfl
theorem L_cz (x y z : V) : C.L x y z cz = C.zero := by
  show C.add (C.add C.zero C.zero) C.zero = C.zero; rw [C.add_zero, C.add_zero]
theorem B_L (x y z : V) (c d : Co) : C.B (C.L x y z c) (C.L x y z d) = gr (C.B x y) (C.B y z) (C.B z x) c d := by
  obtain ⟨c1, c2, c3⟩ := c; obtain ⟨d1, d2, d3⟩ := d
  simp only [L, gr, C.B_add_left, C.B_add_right, C.B_sm_left, C.B_sm_right, C.B_self]
  rw [C.B_symm y x, C.B_symm z y, C.B_symm x z]
  generalize C.B x y = g1; generalize C.B y z = g2; generalize C.B z x = g3
  revert c1 c2 c3 d1 d2 d3 g1 g2 g3; decide
theorem L_inj (x y z : V) (indep : ∀ c, C.L x y z c = C.zero → c = cz) (c d : Co)
    (h : C.L x y z c = C.L x y z d) : c = d :=
  cx_eq c d (indep _ (by rw [C.L_cx, h, C.add_self]))
/-- In coordinates on an independent triple, a rule with zero edges is the coordinate rule. -/
theorem transfer (F : V → V → V) (x y z : V) (p0 q0 p1 q1 : Bool)
    (indep : ∀ c, C.L x y z c = C.zero → c = cz)
    (h0 : ∀ a, F a C.zero = C.zero) (h0' : ∀ a, F C.zero a = C.zero) (hd : ∀ a, F a a = C.zero)
    (r0 : ∀ a b, C.Ind2 a b → C.B a b = false → F a b = C.add (C.sm p0 a) (C.sm q0 b))
    (r1 : ∀ a b, C.Ind2 a b → C.B a b = true → F a b = C.add (C.sm p1 a) (C.sm q1 b)) (c d : Co) :
    F (C.L x y z c) (C.L x y z d) = C.L x y z (sF p0 q0 p1 q1 (C.B x y) (C.B y z) (C.B z x) c d) := by
  unfold sF
  by_cases h : c = cz ∨ d = cz ∨ c = d
  · rw [if_pos h, C.L_cz]
    rcases h with h | h | h
    · rw [h, C.L_cz, h0']
    · rw [h, C.L_cz, h0]
    · rw [h, hd]
  · rw [if_neg h]
    have hc : c ≠ cz := fun e => h (Or.inl e)
    have hd' : d ≠ cz := fun e => h (Or.inr (Or.inl e))
    have hcd : c ≠ d := fun e => h (Or.inr (Or.inr e))
    have i : C.Ind2 (C.L x y z c) (C.L x y z d) :=
      ⟨fun e => hc (indep c e), fun e => hd' (indep d e), fun e => hcd (C.L_inj x y z indep c d e)⟩
    rw [← C.B_L]
    cases hb : C.B (C.L x y z c) (C.L x y z d)
    · simp only [Bool.false_eq_true, if_false]
      rw [r0 _ _ i hb, C.L_cx, C.L_cs, C.L_cs]
    · simp only [if_true]
      rw [r1 _ _ i hb, C.L_cx, C.L_cs, C.L_cs]
theorem L_ex (x y z : V) : C.L x y z ex = x := by
  show C.add (C.add x C.zero) C.zero = x; rw [C.add_zero, C.add_zero]
section Forcing
variable (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
  (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true)
  (hJ : ∀ x y z, C.add (C.add (F (F x y) z) (F (F y z) x)) (F (F z x) y) = C.zero)
include hF nondeg hJ
/-- Cyclic cancellation kills the three edge bits: F(a, 0) = F(0, a) = F(a, a) = 0. -/
theorem edges (a : V) : F a C.zero = C.zero ∧ F C.zero a = C.zero ∧ F a a = C.zero := by
  have h00 := C.form00 F hF nondeg
  by_cases ha : a = C.zero
  · subst ha; exact ⟨h00, h00, h00⟩
  have side : F a C.zero = C.zero ∧ F C.zero a = C.zero := by
    have j := hJ C.zero C.zero a
    rcases C.form_x0 F hF nondeg a ha with h1 | h1 <;> rcases C.form_0y F hF nondeg a ha with h2 | h2
    · exact ⟨h1, h2⟩
    · simp only [h00, h1, h2, C.add_zero, C.zero_add', C.add_self] at j; exact absurd j ha
    · simp only [h00, h1, h2, C.add_zero, C.zero_add', C.add_self] at j; exact absurd j ha
    · simp only [h00, h1, h2, C.add_zero, C.zero_add', C.add_self] at j; exact absurd j ha
  refine ⟨side.1, side.2, ?_⟩
  rcases C.form_xx F hF nondeg a ha with h | h
  · exact h
  · have j := hJ a a a
    simp only [h, C.add_self, C.zero_add'] at j; exact absurd j ha
/-- The Jacobi Dichotomy: in a nondegenerate comparison space with a silent independent pair, an operation that
    respects every turn and cancels cyclically is silence or produce. -/
theorem jacobi_dichotomy (hsil : ∃ x y, C.Ind2 x y ∧ C.B x y = false) :
    (∀ a b, F a b = C.zero) ∨ (∀ a b, F a b = C.prod a b) := by
  obtain ⟨x, y, hxy, hb⟩ := hsil
  obtain ⟨z, hzx, hzy⟩ := C.prescribe nondeg x y hxy.1 hxy.2.1 hxy.2.2 true false
  have izx : C.Ind2 z x := ⟨fun e => (by rw [e, C.B_zero_left] at hzx; cases hzx), hxy.1,
    fun e => (by rw [e, C.B_self] at hzx; cases hzx)⟩
  obtain ⟨p0, q0, hc0⟩ := C.form_pair F hF nondeg x y hxy
  obtain ⟨p1, q1, hc1⟩ := C.form_pair F hF nondeg z x izx
  have r0 : ∀ a b, C.Ind2 a b → C.B a b = false → F a b = C.add (C.sm p0 a) (C.sm q0 b) := fun a b i e =>
    C.pair_invariant F hF nondeg x y a b hxy i (by rw [hb, e]) p0 q0 hc0
  have r1 : ∀ a b, C.Ind2 a b → C.B a b = true → F a b = C.add (C.sm p1 a) (C.sm q1 b) := fun a b i e =>
    C.pair_invariant F hF nondeg z x a b izx i (by rw [hzx, e]) p1 q1 hc1
  have E := C.edges F hF nondeg hJ
  have indep : ∀ c, C.L x y z c = C.zero → c = cz := by
    intro c hc
    obtain ⟨c1, c2, c3⟩ := c
    have k := C.B_L x y z (c1, c2, c3) ex
    rw [hc, C.B_zero_left, hb, C.B_symm y z, hzy, hzx] at k
    have h3 : c3 = false := by revert k; cases c1 <;> cases c2 <;> cases c3 <;> decide
    subst h3
    cases c1 <;> cases c2
    · rfl
    · exfalso; apply hxy.2.1
      have : C.L x y z (false, true, false) = y := by
        show C.add (C.add C.zero y) C.zero = y; rw [C.add_zero, C.zero_add']
      rw [← this, hc]
    · exfalso; apply hxy.1; rw [← C.L_ex x y z, show ex = (true, false, false) from rfl, hc]
    · exfalso; apply hxy.2.2
      apply C.eq_of_add_zero
      have : C.L x y z (true, true, false) = C.add x y := by
        show C.add (C.add x y) C.zero = C.add x y; rw [C.add_zero]
      rw [← this, hc]
  have tr := C.transfer F x y z p0 q0 p1 q1 indep (fun a => (E a).1) (fun a => (E a).2.1) (fun a => (E a).2.2) r0 r1
  have jac : ∀ a b c, sJ p0 q0 p1 q1 (C.B x y) (C.B y z) (C.B z x) a b c = cz := by
    intro a b c
    apply indep
    simp only [sJ, C.L_cx]
    rw [← tr (sF p0 q0 p1 q1 _ _ _ a b) c, ← tr a b, ← tr (sF p0 q0 p1 q1 _ _ _ b c) a, ← tr b c,
      ← tr (sF p0 q0 p1 q1 _ _ _ c a) b, ← tr c a]
    exact hJ _ _ _
  have j1 := jac ex ey ez
  have j2 := jac ex exy ez
  rw [hb, C.B_symm y z, hzy, hzx] at j1 j2
  obtain ⟨e0, e0', e1⟩ := two_triples p0 q0 p1 q1 j1 j2
  subst e0; subst e0'; subst e1
  have pair : ∀ a b, C.Ind2 a b → F a b = C.sm (C.B a b) (C.sm p1 (C.add a b)) := by
    intro a b i
    cases e : C.B a b
    · rw [r0 a b i e]; show C.add C.zero C.zero = C.zero; rw [C.add_zero]
    · rw [r1 a b i e]; cases p1
      · show C.add C.zero C.zero = C.zero; rw [C.add_zero]
      · rfl
  have rest : ∀ a b, ¬ C.Ind2 a b → F a b = C.zero ∧ C.prod a b = C.zero := by
    intro a b ni
    by_cases ea : a = C.zero
    · subst ea; exact ⟨(E b).2.1, by show C.sm (C.B C.zero b) _ = _; rw [C.B_zero_left]; rfl⟩
    by_cases eb : b = C.zero
    · subst eb; exact ⟨(E a).1, by show C.sm (C.B a C.zero) _ = _; rw [C.B_zero_right]; rfl⟩
    by_cases e : a = b
    · subst e; exact ⟨(E a).2.2, by show C.sm (C.B a a) _ = _; rw [C.B_self]; rfl⟩
    exact absurd ⟨ea, eb, e⟩ ni
  cases p1
  · left; intro a b
    by_cases i : C.Ind2 a b
    · rw [pair a b i]; show C.sm _ C.zero = C.zero; cases C.B a b <;> rfl
    · exact (rest a b i).1
  · right; intro a b
    by_cases i : C.Ind2 a b
    · rw [pair a b i]; rfl
    · rw [(rest a b i).1, (rest a b i).2]
/-- The Production Forcing Theorem (DICTIONARY.md row 14). In any nondegenerate comparison space, an operation
    that respects every turn, cancels cyclically and produces at least once a value other than zero and its two
    inputs is produce: F(x, y) = B(x, y)·(x + y). -/
theorem production_forced (hprod : ∃ a b, F a b ≠ C.zero ∧ F a b ≠ a ∧ F a b ≠ b) :
    ∀ a b, F a b = C.prod a b := by
  by_cases hsil : ∃ x y, C.Ind2 x y ∧ C.B x y = false
  · rcases C.jacobi_dichotomy F hF nondeg hJ hsil with h | h
    · obtain ⟨a, b, hab, _, _⟩ := hprod; exact absurd (h a b) hab
    · exact h
  have E := C.edges F hF nondeg hJ
  obtain ⟨u, v, h1, h2, h3⟩ := hprod
  have iuv : C.Ind2 u v := by
    refine ⟨fun e => h1 (by rw [e]; exact (E v).2.1), fun e => h1 (by rw [e]; exact (E u).1),
      fun e => h1 (by rw [e]; exact (E v).2.2)⟩
  have act : ∀ a b, C.Ind2 a b → C.B a b = true := fun a b i => by
    cases e : C.B a b
    · exact absurd ⟨a, b, i, e⟩ hsil
    · rfl
  obtain ⟨c1, c2, hc⟩ := C.form_pair F hF nondeg u v iuv
  have both : c1 = true ∧ c2 = true := by
    cases c1 <;> cases c2
    · exfalso; apply h1; rw [hc]; show C.add C.zero C.zero = C.zero; rw [C.add_zero]
    · exfalso; apply h3; rw [hc]; show C.add C.zero v = v; rw [C.zero_add']
    · exfalso; apply h2; rw [hc]; show C.add u C.zero = u; rw [C.add_zero]
    · exact ⟨rfl, rfl⟩
  obtain ⟨rfl, rfl⟩ := both
  intro a b
  by_cases ea : a = C.zero
  · subst ea; rw [(E b).2.1]; show C.zero = C.sm (C.B C.zero b) _; rw [C.B_zero_left]; rfl
  by_cases eb : b = C.zero
  · subst eb; rw [(E a).1]; show C.zero = C.sm (C.B a C.zero) _; rw [C.B_zero_right]; rfl
  by_cases e : a = b
  · subst e; rw [(E a).2.2]; show C.zero = C.sm (C.B a a) _; rw [C.B_self]; rfl
  have i : C.Ind2 a b := ⟨ea, eb, e⟩
  rw [C.pair_invariant F hF nondeg u v a b iuv i (by rw [act u v iuv, act a b i]) true true hc]
  show C.add a b = C.sm (C.B a b) (C.add a b); rw [act a b i]; rfl
end Forcing
end Comparison

/-! ## 49. The two forcing theorems are sharp. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- The turn is such a symmetry, and it is not the identity. With turn_forced: the unique nonidentity one. -/
theorem turn_exists (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a : V) (ha : a ≠ C.zero) :
    (∀ x y, C.B (C.T a x) (C.T a y) = C.B x y) ∧ (∀ v, ∃ w, C.T a w = v) ∧
    (∀ x, C.B a x = false → C.T a x = x) ∧ (∃ x, C.T a x ≠ x) := by
  refine ⟨C.T_preserves_B a, fun v => ⟨C.T a v, C.T_invol a v⟩, C.turn_keeps a, ?_⟩
  obtain ⟨y, hy⟩ := nondeg a ha
  refine ⟨y, fun e => ha ?_⟩
  unfold T at e; rw [C.B_symm, hy] at e; simp only [if_true] at e
  have e2 := congrArg (C.add y) e
  rwa [← C.add_assoc, C.add_self, C.zero_add'] at e2
/-- Nondegeneracy is needed: a nonzero radical vector r other than a gives a third symmetry fixing a^⊥. -/
theorem turn_needs_nondeg (a r : V) (hr : ∀ v, C.B r v = false) (hr0 : r ≠ C.zero) (hra : r ≠ a) (x0 : V)
    (hx0 : C.B a x0 = true) : let g := fun x => C.add x (C.sm (C.B a x) r)
    (∀ x y, C.B (g x) (g y) = C.B x y) ∧ (∀ v, ∃ w, g w = v) ∧ (∀ x, C.B a x = false → g x = x) ∧
    g x0 ≠ x0 ∧ g x0 ≠ C.T a x0 := by
  intro g
  have hr' : ∀ v, C.B v r = false := fun v => by rw [C.B_symm]; exact hr v
  have gg : ∀ x, g (g x) = x := fun x => by
    show C.add (C.add x (C.sm (C.B a x) r)) (C.sm (C.B a (C.add x (C.sm (C.B a x) r))) r) = x
    rw [C.B_add_right, C.B_sm_right, hr' a]
    simp only [Bool.and_false, Bool.xor_false]
    rw [C.add_assoc, C.add_self, C.add_zero]
  refine ⟨fun x y => ?_, fun v => ⟨g v, gg v⟩, fun x hx => ?_, ?_, ?_⟩
  · show C.B (C.add x (C.sm (C.B a x) r)) (C.add y (C.sm (C.B a y) r)) = C.B x y
    simp only [C.B_add_left, C.B_add_right, C.B_sm_left, C.B_sm_right, hr, hr', Bool.and_false, Bool.xor_false]
  · show C.add x (C.sm (C.B a x) r) = x; rw [hx]; exact C.add_zero x
  · show C.add x0 (C.sm (C.B a x0) r) ≠ x0
    rw [hx0]; intro e
    have e2 := congrArg (C.add x0) e
    rw [← C.add_assoc, C.add_self, C.zero_add'] at e2; exact hr0 e2
  · show C.add x0 (C.sm (C.B a x0) r) ≠ C.T a x0
    unfold T; rw [hx0]; simp only [if_true]; intro e
    have e2 := congrArg (C.add x0) e
    rw [← C.add_assoc, ← C.add_assoc, C.add_self, C.zero_add', C.zero_add'] at e2; exact hra e2
/-- Without productivity: silence respects every turn and cancels cyclically, and it never produces. -/
theorem silence_survives : let G : V → V → V := fun _ _ => C.zero
    (∀ a x y, G (C.T a x) (C.T a y) = C.T a (G x y)) ∧
    (∀ x y z, C.add (C.add (G (G x y) z) (G (G y z) x)) (G (G z x) y) = C.zero) ∧ ¬ ∃ a b, G a b ≠ C.zero := by
  intro G
  refine ⟨fun a _ _ => (C.T_zero a).symm, fun _ _ _ => ?_, fun ⟨_, _, h⟩ => h rfl⟩
  show C.add (C.add C.zero C.zero) C.zero = C.zero; rw [C.add_zero, C.add_zero]
/-- Without cyclic cancellation: the plain sum respects every turn and produces, but it does not cancel. -/
theorem sum_survives_but_fails (x y : V) (hxy : C.Ind2 x y) :
    (∀ a u v, C.add (C.T a u) (C.T a v) = C.T a (C.add u v)) ∧
    (C.add x y ≠ C.zero ∧ C.add x y ≠ x ∧ C.add x y ≠ y) ∧
    C.add (C.add (C.add (C.add x x) x) (C.add (C.add x x) x)) (C.add (C.add x x) x) ≠ C.zero := by
  refine ⟨fun a u v => (C.T_linear a u v).symm, ⟨C.add_ne_zero x y hxy.2.2, fun e => hxy.2.1 ?_, fun e => hxy.1 ?_⟩, ?_⟩
  · have e2 := congrArg (C.add x) e; rwa [← C.add_assoc, C.add_self, C.zero_add'] at e2
  · have e2 := congrArg (fun w => C.add w y) e
    simp only at e2; rwa [C.add_assoc, C.add_self, C.add_zero] at e2
  · rw [C.add_self, C.zero_add', C.add_self, C.zero_add']; exact hxy.1
section Seven
variable (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
  (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true)
include hF nondeg
/-- Every operation that respects every turn is fixed by seven bits: at most 2^3 · 4^2 = 128 operations. -/
theorem seven_bits : F C.zero C.zero = C.zero ∧
    (∃ al : Bool, ∀ a, a ≠ C.zero → F a C.zero = C.sm al a) ∧
    (∃ be : Bool, ∀ a, a ≠ C.zero → F C.zero a = C.sm be a) ∧
    (∃ ga : Bool, ∀ a, a ≠ C.zero → F a a = C.sm ga a) ∧
    (∃ p q : Bool, ∀ a b, C.Ind2 a b → C.B a b = false → F a b = C.add (C.sm p a) (C.sm q b)) ∧
    (∃ p q : Bool, ∀ a b, C.Ind2 a b → C.B a b = true → F a b = C.add (C.sm p a) (C.sm q b)) := by
  have bit : ∀ (v w : V), (w = C.zero ∨ w = v) → ∃ c : Bool, w = C.sm c v := fun v w h => by
    rcases h with h | h
    · exact ⟨false, h⟩
    · exact ⟨true, h⟩
  have one : ∀ (G : V → V) (inv : ∀ a a' c, a ≠ C.zero → a' ≠ C.zero → G a = C.sm c a → G a' = C.sm c a')
      (fm : ∀ a, a ≠ C.zero → G a = C.zero ∨ G a = a), ∃ c : Bool, ∀ a, a ≠ C.zero → G a = C.sm c a := by
    intro G inv fm
    by_cases h : ∃ a0, a0 ≠ C.zero
    · obtain ⟨a0, h0⟩ := h
      obtain ⟨c, hc⟩ := bit a0 (G a0) (fm a0 h0)
      exact ⟨c, fun a ha => inv a0 a c h0 ha hc⟩
    · exact ⟨false, fun a ha => absurd ⟨a, ha⟩ h⟩
  have two : ∀ b : Bool, ∃ p q : Bool, ∀ a a', C.Ind2 a a' → C.B a a' = b →
      F a a' = C.add (C.sm p a) (C.sm q a') := by
    intro b
    by_cases h : ∃ u v, C.Ind2 u v ∧ C.B u v = b
    · obtain ⟨u, v, i, e⟩ := h
      obtain ⟨p, q, hc⟩ := C.form_pair F hF nondeg u v i
      exact ⟨p, q, fun a a' i' e' => C.pair_invariant F hF nondeg u v a a' i i' (by rw [e, e']) p q hc⟩
    · exact ⟨false, false, fun a a' i e => absurd ⟨a, a', i, e⟩ h⟩
  exact ⟨C.form00 F hF nondeg,
    one (fun a => F a C.zero) (fun a a' c h h' => C.x0_invariant F hF nondeg a a' h h' c) (C.form_x0 F hF nondeg),
    one (fun a => F C.zero a) (fun a a' c h h' => C.y0_invariant F hF nondeg a a' h h' c) (C.form_0y F hF nondeg),
    one (fun a => F a a) (fun a a' c h h' => C.xx_invariant F hF nondeg a a' h h' c) (C.form_xx F hF nondeg),
    two false, two true⟩
end Seven
end Comparison

/-! ## 50. The braid is forced (DICTIONARY.md row 13: "Effect-preserving passage R(a,x) = (T_a(x), a)"). -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- With a separating comparison, a turn determines its vector. -/
theorem turns_determine (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (y w : V)
    (h : ∀ v, C.T y v = C.T w v) : y = w := by
  have half : ∀ y w : V, (∀ v, C.T y v = C.T w v) → y ≠ C.zero → y = w := by
    intro y w h hy
    obtain ⟨v, hv⟩ := nondeg y hy
    have e := h v
    unfold T at e; rw [C.B_symm, hv] at e; simp only [if_true] at e
    cases hw : C.B w v
    · rw [hw] at e; simp only [Bool.false_eq_true, if_false] at e
      have e2 := congrArg (C.add v) e
      rw [← C.add_assoc, C.add_self, C.zero_add'] at e2; exact absurd e2 hy
    · rw [hw] at e; simp only [if_true] at e
      have e2 := congrArg (C.add v) e
      rwa [← C.add_assoc, ← C.add_assoc, C.add_self, C.zero_add', C.zero_add'] at e2
  by_cases hy : y = C.zero
  · by_cases hw : w = C.zero
    · rw [hy, hw]
    · exact (half w y (fun v => (h v).symm) hw).symm
  · exact half y w h hy
/-- The braid is forced: the only y with T_y T_a = T_a T_x is y = T_a(x). -/
theorem braid_forced (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a x y : V)
    (h : ∀ v, C.T y (C.T a v) = C.T a (C.T x v)) : y = C.T a x := by
  apply C.turns_determine nondeg
  intro v
  have e := h (C.T a v)
  rw [C.T_invol] at e
  rw [e, ← C.conj]
/-- And it works: T_{T_a x} T_a = T_a T_x. -/
theorem braid_works (a x v : V) : C.T (C.T a x) (C.T a v) = C.T a (C.T x v) := by
  rw [← C.conj, C.T_invol]
end Comparison

/-! ## 51. The converse of row 27: a probe list S covers the commutation target B(w, ·) only if w is in
    span(S) + rad(B). With row 27 this is S^⊥⊥ = span(S) + rad(B) for every comparison space and every finite S,
    with no dimension count. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem perp_perp_span (l : List V) : ∀ w, (∀ z, (∀ s ∈ l, C.B s z = false) → C.B w z = false) →
    ∃ l', (∀ s ∈ l', s ∈ l) ∧ ∀ x, C.B (C.add (C.sumList l') w) x = false := by
  induction l with
  | nil =>
    intro w hw
    refine ⟨[], fun _ h => (by cases h), fun x => ?_⟩
    show C.B (C.add C.zero w) x = false; rw [C.zero_add']; exact hw x (fun _ h => (by cases h))
  | cons s l ih =>
    intro w hw
    by_cases hs : ∀ z, (∀ s' ∈ l, C.B s' z = false) → C.B s z = false
    · have hw' : ∀ z, (∀ s' ∈ l, C.B s' z = false) → C.B w z = false := fun z hz => hw z fun t ht => by
        rcases List.mem_cons.mp ht with e | h'
        · rw [e]; exact hs z hz
        · exact hz t h'
      obtain ⟨l', h1, h2⟩ := ih w hw'
      exact ⟨l', fun t ht => List.mem_cons_of_mem s (h1 t ht), h2⟩
    · obtain ⟨z0, hz0, hsz0⟩ : ∃ z0, (∀ s' ∈ l, C.B s' z0 = false) ∧ C.B s z0 = true :=
        Classical.byContradiction fun hn => hs fun z hz => by
          cases e : C.B s z
          · rfl
          · exact absurd ⟨z, hz, e⟩ hn
      have hw' : ∀ z, (∀ s' ∈ l, C.B s' z = false) → C.B (C.add w (C.sm (C.B w z0) s)) z = false := by
        intro z hz
        have k := hw (C.add z (C.sm (C.B s z) z0)) fun t ht => by
          rcases List.mem_cons.mp ht with e | h'
          · rw [e, C.B_add_right, C.B_sm_right, hsz0]; cases C.B s z <;> rfl
          · rw [C.B_add_right, C.B_sm_right, hz t h', hz0 t h']; cases C.B s z <;> rfl
        rw [C.B_add_right, C.B_sm_right] at k
        rw [C.B_add_left, C.B_sm_left]
        revert k; cases C.B w z <;> cases C.B s z <;> cases C.B w z0 <;> simp
      obtain ⟨l', h1, h2⟩ := ih _ hw'
      have : Std.Associative C.add := ⟨C.add_assoc⟩
      have : Std.Commutative C.add := ⟨C.add_comm⟩
      cases hb : C.B w z0
      · refine ⟨l', fun t ht => List.mem_cons_of_mem s (h1 t ht), fun x => ?_⟩
        have := h2 x; rw [hb] at this
        rwa [show C.sm false s = C.zero from rfl, C.add_zero] at this
      · refine ⟨s :: l', fun t ht => ?_, fun x => ?_⟩
        · rcases List.mem_cons.mp ht with e | h'
          · rw [e]; exact List.mem_cons_self s l
          · exact List.mem_cons_of_mem s (h1 t h')
        · have := h2 x; rw [hb] at this
          rw [show C.sm true s = s from rfl] at this
          rw [show C.add (C.sumList (s :: l')) w = C.add (C.sumList l') (C.add w s) by
            show C.add (C.add s (C.sumList l')) w = _; ac_rfl]
          exact this
/-- The Double-Perp Theorem for commutation records: for every comparison space and every finite probe list l,
    l recovers the target B(w, ·) exactly when w = (a sum of probes) + (a radical element). -/
theorem commutation_covers_iff (l : List V) (w : V) :
    (∀ v v', (∀ s ∈ l, C.B s v = C.B s v') → C.B w v = C.B w v') ↔
    ∃ l', (∀ s ∈ l', s ∈ l) ∧ ∃ r, (∀ x, C.B r x = false) ∧ w = C.add (C.sumList l') r := by
  constructor
  · intro h
    obtain ⟨l', h1, h2⟩ := C.perp_perp_span l w fun z hz => by
      have := h z C.zero fun s hs => by rw [hz s hs, C.B_zero_right]
      rw [C.B_zero_right] at this; exact this
    refine ⟨l', h1, C.add (C.sumList l') w, h2, ?_⟩
    rw [← C.add_assoc, C.add_self, C.zero_add']
  · intro ⟨l', h1, r, hr, e⟩ v v' hv
    rw [e]
    exact C.span_plus_radical_recovers (fun s => s ∈ l) l' h1 r hr v v' hv
end Comparison

/-! ## 52. `change` is the only paid word, up to free words (DICTIONARY.md row 10: "Nonlinear crossing"). Every two-input
    gate that is not affine is AND with free `other` and constants on its inputs and output, and AND is that gate the
    same way. So a cost that counts one nonlinear gate counts every nonlinear gate the same. -/
namespace ChangeForced
def Affine2 (g : Bool → Bool → Bool) : Prop := ∃ p q r : Bool, ∀ x y, g x y = xor (xor (p && x) (q && y)) r
theorem table_core : ∀ t0 t1 t2 t3 : Bool,
    let g := fun x y : Bool => if x then (if y then t3 else t2) else (if y then t1 else t0)
    (¬ ∃ p q r : Bool, ∀ x y : Bool, g x y = xor (xor (p && x) (q && y)) r) →
    (∃ a b c : Bool, ∀ x y : Bool, g x y = xor ((xor x a) && (xor y b)) c) ∧
    (∃ a b c : Bool, ∀ x y : Bool, (x && y) = xor (g (xor x a) (xor y b)) c) := by decide
theorem table_eq (g : Bool → Bool → Bool) (x y : Bool) :
    g x y = (if x then (if y then g true true else g true false) else (if y then g false true else g false false)) := by
  cases x <;> cases y <;> rfl
/-- The Change Forcing Theorem. -/
theorem change_forced (g : Bool → Bool → Bool) (h : ¬ Affine2 g) :
    (∃ a b c : Bool, ∀ x y : Bool, g x y = xor ((xor x a) && (xor y b)) c) ∧
    (∃ a b c : Bool, ∀ x y : Bool, (x && y) = xor (g (xor x a) (xor y b)) c) := by
  have k := table_core (g false false) (g false true) (g true false) (g true true)
  simp only [← table_eq g] at k
  exact k h
/-- And AND itself is not affine, so the paid word is needed. -/
theorem and_not_affine : ¬ Affine2 (fun x y => x && y) := by
  unfold Affine2; decide
end ChangeForced

/-! ## 53. Bilinearity is forced by compositionality. If the comparison of a fused profile s ⊕ t with u is some fixed
    function f of the two parts' comparisons, and the empty profile is silent, then f is XOR wherever it is used: the
    comparison is additive in each argument. -/
namespace BilinearForced
theorem bilinear_forced {P : Type} (add : P → P → P) (zero : P) (add_comm : ∀ s t, add s t = add t s)
    (add_zero : ∀ s, add s zero = s) (add_self : ∀ s, add s s = zero) (B : P → P → Bool)
    (B_zero : ∀ u, B zero u = false) (f : Bool → Bool → Bool) (hf : ∀ s t u, B (add s t) u = f (B s u) (B t u)) :
    ∀ s t u, B (add s t) u = xor (B s u) (B t u) := by
  intro s t u
  rw [hf]
  have r0 : ∀ v, f (B v u) false = B v u := fun v => by rw [← B_zero u, ← hf, add_zero]
  cases hs : B s u <;> cases ht : B t u
  · have := r0 s; rw [hs] at this; exact this
  · have := hf zero t u; rw [add_comm, add_zero, B_zero, ht] at this; exact this.symm
  · have := r0 s; rw [hs] at this; exact this
  · have := hf s s u; rw [add_self, B_zero, hs] at this; exact this.symm
/-- The premise is used. On two bits with componentwise XOR, the reading "s is not zero" is silent on 0 but is not
    additive: 1 ⊕ 2 reads 1 while 1 and 2 each read 1. It is not compositional either, since 1 ⊕ 1 reads 0. -/
theorem compositional_needed : ¬ ∀ s t : Fin 4, decide (Nat.xor s.val t.val ≠ 0) = xor (decide (s.val ≠ 0)) (decide (t.val ≠ 0)) := by
  intro h; have := h 1 2; revert this; decide
end BilinearForced

/-! ## 54. Exactly 128 → 56 → 1. The seven-bit rules are turn-respecting and pairwise different, and a rule produces
    exactly when one pair kind has both bits set: 56 of the 128. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
open Classical in
/-- The rule with bits α, β, γ (edges) and (p0, q0), (p1, q1) (silent and active independent pairs). -/
noncomputable def rule7 (al be ga p0 q0 p1 q1 : Bool) (x y : V) : V :=
  if x = C.zero then (if y = C.zero then C.zero else C.sm be y)
  else if y = C.zero then C.sm al x
  else if x = y then C.sm ga x
  else if C.B x y = true then C.add (C.sm p1 x) (C.sm q1 y) else C.add (C.sm p0 x) (C.sm q0 y)
theorem T_eq_zero_iff (a x : V) : C.T a x = C.zero ↔ x = C.zero :=
  ⟨fun h => Classical.byContradiction fun hx => C.T_ne_zero a x hx h, fun h => by rw [h, C.T_zero]⟩
theorem T_eq_iff (a x y : V) : C.T a x = C.T a y ↔ x = y :=
  ⟨fun h => by have := congrArg (C.T a) h; rwa [C.T_invol, C.T_invol] at this, fun h => by rw [h]⟩
/-- Every seven-bit rule respects every turn. -/
theorem rule7_turns (al be ga p0 q0 p1 q1 : Bool) (a x y : V) :
    C.rule7 al be ga p0 q0 p1 q1 (C.T a x) (C.T a y) = C.T a (C.rule7 al be ga p0 q0 p1 q1 x y) := by
  unfold rule7
  by_cases hx : x = C.zero
  · rw [if_pos ((C.T_eq_zero_iff a x).mpr hx), if_pos hx]
    by_cases hy : y = C.zero
    · rw [if_pos ((C.T_eq_zero_iff a y).mpr hy), if_pos hy, C.T_zero]
    · rw [if_neg (fun h => hy ((C.T_eq_zero_iff a y).mp h)), if_neg hy, C.T_sm]
  rw [if_neg (fun h => hx ((C.T_eq_zero_iff a x).mp h)), if_neg hx]
  by_cases hy : y = C.zero
  · rw [if_pos ((C.T_eq_zero_iff a y).mpr hy), if_pos hy, C.T_sm]
  rw [if_neg (fun h => hy ((C.T_eq_zero_iff a y).mp h)), if_neg hy]
  by_cases hxy : x = y
  · rw [if_pos ((C.T_eq_iff a x y).mpr hxy), if_pos hxy, C.T_sm]
  rw [if_neg (fun h => hxy ((C.T_eq_iff a x y).mp h)), if_neg hxy, C.T_preserves_B]
  cases C.B x y
  · simp only [Bool.false_eq_true, if_false]; rw [C.T_linear, C.T_sm, C.T_sm]
  · simp only [if_true]; rw [C.T_linear, C.T_sm, C.T_sm]
theorem sm_inj (b b' : Bool) (v : V) (hv : v ≠ C.zero) (h : C.sm b v = C.sm b' v) : b = b' := by
  cases b <;> cases b'
  · rfl
  · exact absurd h.symm hv
  · exact absurd h hv
  · rfl
theorem lin2_zero (u v : V) (i : C.Ind2 u v) (c1 c2 : Bool) (h : C.add (C.sm c1 u) (C.sm c2 v) = C.zero) :
    c1 = false ∧ c2 = false := by
  cases c1 <;> cases c2
  · exact ⟨rfl, rfl⟩
  · exfalso; apply i.2.1; rw [← h]; show v = C.add C.zero v; rw [C.zero_add']
  · exfalso; apply i.1; rw [← h]; show u = C.add u C.zero; rw [C.add_zero]
  · exfalso; exact i.2.2 (C.eq_of_add_zero u v h)
theorem coeff_unique (u v : V) (i : C.Ind2 u v) (p q p' q' : Bool)
    (h : C.add (C.sm p u) (C.sm q v) = C.add (C.sm p' u) (C.sm q' v)) : p = p' ∧ q = q' := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  have z : C.add (C.sm (xor p p') u) (C.sm (xor q q') v) = C.zero := by
    rw [C.sm_xor, C.sm_xor]
    have e : C.add (C.add (C.sm p u) (C.sm p' u)) (C.add (C.sm q v) (C.sm q' v)) =
        C.add (C.add (C.sm p u) (C.sm q v)) (C.add (C.sm p' u) (C.sm q' v)) := by ac_rfl
    rw [e, h, C.add_self]
  obtain ⟨h1, h2⟩ := C.lin2_zero u v i _ _ z
  constructor
  · revert h1; cases p <;> cases p' <;> simp
  · revert h2; cases q <;> cases q' <;> simp
/-- The 128 rules are pairwise different once the space has a silent and an active independent pair. -/
theorem rule7_inj (u v u' v' : V) (i0 : C.Ind2 u v) (b0 : C.B u v = false) (i1 : C.Ind2 u' v') (b1 : C.B u' v' = true)
    (al be ga p0 q0 p1 q1 al' be' ga' p0' q0' p1' q1' : Bool)
    (h : ∀ x y, C.rule7 al be ga p0 q0 p1 q1 x y = C.rule7 al' be' ga' p0' q0' p1' q1' x y) :
    al = al' ∧ be = be' ∧ ga = ga' ∧ p0 = p0' ∧ q0 = q0' ∧ p1 = p1' ∧ q1 = q1' := by
  have hu := i0.1
  have ea := h u C.zero; have eb := h C.zero u; have eg := h u u; have e0 := h u v; have e1 := h u' v'
  simp only [rule7, if_pos rfl, if_neg hu, if_true, if_neg i0.2.1, if_neg i0.2.2, b0, if_neg i1.1,
    if_neg i1.2.1, if_neg i1.2.2, b1, Bool.false_eq_true, if_false] at ea eb eg e0 e1
  obtain ⟨r1, r2⟩ := C.coeff_unique u v i0 _ _ _ _ e0
  obtain ⟨r3, r4⟩ := C.coeff_unique u' v' i1 _ _ _ _ e1
  exact ⟨C.sm_inj _ _ u hu ea, C.sm_inj _ _ u hu eb, C.sm_inj _ _ u hu eg, r1, r2, r3, r4⟩
/-- A rule produces exactly when a pair kind that occurs has both bits set. -/
theorem rule7_productive (al be ga p0 q0 p1 q1 : Bool) :
    (∃ a b, C.rule7 al be ga p0 q0 p1 q1 a b ≠ C.zero ∧ C.rule7 al be ga p0 q0 p1 q1 a b ≠ a ∧
      C.rule7 al be ga p0 q0 p1 q1 a b ≠ b) ↔
    ((p0 && q0) = true ∧ ∃ u v, C.Ind2 u v ∧ C.B u v = false) ∨ ((p1 && q1) = true ∧ ∃ u v, C.Ind2 u v ∧ C.B u v = true) := by
  have sumok : ∀ u v, C.Ind2 u v → C.add u v ≠ C.zero ∧ C.add u v ≠ u ∧ C.add u v ≠ v := fun u v i =>
    (C.sum_survives_but_fails u v i).2.1
  constructor
  · intro ⟨a, b, h1, h2, h3⟩
    unfold rule7 at h1 h2 h3
    by_cases ha : a = C.zero
    · rw [if_pos ha] at h1 h3; exfalso
      by_cases hb : b = C.zero
      · rw [if_pos hb] at h1; exact h1 rfl
      · rw [if_neg hb] at h1 h3; cases be
        · exact h1 rfl
        · exact h3 rfl
    rw [if_neg ha] at h1 h2 h3
    by_cases hb : b = C.zero
    · rw [if_pos hb] at h1 h2; exfalso; cases al
      · exact h1 rfl
      · exact h2 rfl
    rw [if_neg hb] at h1 h2 h3
    by_cases hab : a = b
    · rw [if_pos hab] at h1 h2; exfalso; cases ga
      · exact h1 rfl
      · exact h2 rfl
    rw [if_neg hab] at h1 h2 h3
    have i : C.Ind2 a b := ⟨ha, hb, hab⟩
    have both : ∀ p q : Bool, C.add (C.sm p a) (C.sm q b) ≠ C.zero → C.add (C.sm p a) (C.sm q b) ≠ a →
        C.add (C.sm p a) (C.sm q b) ≠ b → (p && q) = true := fun p q k1 k2 k3 => by
      cases p <;> cases q
      · exact absurd (by show C.add C.zero C.zero = C.zero; rw [C.add_zero]) k1
      · exact absurd (by show C.add C.zero b = b; rw [C.zero_add']) k3
      · exact absurd (by show C.add a C.zero = a; rw [C.add_zero]) k2
      · rfl
    cases e : C.B a b
    · rw [e] at h1 h2 h3; simp only [Bool.false_eq_true, if_false] at h1 h2 h3
      exact Or.inl ⟨both p0 q0 h1 h2 h3, a, b, i, e⟩
    · rw [e] at h1 h2 h3; simp only [if_true] at h1 h2 h3
      exact Or.inr ⟨both p1 q1 h1 h2 h3, a, b, i, e⟩
  · intro h
    rcases h with ⟨hpq, u, v, i, e⟩ | ⟨hpq, u, v, i, e⟩
    all_goals
      have hp : _ := Bool.and_eq_true _ _ ▸ hpq
      refine ⟨u, v, ?_⟩
      have val : C.rule7 al be ga p0 q0 p1 q1 u v = C.add u v := by
        unfold rule7
        rw [if_neg i.1, if_neg i.2.1, if_neg i.2.2, e]
        first
        | (simp only [Bool.false_eq_true, if_false]; rw [hp.1, hp.2]; rfl)
        | (simp only [if_true]; rw [hp.1, hp.2]; rfl)
      rw [val]; exact sumok u v i
/-- And every turn-respecting operation is one of them, at every point. -/
theorem rule7_complete (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
    (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) :
    ∃ al be ga p0 q0 p1 q1 : Bool, ∀ x y, F x y = C.rule7 al be ga p0 q0 p1 q1 x y := by
  obtain ⟨h00, ⟨al, hal⟩, ⟨be, hbe⟩, ⟨ga, hga⟩, ⟨p0, q0, h0⟩, ⟨p1, q1, h1⟩⟩ := C.seven_bits F hF nondeg
  refine ⟨al, be, ga, p0, q0, p1, q1, fun x y => ?_⟩
  unfold rule7
  by_cases hx : x = C.zero
  · rw [if_pos hx]
    by_cases hy : y = C.zero
    · rw [if_pos hy, hx, hy, h00]
    · rw [if_neg hy, hx, hbe y hy]
  · rw [if_neg hx]
    by_cases hy : y = C.zero
    · rw [if_pos hy, hy, hal x hx]
    · rw [if_neg hy]
      by_cases hxy : x = y
      · rw [if_pos hxy, ← hxy, hga x hx]
      · rw [if_neg hxy]
        cases e : C.B x y
        · simp only [Bool.false_eq_true, if_false]; exact h0 x y ⟨hx, hy, hxy⟩ e
        · simp only [if_true]; exact h1 x y ⟨hx, hy, hxy⟩ e
end Comparison
namespace Count7
def bits7 : List (Bool × Bool × Bool × Bool × Bool × Bool × Bool) :=
  [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].flatMap fun c =>
  [false, true].flatMap fun d => [false, true].flatMap fun e => [false, true].flatMap fun f =>
  [false, true].map fun g => (a, b, c, d, e, f, g)
set_option maxRecDepth 20000 in
/-- 128 patterns, of which 56 have a pair kind with both bits set. -/
theorem count : bits7.length = 128 ∧
    (bits7.filter fun P => (P.2.2.2.1 && P.2.2.2.2.1) || (P.2.2.2.2.2.1 && P.2.2.2.2.2.2)).length = 56 := by decide
end Count7

/-! ## 55. Premise 2 removed: compositionality and bilinearity follow from the price of `compare`. The dictionary prices
    `compare` at 0 paid changes (row 08). With one side fixed as the anchor, the reading of the other side is then a
    formula of free words only: bits, reads and `other`. Such a formula is affine (`free_affine`). With the symmetry and
    self-silence the dictionary states, and names carrying only equality (row 02), the wire comparison is silence or
    the parity of shared endpoints: no bilinearity, compositionality or silence of the empty profile is assumed. -/
namespace FreeCompare
/-- The dictionary's formula words (rows 06, 07, 09, 10). -/
inductive Fm where
  | bit (b : Bool)
  | read (i : Nat)
  | other (p q : Fm)
  | change (p q : Fm)
/-- Paid `change` cost (rows 09 and 10: `other` costs 0, `change` costs 1). -/
def Fm.cost : Fm → Nat
  | .bit _ => 0
  | .read _ => 0
  | .other p q => p.cost + q.cost
  | .change p q => p.cost + q.cost + 1
def Fm.eval (v : Nat → Bool) : Fm → Bool
  | .bit b => b
  | .read i => v i
  | .other p q => xor (p.eval v) (q.eval v)
  | .change p q => p.eval v && q.eval v
/-- A formula with no paid change is affine. -/
theorem free_affine (φ : Fm) (h : φ.cost = 0) (v w : Nat → Bool) :
    φ.eval (vplus v w) = xor (xor (φ.eval v) (φ.eval w)) (φ.eval (fun _ => false)) := by
  induction φ with
  | bit b => show b = xor (xor b b) b; cases b <;> rfl
  | read i => show xor (v i) (w i) = xor (xor (v i) (w i)) false; cases v i <;> cases w i <;> rfl
  | other p q ihp ihq =>
    simp only [Fm.cost] at h
    have hp : p.cost = 0 := by omega
    have hq : q.cost = 0 := by omega
    show xor (p.eval (vplus v w)) (q.eval (vplus v w)) = _
    rw [ihp hp, ihq hq]; simp only [Fm.eval]
    cases p.eval v <;> cases p.eval w <;> cases q.eval v <;> cases q.eval w <;>
      cases p.eval (fun _ => false) <;> cases q.eval (fun _ => false) <;> rfl
  | change p q _ _ => simp only [Fm.cost] at h; omega
theorem swap_zero (a b : Nat) : swapv a b (fun _ => false) = (fun _ => false) := funext fun _ => rfl
theorem wire21 : wire 2 1 = vplus (wire 0 2) (wire 0 1) := by
  funext k; simp only [wire, vplus]
  cases decide (k = 0) <;> cases decide (k = 2) <;> cases decide (k = 1) <;> rfl
theorem swap02 : swapv 0 2 (wire 0 1) = wire 2 1 := by
  funext k; simp only [swapv, wire]
  by_cases h0 : k = 0
  · subst h0; rfl
  · by_cases h2 : k = 2
    · subst h2; rfl
    · rw [if_neg h0, if_neg h2]; simp [h0, h2]
/-- The Free Comparison Theorem on wires. -/
theorem free_wire_forms (n : Nat) (hn : 3 ≤ n) (f : (Nat → Bool) → (Nat → Bool) → Bool)
    (price : ∀ u, EvenIn n u → ∃ φ : Fm, φ.cost = 0 ∧ ∀ v, EvenIn n v → f u v = φ.eval v)
    (symm : ∀ u v, EvenIn n u → EvenIn n v → f u v = f v u)
    (self : ∀ u, EvenIn n u → f u u = false)
    (names : ∀ a b u v, a < n → b < n → EvenIn n u → EvenIn n v → f (swapv a b u) (swapv a b v) = f u v) :
    (∀ u v, EvenIn n u → EvenIn n v → f u v = false) ∨
    (∀ u v, EvenIn n u → EvenIn n v → f u v = xs (List.range n) (fun k => u k && v k)) := by
  have E0 := even_zero n
  have aff : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w →
      f u (vplus v w) = xor (xor (f u v) (f u w)) (f u (fun _ => false)) := by
    intro u v w hu hv hw
    obtain ⟨φ, hc, hφ⟩ := price u hu
    rw [hφ _ (even_plus n v w hv hw), hφ v hv, hφ w hw, hφ _ E0, free_affine φ hc]
  -- the comparison with the empty profile
  let lam := fun u => f u (fun _ => false)
  have lam_add : ∀ u v, EvenIn n u → EvenIn n v → lam (vplus u v) = xor (lam u) (lam v) := by
    intro u v hu hv
    show f (vplus u v) _ = xor (f u _) (f v _)
    rw [symm _ _ (even_plus n u v hu hv) E0, aff _ u v E0 hu hv, self _ E0, symm _ u E0 hu, symm _ v E0 hv]
    cases f u (fun _ => false) <;> cases f v (fun _ => false) <;> rfl
  have lam_swap : ∀ a b u, a < n → b < n → EvenIn n u → lam (swapv a b u) = lam u := by
    intro a b u ha hb hu
    show f (swapv a b u) _ = f u _
    rw [← swap_zero a b]; exact names a b u _ ha hb hu E0
  have w01 : lam (wire 0 1) = false := by
    have e1 := lam_swap 0 2 (wire 0 1) (by omega) (by omega) (even_wire n 0 1 (by omega) (by omega))
    rw [swap02, wire21, lam_add _ _ (even_wire n 0 2 (by omega) (by omega)) (even_wire n 0 1 (by omega) (by omega))] at e1
    have e2 := lam_swap 1 2 (wire 0 1) (by omega) (by omega) (even_wire n 0 1 (by omega) (by omega))
    rw [swap_wire_move 1 2 (by omega) (by omega) (by omega)] at e2
    rw [e2] at e1; revert e1; cases lam (wire 0 1) <;> simp
  have wi : ∀ i, i < n → i ≠ 0 → lam (wire 0 i) = false := by
    intro i hi h0
    by_cases h1 : i = 1
    · rw [h1]; exact w01
    · have := lam_swap 1 i (wire 0 1) (by omega) hi (even_wire n 0 1 (by omega) (by omega))
      rw [swap_wire_move 1 i (by omega) h0 (fun e => h1 e.symm)] at this
      rw [this]; exact w01
  have lam_sum : ∀ L : List Nat, (∀ i ∈ L, i < n ∧ i ≠ 0) → lam (vsumL L) = false := by
    intro L hL
    induction L with
    | nil => show f _ _ = false; exact self _ E0
    | cons i L ih =>
      have hi := hL i (List.mem_cons_self i L)
      have hL' : ∀ j ∈ L, j < n ∧ j ≠ 0 := fun j hj => hL j (List.mem_cons_of_mem i hj)
      show lam (vplus (wire 0 i) (vsumL L)) = false
      rw [lam_add _ _ (even_wire n 0 i (by omega) hi.1) (even_vsumL n (by omega) L fun j hj => (hL' j hj).1),
        wi i hi.1 hi.2, ih hL']; rfl
  have lam0 : ∀ u, EvenIn n u → lam u = false := by
    intro u hu
    rw [decomp n (by omega) u hu]
    exact lam_sum _ fun i hi => by
      have := (List.mem_filter.mp hi).1; exact (nz_mem n i).mp this
  have hr : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f w (vplus u v) = xor (f w u) (f w v) := by
    intro u v w hu hv hw
    rw [aff w u v hw hu hv]
    have : f w (fun _ => false) = false := lam0 w hw
    rw [this]; cases f w u <;> cases f w v <;> rfl
  have hl : ∀ u v w, EvenIn n u → EvenIn n v → EvenIn n w → f (vplus u v) w = xor (f u w) (f v w) := by
    intro u v w hu hv hw
    rw [symm _ _ (even_plus n u v hu hv) hw, hr u v w hu hv hw, symm w u hw hu, symm w v hw hv]
  exact wire_forms n hn f hl hr self fun a b u v _ ha _ hb hu hv => names a b u v ha hb hu hv
/-- Both laws have price 0: for a fixed anchor u, the dot product with u is a formula of `other` and reads. -/
def dotFm (u : Nat → Bool) : List Nat → Fm
  | [] => .bit false
  | k :: L => if u k then .other (.read k) (dotFm u L) else dotFm u L
theorem dotFm_ok (u v : Nat → Bool) (L : List Nat) :
    (dotFm u L).cost = 0 ∧ (dotFm u L).eval v = xs L (fun k => u k && v k) := by
  induction L with
  | nil => exact ⟨rfl, rfl⟩
  | cons k L ih =>
    unfold dotFm
    cases hu : u k
    · simp only [Bool.false_eq_true, if_false]
      refine ⟨ih.1, ?_⟩; rw [ih.2]; show _ = xor (u k && v k) _; rw [hu, Bool.false_and, Bool.false_xor]; rfl
    · simp only [if_true]
      refine ⟨by simp only [Fm.cost]; rw [ih.1], ?_⟩
      show xor (v k) ((dotFm u L).eval v) = xor (u k && v k) _; rw [hu, ih.2]; rfl
/-- Sharp: renamings that fix endpoint 0 are not enough. f(u, v) = u₀ ⊕ v₀ has price 0, is symmetric, self-silent
    and unchanged by every swap of two endpoints other than 0, yet it is neither silence nor the dot product. -/
theorem names_needed : let f := fun (u v : Nat → Bool) => xor (u 0) (v 0)
    (∀ u, ∃ φ : Fm, φ.cost = 0 ∧ ∀ v, f u v = φ.eval v) ∧ (∀ u v, f u v = f v u) ∧ (∀ u, f u u = false) ∧
    (∀ a b u v, a ≠ 0 → b ≠ 0 → f (swapv a b u) (swapv a b v) = f u v) ∧
    f (wire 0 1) (wire 1 2) = true ∧ f (wire 0 1) (wire 0 2) ≠ xs (List.range 3) (fun k => wire 0 1 k && wire 0 2 k) := by
  intro f
  refine ⟨fun u => ⟨.other (.bit (u 0)) (.read 0), rfl, fun v => rfl⟩, fun u v => ?_, fun u => ?_,
    fun a b u v ha hb => ?_, by decide, by decide⟩
  · show xor (u 0) (v 0) = xor (v 0) (u 0); cases u 0 <;> cases v 0 <;> rfl
  · show xor (u 0) (u 0) = false; cases u 0 <;> rfl
  · show xor (u (if 0 = a then b else if 0 = b then a else 0)) (v (if 0 = a then b else if 0 = b then a else 0)) = _
    rw [if_neg (Ne.symm ha), if_neg (Ne.symm hb)]
/-- On profiles of any kind: price 0, symmetry and a silent empty profile make the comparison compositional with XOR,
    the hypothesis of row 72, which then gives bilinearity. -/
theorem free_compositional (f : (Nat → Bool) → (Nat → Bool) → Bool)
    (price : ∀ u, ∃ φ : Fm, φ.cost = 0 ∧ ∀ v, f u v = φ.eval v)
    (symm : ∀ u v, f u v = f v u) (empty : ∀ u, f (fun _ => false) u = false) :
    ∀ u v w, f (vplus u v) w = xor (f u w) (f v w) := by
  intro u v w
  obtain ⟨φ, hc, hφ⟩ := price w
  rw [symm, hφ, free_affine φ hc, ← hφ, ← hφ, ← hφ, symm w u, symm w v, symm w, empty]
  cases f u w <;> cases f v w <;> rfl
end FreeCompare

/-! ## 56. Premise 3 is the absence of a supplied relation. On the full product of the private and shared coordinates,
    only XOR survives fusion (row 63). Tie the private parts together (a = b), a relation the dictionary would have to
    declare (row 01 forbids implicit cross-model casts), and AND survives too. -/
namespace FusionTie
theorem tie_lets_and_survive : let f := fun a h : Bool => a || h
    let g := fun b h : Bool => b || !h
    -- with a = b, the AND decoder never depends on h, is not constant, and h is essential to both readings
    (∀ a h h', (f a h && g a h) = (f a h' && g a h')) ∧ (∃ a h a' h', (f a h && g a h) ≠ (f a' h' && g a' h')) ∧
    (∃ a h h', f a h ≠ f a h') ∧ (∃ b h h', g b h ≠ g b h') ∧
    -- on the full product it fails: with a = 0 and b = 1 the decoder reads h
    (∃ a b h h', (f a h && g b h) ≠ (f a h' && g b h')) := by decide
end FusionTie

/-! ## 57. The comparison is the interaction term of the paid word. For a reading R of profiles, its interaction term
    R(u ⊕ v) ⊕ R(u) ⊕ R(v) ⊕ R(0) is always symmetric and self-silent, and silent with the empty profile. When no
    `change` sits under another `change`, it is bilinear. One `change` on cells 0 and 1 gives exactly the record's
    two-port table [[0, 1], [1, 0]]. Conversely, the record's F9 computes the product from the comparison. -/
namespace Interaction
open FreeCompare
def inter (R : (Nat → Bool) → Bool) (u v : Nat → Bool) : Bool :=
  xor (xor (R (vplus u v)) (R u)) (xor (R v) (R (fun _ => false)))
theorem vplus_self (u : Nat → Bool) : vplus u u = (fun _ => false) := funext fun k => by simp [vplus]
theorem vplus_zero (u : Nat → Bool) : vplus u (fun _ => false) = u := funext fun k => by simp [vplus]
theorem vplus_comm (u v : Nat → Bool) : vplus u v = vplus v u := funext fun k => by simp [vplus, Bool.xor_comm]
theorem inter_symm (R : (Nat → Bool) → Bool) (u v : Nat → Bool) : inter R u v = inter R v u := by
  unfold inter; rw [vplus_comm]; cases R (vplus v u) <;> cases R u <;> cases R v <;> cases R (fun _ => false) <;> rfl
theorem inter_self (R : (Nat → Bool) → Bool) (u : Nat → Bool) : inter R u u = false := by
  unfold inter; rw [vplus_self]; cases R u <;> cases R (fun _ => false) <;> rfl
theorem inter_empty (R : (Nat → Bool) → Bool) (v : Nat → Bool) : inter R (fun _ => false) v = false := by
  unfold inter
  have : vplus (fun _ => false) v = v := by rw [vplus_comm, vplus_zero]
  rw [this]; cases R v <;> cases R (fun _ => false) <;> rfl
/-- Formulas in which no `change` sits under another. -/
def D1 : Fm → Prop
  | .bit _ => True
  | .read _ => True
  | .other p q => D1 p ∧ D1 q
  | .change p q => p.cost = 0 ∧ q.cost = 0
/-- The interaction term of such a reading is additive in each side: the comparison it defines is bilinear. -/
theorem inter_additive (φ : Fm) (h : D1 φ) (u v w : Nat → Bool) :
    inter φ.eval (vplus u v) w = xor (inter φ.eval u w) (inter φ.eval v w) := by
  induction φ with
  | bit b => simp only [inter, Fm.eval]; cases b <;> rfl
  | read i =>
    simp only [inter, Fm.eval, vplus]
    cases u i <;> cases v i <;> cases w i <;> rfl
  | other p q ihp ihq =>
    obtain ⟨hp, hq⟩ := h
    have ep := ihp hp; have eq := ihq hq
    simp only [inter, Fm.eval] at ep eq ⊢
    revert ep eq
    generalize p.eval (vplus (vplus u v) w) = a1; generalize p.eval (vplus u v) = a2
    generalize p.eval w = a3; generalize p.eval (fun _ => false) = a4; generalize p.eval (vplus u w) = a5
    generalize p.eval u = a6; generalize p.eval (vplus v w) = a7; generalize p.eval v = a8
    generalize q.eval (vplus (vplus u v) w) = b1; generalize q.eval (vplus u v) = b2
    generalize q.eval w = b3; generalize q.eval (fun _ => false) = b4; generalize q.eval (vplus u w) = b5
    generalize q.eval u = b6; generalize q.eval (vplus v w) = b7; generalize q.eval v = b8
    revert a1 a2 a3 a4 a5 a6 a7 a8 b1 b2 b3 b4 b5 b6 b7 b8; decide
  | change p q _ _ =>
    obtain ⟨hp, hq⟩ := h
    have ap := free_affine p hp; have aq := free_affine q hq
    simp only [inter, Fm.eval]
    rw [ap (vplus u v) w, ap u v, ap u w, ap v w, aq (vplus u v) w, aq u v, aq u w, aq v w]
    generalize p.eval u = a; generalize p.eval v = b; generalize p.eval w = c; generalize p.eval (fun _ => false) = d
    generalize q.eval u = e; generalize q.eval v = f; generalize q.eval w = g; generalize q.eval (fun _ => false) = k
    revert a b c d e f g k; decide
/-- One `change` on cells 0 and 1: its interaction term is u₀v₁ ⊕ u₁v₀, the record's two-port table [[0,1],[1,0]]. -/
theorem one_change_is_the_table (u v : Nat → Bool) :
    inter (Fm.change (.read 0) (.read 1)).eval u v = xor (u 0 && v 1) (u 1 && v 0) := by
  simp only [inter, Fm.eval, vplus]
  cases u 0 <;> cases u 1 <;> cases v 0 <;> cases v 1 <;> rfl
/-- And `other` alone interacts with nothing: a free reading has a silent interaction term. -/
theorem free_is_silent (φ : Fm) (h : φ.cost = 0) (u v : Nat → Bool) : inter φ.eval u v = false := by
  simp only [inter]; rw [free_affine φ h u v]
  cases φ.eval u <;> cases φ.eval v <;> cases φ.eval (fun _ => false) <;> rfl
/-- The interaction term adds over `other`. -/
theorem inter_other (p q : Fm) (u v : Nat → Bool) :
    inter (Fm.other p q).eval u v = xor (inter p.eval u v) (inter q.eval u v) := by
  simp only [inter, Fm.eval]
  cases p.eval (vplus u v) <;> cases p.eval u <;> cases p.eval v <;> cases p.eval (fun _ => false) <;>
    cases q.eval (vplus u v) <;> cases q.eval u <;> cases q.eval v <;> cases q.eval (fun _ => false) <;> rfl
/-- The reading that pays one `change` for each listed pair of cells. -/
def pairsFm : List (Nat × Nat) → Fm
  | [] => .bit false
  | (i, j) :: L => .other (.change (.read i) (.read j)) (pairsFm L)
/-- Every comparison table is an interaction term: the reading that pays one change per active pair (i, j) has the
    interaction term ⊕ over those pairs of u_i v_j ⊕ u_j v_i, the table's bilinear form. -/
theorem table_realized (L : List (Nat × Nat)) (u v : Nat → Bool) :
    inter (pairsFm L).eval u v = xs L (fun ij => xor (u ij.1 && v ij.2) (u ij.2 && v ij.1)) := by
  induction L with
  | nil => simp only [pairsFm, inter, Fm.eval]; rfl
  | cons ij L ih =>
    obtain ⟨i, j⟩ := ij
    show inter (Fm.other (.change (.read i) (.read j)) (pairsFm L)).eval u v = xor _ (xs L _)
    rw [inter_other, ih]
    congr 1
    simp only [inter, Fm.eval, vplus]
    cases u i <;> cases u j <;> cases v i <;> cases v j <;> rfl
end Interaction

/-! ## 58. Prices from steps that erase nothing (DICTIONARY.md lines 59 and 60: `other` cost 0, `change` cost 1; D5:
    "`other` is a CNOT-level (Clifford) operation with no ancilla; `change` needs a Toffoli"). Every reversible step
    on two bits is affine, so no such step outputs a nonaffine gate; one extra bit suffices for every gate. So the price
    of a two-input gate, counted as the extra bits an erasure-free step needs, is 0 for the affine gates and 1 for every
    other gate. -/
namespace Prices
open ChangeForced
/-- A step on two bits that erases nothing: different inputs give different outputs. -/
def Rev2 (s : Bool → Bool → Bool × Bool) : Prop := ∀ x y x' y', s x y = s x' y' → x = x' ∧ y = y'
theorem table_core : ∀ t0 t1 t2 t3 t4 t5 t6 t7 : Bool,
    let s := fun x y : Bool => if x then (if y then (t6, t7) else (t4, t5)) else (if y then (t2, t3) else (t0, t1))
    (∀ x y x' y' : Bool, s x y = s x' y' → x = x' ∧ y = y') →
    (∃ p q r : Bool, ∀ x y : Bool, (s x y).1 = xor (xor (p && x) (q && y)) r) ∧
    (∃ p q r : Bool, ∀ x y : Bool, (s x y).2 = xor (xor (p && x) (q && y)) r) := by decide
theorem table_eq (s : Bool → Bool → Bool × Bool) (x y : Bool) :
    s x y = (if x then (if y then ((s true true).1, (s true true).2) else ((s true false).1, (s true false).2))
      else (if y then ((s false true).1, (s false true).2) else ((s false false).1, (s false false).2))) := by
  cases x <;> cases y <;> rfl
/-- Every erasure-free step on two bits is affine in both outputs. -/
theorem rev2_affine (s : Bool → Bool → Bool × Bool) (h : Rev2 s) :
    Affine2 (fun x y => (s x y).1) ∧ Affine2 (fun x y => (s x y).2) := by
  have k := table_core (s false false).1 (s false false).2 (s false true).1 (s false true).2
    (s true false).1 (s true false).2 (s true true).1 (s true true).2
  simp only [← table_eq s] at k
  exact k h
/-- So no erasure-free step on two bits outputs a nonaffine gate, AND included. -/
theorem rev2_no_change (g : Bool → Bool → Bool) (hg : ¬ Affine2 g) (s : Bool → Bool → Bool × Bool) (h : Rev2 s) :
    ¬ (∀ x y, (s x y).1 = g x y) ∧ ¬ (∀ x y, (s x y).2 = g x y) := by
  obtain ⟨a1, a2⟩ := rev2_affine s h
  refine ⟨fun e => hg ?_, fun e => hg ?_⟩
  · obtain ⟨p, q, r, hp⟩ := a1; exact ⟨p, q, r, fun x y => by rw [← e x y]; exact hp x y⟩
  · obtain ⟨p, q, r, hp⟩ := a2; exact ⟨p, q, r, fun x y => by rw [← e x y]; exact hp x y⟩
/-- One extra bit suffices for every gate: (x, y, z) ↦ (x, y, z ⊕ g(x, y)) erases nothing, and with z = 0 its third
    output is g. -/
theorem extra_bit_suffices (g : Bool → Bool → Bool) :
    (∀ x y z x' y' z', (x, y, xor z (g x y)) = (x', y', xor z' (g x' y')) → x = x' ∧ y = y' ∧ z = z') ∧
    ∀ x y, xor false (g x y) = g x y := by
  refine ⟨fun x y z x' y' z' e => ?_, fun x y => by cases g x y <;> rfl⟩
  simp only [Prod.mk.injEq] at e
  obtain ⟨rfl, rfl, e3⟩ := e
  refine ⟨rfl, rfl, ?_⟩
  revert e3; cases z <;> cases z' <;> cases g x y <;> simp
/-- And `other` needs no extra bit: (x, y) ↦ (x, x ⊕ y) erases nothing. -/
theorem other_free : Rev2 (fun x y => (x, xor x y)) := by
  intro x y x' y' e
  simp only [Prod.mk.injEq] at e
  obtain ⟨rfl, e2⟩ := e
  refine ⟨rfl, ?_⟩
  revert e2; cases x <;> cases y <;> cases y' <;> simp
end Prices

/-! ## 59. Types. A law on tuples of atoms that is unchanged by every swap of two atom names depends only on which
    entries are equal, and every law of that kind is unchanged by renaming. So "ports carry only equality"
    (DICTIONARY.md row 02) is the same condition as "no names are supplied". And the self-cancellation of `other`
    (row 09) makes every value its own inverse; on two values with a silent one it leaves only XOR. -/
namespace Types
def swapN (a b x : Nat) : Nat := if x = a then b else if x = b then a else x
theorem swapN_invol (a b x : Nat) : swapN a b (swapN a b x) = x := by
  unfold swapN
  by_cases h1 : x = a
  · subst h1; by_cases h2 : b = x
    · subst h2; simp
    · simp [h2]
  · by_cases h2 : x = b
    · subst h2; simp [h1]
    · simp [h1, h2]
theorem swapN_inj (a b x y : Nat) (h : swapN a b x = swapN a b y) : x = y := by
  rw [← swapN_invol a b x, h, swapN_invol]
def app : List (Nat × Nat) → Nat → Nat
  | [], x => x
  | (a, b) :: l, x => swapN a b (app l x)
theorem app_inj (l : List (Nat × Nat)) (x y : Nat) (h : app l x = app l y) : x = y := by
  induction l with
  | nil => exact h
  | cons ab l ih => obtain ⟨a, b⟩ := ab; exact ih (swapN_inj a b _ _ h)
/-- Name-free laws read only equality. -/
theorem rename_invariant_iff_pattern (k : Nat) (L : (Fin k → Nat) → Bool)
    (inv : ∀ a b t, L (fun i => swapN a b (t i)) = L t) (t t' : Fin k → Nat)
    (pat : ∀ i j, t i = t j ↔ t' i = t' j) : L t = L t' := by
  have invl : ∀ l (s : Fin k → Nat), L (fun i => app l (s i)) = L s := by
    intro l s
    induction l with
    | nil => rfl
    | cons ab l ih => obtain ⟨a, b⟩ := ab; exact (inv a b (fun i => app l (s i))).trans ih
  have build : ∀ m, m ≤ k → ∃ l, ∀ i : Fin k, i.val < m → app l (t i) = t' i := by
    intro m
    induction m with
    | zero => exact fun _ => ⟨[], fun i hi => absurd hi (Nat.not_lt_zero _)⟩
    | succ m ih =>
      intro hm
      obtain ⟨l, hl⟩ := ih (by omega)
      let i0 : Fin k := ⟨m, by omega⟩
      by_cases old : ∃ j : Fin k, j.val < m ∧ t j = t i0
      · obtain ⟨j, hj, e⟩ := old
        refine ⟨l, fun i hi => ?_⟩
        by_cases him : i.val < m
        · exact hl i him
        · have : i = i0 := Fin.ext (by show i.val = m; omega)
          rw [this, ← e, hl j hj]; exact (pat j i0).mp e
      · refine ⟨(app l (t i0), t' i0) :: l, fun i hi => ?_⟩
        show swapN (app l (t i0)) (t' i0) (app l (t i)) = t' i
        by_cases him : i.val < m
        · rw [hl i him]
          have n1 : t' i ≠ app l (t i0) := fun e => old ⟨i, him, app_inj l _ _ (by rw [hl i him]; exact e)⟩
          have n2 : t' i ≠ t' i0 := fun e => old ⟨i, him, (pat i i0).mpr e⟩
          unfold swapN; rw [if_neg n1, if_neg n2]
        · have : i = i0 := Fin.ext (by show i.val = m; omega)
          rw [this]; unfold swapN; rw [if_pos rfl]
  obtain ⟨l, hl⟩ := build k (Nat.le_refl k)
  rw [← invl l t]
  congr 1; funext i; exact hl i i.isLt
/-- And conversely: a law read through equality alone is unchanged by every swap. -/
theorem pattern_is_invariant (k : Nat) (G : (Fin k → Fin k → Bool) → Bool) (a b : Nat) (t : Fin k → Nat) :
    G (fun i j => decide (swapN a b (t i) = swapN a b (t j))) = G (fun i j => decide (t i = t j)) := by
  congr 1; funext i j
  exact decide_eq_decide.mpr ⟨swapN_inj a b _ _, fun e => by rw [e]⟩
/-- Row 09's self-cancellation with a silent value makes every value its own inverse. -/
theorem self_cancel_exponent_two {Q : Type} (op : Q → Q → Q) (zero : Q) (hz : ∀ x, op x zero = x)
    (hc : ∀ x y, op x (op x y) = y) (x : Q) : op x x = zero := by
  have := hc x zero; rwa [hz] at this
/-- On two values with a silent one, the only self-cancelling fusion is XOR. -/
theorem bit_fusion_is_xor (op : Bool → Bool → Bool) (hz : ∀ x, op x false = x) (hc : ∀ x y, op x (op x y) = y) :
    ∀ x y, op x y = xor x y := by
  have k : ∀ t0 t1 t2 t3 : Bool,
      let op := fun x y : Bool => if x then (if y then t3 else t2) else (if y then t1 else t0)
      (∀ x, op x false = x) → (∀ x y, op x (op x y) = y) → ∀ x y, op x y = xor x y := by decide
  have e : ∀ x y, op x y = (if x then (if y then op true true else op true false)
      else (if y then op false true else op false false)) := fun x y => by cases x <;> cases y <;> rfl
  have k' := k (op false false) (op false true) (op true false) (op true true)
  simp only [← e] at k'
  exact k' hz hc
end Types

/-! ## 60. The price column against the in-place principle. A word is free when it can overwrite one input without
    erasing; `turn` and `braid` can, as their price 0 says. `produce` cannot, and it is not affine even with one input
    fixed, so its price 0 (DICTIONARY.md row 14) does not fit the rule that a nonaffine step pays a `change`. -/
namespace PriceCheck
open Comparison
variable {V : Type} (C : Comparison V)
/-- `turn` in place: (a, x) ↦ (a, T_a x) erases nothing. -/
theorem turn_in_place (a x a' x' : V) (h : (a, C.T a x) = (a', C.T a' x')) : a = a' ∧ x = x' := by
  simp only [Prod.mk.injEq] at h
  obtain ⟨rfl, e⟩ := h
  exact ⟨rfl, by have := congrArg (C.T a) e; rwa [C.T_invol, C.T_invol] at this⟩
/-- `braid`: (a, x) ↦ (T_a x, a) erases nothing. -/
theorem braid_in_place (a x a' x' : V) (h : (C.T a x, a) = (C.T a' x', a')) : a = a' ∧ x = x' := by
  simp only [Prod.mk.injEq] at h
  obtain ⟨e, rfl⟩ := h
  exact ⟨rfl, by have := congrArg (C.T a) e; rwa [C.T_invol, C.T_invol] at this⟩
end PriceCheck
namespace PriceCheck2
/-- The two-port space of the record's example: compare = [[0, 1], [1, 0]]. -/
def B2 (x y : Bool × Bool) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def prod2 (x y : Bool × Bool) : Bool × Bool := if B2 x y then (xor x.1 y.1, xor x.2 y.2) else (false, false)
/-- `produce` cannot overwrite its second input: with x fixed, two different y give the same value. -/
theorem produce_not_in_place : ∃ x y y', prod2 x y = prod2 x y' ∧ y ≠ y' :=
  ⟨(true, false), (false, false), (true, false), by decide, by decide⟩
/-- And with x = (1, 0) fixed it is not affine in y: no 2 × 2 matrix and constant give it. -/
theorem produce_not_affine : ¬ ∃ m11 m12 m21 m22 c1 c2 : Bool, ∀ y1 y2 : Bool,
    prod2 (true, false) (y1, y2) = (xor (xor (m11 && y1) (m12 && y2)) c1, xor (xor (m21 && y1) (m22 && y2)) c2) := by
  decide
end PriceCheck2

/-! ## 61. `produce` costs exactly one extra register (Billy's ruling of Dec 30: treat `produce` as cost 1). On the
    record's two-port space no step on two registers that erases nothing can output `produce` in either register,
    and in every comparison space one extra register suffices. -/
namespace ProducePrice
open PriceCheck2
/-- Five values in a four-element set: two coincide. -/
theorem pigeon : ∀ a1 b1 a2 b2 a3 b3 a4 b4 a5 b5 : Bool,
    (a1, b1) = (a2, b2) ∨ (a1, b1) = (a3, b3) ∨ (a1, b1) = (a4, b4) ∨ (a1, b1) = (a5, b5) ∨
    (a2, b2) = (a3, b3) ∨ (a2, b2) = (a4, b4) ∨ (a2, b2) = (a5, b5) ∨
    (a3, b3) = (a4, b4) ∨ (a3, b3) = (a5, b5) ∨ (a4, b4) = (a5, b5) := by decide
/-- Five different inputs on which `produce` is 0. -/
def pts : Fin 5 → (Bool × Bool) × (Bool × Bool)
  | 0 => ((false, false), (false, false)) | 1 => ((false, false), (true, false))
  | 2 => ((false, false), (false, true)) | 3 => ((false, false), (true, true))
  | 4 => ((true, false), (false, false))
theorem pts_zero : ∀ i, prod2 (pts i).1 (pts i).2 = (false, false) := by decide
theorem pts_dist : ∀ i j : Fin 5, i ≠ j → ¬ ((pts i).1 = (pts j).1 ∧ (pts i).2 = (pts j).2) := by decide
theorem no_register (t u : Bool × Bool → Bool × Bool → Bool × Bool) (ht : ∀ x y, t x y = prod2 x y)
    (inj : ∀ x y x' y', (t x y, u x y) = (t x' y', u x' y') → x = x' ∧ y = y') : False := by
  let p := pts
  have zero : ∀ i, t (p i).1 (p i).2 = (false, false) := fun i => by rw [ht]; exact pts_zero i
  have clash : ∀ i j : Fin 5, i ≠ j → u (p i).1 (p i).2 ≠ u (p j).1 (p j).2 := by
    intro i j hij e
    exact pts_dist i j hij (inj (p i).1 (p i).2 (p j).1 (p j).2 (by rw [zero i, zero j, e]))
  have pg := pigeon (u (p 0).1 (p 0).2).1 (u (p 0).1 (p 0).2).2 (u (p 1).1 (p 1).2).1 (u (p 1).1 (p 1).2).2
    (u (p 2).1 (p 2).2).1 (u (p 2).1 (p 2).2).2 (u (p 3).1 (p 3).2).1 (u (p 3).1 (p 3).2).2
    (u (p 4).1 (p 4).2).1 (u (p 4).1 (p 4).2).2
  have cl : ∀ i j : Fin 5, i ≠ j → ((u (p i).1 (p i).2).1, (u (p i).1 (p i).2).2) ≠
      ((u (p j).1 (p j).2).1, (u (p j).1 (p j).2).2) := fun i j h e =>
    clash i j h (Prod.ext (congrArg Prod.fst e) (congrArg Prod.snd e))
  rcases pg with e | e | e | e | e | e | e | e | e | e
  · exact cl 0 1 (by decide) e
  · exact cl 0 2 (by decide) e
  · exact cl 0 3 (by decide) e
  · exact cl 0 4 (by decide) e
  · exact cl 1 2 (by decide) e
  · exact cl 1 3 (by decide) e
  · exact cl 1 4 (by decide) e
  · exact cl 2 3 (by decide) e
  · exact cl 2 4 (by decide) e
  · exact cl 3 4 (by decide) e
/-- No step on two registers that erases nothing outputs `produce` in either register. -/
theorem produce_needs_register (s : Bool × Bool → Bool × Bool → (Bool × Bool) × (Bool × Bool))
    (inj : ∀ x y x' y', s x y = s x' y' → x = x' ∧ y = y') :
    ¬ (∀ x y, (s x y).1 = prod2 x y) ∧ ¬ (∀ x y, (s x y).2 = prod2 x y) := by
  refine ⟨fun h => no_register (fun x y => (s x y).1) (fun x y => (s x y).2) h fun x y x' y' e => inj x y x' y' e,
    fun h => no_register (fun x y => (s x y).2) (fun x y => (s x y).1) h fun x y x' y' e => inj x y x' y' ?_⟩
  simp only [Prod.mk.injEq] at e
  exact Prod.ext e.2 e.1
end ProducePrice
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- One extra register suffices in every comparison space: (x, y, z) ↦ (x, y, z + produce(x, y)) erases nothing,
    and with z = 0 its third register is produce(x, y). -/
theorem produce_one_register (x y z z' : V) (h : C.add z (C.prod x y) = C.add z' (C.prod x y)) : z = z' := by
  have e := congrArg (fun w => C.add w (C.prod x y)) h
  simp only at e
  rwa [C.add_assoc, C.add_self, C.add_zero, C.add_assoc, C.add_self, C.add_zero] at e
theorem produce_one_register_out (x y : V) : C.add C.zero (C.prod x y) = C.prod x y := C.zero_add' _
end Comparison

/-! ## 62. Inevitability's count (3-studies/otherness/inevitability/boundary.md, lines 94 to 100):
    B_n = (3^n + 3)/6 relabelling classes of three-colour responses of n named inputs, for n ≥ 1, and an exact
    summary needs B_n bits. Proved for every n: each class holds exactly one list in first-appearance order, and
    there are exactly (3^n + 3)/6 such lists. -/
namespace Inevitability
/-- First-appearance order: m symbols seen so far, and the next new symbol must be m. -/
def rg (m : Nat) : List (Fin 3) → Bool
  | [] => true
  | a :: l => if a.val < m then rg m l else if a.val = m then rg (m + 1) l else false
theorem rg_big (m : Nat) (hm : 2 ≤ m) (l : List (Fin 3)) : rg m l = true := by
  induction l generalizing m with
  | nil => rfl
  | cons a l ih =>
    unfold rg
    by_cases h : a.val < m
    · rw [if_pos h]; exact ih m hm
    · have : a.val = m := by have := a.isLt; omega
      rw [if_neg h, if_pos this]; exact ih (m + 1) (by omega)
/-- Every list is a run of one symbol, or a run then a different symbol then the rest. -/
theorem split (a : Fin 3) : ∀ t : List (Fin 3), (∀ x ∈ t, x = a) ∨
    ∃ j b rest, b ≠ a ∧ t = List.replicate j a ++ b :: rest := by
  intro t
  induction t with
  | nil => exact Or.inl fun x h => by cases h
  | cons x t ih =>
    by_cases hx : x = a
    · rcases ih with h | ⟨j, b, rest, hb, e⟩
      · exact Or.inl fun y hy => by
          rcases List.mem_cons.mp hy with e | e
          · rw [e, hx]
          · exact h y e
      · exact Or.inr ⟨j + 1, b, rest, hb, by rw [e, hx]; rfl⟩
    · exact Or.inr ⟨0, x, t, hx, rfl⟩
theorem rg1_zeros (j : Nat) (l : List (Fin 3)) (h : rg 1 l = true) : rg 1 (List.replicate j 0 ++ l) = true := by
  induction j with
  | zero => exact h
  | succ j ih => show rg 1 (0 :: (List.replicate j 0 ++ l)) = true; unfold rg; simp; exact ih
theorem rg1_zeros_inv (j : Nat) (l : List (Fin 3)) (h : rg 1 (List.replicate j 0 ++ l) = true) : rg 1 l = true := by
  induction j with
  | zero => exact h
  | succ j ih => apply ih; have h' : rg 1 (0 :: (List.replicate j 0 ++ l)) = true := h; unfold rg at h'; simpa using h'
theorem rg1_allzero (t : List (Fin 3)) (h : ∀ x ∈ t, x = 0) : rg 1 t = true := by
  induction t with
  | nil => rfl
  | cons x t ih =>
    have hx := h x (List.mem_cons_self x t)
    subst hx; unfold rg; simp; exact ih fun y hy => h y (List.mem_cons_of_mem _ hy)
/-- The relabelling sending a to 0, b to 1 and the third colour to 2. -/
def lab (a b : Fin 3) (x : Fin 3) : Fin 3 := if x = a then 0 else if x = b then 1 else 2
theorem lab_inj : ∀ a b : Fin 3, a ≠ b → ∀ x y, lab a b x = lab a b y → x = y := by decide
theorem map_replicate_eq (σ : Fin 3 → Fin 3) (j : Nat) (a : Fin 3) :
    (List.replicate j a).map σ = List.replicate j (σ a) := by
  induction j with
  | zero => rfl
  | succ j ih => show σ a :: (List.replicate j a).map σ = σ a :: List.replicate j (σ a); rw [ih]
/-- Every class holds a list in first-appearance order. -/
theorem exists_rg (l : List (Fin 3)) : ∃ σ : Fin 3 → Fin 3, (∀ x y, σ x = σ y → x = y) ∧ rg 0 (l.map σ) = true := by
  cases l with
  | nil => exact ⟨id, fun _ _ h => h, rfl⟩
  | cons a t =>
    let b : Fin 3 := if a = 0 then 1 else 0
    have hab : b ≠ a := by revert a; decide
    rcases split a t with h | ⟨j, c, rest, hc, e⟩
    · refine ⟨lab a b, lab_inj a b hab.symm, ?_⟩
      show rg 0 (lab a b a :: t.map (lab a b)) = true
      have : lab a b a = 0 := by unfold lab; simp
      rw [this]; unfold rg; simp
      exact rg1_allzero _ fun x hx => by
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
        rw [h y hy]; unfold lab; simp
    · refine ⟨lab a c, lab_inj a c hc.symm, ?_⟩
      rw [e]
      show rg 0 (lab a c a :: (List.replicate j a ++ c :: rest).map (lab a c)) = true
      rw [List.map_append, map_replicate_eq]
      have h0 : lab a c a = 0 := by unfold lab; simp
      have h1 : lab a c c = 1 := by unfold lab; simp [hc]
      rw [h0]; unfold rg; simp
      apply rg1_zeros
      show rg 1 (lab a c c :: rest.map (lab a c)) = true
      rw [h1]; unfold rg; simp; exact rg_big 2 (by omega) _
/-- And only one: a relabelling of a list in first-appearance order that is again in that order changes nothing. -/
theorem unique_rg (l : List (Fin 3)) (σ : Fin 3 → Fin 3) (inj : ∀ x y, σ x = σ y → x = y)
    (h1 : rg 0 l = true) (h2 : rg 0 (l.map σ) = true) : l.map σ = l := by
  cases l with
  | nil => rfl
  | cons a t =>
    have ha : a = 0 := by
      unfold rg at h1; revert h1; by_cases e : a.val = 0
      · intro _; exact Fin.ext e
      · simp [e]
    subst ha
    have hs0 : σ 0 = 0 := by
      have h2' : rg 0 (σ 0 :: t.map σ) = true := h2
      unfold rg at h2'; revert h2'; by_cases e : (σ 0).val = 0
      · intro _; exact Fin.ext e
      · simp [e]
    have ht1 : rg 1 t = true := by unfold rg at h1; simpa using h1
    have ht2 : rg 1 (t.map σ) = true := by
      have h2' : rg 0 (σ 0 :: t.map σ) = true := h2; rw [hs0] at h2'; unfold rg at h2'; simpa using h2'
    rcases split 0 t with h | ⟨j, c, rest, hc, e⟩
    · show σ 0 :: t.map σ = 0 :: t
      rw [hs0]; congr 1
      conv => rhs; rw [← List.map_id t]
      exact List.map_congr_left fun x hx => by rw [h x hx, hs0]; rfl
    · have hc1 : c = 1 := by
        have h' : rg 1 (c :: rest) = true := rg1_zeros_inv j _ (e ▸ ht1)
        have cn : c.val ≠ 0 := fun h => hc (Fin.ext h)
        by_cases h1 : c.val = 1
        · exact Fin.ext h1
        · unfold rg at h'; rw [if_neg (by omega), if_neg h1] at h'; cases h'
      subst hc1
      have hs1 : σ 1 = 1 := by
        rw [e, List.map_append, map_replicate_eq, hs0] at ht2
        have := rg1_zeros_inv j _ ht2
        have h' : rg 1 (σ 1 :: rest.map σ) = true := this
        have ne : (σ 1).val ≠ 0 := fun e' => by
          have q : σ 1 = σ 0 := by rw [hs0]; exact Fin.ext e'
          exact absurd (inj 1 0 q) (by decide)
        by_cases h1 : (σ 1).val = 1
        · exact Fin.ext h1
        · unfold rg at h'; rw [if_neg (by omega), if_neg h1] at h'; cases h'
      have hs2 : σ 2 = 2 := by
        have n0 : σ 2 ≠ 0 := fun e' => absurd (inj 2 0 (by rw [e', hs0])) (by decide)
        have n1 : σ 2 ≠ 1 := fun e' => absurd (inj 2 1 (by rw [e', hs1])) (by decide)
        revert n0 n1; generalize σ 2 = s; revert s; decide
      have hid : σ = id := funext fun x => by
        match x with
        | 0 => exact hs0
        | 1 => exact hs1
        | 2 => exact hs2
      rw [hid, List.map_id]
/-- So relabelling classes and lists in first-appearance order correspond one to one. -/
theorem one_per_class : (∀ l : List (Fin 3), ∃ l', rg 0 l' = true ∧ ∃ σ : Fin 3 → Fin 3,
      (∀ x y, σ x = σ y → x = y) ∧ l.map σ = l') ∧
    (∀ l l' : List (Fin 3), rg 0 l = true → rg 0 l' = true → (∃ σ : Fin 3 → Fin 3,
      (∀ x y, σ x = σ y → x = y) ∧ l.map σ = l') → l = l') := by
  refine ⟨fun l => ?_, fun l l' h1 h2 ⟨σ, inj, e⟩ => ?_⟩
  · obtain ⟨σ, inj, h⟩ := exists_rg l; exact ⟨l.map σ, h, σ, inj, rfl⟩
  · subst e; exact (unique_rg l σ inj h1 h2).symm
/-- All 3^n responses of n named inputs. -/
def allL : Nat → List (List (Fin 3))
  | 0 => [[]]
  | n + 1 => (allL n).flatMap fun l => [0 :: l, 1 :: l, 2 :: l]
/-- The enumeration holds every response of length n ... -/
theorem mem_allL : ∀ l : List (Fin 3), l ∈ allL l.length := by
  intro l
  induction l with
  | nil => exact List.mem_singleton.mpr rfl
  | cons a l ih =>
    show a :: l ∈ (allL l.length).flatMap _
    refine List.mem_flatMap.mpr ⟨l, ih, ?_⟩
    match a with
    | 0 => simp
    | 1 => simp
    | 2 => simp
theorem tail_mem (L : List (List (Fin 3))) (a : Fin 3) (l : List (Fin 3))
    (h : a :: l ∈ L.flatMap fun l => [0 :: l, 1 :: l, 2 :: l]) : l ∈ L := by
  obtain ⟨l', hl', hm⟩ := List.mem_flatMap.mp h
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hm
  rcases hm with e | e | e <;> (injection e with _ e2; rw [e2]; exact hl')
/-- ... exactly once. -/
theorem allL_nodup : ∀ n, (allL n).Nodup := by
  intro n
  induction n with
  | zero => exact List.pairwise_singleton _ _
  | succ n ih =>
    show ((allL n).flatMap _).Nodup
    generalize allL n = L at ih
    induction L with
    | nil => exact List.nodup_nil
    | cons l L ih2 =>
      rw [List.flatMap_cons]
      show List.Pairwise (· ≠ ·) _
      rw [List.pairwise_append]
      have hl : l ∉ L := (List.nodup_cons.mp ih).1
      refine ⟨by simp, ih2 (List.nodup_cons.mp ih).2, ?_⟩
      intro x hx y hy e
      subst e
      simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
      rcases hx with e | e | e <;> (subst e; exact hl (tail_mem L _ l hy))
theorem count_step (L : List (List (Fin 3))) (p : List (Fin 3) → Bool) :
    ((L.flatMap fun l => [0 :: l, 1 :: l, 2 :: l]).filter p).length =
      (L.filter fun l => p (0 :: l)).length + (L.filter fun l => p (1 :: l)).length +
        (L.filter fun l => p (2 :: l)).length := by
  induction L with
  | nil => rfl
  | cons l L ih =>
    rw [List.flatMap_cons, List.filter_append, List.length_append, ih]
    simp only [List.filter_cons]
    cases p (0 :: l) <;> cases p (1 :: l) <;> cases p (2 :: l) <;> simp <;> omega
theorem count_false (L : List (List (Fin 3))) : (L.filter fun _ => false).length = 0 := by
  induction L with
  | nil => rfl
  | cons l L ih => simp [List.filter_cons]
theorem count_all (n : Nat) : ((allL n).filter fun _ => true).length = 3 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [allL, count_step, ih, Nat.pow_succ]; omega
theorem count_rg1 (n : Nat) : 2 * ((allL n).filter (rg 1)).length = 3 ^ n + 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [allL, count_step]
    have e0 : (fun l => rg 1 ((0 : Fin 3) :: l)) = rg 1 := funext fun l => by simp [rg]
    have e1 : (fun l => rg 1 ((1 : Fin 3) :: l)) = fun _ => true := funext fun l => by unfold rg; simp; exact rg_big 2 (by omega) l
    have e2 : (fun l => rg 1 ((2 : Fin 3) :: l)) = fun _ => false := funext fun l => by unfold rg; simp
    rw [e0, e1, e2, count_all, count_false, Nat.pow_succ]; omega
/-- The count: for n ≥ 1, 6 · B_n = 3^n + 3. -/
theorem count_classes (n : Nat) : 6 * ((allL (n + 1)).filter (rg 0)).length = 3 ^ (n + 1) + 3 := by
  rw [allL, count_step]
  have e0 : (fun l => rg 0 ((0 : Fin 3) :: l)) = rg 1 := funext fun l => by simp [rg]
  have e1 : (fun l => rg 0 ((1 : Fin 3) :: l)) = fun _ => false := funext fun l => by unfold rg; simp
  have e2 : (fun l => rg 0 ((2 : Fin 3) :: l)) = fun _ => false := funext fun l => by unfold rg; simp
  rw [e0, e1, e2, count_false, Nat.pow_succ]
  have := count_rg1 n; omega
theorem ten_inputs : (3 ^ 10 + 3) / 6 = 9842 := by decide
/-- An exact summary needs B bits: the binary strings shorter than B number 2^B − 1. -/
def shorter : Nat → Nat
  | 0 => 0
  | k + 1 => shorter k + 2 ^ k
theorem shorter_eq (B : Nat) : shorter B + 1 = 2 ^ B := by
  induction B with
  | zero => rfl
  | succ k ih => rw [shorter, Nat.pow_succ]; omega
end Inevitability

/-! ## 63. The record's comparison of signed words is an interaction term. With the dictionary's product (row 05),
    w·w' and w'·w agree except for the sign 2·B(w, w'), where B(w, w') = ⟨z, u⟩ ⊕ ⟨v, x⟩ is the commutation form.
    That form is exactly the interaction term of the reading ⟨x, z⟩, which counts the cells holding both X and Z
    (the J and Y letters) and pays one `change` per cell. So row 76's reading of `compare` is the record's own. -/
namespace SignedComm
/-- The commutation form of two signed words. -/
def comm (n : Nat) (a b : SW) : Bool := xor (sdot n a.z b.x) (sdot n b.z a.x)
/-- w·w' and w'·w differ only in the sign 2·B(w, w'). -/
theorem commute (n : Nat) (a b : SW) :
    (∀ i, (swmul n a b).x i = (swmul n b a).x i) ∧ (∀ i, (swmul n a b).z i = (swmul n b a).z i) ∧
    (swmul n a b).p = ((swmul n b a).p + two (comm n a b)) % 4 := by
  refine ⟨fun i => ?_, fun i => ?_, ?_⟩
  · show xor (a.x i) (b.x i) = xor (b.x i) (a.x i); cases a.x i <;> cases b.x i <;> rfl
  · show xor (a.z i) (b.z i) = xor (b.z i) (a.z i); cases a.z i <;> cases b.z i <;> rfl
  · show (a.p + b.p + two (sdot n a.z b.x)) % 4 = ((b.p + a.p + two (sdot n b.z a.x)) % 4 + two (comm n a b)) % 4
    unfold comm
    cases sdot n a.z b.x <;> cases sdot n b.z a.x <;> simp [two] <;> omega
/-- The Y-count reading ⟨x, z⟩: one `change` (x_i ∧ z_i) per cell. -/
def ycount (n : Nat) (x z : Nat → Bool) : Bool := sdot n x z
/-- Its interaction term over componentwise fusion is the commutation form. -/
theorem comm_is_interaction (n : Nat) (a b : SW) :
    xor (xor (ycount n (fun i => xor (a.x i) (b.x i)) (fun i => xor (a.z i) (b.z i))) (ycount n a.x a.z))
      (xor (ycount n b.x b.z) (ycount n (fun _ => false) (fun _ => false))) = comm n a b := by
  unfold ycount comm
  rw [sdot_xor_left, sdot_xor_right, sdot_xor_right]
  have z0 : sdot n (fun _ => false) (fun _ => false) = false := xs_zero _ _ (fun i _ => rfl)
  rw [z0, sdot_comm n a.x b.z, sdot_comm n b.x a.z]
  generalize sdot n a.x a.z = d1; generalize sdot n b.z a.x = d2; generalize sdot n a.z b.x = d3
  generalize sdot n b.x b.z = d4
  cases d1 <;> cases d2 <;> cases d3 <;> cases d4 <;> rfl
/-- F9's product as a special case: on one cell, X^p against Z^q has commutation form p ∧ q. -/
theorem f9_product (p q : Bool) :
    comm 1 ⟨fun _ => p, fun _ => false, 0⟩ ⟨fun _ => false, fun _ => q, 0⟩ = (p && q) := by
  cases p <;> cases q <;> rfl
end SignedComm

/-! ## 64. The radical index, counted for every matrix (section 1.12's Theorem B: "2^(dim V − dim rad B)"). For an F2
    matrix with n columns, selections of columns reach 2^r vectors and 2^(n − r) selections give zero, for one r ≤ n.
    The commutation record of v under B(s, v) = s·Mv is Mv, so records number 2^(n − dim rad). -/
namespace RankCount
/-- Componentwise XOR of two bit lists. -/
def xorL : List Bool → List Bool → List Bool
  | a :: l, b :: l' => xor a b :: xorL l l'
  | _, _ => []
def zeros (m : Nat) : List Bool := List.replicate m false
theorem xorL_length : ∀ (u v : List Bool), u.length = v.length → (xorL u v).length = u.length
  | [], [], _ => rfl
  | _ :: u, _ :: v, h => by simp only [xorL, List.length_cons]; rw [xorL_length u v (by simpa using h)]
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
theorem xorL_comm : ∀ (u v : List Bool), xorL u v = xorL v u
  | [], [] => rfl
  | [], _ :: _ => rfl
  | _ :: _, [] => rfl
  | a :: u, b :: v => by simp only [xorL]; rw [xorL_comm u v, Bool.xor_comm]
theorem xorL_assoc : ∀ (u v w : List Bool), u.length = v.length → v.length = w.length →
    xorL (xorL u v) w = xorL u (xorL v w)
  | [], [], [], _, _ => rfl
  | a :: u, b :: v, c :: w, h1, h2 => by
    simp only [xorL]; rw [xorL_assoc u v w (by simpa using h1) (by simpa using h2), Bool.xor_assoc]
  | [], _ :: _, _, h, _ => by simp at h
  | _ :: _, [], _, h, _ => by simp at h
  | _, [], _ :: _, _, h => by simp at h
  | _, _ :: _, [], _, h => by simp at h
theorem xorL_self : ∀ (u : List Bool), xorL u u = zeros u.length
  | [] => rfl
  | a :: u => by simp only [xorL, Bool.xor_self, List.length_cons, zeros, List.replicate_succ]; rw [xorL_self u]; rfl
theorem xorL_zeros : ∀ (u : List Bool), xorL u (zeros u.length) = u
  | [] => rfl
  | a :: u => by simp only [List.length_cons, zeros, List.replicate_succ, xorL, Bool.xor_false]; rw [← zeros, xorL_zeros u]
theorem zeros_xorL (u : List Bool) : xorL (zeros u.length) u = u := by rw [xorL_comm, xorL_zeros]
/-- xorL u v = w exactly when v = xorL u w (equal lengths). -/
theorem xorL_eq_iff (u v w : List Bool) (h1 : u.length = v.length) (h2 : v.length = w.length) :
    xorL u v = w ↔ v = xorL u w := by
  constructor
  · intro e; rw [← e, ← xorL_assoc u u v rfl h1, xorL_self, h1, zeros_xorL]
  · intro e; rw [e, ← xorL_assoc u u w rfl (h1.trans h2), xorL_self, h1, h2, zeros_xorL]
/-- Count the bit lists of length n satisfying P. -/
def cnt : Nat → (List Bool → Bool) → Nat
  | 0, P => if P [] then 1 else 0
  | n + 1, P => cnt n (fun v => P (false :: v)) + cnt n (fun v => P (true :: v))
theorem cnt_congr : ∀ (n : Nat) (P Q : List Bool → Bool), (∀ v, v.length = n → P v = Q v) → cnt n P = cnt n Q
  | 0, P, Q, h => by simp only [cnt]; rw [h [] rfl]
  | n + 1, P, Q, h => by
    simp only [cnt]
    rw [cnt_congr n _ (fun v => Q (false :: v)) (fun v hv => h _ (by simp [hv])),
      cnt_congr n _ (fun v => Q (true :: v)) (fun v hv => h _ (by simp [hv]))]
theorem cnt_zero : ∀ (n : Nat) (P : List Bool → Bool), (∀ v, v.length = n → P v = false) → cnt n P = 0
  | 0, P, h => by simp only [cnt]; rw [h [] rfl]; rfl
  | n + 1, P, h => by
    simp only [cnt]
    rw [cnt_zero n _ (fun v hv => h _ (by simp [hv])), cnt_zero n _ (fun v hv => h _ (by simp [hv]))]
theorem cnt_pos : ∀ (n : Nat) (P : List Bool → Bool), 0 < cnt n P → ∃ v, v.length = n ∧ P v = true
  | 0, P, h => by
    simp only [cnt] at h; cases e : P []
    · rw [e] at h; simp at h
    · exact ⟨[], rfl, e⟩
  | n + 1, P, h => by
    simp only [cnt] at h
    by_cases h0 : 0 < cnt n (fun v => P (false :: v))
    · obtain ⟨v, hv, e⟩ := cnt_pos n _ h0; exact ⟨false :: v, by simp [hv], e⟩
    · obtain ⟨v, hv, e⟩ := cnt_pos n (fun v => P (true :: v)) (by omega); exact ⟨true :: v, by simp [hv], e⟩
theorem cnt_pos_of : ∀ (n : Nat) (P : List Bool → Bool) (v : List Bool), v.length = n → P v = true → 0 < cnt n P
  | 0, P, v, hv, e => by
    have : v = [] := List.eq_nil_of_length_eq_zero hv
    subst this; simp only [cnt]; rw [e]; decide
  | n + 1, P, b :: v, hv, e => by
    simp only [cnt]
    have hv' : v.length = n := by simpa using hv
    cases b
    · have := cnt_pos_of n (fun v => P (false :: v)) v hv' e; omega
    · have := cnt_pos_of n (fun v => P (true :: v)) v hv' e; omega
  | n + 1, P, [], hv, _ => by simp at hv
/-- Disjoint predicates add. -/
theorem cnt_or : ∀ (n : Nat) (P Q : List Bool → Bool), (∀ v, v.length = n → (P v && Q v) = false) →
    cnt n (fun v => P v || Q v) = cnt n P + cnt n Q
  | 0, P, Q, h => by
    have := h [] rfl; simp only [cnt]
    by_cases hp : P [] = true <;> by_cases hq : Q [] = true <;> simp_all
  | n + 1, P, Q, h => by
    simp only [cnt]
    rw [cnt_or n (fun v => P (false :: v)) (fun v => Q (false :: v)) (fun v hv => h _ (by simp [hv])),
      cnt_or n (fun v => P (true :: v)) (fun v => Q (true :: v)) (fun v hv => h _ (by simp [hv]))]
    omega
/-- Translation by a fixed list of the same length does not change a count. -/
theorem cnt_translate : ∀ (n : Nat) (u : List Bool) (P : List Bool → Bool), u.length = n →
    cnt n (fun v => P (xorL u v)) = cnt n P
  | 0, u, P, hu => by
    have : u = [] := List.eq_nil_of_length_eq_zero hu
    subst this; rfl
  | n + 1, b :: u, P, hu => by
    have hu' : u.length = n := by simpa using hu
    simp only [cnt, xorL]
    rw [cnt_translate n u (fun v => P (xor b false :: v)) hu', cnt_translate n u (fun v => P (xor b true :: v)) hu']
    cases b <;> simp [Nat.add_comm]
  | n + 1, [], P, hu => by simp at hu

theorem xorL_swap4 (a b c d : List Bool) (ha : a.length = b.length) (hb : b.length = c.length) (hc : c.length = d.length) :
    xorL (xorL a b) (xorL c d) = xorL (xorL a c) (xorL b d) := by
  have lab : (xorL a b).length = c.length := by rw [xorL_length a b ha]; omega
  have lcd : (xorL c d).length = c.length := xorL_length c d hc
  have lbd : (xorL b d).length = b.length := xorL_length b d (by omega)
  rw [xorL_assoc a b (xorL c d) ha (by rw [lcd]; omega), ← xorL_assoc b c d hb hc, xorL_comm b c,
    xorL_assoc c b d (by omega) (by omega), ← xorL_assoc a c (xorL b d) (by omega) (by rw [lbd]; omega)]
/-- The column combination: v selects columns of the matrix and adds them. -/
def apply (m : Nat) : List (List Bool) → List Bool → List Bool
  | [], _ => zeros m
  | c :: cs, b :: v => xorL (if b then c else zeros m) (apply m cs v)
  | _ :: _, [] => zeros m
theorem apply_length (m : Nat) : ∀ (cs : List (List Bool)) (v : List Bool), (∀ c ∈ cs, c.length = m) →
    (apply m cs v).length = m
  | [], _, _ => by simp [apply, zeros]
  | c :: cs, b :: v, h => by
    simp only [apply]
    have hc := h c (List.mem_cons_self c cs)
    have ih := apply_length m cs v (fun c' hc' => h c' (List.mem_cons_of_mem c hc'))
    rw [xorL_length _ _ (by cases b <;> simp [hc, ih, zeros])]; cases b <;> simp [hc, zeros]
  | _ :: _, [], _ => by simp [apply, zeros]
theorem sel_xor (m : Nat) (c : List Bool) (hc : c.length = m) (b b' : Bool) :
    (if xor b b' then c else zeros m) = xorL (if b then c else zeros m) (if b' then c else zeros m) := by
  have z := xorL_zeros c; have z' := zeros_xorL c; have zz := xorL_self c; have z0 := xorL_self (zeros m)
  rw [hc] at z z' zz
  have lz : (zeros m).length = m := by simp [zeros]
  rw [lz] at z0
  cases b <;> cases b' <;> simp only [Bool.xor_false, Bool.xor_true, Bool.not_false, Bool.not_true,
    Bool.false_xor, Bool.true_xor, if_true, if_false, Bool.false_eq_true] <;>
    first | exact z0.symm | exact z'.symm | exact z.symm | exact zz.symm
theorem apply_xor (m : Nat) : ∀ (cs : List (List Bool)) (v v' : List Bool), (∀ c ∈ cs, c.length = m) →
    v.length = cs.length → v'.length = cs.length →
    apply m cs (xorL v v') = xorL (apply m cs v) (apply m cs v')
  | [], _, _, _, _, _ => by simp only [apply]; have := xorL_self (zeros m); simp [zeros] at this ⊢; exact this.symm
  | c :: cs, b :: v, b' :: v', h, hv, hv' => by
    have hc := h c (List.mem_cons_self c cs)
    have h' : ∀ c' ∈ cs, c'.length = m := fun c' hc' => h c' (List.mem_cons_of_mem c hc')
    simp only [xorL, apply]
    rw [apply_xor m cs v v' h' (by simpa using hv) (by simpa using hv'), sel_xor m c hc b b']
    have l1 : (if b then c else zeros m).length = m := by cases b <;> simp [hc, zeros]
    have l2 : (if b' then c else zeros m).length = m := by cases b' <;> simp [hc, zeros]
    rw [xorL_swap4 _ _ _ _ (by rw [l1, l2]) (by rw [l2, apply_length m cs v h']) (by rw [apply_length m cs v h', apply_length m cs v' h'])]
  | _ :: _, [], _, _, hv, _ => by simp at hv
  | _ :: _, _ :: _, [], _, _, hv' => by simp at hv'

theorem cnt_single : ∀ (m : Nat) (u : List Bool), u.length = m → cnt m (fun w => w == u) = 1
  | 0, u, hu => by
    have : u = [] := List.eq_nil_of_length_eq_zero hu
    subst this; rfl
  | m + 1, b :: u, hu => by
    have hu' : u.length = m := by simpa using hu
    simp only [cnt]
    cases b
    · rw [cnt_congr m (fun v => (false :: v) == (false :: u)) (fun w => w == u) (fun v _ => by simp),
        cnt_zero m (fun v => (true :: v) == (false :: u)) (fun v _ => by simp), cnt_single m u hu']
    · rw [cnt_congr m (fun v => (true :: v) == (true :: u)) (fun w => w == u) (fun v _ => by simp),
        cnt_zero m (fun v => (false :: v) == (true :: u)) (fun v _ => by simp), cnt_single m u hu']
  | _ + 1, [], hu => by simp at hu
/-- Records reached: the target vectors some selection of columns gives. -/
def imC (m : Nat) (cs : List (List Bool)) : Nat :=
  cnt m (fun w => decide (0 < cnt cs.length (fun v => apply m cs v == w)))
/-- The radical: selections that give zero. -/
def kerC (m : Nat) (cs : List (List Bool)) : Nat := cnt cs.length (fun v => apply m cs v == zeros m)
theorem inIm_iff (m : Nat) (cs : List (List Bool)) (w : List Bool) :
    decide (0 < cnt cs.length (fun v => apply m cs v == w)) = true ↔ ∃ v, v.length = cs.length ∧ apply m cs v = w := by
  simp only [decide_eq_true_eq]
  constructor
  · intro h; obtain ⟨v, hv, e⟩ := cnt_pos _ _ h; exact ⟨v, hv, by simpa using e⟩
  · intro ⟨v, hv, e⟩; exact cnt_pos_of _ _ v hv (by simp [e])
theorem xorL_cancel (c w : List Bool) (h : c.length = w.length) : xorL c (xorL c w) = w := by
  rw [← xorL_assoc c c w rfl h, xorL_self, h, zeros_xorL]
theorem xorL_zeros' (c : List Bool) (m : Nat) (h : c.length = m) : xorL c (zeros m) = c := by
  rw [← h, xorL_zeros]
theorem zeros_xorL' (c : List Bool) (m : Nat) (h : c.length = m) : xorL (zeros m) c = c := by
  rw [← h, zeros_xorL]
/-- Rank–nullity, counted: some r ≤ n makes the records 2^r and the radical 2^(n − r). -/
theorem rank_count (m : Nat) : ∀ cs : List (List Bool), (∀ c ∈ cs, c.length = m) →
    ∃ r, r ≤ cs.length ∧ imC m cs = 2 ^ r ∧ kerC m cs = 2 ^ (cs.length - r)
  | [], _ => by
    refine ⟨0, Nat.le_refl _, ?_, ?_⟩
    · show cnt m (fun w => decide (0 < cnt 0 (fun v => zeros m == w))) = 1
      rw [cnt_congr m _ (fun w => w == zeros m) (fun w _ => by
        simp only [cnt]; by_cases e : w = zeros m
        · subst e; simp
        · have : (zeros m == w) = false := by simp; exact fun h => e h.symm
          simp [this, e])]
      exact cnt_single m _ (by simp [zeros])
    · show cnt 0 (fun v => zeros m == zeros m) = 2 ^ 0; simp [cnt]
  | c :: cs, h => by
    have hc := h c (List.mem_cons_self c cs)
    have h' : ∀ c' ∈ cs, c'.length = m := fun c' hc' => h c' (List.mem_cons_of_mem c hc')
    obtain ⟨r, hr, him, hker⟩ := rank_count m cs h'
    have AL := fun v => apply_length m cs v h'
    have ker_split : kerC m (c :: cs) = kerC m cs + cnt cs.length (fun v => xorL c (apply m cs v) == zeros m) := by
      show cnt (cs.length + 1) _ = _
      simp only [cnt, apply, Bool.false_eq_true, if_false, if_true, ite_true]
      congr 1
      apply cnt_congr; intro v _
      rw [zeros_xorL' _ m (AL v)]
    have im_split : imC m (c :: cs) = cnt m (fun w =>
        decide (0 < cnt cs.length (fun v => apply m cs v == w)) ||
        decide (0 < cnt cs.length (fun v => apply m cs v == xorL c w))) := by
      show cnt m _ = _
      apply cnt_congr; intro w hw
      show decide (0 < cnt (cs.length + 1) _) = _
      simp only [cnt, apply, Bool.false_eq_true, if_false, if_true, ite_true]
      have e0 : cnt cs.length (fun v => xorL (zeros m) (apply m cs v) == w) = cnt cs.length (fun v => apply m cs v == w) :=
        cnt_congr _ _ _ fun v _ => by rw [zeros_xorL' _ m (AL v)]
      have e1 : cnt cs.length (fun v => xorL c (apply m cs v) == w) = cnt cs.length (fun v => apply m cs v == xorL c w) :=
        cnt_congr _ _ _ fun v _ => by
          apply Bool.eq_iff_iff.mpr; simp only [beq_iff_eq]
          exact xorL_eq_iff c (apply m cs v) w (by rw [hc, AL]) (by rw [AL, hw])
      rw [e0, e1]
      by_cases p1 : 0 < cnt cs.length (fun v => apply m cs v == w) <;>
        by_cases p2 : 0 < cnt cs.length (fun v => apply m cs v == xorL c w) <;> simp [p1, p2] <;> omega
    by_cases reach : ∃ v0, v0.length = cs.length ∧ apply m cs v0 = c
    · obtain ⟨v0, hv0, e0⟩ := reach
      refine ⟨r, by simp; omega, ?_, ?_⟩
      · rw [im_split, ← him]
        apply cnt_congr; intro w hw
        have same : decide (0 < cnt cs.length (fun v => apply m cs v == xorL c w)) =
            decide (0 < cnt cs.length (fun v => apply m cs v == w)) := by
          apply Bool.eq_iff_iff.mpr
          rw [inIm_iff, inIm_iff]
          constructor
          · intro ⟨v, hv, e⟩
            refine ⟨xorL v v0, by rw [xorL_length v v0 (by rw [hv, hv0]), hv], ?_⟩
            rw [apply_xor m cs v v0 h' hv hv0, e, e0, xorL_comm, xorL_cancel c w (by rw [hc, hw])]
          · intro ⟨v, hv, e⟩
            refine ⟨xorL v v0, by rw [xorL_length v v0 (by rw [hv, hv0]), hv], ?_⟩
            rw [apply_xor m cs v v0 h' hv hv0, e, e0, xorL_comm]
        rw [same]; cases decide (0 < cnt cs.length (fun v => apply m cs v == w)) <;> rfl
      · rw [ker_split]
        have tr : cnt cs.length (fun v => xorL c (apply m cs v) == zeros m) = kerC m cs := by
          show _ = cnt cs.length (fun v => apply m cs v == zeros m)
          have t := cnt_translate cs.length v0 (fun v => apply m cs v == zeros m) hv0
          simp only at t
          rw [← t]
          apply cnt_congr; intro v hv
          rw [apply_xor m cs v0 v h' hv0 hv, e0]
        rw [tr, hker]
        have : cs.length + 1 - r = (cs.length - r) + 1 := by omega
        simp only [List.length_cons]; rw [this, Nat.pow_succ]; omega
    · refine ⟨r + 1, by simp; omega, ?_, ?_⟩
      · have t := cnt_translate m c (fun w => decide (0 < cnt cs.length (fun v => apply m cs v == w))) hc
        simp only at t
        rw [im_split, cnt_or, t, ← imC, him, Nat.pow_succ]
        · omega
        · intro w hw
          apply Bool.eq_false_iff.mpr; intro both
          simp only [Bool.and_eq_true] at both
          obtain ⟨v1, hv1, e1⟩ := (inIm_iff m cs w).mp both.1
          obtain ⟨v2, hv2, e2⟩ := (inIm_iff m cs _).mp both.2
          apply reach
          refine ⟨xorL v1 v2, by rw [xorL_length v1 v2 (by rw [hv1, hv2]), hv1], ?_⟩
          rw [apply_xor m cs v1 v2 h' hv1 hv2, e1, e2, xorL_comm w (xorL c w),
            xorL_assoc c w w (by rw [hc, hw]) rfl, xorL_self, xorL_zeros' c _ (by rw [hc, hw])]
      · rw [ker_split, cnt_zero _ _ (fun v hv => by
          apply Bool.eq_false_iff.mpr; intro e
          simp only [beq_iff_eq] at e
          have := (xorL_eq_iff c (apply m cs v) (zeros m) (by rw [hc, AL]) (by rw [AL]; simp [zeros])).mp e
          rw [xorL_zeros' c m hc] at this
          exact reach ⟨v, hv, this⟩), hker]
        simp only [List.length_cons, Nat.add_zero]
        rw [show cs.length + 1 - (r + 1) = cs.length - r by omega]
/-- The index formula: records times radical is 2^n, both powers of two; so the records number 2^(n − d) when the
    radical has 2^d elements (section 1.12's Theorem B, "2^(dim V − dim rad B)"). -/
theorem index_formula (m : Nat) (cs : List (List Bool)) (h : ∀ c ∈ cs, c.length = m) :
    imC m cs * kerC m cs = 2 ^ cs.length ∧ ∃ d, d ≤ cs.length ∧ kerC m cs = 2 ^ d ∧ imC m cs = 2 ^ (cs.length - d) := by
  obtain ⟨r, hr, him, hker⟩ := rank_count m cs h
  refine ⟨by rw [him, hker, ← Nat.pow_add]; congr 1; omega, cs.length - r, by omega, hker, ?_⟩
  rw [him]; congr 1; omega
end RankCount

/-! ## 65. Witness flips in general (1.16 item 10, `witness-scalar`; checked before in 1 to 3 cells). In every
    separating comparison space: each flip minus the identity has rank one; two distinct flips composed, minus the
    identity, have rank two; and the turns by witnesses of any one distinction d generate every turn. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem flip_minus_id (v x : V) : C.add (C.T v x) x = C.sm (C.B v x) v := by
  unfold T
  cases C.B v x
  · show C.add x x = C.zero; exact C.add_self x
  · show C.add (C.add x v) x = v
    rw [C.add_comm x v, C.add_assoc, C.add_self, C.add_zero]
/-- Rank one: T_v − I takes only the values 0 and v, and it takes v. -/
theorem flip_rank_one (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (v : V) (hv : v ≠ C.zero) :
    (∀ x, C.add (C.T v x) x = C.zero ∨ C.add (C.T v x) x = v) ∧ ∃ x, C.add (C.T v x) x = v := by
  refine ⟨fun x => ?_, ?_⟩
  · rw [flip_minus_id]; cases C.B v x
    · exact Or.inl rfl
    · exact Or.inr rfl
  · obtain ⟨y, hy⟩ := nondeg v hv
    exact ⟨y, by rw [flip_minus_id, C.B_symm, hy]; rfl⟩
theorem two_flips_value (u v x : V) :
    C.add (C.T u (C.T v x)) x = C.add (C.sm (C.B u (C.T v x)) u) (C.sm (C.B v x) v) := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  rw [← flip_minus_id, ← flip_minus_id]
  have e : C.add (C.add (C.T u (C.T v x)) (C.T v x)) (C.add (C.T v x) x) =
      C.add (C.T u (C.T v x)) (C.add (C.add (C.T v x) (C.T v x)) x) := by ac_rfl
  rw [e, C.add_self, C.zero_add']
/-- Rank two: for distinct nonzero u and v, T_u T_v − I takes values in span{u, v} and takes both u and v. -/
theorem two_flips_rank_two (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (u v : V) (hu : u ≠ C.zero)
    (hv : v ≠ C.zero) (huv : u ≠ v) :
    (∀ x, ∃ c1 c2 : Bool, C.add (C.T u (C.T v x)) x = C.add (C.sm c1 u) (C.sm c2 v)) ∧
    (∃ x, C.add (C.T u (C.T v x)) x = u) ∧ (∃ x, C.add (C.T u (C.T v x)) x = v) := by
  refine ⟨fun x => ⟨_, _, C.two_flips_value u v x⟩, ?_, ?_⟩
  · obtain ⟨z, hzu, hzv⟩ := C.prescribe nondeg u v hu hv huv true false
    refine ⟨z, ?_⟩
    rw [two_flips_value, C.B_symm v z, hzv, C.turn_keeps v z (by rw [C.B_symm]; exact hzv), C.B_symm u z, hzu]
    show C.add u C.zero = u; rw [C.add_zero]
  · obtain ⟨z, hzu, hzv⟩ := C.prescribe nondeg u v hu hv huv (C.B u v) true
    refine ⟨z, ?_⟩
    have hT : C.T v z = C.add z v := by unfold T; rw [C.B_symm, hzv]; rfl
    have hB : C.B u (C.T v z) = false := by
      rw [hT, C.B_add_right, C.B_symm u z, hzu]; cases C.B u v <;> rfl
    rw [two_flips_value, hB, C.B_symm v z, hzv]
    show C.add C.zero v = v; rw [C.zero_add']
/-- The witnesses of one distinction generate every turn. -/
theorem witnesses_generate (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (d : V) (hd : d ≠ C.zero) (v : V) :
    ∃ l : List V, (∀ a ∈ l, C.B a d = true) ∧ ∀ y, C.turns l y = C.T v y := by
  by_cases hv0 : v = C.zero
  · exact ⟨[], fun _ h => (by cases h), fun y => by rw [hv0, C.T_by_zero]; rfl⟩
  cases hvd : C.B v d
  · obtain ⟨a, had, hav⟩ : ∃ a, C.B a d = true ∧ C.B a v = true := by
      by_cases e : v = d
      · obtain ⟨a, ha⟩ := nondeg d hd; exact ⟨a, ha, by rw [e]; exact ha⟩
      · obtain ⟨a, h1, h2⟩ := C.prescribe nondeg d v hd hv0 (Ne.symm e) true true; exact ⟨a, h1, h2⟩
    refine ⟨[a, C.add a v, a], fun b hb => ?_, fun y => C.witness_flip a v y hav⟩
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hb
    rcases hb with e | e | e <;> subst e
    · exact had
    · rw [C.B_add_left, had, hvd]; rfl
    · exact had
  · exact ⟨[v], fun b hb => by simp only [List.mem_singleton] at hb; rw [hb]; exact hvd, fun y => rfl⟩
end Comparison

/-! ## 66. One message for several readers (`obl-reconciliation-20261220/Release.md`), for every domain and every set
    of readers: a legal message exists exactly when no conflict sits inside a forced class, and an alphabet suffices
    exactly when the forced classes can be coloured from it with every conflict getting two colours. -/
namespace Release
variable {X D σ ρ κ : Type} (S : X → σ) (R : D → X → ρ) (Q : D → X → κ)
/-- Forced equal: equal encoder reading, or some reader with the same view and the same answer, closed under
    symmetry and chains. -/
inductive Forced : X → X → Prop
  | enc {x y} : S x = S y → Forced x y
  | reader {x y} (d : D) : R d x = R d y → Q d x = Q d y → Forced x y
  | refl (x) : Forced x x
  | symm {x y} : Forced x y → Forced y x
  | trans {x y z} : Forced x y → Forced y z → Forced x z
/-- A conflict: some reader with the same view and a different answer. -/
def Conflict (x y : X) : Prop := ∃ d, R d x = R d y ∧ Q d x ≠ Q d y
/-- The three conditions on one message L (`obl-reconciliation-20261220/Release.md`, lines 9 to 11). -/
def Legal {A : Type} (L : X → A) : Prop :=
  (∀ x y, S x = S y → L x = L y) ∧
  (∀ d x y, R d x = R d y → Q d x = Q d y → L x = L y) ∧
  (∀ d x y, R d x = R d y → L x = L y → Q d x = Q d y)
theorem legal_const {A : Type} (L : X → A) (h : Legal S R Q L) {x y : X} (f : Forced S R Q x y) : L x = L y := by
  induction f with
  | enc e => exact h.1 _ _ e
  | reader d e1 e2 => exact h.2.1 d _ _ e1 e2
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
def forcedSetoid : Setoid X := ⟨Forced S R Q, ⟨Forced.refl, Forced.symm, Forced.trans⟩⟩
/-- One message for several readers: a legal message exists (unrestricted alphabet) exactly when no conflict has
    both ends in one forced class. -/
theorem message_exists_iff :
    (∃ (A : Type) (L : X → A), Legal S R Q L) ↔ ¬ ∃ x y, Forced S R Q x y ∧ Conflict R Q x y := by
  constructor
  · intro ⟨A, L, h⟩ ⟨x, y, f, d, e1, e2⟩
    exact e2 (h.2.2 d x y e1 (legal_const S R Q L h f))
  · intro hno
    refine ⟨Quotient (forcedSetoid S R Q), fun x => Quotient.mk _ x, ?_, ?_, ?_⟩
    · intro x y e; exact Quotient.sound (Forced.enc e)
    · intro d x y e1 e2; exact Quotient.sound (Forced.reader d e1 e2)
    · intro d x y e1 e2
      apply Classical.byContradiction; intro hq
      exact hno ⟨x, y, Quotient.exact e2, d, e1, hq⟩
/-- And a given alphabet A suffices exactly when the forced classes can be coloured from A so that every conflict
    gets two colours. -/
theorem alphabet_iff (A : Type) :
    (∃ L : X → A, Legal S R Q L) ↔
    ∃ c : Quotient (forcedSetoid S R Q) → A, ∀ x y, Conflict R Q x y →
      c (Quotient.mk _ x) ≠ c (Quotient.mk _ y) := by
  constructor
  · intro ⟨L, h⟩
    refine ⟨Quotient.lift L (fun x y f => legal_const S R Q L h f), fun x y ⟨d, e1, e2⟩ e => ?_⟩
    exact e2 (h.2.2 d x y e1 e)
  · intro ⟨c, hc⟩
    refine ⟨fun x => c (Quotient.mk _ x), ?_, ?_, ?_⟩
    · intro x y e; show c _ = c _; rw [Quotient.sound (Forced.enc e : Forced S R Q x y)]
    · intro d x y e1 e2; show c _ = c _; rw [Quotient.sound (Forced.reader d e1 e2 : Forced S R Q x y)]
    · intro d x y e1 e2
      apply Classical.byContradiction; intro hq
      exact hc x y ⟨d, e1, hq⟩ e2
end Release

/-! ## 67. The Reset Lifetime Theorem (`3-studies/whole-picture-and-reviews/recovery-export/README.md`, lines 21 to 29):
    a fixed reversible step on a bit and N reservoir states, fed arbitrary bits and asked to output 0 each time, has
    at most ⌊N/2^n⌋ starting states that survive n rounds; the record's construction attains it at every n. -/
namespace ResetLifetime
/-- Starting states that output 0 on every n-bit input sequence. -/
def inS (U : Bool → Nat → Bool × Nat) : Nat → Nat → Bool
  | 0, _ => true
  | n + 1, e => (!(U false e).1 && inS U n (U false e).2) && (!(U true e).1 && inS U n (U true e).2)
def cnt (U : Bool → Nat → Bool × Nat) (N n : Nat) : Nat := ((List.range N).filter (inS U n)).length
theorem nodup_map_on {A B : Type} (f : A → B) : ∀ l : List A, l.Nodup → (∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) →
    (l.map f).Nodup
  | [], _, _ => List.nodup_nil
  | a :: l, hn, h => by
    rw [List.map_cons, List.nodup_cons]
    have hn' := List.nodup_cons.mp hn
    refine ⟨fun hm => ?_, nodup_map_on f l hn'.2 fun x hx y hy e => h x (List.mem_cons_of_mem a hx) y (List.mem_cons_of_mem a hy) e⟩
    obtain ⟨y, hy, e⟩ := List.mem_map.mp hm
    exact hn'.1 (h y (List.mem_cons_of_mem a hy) a (List.mem_cons_self a l) e ▸ hy)
/-- Each round at least halves the surviving states: 2|S_(n+1)| ≤ |S_n|. -/
theorem halving (U : Bool → Nat → Bool × Nat) (N n : Nat) (hU : ∀ b e, e < N → (U b e).2 < N)
    (inj : ∀ b e b' e', e < N → e' < N → U b e = U b' e' → b = b' ∧ e = e') :
    2 * cnt U N (n + 1) ≤ cnt U N n := by
  let A := (List.range N).filter (inS U (n + 1))
  have hA : A.Nodup := (List.nodup_range N).filter _
  have memA : ∀ e ∈ A, e < N ∧ inS U (n + 1) e = true := fun e he => by
    have := List.mem_filter.mp he; exact ⟨List.mem_range.mp this.1, this.2⟩
  have out0 : ∀ e ∈ A, ∀ b, (U b e).1 = false ∧ inS U n (U b e).2 = true := fun e he b => by
    have h := (memA e he).2
    simp only [inS, Bool.and_eq_true, Bool.not_eq_true'] at h
    cases b
    · exact ⟨h.1.1, h.1.2⟩
    · exact ⟨h.2.1, h.2.2⟩
  let L := A.map (fun e => (U false e).2) ++ A.map (fun e => (U true e).2)
  have hL : L.Nodup := by
    apply nodup_append_of
    · exact nodup_map_on _ A hA fun x hx y hy e =>
        (inj false x false y (memA x hx).1 (memA y hy).1 (Prod.ext (by rw [(out0 x hx false).1, (out0 y hy false).1]) e)).2
    · exact nodup_map_on _ A hA fun x hx y hy e =>
        (inj true x true y (memA x hx).1 (memA y hy).1 (Prod.ext (by rw [(out0 x hx true).1, (out0 y hy true).1]) e)).2
    · intro q hq hq'
      obtain ⟨x, hx, ex⟩ := List.mem_map.mp hq
      obtain ⟨y, hy, ey⟩ := List.mem_map.mp hq'
      have := inj false x true y (memA x hx).1 (memA y hy).1
        (Prod.ext (by rw [(out0 x hx false).1, (out0 y hy true).1]) (ex.trans ey.symm))
      exact absurd this.1 (by decide)
  have sub : ∀ q ∈ L, q ∈ (List.range N).filter (inS U n) := by
    intro q hq
    rcases List.mem_append.mp hq with h | h <;> obtain ⟨x, hx, ex⟩ := List.mem_map.mp h <;> rw [← ex] <;>
      exact List.mem_filter.mpr ⟨List.mem_range.mpr (hU _ x (memA x hx).1), (out0 x hx _).2⟩
  have := nodup_length_le L _ hL sub
  simp only [L, List.length_append, List.length_map] at this
  show 2 * A.length ≤ _; unfold cnt; omega
theorem filter_true_len : ∀ N, ((List.range N).filter (fun _ => true)).length = N
  | 0 => rfl
  | N + 1 => by rw [List.range_succ, List.filter_append, List.length_append, filter_true_len N]; simp
/-- The Reset Lifetime Theorem: 2^n · |S_n| ≤ N, that is |S_n| ≤ ⌊N/2^n⌋. -/
theorem lifetime (U : Bool → Nat → Bool × Nat) (N : Nat) (hU : ∀ b e, e < N → (U b e).2 < N)
    (inj : ∀ b e b' e', e < N → e' < N → U b e = U b' e' → b = b' ∧ e = e') :
    ∀ n, 2 ^ n * cnt U N n ≤ N ∧ cnt U N n ≤ N / 2 ^ n := by
  have main : ∀ n, 2 ^ n * cnt U N n ≤ N := by
    intro n
    induction n with
    | zero =>
      show 1 * ((List.range N).filter (fun _ => true)).length ≤ N
      rw [filter_true_len]; omega
    | succ n ih =>
      have h := halving U N n hU inj
      have : 2 ^ (n + 1) * cnt U N (n + 1) = 2 ^ n * (2 * cnt U N (n + 1)) := by
        rw [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm 2]
      rw [this]; exact Nat.le_trans (Nat.mul_le_mul_left _ h) ih
  intro n
  exact ⟨main n, (Nat.le_div_iff_mul_le (Nat.pos_pow_of_pos n (by decide))).mpr (by rw [Nat.mul_comm]; exact main n)⟩
/-- The record's construction: (b, e) goes to the quotient and remainder of 2e + b on division by N. -/
def U0 (N : Nat) (b : Bool) (e : Nat) : Bool × Nat := (decide (N ≤ 2 * e + b.toNat), (2 * e + b.toNat) % N)
theorem U0_maps (N : Nat) (b : Bool) (e : Nat) (he : e < N) : (U0 N b e).2 < N := Nat.mod_lt _ (by omega)
theorem U0_inj (N : Nat) (b : Bool) (e : Nat) (b' : Bool) (e' : Nat) (he : e < N) (he' : e' < N)
    (h : U0 N b e = U0 N b' e') : b = b' ∧ e = e' := by
  simp only [U0, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  have k : ∀ x, x < 2 * N → x = (if N ≤ x then N else 0) + x % N := fun x hx => by
    by_cases c : N ≤ x
    · rw [if_pos c, Nat.mod_eq_sub_mod c, Nat.mod_eq_of_lt (by omega)]; omega
    · rw [if_neg c, Nat.mod_eq_of_lt (by omega)]; omega
  have hb : ∀ c : Bool, c.toNat ≤ 1 := fun c => by cases c <;> decide
  have x1 := k (2 * e + b.toNat) (by have := hb b; omega)
  have x2 := k (2 * e' + b'.toNat) (by have := hb b'; omega)
  have eq : 2 * e + b.toNat = 2 * e' + b'.toNat := by
    rw [x1, x2, h2]
    have : (N ≤ 2 * e + b.toNat) ↔ (N ≤ 2 * e' + b'.toNat) := by simpa using h1
    by_cases c : N ≤ 2 * e + b.toNat
    · rw [if_pos c, if_pos (this.mp c)]
    · rw [if_neg c, if_neg (fun c' => c (this.mpr c'))]
  cases b <;> cases b' <;> simp at eq ⊢ <;> omega
/-- It survives n rounds from e exactly when 2^n (e + 1) ≤ N. -/
theorem U0_survives (N : Nat) : ∀ n e, e < N → (inS (U0 N) n e = true ↔ 2 ^ n * (e + 1) ≤ N) := by
  intro n
  induction n with
  | zero => intro e he; simp [inS]; omega
  | succ n ih =>
    intro e he
    simp only [inS, U0, Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, Nat.not_le]
    simp only [Bool.toNat_false, Bool.toNat_true, Nat.add_zero]
    have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
    have e2 : 2 ^ (n + 1) * (e + 1) = 2 ^ n * (2 * e + 1 + 1) := by
      rw [Nat.pow_succ, Nat.mul_assoc, show 2 * (e + 1) = 2 * e + 1 + 1 by omega]
    rw [e2]
    constructor
    · intro ⟨⟨_, _⟩, ⟨h3, h4⟩⟩
      rw [Nat.mod_eq_of_lt h3] at h4
      exact (ih _ h3).mp h4
    · intro h
      have big : 2 * e + 1 + 1 ≤ 2 ^ n * (2 * e + 1 + 1) := Nat.le_mul_of_pos_left _ p
      have h3 : 2 * e + 1 < N := by omega
      have h0 : 2 * e < N := by omega
      refine ⟨⟨h0, ?_⟩, ⟨h3, ?_⟩⟩
      · rw [Nat.mod_eq_of_lt h0]
        exact (ih _ h0).mpr (Nat.le_trans (Nat.mul_le_mul_left _ (by omega)) h)
      · rw [Nat.mod_eq_of_lt h3]; exact (ih _ h3).mpr h
theorem count_below (K : Nat) : ∀ N, ((List.range N).filter (fun e => decide (e < K))).length = min K N
  | 0 => by simp
  | N + 1 => by
    rw [List.range_succ, List.filter_append, List.length_append, count_below K N]
    by_cases h : N < K
    · simp [h]; omega
    · simp [h]; omega
/-- Sharp at every n: the construction keeps exactly ⌊N/2^n⌋ starting states. -/
theorem U0_sharp (N n : Nat) : cnt (U0 N) N n = N / 2 ^ n := by
  have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
  unfold cnt
  rw [show (List.range N).filter (inS (U0 N) n) = (List.range N).filter (fun e => decide (e < N / 2 ^ n)) from
    List.filter_congr fun e he => by
      have he' := List.mem_range.mp he
      apply Bool.eq_iff_iff.mpr
      rw [U0_survives N n e he', decide_eq_true_eq]
      show 2 ^ n * (e + 1) ≤ N ↔ e + 1 ≤ N / 2 ^ n
      rw [Nat.le_div_iff_mul_le p, Nat.mul_comm]]
  rw [count_below]; exact Nat.min_eq_left (Nat.div_le_self _ _)
end ResetLifetime

/-! ## 68. The Directional Preparation Theorem (same file, line 33): for N = 2^k the forward device (row 86's
    construction) and its inverse, the backward device, each accept 2^(k−n) preparations for n ≤ k rounds, and exactly
    2^max(k−2n, 0) preparations work in both directions. -/
namespace Directional
open ResetLifetime
/-- The backward device: the inverse step. Input q enters at the top bit; the lowest bit leaves. -/
def V0 (k : Nat) (q : Bool) (r : Nat) : Bool × Nat := (decide (r % 2 = 1), q.toNat * 2 ^ (k - 1) + r / 2)
theorem mod_two_mul (r P : Nat) : r % (2 * P) = 0 ↔ r % 2 = 0 ∧ (r / 2) % P = 0 := by
  have hr : r = 2 * (r / 2) + r % 2 := (Nat.div_add_mod r 2).symm
  have ht : r % 2 < 2 := Nat.mod_lt _ (by decide)
  constructor
  · intro h
    have h2 : r % 2 = 0 := by
      have := Nat.mod_mod_of_dvd r (Nat.dvd_mul_right 2 P); rw [h, Nat.zero_mod] at this; exact this.symm
    refine ⟨h2, ?_⟩
    rw [hr, h2, Nat.add_zero, Nat.mul_mod_mul_left] at h; omega
  · intro ⟨h2, h3⟩
    rw [hr, h2, Nat.add_zero, Nat.mul_mod_mul_left, h3]
/-- The backward device survives n ≤ k rounds from r < 2^k exactly when the n lowest bits of r are 0. -/
theorem V0_survives (k : Nat) : ∀ n r, n ≤ k → r < 2 ^ k → (inS (V0 k) n r = true ↔ r % 2 ^ n = 0) := by
  intro n
  induction n with
  | zero => intro r _ _; simp [inS, Nat.mod_one]
  | succ n ih =>
    intro r hn hr
    have hk1 : 2 ^ n ∣ 2 ^ (k - 1) := Nat.pow_dvd_pow 2 (by omega)
    have top : 2 ^ (k - 1) + r / 2 < 2 ^ k := by
      have : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← Nat.pow_succ']; congr 1; omega
      omega
    have low : r / 2 < 2 ^ k := by omega
    simp only [inS, V0, Bool.toNat_false, Bool.toNat_true, Nat.zero_mul, Nat.one_mul, Nat.zero_add,
      Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not]
    rw [ih _ (by omega) low, ih _ (by omega) top]
    rw [show 2 ^ (n + 1) = 2 * 2 ^ n from by rw [Nat.pow_succ, Nat.mul_comm],
      mod_two_mul r _]
    have shift : (2 ^ (k - 1) + r / 2) % 2 ^ n = (r / 2) % 2 ^ n := by
      rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hk1, Nat.zero_add, Nat.mod_mod]
    rw [shift]
    constructor
    · intro ⟨⟨h1, h2⟩, _⟩; exact ⟨by omega, h2⟩
    · intro ⟨h1, h2⟩; exact ⟨⟨by omega, h2⟩, ⟨by omega, h2⟩⟩

theorem V0_maps (k : Nat) (_hk : 1 ≤ k) (q : Bool) (r : Nat) (hr : r < 2 ^ k) : (V0 k q r).2 < 2 ^ k := by
  have e : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← Nat.pow_succ']; congr 1; omega
  show q.toNat * 2 ^ (k - 1) + r / 2 < 2 ^ k
  cases q <;> simp <;> omega
theorem V0_inj (k : Nat) (_hk : 1 ≤ k) (q : Bool) (r : Nat) (q' : Bool) (r' : Nat) (hr : r < 2 ^ k) (hr' : r' < 2 ^ k)
    (h : V0 k q r = V0 k q' r') : q = q' ∧ r = r' := by
  have e : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← Nat.pow_succ']; congr 1; omega
  simp only [V0, Prod.mk.injEq, decide_eq_decide] at h
  obtain ⟨h1, h2⟩ := h
  have d1 := Nat.div_add_mod r 2; have d2 := Nat.div_add_mod r' 2
  cases q <;> cases q' <;> simp at h2 <;> refine ⟨by first | rfl | omega, by omega⟩
/-- The forward device survives n ≤ k rounds from e exactly when e < 2^(k − n): its n top bits are 0. -/
theorem U0_survives_pow (k n e : Nat) (hn : n ≤ k) (he : e < 2 ^ k) :
    inS (U0 (2 ^ k)) n e = true ↔ e < 2 ^ (k - n) := by
  rw [U0_survives _ n e he]
  have split : 2 ^ k = 2 ^ n * 2 ^ (k - n) := by rw [← Nat.pow_add]; congr 1; omega
  rw [split]
  have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
  constructor
  · intro h; exact Nat.le_of_mul_le_mul_left h p
  · intro h; exact Nat.mul_le_mul_left _ h
theorem block (P Q : Nat) (hP : 0 < P) (hQ : ((List.range (P * Q)).filter (fun r => decide (r % P = 0))).length = Q) :
    ∀ j, j ≤ P → ((List.range (P * Q + j)).filter (fun r => decide (r % P = 0))).length = Q + (if j = 0 then 0 else 1)
  | 0, _ => by simpa using hQ
  | j + 1, hj => by
    rw [show P * Q + (j + 1) = (P * Q + j) + 1 by omega, List.range_succ, List.filter_append, List.length_append,
      block P Q hP hQ j (by omega)]
    have m : (P * Q + j) % P = j := by
      rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
    by_cases j0 : j = 0
    · subst j0; simp [m]
    · simp [m, j0]
/-- Multiples of P below P·Q number Q. -/
theorem multiples (P : Nat) (hP : 0 < P) : ∀ Q, ((List.range (P * Q)).filter (fun r => decide (r % P = 0))).length = Q
  | 0 => by simp
  | Q + 1 => by
    have := block P Q hP (multiples P hP Q) P (Nat.le_refl P)
    rw [show P * (Q + 1) = P * Q + P by rw [Nat.mul_succ]]
    rw [this]; simp; omega
theorem restrict (K : Nat) (p : Nat → Bool) : ∀ d,
    ((List.range (K + d)).filter (fun e => decide (e < K) && p e)).length = ((List.range K).filter p).length
  | 0 => by
    rw [Nat.add_zero]; congr 1; apply List.filter_congr; intro e he
    have := List.mem_range.mp he; simp [this]
  | d + 1 => by
    rw [show K + (d + 1) = (K + d) + 1 by omega, List.range_succ, List.filter_append, List.length_append, restrict K p d]
    simp; intro h; omega
/-- The backward device also accepts exactly 2^(k − n) preparations. -/
theorem V0_count (k n : Nat) (hn : n ≤ k) : cnt (V0 k) (2 ^ k) n = 2 ^ (k - n) := by
  unfold cnt
  have split : 2 ^ k = 2 ^ n * 2 ^ (k - n) := by rw [← Nat.pow_add]; congr 1; omega
  rw [List.filter_congr (q := fun r => decide (r % 2 ^ n = 0)) (fun r hr => by
    apply Bool.eq_iff_iff.mpr; rw [V0_survives k n r hn (List.mem_range.mp hr), decide_eq_true_eq])]
  rw [split]; exact multiples _ (Nat.pos_pow_of_pos n (by decide)) _
/-- And the forward device: 2^(k − n). -/
theorem U0_count (k n : Nat) (hn : n ≤ k) : cnt (U0 (2 ^ k)) (2 ^ k) n = 2 ^ (k - n) := by
  rw [U0_sharp, Nat.pow_div hn (by decide)]
/-- Exactly 2^max(k − 2n, 0) preparations work in both directions. -/
theorem both_count (k n : Nat) (hn : n ≤ k) :
    ((List.range (2 ^ k)).filter (fun e => inS (U0 (2 ^ k)) n e && inS (V0 k) n e)).length =
      2 ^ (k - 2 * n) := by
  have p := Nat.pos_pow_of_pos n (show 0 < 2 by decide)
  have split : 2 ^ k = 2 ^ (k - n) + (2 ^ k - 2 ^ (k - n)) := by
    have : 2 ^ (k - n) ≤ 2 ^ k := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  rw [List.filter_congr (q := fun e => decide (e < 2 ^ (k - n)) && decide (e % 2 ^ n = 0)) (fun e he => by
    have he' := List.mem_range.mp he
    apply Bool.eq_iff_iff.mpr
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    rw [U0_survives_pow k n e hn he', V0_survives k n e hn he'])]
  rw [split, restrict]
  by_cases h2 : 2 * n ≤ k
  · rw [show 2 ^ (k - n) = 2 ^ n * 2 ^ (k - 2 * n) by rw [← Nat.pow_add]; congr 1; omega]
    exact multiples _ p _
  · have small : 2 ^ (k - n) ≤ 2 ^ n := Nat.pow_le_pow_right (by decide) (by omega)
    have pos := Nat.pos_pow_of_pos (k - n) (show 0 < 2 by decide)
    have := block (2 ^ n) 0 p (by simp) (2 ^ (k - n)) small
    rw [Nat.mul_zero, Nat.zero_add] at this
    rw [this, show k - 2 * n = 0 by omega]; simp; omega
/-- Beyond k rounds the forward device keeps no preparation. -/
theorem U0_beyond (k n : Nat) (hn : k < n) : cnt (U0 (2 ^ k)) (2 ^ k) n = 0 := by
  rw [U0_sharp]; apply Nat.div_eq_of_lt
  have h1 : 2 ^ k < 2 ^ (k + 1) := by rw [Nat.pow_succ]; have := Nat.pos_pow_of_pos k (show 0 < 2 by decide); omega
  exact Nat.lt_of_lt_of_le h1 (Nat.pow_le_pow_right (by decide) hn)
end Directional

/-! ## 69. The One Bit Witness Theorem, abstract part (`3-studies/exchange-and-witnesses/transport-cost/README.md`,
    lines 21 to 27). A detector reads 1 exactly on a list M of marked states. A positive pair a, b is detected when some
    preparation x gives different readings after T_a T_b and after T_b T_a. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- With B(a, b) = 1, the two orders are inverse up to one more product: T_b T_a T_b T_a = T_a T_b. -/
theorem braid_square (a b y : V) (hab : C.B a b = true) :
    C.T b (C.T a (C.T b (C.T a y))) = C.T a (C.T b y) := by
  have tab : C.T a b = C.add b a := by unfold T; rw [hab]; rfl
  have tba : C.T b a = C.add a b := by unfold T; rw [C.B_symm, hab]; rfl
  rw [C.conj b a (C.T a y), tba]
  conv => rhs; rw [← C.T_invol a y]
  rw [C.conj a b (C.T a y), tab, C.add_comm]
/-- Marks perpendicular to a positive pair hide it: both orders fix every mark. -/
theorem detect_fails (M : List V) (a b : V) (ha : ∀ e ∈ M, C.B e a = false) (hb : ∀ e ∈ M, C.B e b = false) (x : V) :
    (C.T a (C.T b x) ∈ M ↔ C.T b (C.T a x) ∈ M) := by
  have fa : ∀ e ∈ M, C.T a e = e := fun e he => C.turn_keeps a e (by rw [C.B_symm]; exact ha e he)
  have fb : ∀ e ∈ M, C.T b e = e := fun e he => C.turn_keeps b e (by rw [C.B_symm]; exact hb e he)
  constructor
  · intro h
    have hx : x = C.T a (C.T b x) := by
      calc x = C.T b (C.T a (C.T a (C.T b x))) := by rw [C.T_invol, C.T_invol]
        _ = C.T b (C.T a (C.T b x)) := by rw [fa _ h]
        _ = C.T a (C.T b x) := fb _ h
    have hxM : x ∈ M := hx ▸ h
    rw [fa x hxM, fb x hxM]; exact hxM
  · intro h
    have hx : x = C.T b (C.T a x) := by
      calc x = C.T a (C.T b (C.T b (C.T a x))) := by rw [C.T_invol, C.T_invol]
        _ = C.T a (C.T b (C.T a x)) := by rw [fb _ h]
        _ = C.T b (C.T a x) := fa _ h
    have hxM : x ∈ M := hx ▸ h
    rw [fb x hxM, fa x hxM]; exact hxM
/-- Pairwise silent marks whose perpendicular holds no positive pair detect every positive pair, with the
    preparation T_b T_a e for any mark e active with a or b. -/
theorem detect_works (M : List V) (silent : ∀ e ∈ M, ∀ e' ∈ M, C.B e e' = false)
    (lag : ∀ a b, (∀ e ∈ M, C.B e a = false) → (∀ e ∈ M, C.B e b = false) → C.B a b = false)
    (a b : V) (hab : C.B a b = true) : ∃ x, ¬ (C.T a (C.T b x) ∈ M ↔ C.T b (C.T a x) ∈ M) := by
  obtain ⟨e, he, hact⟩ : ∃ e ∈ M, C.B e a = true ∨ C.B e b = true := by
    apply Classical.byContradiction; intro hno
    have ha : ∀ e ∈ M, C.B e a = false := fun e h => by
      cases q : C.B e a
      · rfl
      · exact absurd ⟨e, h, Or.inl q⟩ hno
    have hb : ∀ e ∈ M, C.B e b = false := fun e h => by
      cases q : C.B e b
      · rfl
      · exact absurd ⟨e, h, Or.inr q⟩ hno
    rw [lag a b ha hb] at hab; cases hab
  refine ⟨C.T b (C.T a e), fun iff => ?_⟩
  have out1 : C.T a (C.T b (C.T b (C.T a e))) = e := by rw [C.T_invol, C.T_invol]
  rw [out1, C.braid_square a b e hab] at iff
  have hs := iff.mp he
  -- T_a T_b e is active with e, so it is not a mark
  have act : C.B (C.T a (C.T b e)) e = true := by
    rw [C.B_T_left, C.B_T_left, C.B_self, C.B_T, hab, C.B_symm a e, C.B_symm b e]
    revert hact; cases C.B e a <;> cases C.B e b <;> simp
  rw [silent _ hs e he] at act; cases act
end Comparison

/-! ## 70. The One Bit Witness Theorem, concrete part: the standard symplectic space on 2m cells, as bit lists. -/
namespace OneBit
open RankCount
/-- The symplectic pairing on consecutive pairs (x₀, z₀, x₁, z₁, ...). -/
def sp : List Bool → List Bool → Bool
  | a :: b :: l, c :: d :: l' => xor (xor (a && d) (b && c)) (sp l l')
  | _, _ => false
theorem two_cons (l : List Bool) (m : Nat) (h : l.length = 2 * (m + 1)) :
    ∃ a b l', l = a :: b :: l' ∧ l'.length = 2 * m := by
  match l, h with
  | a :: b :: l', h => exact ⟨a, b, l', rfl, by simp at h; omega⟩
  | [], h => simp only [List.length_nil] at h; omega
  | [_], h => simp only [List.length_singleton] at h; omega
theorem nil_of (l : List Bool) (h : l.length = 2 * 0) : l = [] := List.eq_nil_of_length_eq_zero (by simpa using h)
theorem sp_xor_right : ∀ m (x y z : List Bool), x.length = 2 * m → y.length = 2 * m → z.length = 2 * m →
    sp x (xorL y z) = xor (sp x y) (sp x z)
  | 0, x, y, z, hx, hy, hz => by rw [nil_of x hx, nil_of y hy, nil_of z hz]; rfl
  | m + 1, x, y, z, hx, hy, hz => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    obtain ⟨c, d, y', rfl, hy'⟩ := two_cons y m hy
    obtain ⟨e, f, z', rfl, hz'⟩ := two_cons z m hz
    simp only [xorL, sp]
    rw [sp_xor_right m x' y' z' hx' hy' hz']
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp
theorem sp_symm : ∀ m (x y : List Bool), x.length = 2 * m → y.length = 2 * m → sp x y = sp y x
  | 0, x, y, hx, hy => by rw [nil_of x hx, nil_of y hy]
  | m + 1, x, y, hx, hy => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    obtain ⟨c, d, y', rfl, hy'⟩ := two_cons y m hy
    simp only [sp]; rw [sp_symm m x' y' hx' hy']
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
theorem sp_self : ∀ m (x : List Bool), x.length = 2 * m → sp x x = false
  | 0, x, hx => by rw [nil_of x hx]; rfl
  | m + 1, x, hx => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    simp only [sp]; rw [sp_self m x' hx']
    cases a <;> cases b <;> rfl
theorem sp_zeros : ∀ m (x : List Bool), x.length = 2 * m → sp x (zeros (2 * m)) = false
  | 0, x, hx => by rw [nil_of x hx]; rfl
  | m + 1, x, hx => by
    obtain ⟨a, b, x', rfl, hx'⟩ := two_cons x m hx
    show sp (a :: b :: x') (false :: false :: zeros (2 * m)) = false
    simp only [sp]; rw [sp_zeros m x' hx']; cases a <;> cases b <;> rfl
/-- Nondegenerate: only the zero vector is silent with every vector. -/
theorem sp_nondeg : ∀ m (r : List Bool), r.length = 2 * m →
    (∀ z, z.length = 2 * m → sp r z = false) → r = zeros (2 * m)
  | 0, r, hr, _ => by rw [nil_of r hr]; rfl
  | m + 1, r, hr, h => by
    obtain ⟨a, b, r', rfl, hr'⟩ := two_cons r m hr
    have zl : (zeros (2 * m)).length = 2 * m := by simp [zeros]
    have ha := h (false :: true :: zeros (2 * m)) (by simp [zl]; omega)
    have hb := h (true :: false :: zeros (2 * m)) (by simp [zl]; omega)
    simp only [sp, sp_zeros m r' hr'] at ha hb
    have a0 : a = false := by revert ha; cases a <;> cases b <;> simp
    have b0 : b = false := by revert hb; cases a <;> cases b <;> simp
    subst a0; subst b0
    have rest := sp_nondeg m r' hr' fun z hz => by
      have := h (false :: false :: z) (by simp [hz]; omega); simpa [sp] using this
    rw [rest]; rfl
/-- Vectors of length n, with componentwise XOR. -/
abbrev Vec (n : Nat) := {l : List Bool // l.length = n}
/-- The comparison space on 2m cells. -/
def space (m : Nat) : Comparison (Vec (2 * m)) where
  add x y := ⟨xorL x.1 y.1, by rw [xorL_length _ _ (by rw [x.2, y.2]), x.2]⟩
  zero := ⟨zeros (2 * m), by simp [zeros]⟩
  add_comm x y := Subtype.ext (xorL_comm x.1 y.1)
  add_assoc x y z := Subtype.ext (xorL_assoc x.1 y.1 z.1 (by rw [x.2, y.2]) (by rw [y.2, z.2]))
  add_zero x := Subtype.ext (xorL_zeros' x.1 _ x.2)
  add_self x := Subtype.ext (by show xorL x.1 x.1 = zeros (2 * m); rw [xorL_self, x.2])
  B x y := sp x.1 y.1
  B_add_left x y z := by
    show sp (xorL x.1 y.1) z.1 = xor (sp x.1 z.1) (sp y.1 z.1)
    have lxy : (xorL x.1 y.1).length = 2 * m := by rw [xorL_length _ _ (by rw [x.2, y.2]), x.2]
    rw [sp_symm m _ _ lxy z.2, sp_xor_right m z.1 x.1 y.1 z.2 x.2 y.2, sp_symm m z.1 x.1 z.2 x.2,
      sp_symm m z.1 y.1 z.2 y.2]
  B_symm x y := sp_symm m x.1 y.1 x.2 y.2
  B_self x := sp_self m x.1 x.2
theorem space_nondeg (m : Nat) : ∀ v : Vec (2 * m), v ≠ (space m).zero → ∃ y, (space m).B y v = true := by
  intro v hv
  apply Classical.byContradiction; intro hno
  apply hv; apply Subtype.ext
  show v.1 = zeros (2 * m)
  apply sp_nondeg m v.1 v.2; intro z hz
  cases e : sp v.1 z
  · rfl
  · exfalso; apply hno; refine ⟨⟨z, hz⟩, ?_⟩
    show sp z v.1 = true; rw [sp_symm m z v.1 hz v.2]; exact e
end OneBit

namespace OneBit
open RankCount
theorem cnt_split (n : Nat) (p q : List Bool → Bool) :
    cnt n p = cnt n (fun z => p z && !q z) + cnt n (fun z => p z && q z) := by
  rw [← cnt_or n (fun z => p z && !q z) (fun z => p z && q z) (fun v _ => by
    show (p v && !q v && (p v && q v)) = false; cases p v <;> cases q v <;> rfl)]
  apply cnt_congr; intro v _; cases p v <;> cases q v <;> rfl
theorem cnt_or_le : ∀ (n : Nat) (p q : List Bool → Bool), cnt n (fun z => p z || q z) ≤ cnt n p + cnt n q
  | 0, p, q => by simp only [cnt]; by_cases hp : p [] = true <;> by_cases hq : q [] = true <;> simp_all
  | n + 1, p, q => by
    simp only [cnt]
    have h1 := cnt_or_le n (fun v => p (false :: v)) (fun v => q (false :: v))
    have h2 := cnt_or_le n (fun v => p (true :: v)) (fun v => q (true :: v))
    omega
theorem cnt_mono : ∀ (n : Nat) (p q : List Bool → Bool), (∀ z, z.length = n → p z = true → q z = true) →
    cnt n p ≤ cnt n q
  | 0, p, q, h => by
    simp only [cnt]
    by_cases hp : p [] = true <;> by_cases hq : q [] = true <;> simp_all
  | n + 1, p, q, h => by
    simp only [cnt]
    have h1 := cnt_mono n (fun v => p (false :: v)) (fun v => q (false :: v)) (fun z hz => h _ (by simp [hz]))
    have h2 := cnt_mono n (fun v => p (true :: v)) (fun v => q (true :: v)) (fun z hz => h _ (by simp [hz]))
    omega
theorem cnt_true : ∀ n, cnt n (fun _ => true) = 2 ^ n
  | 0 => rfl
  | n + 1 => by simp only [cnt]; rw [cnt_true n, Nat.pow_succ]; omega
/-- Silent with every mark. -/
def inP (M : List (List Bool)) (z : List Bool) : Bool := M.all fun w => !sp w z
theorem inP_shift (m : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = 2 * m) → ∀ q z, q.length = 2 * m →
    z.length = 2 * m → inP M q = true → inP M (xorL q z) = inP M z
  | [], _, _, _, _, _, _ => rfl
  | w :: M, hM, q, z, hq, hz, h => by
    have hw := hM w (List.mem_cons_self w M)
    simp only [inP, List.all_cons, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
    have ih := inP_shift m M (fun w' h' => hM w' (List.mem_cons_of_mem w h')) q z hq hz h.2
    simp only [inP] at ih
    rw [ih, sp_xor_right m w q z hw hq hz, h.1, Bool.false_xor]
/-- Each mark at most halves the perpendicular: 2^(2m) ≤ 2^k · |P|. -/
theorem perp_count (m : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = 2 * m) →
    2 ^ (2 * m) ≤ 2 ^ M.length * cnt (2 * m) (inP M)
  | [], _ => by
    show 2 ^ (2 * m) ≤ 1 * cnt (2 * m) (fun z => ([] : List (List Bool)).all fun w => !sp w z)
    rw [show (fun z => ([] : List (List Bool)).all fun w => !sp w z) = fun _ => true from rfl, cnt_true]; omega
  | w :: M, hM => by
    have hw := hM w (List.mem_cons_self w M)
    have hM' : ∀ w' ∈ M, w'.length = 2 * m := fun w' h' => hM w' (List.mem_cons_of_mem w h')
    have ih := perp_count m M hM'
    have eq' : cnt (2 * m) (inP (w :: M)) = cnt (2 * m) (fun z => inP M z && !sp w z) :=
      cnt_congr _ _ _ fun z _ => by simp only [inP, List.all_cons]; cases sp w z <;> cases M.all (fun w => !sp w z) <;> rfl
    have half : cnt (2 * m) (inP M) ≤ 2 * cnt (2 * m) (inP (w :: M)) := by
      rw [cnt_split _ (inP M) (sp w), eq']
      by_cases hq : ∃ q, q.length = 2 * m ∧ inP M q = true ∧ sp w q = true
      · obtain ⟨q, hql, hqP, hqw⟩ := hq
        have t := cnt_translate (2 * m) q (fun z => inP M z && sp w z) hql
        simp only at t
        rw [← t, cnt_congr _ (fun z => inP M (xorL q z) && sp w (xorL q z)) (fun z => inP M z && !sp w z) fun z hz => by
          show (inP M (xorL q z) && sp w (xorL q z)) = (inP M z && !sp w z)
          rw [inP_shift m M hM' q z hql hz hqP, sp_xor_right m w q z hw hql hz, hqw]; cases sp w z <;> rfl]
        omega
      · rw [cnt_zero _ (fun z => inP M z && sp w z) fun z hz => by
          show (inP M z && sp w z) = false
          cases h1 : inP M z <;> cases h2 : sp w z <;> simp
          exact hq ⟨z, hz, h1, h2⟩]
        omega
    show 2 ^ (2 * m) ≤ 2 ^ (M.length + 1) * _
    rw [Nat.pow_succ]
    calc 2 ^ (2 * m) ≤ 2 ^ M.length * cnt (2 * m) (inP M) := ih
      _ ≤ 2 ^ M.length * (2 * cnt (2 * m) (inP (w :: M))) := Nat.mul_le_mul_left _ half
      _ = 2 ^ M.length * 2 * cnt (2 * m) (inP (w :: M)) := by rw [Nat.mul_assoc]
/-- Membership in the span of a list. -/
def spanB (n : Nat) : List (List Bool) → List Bool → Bool
  | [], z => z == zeros n
  | w :: M, z => spanB n M z || spanB n M (xorL w z)
theorem span_count (n : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = n) → cnt n (spanB n M) ≤ 2 ^ M.length
  | [], _ => by rw [show spanB n [] = fun z => z == zeros n from rfl, cnt_single n _ (by simp [zeros])]; simp
  | w :: M, hM => by
    have hw := hM w (List.mem_cons_self w M)
    have ih := span_count n M (fun w' h' => hM w' (List.mem_cons_of_mem w h'))
    show cnt n (fun z => spanB n M z || spanB n M (xorL w z)) ≤ 2 ^ (M.length + 1)
    have t := cnt_translate n w (spanB n M) hw
    have le := cnt_or_le n (spanB n M) (fun z => spanB n M (xorL w z))
    rw [t] at le; rw [Nat.pow_succ]; omega
theorem spanB_zero (n : Nat) : ∀ M, spanB n M (zeros n) = true
  | [] => by simp [spanB]
  | w :: M => by simp only [spanB, spanB_zero n M, Bool.true_or]
theorem spanB_add (n : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = n) → ∀ x y, x.length = n → y.length = n →
    spanB n M x = true → spanB n M y = true → spanB n M (xorL x y) = true
  | [], _, x, y, hx, hy, h1, h2 => by
    simp only [spanB, beq_iff_eq] at h1 h2 ⊢; rw [h1, h2]
    have := xorL_self (zeros n); simp [zeros] at this ⊢; exact this
  | w :: M, hM, x, y, hx, hy, h1, h2 => by
    have hw := hM w (List.mem_cons_self w M)
    have hM' : ∀ w' ∈ M, w'.length = n := fun w' h' => hM w' (List.mem_cons_of_mem w h')
    have ih := spanB_add n M hM'
    have lw : ∀ u, u.length = n → (xorL w u).length = n := fun u hu => by rw [xorL_length w u (by rw [hw, hu]), hw]
    simp only [spanB, Bool.or_eq_true] at h1 h2 ⊢
    rcases h1 with a | a <;> rcases h2 with b | b
    · exact Or.inl (ih x y hx hy a b)
    · right; have := ih x _ hx (lw y hy) a b
      rwa [← xorL_assoc x w y (by rw [hx, hw]) (by rw [hw, hy]), xorL_comm x w,
        xorL_assoc w x y (by rw [hw, hx]) (by rw [hx, hy])] at this
    · right; have := ih _ y (lw x hx) hy a b
      rwa [xorL_assoc w x y (by rw [hw, hx]) (by rw [hx, hy])] at this
    · left; have := ih _ _ (lw x hx) (lw y hy) a b
      rwa [xorL_swap4 w x w y (by rw [hw, hx]) (by rw [hx, hw]) (by rw [hw, hy]), xorL_self, hw,
        zeros_xorL' _ n (by rw [xorL_length x y (by rw [hx, hy]), hx])] at this
theorem spanB_mem (n : Nat) : ∀ (M : List (List Bool)), (∀ w ∈ M, w.length = n) → ∀ w ∈ M, spanB n M w = true
  | [], _, w, h => by cases h
  | w' :: M, hM, w, h => by
    have hw' := hM w' (List.mem_cons_self w' M)
    simp only [spanB, Bool.or_eq_true]
    rcases List.mem_cons.mp h with e | e
    · subst e; right; rw [xorL_self, hw']; exact spanB_zero n M
    · left; exact spanB_mem n M (fun u hu => hM u (List.mem_cons_of_mem w' hu)) w e
def sumL (n : Nat) : List (List Bool) → List Bool
  | [] => zeros n
  | s :: l => xorL s (sumL n l)
theorem sumL_length (n : Nat) : ∀ (l : List (List Bool)), (∀ s ∈ l, s.length = n) → (sumL n l).length = n
  | [], _ => by simp [sumL, zeros]
  | s :: l, h => by
    simp only [sumL]
    have hs := h s (List.mem_cons_self s l)
    rw [xorL_length _ _ (by rw [hs, sumL_length n l (fun u hu => h u (List.mem_cons_of_mem s hu))]), hs]
theorem spanB_sum (n : Nat) (M : List (List Bool)) (hM : ∀ w ∈ M, w.length = n) :
    ∀ l : List (List Bool), (∀ s ∈ l, s ∈ M) → spanB n M (sumL n l) = true
  | [], _ => spanB_zero n M
  | s :: l, h => by
    have hs : s ∈ M := h s (List.mem_cons_self s l)
    have hl : ∀ u ∈ l, u ∈ M := fun u hu => h u (List.mem_cons_of_mem s hu)
    exact spanB_add n M hM s _ (hM s hs) (sumL_length n l fun u hu => hM u (hl u hu))
      (spanB_mem n M hM s hs) (spanB_sum n M hM l hl)
end OneBit

namespace OneBit
open RankCount
theorem sumList_val (m : Nat) : ∀ l : List (Vec (2 * m)), ((space m).sumList l).1 = sumL (2 * m) (l.map Subtype.val)
  | [] => rfl
  | a :: l => by
    show xorL a.1 ((space m).sumList l).1 = xorL a.1 (sumL (2 * m) (l.map Subtype.val))
    rw [sumList_val m l]
/-- The lower bound: if no positive pair is silent with every mark, there are at least m marks. -/
theorem lower_bound (m : Nat) (D : List (Vec (2 * m)))
    (lag : ∀ a b : Vec (2 * m), (∀ e ∈ D, (space m).B e a = false) → (∀ e ∈ D, (space m).B e b = false) →
      (space m).B a b = false) : m ≤ D.length := by
  let M := D.map Subtype.val
  have hM : ∀ w ∈ M, w.length = 2 * m := fun w hw => by obtain ⟨v, _, rfl⟩ := List.mem_map.mp hw; exact v.2
  have sub : ∀ z, z.length = 2 * m → inP M z = true → spanB (2 * m) M z = true := by
    intro z hz hP
    let v : Vec (2 * m) := ⟨z, hz⟩
    have vperp : ∀ e ∈ D, (space m).B e v = false := fun e he => by
      show sp e.1 z = false
      have := List.all_eq_true.mp hP e.1 (List.mem_map.mpr ⟨e, he, rfl⟩)
      simpa using this
    obtain ⟨l', hl', hrad⟩ := (space m).perp_perp_span D v (fun y hy => lag v y vperp hy)
    have h0 : (space m).add ((space m).sumList l') v = (space m).zero :=
      (space m).zero_of_perp (space_nondeg m) _ fun x => by rw [(space m).B_symm]; exact hrad x
    have e := (space m).eq_of_add_zero _ _ h0
    have hz' : z = sumL (2 * m) (l'.map Subtype.val) := by
      have := congrArg Subtype.val e; rw [sumList_val] at this; exact this.symm
    rw [hz']
    exact spanB_sum (2 * m) M hM _ fun s hs => by
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hs; exact List.mem_map.mpr ⟨u, hl' u hu, rfl⟩
  have c1 := perp_count m M hM
  have c2 := cnt_mono (2 * m) (inP M) (spanB (2 * m) M) sub
  have c3 := span_count (2 * m) M hM
  have len : M.length = D.length := List.length_map _ _
  rw [len] at c1 c3
  have key : 2 ^ (2 * m) ≤ 2 ^ (2 * D.length) := by
    calc 2 ^ (2 * m) ≤ 2 ^ D.length * cnt (2 * m) (inP M) := c1
      _ ≤ 2 ^ D.length * 2 ^ D.length := Nat.mul_le_mul_left _ (Nat.le_trans c2 c3)
      _ = 2 ^ (2 * D.length) := by rw [← Nat.pow_add]; congr 1; omega
  apply Classical.byContradiction; intro hlt
  have big : 2 ^ (2 * D.length + 1) ≤ 2 ^ (2 * m) := Nat.pow_le_pow_right (by decide) (by omega)
  rw [Nat.pow_succ] at big
  have p := Nat.pos_pow_of_pos (2 * D.length) (show 0 < 2 by decide)
  omega
/-- The record's marks: one X position from each coordinate pair. -/
def xmarks : Nat → List (List Bool)
  | 0 => []
  | m + 1 => (true :: false :: zeros (2 * m)) :: (xmarks m).map (fun l => false :: false :: l)
theorem xmarks_len : ∀ m, ∀ e ∈ xmarks m, e.length = 2 * m
  | 0, e, h => by cases h
  | m + 1, e, h => by
    rcases List.mem_cons.mp h with h | h
    · rw [h]; simp [zeros]; omega
    · obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h; simp [xmarks_len m l hl]; omega
theorem xmarks_count : ∀ m, (xmarks m).length = m
  | 0 => rfl
  | m + 1 => by simp [xmarks, xmarks_count m]
theorem sp_zeros_left (m : Nat) (x : List Bool) (hx : x.length = 2 * m) : sp (zeros (2 * m)) x = false := by
  rw [sp_symm m _ _ (by simp [zeros]) hx, sp_zeros m x hx]
theorem xmarks_silent : ∀ m, ∀ e ∈ xmarks m, ∀ e' ∈ xmarks m, sp e e' = false
  | 0, e, h, _, _ => by cases h
  | m + 1, e, h, e', h' => by
    have f0l : (true :: false :: zeros (2 * m)).length = 2 * (m + 1) := by simp [zeros]; omega
    rcases List.mem_cons.mp h with h | h <;> rcases List.mem_cons.mp h' with h' | h'
    · subst h; subst h'; exact sp_self (m + 1) _ f0l
    · subst h; obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h'
      simp only [sp]; rw [sp_zeros_left m l (xmarks_len m l hl)]; rfl
    · subst h'; obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h
      simp only [sp]; rw [sp_zeros m l (xmarks_len m l hl)]; rfl
    · obtain ⟨l, hl, rfl⟩ := List.mem_map.mp h; obtain ⟨l', hl', rfl⟩ := List.mem_map.mp h'
      simp only [sp]; rw [xmarks_silent m l hl l' hl']; rfl
theorem xmarks_lag : ∀ m (a b : List Bool), a.length = 2 * m → b.length = 2 * m →
    (∀ e ∈ xmarks m, sp e a = false) → (∀ e ∈ xmarks m, sp e b = false) → sp a b = false
  | 0, a, b, ha, hb, _, _ => by rw [nil_of a ha, nil_of b hb]; rfl
  | m + 1, a, b, ha, hb, h1, h2 => by
    obtain ⟨a0, a1, a', rfl, ha'⟩ := two_cons a m ha
    obtain ⟨b0, b1, b', rfl, hb'⟩ := two_cons b m hb
    have f0a := h1 _ (List.mem_cons_self _ _)
    have f0b := h2 _ (List.mem_cons_self _ _)
    simp only [sp, sp_zeros_left m a' ha', sp_zeros_left m b' hb'] at f0a f0b
    have ra : ∀ e ∈ xmarks m, sp e a' = false := fun e he => by
      have := h1 (false :: false :: e) (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨e, he, rfl⟩)); simpa [sp] using this
    have rb : ∀ e ∈ xmarks m, sp e b' = false := fun e he => by
      have := h2 (false :: false :: e) (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨e, he, rfl⟩)); simpa [sp] using this
    simp only [sp]; rw [xmarks_lag m a' b' ha' hb' ra rb]
    revert f0a f0b; cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> simp
def xmarksV (m : Nat) : List (Vec (2 * m)) := (xmarks m).pmap (fun l h => ⟨l, h⟩) (xmarks_len m)
/-- The One Bit Witness Theorem. In the 2m-cell space, the m marks detect the order of every positive pair, and every
    detector that does has at least m marks. -/
theorem one_bit_witness (m : Nat) :
    (xmarksV m).length = m ∧
    (∀ a b : Vec (2 * m), (space m).B a b = true → ∃ x,
      ¬ ((space m).T a ((space m).T b x) ∈ xmarksV m ↔ (space m).T b ((space m).T a x) ∈ xmarksV m)) ∧
    (∀ D : List (Vec (2 * m)), (∀ a b, (space m).B a b = true → ∃ x,
      ¬ ((space m).T a ((space m).T b x) ∈ D ↔ (space m).T b ((space m).T a x) ∈ D)) → m ≤ D.length) := by
  have memV : ∀ e ∈ xmarksV m, e.1 ∈ xmarks m := fun e he => by
    obtain ⟨l, hl, rfl⟩ := List.mem_pmap.mp he; exact hl
  refine ⟨by simp [xmarksV, xmarks_count], fun a b hab => ?_, fun D hD => ?_⟩
  · apply (space m).detect_works (xmarksV m) (fun e he e' he' => xmarks_silent m _ (memV e he) _ (memV e' he'))
      (fun a b ha hb => ?_) a b hab
    apply xmarks_lag m a.1 b.1 a.2 b.2
    · intro e he; exact ha ⟨e, xmarks_len m e he⟩ (List.mem_pmap.mpr ⟨e, he, rfl⟩)
    · intro e he; exact hb ⟨e, xmarks_len m e he⟩ (List.mem_pmap.mpr ⟨e, he, rfl⟩)
  · apply lower_bound m D
    intro a b ha hb
    cases hab : (space m).B a b
    · rfl
    · obtain ⟨x, hx⟩ := hD a b hab
      exact absurd ((space m).detect_fails D a b ha hb x) hx
end OneBit

/-! ## 71. The Unbounded Irreducibility Theorem (`3-studies/otherness/minimality-from-otherness/README.md`, lines 69 to 81),
    for every n ≥ 3: the record's ladder of n + 3 states fits the nine trials, repeats immediately, reaches every state,
    gives every state a different future, and admits no identification of two states. -/
namespace Ladder
inductive Q3 | X | Z | Y deriving DecidableEq
open Q3
/-- States: positions 0..n, then Z = n + 1 and Y = n + 2 (`minimality-from-otherness/README.md`, the table). -/
def ans (n s : Nat) (q : Q3) : Bool :=
  if s = 1 then q != X else if s = n + 1 then q != Z else if s = n + 2 then q != Y else false
def step (n s : Nat) : Q3 → Nat
  | X => if s ≤ n then min n (s + 1) else if s = n + 1 then n + 2 else n + 1
  | Z => if s ≤ n then (if s = 0 then n + 1 else if s = 1 then n + 2 else if s = n then n + 1 else 0)
         else if s = n + 1 then 0 else 1
  | Y => if s ≤ n then (if s = 0 then n + 2 else if s = 1 then n + 1 else 0)
         else if s = n + 1 then 1 else 0
def run (n s : Nat) : List Q3 → Nat
  | [] => s
  | q :: w => run n (step n s q) w
/-- The change seen when q then q' is asked at state s. -/
def change (n s : Nat) (q q' : Q3) : Bool := xor (ans n s q) (ans n (step n s q) q')
/-- The nine trials as observations (history from state 0, two questions, observed change). -/
def obs : List (List Q3 × Q3 × Q3 × Bool) :=
  [([], X, X, false), ([], Z, Z, false), ([], Y, Y, false)] ++
  ([(X, Z, Y), (X, Y, Z), (Z, X, Y), (Z, Y, X), (Y, X, Z), (Y, Z, X)].flatMap fun (i, j, k) =>
    [([], i, j, true), ([i], j, k, true), ([i, j], k, i, false)])
section
variable (n : Nat) (hn : 3 ≤ n)
include hn
set_option linter.unusedSectionVars false
theorem s0X : step n 0 X = 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s0Z : step n 0 Z = n + 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s0Y : step n 0 Y = n + 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s1X : step n 1 X = 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s1Z : step n 1 Z = n + 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem s1Y : step n 1 Y = n + 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sZX : step n (n + 1) X = n + 2 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sZZ : step n (n + 1) Z = 0 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sZY : step n (n + 1) Y = 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sYX : step n (n + 2) X = n + 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sYZ : step n (n + 2) Z = 1 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem sYY : step n (n + 2) Y = 0 := by
  simp only [step, Nat.min_def]; repeat' (first | rfl | omega | split)
theorem a0 (q : Q3) : ans n 0 q = false := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem a1 (q : Q3) : ans n 1 q = (q != X) := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem a2 (q : Q3) : ans n 2 q = false := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem aZ (q : Q3) : ans n (n + 1) q = (q != Z) := by
  simp only [ans]; repeat' (first | rfl | omega | split)
theorem aY (q : Q3) : ans n (n + 2) q = (q != Y) := by
  simp only [ans]; repeat' (first | rfl | omega | split)
/-- It fits the nine trials. -/
theorem fits : ∀ o ∈ obs, change n (run n 0 o.1) o.2.1 o.2.2.1 = o.2.2.2 := by
  intro o ho
  simp only [obs, List.mem_append, List.mem_cons, List.mem_singleton, List.flatMap_cons, List.flatMap_nil,
    List.append_nil, List.not_mem_nil, or_false] at ho
  rcases ho with (h | h | h) | ((h | h | h) | (h | h | h) | (h | h | h) | (h | h | h) | (h | h | h) | (h | h | h)) <;> subst h <;>
    simp only [run, change, s0X n hn, s0Z n hn, s0Y n hn, s1X n hn, s1Z n hn, s1Y n hn, sZX n hn, sZZ n hn,
      sZY n hn, sYX n hn, sYZ n hn, sYY n hn, a0 n hn, a1 n hn, a2 n hn, aZ n hn, aY n hn] <;> decide
/-- It repeats immediately: asking the same question twice gives the same answer, everywhere. -/
theorem repeats (s : Nat) (hs : s ≤ n + 2) (q : Q3) : ans n s q = ans n (step n s q) q := by
  cases q <;> simp only [ans, step, Nat.min_def] <;> repeat' (first | rfl | omega | split)
theorem run_append (s : Nat) (w1 w2 : List Q3) : run n s (w1 ++ w2) = run n (run n s w1) w2 := by
  induction w1 generalizing s with
  | nil => rfl
  | cons q w ih => exact ih _
theorem runX (k : Nat) (hk : k ≤ n) : ∀ t, run n k (List.replicate t X) = min n (k + t) := by
  intro t
  induction t generalizing k with
  | zero => simp [run]; omega
  | succ t ih =>
    show run n (step n k X) (List.replicate t X) = _
    have e : step n k X = min n (k + 1) := by simp only [step]; rw [if_pos hk]
    rw [e, ih _ (by omega)]; omega
theorem runX_side : ∀ t, run n (n + 1) (List.replicate t X) = (if t % 2 = 0 then n + 1 else n + 2) ∧
    run n (n + 2) (List.replicate t X) = (if t % 2 = 0 then n + 2 else n + 1) := by
  intro t
  induction t with
  | zero => simp [run]
  | succ t ih =>
    show run n (step n (n + 1) X) _ = _ ∧ run n (step n (n + 2) X) _ = _
    rw [sZX n hn, sYX n hn, ih.2, ih.1]
    constructor
    · by_cases h : t % 2 = 0
      · rw [if_pos h, if_neg (show ¬ (t + 1) % 2 = 0 by omega)]
      · rw [if_neg h, if_pos (show (t + 1) % 2 = 0 by omega)]
    · by_cases h : t % 2 = 0
      · rw [if_pos h, if_neg (show ¬ (t + 1) % 2 = 0 by omega)]
      · rw [if_neg h, if_pos (show (t + 1) % 2 = 0 by omega)]
/-- Every state is reached from 0. -/
theorem reach (s : Nat) (hs : s ≤ n + 2) : ∃ w, run n 0 w = s := by
  by_cases h : s ≤ n
  · exact ⟨List.replicate s X, by rw [runX n hn 0 (by omega)]; omega⟩
  · by_cases h' : s = n + 1
    · exact ⟨[Z], by rw [h']; exact s0Z n hn⟩
    · exact ⟨[Y], by rw [show s = n + 2 by omega]; exact s0Y n hn⟩
def Sep (n u v : Nat) : Prop := (u = 0 ∧ v = n + 1) ∨ (u = n + 1 ∧ v = 0) ∨ (u = 0 ∧ v = 1) ∨ (u = 1 ∧ v = 0)
theorem sep_pos (i j : Nat) (hij : i < j) (hj : j ≤ n) :
    ∃ w, Sep n (run n i w) (run n j w) ∧ Sep n (run n j w) (run n i w) := by
  refine ⟨List.replicate (n - 1 - i) X ++ [Z], ?_⟩
  rw [run_append n hn, run_append n hn, runX n hn i (by omega), runX n hn j hj]
  have e1 : min n (i + (n - 1 - i)) = n - 1 := by omega
  have e2 : min n (j + (n - 1 - i)) = n := by omega
  rw [e1, e2]
  have z1 : run n (n - 1) [Z] = 0 := by
    show step n (n - 1) Z = 0
    simp only [step]; repeat' (first | rfl | omega | split)
  have z2 : run n n [Z] = n + 1 := by
    show step n n Z = n + 1
    simp only [step]; repeat' (first | rfl | omega | split)
  rw [z1, z2]; unfold Sep; omega
theorem sep_side (k : Nat) (hk : k ≤ n) (side : Nat) (hside : side = n + 1 ∨ side = n + 2) :
    ∃ w, Sep n (run n k w) (run n side w) ∧ Sep n (run n side w) (run n k w) := by
  let t := if side = n + 1 then (n - k) + (n - k) % 2 else (n - k) + 1 - (n - k) % 2
  refine ⟨List.replicate t X ++ [Y], ?_⟩
  rw [run_append n hn, run_append n hn, runX n hn k hk]
  have pk : min n (k + t) = n := by
    show min n (k + (if side = n + 1 then (n - k) + (n - k) % 2 else (n - k) + 1 - (n - k) % 2)) = n
    split <;> omega
  have ps : run n side (List.replicate t X) = n + 1 := by
    rcases hside with h | h
    · rw [h, (runX_side n hn t).1]
      have : t % 2 = 0 := by show (if side = n + 1 then _ else _) % 2 = 0; rw [if_pos h]; omega
      rw [if_pos this]
    · rw [h, (runX_side n hn t).2]
      have : t % 2 = 1 := by
        show (if side = n + 1 then _ else _) % 2 = 1; rw [if_neg (by omega)]; omega
      rw [if_neg (by omega)]
  rw [pk, ps]
  have y1 : run n n [Y] = 0 := by
    show step n n Y = 0
    simp only [step]; repeat' (first | rfl | omega | split)
  have y2 : run n (n + 1) [Y] = 1 := sZY n hn
  rw [y1, y2]; unfold Sep; omega
/-- Any two different states are driven by one word to a pair the trials separate. -/
theorem separate (s t : Nat) (hs : s ≤ n + 2) (ht : t ≤ n + 2) (hst : s ≠ t) :
    ∃ w, Sep n (run n s w) (run n t w) := by
  by_cases ps : s ≤ n <;> by_cases pt : t ≤ n
  · rcases Nat.lt_or_gt_of_ne hst with h | h
    · obtain ⟨w, h1, _⟩ := sep_pos n hn s t h pt; exact ⟨w, h1⟩
    · obtain ⟨w, _, h2⟩ := sep_pos n hn t s h ps; exact ⟨w, h2⟩
  · obtain ⟨w, h1, _⟩ := sep_side n hn s ps t (by omega); exact ⟨w, h1⟩
  · obtain ⟨w, _, h2⟩ := sep_side n hn t pt s (by omega); exact ⟨w, h2⟩
  · refine ⟨[Z], ?_⟩
    rcases (show (s = n + 1 ∧ t = n + 2) ∨ (s = n + 2 ∧ t = n + 1) by omega) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · show Sep n (step n (n + 1) Z) (step n (n + 2) Z); rw [sZZ n hn, sYZ n hn]; unfold Sep; omega
    · show Sep n (step n (n + 2) Z) (step n (n + 1) Z); rw [sZZ n hn, sYZ n hn]; unfold Sep; omega
/-- All futures differ. -/
theorem futures_differ (s t : Nat) (hs : s ≤ n + 2) (ht : t ≤ n + 2) (hst : s ≠ t) :
    ∃ w q, ans n (run n s w) q ≠ ans n (run n t w) q := by
  obtain ⟨w, h⟩ := separate n hn s t hs ht hst
  refine ⟨w, ?_⟩
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2]
  · exact ⟨X, by rw [a0 n hn, aZ n hn]; decide⟩
  · exact ⟨X, by rw [a0 n hn, aZ n hn]; decide⟩
  · exact ⟨Z, by rw [a0 n hn, a1 n hn]; decide⟩
  · exact ⟨Z, by rw [a0 n hn, a1 n hn]; decide⟩
/-- The Unbounded Irreducibility Theorem, for every n ≥ 3 (n + 3 states): no two states can be identified. Any
    identification closed under the questions forces two trial observations with the same questions and the same
    state but different observed changes. -/
theorem no_merge (s t : Nat) (hs : s ≤ n + 2) (ht : t ≤ n + 2) (hst : s ≠ t) (R : Nat → Nat → Prop) (hR : R s t)
    (closed : ∀ u v q, R u v → R (step n u q) (step n v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (run n 0 o.1) (run n 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  have prop : ∀ w u v, R u v → R (run n u w) (run n v w) := by
    intro w; induction w with
    | nil => intro u v h; exact h
    | cons q w ih => intro u v h; exact ih _ _ (closed u v q h)
  obtain ⟨w, h⟩ := separate n hn s t hs ht hst
  have r := prop w s t hR
  have mZ : ([] , Z, X, true) ∈ obs := by simp [obs]
  have mZ' : ([X, Y], Z, X, false) ∈ obs := by simp [obs]
  have m1 : ([], X, Z, true) ∈ obs := by simp [obs]
  have m1' : ([Z, Y], X, Z, false) ∈ obs := by simp [obs]
  have rXY : run n 0 [X, Y] = n + 1 := by show step n (step n 0 X) Y = n + 1; rw [s0X n hn, s1Y n hn]
  have rZY : run n 0 [Z, Y] = 1 := by show step n (step n 0 Z) Y = 1; rw [s0Z n hn, sZY n hn]
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] at r
  · exact absurd (consistent _ mZ _ mZ' rfl rfl (by rw [rXY]; exact r)) (by decide)
  · exact absurd (consistent _ mZ' _ mZ rfl rfl (by rw [rXY]; exact r)) (by decide)
  · exact absurd (consistent _ m1 _ m1' rfl rfl (by rw [rZY]; exact r)) (by decide)
  · exact absurd (consistent _ m1' _ m1 rfl rfl (by rw [rZY]; exact r)) (by decide)
end
end Ladder

/-! Sizes 4 and 5 (same README, lines 55 to 63): the four-state rule and the absorbing five-state rule. -/
namespace SmallRules
open Ladder Ladder.Q3
def runG (st : Nat → Q3 → Nat) (s : Nat) : List Q3 → Nat
  | [] => s
  | q :: w => runG st (st s q) w
def changeG (st : Nat → Q3 → Nat) (an : Nat → Q3 → Bool) (s : Nat) (q q' : Q3) : Bool := xor (an s q) (an (st s q) q')
/-- Two states that the trials separate: one observation at each, same questions, different changes. -/
def conflictB (st : Nat → Q3 → Nat) (u v : Nat) : Bool :=
  obs.any fun o => obs.any fun o' =>
    o.2.1 == o'.2.1 && o.2.2.1 == o'.2.2.1 && runG st 0 o.1 == u && runG st 0 o'.1 == v && o.2.2.2 != o'.2.2.2
/-- If a word drives two states to a separated pair, no identification closed under the questions fits the trials. -/
theorem no_merge_of (st : Nat → Q3 → Nat) (s t : Nat) (w : List Q3) (hw : conflictB st (runG st s w) (runG st t w) = true)
    (R : Nat → Nat → Prop) (hR : R s t) (closed : ∀ u v q, R u v → R (st u q) (st v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG st 0 o.1) (runG st 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  have prop : ∀ w u v, R u v → R (runG st u w) (runG st v w) := by
    intro w; induction w with
    | nil => intro u v h; exact h
    | cons q w ih => intro u v h; exact ih _ _ (closed u v q h)
  have r := prop w s t hR
  simp only [conflictB, List.any_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at hw
  obtain ⟨o, ho, o', ho', ⟨⟨⟨⟨e1, e2⟩, e3⟩, e4⟩, e5⟩⟩ := hw
  exact e5 (consistent o ho o' ho' e1 e2 (by rw [e3, e4]; exact r))
def qi : Q3 → Nat | X => 1 | Z => 2 | Y => 3
/-- The four-state rule (absorbing = false) and the absorbing five-state rule (E = 4). -/
def st (absorbing : Bool) (s : Nat) (q : Q3) : Nat :=
  if s = 4 then 4 else if s = 0 then qi q else if s = qi q then (if absorbing then 4 else 0) else 6 - s - qi q
def an (s : Nat) (q : Q3) : Bool := decide (s ≠ 0 ∧ s ≠ 4 ∧ s ≠ qi q)
def words : List (List Q3) :=
  [[]] ++ [X, Z, Y].map (fun q => [q]) ++ ([X, Z, Y].flatMap fun a => [X, Z, Y].map fun b => [a, b])
/-- A pair is refuted when one word drives it to a separated pair, or two words drive one side to a separated pair
    while the other side lands on one state both times (then symmetry and transitivity join them). -/
def refuted (st : Nat → Q3 → Nat) (s t : Nat) : Bool :=
  words.any (fun w => conflictB st (runG st s w) (runG st t w)) ||
  words.any (fun w1 => words.any fun w2 => runG st t w1 == runG st t w2 && conflictB st (runG st s w1) (runG st s w2)) ||
  words.any (fun w1 => words.any fun w2 => runG st s w1 == runG st s w2 && conflictB st (runG st t w1) (runG st t w2))
theorem conflict_false (st : Nat → Q3 → Nat) (R : Nat → Nat → Prop) (u v : Nat) (h : conflictB st u v = true) (r : R u v)
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG st 0 o.1) (runG st 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  simp only [conflictB, List.any_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  obtain ⟨o, ho, o', ho', ⟨⟨⟨⟨e1, e2⟩, e3⟩, e4⟩, e5⟩⟩ := h
  exact e5 (consistent o ho o' ho' e1 e2 (by rw [e3, e4]; exact r))
/-- No identification (an equivalence closed under the questions) of a refuted pair fits the trials. -/
theorem no_merge_refuted (st : Nat → Q3 → Nat) (s t : Nat) (h : refuted st s t = true) (R : Nat → Nat → Prop)
    (symm : ∀ u v, R u v → R v u) (trans : ∀ u v x, R u v → R v x → R u x) (hR : R s t)
    (closed : ∀ u v q, R u v → R (st u q) (st v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG st 0 o.1) (runG st 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  have prop : ∀ w u v, R u v → R (runG st u w) (runG st v w) := by
    intro w; induction w with
    | nil => intro u v h; exact h
    | cons q w ih => intro u v h; exact ih _ _ (closed u v q h)
  simp only [refuted, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true, beq_iff_eq] at h
  rcases h with (⟨w, _, hw⟩ | ⟨w1, _, w2, _, e, hw⟩) | ⟨w1, _, w2, _, e, hw⟩
  · exact conflict_false st R _ _ hw (prop w s t hR) consistent
  · have r1 := prop w1 s t hR; have r2 := prop w2 s t hR; rw [e] at r1
    exact conflict_false st R _ _ hw (trans _ _ _ r1 (symm _ _ r2)) consistent
  · have r1 := prop w1 s t hR; have r2 := prop w2 s t hR; rw [e] at r1
    exact conflict_false st R _ _ hw (trans _ _ _ (symm _ _ r1) r2) consistent
set_option maxHeartbeats 8000000 in
theorem facts4 :
    (∀ o ∈ obs, changeG (st false) an (runG (st false) 0 o.1) o.2.1 o.2.2.1 = o.2.2.2) ∧
    (∀ s, s < 4 → ∀ q ∈ [X, Z, Y], an s q = an (st false s q) q) ∧
    (∀ s, s < 4 → ∃ w ∈ words, runG (st false) 0 w = s) ∧
    (∀ s, s < 4 → ∀ t, t < 4 → s ≠ t → ∃ w ∈ words, ∃ q ∈ [X, Z, Y], an (runG (st false) s w) q ≠ an (runG (st false) t w) q) ∧
    (∀ s, s < 4 → ∀ t, t < 4 → s ≠ t → refuted (st false) s t = true) := by
  decide
set_option maxHeartbeats 8000000 in
theorem facts5 :
    (∀ o ∈ obs, changeG (st true) an (runG (st true) 0 o.1) o.2.1 o.2.2.1 = o.2.2.2) ∧
    (∀ s, s < 5 → ∀ q ∈ [X, Z, Y], an s q = an (st true s q) q) ∧
    (∀ s, s < 5 → ∃ w ∈ words, runG (st true) 0 w = s) ∧
    (∀ s, s < 5 → ∀ t, t < 5 → s ≠ t → ∃ w ∈ words, ∃ q ∈ [X, Z, Y], an (runG (st true) s w) q ≠ an (runG (st true) t w) q) ∧
    (∀ s, s < 5 → ∀ t, t < 5 → s ≠ t → refuted (st true) s t = true) := by
  decide
/-- Sizes 4 and 5: no identification of two states fits the trials. -/
theorem no_merge_small (absorbing : Bool) (s t : Nat) (hs : s < (if absorbing then 5 else 4))
    (ht : t < (if absorbing then 5 else 4)) (hst : s ≠ t) (R : Nat → Nat → Prop)
    (symm : ∀ u v, R u v → R v u) (trans : ∀ u v x, R u v → R v x → R u x) (hR : R s t)
    (closed : ∀ u v q, R u v → R (st absorbing u q) (st absorbing v q))
    (consistent : ∀ o ∈ obs, ∀ o' ∈ obs, o.2.1 = o'.2.1 → o.2.2.1 = o'.2.2.1 →
      R (runG (st absorbing) 0 o.1) (runG (st absorbing) 0 o'.1) → o.2.2.2 = o'.2.2.2) : False := by
  cases absorbing
  · exact no_merge_refuted _ s t (facts4.2.2.2.2 s (by simpa using hs) t (by simpa using ht) hst) R symm trans hR
      closed consistent
  · exact no_merge_refuted _ s t (facts5.2.2.2.2 s (by simpa using hs) t (by simpa using ht) hst) R symm trans hR
      closed consistent
end SmallRules

/-! The switch reduction (3-studies/otherness/inevitability/boundary.md, lines 7 to 26). -/
namespace SwitchSAT
/-- A literal: (variable, positive?). A clause: three literals. -/
abbrev Lit := Nat × Bool
abbrev Clause := Lit × Lit × Lit
/-- Vertices: 0 = r (false), 1 = t (true), 2 = b (spare), 3 = s, 4 = s̄, then x_j = 5 + 2j and x̄_j = 6 + 2j,
    then 13 per clause. -/
def litv (l : Lit) : Nat := if l.2 then 5 + 2 * l.1 else 6 + 2 * l.1
def clauseEdges (β : Nat) (C : Clause) : List (Nat × Nat) :=
  [(β, 2), (β + 1, 2), (β, β + 1), (β + 2, 2), (β + 3, 2), (β + 2, β + 3),
   (β + 4, β + 5), (β + 5, β + 6), (β + 4, β + 6), (β + 4, 4), (β + 5, litv C.1), (β + 6, β),
   (β + 7, β + 8), (β + 8, β + 9), (β + 7, β + 9), (β + 7, β + 1), (β + 8, litv C.2.1), (β + 9, β + 2),
   (β + 10, β + 11), (β + 11, β + 12), (β + 10, β + 12), (β + 10, β + 3), (β + 11, litv C.2.2), (β + 12, 0)]
def clauseList (β : Nat) : List Clause → List (Nat × Nat)
  | [] => []
  | C :: F => clauseEdges β C ++ clauseList (β + 13) F
def varEdges (k : Nat) : List (Nat × Nat) := (List.range k).flatMap fun j => [(5 + 2 * j, 2), (6 + 2 * j, 2), (5 + 2 * j, 6 + 2 * j)]
/-- The graph G_F. -/
def edges (k : Nat) (F : List Clause) : List (Nat × Nat) :=
  [(0, 1), (1, 2), (0, 2), (3, 2), (4, 2), (3, 4)] ++ varEdges k ++ clauseList (5 + 2 * k) F
def Proper (E : List (Nat × Nat)) (c : Nat → Fin 3) : Prop := ∀ e ∈ E, c e.1 ≠ c e.2
def lit (α : Nat → Bool) (l : Lit) : Bool := if l.2 then α l.1 else !α l.1
def Sat (F : List Clause) (α : Nat → Bool) : Prop := ∀ C ∈ F, (lit α C.1 || lit α C.2.1 || lit α C.2.2) = true
/-- The triangle gadget T: three fresh corners, joined to a, b, c, can be coloured exactly when a, b, c are not all
    equal. -/
def allF : List (Fin 3) := [0, 1, 2]
theorem mem_allF : ∀ x : Fin 3, x ∈ allF := by decide
theorem tri_core : ∀ a b c : Fin 3,
    (∃ x ∈ allF, ∃ y ∈ allF, ∃ z ∈ allF, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ x ≠ a ∧ y ≠ b ∧ z ≠ c) ↔ ¬ (a = b ∧ b = c) := by
  decide
theorem tri_ok (a b c : Fin 3) :
    (∃ x y z : Fin 3, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ x ≠ a ∧ y ≠ b ∧ z ≠ c) ↔ ¬ (a = b ∧ b = c) := by
  rw [← tri_core]
  constructor
  · intro ⟨x, y, z, h⟩; exact ⟨x, mem_allF x, y, mem_allF y, z, mem_allF z, h⟩
  · intro ⟨x, _, y, _, z, _, h⟩; exact ⟨x, y, z, h⟩
/-- The clause gadget T(s̄, a, u), T(ū, b', v), T(v̄, c, r): it extends exactly when ¬s ∨ a ∨ b' ∨ c. -/
theorem clause_ok : ∀ s l1 l2 l3 : Bool, (∃ u v : Bool, ¬ ((!s) = l1 ∧ l1 = u) ∧ ¬ ((!u) = l2 ∧ l2 = v) ∧
    ¬ ((!v) = l3 ∧ l3 = false)) ↔ ((!s) || l1 || l2 || l3) = true := by decide
theorem edge_counts (k : Nat) (F : List Clause) : (edges k F).length = 6 + 3 * k + 24 * F.length := by
  have hv : ∀ k, (varEdges k).length = 3 * k := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => simp [varEdges, List.range_succ, List.flatMap_append] at ih ⊢; omega
  have hc : ∀ (F : List Clause) β, (clauseList β F).length = 24 * F.length := by
    intro F; induction F with
    | nil => intro β; rfl
    | cons C F ih => intro β; simp [clauseList, clauseEdges, ih]; omega
  simp [edges, hv, hc]; omega

def WF (k : Nat) (F : List Clause) : Prop := ∀ C ∈ F, C.1.1 < k ∧ C.2.1.1 < k ∧ C.2.2.1 < k
theorem two_valued : ∀ p0 p1 p2 x : Fin 3, p0 ≠ p1 → p1 ≠ p2 → p0 ≠ p2 → x ≠ p2 → x = p0 ∨ x = p1 := by decide
theorem proper_append (E1 E2 : List (Nat × Nat)) (c : Nat → Fin 3) (h : Proper (E1 ++ E2) c) :
    Proper E1 c ∧ Proper E2 c :=
  ⟨fun e he => h e (List.mem_append_left _ he), fun e he => h e (List.mem_append_right _ he)⟩
/-- Colouring ⇒ satisfiable, one clause. -/
theorem clause_forced (c : Nat → Fin 3) (β : Nat) (C : Clause) (hP : Proper (clauseEdges β C) c)
    (h01 : c 0 ≠ c 1) (h12 : c 1 ≠ c 2) (h02 : c 0 ≠ c 2) (h4 : c 4 = c 0)
    (la lb lc : Bool) (hla : c (litv C.1) = if la then c 1 else c 0) (hlb : c (litv C.2.1) = if lb then c 1 else c 0)
    (hlc : c (litv C.2.2) = if lc then c 1 else c 0) : (la || lb || lc) = true := by
  have e : ∀ x ∈ clauseEdges β C, c x.1 ≠ c x.2 := hP
  simp only [clauseEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp,
    forall_eq] at e
  obtain ⟨eu, eub, euu, ev, evb, evv, t1a, t1b, t1c, t1s, t1l, t1u, t2a, t2b, t2c, t2s, t2l, t2u,
    t3a, t3b, t3c, t3s, t3l, t3u⟩ := e
  have n1 := (tri_ok (c 4) (c (litv C.1)) (c β)).mp ⟨_, _, _, t1a, t1b, t1c, t1s, t1l, t1u⟩
  have n2 := (tri_ok (c (β + 1)) (c (litv C.2.1)) (c (β + 2))).mp ⟨_, _, _, t2a, t2b, t2c, t2s, t2l, t2u⟩
  have n3 := (tri_ok (c (β + 3)) (c (litv C.2.2)) (c 0)).mp ⟨_, _, _, t3a, t3b, t3c, t3s, t3l, t3u⟩
  -- read u and v as booleans
  have bu := two_valued _ _ _ _ h01 h12 h02 eu
  have bub := two_valued _ _ _ _ h01 h12 h02 eub
  have bv := two_valued _ _ _ _ h01 h12 h02 ev
  have bvb := two_valued _ _ _ _ h01 h12 h02 evb
  rw [h4] at n1; rw [hla] at n1; rw [hlb] at n2; rw [hlc] at n3
  apply Classical.byContradiction; intro hno
  have : la = false ∧ lb = false ∧ lc = false := by revert hno; cases la <;> cases lb <;> cases lc <;> simp
  obtain ⟨rfl, rfl, rfl⟩ := this
  simp only [Bool.false_eq_true, if_false] at n1 n2 n3
  rcases bu with hu | hu <;> rcases bub with hub | hub <;> rcases bv with hv | hv <;> rcases bvb with hvb | hvb <;>
    simp_all
theorem clauses_forced (c : Nat → Fin 3) (α : Nat → Bool) (h01 : c 0 ≠ c 1) (h12 : c 1 ≠ c 2) (h02 : c 0 ≠ c 2)
    (h4 : c 4 = c 0) : ∀ (F : List Clause) β,
    (∀ C ∈ F, ∀ l ∈ [C.1, C.2.1, C.2.2], c (litv l) = if lit α l then c 1 else c 0) →
    Proper (clauseList β F) c → Sat F α := by
  intro F
  induction F with
  | nil => intro β _ _ C hC; cases hC
  | cons C F ih =>
    intro β hlit hP D hD
    obtain ⟨h1, h2⟩ := proper_append _ _ c hP
    rcases List.mem_cons.mp hD with e | e
    · subst e
      have hl := hlit D (List.mem_cons_self D F)
      exact clause_forced c β D h1 h01 h12 h02 h4 _ _ _ (hl _ (by simp)) (hl _ (by simp)) (hl _ (by simp))
    · exact ih (β + 13) (fun C' hC' => hlit C' (List.mem_cons_of_mem C hC')) h2 D e

theorem var_mem (k j : Nat) (hj : j < k) : (5 + 2 * j, 2) ∈ varEdges k ∧ (6 + 2 * j, 2) ∈ varEdges k ∧
    (5 + 2 * j, 6 + 2 * j) ∈ varEdges k := by
  refine ⟨?_, ?_, ?_⟩ <;> exact List.mem_flatMap.mpr ⟨j, List.mem_range.mpr hj, by simp⟩
/-- Colouring with the switch true ⇒ F is satisfiable. -/
theorem forced_sat (k : Nat) (F : List Clause) (wf : WF k F) (c : Nat → Fin 3) (hP : Proper (edges k F) c)
    (hs : c 3 = c 1) : ∃ α, Sat F α := by
  have E : ∀ e ∈ edges k F, c e.1 ≠ c e.2 := hP
  have pal : ∀ e ∈ [((0 : Nat), (1 : Nat)), (1, 2), (0, 2), (3, 2), (4, 2), (3, 4)], c e.1 ≠ c e.2 :=
    fun e he => E e (List.mem_append_left _ (List.mem_append_left _ he))
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at pal
  obtain ⟨h01, h12, h02, h32, h42, h34⟩ := pal
  have vE : ∀ e ∈ varEdges k, c e.1 ≠ c e.2 := fun e he => E e (List.mem_append_left _ (List.mem_append_right _ he))
  let α : Nat → Bool := fun j => decide (c (5 + 2 * j) = c 1)
  have h4 : c 4 = c 0 := by
    rcases two_valued _ _ _ _ h01 h12 h02 h42 with h | h
    · exact h
    · exact absurd (hs.trans h.symm) h34
  have hvar : ∀ j, j < k → c (5 + 2 * j) = (if α j then c 1 else c 0) ∧ c (6 + 2 * j) = (if !α j then c 1 else c 0) := by
    intro j hj
    obtain ⟨m1, m2, m3⟩ := var_mem k j hj
    have a1 := vE _ m1; have a2 := vE _ m2; have a3 := vE _ m3
    simp only at a1 a2 a3
    rcases two_valued _ _ _ _ h01 h12 h02 a1 with x | x <;> rcases two_valued _ _ _ _ h01 h12 h02 a2 with y | y
    · exact absurd (x.trans y.symm) a3
    · have : α j = false := by simp [α, x, h01]
      simp [this, x, y]
    · have : α j = true := by simp [α, x]
      simp [this, x, y]
    · exact absurd (x.trans y.symm) a3
  refine ⟨α, clauses_forced c α h01 h12 h02 h4 F (5 + 2 * k) ?_ (fun e he => E e (List.mem_append_right _ he))⟩
  intro C hC l hl
  have w := wf C hC
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hl
  have hlk : l.1 < k := by rcases hl with e | e | e <;> rw [e] <;> omega
  obtain ⟨p1, p2⟩ := hvar l.1 hlk
  unfold litv lit; cases l.2
  · simp only [Bool.false_eq_true, if_false]; exact p2
  · simp only [if_true]; exact p1
/-- Triangle corners for inputs that are not all equal, found by search. -/
def triples : List (Fin 3 × Fin 3 × Fin 3) :=
  allF.flatMap fun x => allF.flatMap fun y => allF.map fun z => (x, y, z)
def corners (a b c : Fin 3) : Fin 3 × Fin 3 × Fin 3 :=
  (triples.find? fun t => decide (t.1 ≠ t.2.1 ∧ t.2.1 ≠ t.2.2 ∧ t.1 ≠ t.2.2 ∧ t.1 ≠ a ∧ t.2.1 ≠ b ∧ t.2.2 ≠ c)).getD (0, 0, 0)
def fb (b : Bool) : Fin 3 := if b then 1 else 0
/-- The local colouring of one clause gadget, with the record's choice u = s ∧ ¬a, v = u ∧ ¬b'. -/
def localB (s la lb lc : Bool) (o : Nat) : Fin 3 :=
  let u := s && !la
  let v := u && !lb
  let t1 := corners (fb !s) (fb la) (fb u)
  let t2 := corners (fb !u) (fb lb) (fb v)
  let t3 := corners (fb !v) (fb lc) 0
  match o with
  | 0 => fb u | 1 => fb !u | 2 => fb v | 3 => fb !v
  | 4 => t1.1 | 5 => t1.2.1 | 6 => t1.2.2 | 7 => t2.1 | 8 => t2.2.1 | 9 => t2.2.2
  | 10 => t3.1 | 11 => t3.2.1 | _ => t3.2.2
theorem local_ok : ∀ s la lb lc : Bool, ((!s) || la || lb || lc) = true →
    let L := localB s la lb lc
    L 0 ≠ 2 ∧ L 1 ≠ 2 ∧ L 0 ≠ L 1 ∧ L 2 ≠ 2 ∧ L 3 ≠ 2 ∧ L 2 ≠ L 3 ∧
    L 4 ≠ L 5 ∧ L 5 ≠ L 6 ∧ L 4 ≠ L 6 ∧ L 4 ≠ fb (!s) ∧ L 5 ≠ fb la ∧ L 6 ≠ L 0 ∧
    L 7 ≠ L 8 ∧ L 8 ≠ L 9 ∧ L 7 ≠ L 9 ∧ L 7 ≠ L 1 ∧ L 8 ≠ fb lb ∧ L 9 ≠ L 2 ∧
    L 10 ≠ L 11 ∧ L 11 ≠ L 12 ∧ L 10 ≠ L 12 ∧ L 10 ≠ L 3 ∧ L 11 ≠ fb lc ∧ L 12 ≠ 0 := by decide

def clauseCol (s : Bool) (α : Nat → Bool) : List Clause → Nat → Nat → Fin 3
  | [], _, _ => 0
  | C :: F, β, v => if v < β + 13 then localB s (lit α C.1) (lit α C.2.1) (lit α C.2.2) (v - β)
                    else clauseCol s α F (β + 13) v
/-- The colouring built from an assignment α and a switch value s. -/
def col (k : Nat) (F : List Clause) (s : Bool) (α : Nat → Bool) (v : Nat) : Fin 3 :=
  if v = 0 then 0 else if v = 1 then 1 else if v = 2 then 2 else if v = 3 then fb s else if v = 4 then fb (!s)
  else if v < 5 + 2 * k then (if (v - 5) % 2 = 0 then fb (α ((v - 5) / 2)) else fb (!α ((v - 5) / 2)))
  else clauseCol s α F (5 + 2 * k) v
section
variable (k : Nat) (F : List Clause) (s : Bool) (α : Nat → Bool)
theorem col_x (j : Nat) (hj : j < k) : col k F s α (5 + 2 * j) = fb (α j) := by
  unfold col
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega),
    if_pos (by omega), show (5 + 2 * j - 5) / 2 = j by omega]
theorem col_xb (j : Nat) (hj : j < k) : col k F s α (6 + 2 * j) = fb (!α j) := by
  unfold col
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega),
    if_neg (by omega), show (6 + 2 * j - 5) / 2 = j by omega]
theorem col_lit (l : Lit) (hl : l.1 < k) : col k F s α (litv l) = fb (lit α l) := by
  unfold litv lit; cases l.2
  · simp only [Bool.false_eq_true, if_false]; exact col_xb k F s α l.1 hl
  · simp only [if_true]; exact col_x k F s α l.1 hl
theorem col_small : col k F s α 0 = 0 ∧ col k F s α 1 = 1 ∧ col k F s α 2 = 2 ∧ col k F s α 3 = fb s ∧
    col k F s α 4 = fb (!s) := by simp [col]
theorem region (G : List Clause) (β : Nat) (hβ : 5 + 2 * k ≤ β)
    (H : ∀ v, β ≤ v → col k F s α v = clauseCol s α G β v)
    (hG : ∀ C ∈ G, (C.1.1 < k ∧ C.2.1.1 < k ∧ C.2.2.1 < k) ∧
      ((!s) || lit α C.1 || lit α C.2.1 || lit α C.2.2) = true) :
    Proper (clauseList β G) (col k F s α) := by
  induction G generalizing β with
  | nil => intro e he; cases he
  | cons C G ih =>
    intro e he
    rcases List.mem_append.mp he with he | he
    · obtain ⟨⟨w1, w2, w3⟩, hc⟩ := hG C (List.mem_cons_self C G)
      have L := local_ok s _ _ _ hc
      have at_o : ∀ o, o < 13 → col k F s α (β + o) = localB s (lit α C.1) (lit α C.2.1) (lit α C.2.2) o := by
        intro o ho; rw [H _ (by omega)]; simp only [clauseCol]; rw [if_pos (by omega), show β + o - β = o by omega]
      have at0 : col k F s α β = localB s (lit α C.1) (lit α C.2.1) (lit α C.2.2) 0 := by
        have := at_o 0 (by omega); rwa [Nat.add_zero] at this
      obtain ⟨c0, c1, c2, c3, c4⟩ := col_small k F s α
      have l1 := col_lit k F s α C.1 w1; have l2 := col_lit k F s α C.2.1 w2; have l3 := col_lit k F s α C.2.2 w3
      simp only [clauseEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      obtain ⟨L0, L1, L01, L2, L3, L23, A1, A2, A3, A4, A5, A6, B1, B2, B3, B4, B5, B6, D1, D2, D3, D4, D5, D6⟩ := L
      rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        simp only [at0, at_o 1 (by omega), at_o 2 (by omega), at_o 3 (by omega), at_o 4 (by omega),
          at_o 5 (by omega), at_o 6 (by omega), at_o 7 (by omega), at_o 8 (by omega), at_o 9 (by omega),
          at_o 10 (by omega), at_o 11 (by omega), at_o 12 (by omega), c0, c2, c4, l1, l2, l3] <;> assumption
    · apply ih (β + 13) (by omega) _ (fun C' hC' => hG C' (List.mem_cons_of_mem C hC')) e he
      intro v hv; rw [H v (by omega)]; simp only [clauseCol]; rw [if_neg (by omega)]
/-- Satisfiable (or switch false) ⇒ a proper colouring with that switch value. -/
theorem construct (wf : WF k F) (h : ∀ C ∈ F, ((!s) || lit α C.1 || lit α C.2.1 || lit α C.2.2) = true) :
    Proper (edges k F) (col k F s α) ∧ col k F s α 3 = (if s then col k F s α 1 else col k F s α 0) := by
  obtain ⟨c0, c1, c2, c3, c4⟩ := col_small k F s α
  refine ⟨fun e he => ?_, by rw [c3, c1, c0]; cases s <;> rfl⟩
  rcases List.mem_append.mp he with he | he
  · rcases List.mem_append.mp he with he | he
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [c0, c1, c2, c3, c4] <;> cases s <;> decide
    · obtain ⟨j, hj, he⟩ := List.mem_flatMap.mp he
      have hj' := List.mem_range.mp hj
      simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl <;> simp only [col_x k F s α j hj', col_xb k F s α j hj', c2] <;>
        cases α j <;> decide
  · exact region k F s α F (5 + 2 * k) (Nat.le_refl _) (fun v hv => by
      unfold col; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
        if_neg (by omega)]) (fun C hC => ⟨wf C hC, h C hC⟩) e he
end
/-- The switch theorem (the boxed law): the switch can be set true exactly when F is satisfiable. -/
theorem switch_true (k : Nat) (F : List Clause) (wf : WF k F) :
    (∃ c, Proper (edges k F) c ∧ c 3 = c 1) ↔ ∃ α, Sat F α := by
  constructor
  · intro ⟨c, hP, hs⟩; exact forced_sat k F wf c hP hs
  · intro ⟨α, hα⟩
    obtain ⟨hP, h3⟩ := construct k F true α wf (fun C hC => by have := hα C hC; simpa using this)
    exact ⟨_, hP, by simpa using h3⟩
/-- And the switch can always be set false (the fallback). -/
theorem switch_false (k : Nat) (F : List Clause) (wf : WF k F) : ∃ c, Proper (edges k F) c ∧ c 3 = c 0 := by
  obtain ⟨hP, h3⟩ := construct k F false (fun _ => false) wf (fun C _ => by simp)
  exact ⟨_, hP, by simpa using h3⟩
/-- The Force reading (advance 22): the switch is forced false exactly when F is unsatisfiable. -/
theorem forced_false_iff (k : Nat) (F : List Clause) (wf : WF k F) :
    (∀ c, Proper (edges k F) c → c 3 ≠ c 1) ↔ ¬ ∃ α, Sat F α := by
  rw [← switch_true k F wf]
  constructor
  · intro h ⟨c, hP, hs⟩; exact h c hP hs
  · intro h c hP hs; exact h ⟨c, hP, hs⟩
end SwitchSAT

/-! Realization (3-studies/otherness/inevitability/boundary.md, lines 84 to 92): every relabelling-invariant table of
    three-colour patterns occurs. Step 1: the test gadgets; step 2: the OR chain. -/
namespace Realize
open SwitchSAT
/-- Test gadget for "x differs from palette vertex a": internal vertices y, w1, w2, w3, w4 (offsets 1 to 5 after the
    bit b); palette colours fixed as 0, 1, 2. Edges are given on local names: 0 = x, 1 = b, 2..6 = y, w1..w4,
    7, 8, 9 = palette 0, 1, 2. -/
def testEdges : Fin 3 → List (Nat × Nat)
  | 0 => [(1, 9), (3, 0), (3, 1), (3, 9), (4, 0), (4, 1), (4, 8)]
  | 1 => [(2, 9), (3, 0), (3, 2), (3, 9), (4, 0), (4, 2), (4, 7), (1, 2), (1, 9)]
  | 2 => [(2, 7), (3, 0), (3, 2), (3, 7), (4, 0), (4, 2), (4, 8), (1, 9), (5, 2), (5, 1), (5, 9), (6, 2), (6, 1), (6, 7)]
/-- Local colouring: x, b, then y, w1..w4, then the palette. -/
def lc (x b y w1 w2 w3 w4 : Fin 3) : Nat → Fin 3
  | 0 => x | 1 => b | 2 => y | 3 => w1 | 4 => w2 | 5 => w3 | 6 => w4 | 7 => 0 | 8 => 1 | _ => 2
def okE (E : List (Nat × Nat)) (c : Nat → Fin 3) : Bool := E.all fun e => c e.1 != c e.2
/-- The test gadget for a forces b = [x ≠ a], in colours 0 (false) and 1 (true), and allows it. -/
theorem test_ok : ∀ a x b : Fin 3,
    (∃ y ∈ allF, ∃ w1 ∈ allF, ∃ w2 ∈ allF, ∃ w3 ∈ allF, ∃ w4 ∈ allF, okE (testEdges a) (lc x b y w1 w2 w3 w4) = true) ↔
    b = (if x = a then 0 else 1) := by decide
/-- The OR chain on booleans: incoming e, literals ls. -/
def chainB : Bool → List Bool → Prop
  | e, [] => e = true
  | e, [l] => ¬ (e = l ∧ l = false)
  | e, l :: ls => ∃ u : Bool, ¬ (e = l ∧ l = u) ∧ chainB (!u) ls
theorem chainB_iff : ∀ (ls : List Bool) (e : Bool), ls ≠ [] → (chainB e ls ↔ (e || ls.any id) = true)
  | [], _, h => absurd rfl h
  | [l], e, _ => by simp only [chainB, List.any_cons, List.any_nil]; cases e <;> cases l <;> simp
  | l :: l' :: ls, e, _ => by
    simp only [chainB]
    have ih := chainB_iff (l' :: ls) 
    constructor
    · intro ⟨u, h1, h2⟩
      have := (ih (!u) (by simp)).mp h2
      simp only [List.any_cons, id] at this ⊢
      revert h1 this; cases e <;> cases l <;> cases u <;> simp
    · intro h
      simp only [List.any_cons, id] at h
      by_cases hel : (e || l) = true
      · refine ⟨false, by revert hel; cases e <;> cases l <;> simp, (ih true (by simp)).mpr rfl⟩
      · refine ⟨true, by revert hel; cases e <;> cases l <;> simp, (ih false (by simp)).mpr ?_⟩
        revert h hel; cases e <;> cases l <;> simp
end Realize

namespace Realize
open SwitchSAT
/-- The OR chain on the graph: incoming vertex e, literal vertices, first free vertex pos; palette vertices p0, p2. -/
def chainEdges (p0 p2 : Nat) : Nat → List Nat → Nat → List (Nat × Nat)
  | _, [], _ => []
  | e, [l], pos => [(pos, pos + 1), (pos + 1, pos + 2), (pos, pos + 2), (pos, e), (pos + 1, l), (pos + 2, p0)]
  | e, l :: l' :: ls, pos =>
    [(pos, p2), (pos + 1, p2), (pos, pos + 1),
     (pos + 2, pos + 3), (pos + 3, pos + 4), (pos + 2, pos + 4), (pos + 2, e), (pos + 3, l), (pos + 4, pos)] ++
    chainEdges p0 p2 (pos + 1) (l' :: ls) (pos + 5)
theorem bool_of (x : Fin 3) (h : x ≠ 2) : x = 0 ∨ x = 1 := by revert x; decide
/-- Colouring ⇒ the chain law, with palette colours 0 (p0) and 2 (p2). -/
theorem chain_forced (c : Nat → Fin 3) (p0 p2 : Nat) (h0 : c p0 = 0) (h2 : c p2 = 2) :
    ∀ (lits : List Nat) (e pos : Nat), lits ≠ [] → c e ≠ 2 → (∀ l ∈ lits, c l ≠ 2) →
    Proper (chainEdges p0 p2 e lits pos) c → chainB (decide (c e = 1)) (lits.map fun l => decide (c l = 1))
  | [], _, _, h, _, _, _ => absurd rfl h
  | [l], e, pos, _, he, hl, hP => by
    have E : ∀ x ∈ chainEdges p0 p2 e [l] pos, c x.1 ≠ c x.2 := hP
    simp only [chainEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at E
    obtain ⟨a, b, d, f, g, k⟩ := E
    have n := (tri_ok (c e) (c l) (c p0)).mp ⟨_, _, _, a, b, d, f, g, k⟩
    have hl' := hl l (List.mem_singleton_self l)
    simp only [List.map_cons, List.map_nil, chainB]
    rw [h0] at n
    rcases bool_of _ he with x | x <;> rcases bool_of _ hl' with y | y <;> simp_all
  | l :: l' :: ls, e, pos, _, he, hl, hP => by
    obtain ⟨hP1, hP2⟩ := proper_append _ _ c hP
    have E : ∀ x ∈ [(pos, p2), (pos + 1, p2), (pos, pos + 1), (pos + 2, pos + 3), (pos + 3, pos + 4), (pos + 2, pos + 4),
      (pos + 2, e), (pos + 3, l), (pos + 4, pos)], c x.1 ≠ c x.2 := hP1
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at E
    obtain ⟨u2, ub2, uub, a, b, d, f, g, k⟩ := E
    have n := (tri_ok (c e) (c l) (c pos)).mp ⟨_, _, _, a, b, d, f, g, k⟩
    have rest := chain_forced c p0 p2 h0 h2 (l' :: ls) (pos + 1) (pos + 5) (by simp) (by rw [h2] at ub2; exact ub2)
      (fun x hx => hl x (List.mem_cons_of_mem l hx)) hP2
    have hl' := hl l (List.mem_cons_self l _)
    rw [h2] at u2 ub2
    simp only [List.map_cons, chainB]
    refine ⟨decide (c pos = 1), ?_, ?_⟩
    · rcases bool_of _ he with x | x <;> rcases bool_of _ hl' with y | y <;> rcases bool_of _ u2 with z | z <;> simp_all
    · have : decide (c (pos + 1) = 1) = !decide (c pos = 1) := by
        rcases bool_of _ u2 with z | z <;> rcases bool_of _ ub2 with w | w <;> simp_all
      rw [← this]; simpa using rest
/-- The chain colouring: incoming value e, literal values, from position pos. -/
def chainCol (e : Bool) : List Bool → Nat → Nat → Fin 3
  | [], _, _ => 0
  | [l], pos, v => let t := corners (fb e) (fb l) 0
                   if v = pos then t.1 else if v = pos + 1 then t.2.1 else t.2.2
  | l :: l' :: ls, pos, v =>
    let u := !(e || l)
    let t := corners (fb e) (fb l) (fb u)
    if v = pos then fb u else if v = pos + 1 then fb (!u) else if v = pos + 2 then t.1 else if v = pos + 3 then t.2.1
    else if v = pos + 4 then t.2.2 else chainCol (!u) (l' :: ls) (pos + 5) v
theorem corners_ok : ∀ a b c : Fin 3, ¬ (a = b ∧ b = c) →
    (corners a b c).1 ≠ (corners a b c).2.1 ∧ (corners a b c).2.1 ≠ (corners a b c).2.2 ∧
    (corners a b c).1 ≠ (corners a b c).2.2 ∧ (corners a b c).1 ≠ a ∧ (corners a b c).2.1 ≠ b ∧
    (corners a b c).2.2 ≠ c := by decide
/-- The chain law ⇒ the chain colouring is proper, for any colouring that agrees with it on the chain vertices. -/
theorem chain_colour (c : Nat → Fin 3) (p0 p2 : Nat) (h0 : c p0 = 0) (h2 : c p2 = 2) :
    ∀ (lits : List Nat) (vals : List Bool) (e : Nat) (ev : Bool) (pos : Nat), lits.length = vals.length →
    c e = fb ev → (∀ i, i < lits.length → c (lits.getD i 0) = fb (vals.getD i false)) →
    (∀ v, pos ≤ v → v < pos + 5 * lits.length → c v = chainCol ev vals pos v) → (∀ l ∈ lits, l < pos) → e < pos →
    p0 < pos → p2 < pos →
    vals ≠ [] → chainB ev vals → Proper (chainEdges p0 p2 e lits pos) c
  | [], _, _, _, _, _, _, _, _, _, _, _, _, _, _ => fun x hx => by cases hx
  | [l], [lv], e, ev, pos, _, he, hl, hc, hlt, hepos, hp0, hp2, _, hch => by
    have hlv := hl 0 (by simp); simp only [List.getD_cons_zero] at hlv
    have nae : ¬ (fb ev = fb lv ∧ fb lv = 0) := by simp only [chainB] at hch; revert hch; cases ev <;> cases lv <;> decide
    have K := corners_ok (fb ev) (fb lv) 0 nae
    have c0 : c pos = (corners (fb ev) (fb lv) 0).1 := by rw [hc pos (Nat.le_refl _) (by simp)]; simp [chainCol]
    have c1 : c (pos + 1) = (corners (fb ev) (fb lv) 0).2.1 := by rw [hc _ (by omega) (by simp)]; simp [chainCol]
    have c2 : c (pos + 2) = (corners (fb ev) (fb lv) 0).2.2 := by rw [hc _ (by omega) (by simp)]; simp [chainCol]
    intro x hx
    simp only [chainEdges, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [c0, c1, c2, he, hlv, h0] <;> simp only [K, ne_eq, not_false_eq_true]
  | [_], [], _, _, _, h, _, _, _, _, _, _, _, _, _ => by simp at h
  | [_], _ :: _ :: _, _, _, _, h, _, _, _, _, _, _, _, _, _ => by simp at h
  | l :: l' :: ls, lv :: vs, e, ev, pos, hlen, he, hl, hc, hlt, hepos, hp0, hp2, _, hch => by
    obtain ⟨lv', vs', rfl⟩ : ∃ lv' vs', vs = lv' :: vs' := by
      cases vs with
      | nil => simp at hlen
      | cons a b => exact ⟨a, b, rfl⟩
    have hlv := hl 0 (by simp); simp only [List.getD_cons_zero] at hlv
    let u := !(ev || lv)
    have nae : ¬ (fb ev = fb lv ∧ fb lv = fb u) := by
      show ¬ (fb ev = fb lv ∧ fb lv = fb (!(ev || lv))); cases ev <;> cases lv <;> decide
    have K := corners_ok (fb ev) (fb lv) (fb u) nae
    have L5 : ∀ j, j < 5 → pos + j < pos + 5 * (l :: l' :: ls).length := fun j hj => by simp; omega
    have cu : c pos = fb u := by rw [hc pos (Nat.le_refl _) (by have := L5 0 (by omega); omega)]; simp [chainCol, u]
    have cub : c (pos + 1) = fb (!u) := by rw [hc _ (by omega) (L5 1 (by omega))]; simp [chainCol, u]
    have k0 : c (pos + 2) = (corners (fb ev) (fb lv) (fb u)).1 := by rw [hc _ (by omega) (L5 2 (by omega))]; simp [chainCol, u]
    have k1 : c (pos + 3) = (corners (fb ev) (fb lv) (fb u)).2.1 := by rw [hc _ (by omega) (L5 3 (by omega))]; simp [chainCol, u]
    have k2 : c (pos + 4) = (corners (fb ev) (fb lv) (fb u)).2.2 := by rw [hc _ (by omega) (L5 4 (by omega))]; simp [chainCol, u]
    have hch' : chainB (!u) (lv' :: vs') := by
      simp only [chainB] at hch
      obtain ⟨w, hw1, hw2⟩ := hch
      have := (chainB_iff (lv' :: vs') (!w) (by simp)).mp hw2
      apply (chainB_iff (lv' :: vs') (!u) (by simp)).mpr
      show ((!(!(ev || lv))) || _) = true
      revert hw1 this; cases ev <;> cases lv <;> cases w <;> simp
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        simp only [cu, cub, k0, k1, k2, he, hlv, h2] <;> simp only [K, ne_eq, not_false_eq_true] <;>
        (try (cases u <;> decide))
    · exact chain_colour c p0 p2 h0 h2 (l' :: ls) (lv' :: vs') (pos + 1) (!u) (pos + 5) (by simpa using hlen) cub
        (fun i hi => by have := hl (i + 1) (by simp at hi ⊢; omega); simpa using this)
        (fun v hv hv' => by
          rw [hc v (by omega) (by simp at hv' ⊢; omega)]; simp only [chainCol, u]; rw [if_neg (by omega), if_neg (by omega),
          if_neg (by omega), if_neg (by omega), if_neg (by omega)])
        (fun x hx => by have := hlt x (List.mem_cons_of_mem l hx); omega) (by omega) (by omega) (by omega) (by simp) hch' x hx
end Realize

namespace Realize
open SwitchSAT
def bitOf (a x : Fin 3) : Fin 3 := if x = a then 0 else 1
/-- Internal colours (y, w1, w2, w3, w4) of the test gadget, found by search. -/
def tsearch : Fin 3 → Fin 3 → Fin 3 × Fin 3 × Fin 3 × Fin 3 × Fin 3
  | 0, 0 => (0, 1, 2, 0, 0) | 0, 1 => (0, 0, 0, 0, 0) | 0, 2 => (0, 0, 0, 0, 0)
  | 1, 0 => (0, 1, 1, 0, 0) | 1, 1 => (1, 0, 2, 0, 0) | 1, 2 => (0, 1, 1, 0, 0)
  | 2, 0 => (1, 2, 2, 0, 2) | 2, 1 => (1, 2, 0, 0, 2) | 2, 2 => (2, 1, 0, 1, 1)
theorem tsearch_ok : ∀ a x : Fin 3, okE (testEdges a) (lc x (bitOf a x) (tsearch a x).1 (tsearch a x).2.1
    (tsearch a x).2.2.1 (tsearch a x).2.2.2.1 (tsearch a x).2.2.2.2) = true := by decide
theorem bitOf_fb : ∀ a x : Fin 3, bitOf a x = fb (decide (x ≠ a)) := by decide
theorem test_small : ∀ a : Fin 3, ∀ e ∈ testEdges a, e.1 ≤ 9 ∧ e.2 ≤ 9 := by decide
theorem okE_congr (E : List (Nat × Nat)) (f g : Nat → Fin 3) (hE : ∀ e ∈ E, e.1 ≤ 9 ∧ e.2 ≤ 9)
    (h : ∀ v, v ≤ 9 → f v = g v) : okE E f = okE E g := by
  unfold okE
  induction E with
  | nil => rfl
  | cons e E ih =>
    simp only [List.all_cons]
    rw [h e.1 (hE e (List.mem_cons_self e E)).1, h e.2 (hE e (List.mem_cons_self e E)).2,
      ih (fun e' he' => hE e' (List.mem_cons_of_mem e he'))]
/-- Local test-gadget names to the graph: x ↦ input i, b ↦ β + 6i, y, w1..w4 ↦ β + 6i + 1..5, palette ↦ n, n+1, n+2. -/
def embT (n β i : Nat) (v : Nat) : Nat := if v = 0 then i else if v ≤ 6 then β + 6 * i + (v - 1) else n + (v - 7)
def blockEdges (n : Nat) (f : List (Fin 3)) (β : Nat) : List (Nat × Nat) :=
  ((List.range n).flatMap fun i => (testEdges (f.getD i 0)).map fun e => (embT n β i e.1, embT n β i e.2)) ++
  chainEdges n (n + 2) n ((List.range n).map fun i => β + 6 * i) (β + 6 * n)
def blocks (n : Nat) : Nat → List (List (Fin 3)) → List (Nat × Nat)
  | _, [] => []
  | β, f :: fs => blockEdges n f β ++ blocks n (β + 11 * n) fs
def pats : Nat → List (List (Fin 3))
  | 0 => [[]]
  | n + 1 => (pats n).flatMap fun p => allF.map fun a => a :: p
/-- The graph for a table R on n inputs (vertices 0..n-1): a palette triangle n, n+1, n+2, and one block per
    forbidden word. -/
def graph (n : Nat) (R : List (Fin 3) → Bool) : List (Nat × Nat) :=
  [(n, n + 1), (n + 1, n + 2), (n, n + 2)] ++ blocks n (n + 3) ((pats n).filter fun f => !R f)
theorem mem_pats : ∀ (n : Nat) (w : List (Fin 3)), w.length = n → w ∈ pats n
  | 0, [], _ => List.mem_singleton_self _
  | n + 1, a :: p, h => List.mem_flatMap.mpr ⟨p, mem_pats n p (by simpa using h), List.mem_map.mpr ⟨a, mem_allF a, rfl⟩⟩
theorem pats_len : ∀ (n : Nat) (w : List (Fin 3)), w ∈ pats n → w.length = n
  | 0, w, h => by simp [pats] at h; simp [h]
  | n + 1, w, h => by
    obtain ⟨p, hp, hw⟩ := List.mem_flatMap.mp h
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hw
    simp [pats_len n p hp]
theorem pat_ext : ∀ (w f : List (Fin 3)), w.length = f.length → (∀ i, i < w.length → w.getD i 0 = f.getD i 0) → w = f
  | [], [], _, _ => rfl
  | a :: w, b :: f, hl, h => by
    have h0 := h 0 (by simp); simp only [List.getD_cons_zero] at h0
    rw [h0, pat_ext w f (by simpa using hl) (fun i hi => by have := h (i + 1) (by simp; omega); simpa using this)]
  | [], _ :: _, hl, _ => by simp at hl
  | _ :: _, [], hl, _ => by simp at hl
theorem getD_range_map {α : Type} (g : Nat → α) (n i : Nat) (d : α) (hi : i < n) :
    ((List.range n).map g).getD i d = g i := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]
/-- The test gadget, inside the graph, forces bit i to be [x_i ≠ a]. -/
theorem test_forced (n β i : Nat) (a : Fin 3) (c : Nat → Fin 3) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2)
    (hP : Proper ((testEdges a).map fun e => (embT n β i e.1, embT n β i e.2)) c) :
    c (β + 6 * i) = bitOf a (c i) := by
  let g : Nat → Fin 3 := fun v => c (embT n β i v)
  have ok : okE (testEdges a) g = true := by
    unfold okE; rw [List.all_eq_true]; intro e he
    have := hP _ (List.mem_map.mpr ⟨e, he, rfl⟩); simpa [g] using this
  have agree : ∀ v, v ≤ 9 → g v = lc (g 0) (g 1) (g 2) (g 3) (g 4) (g 5) (g 6) v := by
    intro v hv
    match v, hv with
    | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl | 3, _ => rfl | 4, _ => rfl | 5, _ => rfl | 6, _ => rfl
    | 7, _ => simp [g, embT, lc, h0] | 8, _ => simp [g, embT, lc, h1] | 9, _ => simp [g, embT, lc, h2]
  rw [okE_congr _ _ _ (test_small a) agree] at ok
  have := (test_ok a (g 0) (g 1)).mp ⟨_, mem_allF _, _, mem_allF _, _, mem_allF _, _, mem_allF _, _, mem_allF _, ok⟩
  have e0 : g 0 = c i := by simp [g, embT]
  have e1 : g 1 = c (β + 6 * i) := by simp [g, embT]
  rw [← e1, this, e0]; rfl
/-- Colouring ⇒ the block's forbidden word is avoided. -/
theorem block_forced (n : Nat) (hn : 1 ≤ n) (f : List (Fin 3)) (β : Nat) (c : Nat → Fin 3)
    (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2) (hP : Proper (blockEdges n f β) c) :
    ∃ i, i < n ∧ c i ≠ f.getD i 0 := by
  obtain ⟨hT, hC⟩ := proper_append _ _ c hP
  have bit : ∀ i, i < n → c (β + 6 * i) = bitOf (f.getD i 0) (c i) := fun i hi =>
    test_forced n β i _ c h0 h1 h2 (fun e he => hT e (List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, he⟩))
  have ch := chain_forced c n (n + 2) h0 h2 ((List.range n).map fun i => β + 6 * i) n (β + 6 * n)
    (by cases n with | zero => omega | succ k => simp [List.range_succ_eq_map]) (by rw [h0]; decide)
    (fun l hl => by
      obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hl
      rw [bit i (List.mem_range.mp hi)]; unfold bitOf; split <;> decide) hC
  rw [h0, chainB_iff _ _ (by cases n with | zero => omega | succ k => simp [List.range_succ_eq_map])] at ch
  simp only [List.any_map, List.any_eq_true, List.mem_range, Function.comp, id, decide_eq_true_eq] at ch
  obtain ⟨i, hi, hci⟩ := by simpa using ch
  refine ⟨i, hi, fun he => ?_⟩
  rw [bit i hi, he] at hci; simp [bitOf] at hci
end Realize

namespace Realize
open SwitchSAT
def bitVals (n : Nat) (w f : List (Fin 3)) : List Bool := (List.range n).map fun i => decide (w.getD i 0 ≠ f.getD i 0)
/-- The block's colouring for input word w. -/
def blockCol (n : Nat) (w f : List (Fin 3)) (β v : Nat) : Fin 3 :=
  if v < β + 6 * n then
    let i := (v - β) / 6
    let r := (v - β) % 6
    let a := f.getD i 0
    let x := w.getD i 0
    let t := tsearch a x
    if r = 0 then bitOf a x else if r = 1 then t.1 else if r = 2 then t.2.1 else if r = 3 then t.2.2.1
    else if r = 4 then t.2.2.2.1 else t.2.2.2.2
  else chainCol false (bitVals n w f) (β + 6 * n) v
theorem block_colour (n : Nat) (hn : 1 ≤ n) (w f : List (Fin 3)) (β : Nat) (hβ : n + 3 ≤ β) (c : Nat → Fin 3)
    (hin : ∀ i, i < n → c i = w.getD i 0) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2)
    (hreg : ∀ v, β ≤ v → v < β + 11 * n → c v = blockCol n w f β v)
    (hdiff : ∃ i, i < n ∧ w.getD i 0 ≠ f.getD i 0) : Proper (blockEdges n f β) c := by
  have bitc : ∀ i, i < n → c (β + 6 * i) = bitOf (f.getD i 0) (w.getD i 0) := by
    intro i hi
    rw [hreg _ (by omega) (by omega)]; unfold blockCol
    rw [if_pos (by omega), show (β + 6 * i - β) / 6 = i by omega, show (β + 6 * i - β) % 6 = 0 by omega]; rfl
  intro e he
  rcases List.mem_append.mp he with he | he
  · obtain ⟨i, hi, he⟩ := List.mem_flatMap.mp he
    have hi' := List.mem_range.mp hi
    obtain ⟨e', he', rfl⟩ := List.mem_map.mp he
    let a := f.getD i 0
    let x := w.getD i 0
    let t := tsearch a x
    have agree : ∀ v, v ≤ 9 → c (embT n β i v) = lc x (bitOf a x) t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2 v := by
      have r : ∀ r, 1 ≤ r → r ≤ 5 → c (β + 6 * i + r) = blockCol n w f β (β + 6 * i + r) :=
        fun r _ _ => hreg _ (by omega) (by omega)
      have q : ∀ r, r ≤ 5 → (β + 6 * i + r - β) / 6 = i ∧ (β + 6 * i + r - β) % 6 = r := fun r _ => ⟨by omega, by omega⟩
      have lt : ∀ r, r ≤ 5 → β + 6 * i + r < β + 6 * n := fun r _ => by omega
      intro v hv
      match v, hv with
      | 0, _ => simp [embT, lc, hin i hi', x]
      | 1, _ => simp only [embT, lc]; simp; exact bitc i hi'
      | 2, _ => simp only [embT, lc]; simp; rw [show β + 6 * i + 1 = β + 6 * i + 1 from rfl, r 1 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 1 (by omega)), (q 1 (by omega)).1, (q 1 (by omega)).2]; rfl
      | 3, _ => simp only [embT, lc]; simp; rw [r 2 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 2 (by omega)), (q 2 (by omega)).1, (q 2 (by omega)).2]; rfl
      | 4, _ => simp only [embT, lc]; simp; rw [r 3 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 3 (by omega)), (q 3 (by omega)).1, (q 3 (by omega)).2]; rfl
      | 5, _ => simp only [embT, lc]; simp; rw [r 4 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 4 (by omega)), (q 4 (by omega)).1, (q 4 (by omega)).2]; rfl
      | 6, _ => simp only [embT, lc]; simp; rw [r 5 (by omega) (by omega)]
                unfold blockCol; rw [if_pos (lt 5 (by omega)), (q 5 (by omega)).1, (q 5 (by omega)).2]; rfl
      | 7, _ => simp [embT, lc, h0]
      | 8, _ => simp [embT, lc, h1]
      | 9, _ => simp [embT, lc, h2]
    have ok := tsearch_ok a x
    have hs := test_small a e' he'
    have := List.all_eq_true.mp ok e' he'
    simp only [bne_iff_ne, ne_eq] at this
    show c (embT n β i e'.1) ≠ c (embT n β i e'.2)
    rw [agree _ hs.1, agree _ hs.2]; exact this
  · have hne : bitVals n w f ≠ [] := by cases n with | zero => omega | succ k => simp [bitVals, List.range_succ_eq_map]
    refine chain_colour c n (n + 2) h0 h2 ((List.range n).map fun i => β + 6 * i) (bitVals n w f) n false (β + 6 * n)
      (by simp [bitVals]) (by rw [h0]; rfl) ?_ ?_ ?_ (by omega) (by omega) (by omega) hne ?_ e he
    · intro i hi
      simp only [List.length_map, List.length_range] at hi
      rw [getD_range_map _ _ _ _ hi, bitVals, getD_range_map _ _ _ _ hi, bitc i hi, bitOf_fb]
    · intro v hv hv'
      simp only [List.length_map, List.length_range] at hv'
      rw [hreg v (by omega) (by omega)]; unfold blockCol; rw [if_neg (by omega)]
    · intro l hl; obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hl; have := List.mem_range.mp hi; omega
    · rw [chainB_iff _ _ hne]
      obtain ⟨i, hi, hd⟩ := hdiff
      simp only [Bool.false_or, bitVals, List.any_map, List.any_eq_true, List.mem_range, Function.comp, id,
        decide_eq_true_eq]
      exact ⟨i, hi, hd⟩
def blocksCol (n : Nat) (w : List (Fin 3)) : List (List (Fin 3)) → Nat → Nat → Fin 3
  | [], _, _ => 0
  | f :: fs, β, v => if v < β + 11 * n then blockCol n w f β v else blocksCol n w fs (β + 11 * n) v
def gcol (n : Nat) (w : List (Fin 3)) (fs : List (List (Fin 3))) (v : Nat) : Fin 3 :=
  if v < n then w.getD v 0 else if v = n then 0 else if v = n + 1 then 1 else if v = n + 2 then 2
  else blocksCol n w fs (n + 3) v
theorem blocks_colour (n : Nat) (hn : 1 ≤ n) (w : List (Fin 3)) (fs0 : List (List (Fin 3))) (c : Nat → Fin 3)
    (hin : ∀ i, i < n → c i = w.getD i 0) (h0 : c n = 0) (h1 : c (n + 1) = 1) (h2 : c (n + 2) = 2) :
    ∀ (fs : List (List (Fin 3))) β, n + 3 ≤ β → (∀ v, β ≤ v → c v = blocksCol n w fs β v) →
    (∀ f ∈ fs, ∃ i, i < n ∧ w.getD i 0 ≠ f.getD i 0) → Proper (blocks n β fs) c
  | [], _, _, _, _ => fun e he => by cases he
  | f :: fs, β, hβ, H, hd => by
    intro e he
    rcases List.mem_append.mp he with he | he
    · exact block_colour n hn w f β hβ c hin h0 h1 h2
        (fun v hv hv' => by rw [H v hv]; simp only [blocksCol]; rw [if_pos hv'])
        (hd f (List.mem_cons_self f fs)) e he
    · exact blocks_colour n hn w fs0 c hin h0 h1 h2 fs (β + 11 * n) (by omega)
        (fun v hv => by rw [H v (by omega)]; simp only [blocksCol]; rw [if_neg (by omega)])
        (fun g hg => hd g (List.mem_cons_of_mem f hg)) e he
theorem blocks_forced (n : Nat) (hn : 1 ≤ n) (c : Nat → Fin 3) (h0 : c n = 0) (h1 : c (n + 1) = 1)
    (h2 : c (n + 2) = 2) : ∀ (fs : List (List (Fin 3))) β, Proper (blocks n β fs) c →
    ∀ f ∈ fs, ∃ i, i < n ∧ c i ≠ f.getD i 0
  | [], _, _ => fun f hf => by cases hf
  | g :: fs, β, hP => by
    obtain ⟨hg, hr⟩ := proper_append _ _ c hP
    intro f hf
    rcases List.mem_cons.mp hf with rfl | hf
    · exact block_forced n hn f β c h0 h1 h2 hg
    · exact blocks_forced n hn c h0 h1 h2 fs (β + 11 * n) hr f hf
/-- Relabelling the palette back to 0, 1, 2. -/
def relab (a b : Fin 3) (x : Fin 3) : Fin 3 := if x = a then 0 else if x = b then 1 else 2
theorem relab_inj : ∀ a b d : Fin 3, a ≠ b → b ≠ d → a ≠ d → ∀ x y, relab a b x = relab a b y → x = y := by decide
theorem relab_vals : ∀ a b d : Fin 3, a ≠ b → b ≠ d → a ≠ d → relab a b a = 0 ∧ relab a b b = 1 ∧ relab a b d = 2 := by
  decide
/-- **Realization.** Every relabelling-invariant table R of three-colour patterns on n ≥ 1 inputs is exactly the set of
    input patterns of the proper 3-colourings of `graph n R`. -/
theorem realize (n : Nat) (hn : 1 ≤ n) (R : List (Fin 3) → Bool)
    (inv : ∀ σ : Fin 3 → Fin 3, (∀ x y, σ x = σ y → x = y) → ∀ w, R (w.map σ) = R w)
    (w : List (Fin 3)) (hw : w.length = n) :
    (∃ c, Proper (graph n R) c ∧ ∀ i, i < n → c i = w.getD i 0) ↔ R w = true := by
  constructor
  · intro ⟨c, hP, hin⟩
    obtain ⟨hT, hB⟩ := proper_append _ _ c hP
    have t := fun e he => hT e he
    simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at t
    obtain ⟨d01, d12, d02⟩ := t
    let ρ := relab (c n) (c (n + 1))
    have inj := relab_inj _ _ _ d01 d12 d02
    obtain ⟨r0, r1, r2⟩ := relab_vals _ _ _ d01 d12 d02
    let c' : Nat → Fin 3 := fun v => ρ (c v)
    have hP' : Proper (blocks n (n + 3) ((pats n).filter fun f => !R f)) c' :=
      fun e he h => hB e he (inj _ _ h)
    have avoid := blocks_forced n hn c' r0 r1 r2 _ _ hP'
    let w' := w.map ρ
    have hw' : w'.length = n := by simp [w', hw]
    have key : R w' = true := by
      apply Classical.byContradiction; intro hR
      have : w' ∈ (pats n).filter fun f => !R f := List.mem_filter.mpr ⟨mem_pats n w' hw', by simpa using hR⟩
      obtain ⟨i, hi, hne⟩ := avoid w' this
      apply hne
      show ρ (c i) = (w.map ρ).getD i 0
      rw [hin i hi, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map]
      rw [List.getElem?_eq_getElem (by omega)]; rfl
    rw [← inv ρ inj w]; exact key
  · intro hR
    let fs := (pats n).filter fun f => !R f
    refine ⟨gcol n w fs, ?_, fun i hi => by simp [gcol, hi]⟩
    have g0 : gcol n w fs n = 0 := by simp [gcol]
    have g1 : gcol n w fs (n + 1) = 1 := by unfold gcol; rw [if_neg (by omega), if_neg (by omega), if_pos rfl]
    have g2 : gcol n w fs (n + 2) = 2 := by
      unfold gcol; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos rfl]
    intro e he
    rcases List.mem_append.mp he with he | he
    · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl | rfl <;> simp only [g0, g1, g2] <;> decide
    · refine blocks_colour n hn w fs (gcol n w fs) (fun i hi => by simp [gcol, hi]) g0 g1 g2 fs (n + 3) (Nat.le_refl _)
        (fun v hv => by simp only [gcol]; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega),
          if_neg (by omega)]) ?_ e he
      intro f hf
      obtain ⟨hfp, hfR⟩ := List.mem_filter.mp hf
      have hfl := pats_len n f hfp
      apply Classical.byContradiction; intro hno
      have : w = f := pat_ext w f (by rw [hw, hfl]) (fun i hi => by
        apply Classical.byContradiction; intro h; exact hno ⟨i, by omega, h⟩)
      subst this; simp [hR] at hfR
/-- And only invariant tables occur: the input patterns of any graph are closed under relabelling the colours. -/
theorem only_invariant (E : List (Nat × Nat)) (n : Nat) (σ : Fin 3 → Fin 3) (hσ : ∀ x y, σ x = σ y → x = y)
    (w : List (Fin 3)) (hw : ∃ c, Proper E c ∧ ∀ i, i < n → c i = w.getD i 0) (hl : w.length = n) :
    ∃ c, Proper E c ∧ ∀ i, i < n → c i = (w.map σ).getD i 0 := by
  obtain ⟨c, hP, hin⟩ := hw
  refine ⟨fun v => σ (c v), fun e he h => hP e he (hσ _ _ h), fun i hi => ?_⟩
  show σ (c i) = _
  rw [hin i hi, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_map,
    List.getElem?_eq_getElem (by omega)]; rfl
end Realize


/-! The Neighborhood Deficit Theorem's matching (3-studies/memory-and-records/memory-invariant/README.md, lines 127 to
    149): Hall's theorem by edge deletion, its deficiency form, and the independent-set reduction. -/
namespace HallDef
def cnt (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | k + 1 => cnt p k + if p k then 1 else 0
theorem cnt_le (p : Nat → Bool) : ∀ k, cnt p k ≤ k
  | 0 => Nat.le_refl 0
  | k + 1 => by have := cnt_le p k; simp only [cnt]; split <;> omega
theorem cnt_mono (p q : Nat → Bool) : ∀ k, (∀ i, i < k → p i = true → q i = true) → cnt p k ≤ cnt q k
  | 0, _ => Nat.le_refl 0
  | k + 1, h => by
    have ih := cnt_mono p q k (fun i hi => h i (by omega))
    have hk := h k (by omega)
    simp only [cnt]
    have key : ∀ a b : Bool, (a = true → b = true) → ((if a = true then 1 else 0) : Nat) ≤ (if b = true then 1 else 0) := by
      decide
    have := key (p k) (q k) hk; omega
theorem cnt_congr (p q : Nat → Bool) : ∀ k, (∀ i, i < k → p i = q i) → cnt p k = cnt q k
  | 0, _ => rfl
  | k + 1, h => by simp only [cnt]; rw [cnt_congr p q k (fun i hi => h i (by omega)), h k (by omega)]
theorem cnt_ie (p q : Nat → Bool) : ∀ k, cnt (fun i => p i || q i) k + cnt (fun i => p i && q i) k = cnt p k + cnt q k
  | 0 => rfl
  | k + 1 => by
    have := cnt_ie p q k; simp only [cnt]
    have key : ∀ a b : Bool, ((if (a || b) = true then 1 else 0) + (if (a && b) = true then 1 else 0) : Nat) =
      (if a = true then 1 else 0) + (if b = true then 1 else 0) := by decide
    have := key (p k) (q k); omega
theorem cnt_false : ∀ k, cnt (fun _ => false) k = 0
  | 0 => rfl
  | k + 1 => by simp [cnt, cnt_false k]
theorem cnt_true : ∀ k, cnt (fun _ => true) k = k
  | 0 => rfl
  | k + 1 => by simp [cnt, cnt_true k]
theorem cnt_erase (p : Nat → Bool) (x : Nat) : ∀ k, x < k → p x = true → cnt (fun i => p i && i != x) k + 1 = cnt p k
  | 0, h, _ => absurd h (Nat.not_lt_zero _)
  | k + 1, h, hp => by
    simp only [cnt]
    by_cases hx : x = k
    · subst hx
      rw [cnt_congr (fun i => p i && i != x) p x (fun i hi => by simp [Nat.ne_of_lt hi])]
      simp [hp]
    · have := cnt_erase p x k (by omega) hp
      have hk : (k != x) = true := by simp; omega
      simp only [hk, Bool.and_true]; omega
theorem cnt_exists (p : Nat → Bool) : ∀ k, 1 ≤ cnt p k → ∃ x, x < k ∧ p x = true
  | 0, h => absurd h (by simp [cnt])
  | k + 1, h => by
    by_cases hk : p k = true
    · exact ⟨k, by omega, hk⟩
    · simp only [cnt, hk] at h
      obtain ⟨x, hx, px⟩ := cnt_exists p k (by simpa using h)
      exact ⟨x, by omega, px⟩
theorem cnt_pos (p : Nat → Bool) (x k : Nat) (hx : x < k) (hp : p x = true) : 1 ≤ cnt p k := by
  have := cnt_erase p x k hx hp; omega
theorem cnt_two (p : Nat → Bool) : ∀ k, 2 ≤ cnt p k → ∃ a b, a < k ∧ b < k ∧ a ≠ b ∧ p a = true ∧ p b = true
  | 0, h => absurd h (by simp [cnt])
  | k + 1, h => by
    by_cases hk : p k = true
    · simp only [cnt, hk, if_true] at h
      obtain ⟨a, ha, pa⟩ := cnt_exists p k (by omega)
      exact ⟨a, k, by omega, by omega, by omega, pa, hk⟩
    · simp only [cnt, hk] at h
      obtain ⟨a, b, ha, hb, hab, pa, pb⟩ := cnt_two p k (by simpa using h)
      exact ⟨a, b, by omega, by omega, hab, pa, pb⟩
theorem cnt_single (j : Nat) : ∀ k, j < k → cnt (fun i => i == j) k = 1 := by
  intro k hk
  have := cnt_erase (fun i => i == j) j k hk (by simp)
  rw [cnt_congr _ (fun _ => false) k (fun i _ => by by_cases h : i = j <;> simp [h]), cnt_false] at this; omega
theorem cnt_le_one (p : Nat → Bool) (k a b : Nat) (h : cnt p k ≤ 1) (ha : a < k) (hb : b < k) (pa : p a = true)
    (pb : p b = true) : a = b := by
  apply Classical.byContradiction; intro hab
  have e := cnt_ie (fun i => i == a) (fun i => i == b) k
  rw [cnt_single a k ha, cnt_single b k hb,
    cnt_congr (fun i => (i == a) && (i == b)) (fun _ => false) k (fun i _ => by
      by_cases h1 : i = a <;> by_cases h2 : i = b <;> simp_all), cnt_false] at e
  have := cnt_mono (fun i => (i == a) || (i == b)) p k (fun i _ hi => by
    simp only [Bool.or_eq_true, beq_iff_eq] at hi; rcases hi with rfl | rfl <;> assumption)
  omega
/-- First index below k where p holds. -/
def first (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | k + 1 => if 1 ≤ cnt p k then first p k else k
theorem first_ok (p : Nat → Bool) : ∀ k, 1 ≤ cnt p k → first p k < k ∧ p (first p k) = true
  | 0, h => absurd h (by simp [cnt])
  | k + 1, h => by
    simp only [first]
    split
    · next h' => have := first_ok p k h'; exact ⟨by omega, this.2⟩
    · next h' =>
      refine ⟨by omega, ?_⟩
      simp only [cnt] at h; revert h; split <;> simp_all
/-- Shifted counts. -/
theorem cnt_add (p : Nat → Bool) (m : Nat) : ∀ k, cnt p (m + k) = cnt p m + cnt (fun t => p (m + t)) k
  | 0 => rfl
  | k + 1 => by rw [← Nat.add_assoc]; simp only [cnt]; rw [cnt_add p m k]; omega
/-- An injection into T bounds the count. -/
theorem inj_cnt (S : Nat → Bool) (g : Nat → Nat) (N : Nat) : ∀ n (T : Nat → Bool),
    (∀ i, i < n → S i = true → g i < N ∧ T (g i) = true) →
    (∀ i j, i < n → j < n → S i = true → S j = true → g i = g j → i = j) → cnt S n ≤ cnt T N
  | 0, _, _, _ => Nat.zero_le _
  | n + 1, T, hm, hi => by
    by_cases hs : S n = true
    · have hgn := hm n (by omega) hs
      have er := cnt_erase T (g n) N hgn.1 hgn.2
      have ih := inj_cnt S g N n (fun j => T j && j != g n)
        (fun i hi' si => by
          have := hm i (by omega) si
          refine ⟨this.1, ?_⟩
          have hne : g i ≠ g n := fun e => by have := hi i n (by omega) (by omega) si hs e; omega
          simp [this.2, hne])
        (fun i j hi' hj' => hi i j (by omega) (by omega))
      simp only [cnt, hs, if_true]; omega
    · have ih := inj_cnt S g N n T (fun i hi' => hm i (by omega)) (fun i j hi' hj' => hi i j (by omega) (by omega))
      simp only [cnt, hs]; simpa using ih
end HallDef

namespace HallDef
/-- The right neighbours of a left set A (left vertices below n). -/
def nb (adj : Nat → Nat → Bool) (n : Nat) (A : Nat → Bool) (j : Nat) : Bool := (List.range n).any fun i => A i && adj i j
theorem nb_iff (adj : Nat → Nat → Bool) (n : Nat) (A : Nat → Bool) (j : Nat) :
    nb adj n A j = true ↔ ∃ i, i < n ∧ A i = true ∧ adj i j = true := by
  simp [nb, List.any_eq_true, List.mem_range]
def Hall (adj : Nat → Nat → Bool) (n m : Nat) : Prop := ∀ A : Nat → Bool, cnt A n ≤ cnt (nb adj n A) m
def edges (adj : Nat → Nat → Bool) (m : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => edges adj m i + cnt (adj i) m
def IsMatch (adj : Nat → Nat → Bool) (n m : Nat) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → f i < m ∧ adj i (f i) = true) ∧ (∀ i j, i < n → j < n → f i = f j → i = j)
def del (adj : Nat → Nat → Bool) (x y : Nat) (i j : Nat) : Bool := adj i j && !(i == x && j == y)
theorem row_le_edges (adj : Nat → Nat → Bool) (m x : Nat) : ∀ n, x < n → cnt (adj x) m ≤ edges adj m n
  | 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, h => by
    simp only [edges]
    by_cases hx : x = n
    · subst hx; omega
    · have := row_le_edges adj m x n (by omega); omega
theorem edges_del (adj : Nat → Nat → Bool) (m x y : Nat) (hy : y < m) (hxy : adj x y = true) :
    ∀ n, x < n → edges (del adj x y) m n + 1 = edges adj m n
  | 0, h => absurd h (Nat.not_lt_zero _)
  | n + 1, h => by
    simp only [edges]
    by_cases hx : x = n
    · subst hx
      have e1 : edges (del adj x y) m x = edges adj m x := by
        have : ∀ k, k ≤ x → edges (del adj x y) m k = edges adj m k := by
          intro k hk; induction k with
          | zero => rfl
          | succ k ih =>
            simp only [edges]; rw [ih (by omega), cnt_congr (del adj x y k) (adj k) m (fun j _ => by
              simp [del]; intro _; left; omega)]
        exact this x (Nat.le_refl _)
      have e2 := cnt_erase (adj x) y m hy hxy
      rw [e1, cnt_congr (del adj x y x) (fun j => adj x j && j != y) m (fun j _ => by simp [del, bne])]; omega
    · have := edges_del adj m x y hy hxy n (by omega)
      rw [cnt_congr (del adj x y n) (adj n) m (fun j _ => by simp [del]; intro _; left; omega)]; omega
/-- Base case: every left vertex has at most one edge. -/
theorem hall_base (adj : Nat → Nat → Bool) (n m : Nat) (H : Hall adj n m)
    (hb : ∀ x, x < n → cnt (adj x) m ≤ 1) : ∃ f, IsMatch adj n m f := by
  have one : ∀ x, x < n → 1 ≤ cnt (adj x) m := by
    intro x hx
    have h := H (fun i => i == x)
    rw [cnt_single x n hx] at h
    have : cnt (nb adj n fun i => i == x) m ≤ cnt (adj x) m := cnt_mono _ _ m (fun j _ hj => by
      obtain ⟨i, _, hi, ha⟩ := (nb_iff _ _ _ _).mp hj
      simp only [beq_iff_eq] at hi; subst hi; exact ha)
    omega
  refine ⟨fun x => first (adj x) m, fun i hi => first_ok _ m (one i hi), fun i j hi hj e => ?_⟩
  apply Classical.byContradiction; intro hij
  have fi := first_ok _ m (one i hi)
  have fj := first_ok _ m (one j hj)
  have h := H (fun t => t == i || t == j)
  have c2 : cnt (fun t => t == i || t == j) n = 2 := by
    have e := cnt_ie (fun t => t == i) (fun t => t == j) n
    rw [cnt_single i n hi, cnt_single j n hj,
      cnt_congr (fun t => (t == i) && (t == j)) (fun _ => false) n (fun t _ => by
        by_cases h1 : t = i <;> by_cases h2 : t = j <;> simp_all), cnt_false] at e
    omega
  have c1 : cnt (nb adj n fun t => t == i || t == j) m ≤ 1 := by
    rw [← cnt_single (first (adj i) m) m fi.1]
    apply cnt_mono; intro y hy hny
    obtain ⟨t, _, ht, ha⟩ := (nb_iff _ _ _ _).mp hny
    simp only [Bool.or_eq_true, beq_iff_eq] at ht
    simp only [beq_iff_eq]
    rcases ht with rfl | rfl
    · exact cnt_le_one _ m _ _ (hb t hi) hy fi.1 ha fi.2
    · have e' : first (adj i) m = first (adj t) m := e
      rw [e']; exact cnt_le_one _ m _ _ (hb t hj) hy fj.1 ha fj.2
  omega
/-- The exchange step: if x has two edges, deleting one of them keeps Hall's condition. -/
theorem hall_keep (adj : Nat → Nat → Bool) (n m x y1 y2 : Nat) (hx : x < n) (hne : y1 ≠ y2) (H : Hall adj n m) :
    Hall (del adj x y1) n m ∨ Hall (del adj x y2) n m := by
  apply Classical.byContradiction; intro hno
  have h1 : ¬ Hall (del adj x y1) n m := fun h => hno (Or.inl h)
  have h2 : ¬ Hall (del adj x y2) n m := fun h => hno (Or.inr h)
  unfold Hall at h1 h2
  obtain ⟨A1, hA1⟩ := Classical.not_forall.mp h1
  obtain ⟨A2, hA2⟩ := Classical.not_forall.mp h2
  have hA1' : cnt (nb (del adj x y1) n A1) m + 1 ≤ cnt A1 n := by omega
  have hA2' : cnt (nb (del adj x y2) n A2) m + 1 ≤ cnt A2 n := by omega
  -- x lies in both sets
  have inX : ∀ (A : Nat → Bool) (y : Nat), cnt (nb (del adj x y) n A) m + 1 ≤ cnt A n → A x = true := by
    intro A y hA
    apply Classical.byContradiction; intro hAx
    have : cnt (nb (del adj x y) n A) m = cnt (nb adj n A) m := cnt_congr _ _ m (fun j _ => by
      apply Bool.eq_iff_iff.mpr; rw [nb_iff, nb_iff]
      constructor
      · intro ⟨i, hi, ai, ad⟩; exact ⟨i, hi, ai, by simp [del] at ad; exact ad.1⟩
      · intro ⟨i, hi, ai, ad⟩
        have : i ≠ x := fun e => hAx (e ▸ ai)
        exact ⟨i, hi, ai, by simp [del, ad, this]⟩)
    have := H A; omega
  have x1 := inX A1 y1 hA1'
  have x2 := inX A2 y2 hA2'
  have sU : cnt (nb adj n (fun i => A1 i || A2 i)) m ≤
      cnt (fun j => nb (del adj x y1) n A1 j || nb (del adj x y2) n A2 j) m := cnt_mono _ _ m (fun j _ hj => by
    obtain ⟨i, hi, ui, ad⟩ := (nb_iff _ _ _ _).mp hj
    simp only [Bool.or_eq_true] at ui ⊢
    rcases ui with a | a
    · by_cases e : i = x ∧ j = y1
      · obtain ⟨rfl, rfl⟩ := e
        right; exact (nb_iff _ _ _ _).mpr ⟨i, hi, x2, by simp [del, ad, hne]⟩
      · left; exact (nb_iff _ _ _ _).mpr ⟨i, hi, a, by
          simp only [del, ad, Bool.true_and, Bool.not_eq_true', Bool.and_eq_false_iff, beq_eq_false_iff_ne, ne_eq]
          by_cases e1 : i = x
          · right; intro e2; exact e ⟨e1, e2⟩
          · left; exact e1⟩
    · by_cases e : i = x ∧ j = y2
      · obtain ⟨rfl, rfl⟩ := e
        left; exact (nb_iff _ _ _ _).mpr ⟨i, hi, x1, by simp [del, ad, Ne.symm hne]⟩
      · right; exact (nb_iff _ _ _ _).mpr ⟨i, hi, a, by
          simp only [del, ad, Bool.true_and, Bool.not_eq_true', Bool.and_eq_false_iff, beq_eq_false_iff_ne, ne_eq]
          by_cases e1 : i = x
          · right; intro e2; exact e ⟨e1, e2⟩
          · left; exact e1⟩)
  have sW : cnt (nb adj n (fun i => A1 i && A2 i && i != x)) m ≤
      cnt (fun j => nb (del adj x y1) n A1 j && nb (del adj x y2) n A2 j) m := cnt_mono _ _ m (fun j _ hj => by
    obtain ⟨i, hi, wi, ad⟩ := (nb_iff _ _ _ _).mp hj
    simp only [Bool.and_eq_true, bne_iff_ne, ne_eq] at wi
    obtain ⟨⟨a1, a2⟩, ix⟩ := wi
    simp only [Bool.and_eq_true]
    exact ⟨(nb_iff _ _ _ _).mpr ⟨i, hi, a1, by simp [del, ad, ix]⟩,
      (nb_iff _ _ _ _).mpr ⟨i, hi, a2, by simp [del, ad, ix]⟩⟩)
  have hU : cnt (fun i => A1 i || A2 i) n ≤ cnt (nb adj n (fun i => A1 i || A2 i)) m := H _
  have hW : cnt (fun i => A1 i && A2 i && i != x) n ≤ cnt (nb adj n (fun i => A1 i && A2 i && i != x)) m := H _
  have ieA : cnt (fun i => A1 i || A2 i) n + cnt (fun i => A1 i && A2 i) n = cnt A1 n + cnt A2 n := cnt_ie A1 A2 n
  have erW : cnt (fun i => A1 i && A2 i && i != x) n + 1 = cnt (fun i => A1 i && A2 i) n :=
    cnt_erase (fun i => A1 i && A2 i) x n hx (by simp [x1, x2])
  have ieP : cnt (fun j => nb (del adj x y1) n A1 j || nb (del adj x y2) n A2 j) m +
      cnt (fun j => nb (del adj x y1) n A1 j && nb (del adj x y2) n A2 j) m =
      cnt (nb (del adj x y1) n A1) m + cnt (nb (del adj x y2) n A2) m := cnt_ie _ _ m
  omega
/-- **Hall's theorem.** If every left set has at least as many neighbours, every left vertex can be matched. -/
theorem hall (n m : Nat) : ∀ e (adj : Nat → Nat → Bool), edges adj m n ≤ e → Hall adj n m → ∃ f, IsMatch adj n m f := by
  intro e
  induction e with
  | zero =>
    intro adj he H
    apply hall_base adj n m H
    intro x hx; have := row_le_edges adj m x n hx; omega
  | succ e ih =>
    intro adj he H
    by_cases hb : ∀ x, x < n → cnt (adj x) m ≤ 1
    · exact hall_base adj n m H hb
    · obtain ⟨x, hxx⟩ := Classical.not_forall.mp hb
      have hx : x < n := Classical.byContradiction fun h => hxx (fun h' => absurd h' h)
      have h2 : 2 ≤ cnt (adj x) m := Classical.byContradiction fun h => hxx (fun _ => by omega)
      obtain ⟨y1, y2, hy1, hy2, hne, a1, a2⟩ := cnt_two _ m h2
      have sub : ∀ y (f : Nat → Nat), IsMatch (del adj x y) n m f → IsMatch adj n m f := fun y f hf =>
        ⟨fun i hi => ⟨(hf.1 i hi).1, by have := (hf.1 i hi).2; simp [del] at this; exact this.1⟩, hf.2⟩
      rcases hall_keep adj n m x y1 y2 hx hne H with k | k
      · obtain ⟨f, hf⟩ := ih (del adj x y1) (by have := edges_del adj m x y1 hy1 a1 n hx; omega) k
        exact ⟨f, sub y1 f hf⟩
      · obtain ⟨f, hf⟩ := ih (del adj x y2) (by have := edges_del adj m x y2 hy2 a2 n hx; omega) k
        exact ⟨f, sub y2 f hf⟩
end HallDef

namespace HallDef
/-- A partial matching: the matched left vertices `mt`, their partners `f`. -/
def PMatch (adj : Nat → Nat → Bool) (n m : Nat) (mt : Nat → Bool) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → mt i = true → f i < m ∧ adj i (f i) = true) ∧
  (∀ i j, i < n → j < n → mt i = true → mt j = true → f i = f j → i = j)
theorem cnt_split (p q : Nat → Bool) (k : Nat) : cnt p k = cnt (fun i => p i && q i) k + cnt (fun i => p i && !q i) k := by
  have e := cnt_ie (fun i => p i && q i) (fun i => p i && !q i) k
  rw [cnt_congr (fun i => (p i && q i) || (p i && !q i)) p k (fun i _ => by dsimp only; cases p i <;> cases q i <;> rfl),
    cnt_congr (fun i => (p i && q i) && (p i && !q i)) (fun _ => false) k (fun i _ => by dsimp only; cases p i <;> cases q i <;> rfl),
    cnt_false] at e
  omega
/-- **Deficiency form.** If every left set A has |A| ≤ |N(A)| + k, a matching leaves at most k left vertices
    unmatched. -/
theorem hall_def (adj : Nat → Nat → Bool) (n m k : Nat) (h : ∀ A, cnt A n ≤ cnt (nb adj n A) m + k) :
    ∃ mt f, PMatch adj n m mt f ∧ n ≤ cnt mt n + k := by
  let adj' : Nat → Nat → Bool := fun i j => if j < m then adj i j else true
  have H : Hall adj' n (m + k) := by
    intro A
    rw [cnt_add]
    have low : cnt (nb adj' n A) m = cnt (nb adj n A) m := cnt_congr _ _ m (fun j hj => by
      apply Bool.eq_iff_iff.mpr; rw [nb_iff, nb_iff]; simp [adj', hj])
    by_cases ex : ∃ i, i < n ∧ A i = true
    · have high : cnt (fun t => nb adj' n A (m + t)) k = k := by
        rw [cnt_congr _ (fun _ => true) k (fun t _ => by
          obtain ⟨i, hi, ai⟩ := ex
          exact (nb_iff _ _ _ _).mpr ⟨i, hi, ai, by simp [adj']⟩), cnt_true]
      have := h A; omega
    · have : cnt A n = 0 := by
        rw [cnt_congr A (fun _ => false) n (fun i hi => by
          cases hA : A i
          · rfl
          · exact absurd ⟨i, hi, hA⟩ ex), cnt_false]
      omega
  obtain ⟨f, hf⟩ := hall n (m + k) _ adj' (Nat.le_refl _) H
  refine ⟨fun i => decide (f i < m), f, ⟨fun i hi hm => ?_, fun i j hi hj _ _ e => hf.2 i j hi hj e⟩, ?_⟩
  · have hm' : f i < m := by simpa using hm
    have := (hf.1 i hi).2; simp only [adj', hm', if_true] at this; exact ⟨hm', this⟩
  · have un : cnt (fun i => !decide (f i < m)) n ≤ cnt (fun j => decide (m ≤ j)) (m + k) :=
      inj_cnt _ f (m + k) n _ (fun i hi hu => ⟨(hf.1 i hi).1, by simp at hu ⊢; omega⟩)
        (fun i j hi hj _ _ e => hf.2 i j hi hj e)
    have tot : cnt (fun j => decide (m ≤ j)) (m + k) = k := by
      rw [cnt_add, cnt_congr _ (fun _ => false) m (fun j hj => by simp; omega), cnt_false,
        cnt_congr _ (fun _ => true) k (fun t _ => by simp), cnt_true]; omega
    have sp := cnt_split (fun _ => true) (fun i => decide (f i < m)) n
    rw [cnt_true] at sp
    simp only [Bool.true_and] at sp
    omega
/-- The Neighborhood Deficit Theorem, upper bound: for any partial matching of the double cover (left i to right j
    exactly when ij is an edge) and any set S of cells, matched + (|S| − |N(S)|) ≤ n. -/
theorem deficit_upper (G : Nat → Nat → Bool) (n : Nat) (mt : Nat → Bool) (f : Nat → Nat) (hM : PMatch G n n mt f)
    (S : Nat → Bool) : cnt mt n + cnt S n ≤ n + cnt (nb G n S) n := by
  have inj : cnt (fun i => S i && mt i) n ≤ cnt (nb G n S) n :=
    inj_cnt _ f n n _ (fun i hi h => by
      simp only [Bool.and_eq_true] at h
      exact ⟨(hM.1 i hi h.2).1, (nb_iff _ _ _ _).mpr ⟨i, hi, h.1, (hM.1 i hi h.2).2⟩⟩)
      (fun i j hi hj si sj e => hM.2 i j hi hj (by simp at si; exact si.2) (by simp at sj; exact sj.2) e)
  have s1 := cnt_split S mt n
  have s2 := cnt_split (fun _ => true) mt n
  rw [cnt_true] at s2; simp only [Bool.true_and] at s2
  have s3 : cnt (fun i => S i && !mt i) n ≤ cnt (fun i => !mt i) n := cnt_mono _ _ n (fun i _ h => by
    simp only [Bool.and_eq_true] at h; exact h.2)
  have eta : cnt (fun i => mt i) n = cnt mt n := rfl
  omega
def Indep (G : Nat → Nat → Bool) (n : Nat) (S : Nat → Bool) : Prop :=
  ∀ i j, i < n → j < n → S i = true → S j = true → G i j = false
/-- The Neighborhood Deficit Theorem, attainment: if every independent set S has |S| − |N(S)| ≤ k, the double cover
    has a matching of size at least n − k. With the upper bound: the maximum matching is n − δ. -/
theorem deficit_attained (G : Nat → Nat → Bool) (n k : Nat) (symm : ∀ i j, G i j = G j i)
    (hk : ∀ S, Indep G n S → cnt S n ≤ cnt (nb G n S) n + k) : ∃ mt f, PMatch G n n mt f ∧ n ≤ cnt mt n + k := by
  apply hall_def G n n k
  intro A
  -- the record's reduction: I = A ∖ N(A) is independent, and N(I) ⊆ N(A) ∖ A
  let I : Nat → Bool := fun i => A i && !nb G n A i
  have indep : Indep G n I := by
    intro i j hi hj si sj
    cases hg : G i j
    · rfl
    · exfalso
      simp only [I, Bool.and_eq_true, Bool.not_eq_true'] at si sj
      have : nb G n A j = true := (nb_iff _ _ _ _).mpr ⟨i, hi, si.1, hg⟩
      rw [this] at sj; exact Bool.noConfusion sj.2
  have sub : cnt (nb G n I) n ≤ cnt (fun j => nb G n A j && !A j) n := cnt_mono _ _ n (fun j hj h => by
    obtain ⟨i, hi, ii, gij⟩ := (nb_iff _ _ _ _).mp h
    simp only [I, Bool.and_eq_true, Bool.not_eq_true'] at ii
    simp only [Bool.and_eq_true, Bool.not_eq_true']
    refine ⟨(nb_iff _ _ _ _).mpr ⟨i, hi, ii.1, gij⟩, ?_⟩
    cases hA : A j
    · rfl
    · exfalso
      have : nb G n A i = true := (nb_iff _ _ _ _).mpr ⟨j, hj, hA, by rw [symm]; exact gij⟩
      rw [this] at ii; exact Bool.noConfusion ii.2)
  have h1 := hk I indep
  have s1 := cnt_split A (nb G n A) n
  have s2 := cnt_split (nb G n A) A n
  have e : cnt (fun i => A i && nb G n A i) n = cnt (fun i => nb G n A i && A i) n :=
    cnt_congr _ _ n (fun i _ => Bool.and_comm _ _)
  have eI : cnt I n = cnt (fun i => A i && !nb G n A i) n := rfl
  omega
end HallDef

namespace HallDef
/-- A maximizing independent set exists (δ is attained). -/
theorem deficit_exists (G : Nat → Nat → Bool) (n : Nat) : ∃ S0, Indep G n S0 ∧ cnt (nb G n S0) n ≤ cnt S0 n ∧
    ∀ S, Indep G n S → cnt S n + cnt (nb G n S0) n ≤ cnt S0 n + cnt (nb G n S) n := by
  let P : Nat → Prop := fun d => ∃ S, Indep G n S ∧ cnt (nb G n S) n + d ≤ cnt S n
  have p0 : P 0 := ⟨fun _ => false, fun _ _ _ _ h => absurd h (by simp), by
    rw [cnt_congr (nb G n fun _ => false) (fun _ => false) n (fun j _ => by
      cases h : nb G n (fun _ => false) j
      · rfl
      · obtain ⟨_, _, hf, _⟩ := (nb_iff _ _ _ _).mp h; exact absurd hf (by simp)), cnt_false]; simp⟩
  have bnd : ∀ d, P d → d ≤ n := fun d ⟨S, _, h⟩ => by have := cnt_le S n; omega
  have top : ∃ d, P d ∧ ¬ P (d + 1) := by
    apply Classical.byContradiction; intro hno
    have all : ∀ d, P d := by
      intro d; induction d with
      | zero => exact p0
      | succ d ih => exact Classical.byContradiction fun h => hno ⟨d, ih, h⟩
    have := bnd (n + 1) (all (n + 1)); omega
  obtain ⟨d, ⟨S0, i0, h0⟩, hnot⟩ := top
  refine ⟨S0, i0, by omega, fun S iS => ?_⟩
  have : cnt S n ≤ cnt (nb G n S) n + d := Classical.byContradiction fun h => hnot ⟨S, iS, by omega⟩
  omega
/-- **The Neighborhood Deficit Theorem's matching, for every graph.** With δ = |S0| − |N(S0)| for a maximizing
    independent set S0, the double cover has a matching of size n − δ, and none larger. -/
theorem neighborhood_deficit (G : Nat → Nat → Bool) (n : Nat) (symm : ∀ i j, G i j = G j i) :
    ∃ S0 mt f, Indep G n S0 ∧ (∀ S, Indep G n S → cnt S n + cnt (nb G n S0) n ≤ cnt S0 n + cnt (nb G n S) n) ∧
      PMatch G n n mt f ∧ cnt mt n + cnt S0 n = n + cnt (nb G n S0) n ∧
      ∀ mt' f', PMatch G n n mt' f' → cnt mt' n ≤ cnt mt n := by
  obtain ⟨S0, i0, pos, hmax⟩ := deficit_exists G n
  obtain ⟨mt, f, hM, hsize⟩ := deficit_attained G n (cnt S0 n - cnt (nb G n S0) n) symm (fun S iS => by
    have := hmax S iS; omega)
  have up := deficit_upper G n mt f hM S0
  refine ⟨S0, mt, f, i0, hmax, hM, by omega, fun mt' f' hM' => ?_⟩
  have := deficit_upper G n mt' f' hM' S0
  omega
end HallDef


/-! Two record theorems, proved here independently of the record's own Lean files. -/
namespace RecordBits
/-- On one unresolved class, a sufficient one-bit record is the required answer or its complement
    (the record's `oneBit`, ALGORITHM.md section 1.1). -/
theorem oneBit {X : Type} (q r : X → Bool) (h0 : ∃ x, q x = false) (h1 : ∃ y, q y = true) :
    (∀ i j, r i = r j → q i = q j) ↔ ∃ c : Bool, ∀ x, r x = (q x ^^ c) := by
  constructor
  · intro h
    obtain ⟨x0, hx0⟩ := h0
    obtain ⟨y0, hy0⟩ := h1
    refine ⟨r x0, fun x => ?_⟩
    have hy : r y0 ≠ r x0 := fun e => by have := h _ _ e; rw [hx0, hy0] at this; exact Bool.noConfusion this
    by_cases e : r x = r x0
    · have := h _ _ e; rw [hx0] at this; rw [this, e]; simp
    · have ex : r x = r y0 := by
        revert e hy; cases r x <;> cases r x0 <;> cases r y0 <;> simp
      have := h _ _ ex; rw [hy0] at this; rw [this]
      revert e; cases r x <;> cases r x0 <;> simp
  · intro ⟨c, hc⟩ i j e
    rw [hc i, hc j] at e
    revert e; cases q i <;> cases q j <;> cases c <;> simp
def flip {I : Type} (s : I → Bool) : I → Bool := fun i => !(s i)
def relation {I : Type} (r : I) (s : I → Bool) : I → Bool := fun i => s r ^^ s i
/-- The Relative Route Theorem's core: two route strings have the same comparisons with a reference exactly when
    they are equal or complementary (the record's `relativeIff`). -/
theorem relative_iff {I : Type} (r : I) (s t : I → Bool) : relation r s = relation r t ↔ s = t ∨ s = flip t := by
  constructor
  · intro h
    have hi : ∀ i, (s r ^^ s i) = (t r ^^ t i) := fun i => congrFun h i
    by_cases e : s r = t r
    · left; funext i; have := hi i; rw [e] at this; revert this; cases t r <;> cases s i <;> cases t i <;> simp
    · right; funext i; have := hi i; simp only [flip]; revert this e
      cases s r <;> cases t r <;> cases s i <;> cases t i <;> simp
  · intro h
    rcases h with rfl | rfl
    · rfl
    · funext i; simp only [relation, flip]; cases t r <;> cases t i <;> rfl
/-- Each comparison pattern with a zero at the reference occurs, so the classes correspond to these patterns:
    2^(n-1) of them for n named pairs. -/
theorem pattern_occurs {I : Type} (r : I) (p : I → Bool) (hp : p r = false) : relation r p = p := by
  funext i; simp [relation, hp]
theorem relation_ref {I : Type} (r : I) (s : I → Bool) : relation r s r = false := by
  simp [relation]
end RecordBits


namespace Comparison
namespace Restore
variable {V : Type} (C : Comparison V)
/-- One restoring turn (Beal transcript, lines 250 to 252): if B(x, z) = 1 and D = x + z, the turn by D sends z to x. -/
theorem restore_turn (x z : V) (h : C.B x z = true) : C.T (C.add x z) z = x := by
  unfold T
  rw [C.B_add_left, h, C.B_self]
  simp only [Bool.xor_false, if_true]
  rw [C.add_comm x z, ← C.add_assoc, C.add_self, C.add_comm, C.add_zero]
end Restore
end Comparison

namespace Gauge
/-- The holonomy of a walk v₀ v₁ … vₖ: XOR of the edge labels a(vᵢ, vᵢ₊₁). -/
def hol (a : Nat → Nat → Bool) : List Nat → Bool
  | [] => false
  | [_] => false
  | x :: y :: rest => a x y ^^ hol a (y :: rest)
/-- A gauge change a'(x,y) = a(x,y) ⊕ g(x) ⊕ g(y) shifts the holonomy of a walk by g(start) ⊕ g(end). -/
theorem hol_gauge (a : Nat → Nat → Bool) (g : Nat → Bool) :
    ∀ (x : Nat) (rest : List Nat),
      hol (fun u v => a u v ^^ g u ^^ g v) (x :: rest) = (hol a (x :: rest) ^^ g x ^^ g ((x :: rest).getLast (by simp)))
  | x, [] => by simp [hol]
  | x, y :: rest => by
    have ih := hol_gauge a g y rest
    simp only [hol] at ih ⊢
    rw [ih]
    have hl : (x :: y :: rest).getLast (by simp) = (y :: rest).getLast (by simp) := by simp [List.getLast_cons]
    rw [hl]
    cases a x y <;> cases g x <;> cases g y <;> cases hol a (y :: rest) <;> cases g ((y :: rest).getLast (by simp)) <;> rfl
/-- **Gauge invariance of the binary Wilson loop** (T02 transcript, lines 67 to 71): on a closed walk the
    holonomy, and so W(γ) = (−1)^hol, does not change under any gauge change. -/
theorem wilson_invariant (a : Nat → Nat → Bool) (g : Nat → Bool) (x : Nat) (rest : List Nat)
    (closed : (x :: rest).getLast (by simp) = x) :
    hol (fun u v => a u v ^^ g u ^^ g v) (x :: rest) = hol a (x :: rest) := by
  rw [hol_gauge, closed]; cases hol a (x :: rest) <;> cases g x <;> rfl
/-- And an open walk's holonomy is not gauge invariant: some gauge changes it whenever its ends differ. -/
theorem open_not_invariant (a : Nat → Nat → Bool) (x : Nat) (rest : List Nat)
    (hend : (x :: rest).getLast (by simp) ≠ x) :
    ∃ g : Nat → Bool, hol (fun u v => a u v ^^ g u ^^ g v) (x :: rest) ≠ hol a (x :: rest) := by
  refine ⟨fun v => decide (v = x), ?_⟩
  rw [hol_gauge]
  simp only [decide_true]
  rw [show decide ((x :: rest).getLast (by simp) = x) = false from by simpa using hend]
  cases hol a (x :: rest) <;> decide
end Gauge

namespace TurnGraph
/-- The directed turn i → j on a comparison graph: the recipient j's row and column become G(j,k) ⊕ G(i,k). -/
def turn (G : Nat → Nat → Bool) (i j : Nat) (a b : Nat) : Bool :=
  if a = j ∧ b ≠ j then G a b ^^ G i b else if b = j ∧ a ≠ j then G a b ^^ G a i else G a b
/-- **The direction criterion** (Blueprint transcript G01166; `conversation/main.md`): on a symmetric graph with no
    loops, the two directions of a contact give the same graph exactly when neither end has another positive
    neighbour. -/
theorem turn_comm (G : Nat → Nat → Bool) (n i j : Nat) (hi : i < n) (hj : j < n) (hij : i ≠ j)
    (symm : ∀ a b, G a b = G b a) (irr : ∀ a, G a a = false) :
    (∀ a b, a < n → b < n → turn G i j a b = turn G j i a b) ↔
    (∀ k, k < n → k ≠ i → k ≠ j → G i k = false ∧ G j k = false) := by
  constructor
  · intro h k hk hki hkj
    have h1 := h j k hj hk
    have h2 := h i k hi hk
    simp only [turn, hki, hkj, Ne.symm hij, hij, ne_eq, not_false_eq_true, and_true, true_and, and_self, if_true,
      if_false, false_and] at h1 h2
    constructor
    · revert h1; cases G j k <;> cases G i k <;> simp
    · revert h2; cases G i k <;> cases G j k <;> simp
  · intro h a b ha hb
    unfold turn
    by_cases a1 : a = j <;> by_cases a2 : a = i <;> by_cases b1 : b = j <;> by_cases b2 : b = i <;>
      simp only [a1, a2, b1, b2, ne_eq, not_true_eq_false, not_false_eq_true, and_true, true_and, and_false,
        false_and, if_true, if_false] <;> subst_vars <;> simp_all
    all_goals first
      | (have := h b hb (by omega) (by omega); simp_all)
      | (have := h a ha (by omega) (by omega); simp_all)
      | skip
end TurnGraph


namespace Comparison
namespace Descent
variable {V : Type} (C : Comparison V)
/-- **Descent of a turn** (Fork transcript F0131): for a subspace K, the turn by a respects the cosets of K
    (T_a(x + k) − T_a(x) ∈ K for every x and every k ∈ K) exactly when a ∈ K or a is silent to all of K. -/
theorem descends_iff (K : V → Prop) (hadd : ∀ u v, K u → K v → K (C.add u v)) (a : V) :
    (∀ x k, K k → K (C.add (C.T a (C.add x k)) (C.T a x))) ↔ (K a ∨ ∀ k, K k → C.B a k = false) := by
  have diff : ∀ x k, C.add (C.T a (C.add x k)) (C.T a x) = C.T a k := by
    intro x k
    rw [C.T_linear, C.add_comm (C.T a x) (C.T a k), C.add_assoc, C.add_self, C.add_zero]
  simp only [diff]
  constructor
  · intro h
    by_cases hKa : K a
    · exact Or.inl hKa
    · right
      intro k hk
      cases hb : C.B a k
      · rfl
      · exfalso
        have hTk := h C.zero k hk
        unfold T at hTk
        rw [hb] at hTk
        simp only [if_true] at hTk
        have := hadd _ _ hk hTk
        rw [← C.add_assoc, C.add_self, C.add_comm, C.add_zero] at this
        exact hKa this
  · intro h x k hk
    unfold T
    rcases h with hKa | hperp
    · cases C.B a k
      · exact hk
      · exact hadd _ _ hk hKa
    · rw [hperp k hk]; exact hk
end Descent
end Comparison

/-! Row 99 (Jan 1 2027): the handoff's cross-comparison discriminator, as an exact finite statement. Four independent
grades x, y, z, w are bits 0..3 of F2^4; the algebra is the twisted group algebra with cocycle
eps(a,b) = sum_{i>j} om_ij a_i b_j, whose antisymmetrization is the comparison table om (x-y and z-w anticommute,
cross entries M = (xz, xw, yz, yw)). U = a x + b y and V = c z + d w are scaled by sqrt 2. -/
namespace Discriminator
abbrev Pat := Bool × Bool × Bool × Bool
def om (M : Pat) (i j : Nat) : Bool :=
  match M, i, j with
  | _, 0, 1 => true | _, 1, 0 => true | _, 2, 3 => true | _, 3, 2 => true
  | (m, _, _, _), 0, 2 => m | (m, _, _, _), 2, 0 => m
  | (_, m, _, _), 0, 3 => m | (_, m, _, _), 3, 0 => m
  | (_, _, m, _), 1, 2 => m | (_, _, m, _), 2, 1 => m
  | (_, _, _, m), 1, 3 => m | (_, _, _, m), 3, 1 => m
  | _, _, _ => false
def eps (M : Pat) (a b : Nat) : Bool :=
  [(1,0),(2,0),(2,1),(3,0),(3,1),(3,2)].foldl
    (fun acc (ij : Nat × Nat) => xor acc (om M ij.1 ij.2 && a.testBit ij.1 && b.testBit ij.2)) false
def sgn (b : Bool) : Int := if b then -1 else 1
def mul (M : Pat) (A B : List (Int × Nat)) : List (Int × Nat) :=
  A.foldr (fun p acc => B.foldr (fun q acc' => (p.1 * q.1 * sgn (eps M p.2 q.2), p.2 ^^^ q.2) :: acc') acc) []
def coeff (A : List (Int × Nat)) (g : Nat) : Int := A.foldl (fun s p => if p.2 == g then s + p.1 else s) 0
def eqv (A B : List (Int × Nat)) : Bool := (List.range 16).all (fun g => coeff A g == coeff B g)
def scal (l : Int) (A : List (Int × Nat)) : List (Int × Nat) := A.map (fun p => (l * p.1, p.2))
def U (a b : Int) : List (Int × Nat) := [(a, 1), (b, 2)]
def V (c d : Int) : List (Int × Nat) := [(c, 4), (d, 8)]
def bools : List Bool := [false, true]
def pats : List Pat := bools.foldr (fun a acc => bools.foldr (fun b acc1 => bools.foldr (fun c acc2 => bools.foldr (fun d acc3 => (a, b, c, d) :: acc3) acc2) acc1) acc) []
def signs : List Int := [1, -1]
def constant (M : Pat) : Bool := M.1 == M.2.1 && M.2.1 == M.2.2.1 && M.2.2.1 == M.2.2.2
def parity (M : Pat) : Bool := xor (xor M.1 M.2.1) (xor M.2.2.1 M.2.2.2)
def scalarOnly (A : List (Int × Nat)) : Bool := (List.range 16).all (fun g => g == 0 || coeff A g == 0)
set_option maxRecDepth 100000 in
/-- UV = lambda VU for some lambda in {+1,-1} exactly when M is constant, for all 16 endpoint sign conventions;
lambda = +1 on the all-zero pattern, -1 on the all-one pattern. -/
theorem discriminator : pats.all (fun M => signs.all (fun a => signs.all (fun b => signs.all (fun c => signs.all (fun d =>
    (signs.any (fun l => eqv (mul M (U a b) (V c d)) (scal l (mul M (V c d) (U a b))))) == constant M
    && (M != (false, false, false, false) || eqv (mul M (U a b) (V c d)) (mul M (V c d) (U a b)))
    && (M != (true, true, true, true) || eqv (mul M (U a b) (V c d)) (scal (-1) (mul M (V c d) (U a b))))))))) = true := by decide
set_option maxRecDepth 100000 in
/-- the group commutator U V U V (U, V are involutions) is a scalar exactly when M is constant -/
theorem commutator_scalar : pats.all (fun M => signs.all (fun a => signs.all (fun b => signs.all (fun c => signs.all (fun d =>
    scalarOnly (mul M (mul M (mul M (U a b) (V c d)) (U a b)) (V c d)) == constant M))))) = true := by decide
/-- native shadow: parity cannot tell commuting (all zero) from anticommuting (all one), and odd parity forces a mixed pattern -/
theorem parity_blind : parity (false, false, false, false) = parity (true, true, true, true)
    ∧ pats.all (fun M => !parity M || !constant M) = true := by decide
end Discriminator

/-- Row 100: the F18 comparison of two contact actors is the parity of the four parent comparisons (bilinearity). -/
theorem Comparison.pair_parity {V : Type} (C : Comparison V) (x y z w : V) :
    C.B (C.add x y) (C.add z w) = xor (xor (C.B x z) (C.B x w)) (xor (C.B y z) (C.B y w)) := by
  rw [C.B_add_left, C.B_add_right, C.B_add_right]

/-! Row 101: in the all-anticommuting chart (every pair of distinct marks compares 1), the F18 turn by the parent pair
e_i + e_j is the transposition of marks i and j, for 4 and 6 marks. Profiles are bitmasks; B(x,y) = sum_{i != j} x_i y_j. -/
namespace AllPositive
def B (n x y : Nat) : Bool :=
  (List.range n).foldl (fun acc i => (List.range n).foldl (fun acc' j => xor acc' (i != j && x.testBit i && y.testBit j)) acc) false
def T (n a x : Nat) : Nat := if B n a x then x ^^^ a else x
def swap (i j x : Nat) : Nat := if x.testBit i == x.testBit j then x else x ^^^ (2 ^ i + 2 ^ j)
def pairs (n : Nat) : List (Nat × Nat) := (List.range n).foldr (fun i acc => (List.range n).foldr (fun j acc' => if i < j then (i, j) :: acc' else acc') acc) []
set_option maxRecDepth 100000 in
theorem turn_is_transposition4 : (pairs 4).all (fun p => (List.range 16).all (fun x => T 4 (2 ^ p.1 + 2 ^ p.2) x == swap p.1 p.2 x)) = true := by decide
set_option maxRecDepth 100000 in
theorem turn_is_transposition6 : (pairs 6).all (fun p => (List.range 64).all (fun x => T 6 (2 ^ p.1 + 2 ^ p.2) x == swap p.1 p.2 x)) = true := by decide
/-- disjoint parent pairs are silent to each other natively, although their literal lifts anticommute -/
theorem disjoint_silent : B 4 3 12 = false ∧ B 6 3 12 = false ∧ B 6 3 48 = false := by decide
end AllPositive

/-! Row 102: the graded law of independent contacts (MIXED-CONTACT-CONCURRENCY, normal form (-1)^z u_1^x1 ... u_k^xk),
its commutator, and the literal phase of a two-contact word as a function of the issue record. -/
namespace Graded
def cross (x y : List Bool) : Bool :=   -- sum_{i > j} x_i y_j
  (List.range x.length).foldl (fun acc i => (List.range i).foldl (fun acc' j => xor acc' (x.getD i false && y.getD j false)) acc) false
def mul (p q : List Bool × Bool) : List Bool × Bool := (List.zipWith xor p.1 q.1, xor (xor p.2 q.2) (cross p.1 q.1))
def vecs : Nat → List (List Bool)
  | 0 => [[]]
  | k + 1 => (vecs k).foldr (fun v acc => (false :: v) :: (true :: v) :: acc) []
def alt (x y : List Bool) : Bool :=     -- sum_{i != j} x_i y_j
  (List.range x.length).foldl (fun acc i => (List.range x.length).foldl (fun acc' j => xor acc' (i != j && x.getD i false && y.getD j false)) acc) false
set_option maxRecDepth 100000 in
theorem commutator : [2, 3, 4].all (fun k => (vecs k).all (fun x => (vecs k).all (fun y =>
    xor (mul (x, false) (y, false)).2 (mul (y, false) (x, false)).2 == alt x y))) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 1000000 in
theorem assoc : [2, 3].all (fun k => (vecs k).all (fun x => (vecs k).all (fun y => (vecs k).all (fun w =>
    mul (mul (x, false) (y, false)) (w, false) == mul (x, false) (mul (y, false) (w, false)))))) = true := by decide
/-- letter true = contact a (first pair), false = contact b; the literal phase after the word -/
def phase (c : List Bool) : Bool := (c.foldl (fun p l => mul p (if l then [true, false] else [false, true], false)) ([false, false], false)).2
def record (c : List Bool) : Bool :=    -- sum_{s < t} (1 + c_s) c_t
  (List.range c.length).foldl (fun acc t => (List.range t).foldl (fun acc' s => xor acc' (!c.getD s false && c.getD t false)) acc) false
def count (c : List Bool) : Nat := (c.filter id).length
set_option maxRecDepth 100000 in
/-- the phase is the stated quadratic function of the issue record, and reversing the word flips it exactly when
n_a n_b is odd; for every word of length at most 6 -/
theorem phase_record : [0, 1, 2, 3, 4, 5, 6].all (fun L => (vecs L).all (fun c =>
    phase c == record c && xor (phase c) (phase c.reverse) == (count c * (L - count c) % 2 == 1))) = true := by decide
end Graded

/-! Row 103 (Report 19 section 11, reproved in core Lean): discard silent slots, reverse the list of effective actors,
and the start returns. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
def runHits : List V → V → V × List V
  | [], x => (x, [])
  | a :: as, x => let r := runHits as (C.T a x); (r.1, if C.B a x then r.2 ++ [a] else r.2)
def applyList (l : List V) (x : V) : V := l.foldl (fun s a => C.T a s) x
theorem T_miss (a x : V) (h : C.B a x = false) : C.T a x = x := by unfold T; simp [h]
theorem effective_return (as : List V) (x : V) : C.applyList (C.runHits as x).2 (C.runHits as x).1 = x := by
  induction as generalizing x with
  | nil => rfl
  | cons a as ih =>
    simp only [runHits]
    cases h : C.B a x
    · simp only [Bool.false_eq_true, if_false]; rw [ih, T_miss C a x h]
    · simp only [if_true, applyList, List.foldl_append, List.foldl_cons, List.foldl_nil]
      have := ih (C.T a x); simp only [applyList] at this; rw [this, T_invol]
end Comparison

/-! Row 104 (Jan 1 2027): the signed structure of a real charge algebra on a comparison space is a quadratic refinement q
of the comparison (g_p^2 = (-1)^(q p)). On an actual hit x -> x + v the two versions have equal squares exactly when
the actor is odd. -/
theorem Comparison.receipt_parity {V : Type} (C : Comparison V) (q : V → Bool)
    (hq : ∀ a b, q (C.add a b) = xor (xor (q a) (q b)) (C.B a b)) (x v : V) (hit : C.B v x = true) :
    q (C.add x v) = xor (q x) (!(q v)) := by
  rw [hq, C.B_symm, hit]; cases q x <;> cases q v <;> rfl
theorem Comparison.equal_squares_iff {V : Type} (C : Comparison V) (q : V → Bool)
    (hq : ∀ a b, q (C.add a b) = xor (xor (q a) (q b)) (C.B a b)) (x v : V) (hit : C.B v x = true) :
    q (C.add x v) = q x ↔ q v = true := by
  rw [receipt_parity C q hq x v hit]; cases q x <;> cases q v <;> decide

/-! Row 105: the actual rank-eight fixture (Origin REPORT-57/58 at 2b239121; Blueprint 16 at 5bcfdd53). The chart is the
cube: B_ij = 1 when i xor j is 1, 2 or 4. The refinements are q_c(p) = sum c_i p_i + (cube edges inside p). -/
namespace Rank8
def B (x y : Nat) : Bool :=
  (List.range 8).foldl (fun acc i => (List.range 8).foldl (fun acc' j =>
    xor acc' ((i ^^^ j == 1 || i ^^^ j == 2 || i ^^^ j == 4) && x.testBit i && y.testBit j)) acc) false
def T (a x : Nat) : Nat := if B a x then x ^^^ a else x
def q (c x : Nat) : Bool :=
  (List.range 8).foldl (fun acc i => xor acc (c.testBit i && x.testBit i)) false
  |> fun s => (List.range 8).foldl (fun acc i => (List.range i).foldl (fun acc' j =>
      xor acc' ((i ^^^ j == 1 || i ^^^ j == 2 || i ^^^ j == 4) && x.testBit i && x.testBit j)) acc) s
def residentsE : List Nat := [1, 2, 4, 8, 16, 32, 64, 128]
def residentsU : List Nat := [14, 13, 11, 7, 16, 32, 64, 128]
def uniformStrict (c : Nat) (rs : List Nat) : Bool := match rs with
  | [] => true
  | r :: rest => rest.all (fun s => q c s == q c r)
set_option maxRecDepth 100000 in
/-- the square: 7 -> 39 (by 32), then 64, 32, 64, 32 return to (7, 39); 32 and 64 are mutually silent -/
theorem square : T 32 7 = 39 ∧ T 64 39 = 103 ∧ T 32 103 = 71 ∧ T 64 71 = 7 ∧ B 32 64 = false ∧ B 3 35 = true := by decide
set_option maxRecDepth 100000 in
/-- only the all-even and the all-odd refinement give all residents one square, in E and in U -/
theorem uniform_refinements : (List.range 256).all (fun c =>
    (uniformStrict c residentsE || uniformStrict c residentsU) == (c == 0 || c == 255)) = true := by decide
set_option maxRecDepth 100000 in
/-- countermodel: under every resident-uniform refinement the actual hit (7, 39) does not join two involutions -/
theorem no_uniform_involutive_receipt : [0, 255].all (fun c => !(q c 7 == false && q c 39 == false)) = true := by decide
set_option maxRecDepth 100000 in
/-- the actual cross matrices: the square's independent receipt pairs with R, and PairFold's receipts, are mixed,
while the native actor comparisons are silent -/
theorem mixed_cross : (B 3 39, B 35 39, B 3 103, B 35 103) = (false, true, false, true)
    ∧ (B 3 71, B 35 71, B 3 7, B 35 7) = (true, false, true, false)
    ∧ T 3 1 = 2 ∧ T 12 4 = 8 ∧ (B 1 4, B 1 8, B 2 4, B 2 8) = (true, false, false, true)
    ∧ B 32 64 = false ∧ B 3 12 = false := by decide
end Rank8

/-! Row 106 (Jan 1 2027): the native turn of a positive parent pair, for every comparison structure. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem zero_add_pair (x : V) : C.add C.zero x = x := by rw [C.add_comm, C.add_zero]
/-- the turn by the sum of two positive parents exchanges them -/
theorem pair_turn_swap (p q : V) (h : C.B p q = true) : C.T (C.add p q) p = q ∧ C.T (C.add p q) q = p := by
  constructor
  · unfold T
    rw [C.B_add_left, C.B_self, C.B_symm q p, h]
    simp only [Bool.false_xor, if_true]
    rw [← C.add_assoc, C.add_self, zero_add_pair]
  · unfold T
    rw [C.B_add_left, h, C.B_self]
    simp only [Bool.xor_false, if_true]
    rw [C.add_comm p q, ← C.add_assoc, C.add_self, zero_add_pair]
/-- and fixes every profile that compares equally with both -/
theorem pair_turn_fix (p q r : V) (h : C.B p r = C.B q r) : C.T (C.add p q) r = r := by
  unfold T; rw [C.B_add_left, h]; simp
/-- two contacts whose cross comparisons have even parity commute natively, from every start -/
theorem even_cross_commute (p q r s x : V)
    (hpar : xor (xor (C.B p r) (C.B p s)) (xor (C.B q r) (C.B q s)) = false) :
    C.T (C.add p q) (C.T (C.add r s) x) = C.T (C.add r s) (C.T (C.add p q) x) := by
  apply C.silent_commute
  rw [C.B_add_left, C.B_add_right, C.B_add_right]
  revert hpar; cases C.B p r <;> cases C.B p s <;> cases C.B q r <;> cases C.B q s <;> simp
/-- in particular, disjoint contacts with all four cross comparisons 1 (the cover's coordinate-disjoint witness, whose
literal lifts anticommute by row 99) give the same native state in either order -/
theorem disjoint_contacts_same_state (p q r s x : V) (h1 : C.B p r = true) (h2 : C.B p s = true)
    (h3 : C.B q r = true) (h4 : C.B q s = true) :
    C.T (C.add p q) (C.T (C.add r s) x) = C.T (C.add r s) (C.T (C.add p q) x) :=
  C.even_cross_commute p q r s x (by rw [h1, h2, h3, h4]; rfl)
end Comparison

/-! Row 107 (Jan 2 2027): the induction step of the universality theorem, for every number of marks.
A label is a control Pauli (bits x, z; Y is x = z = 1) and a set A of marks, of size m. It is allowed (fixed by the
antiunitary Theta) when s t = -1, that is: the control is Y exactly when m = 0, 1 mod 4. Two labels with sizes a, b and
overlap i anticommute when x1 z2 + z1 x2 + a b + i is odd; their product has control bits added mod 2 and size
a + b - 2i, and it fits in n marks when the target size plus the overlap is at most n. The step: every allowed label of
size at least 5 is the product of two anticommuting allowed labels of smaller size (`univ_step`); without the symmetry,
every label of size at least 5 is such a product of two nontrivial labels (`univ_step_full`). -/
namespace Universality
def Allowed (x z m : Nat) : Prop := (x = 1 ∧ z = 1 ↔ m % 4 < 2)
def Anti (x1 z1 a x2 z2 b i : Nat) : Prop := (x1 * z2 + z1 * x2 + a * b + i) % 2 = 1
theorem univ_step (x z m n : Nat) (hx : x < 2) (hz : z < 2) (hm : 5 ≤ m) (hmn : m ≤ n) (hn : n % 2 = 0)
    (hA : Allowed x z m) :
    ∃ x1 z1 a x2 z2 b i, x1 < 2 ∧ z1 < 2 ∧ x2 < 2 ∧ z2 < 2 ∧ Allowed x1 z1 a ∧ Allowed x2 z2 b ∧
      a < m ∧ b < m ∧ i ≤ a ∧ i ≤ b ∧ a + b = m + 2 * i ∧ m + i ≤ n ∧
      Anti x1 z1 a x2 z2 b i ∧ (x1 + x2) % 2 = x ∧ (z1 + z2) % 2 = z := by
  unfold Allowed at hA
  have hx' : x = 0 ∨ x = 1 := by omega
  have hz' : z = 0 ∨ z = 1 := by omega
  have hr : m % 4 = 0 ∨ m % 4 = 1 ∨ m % 4 = 2 ∨ m % 4 = 3 := by omega
  rcases hx' with rfl | rfl <;> rcases hz' with rfl | rfl <;> rcases hr with h | h | h | h
  all_goals first
    | (exfalso; omega)
    | exact ⟨0, 0, m - 1, 1, 1, 1, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨1, 1, m - 1, 1, 1, 1, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨1, 1, m - 2, 1, 0, 2, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨1, 1, m - 2, 0, 1, 2, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨0, 1, m - 2, 1, 0, 2, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨0, 1, m - 1, 1, 1, 1, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨1, 0, m - 1, 1, 1, 1, 0, by unfold Allowed Anti; omega⟩
    | exact ⟨0, 0, m - 1, 0, 0, 3, 1, by unfold Allowed Anti; omega⟩
theorem univ_step_full (x z m n : Nat) (hx : x < 2) (hz : z < 2) (hm : 5 ≤ m) (hmn : m ≤ n) (hn : n % 2 = 0) :
    ∃ x1 z1 a x2 z2 b i, x1 < 2 ∧ z1 < 2 ∧ x2 < 2 ∧ z2 < 2 ∧ 0 < a ∧ 0 < b ∧
      a < m ∧ b < m ∧ i ≤ a ∧ i ≤ b ∧ a + b = m + 2 * i ∧ m + i ≤ n ∧
      Anti x1 z1 a x2 z2 b i ∧ (x1 + x2) % 2 = x ∧ (z1 + z2) % 2 = z := by
  have hx' : x = 0 ∨ x = 1 := by omega
  have hz' : z = 0 ∨ z = 1 := by omega
  have hr : m % 2 = 0 ∨ m % 2 = 1 := by omega
  rcases hx' with rfl | rfl <;> rcases hz' with rfl | rfl <;> rcases hr with h | h
  all_goals first
    | exact ⟨0, 0, m - 1, 0, 0, 1, 0, by unfold Anti; omega⟩
    | exact ⟨1, 0, m - 1, 0, 0, 1, 0, by unfold Anti; omega⟩
    | exact ⟨0, 1, m - 1, 0, 0, 1, 0, by unfold Anti; omega⟩
    | exact ⟨1, 1, m - 1, 0, 0, 1, 0, by unfold Anti; omega⟩
    | exact ⟨0, 1, m - 1, 1, 1, 1, 0, by unfold Anti; omega⟩
    | exact ⟨1, 0, m - 1, 1, 1, 1, 0, by unfold Anti; omega⟩
    | exact ⟨1, 0, m - 1, 0, 1, 1, 0, by unfold Anti; omega⟩
    | exact ⟨0, 0, m - 1, 0, 0, 3, 1, by unfold Anti; omega⟩
end Universality

end ObeliskChain

#print axioms ObeliskChain.recovery_iff_constant_on_fibres
#print axioms ObeliskChain.repair_criterion
#print axioms ObeliskChain.covers_iff_no_free_fibre
#print axioms ObeliskChain.witness_square
#print axioms ObeliskChain.no_square_on_two
#print axioms ObeliskChain.same_futures_step
#print axioms ObeliskChain.common_field
#print axioms ObeliskChain.only_the_diagonals
#print axioms ObeliskChain.quarter_turn_unique
#print axioms ObeliskChain.Comparison.T_invol
#print axioms ObeliskChain.Comparison.crossing
#print axioms ObeliskChain.Comparison.witness_flip
#print axioms ObeliskChain.Comparison.silent_commute
#print axioms ObeliskChain.release_theorem
#print axioms ObeliskChain.release_alphabet
#print axioms ObeliskChain.repair_alphabet
#print axioms ObeliskChain.Comparison.T_preserves_B
#print axioms ObeliskChain.symmetry_is_recovery
#print axioms ObeliskChain.perp_perp_iff_covers
#print axioms ObeliskChain.Comparison.resid_silent
#print axioms ObeliskChain.Comparison.four_name_identity
#print axioms ObeliskChain.Comparison.four_name_theorem
#print axioms ObeliskChain.Comparison.symplectic_basis
#print axioms ObeliskChain.Comparison.sumPairs_unique
#print axioms ObeliskChain.Comparison.even_rank
#print axioms ObeliskChain.Comparison.common_partner
#print axioms ObeliskChain.Comparison.transport_dichotomy
#print axioms ObeliskChain.profile_separating
#print axioms ObeliskChain.profile_even_rank
#print axioms ObeliskChain.single_pairing
#print axioms ObeliskChain.profile_span
#print axioms ObeliskChain.four_name_raw
#print axioms ObeliskChain.transport_dichotomy_raw
#print axioms ObeliskChain.margin_fredholm
#print axioms ObeliskChain.coupled_margin
#print axioms ObeliskChain.conflicting_changes
#print axioms ObeliskChain.cotransitivity
#print axioms ObeliskChain.nodup_length_le
#print axioms ObeliskChain.capacity_lists
#print axioms ObeliskChain.capacity_lower_bound
#print axioms ObeliskChain.regroup
#print axioms ObeliskChain.repeated_erasure
#print axioms ObeliskChain.cap_mono_menu
#print axioms ObeliskChain.noninjective_misses
#print axioms ObeliskChain.no_finite_machine_forever
#print axioms ObeliskChain.horNum_lt
#print axioms ObeliskChain.horNum_inj
#print axioms ObeliskChain.extend_injection
#print axioms ObeliskChain.cap_step_mono
#print axioms ObeliskChain.count_fail_iff
#print axioms ObeliskChain.count_needed
#print axioms ObeliskChain.sigma_bound
#print axioms ObeliskChain.sigma_inj
#print axioms ObeliskChain.capacity_attained
#print axioms ObeliskChain.capacity_exact
#print axioms ObeliskChain.repeated_erasure_exact
#print axioms ObeliskChain.transport_difference
#print axioms ObeliskChain.junction_reduction
#print axioms ObeliskChain.dstep
#print axioms ObeliskChain.walk_shift
#print axioms ObeliskChain.lap_shift
#print axioms ObeliskChain.lap_core
#print axioms ObeliskChain.blk_swap
#print axioms ObeliskChain.junction_collision
#print axioms ObeliskChain.out_block
#print axioms ObeliskChain.same_block
#print axioms ObeliskChain.pos_core
#print axioms ObeliskChain.junction_seen
#print axioms ObeliskChain.junction_exact
#print axioms ObeliskChain.junction_no_cut
#print axioms ObeliskChain.junction_position
#print axioms ObeliskChain.junction_classes
#print axioms ObeliskChain.walk_to_path
#print axioms ObeliskChain.two_paths
#print axioms ObeliskChain.cyc_rot_first
#print axioms ObeliskChain.cyc_first_edge
#print axioms ObeliskChain.merge_core
#print axioms ObeliskChain.oncyc_trans
#print axioms ObeliskChain.brel_trans
#print axioms ObeliskChain.gblk_path
#print axioms ObeliskChain.path_in_class
#print axioms ObeliskChain.gb_ent_keep
#print axioms ObeliskChain.gb_cyc
#print axioms ObeliskChain.junction_exact_graph
#print axioms ObeliskChain.block_entrance
#print axioms ObeliskChain.path_through_entrance
#print axioms ObeliskChain.anc_exists
#print axioms ObeliskChain.link_same_root
#print axioms ObeliskChain.anc_const
#print axioms ObeliskChain.junction_groups
#print axioms ObeliskChain.token_count
#print axioms ObeliskChain.seen_count
#print axioms ObeliskChain.nonroot_count
#print axioms ObeliskChain.free_count
#print axioms ObeliskChain.allAssign_cover
#print axioms ObeliskChain.junction_count
#print axioms ObeliskChain.walk_to_path_sub
#print axioms ObeliskChain.cyc_edges_at
#print axioms ObeliskChain.cut_of_two_blocks
#print axioms ObeliskChain.two_blocks_of_cut
#print axioms ObeliskChain.cut_iff
#print axioms ObeliskChain.rS_cut
#print axioms ObeliskChain.bdeg_two
#print axioms ObeliskChain.two_blocks_at
#print axioms ObeliskChain.block_leaves
#print axioms ObeliskChain.block_cut_or_all
#print axioms ObeliskChain.minimum_placement
#print axioms ObeliskChain.matching_ends
#print axioms ObeliskChain.matching_le
#print axioms ObeliskChain.placement_lower
#print axioms ObeliskChain.placement_upper
#print axioms ObeliskChain.placement_minimum
#print axioms ObeliskChain.ref_spec
#print axioms ObeliskChain.filter_ne_len
#print axioms ObeliskChain.junction_fibre
#print axioms ObeliskChain.junction_fibre_states
#print axioms ObeliskChain.jequiv_append
#print axioms ObeliskChain.jequiv_step
#print axioms ObeliskChain.records_commute
#print axioms ObeliskChain.simultaneous_descent
#print axioms ObeliskChain.ds_append
#print axioms ObeliskChain.rS_ind
#print axioms ObeliskChain.rS_submodular
#print axioms ObeliskChain.crep_spec
#print axioms ObeliskChain.crep_eq
#print axioms ObeliskChain.solvable_count
#print axioms ObeliskChain.inspan_iff
#print axioms ObeliskChain.pow2_eq
#print axioms ObeliskChain.sols_translate
#print axioms ObeliskChain.margin_dimension
#print axioms ObeliskChain.xs_split3
#print axioms ObeliskChain.sSum_split
#print axioms ObeliskChain.uSum_split
#print axioms ObeliskChain.three_block_decouple
#print axioms ObeliskChain.three_block
#print axioms ObeliskChain.rS_incl_excl
#print axioms ObeliskChain.jequiv_shift
#print axioms ObeliskChain.jequiv_xbit
#print axioms ObeliskChain.descent_count
#print axioms ObeliskChain.joinrec_shift
#print axioms ObeliskChain.descent_count_any
#print axioms ObeliskChain.pmatching_ends
#print axioms ObeliskChain.cover_lower
#print axioms ObeliskChain.cover_upper
#print axioms ObeliskChain.installed_minimum
#print axioms ObeliskChain.alt_prod
#print axioms ObeliskChain.incl_excl_bool
#print axioms ObeliskChain.rS_family
#print axioms ObeliskChain.xs_reindex
#print axioms ObeliskChain.sB_self
#print axioms ObeliskChain.sB_symm
#print axioms ObeliskChain.two_L
#print axioms ObeliskChain.triple_witness
#print axioms ObeliskChain.witness_upper
#print axioms ObeliskChain.perp_half
#print axioms ObeliskChain.perp_size
#print axioms ObeliskChain.witness_lower
#print axioms ObeliskChain.one_bit_witness
#print axioms ObeliskChain.tri_code
#print axioms ObeliskChain.cell_code
#print axioms ObeliskChain.rt_period
#print axioms ObeliskChain.code_value
#print axioms ObeliskChain.horner_diff
#print axioms ObeliskChain.A_mod4
#print axioms ObeliskChain.identifies_of_cover
#print axioms ObeliskChain.spike_seq
#print axioms ObeliskChain.spike_cell
#print axioms ObeliskChain.cover_of_identifies
#print axioms ObeliskChain.single_orbit
#print axioms ObeliskChain.spike_orbit_criterion
#print axioms ObeliskChain.spike_orbit
#print axioms ObeliskChain.missed_count
#print axioms ObeliskChain.thirty_three
#print axioms ObeliskChain.fifteen_fail
#print axioms ObeliskChain.xs_pair_zero
#print axioms ObeliskChain.subst_aff
#print axioms ObeliskChain.cube_collision
#print axioms ObeliskChain.cube_even_zero
#print axioms ObeliskChain.cube_even
#print axioms ObeliskChain.odd_cube_bound
#print axioms ObeliskChain.build_retarget
#print axioms ObeliskChain.build_then
#print axioms ObeliskChain.build_join
#print axioms ObeliskChain.panel_one
#print axioms ObeliskChain.panel_threshold
#print axioms ObeliskChain.sinc_odd
#print axioms ObeliskChain.sinc_lower
#print axioms ObeliskChain.build_sinc
#print axioms ObeliskChain.sinc_upper
#print axioms ObeliskChain.sinc_curve
#print axioms ObeliskChain.and_curve
#print axioms ObeliskChain.decomp
#print axioms ObeliskChain.swap_wire_fix
#print axioms ObeliskChain.swap_wire_move
#print axioms ObeliskChain.wire_forms
#print axioms ObeliskChain.dot_form_ok
#print axioms ObeliskChain.and_collapses
#print axioms ObeliskChain.fusion_forced
#print axioms ObeliskChain.fusion_xor_works
#print axioms ObeliskChain.bnm_absorb
#print axioms ObeliskChain.bnm_step
#print axioms ObeliskChain.bnm_mid
#print axioms ObeliskChain.count_weight
#print axioms ObeliskChain.count_rename
#print axioms ObeliskChain.envelope_bound
#print axioms ObeliskChain.envelope_bound0
#print axioms ObeliskChain.swmul_assoc
#print axioms ObeliskChain.swmul_one
#print axioms ObeliskChain.swmul_inv
#print axioms ObeliskChain.swdual_dual
#print axioms ObeliskChain.survives_flip
#print axioms ObeliskChain.wires_of_q
#print axioms ObeliskChain.cancel_mul_mod
#print axioms ObeliskChain.rho_pos
#print axioms ObeliskChain.wires_iff_cell
#print axioms ObeliskChain.rt_pos
#print axioms ObeliskChain.wire_single_orbit
#print axioms ObeliskChain.Comparison.compose_gates
#print axioms ObeliskChain.Comparison.gates_commute_iff
#print axioms ObeliskChain.Comparison.witness_exists
#print axioms ObeliskChain.Comparison.witnesses_separate
#print axioms ObeliskChain.Comparison.partner_characterization
#print axioms ObeliskChain.shared_sign
#print axioms ObeliskChain.two_cliques
#print axioms ObeliskChain.ideal_difference_convex
#print axioms ObeliskChain.convex_is_difference
#print axioms ObeliskChain.reversible_quotient_iff
#print axioms ObeliskChain.sufficient_record_refines_future
#print axioms ObeliskChain.run_prefix
#print axioms ObeliskChain.conservation
#print axioms ObeliskChain.lex_least_is_0_3
#print axioms ObeliskChain.arrival_least_is_1_2
#print axioms ObeliskChain.fold_inv
#print axioms ObeliskChain.cf_complete
#print axioms ObeliskChain.derive_without_one
#print axioms ObeliskChain.derive_with_one
#print axioms ObeliskChain.cycle_parity
#print axioms ObeliskChain.transfer_theorem
#print axioms ObeliskChain.walk_cast_sum
#print axioms ObeliskChain.cycle_parity_general
#print axioms ObeliskChain.parity_freedom
#print axioms ObeliskChain.parity_forced
#print axioms ObeliskChain.hd_triangle
#print axioms ObeliskChain.hd_midpoint
#print axioms ObeliskChain.common_observation_iff
#print axioms ObeliskChain.anchor_move_threshold
#print axioms ObeliskChain.Comparison.T_linear
#print axioms ObeliskChain.determinable_closed
#print axioms ObeliskChain.joint_outcomes_coarsest
#print axioms ObeliskChain.Bd_well_defined
#print axioms ObeliskChain.Bd_symm
#print axioms ObeliskChain.Bd_alternating
#print axioms ObeliskChain.Bd_nondegenerate
#print axioms ObeliskChain.four_profiles
#print axioms ObeliskChain.complete_graph_constant
#print axioms ObeliskChain.Comparison.fibres_are_radical_cosets
#print axioms ObeliskChain.Comparison.span_plus_radical_recovers
#print axioms ObeliskChain.cls_strict
#print axioms ObeliskChain.bounded_futures
#print axioms ObeliskChain.bounded_futures_words
#print axioms ObeliskChain.fredholm_exclusive
#print axioms ObeliskChain.fredholm
#print axioms ObeliskChain.transfer_witness
#print axioms ObeliskChain.cancel_complete
#print axioms ObeliskChain.cancel_pair
#print axioms ObeliskChain.inspan_of_combination
#print axioms ObeliskChain.complete_graph_odd
#print axioms ObeliskChain.complete_graph_even
#print axioms ObeliskChain.Comparison.prescribe
#print axioms ObeliskChain.Comparison.perp_perp
#print axioms ObeliskChain.Comparison.turn_forced
#print axioms ObeliskChain.Comparison.turn_exists
#print axioms ObeliskChain.Comparison.turn_needs_nondeg
#print axioms ObeliskChain.Comparison.prod_turn
#print axioms ObeliskChain.Comparison.prod_jacobi
#print axioms ObeliskChain.Comparison.prescribe3
#print axioms ObeliskChain.Comparison.span2
#print axioms ObeliskChain.Comparison.vec_trans
#print axioms ObeliskChain.Comparison.fix_move
#print axioms ObeliskChain.Comparison.pair_trans
#print axioms ObeliskChain.Comparison.form_pair
#print axioms ObeliskChain.Comparison.pair_invariant
#print axioms ObeliskChain.Comparison.seven_bits
#print axioms ObeliskChain.Comparison.edges
#print axioms ObeliskChain.Comparison.B_L
#print axioms ObeliskChain.Comparison.transfer
#print axioms ObeliskChain.Comparison.jacobi_dichotomy
#print axioms ObeliskChain.Comparison.production_forced
#print axioms ObeliskChain.Comparison.silence_survives
#print axioms ObeliskChain.Comparison.sum_survives_but_fails
#print axioms ObeliskChain.ProdCo.two_triples
#print axioms ObeliskChain.Comparison.turns_determine
#print axioms ObeliskChain.Comparison.braid_forced
#print axioms ObeliskChain.Comparison.braid_works
#print axioms ObeliskChain.Comparison.perp_perp_span
#print axioms ObeliskChain.Comparison.commutation_covers_iff
#print axioms ObeliskChain.ChangeForced.table_core
#print axioms ObeliskChain.ChangeForced.change_forced
#print axioms ObeliskChain.ChangeForced.and_not_affine
#print axioms ObeliskChain.BilinearForced.bilinear_forced
#print axioms ObeliskChain.BilinearForced.compositional_needed
#print axioms ObeliskChain.Comparison.rule7_turns
#print axioms ObeliskChain.Comparison.coeff_unique
#print axioms ObeliskChain.Comparison.rule7_inj
#print axioms ObeliskChain.Comparison.rule7_productive
#print axioms ObeliskChain.Comparison.rule7_complete
#print axioms ObeliskChain.Count7.count
#print axioms ObeliskChain.FreeCompare.free_affine
#print axioms ObeliskChain.FreeCompare.free_wire_forms
#print axioms ObeliskChain.FreeCompare.dotFm_ok
#print axioms ObeliskChain.FreeCompare.names_needed
#print axioms ObeliskChain.FreeCompare.free_compositional
#print axioms ObeliskChain.FusionTie.tie_lets_and_survive
#print axioms ObeliskChain.Interaction.inter_symm
#print axioms ObeliskChain.Interaction.inter_self
#print axioms ObeliskChain.Interaction.inter_empty
#print axioms ObeliskChain.Interaction.inter_additive
#print axioms ObeliskChain.Interaction.one_change_is_the_table
#print axioms ObeliskChain.Interaction.free_is_silent
#print axioms ObeliskChain.Interaction.table_realized
#print axioms ObeliskChain.Prices.table_core
#print axioms ObeliskChain.Prices.rev2_affine
#print axioms ObeliskChain.Prices.rev2_no_change
#print axioms ObeliskChain.Prices.extra_bit_suffices
#print axioms ObeliskChain.Prices.other_free
#print axioms ObeliskChain.Types.rename_invariant_iff_pattern
#print axioms ObeliskChain.Types.pattern_is_invariant
#print axioms ObeliskChain.Types.self_cancel_exponent_two
#print axioms ObeliskChain.Types.bit_fusion_is_xor
#print axioms ObeliskChain.PriceCheck.turn_in_place
#print axioms ObeliskChain.PriceCheck.braid_in_place
#print axioms ObeliskChain.PriceCheck2.produce_not_in_place
#print axioms ObeliskChain.PriceCheck2.produce_not_affine
#print axioms ObeliskChain.ProducePrice.pigeon
#print axioms ObeliskChain.ProducePrice.pts_zero
#print axioms ObeliskChain.ProducePrice.no_register
#print axioms ObeliskChain.ProducePrice.produce_needs_register
#print axioms ObeliskChain.Comparison.produce_one_register
#print axioms ObeliskChain.Inevitability.rg_big
#print axioms ObeliskChain.Inevitability.split
#print axioms ObeliskChain.Inevitability.exists_rg
#print axioms ObeliskChain.Inevitability.unique_rg
#print axioms ObeliskChain.Inevitability.one_per_class
#print axioms ObeliskChain.Inevitability.mem_allL
#print axioms ObeliskChain.Inevitability.allL_nodup
#print axioms ObeliskChain.Inevitability.count_step
#print axioms ObeliskChain.Inevitability.count_all
#print axioms ObeliskChain.Inevitability.count_rg1
#print axioms ObeliskChain.Inevitability.count_classes
#print axioms ObeliskChain.Inevitability.ten_inputs
#print axioms ObeliskChain.Inevitability.shorter_eq
#print axioms ObeliskChain.SignedComm.commute
#print axioms ObeliskChain.SignedComm.comm_is_interaction
#print axioms ObeliskChain.SignedComm.f9_product
#print axioms ObeliskChain.RankCount.cnt_translate
#print axioms ObeliskChain.RankCount.cnt_or
#print axioms ObeliskChain.RankCount.rank_count
#print axioms ObeliskChain.RankCount.index_formula
#print axioms ObeliskChain.Comparison.flip_minus_id
#print axioms ObeliskChain.Comparison.flip_rank_one
#print axioms ObeliskChain.Comparison.two_flips_value
#print axioms ObeliskChain.Comparison.two_flips_rank_two
#print axioms ObeliskChain.Comparison.witnesses_generate
#print axioms ObeliskChain.Release.legal_const
#print axioms ObeliskChain.Release.message_exists_iff
#print axioms ObeliskChain.Release.alphabet_iff
#print axioms ObeliskChain.ResetLifetime.halving
#print axioms ObeliskChain.ResetLifetime.lifetime
#print axioms ObeliskChain.ResetLifetime.U0_maps
#print axioms ObeliskChain.ResetLifetime.U0_inj
#print axioms ObeliskChain.ResetLifetime.U0_survives
#print axioms ObeliskChain.ResetLifetime.U0_sharp
#print axioms ObeliskChain.Directional.V0_survives
#print axioms ObeliskChain.Directional.V0_maps
#print axioms ObeliskChain.Directional.V0_inj
#print axioms ObeliskChain.Directional.U0_survives_pow
#print axioms ObeliskChain.Directional.multiples
#print axioms ObeliskChain.Directional.V0_count
#print axioms ObeliskChain.Directional.U0_count
#print axioms ObeliskChain.Directional.both_count
#print axioms ObeliskChain.Directional.U0_beyond
#print axioms ObeliskChain.Comparison.braid_square
#print axioms ObeliskChain.Comparison.detect_fails
#print axioms ObeliskChain.Comparison.detect_works
#print axioms ObeliskChain.OneBit.sp_nondeg
#print axioms ObeliskChain.OneBit.space_nondeg
#print axioms ObeliskChain.OneBit.perp_count
#print axioms ObeliskChain.OneBit.span_count
#print axioms ObeliskChain.OneBit.lower_bound
#print axioms ObeliskChain.OneBit.xmarks_silent
#print axioms ObeliskChain.OneBit.xmarks_lag
#print axioms ObeliskChain.OneBit.one_bit_witness
#print axioms ObeliskChain.Ladder.fits
#print axioms ObeliskChain.Ladder.repeats
#print axioms ObeliskChain.Ladder.reach
#print axioms ObeliskChain.Ladder.separate
#print axioms ObeliskChain.Ladder.futures_differ
#print axioms ObeliskChain.Ladder.no_merge
#print axioms ObeliskChain.SmallRules.no_merge_of
#print axioms ObeliskChain.SmallRules.no_merge_refuted
#print axioms ObeliskChain.SmallRules.facts4
#print axioms ObeliskChain.SmallRules.facts5
#print axioms ObeliskChain.SmallRules.no_merge_small
#print axioms ObeliskChain.SwitchSAT.tri_ok
#print axioms ObeliskChain.SwitchSAT.clause_ok
#print axioms ObeliskChain.SwitchSAT.edge_counts
#print axioms ObeliskChain.SwitchSAT.clause_forced
#print axioms ObeliskChain.SwitchSAT.forced_sat
#print axioms ObeliskChain.SwitchSAT.local_ok
#print axioms ObeliskChain.SwitchSAT.construct
#print axioms ObeliskChain.SwitchSAT.switch_true
#print axioms ObeliskChain.SwitchSAT.switch_false
#print axioms ObeliskChain.SwitchSAT.forced_false_iff
#print axioms ObeliskChain.Realize.test_ok
#print axioms ObeliskChain.Realize.chainB_iff
#print axioms ObeliskChain.Realize.chain_forced
#print axioms ObeliskChain.Realize.chain_colour
#print axioms ObeliskChain.Realize.tsearch_ok
#print axioms ObeliskChain.Realize.test_forced
#print axioms ObeliskChain.Realize.block_forced
#print axioms ObeliskChain.Realize.block_colour
#print axioms ObeliskChain.Realize.realize
#print axioms ObeliskChain.Realize.only_invariant
#print axioms ObeliskChain.HallDef.inj_cnt
#print axioms ObeliskChain.HallDef.hall_base
#print axioms ObeliskChain.HallDef.hall_keep
#print axioms ObeliskChain.HallDef.hall
#print axioms ObeliskChain.HallDef.hall_def
#print axioms ObeliskChain.HallDef.deficit_upper
#print axioms ObeliskChain.HallDef.deficit_attained
#print axioms ObeliskChain.HallDef.deficit_exists
#print axioms ObeliskChain.HallDef.neighborhood_deficit
#print axioms ObeliskChain.RecordBits.oneBit
#print axioms ObeliskChain.RecordBits.relative_iff
#print axioms ObeliskChain.RecordBits.pattern_occurs
#print axioms ObeliskChain.RecordBits.relation_ref
#print axioms ObeliskChain.Comparison.Restore.restore_turn
#print axioms ObeliskChain.Gauge.hol_gauge
#print axioms ObeliskChain.Gauge.wilson_invariant
#print axioms ObeliskChain.Gauge.open_not_invariant
#print axioms ObeliskChain.TurnGraph.turn_comm
#print axioms ObeliskChain.Comparison.Descent.descends_iff
#print axioms ObeliskChain.Discriminator.discriminator
#print axioms ObeliskChain.Discriminator.commutator_scalar
#print axioms ObeliskChain.Discriminator.parity_blind
#print axioms ObeliskChain.Comparison.pair_parity
#print axioms ObeliskChain.AllPositive.turn_is_transposition4
#print axioms ObeliskChain.AllPositive.turn_is_transposition6
#print axioms ObeliskChain.AllPositive.disjoint_silent
#print axioms ObeliskChain.Graded.commutator
#print axioms ObeliskChain.Graded.assoc
#print axioms ObeliskChain.Graded.phase_record
#print axioms ObeliskChain.Comparison.effective_return
#print axioms ObeliskChain.Comparison.receipt_parity
#print axioms ObeliskChain.Comparison.equal_squares_iff
#print axioms ObeliskChain.Rank8.square
#print axioms ObeliskChain.Rank8.uniform_refinements
#print axioms ObeliskChain.Rank8.no_uniform_involutive_receipt
#print axioms ObeliskChain.Rank8.mixed_cross
#print axioms ObeliskChain.Comparison.pair_turn_swap
#print axioms ObeliskChain.Comparison.pair_turn_fix
#print axioms ObeliskChain.Comparison.even_cross_commute
#print axioms ObeliskChain.Comparison.disjoint_contacts_same_state
#print axioms ObeliskChain.Universality.univ_step
#print axioms ObeliskChain.Universality.univ_step_full
