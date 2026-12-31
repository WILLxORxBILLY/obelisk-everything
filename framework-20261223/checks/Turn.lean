/-
Turn.lean -- where does the rule for made things come from? Lean 4.15.0 core only. No imports. No `sorry`.
Step 184 asks for a table: what [u, v] is to w is fixed by what u is to w and what v is to w, the same way everywhere. It calls that "the demand with the most in it". Here no table is asked. Asked is, for any two that are other to each other,
a thing m u v that they make, and
  self, sym   F2.
  keeps       the turn changes no comparison. The turn by u sends w to [u, w] if the two are other, and leaves w if they are silent (F18). If all is turned by one thing, who is other to whom stays.
  fair        no maker is preferred: [u, v] and [v, u] are other to the same things.
1. `three_places`   Then three of the four places of the table follow. If w is silent to both makers it is silent to what they make; if just one is other to w, so is what they make. And [u, v] is other to both its makers: it is new to them.
2. The fourth place, w other to both, is left open, and only for a w that is not [u, v] itself. Call it the last question. If it has one answer everywhere (`Uniform`):
   `if_no`          answer no: the rule is the sum, everywhere.
   `if_yes`         answer yes: two things that are silent to each other and both other to some third are the same to all. So in each part that hangs together "other" says no more than "not the same" (`Audit36.if_yes_linked`).
   `one_fact`       so one fact settles it: some two that are linked through a third are silent, and not the same. Then the rule is the sum.
3. `nine`           a world with the answer yes: nine things, each other to the eight others.
   `mixed`          without "one answer everywhere" there are worlds with both answers: here one of eighteen things.
4. `one_pair`       from one x and one y the last question never comes up, if a turn done twice is no turn (F18: T a T a = I): every thing made is the same to all as x, y or [x, y], and the rule is the sum.
The register gets `keeps` from the sum (F18). Here it is the demand. With `fair` it is weaker than the sum, by just the last question (`Audit36.sum_iff`). `fair` and `sym` are needed (`Audit36.nothing_happens`, `Audit36.one_way_beside`).
-/
namespace Turn
variable {U : Type}
/-- the turn by u -/
def T (D : U → U → Bool) (m : U → U → U) (u w : U) : U := if D u w = true then m u w else w
structure World (D : U → U → Bool) (m : U → U → U) : Prop where
  self : ∀ a, D a a = false
  sym : ∀ a b, D a b = D b a
  keeps : ∀ u v w, D (T D m u v) (T D m u w) = D v w
  fair : ∀ u v, D u v = true → ∀ w, D (m u v) w = D (m v u) w
theorem turn_other {D : U → U → Bool} {m : U → U → U} {u w : U} (h : D u w = true) : T D m u w = m u w := if_pos h
theorem turn_silent {D : U → U → Bool} {m : U → U → U} {u w : U} (h : D u w = false) : T D m u w = w := if_neg (by rw [h]; decide)
/-- no comparison tells a from b -/
def Same (D : U → U → Bool) (a b : U) : Prop := ∀ k, D a k = D b k
section
variable {D : U → U → Bool} {m : U → U → U} (w : World D m)
include w
/-- the turn by v, seen by a thing that is silent to v -/
theorem by_silent {u v k : U} (uv : D u v = true) (vk : D v k = false) : D (m u v) k = D u k := by
  have h := w.keeps v u k
  rw [turn_other ((w.sym v u).trans uv), turn_silent vk] at h
  rw [w.fair u v uv k]; exact h
/-- **Three of the four places follow from the turn,** and what is made is new to both its makers. -/
theorem three_places {u v : U} (uv : D u v = true) : (∀ k, D u k = false → D v k = false → D (m u v) k = false) ∧ (∀ k, D u k = true → D v k = false → D (m u v) k = true) ∧ (∀ k, D u k = false → D v k = true → D (m u v) k = true) ∧
    D (m u v) u = true ∧ D (m u v) v = true := by
  have vu := (w.sym v u).trans uv
  have third : ∀ k, D u k = false → D v k = true → D (m u v) k = true := fun k hu hv => by rw [w.fair u v uv k, by_silent w vu hu]; exact hv
  exact ⟨fun k hu hv => (by_silent w uv hv).trans hu, fun k hu hv => (by_silent w uv hv).trans hu, third, third u (w.self u) vu, (by_silent w uv (w.self v)).trans uv⟩
/-! ## The last question -/
/-- it has one answer b everywhere: for u, v and k each other to the two others, and k not the same as [u, v] -/
def Uniform (D : U → U → Bool) (m : U → U → U) (b : Bool) : Prop := ∀ u v k, D u v = true → D u k = true → D v k = true → ¬ Same D k (m u v) → D (m u v) k = b
/-- **If no, the rule is the sum.** -/
theorem if_no (n : Uniform D m false) {u v : U} (uv : D u v = true) (k : U) : D (m u v) k = xor (D u k) (D v k) := by
  obtain ⟨p00, p10, p01, _, _⟩ := three_places w uv
  cases hu : D u k <;> cases hv : D v k
  · exact p00 k hu hv
  · exact p01 k hu hv
  · exact p10 k hu hv
  · show D (m u v) k = false
    by_cases s : Same D k (m u v)
    · rw [← s k]; exact w.self k
    · exact n u v k uv hu hv s
/-- **If yes, "other" says no more than "not the same".** Let u and k be silent to each other, and v be other to both. Then u and k are the same to all. -/
theorem if_yes (y : Uniform D m true) {u v k : U} (uv : D u v = true) (vk : D v k = true) (uk : D u k = false) : Same D u k := by
  have vu := (w.sym v u).trans uv
  have kv := (w.sym k v).trans vk
  obtain ⟨_, _, p01, _, cv⟩ := three_places w uv
  -- c = [u, v] is other to k, and v, k, c are each other to the two others
  have ck := p01 k uk vk
  -- the turn by v takes u and k to [v, u] and [v, k], silent to each other. If they were not the same, the answer yes would make them other
  have still := w.keeps v u k
  rw [turn_other vu, turn_other vk, uk] at still
  have vc : D v (m v u) = true := by rw [w.sym, ← w.fair u v uv]; exact cv
  have kc : D k (m v u) = true := by rw [w.sym, ← w.fair u v uv]; exact ck
  have same : Same D (m v u) (m v k) := Classical.byContradiction fun ns => by
    have := y v k (m v u) vk vc kc ns
    rw [w.sym, still] at this; cases this
  intro l
  have a := w.keeps v u l; have b := w.keeps v k l
  rw [turn_other vu] at a; rw [turn_other vk] at b
  rw [← a, ← b]; exact same _
/-- **One fact settles it.** Let the last question have one answer everywhere. If some two things are silent to each other, both other to a third, and not the same, the rule is the sum, everywhere. -/
theorem one_fact {b : Bool} (h : Uniform D m b) {p q r : U} (pq : D p q = true) (qr : D q r = true) (pr : D p r = false) (ns : ¬ Same D p r) {u v : U} (uv : D u v = true) (k : U) : D (m u v) k = xor (D u k) (D v k) := by
  cases b with
  | false => exact if_no w h uv k
  | true => exact absurd (if_yes w h pq qr pr) ns
end
/-! ## From one x and one y -/
/-- all that is made of x and y -/
inductive Of (D : U → U → Bool) (m : U → U → U) (x y : U) : U → Prop
  | first : Of D m x y x
  | second : Of D m x y y
  | made {u v : U} : Of D m x y u → Of D m x y v → D u v = true → Of D m x y (m u v)
/-- **On one pair the last question never comes up,** if a turn done twice is no turn. -/
theorem one_pair {D : U → U → Bool} {m : U → U → U} (w : World D m) (twice : ∀ u v, Same D (T D m u (T D m u v)) v) {x y : U} (xy : D x y = true) :
    (∀ a, Of D m x y a → Same D a x ∨ Same D a y ∨ Same D a (m x y)) ∧ ∀ u v k, Of D m x y u → Of D m x y v → Of D m x y k → D u v = true → D (m u v) k = xor (D u k) (D v k) := by
  have yx := (w.sym y x).trans xy
  -- a thing that is the same to all as another makes the same
  have like : ∀ {u u' v v'}, D u v = true → Same D u u' → Same D v v' → Same D (m u v) (m u' v') := by
    have one : ∀ {u v v'}, D u v = true → Same D v v' → Same D (m u v) (m u v') := fun {u v v'} uv s k => by
      have uv' : D u v' = true := by rw [w.sym, ← s u, w.sym]; exact uv
      have t := twice u k
      have a := w.keeps u v (T D m u k); have b := w.keeps u v' (T D m u k)
      rw [turn_other uv] at a; rw [turn_other uv'] at b
      rw [w.sym _ k, w.sym _ k, ← t, ← t, w.sym _ (m u v), w.sym _ (m u v'), a, b]; exact s _
    intro u u' v v' uv su sv k
    have uv' : D u v' = true := by rw [w.sym, ← sv u, w.sym]; exact uv
    have v'u : D v' u = true := (w.sym _ _).trans uv'
    have u'v' : D u' v' = true := (su v').symm.trans uv'
    rw [one uv sv k, w.fair _ _ uv' k, one v'u su k, w.fair _ _ ((w.sym _ _).trans u'v') k]
  obtain ⟨_, _, _, cx, cy⟩ := three_places w xy
  -- x with [x, y] makes y again, and y with [x, y] makes x
  have back1 : Same D (m x (m x y)) y := fun k => by
    have := twice x y k; rwa [turn_other xy, turn_other ((w.sym _ _).trans cx)] at this
  have back2 : Same D (m y (m x y)) x := fun k => by
    have e : Same D (m y (m x y)) (m y (m y x)) := like ((w.sym _ _).trans cy) (fun _ => rfl) (w.fair x y xy)
    have yc : D y (m y x) = true := by rw [w.sym, ← w.fair x y xy]; exact cy
    have := twice y x k; rw [turn_other yx, turn_other yc] at this; exact (e k).trans this
  have refl : ∀ a : U, Same D a a := fun _ _ => rfl
  have trans : ∀ {a b c : U}, Same D a b → Same D b c → Same D a c := fun p q k => (p k).trans (q k)
  have flip : ∀ {u v}, D u v = true → Same D (m u v) (m v u) := fun h => w.fair _ _ h
  have xc : D x (m x y) = true := (w.sym _ _).trans cx
  have yc : D y (m x y) = true := (w.sym _ _).trans cy
  have not : ∀ {a b c : U}, Same D a c → Same D b c → D a b = true → False := fun {a b c} p q h => by
    rw [p b, w.sym, q c, w.self] at h; cases h
  have kinds : ∀ a, Of D m x y a → Same D a x ∨ Same D a y ∨ Same D a (m x y) := fun a h => by
    induction h with
    | first => exact .inl (refl _)
    | second => exact .inr (.inl (refl _))
    | @made u v _ _ uv iu iv =>
      rcases iu with iu | iu | iu <;> rcases iv with iv | iv | iv
      · exact (not iu iv uv).elim
      · exact .inr (.inr (like uv iu iv))
      · exact .inr (.inl (trans (like uv iu iv) back1))
      · exact .inr (.inr (trans (like uv iu iv) (flip yx)))
      · exact (not iu iv uv).elim
      · exact .inl (trans (like uv iu iv) back2)
      · exact .inr (.inl (trans (like uv iu iv) (trans (flip cx) back1)))
      · exact .inl (trans (like uv iu iv) (trans (flip cy) back2))
      · exact (not iu iv uv).elim
  refine ⟨kinds, fun u v k hu hv hk uv => ?_⟩
  obtain ⟨p00, p10, p01, cu, cv⟩ := three_places w uv
  cases ku : D u k <;> cases kv : D v k
  · exact p00 k ku kv
  · exact p01 k ku kv
  · exact p10 k ku kv
  · -- u, v, k and [u, v] are of three kinds, and u, v differ from k and from [u, v]: so k and [u, v] are the same
    show D (m u v) k = false
    cases h : D (m u v) k with
    | false => rfl
    | true =>
      have a := kinds u hu; have b := kinds v hv; have c := kinds k hk; have d := kinds _ (.made hu hv uv)
      have uc : D u (m u v) = true := (w.sym _ _).trans cu
      have vc : D v (m u v) = true := (w.sym _ _).trans cv
      rcases a with a | a | a <;> rcases b with b | b | b <;> rcases c with c | c | c <;> rcases d with d | d | d <;>
        first | exact (not a b uv).elim | exact (not a c ku).elim | exact (not b c kv).elim | exact (not a d uc).elim | exact (not b d vc).elim | exact (not d c h).elim
/-! ## Worlds with the answer yes, and with both -/
/-- the third point on the line: things are places in a plane of three by three, 3 a + b -/
def line (p q : Fin 9) : Fin 9 := ⟨3 * ((6 - p.1 / 3 - q.1 / 3) % 3) + (6 - p.1 % 3 - q.1 % 3) % 3, by omega⟩
/-- **Nine things, each other to the eight others.** All is met, a turn done twice is no turn, and the last question is answered yes. -/
theorem nine : let D : Fin 9 → Fin 9 → Bool := fun a b => a != b
    World D line ∧ (∀ u v, T D line u (T D line u v) = v) ∧ (∀ u v k, D u v = true → D u k = true → D v k = true → k ≠ line u v → D (line u v) k = true) ∧ D 0 1 = true := by
  refine ⟨⟨by decide, by decide, by decide, by decide⟩, by decide, by decide, by decide⟩
/-- eighteen turns of four letters, each with one of three angles (`mixed.py`): row u, place v, is u then v then u -/
def turns : List (List Nat) := [[0, 2, 1, 9, 10, 11, 12, 13, 14, 3, 4, 5, 6, 7, 8, 15, 16, 17], [2, 1, 0, 11, 9, 10, 14, 12, 13, 4, 5, 3, 7, 8, 6, 15, 16, 17], [1, 0, 2, 10, 11, 9, 13, 14, 12, 5, 3, 4, 8, 6, 7, 15, 16, 17], [9, 11, 10, 3, 5, 4, 15, 16, 17, 0, 2, 1, 12, 13, 14, 6, 7, 8], [10, 9, 11, 5, 4, 3, 17, 15, 16, 1, 0, 2, 12, 13, 14, 7, 8, 6], [11, 10, 9, 4, 3, 5, 16, 17, 15, 2, 1, 0, 12, 13, 14, 8, 6, 7], [12, 14, 13, 15, 17, 16, 6, 8, 7, 9, 10, 11, 0, 2, 1, 3, 5, 4], [13, 12, 14, 16, 15, 17, 8, 7, 6, 9, 10, 11, 1, 0, 2, 4, 3, 5], [14, 13, 12, 17, 16, 15, 7, 6, 8, 9, 10, 11, 2, 1, 0, 5, 4, 3], [3, 4, 5, 0, 1, 2, 6, 7, 8, 9, 11, 10, 15, 16, 17, 12, 13, 14], [4, 5, 3, 2, 0, 1, 6, 7, 8, 11, 10, 9, 17, 15, 16, 13, 14, 12], [5, 3, 4, 1, 2, 0, 6, 7, 8, 10, 9, 11, 16, 17, 15, 14, 12, 13], [6, 7, 8, 3, 4, 5, 0, 1, 2, 15, 17, 16, 12, 14, 13, 9, 11, 10], [7, 8, 6, 3, 4, 5, 2, 0, 1, 16, 15, 17, 14, 13, 12, 10, 9, 11], [8, 6, 7, 3, 4, 5, 1, 2, 0, 17, 16, 15, 13, 12, 14, 11, 10, 9], [0, 1, 2, 6, 7, 8, 3, 4, 5, 12, 13, 14, 9, 10, 11, 15, 17, 16], [0, 1, 2, 7, 8, 6, 5, 3, 4, 13, 14, 12, 11, 9, 10, 17, 16, 15], [0, 1, 2, 8, 6, 7, 4, 5, 3, 14, 12, 13, 10, 11, 9, 16, 15, 17]]
def around (u v : Fin 18) : Fin 18 := ⟨((turns.getD u.1 []).getD v.1 0) % 18, Nat.mod_lt _ (by decide)⟩
/-- two are other if the one, done around the other, changes it -/
def moved (u v : Fin 18) : Bool := around u v != v
/-- **Without "one answer everywhere" there are worlds with both.** All is met, a turn done twice is no turn, and the last question is answered yes for 0, 1, 3 and no for 0, 3, 6. -/
theorem mixed : World moved around ∧ (∀ u v, T moved around u (T moved around u v) = v) ∧
    (moved 0 1 = true ∧ moved 0 3 = true ∧ moved 1 3 = true ∧ 3 ≠ around 0 1 ∧ moved (around 0 1) 3 = true) ∧
    (moved 0 3 = true ∧ moved 0 6 = true ∧ moved 3 6 = true ∧ 6 ≠ around 0 3 ∧ moved (around 0 3) 6 = false) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> decide +kernel
#print axioms three_places
#print axioms if_no
#print axioms if_yes
#print axioms one_fact
#print axioms one_pair
#print axioms nine
#print axioms mixed
end Turn
