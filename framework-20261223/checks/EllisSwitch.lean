import Mathlib
/-! # The law comes and goes by itself. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 27, 2026.
V = the profiles, with fusion as addition. B = the comparison. J e = the charge that line e brings. Q v = the place v.
A layer = everything in one silent list acts, each by its own turn (F18). -/
open Finset
namespace Switch
set_option linter.unusedSectionVars false
variable {E P I K V : Type*} [Fintype E] [Fintype P] [Fintype I] [Fintype K] [AddCommGroup V] [Module (ZMod 2) V]
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
/-- a table of 0 and 1 applied to a list of profiles -/
def act (M : Matrix I K (ZMod 2)) (f : K → V) : I → V := fun i => ∑ k, M i k • f k
omit [Fintype I] in
theorem act_add (M : Matrix I K (ZMod 2)) (f g : K → V) : act M (f + g) = act M f + act M g := by
  funext i; simp only [act, Pi.add_apply, smul_add, sum_add_distrib]
omit [Fintype I] in
theorem add_act (M N : Matrix I K (ZMod 2)) (f : K → V) : act (M + N) f = act M f + act N f := by
  funext i; simp only [act, Matrix.add_apply, add_smul, sum_add_distrib, Pi.add_apply]
omit [Fintype I] in
theorem act_act {L : Type*} [Fintype L] (M : Matrix I K (ZMod 2)) (N : Matrix K L (ZMod 2)) (f : L → V) : act M (act N f) = act (M * N) f := by
  funext i; simp only [act, Matrix.mul_apply, smul_sum, sum_smul, mul_smul]; rw [sum_comm]
omit [Fintype I] in
theorem zero_act (f : K → V) : act (0 : Matrix I K (ZMod 2)) f = 0 := by funext i; simp [act]
variable (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def layer (a : I → V) (w : V) : V := w + ∑ i, B (a i) w • a i
/-- **1. No order is needed inside a layer:** one turn after another, in any order, gives the layer -/
theorem any_order (a : I → V) (silent : ∀ i j, B (a i) (a j) = 0) (l : List I) (w : V) :
    l.foldl (fun w i => w + B (a i) w • a i) w = w + (l.map fun i => B (a i) w • a i).sum := by
  induction l generalizing w with
  | nil => simp
  | cons i t ih =>
    rw [List.foldl_cons, ih]
    have : ∀ k, B (a k) (w + B (a i) w • a i) = B (a k) w := fun k => by simp [silent]
    simp only [this, List.map_cons, List.sum_cons, add_assoc]
/-- **2. A layer is one shared turn: it changes no comparison.** -/
theorem layer_keeps (sym : ∀ u v, B u v = B v u) (a : I → V) (silent : ∀ i j, B (a i) (a j) = 0) (x y : V) :
    B (layer B a x) (layer B a y) = B x y := by
  have h : ∀ i, B (a i) (layer B a y) = B (a i) y := fun i => by simp [layer, silent]
  have e : B (layer B a x) (layer B a y) = B x (layer B a y) + ∑ i, B (a i) x * B (a i) y := by
    conv_lhs => rw [layer]
    simp only [map_add, map_sum, map_smul, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, h]
  have f : B x (layer B a y) = B x y + ∑ i, B (a i) x * B (a i) y := by
    simp only [layer, map_add, map_sum, map_smul, smul_eq_mul]
    congr 1; exact sum_congr rfl fun i _ => by rw [sym x, mul_comm]
  rw [e, f, add_assoc, two, add_zero]
theorem layer_self (a : I → V) (silent : ∀ i j, B (a i) (a j) = 0) (i : I) : layer B a (a i) = a i := by simp [layer, silent]
/-- a net at one moment: the lines' charges are silent to each other, so are the places, and D says which line is at which place -/
structure Net (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) : Prop where
  jj : ∀ e f, B (J e) (J f) = 0
  qq : ∀ v w, B (Q v) (Q w) = 0
  jq : ∀ v e, B (J e) (Q v) = D v e
variable {B} {D : Matrix P E (ZMod 2)} {J : E → V} {Q : P → V}
/-- the lines act on the places -/
def onPlaces (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) : P → V := Q + act D J
/-- the places act on the lines -/
def onLines (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) : E → V := J + act D.transpose Q
omit [Fintype P] in
theorem onPlaces_is_layer (n : Net B D J Q) (v : P) : onPlaces D J Q v = layer B J (Q v) := by
  simp only [onPlaces, layer, act, Pi.add_apply, n.jq]
omit [Fintype E] in
theorem onLines_is_layer (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) (e : E) : onLines D J Q e = layer B Q (J e) := by
  simp only [onLines, layer, act, Pi.add_apply, Matrix.transpose_apply]
  congr 1; exact sum_congr rfl fun v _ => by rw [sym, n.jq]
/-- **3. After each layer it is the same net again** -/
theorem net_onPlaces (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) : Net B D J (onPlaces D J Q) where
  jj := n.jj
  qq v w := by rw [onPlaces_is_layer n, onPlaces_is_layer n, layer_keeps B sym J n.jj, n.qq]
  jq v e := by rw [onPlaces_is_layer n]; conv_lhs => rw [← layer_self B J n.jj e]
               rw [layer_keeps B sym J n.jj, n.jq]
theorem net_onLines (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) : Net B D (onLines D J Q) Q where
  jj e f := by rw [onLines_is_layer sym n, onLines_is_layer sym n, layer_keeps B sym Q n.qq, n.jj]
  qq := n.qq
  jq v e := by rw [onLines_is_layer sym n]; conv_lhs => rw [← layer_self B Q n.qq v]
               rw [layer_keeps B sym Q n.qq, n.jq]
/-! ## The cycle: lines, places, lines, places, ... -/
def Q1 (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) := onPlaces D J Q
def J2 (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) := onLines D J (Q1 D J Q)
def Q3 (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) := onPlaces D (J2 D J Q) (Q1 D J Q)
def J4 (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) := onLines D (J2 D J Q) (Q3 D J Q)
/-- A v u = the number of lines that v and u share, by twos -/
abbrev A (D : Matrix P E (ZMod 2)) : Matrix P P (ZMod 2) := D * D.transpose
/-- **4. What three layers do, on every net** -/
theorem three_layers : Q3 D J Q = Q + act (A D) (Q1 D J Q) := by
  simp only [Q3, onPlaces, J2, onLines, act_add, act_act]
  rw [show Q1 D J Q = Q + act D J from rfl]
  have h := two (act D J)
  calc Q + act D J + (act D J + act (A D) (Q + act D J)) = Q + (act D J + act D J) + act (A D) (Q + act D J) := by abel
    _ = _ := by rw [h, add_zero]
/-- the places are x on their lines; the third meaning is y = x + j -/
theorem law_in_the_third_meaning (X : E → V) (hQ : Q = act D X) : Q3 D J Q = Q + act (A D * D) (X + J) := by
  rw [three_layers, Q1, onPlaces]
  conv_lhs => rw [show Q + act D J = act D (X + J) by rw [act_add, hQ]]
  rw [act_act]
/-- **5. What each place gains is made of loops exactly when A A = 0.** A set of lines is made of loops when it meets every place an even number of times. -/
theorem closes_iff : (∀ v u, ∑ e, (A D * D) v e * D u e = 0) ↔ A D * A D = 0 := by
  have : ∀ v u, ∑ e, (A D * D) v e * D u e = (A D * A D) v u := fun v u => by
    rw [show A D * A D = (A D * D) * D.transpose by rw [Matrix.mul_assoc (A D)], Matrix.mul_apply]; rfl
  constructor
  · intro h; ext v u; rw [← this, h]; rfl
  · intro h v u; rw [this, h]; rfl
/-- M v u = 1 when v and u are neighbours. With an odd number of lines at each place, A = 1 + M, and the test is M M = 1:
each two places have an even number of neighbours in common. -/
theorem neighbours [DecidableEq P] (M : Matrix P P (ZMod 2)) (h : A D = 1 + M) : A D * A D = 0 ↔ M * M = 1 := by
  have t : ∀ N : Matrix P P (ZMod 2), N + N = 0 := fun N => by ext i j; exact CharTwo.add_self_eq_zero _
  have e : A D * A D = 1 + M * M := by
    rw [h, Matrix.add_mul, Matrix.one_mul, Matrix.mul_add, Matrix.mul_one]
    calc 1 + M + (M + M * M) = 1 + (M + M) + M * M := by abel
      _ = _ := by rw [t, add_zero]
  rw [e]
  constructor
  · intro k; have := congrArg (· + M * M) k; simp only [add_assoc, t, add_zero, zero_add] at this; exact this.symm
  · intro k; rw [k, t]
/-- **6. The next four layers take every place back.** -/
theorem and_back (h : A D * A D = 0) : Q3 D (J4 D J Q) (Q3 D J Q) = Q := by
  have a3 : act (A D) (Q3 D J Q) = act (A D) Q := by rw [three_layers, act_add, act_act, h, zero_act, add_zero]
  have a1 : act (A D) (act D (J2 D J Q)) = act (A D) (act D J) := by
    rw [J2, onLines, act_add, act_act D, act_add, act_act (A D) (A D), h, zero_act, add_zero]
  have q5 : act (A D) (Q1 D (J4 D J Q) (Q3 D J Q)) = act (A D) (Q1 D J Q) := by
    have : act D (J4 D J Q) = act D (J2 D J Q) + act (A D) (Q3 D J Q) := by rw [J4, onLines, act_add, act_act D]
    rw [Q1, onPlaces, act_add, this, act_add, a3, a1, act_act (A D) (A D), h, zero_act, add_zero, Q1, onPlaces, act_add]
  rw [three_layers, q5, three_layers, add_assoc, two, add_zero]
/-- the net after four layers is a net with the same table, so the cycle goes on -/
theorem still_a_net (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) : Net B D (J4 D J Q) (Q3 D J Q) :=
  net_onLines sym (net_onPlaces sym (net_onLines sym (net_onPlaces sym n)))
/-- **7. What is made of loops and silent to the start is silent to the whole cycle** -/
theorem loops_stay (a : I → V) (l : V) (h : ∀ i, B (a i) l = 0) : layer B a l = l := by simp [layer, h]
/-- **7b. Before and after are silent to each other exactly where the gain is made of loops.** So the two can be kept together, and their sum is the gain. -/
theorem before_and_after (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) (v w : P) : B (Q w) (Q3 D J Q v) = (A D * A D) v w := by
  have h2 : ∀ u, B (Q w) (Q1 D J Q u) = A D u w := fun u => by
    simp only [Q1, onPlaces, act, Pi.add_apply, map_add, n.qq, map_sum, map_smul, smul_eq_mul, zero_add, Matrix.mul_apply, Matrix.transpose_apply]
    exact sum_congr rfl fun f _ => by rw [sym, n.jq]
  rw [three_layers]
  simp only [Pi.add_apply, act, map_add, n.qq, zero_add, map_sum, map_smul, smul_eq_mul, h2, Matrix.mul_apply (M := A D) (N := A D)]
/-! ## All at the same moment -/
def Jt (D : Matrix P E (ZMod 2)) (J : E → V) (Q : P → V) := onLines D J Q
theorem together_table (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) (v : P) (e : E) : B (Jt D J Q e) (Q1 D J Q v) = (D + A D * D) v e := by
  have h1 : B (J e) (Q1 D J Q v) = D v e := (net_onPlaces sym n).jq v e
  have h2 : ∀ u, B (Q u) (Q1 D J Q v) = A D v u := fun u => by
    simp only [Q1, onPlaces, act, Pi.add_apply, map_add, n.qq, map_sum, map_smul, smul_eq_mul, zero_add, Matrix.mul_apply, Matrix.transpose_apply]
    exact sum_congr rfl fun f _ => by rw [sym, n.jq]
  simp only [Jt, onLines, act, Pi.add_apply, map_add, LinearMap.add_apply, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, h1, h2, Matrix.add_apply, Matrix.transpose_apply]
  rw [Matrix.mul_apply (M := A D)]; congr 1; exact sum_congr rfl fun u _ => mul_comm _ _
/-- **8. If all act at the same moment, two steps give the same places as three layers do.** -/
theorem together (h : A D * A D = 0) : Q1 D J Q + act (D + A D * D) (Jt D J Q) = Q3 D J Q := by
  have e1 : act (D + A D * D) (Jt D J Q) = act D J + act (A D) Q + act (A D) (act D J) := by
    rw [Jt, onLines, act_add, act_act, Matrix.add_mul, Matrix.mul_assoc (A D), h, add_zero, add_act, ← act_act]; abel
  rw [e1, three_layers, Q1, onPlaces, act_add]
  have := two (act D J)
  calc Q + act D J + (act D J + act (A D) Q + act (A D) (act D J)) = Q + (act D J + act D J) + (act (A D) Q + act (A D) (act D J)) := by abel
    _ = _ := by rw [this, add_zero]
/-! ## One charged turn for each place -/
def S (D : Matrix P E (ZMod 2)) (J : E → V) : P → V := act D J
/-- **9. The turn for v is made by one firing:** the place, and the same place after the lines have acted, are other, and leave S v -/
theorem turn_is_made (n : Net B D J Q) (sym : ∀ u v, B u v = B v u) (v : P) (odd : ∑ e, D v e = 1) :
    B (Q v) (Q1 D J Q v) = 1 ∧ Q v + Q1 D J Q v = S D J v := by
  constructor
  · simp only [Q1, onPlaces, act, Pi.add_apply, map_add, n.qq, map_sum, map_smul, smul_eq_mul, zero_add]
    rw [← odd]; exact sum_congr rfl fun e _ => by
      rw [sym, n.jq]; have : ∀ a : ZMod 2, a * a = a := by decide
      exact this _
  · simp only [Q1, onPlaces, S, Pi.add_apply]; rw [← add_assoc, two, zero_add]
/-- **10. One round of them takes every bare place to the place with its loops, in the meaning j.** -/
theorem one_charged_round (n : Net B D J Q) (v : P) : layer B (S D J) (Q v) = Q v + act (A D * D) J v := by
  have h : ∀ u, B (S D J u) (Q v) = A D v u := fun u => by
    simp only [S, act, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, n.jq, Matrix.mul_apply, Matrix.transpose_apply]
    exact sum_congr rfl fun e _ => mul_comm _ _
  rw [← act_act]; simp only [layer, h]; rfl
/-! ## If a firing adds a new item instead (decision 2) -/
inductive Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (S : Set V) : V → Prop
  | start {w} : w ∈ S → Made B S w
  | fire {u v} : Made B S u → Made B S v → B u v = 1 → Made B S (u + v)
theorem layer_is_made (S : Set V) (a : I → V) (silent : ∀ i j, B (a i) (a j) = 0) (ha : ∀ i, Made B S (a i)) (w : V) (hw : Made B S w) :
    Made B S (layer B a w) := by
  have key : ∀ (l : List I) (w : V), Made B S w → Made B S (l.foldl (fun w i => w + B (a i) w • a i) w) := by
    intro l
    induction l with
    | nil => intro w hw; exact hw
    | cons i t ih =>
      intro w hw
      rw [List.foldl_cons]
      apply ih
      have c : ∀ z : ZMod 2, z = 0 ∨ z = 1 := by decide
      rcases c (B (a i) w) with h | h
      · rw [h, zero_smul, add_zero]; exact hw
      · rw [h, one_smul, add_comm]; exact Made.fire (ha i) hw h
  have := key univ.toList w hw
  rwa [any_order B a silent, sum_to_list] at this
/-- **11. Firing makes the law from the lines' charges and the places alone.** Each turn of the cycle is one firing, or nothing. -/
theorem law_is_made (sym : ∀ u v, B u v = B v u) (n : Net B D J Q) (v : P) : Made B (Set.range J ∪ Set.range Q) (Q3 D J Q v) := by
  have mj : ∀ e, Made B (Set.range J ∪ Set.range Q) (J e) := fun e => Made.start (Or.inl ⟨e, rfl⟩)
  have mq : ∀ v, Made B (Set.range J ∪ Set.range Q) (Q v) := fun v => Made.start (Or.inr ⟨v, rfl⟩)
  have n1 := net_onPlaces sym n
  have n2 := net_onLines sym n1
  have m1 : ∀ v, Made B (Set.range J ∪ Set.range Q) (Q1 D J Q v) := fun v => by
    rw [Q1, onPlaces_is_layer n]; exact layer_is_made _ _ n.jj mj _ (mq v)
  have m2 : ∀ e, Made B (Set.range J ∪ Set.range Q) (J2 D J Q e) := fun e => by
    rw [show J2 D J Q e = layer B (Q1 D J Q) (J e) from onLines_is_layer sym n1 e]; exact layer_is_made _ _ n1.qq m1 _ (mj e)
  rw [show Q3 D J Q v = layer B (J2 D J Q) (Q1 D J Q v) from onPlaces_is_layer n2 v]; exact layer_is_made _ _ n2.jj m2 _ (m1 v)
end Switch
#print axioms Switch.any_order
#print axioms Switch.layer_keeps
#print axioms Switch.law_in_the_third_meaning
#print axioms Switch.closes_iff
#print axioms Switch.neighbours
#print axioms Switch.and_back
#print axioms Switch.still_a_net
#print axioms Switch.before_and_after
#print axioms Switch.together_table
#print axioms Switch.together
#print axioms Switch.turn_is_made
#print axioms Switch.one_charged_round
#print axioms Switch.law_is_made
