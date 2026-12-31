/-
WhatComesOut.lean -- does the list of step 208 give the register's own rules? Lean 4.15.0 core only. No `sorry`. Imports NoneToSpare.
Agent-written, Dec 31, 2026 (Maldacena session). Step 212. The list: something is other to something; what two others make goes by the two alone, without names or number; it is new to both (`NoneToSpare.WeakWorld`, four ways allowed).
`yes a b`: a is other to b. `Frame`: what comes out of the list, as yes and no.
1. `frame`       the list gives F2 (nothing is other to itself; the same both ways) and F4 (what u and v make is other to w when exactly one of them is).
2. From these, for every world:
   `one_meaning`, `order_free`   whatever u and v make, and in whichever order, answers everyone alike.       `undone`   [[u, v], v] answers as u (F13).
   `three_replies`   u, v and [u, v] are the replies 01, 10, 11 (F5).       `built`   F7 and F8: two built things compare by the sum over all pairs of what went into them.
   `turn`: w becomes [u, w] if u is other to w, else it stays (F18).  `turn_is`, `turn_keeps` (it changes no comparison), `turn_twice`, `turn_own`.       `crossing`, `braid`   F19.
3. What can not come out, in any world: `no_constant` (nothing is other to everything: D5's constant 1) and `no_product` (nothing is other to just what both u and v are other to: D5's and F9's paid step), `no_product_silent` (the same for two that are silent to each other). `no_either`: nor "one or both". `only_locally`: a yes on the two makers alone is there, F5's "both".
All alike means: the same answers from everyone. Two things with the same answers may still be made in different ways.
-/
import NoneToSpare
namespace WhatComesOut
open OwnWays NoneToSpare
variable {U A : Type}
/-- a is other to b -/
noncomputable def yes (o : A) (D : U → U → A) (a b : U) : Bool := @decide (D a b ≠ o) (Classical.propDecidable _)
structure Frame (E : U → U → Bool) : Prop where
  self : ∀ a, E a a = false
  sym : ∀ a b, E a b = E b a
  makes : ∀ u v, E u v = true → ∃ c, ∀ w, E c w = xor (E u w) (E v w)
/-- **The list gives F2 and F4.** -/
theorem frame {o : A} {D : U → U → A} {p q r d : A} (h3 : Three o p q r) (d0 : d ≠ o) (dp : d ≠ p) (dq : d ≠ q) (dr : d ≠ r) (W : WeakWorld o D) : Frame (yes o D) := by
  have W' := (makers_are_enough h3).1 W
  obtain ⟨a, b, k⟩ := own_ways h3 W'
  have yt : ∀ {a b}, D a b ≠ o → yes o D a b = true := fun h => @decide_eq_true _ (Classical.propDecidable _) h
  have yf : ∀ {a b}, D a b = o → yes o D a b = false := fun h => @decide_eq_false _ (Classical.propDecidable _) (not_not_intro h)
  refine ⟨fun x => yf (a x), fun x y => ?_, fun u v uv => ?_⟩
  · rcases Classical.em (D x y = o) with e | e
    · rw [yf e, yf ((b y x).trans e)]
    · rw [yt e, yt (fun h => e ((b x y).trans h))]
  · have uv' : D u v ≠ o := fun h => by rw [yf h] at uv; cases uv
    obtain ⟨c, t, s, m⟩ := W' u v uv'
    refine ⟨c, fun w => ?_⟩
    obtain ⟨k1, k2, k3, _⟩ := k u v c t s uv' m w
    rcases Classical.em (D u w = o) with x | x <;> rcases Classical.em (D v w = o) with y | y
    · rw [yf x, yf y, yf ((k1 y).trans x)]; rfl
    · rw [yf x, yt y, yt (fun h => y ((k2 x).symm.trans h))]; rfl
    · rw [yt x, yf y, yt (fun h => x ((k1 y).symm.trans h))]; rfl
    · rw [yt x, yt y, yf (k3 (four h3 d0 dp dq dr W' x y))]; rfl
variable {E : U → U → Bool}
/-- the same answers from everyone -/
def Alike (E : U → U → Bool) (a b : U) : Prop := ∀ w, E a w = E b w
/-- c is what u and v make -/
def Sum (E : U → U → Bool) (u v c : U) : Prop := ∀ w, E c w = xor (E u w) (E v w)
theorem one_meaning {u v c c' : U} (h : Sum E u v c) (h' : Sum E u v c') : Alike E c c' := fun w => (h w).trans (h' w).symm
theorem order_free {u v c c' : U} (h : Sum E u v c) (h' : Sum E v u c') : Alike E c c' := fun w => by rw [h w, h' w]; cases E u w <;> cases E v w <;> rfl
theorem undone {u v c d : U} (h : Sum E u v c) (h' : Sum E c v d) : Alike E d u := fun w => by rw [h' w, h w]; cases E u w <;> cases E v w <;> rfl
theorem three_replies (F : Frame E) {u v c : U} (uv : E u v = true) (h : Sum E u v c) :
    (E u u = false ∧ E u v = true) ∧ (E v u = true ∧ E v v = false) ∧ (E c u = true ∧ E c v = true) := by
  have vu := (F.sym v u).trans uv
  exact ⟨⟨F.self u, uv⟩, ⟨vu, F.self v⟩, by rw [h u, F.self u, vu]; rfl, by rw [h v, F.self v, uv]; rfl⟩
/-! ## F7 and F8 -/
/-- how a thing was built -/
inductive Way (U : Type) | item (i : U) | pair (s t : Way U)
open Way
/-- c was built in the way s -/
inductive Built (E : U → U → Bool) : Way U → U → Prop
  | item (i : U) : Built E (item i) i
  | pair {s t : Way U} {u v c : U} : Built E s u → Built E t v → Sum E u v c → Built E (pair s t) c
/-- the sum over what went into it, by twos -/
def over (f : U → Bool) : Way U → Bool | item i => f i | pair s t => xor (over f s) (over f t)
theorem over_xor (f g : U → Bool) (s : Way U) : over (fun i => xor (f i) (g i)) s = xor (over f s) (over g s) := by
  induction s with
  | item => rfl
  | pair s t is it => show xor _ _ = _; rw [is, it]; show _ = xor (xor _ _) (xor _ _); cases over f s <;> cases over f t <;> cases over g s <;> cases over g t <;> rfl
/-- **F8.** Two built things compare by the sum, by twos, over all pairs of what went into them. -/
theorem built (F : Frame E) {s t : Way U} {c d : U} (hc : Built E s c) (hd : Built E t d) : E c d = over (fun i => over (fun j => E i j) t) s := by
  have one : ∀ {t d}, Built E t d → ∀ i, E i d = over (fun j => E i j) t := fun h => by
    induction h with
    | item => intro i; rfl
    | pair _ _ m iu iv => intro i; rw [F.sym i, m i, F.sym _ i, F.sym _ i, iu i, iv i]; rfl
  induction hc with
  | item i => exact one hd i
  | pair _ _ m iu iv => rw [m d, iu, iv]; rfl
/-! ## F18 and F19 -/
/-- the turn by u: w becomes what u and w make, if they are other; else it stays -/
noncomputable def turn (F : Frame E) (u w : U) : U := if h : E u w = true then Classical.choose (F.makes u w h) else w
theorem turn_is (F : Frame E) (u w x : U) : E (turn F u w) x = xor (E w x) (E u w && E u x) := by
  unfold turn
  by_cases h : E u w = true
  · rw [dif_pos h, Classical.choose_spec (F.makes u w h) x, h]; cases E u x <;> cases E w x <;> rfl
  · rw [dif_neg h, Bool.eq_false_iff.2 h]; cases E w x <;> rfl
/-- **It changes no comparison.** -/
theorem turn_keeps (F : Frame E) (u w x : U) : E (turn F u w) (turn F u x) = E w x := by
  rw [turn_is F u w, F.sym w, turn_is F u x, F.sym u (turn F u x), turn_is F u x, F.self u, F.sym x u, F.sym x w]
  cases E u w <;> cases E u x <;> cases E w x <;> rfl
theorem turn_twice (F : Frame E) (u w : U) : Alike E (turn F u (turn F u w)) w := fun x => by
  rw [turn_is F u (turn F u w), turn_is F u w, F.sym u (turn F u w), turn_is F u w, F.self u, F.sym w u]
  cases E u w <;> cases E u x <;> cases E w x <;> rfl
theorem turn_own (F : Frame E) (u : U) : turn F u u = u := by unfold turn; rw [dif_neg (by rw [F.self u]; decide)]
/-- **F19, the crossing.** To turn by v and then by u is to turn by u and then by what v has become. -/
theorem crossing (F : Frame E) (u v w : U) : Alike E (turn F u (turn F v w)) (turn F (turn F u v) (turn F u w)) := fun x => by
  rw [turn_is F (turn F u v), turn_keeps F, turn_is F u w, turn_is F u v, turn_is F u (turn F v w), turn_is F v w, F.sym u (turn F v w), turn_is F v w, F.sym w u, F.sym v u]
  cases E u w <;> cases E u x <;> cases E w x <;> cases E v w <;> cases E v x <;> cases E u v <;> rfl
/-- F19's braid: if u and v are other, u, v, u turns as v, u, v -/
theorem braid (F : Frame E) {u v : U} (uv : E u v = true) (w : U) : Alike E (turn F u (turn F v (turn F u w))) (turn F v (turn F u (turn F v w))) := fun x => by
  have vu := (F.sym v u).trans uv
  have a : ∀ y, E u (turn F v y) = xor (E u y) (E v y) := fun y => by rw [F.sym u, turn_is F, vu, F.sym y u]; cases E u y <;> cases E v y <;> rfl
  have b : ∀ y, E v (turn F u y) = xor (E v y) (E u y) := fun y => by rw [F.sym v, turn_is F, uv, F.sym y v]; cases E u y <;> cases E v y <;> rfl
  have a' : ∀ y, E u (turn F u y) = E u y := fun y => by rw [F.sym u, turn_is F, F.self u, F.sym y u]; cases E u y <;> rfl
  have b' : ∀ y, E v (turn F v y) = E v y := fun y => by rw [F.sym v, turn_is F, F.self v, F.sym y v]; cases E v y <;> rfl
  rw [turn_is F u, turn_is F v, turn_is F u, a, b, a', turn_is F v, turn_is F u, turn_is F v, b, a, b']
  cases E u w <;> cases E u x <;> cases E w x <;> cases E v w <;> cases E v x <;> rfl
/-! ## What can not come out -/
theorem no_constant (F : Frame E) : ¬ ∃ d, ∀ w, E d w = true := fun ⟨d, h⟩ => by have := h d; rw [F.self d] at this; cases this
/-- **The paid step is never made.** Let u and v be other. Nothing is other to just what both of them are other to. For it would be silent to u and to v, and other to what they make. -/
theorem no_product (F : Frame E) {u v : U} (uv : E u v = true) : ¬ ∃ d, ∀ w, E d w = (E u w && E v w) := fun ⟨d, h⟩ => by
  obtain ⟨c, m⟩ := F.makes u v uv
  obtain ⟨_, _, cu, cv⟩ := three_replies F uv m
  have a := h c; rw [F.sym u c, F.sym v c, cu, cv, F.sym d c, m d, F.sym u d, F.sym v d, h u, h v, F.self u, F.self v] at a
  cases k : E u v <;> rw [k] at a <;> cases a
/-- **Nor for two that are silent to each other,** if something is other to both of them, and something to only one. (Else "both" is nothing, or it is u itself.) -/
theorem no_product_silent (F : Frame E) {u v w a : U} (uv : E u v = false) (uw : E u w = true) (vw : E v w = true) (ua : E u a ≠ E v a) : ¬ ∃ d, ∀ x, E d x = (E u x && E v x) := fun ⟨d, h⟩ => by
  -- the case that a is other to the first of the two only
  have key : ∀ u v a, E u v = false → E u w = true → E v w = true → E u a = true → E v a = false → (∀ x, E d x = (E u x && E v x)) → False := by
    intro u v a uv uw vw ua va h
    have dw : E d w = true := by rw [h w, uw, vw]; rfl
    -- some b is other to u and to w, and silent to v
    have ⟨b, ub, vb, bw⟩ : ∃ b, E u b = true ∧ E v b = false ∧ E b w = true := by
      cases k : E a w with
      | true => exact ⟨a, ua, va, k⟩
      | false =>
        obtain ⟨b, m⟩ := F.makes u a ua
        exact ⟨b, by rw [F.sym u b, m u, F.self u, F.sym a u, ua]; rfl, by rw [F.sym v b, m v, uv, F.sym a v, va]; rfl, by rw [m w, uw, k]; rfl⟩
    obtain ⟨c, m⟩ := F.makes b w bw
    have e := h c
    rw [F.sym d c, m d, F.sym b d, F.sym w d, h b, dw, ub, vb, F.sym u c, m u, F.sym b u, F.sym w u, ub, uw] at e
    cases e
  cases p : E u a <;> cases q : E v a
  · exact ua (p.trans q.symm)
  · exact key v u a ((F.sym v u).trans uv) vw uw q p fun x => by rw [h x]; cases E u x <;> cases E v x <;> rfl
  · exact key u v a uv uw vw p q h
  · exact ua (p.trans q.symm)
/-- the constant only on the two makers: what u and v make is other to both, and not to itself (F5's "both", F9) -/
theorem only_locally (F : Frame E) {u v c : U} (uv : E u v = true) (h : Sum E u v c) : E c u = true ∧ E c v = true ∧ E c c = false :=
  ⟨(three_replies F uv h).2.2.1, (three_replies F uv h).2.2.2, F.self c⟩
theorem no_either (F : Frame E) {u v : U} (uv : E u v = true) : ¬ ∃ d, ∀ w, E d w = (E u w || E v w) := fun ⟨d, h⟩ => by
  have du : E d u = true := by rw [h u, F.self u, F.sym v u, uv]; rfl
  have a := h d; rw [F.self d, F.sym u d, du] at a; cases a
#print axioms frame
#print axioms built
#print axioms turn_keeps
#print axioms turn_twice
#print axioms crossing
#print axioms braid
#print axioms no_constant
#print axioms no_product
#print axioms no_product_silent
#print axioms only_locally
end WhatComesOut
