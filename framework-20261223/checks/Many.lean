/-
Many.lean -- why do two make, and not one alone, or three or four at once? Lean 4.15.0 core only. No imports. No `sorry`.
D a b: a is other to b. Nothing is other to itself, what a is to b, b is to a. Two others u and v make m u v, by the sum. Suppose more could make something at once. Asked of it is only round 39's demand: a silent maker changes nothing, so if one maker is silent to w, c is to w what the others are together, as if the silent one were not there.
1. `one_alone`      one maker alone makes nothing, or itself again.
2. `three_rule`     three at once: if some two of the three are other, c is other to w just when an odd number of the three is. So nothing need be put in for a w that all three are other to.
   `three_nothing_new`  and to its own three makers c is never new: it is nothing, or one of the three again, or what two of them make.
3. `one_pair`       from one x and one y, any number at once makes nothing, or x, y or [x, y] again.
4. `four_new`       four at once CAN make something new to its makers, that is not made by twos: x - y and z - t, two pairs silent to each other. `four_all`: also when all four are other to each other.
   `by_twos`        what is made by twos has a mark: number of items in it, and number of other pairs among those, together odd. What four at once make there has not. (Step 61 of the chain has this: two others keep the charge, two silent ones do not.)
So "two" is not forced by "new". It is forced by "silence makes nothing": what any number make at once is things made by twos, all silent to each other, laid side by side (`Audit41.side_by_side`). For any number of makers odd and even follow as in 2 (`Audit41.any_number_rule`).
-/
namespace Many
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-! ## 1. One -/
/-- c is made of u alone: who is silent to u, is silent to c; and c answers all others alike -/
theorem one_alone {u c : U} (quiet : ∀ w, D u w = false → D c w = false) (last : ∀ w w', D u w = true → D u w' = true → D c w = D c w') : (∀ w, D c w = false) ∨ ∀ w, D c w = D u w := by
  rcases Classical.em (∃ w, D u w = true ∧ D c w = true) with ⟨w, a, b⟩ | n
  · refine .inr fun k => ?_
    cases h : D u k with
    | false => exact quiet k h
    | true => rw [last k w h a]; exact b
  · refine .inl fun k => ?_
    cases h : D u k with
    | false => exact quiet k h
    | true => cases e : D c k with | false => rfl | true => exact (n ⟨k, h, e⟩).elim
/-! ## 2. Three -/
/-- c is made of u, v and t at once, and a silent maker changes nothing -/
structure Three (D : U → U → Bool) (u v t c : U) : Prop where
  u_silent : ∀ w, D u w = false → D c w = xor (D v w) (D t w)
  v_silent : ∀ w, D v w = false → D c w = xor (D u w) (D t w)
  t_silent : ∀ w, D t w = false → D c w = xor (D u w) (D v w)
structure World (D : U → U → Bool) (m : U → U → U) : Prop where
  self : ∀ a, D a a = false
  two : ∀ a b, D a b = D b a
  sum : ∀ u v, D u v = true → ∀ w, D (m u v) w = xor (D u w) (D v w)
theorem all_three (h : World D m) {u v t c w : U} (k : Three D u v t c) (uv : D u v = true) (uw : D u w = true) (vw : D v w = true) (tw : D t w = true) : D c w = true := by
  -- ask c of what w and u make, from both sides
  have wu : D w u = true := (h.two _ _).trans uw
  have p := h.sum w u wu
  have pv : D v (m w u) = false := by rw [h.two, p, h.two w v, vw, uv]; rfl
  have pu : D u (m w u) = true := by rw [h.two, p, wu, h.self]; rfl
  have pt : D t (m w u) = !D t u := by rw [h.two, p, h.two w t, tw, h.two u t, Bool.true_xor]
  have a := k.v_silent (m w u) pv
  have b := k.u_silent u (h.self u)
  rw [h.two, p, h.two w c, h.two u c, b, pu, pt, h.two v u, uv] at a
  revert a; cases D c w <;> cases D t u <;> decide
theorem turned {u v t c : U} (k : Three D u v t c) : Three D v u t c := ⟨k.v_silent, k.u_silent, fun w a => by rw [k.t_silent w a, Bool.xor_comm]⟩
theorem turned' {u v t c : U} (k : Three D u v t c) : Three D u t v c := ⟨fun w a => by rw [k.u_silent w a, Bool.xor_comm], k.t_silent, k.v_silent⟩
/-- **Three at once: the odd ones.** -/
theorem three_rule (h : World D m) {u v t c : U} (k : Three D u v t c) (some_two : D u v = true ∨ D u t = true ∨ D v t = true) (w : U) : D c w = xor (D u w) (xor (D v w) (D t w)) := by
  cases a : D u w with
  | false => rw [k.u_silent w a, Bool.false_xor]
  | true => cases b : D v w with
    | false => rw [k.v_silent w b, a, Bool.false_xor]
    | true => cases d : D t w with
      | false => rw [k.t_silent w d, a, b]; rfl
      | true =>
        have : D c w = true := by
          rcases some_two with e | e | e
          · exact all_three h k e a b d
          · exact all_three h (turned' k) e a d b
          · exact all_three h (turned' (turned k)) e b d a
        rw [this]; rfl
/-- a and b are the same to u, v and t -/
def Alike (D : U → U → Bool) (u v t a b : U) : Prop := D a u = D b u ∧ D a v = D b v ∧ D a t = D b t
/-- **To its own makers, what three make at once is never new.** -/
theorem three_nothing_new (h : World D m) {u v t c : U} (k : Three D u v t c) : (D c u = false ∧ D c v = false ∧ D c t = false) ∨ (Alike D u v t c u ∨ Alike D u v t c v ∨ Alike D u v t c t) ∨
    (D u v = true ∧ Alike D u v t c (m u v)) ∨ (D u t = true ∧ Alike D u v t c (m u t)) ∨ (D v t = true ∧ Alike D u v t c (m v t)) := by
  have cu := k.u_silent u (h.self u); have cv := k.v_silent v (h.self v); have ct := k.t_silent t (h.self t)
  have su := h.self u; have sv := h.self v; have st := h.self t
  rw [h.two v u, h.two t u] at cu; rw [h.two t v] at cv
  unfold Alike
  cases a : D u v <;> cases b : D u t <;> cases d : D v t <;> rw [a, b] at cu <;> rw [a, d] at cv <;> rw [b, d] at ct
  · exact .inl ⟨cu, cv, ct⟩
  · refine .inr (.inr (.inr (.inr ⟨rfl, ?_⟩))); simp only [h.sum v t d, cu, cv, ct, h.two v u, h.two t u, h.two t v, a, b, d, sv, st]; decide
  · refine .inr (.inr (.inr (.inl ⟨rfl, ?_⟩))); simp only [h.sum u t b, cu, cv, ct, h.two t u, h.two t v, a, b, d, su, st]; decide
  · refine .inr (.inl (.inr (.inr ?_))); simp only [cu, cv, ct, h.two t u, h.two t v, b, d, st]; decide
  · refine .inr (.inr (.inl ⟨rfl, ?_⟩)); simp only [h.sum u v a, cu, cv, ct, h.two v u, a, b, d, su, sv]; decide
  · refine .inr (.inl (.inr (.inl ?_))); simp only [cu, cv, ct, h.two v u, a, d, sv]; decide
  · refine .inr (.inl (.inl ?_)); simp only [cu, cv, ct, a, b, su]; decide
  · exact .inl ⟨cu, cv, ct⟩
/-! ## 3. One pair -/
/-- what the things of a list make at once, to w: the odd ones -/
def at_once (D : U → U → Bool) (l : List U) (w : U) : Bool := l.foldr (fun u r => xor (D u w) r) false
theorem one_pair (h : World D m) {x y : U} (xy : D x y = true) (l : List U) (from_two : ∀ a, a ∈ l → (∀ w, D a w = D x w) ∨ (∀ w, D a w = D y w) ∨ ∀ w, D a w = D (m x y) w) :
    (∀ w, at_once D l w = false) ∨ (∀ w, at_once D l w = D x w) ∨ (∀ w, at_once D l w = D y w) ∨ ∀ w, at_once D l w = D (m x y) w := by
  have s := h.sum x y xy
  induction l with
  | nil => exact .inl fun _ => rfl
  | cons a l ih =>
    have e : ∀ w, at_once D (a :: l) w = xor (D a w) (at_once D l w) := fun _ => rfl
    rcases from_two a (List.mem_cons_self _ _) with p | p | p <;> rcases ih (fun b k => from_two b (List.mem_cons_of_mem _ k)) with q | q | q | q
    · exact .inr (.inl fun w => by rw [e, p, q, Bool.xor_false])
    · exact .inl fun w => by rw [e, p, q, Bool.xor_self]
    · exact .inr (.inr (.inr fun w => by rw [e, p, q, s]))
    · exact .inr (.inr (.inl fun w => by rw [e, p, q, s]; cases D x w <;> cases D y w <;> rfl))
    · exact .inr (.inr (.inl fun w => by rw [e, p, q, Bool.xor_false]))
    · exact .inr (.inr (.inr fun w => by rw [e, p, q, s, Bool.xor_comm]))
    · exact .inl fun w => by rw [e, p, q, Bool.xor_self]
    · exact .inr (.inl fun w => by rw [e, p, q, s]; cases D x w <;> cases D y w <;> rfl)
    · exact .inr (.inr (.inr fun w => by rw [e, p, q, Bool.xor_false]))
    · exact .inr (.inr (.inl fun w => by rw [e, p, q, s]; cases D x w <;> cases D y w <;> rfl))
    · exact .inr (.inl fun w => by rw [e, p, q, s]; cases D x w <;> cases D y w <;> rfl)
    · exact .inl fun w => by rw [e, p, q, Bool.xor_self]
/-! ## 4. Four -/
/-- a meaning over four items: a number below 16, item i is bit i. n says which items are other. -/
def has (a : Fin 16) (i : Fin 4) : Bool := a.1.testBit i.1
def items : List (Fin 4) := [0, 1, 2, 3]
def B (n : Fin 4 → Fin 4 → Bool) (a b : Fin 16) : Bool := items.foldl (fun s i => items.foldl (fun s j => xor s (has a i && has b j && n i j)) s) false
def plus (a b : Fin 16) : Fin 16 := ⟨(a.1 ^^^ b.1) % 16, Nat.mod_lt _ (by decide)⟩
def item (i : Fin 4) : Fin 16 := ⟨2 ^ i.1 % 16, Nat.mod_lt _ (by decide)⟩
/-- the mark: items in it and other pairs among those, together odd -/
def mark (n : Fin 4 → Fin 4 → Bool) (a : Fin 16) : Bool := items.foldl (fun s i => items.foldl (fun s j => xor s (has a i && has a j && (i == j || (i.1 < j.1 && n i j)))) s) false
inductive ByTwos (n : Fin 4 → Fin 4 → Bool) : Fin 16 → Prop
  | start (i : Fin 4) : ByTwos n (item i)
  | made {a b : Fin 16} : ByTwos n a → ByTwos n b → B n a b = true → ByTwos n (plus a b)
/-- 0 - 1 and 2 - 3 -/
def pairs (i j : Fin 4) : Bool := match i, j with | 0, 1 | 1, 0 | 2, 3 | 3, 2 => true | _, _ => false
/-- each to the three others -/
def all (i j : Fin 4) : Bool := i != j
theorem by_twos : (∀ a, ByTwos pairs a → mark pairs a = true) ∧ ∀ a, ByTwos all a → mark all a = true := by
  constructor
  · intro a h; induction h with
    | start i => revert i; decide
    | made _ _ e p q => revert e p q; exact (by decide +kernel : ∀ a b : Fin 16, B pairs a b = true → mark pairs a = true → mark pairs b = true → mark pairs (plus a b) = true) _ _
  · intro a h; induction h with
    | start i => revert i; decide
    | made _ _ e p q => revert e p q; exact (by decide +kernel : ∀ a b : Fin 16, B all a b = true → mark all a = true → mark all b = true → mark all (plus a b) = true) _ _
/-- **Two pairs, silent to each other, at once.** What the four make (15: all four in it) is other to each of them, so it is not nothing. Nothing that is made by twos is the same to the four. And it has not the mark. -/
theorem four_new : (∀ i, B pairs 15 (item i) = true) ∧ (∀ a, ByTwos pairs a → ¬ ∀ i, B pairs a (item i) = B pairs 15 (item i)) ∧ mark pairs 15 = false :=
  ⟨by decide, fun a h => (by decide +kernel : ∀ a : Fin 16, mark pairs a = true → ¬ ∀ i, B pairs a (item i) = B pairs 15 (item i)) a (by_twos.1 a h), by decide⟩
theorem four_all : (∀ i, B all 15 (item i) = true) ∧ (∀ a, ByTwos all a → ¬ ∀ i, B all a (item i) = B all 15 (item i)) ∧ mark all 15 = false :=
  ⟨by decide, fun a h => (by decide +kernel : ∀ a : Fin 16, mark all a = true → ¬ ∀ i, B all a (item i) = B all 15 (item i)) a (by_twos.2 a h), by decide⟩
#print axioms one_alone
#print axioms three_rule
#print axioms three_nothing_new
#print axioms one_pair
#print axioms by_twos
#print axioms four_new
#print axioms four_all
end Many
