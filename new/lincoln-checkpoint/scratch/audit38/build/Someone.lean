/-
Someone.lean -- step 196 ("nothing is other to itself" need not be put in) with round 35's weaker word "new": new to SOMEONE who is there, now or later, in place of new to its own makers. Lean 4.15.0 core only. No `sorry`. Imports SameAndOther (Maldacena session).
Round 35's theorem (`ToWhom.to_its_makers`) does not cover it: it takes "nothing is other to itself" as given, and uses it for c, the thing that is made.
`Own u v`: the world of u and v alone, with all that can be made there. `Someone`: someone there gives c, or gets from c, an answer that is not o; and someone there tells c from u, and from v.
1. `four`           With two answers step 196 then FAILS, from a plain start of x and y. The table is "neither": c is other to w when neither maker is. What x and y make is silent to both, and is other to itself. The only ones that notice it are itself and its like.
2. `with_quiet`     It holds, for any number of answers, if one more thing is asked: what is silent to both makers is silent to what they make (G o o = o).
3. `quiet_of_three` With three answers or more that need not be asked: the ways have no names.
   `three_or_more`  So with three or more, step 196 holds with "someone".
4. `someone_else`   With two answers it also holds, for a thing with itself, if "someone" must be someone else: not like c. (Here only others make.)
-/
import SameAndOther
namespace Someone
open SameAndOther
variable {U A : Type}
/-- c goes by the table, on both sides -/
def By (D : U → U → A) (G : A → A → A) (u v c : U) : Prop := (∀ w, D c w = G (D u w) (D v w)) ∧ ∀ w, D w c = G (D w u) (D w v)
inductive Own (D : U → U → A) (G : A → A → A) (u v : U) : U → Prop
  | first : Own D G u v u
  | second : Own D G u v v
  | made {p q c : U} : Own D G u v p → Own D G u v q → By D G p q c → Own D G u v c
/-- c is what u and v make, new to someone who is there -/
structure Someone (o : A) (D : U → U → A) (G : A → A → A) (u v c : U) : Prop where
  goes : By D G u v c
  noticed : ∃ w, Own D G u v w ∧ (D c w ≠ o ∨ D w c ≠ o)
  first : ∃ w, Own D G u v w ∧ (D c w ≠ D u w ∨ D w c ≠ D w u)
  second : ∃ w, Own D G u v w ∧ (D c w ≠ D v w ∨ D w c ≠ D w v)
structure World (o : A) (D : U → U → A) (G : A → A → A) : Prop where
  makes : ∀ u v, D u v ≠ o → ∃ c, Someone o D G u v c
  fair : ∀ s t, G s t = G t s
  nameless : ∀ p q, p ≠ o → q ≠ o → ∀ s t, G (swap p q s) (swap p q t) = swap p q (G s t)
variable {o : A} {D : U → U → A} {G : A → A → A}
/-! ## 1. Two answers: it fails -/
/-- 0 is x, 1 is y, 2 = [x, y], 3 = [2, 2] -/
def neither (a b : Fin 4) : Bool := match a, b with | 0, 1 => true | 1, 0 => true | 0, 3 => true | 3, 0 => true | 1, 3 => true | 3, 1 => true | 2, 2 => true | 3, 3 => true | _, _ => false
def nor (s t : Bool) : Bool := !(s || t)
/-- **A world of x and y with "new to someone", in which a made thing is other to itself.** -/
theorem four : Start neither 0 1 ∧ neither 0 0 = false ∧ World false neither nor ∧ neither 2 2 = true ∧ By neither nor 0 1 2 ∧ neither 2 0 = false ∧ neither 2 1 = false ∧ neither 0 2 = false ∧ neither 1 2 = false := by
  have two : ∀ r : Bool, r ≠ false → r = true := fun r h => by cases r with | true => rfl | false => exact absurd rfl h
  refine ⟨⟨by decide, by decide, by decide⟩, by decide, ⟨fun u v uv => ?_, by decide, fun p q hp hq s t => ?_⟩, by decide, by unfold By; decide, by decide, by decide, by decide, by decide⟩
  · have all : ∀ u v, neither u v = true → ∃ c, (∀ w, neither c w = nor (neither u w) (neither v w)) ∧ (∀ w, neither w c = nor (neither w u) (neither w v)) ∧ neither c c = true ∧
        (neither c u ≠ neither u u ∨ neither c v ≠ neither u v) ∧ (neither c u ≠ neither v u ∨ neither c v ≠ neither v v) := by decide
    obtain ⟨c, l, r, n, f, s⟩ := all u v (two _ uv)
    exact ⟨c, ⟨l, r⟩, ⟨c, .made .first .second ⟨l, r⟩, .inl (by rw [n]; decide)⟩, f.elim (fun h => ⟨u, .first, .inl h⟩) fun h => ⟨v, .second, .inl h⟩, s.elim (fun h => ⟨u, .first, .inl h⟩) fun h => ⟨v, .second, .inl h⟩⟩
  · rw [two p hp, two q hq]
    have i : ∀ r : Bool, swap true true r = r := fun r => by cases r with | true => exact swap_l _ _ | false => exact swap_n (by decide) (by decide)
    rw [i, i, i]
/-! ## 2. What repairs it -/
/-- silent to both makers, both ways: then silent to all that is there -/
theorem silent_to_all (q : G o o = o) {u v c : U} (cu : D c u = o) (cv : D c v = o) (uc : D u c = o) (vc : D v c = o) : ∀ w, Own D G u v w → D c w = o ∧ D w c = o := by
  intro w h; induction h with
  | first => exact ⟨cu, uc⟩
  | second => exact ⟨cv, vc⟩
  | made _ _ m ip iq => exact ⟨by rw [m.2, ip.1, iq.1, q], by rw [m.1, ip.2, iq.2, q]⟩
theorem few (h : World o D G) (s t : A) : G s t = o ∨ G s t = s ∨ G s t = t ∨ ∀ r, r = o ∨ r = s ∨ r = t ∨ r = G s t := by
  apply Classical.byContradiction; intro no
  have no := not_or.1 no; have n2 := not_or.1 no.2; have n3 := not_or.1 n2.2
  apply n3.2; intro r
  apply Classical.byContradiction; intro m
  have m := not_or.1 m; have m2 := not_or.1 m.2; have m3 := not_or.1 m2.2
  have e := h.nameless (G s t) r no.1 m.1 s t
  rw [swap_n (Ne.symm n2.1) (Ne.symm m2.1), swap_n (Ne.symm n3.1) (Ne.symm m3.1), swap_l] at e
  exact m3.2 e.symm
/-- **With "what is silent to both makers is silent to what they make", "someone" is enough.** -/
theorem with_quiet (h : World o D G) (quiet : G o o = o) (z : U) : D z z = o := by
  apply Classical.byContradiction; intro zz
  obtain ⟨c, m⟩ := h.makes z z zz
  have cz : D c z = G (D z z) (D z z) := m.goes.1 z
  have zc : D z c = G (D z z) (D z z) := m.goes.2 z
  by_cases b0 : G (D z z) (D z z) = o
  · obtain ⟨w, i, n⟩ := m.noticed
    have s := silent_to_all quiet (cz.trans b0) (cz.trans b0) (zc.trans b0) (zc.trans b0) w i
    exact n.elim (fun n => n s.1) fun n => n s.2
  by_cases ba : G (D z z) (D z z) = D z z
  · have same : ∀ w, Own D G z z w → D z w = D z z ∧ D w z = D z z := fun w i => by
      induction i with
      | first => exact ⟨rfl, rfl⟩
      | second => exact ⟨rfl, rfl⟩
      | made _ _ k ip iq => exact ⟨by rw [k.2, ip.1, iq.1, ba], by rw [k.1, ip.2, iq.2, ba]⟩
    obtain ⟨w, i, n⟩ := m.first
    exact n.elim (fun n => n (by rw [m.goes.1, (same w i).1, ba])) fun n => n (by rw [m.goes.2, (same w i).2, ba])
  -- a third answer, b. Then a with b gives nothing, and b with b gives a
  have ab : G (D z z) (G (D z z) (D z z)) = o := by
    have e := h.nameless (D z z) (G (D z z) (D z z)) zz b0 (D z z) (G (D z z) (D z z))
    rw [swap_l, swap_r, h.fair] at e
    rcases few h (D z z) (D z z) with k | k | k | k
    · exact absurd k b0
    · exact absurd k ba
    · exact absurd k ba
    · rcases k (G (D z z) (G (D z z) (D z z))) with k | k | k | k
      · exact k
      · rw [k, swap_l] at e; exact absurd e.symm ba
      · rw [k, swap_l] at e; exact absurd e.symm ba
      · rw [k, swap_r] at e; exact absurd e ba
  have bb : G (G (D z z) (D z z)) (G (D z z) (D z z)) = D z z := by
    have e := h.nameless (D z z) (G (D z z) (D z z)) zz b0 (D z z) (D z z)
    rwa [swap_l, swap_r] at e
  have cc : D c c = D z z := by rw [m.goes.1, zc, bb]
  obtain ⟨d, k⟩ := h.makes z c (by rw [zc]; exact b0)
  obtain ⟨w, i, n⟩ := k.noticed
  have s := silent_to_all quiet (D := D) (u := z) (v := c) (c := d) (by rw [k.goes.1, cz, ab]) (by rw [k.goes.1, zc, cc, h.fair, ab]) (by rw [k.goes.2, zc, ab]) (by rw [k.goes.2, cz, cc, h.fair, ab]) w i
  exact n.elim (fun n => n s.1) fun n => n s.2
/-! ## 3. Three answers or more -/
theorem quiet_of_three (h : World o D G) {p q : A} (p0 : p ≠ o) (q0 : q ≠ o) (pq : p ≠ q) : G o o = o := by
  apply Classical.byContradiction; intro r
  have key : ∀ s, s ≠ o → s ≠ G o o → False := fun s s0 sr => by
    have e := h.nameless (G o o) s r s0 o o
    rw [swap_n (Ne.symm r) (Ne.symm s0), swap_l] at e; exact sr e.symm
  by_cases e : p = G o o
  · exact key q q0 fun k => pq (e.trans k.symm)
  · exact key p p0 e
theorem three_or_more (h : World o D G) {p q : A} (p0 : p ≠ o) (q0 : q ≠ o) (pq : p ≠ q) (z : U) : D z z = o := with_quiet h (quiet_of_three h p0 q0 pq) z
/-! ## 4. Someone else -/
/-- the world of z alone, if only others make -/
inductive Alone (D : U → U → Bool) (G : Bool → Bool → Bool) (z : U) : U → Prop
  | first : Alone D G z z
  | made {p q c : U} : Alone D G z p → Alone D G z q → D p q = true → By D G p q c → Alone D G z c
/-- **Someone else.** Two answers. Let z and z make c, let someone there who is not like c notice it, and let someone there tell it from z. Then z is not other to itself. -/
theorem someone_else {D : U → U → Bool} {G : Bool → Bool → Bool} {z : U}
    (makes : D z z = true → ∃ c, By D G z z c ∧ (∃ w, Alone D G z w ∧ (∃ k, D w k ≠ D c k) ∧ (D c w = true ∨ D w c = true)) ∧ ∃ w, Alone D G z w ∧ (D c w ≠ D z w ∨ D w c ≠ D w z)) : D z z = false := by
  cases zz : D z z with
  | false => rfl
  | true =>
    exfalso
    obtain ⟨c, m, ⟨w, i, ⟨k, wk⟩, n⟩, ⟨w', i', n'⟩⟩ := makes zz
    cases t : G true true with
    | true =>
      have same : ∀ w, Alone D G z w → D z w = true ∧ D w z = true := fun w i => by
        induction i with
        | first => exact ⟨zz, zz⟩
        | made _ _ _ k ip iq => exact ⟨by rw [k.2, ip.1, iq.1, t], by rw [k.1, ip.2, iq.2, t]⟩
      exact n'.elim (fun n => n (by rw [m.1, (same w' i').1, t])) fun n => n (by rw [m.2, (same w' i').2, t])
    | false =>
      have cz : D c z = false := by rw [m.1, zz, t]
      have zc : D z c = false := by rw [m.2, zz, t]
      cases f : G false false with
      | false =>
        have s : ∀ w, Alone D G z w → D c w = false ∧ D w c = false := fun w i => by
          induction i with
          | first => exact ⟨cz, zc⟩
          | made _ _ _ k ip iq => exact ⟨by rw [k.2, ip.1, iq.1, f], by rw [k.1, ip.2, iq.2, f]⟩
        have := s w i; rw [this.1, this.2] at n; exact n.elim (fun h => nomatch h) fun h => nomatch h
      | true =>
        -- c answers the opposite of z, everywhere. So all that is there is like z or like c
        have no : ∀ s, G s s = !s := fun s => by cases s with | true => exact t | false => exact f
        have like : ∀ w, Alone D G z w → ((∀ k, D w k = D z k) ∧ ∀ k, D k w = D k z) ∨ ((∀ k, D w k = D c k) ∧ ∀ k, D k w = D k c) := fun w i => by
          induction i with
          | first => exact .inl ⟨fun _ => rfl, fun _ => rfl⟩
          | made _ _ pq k ip iq =>
            rcases ip with ip | ip <;> rcases iq with iq | iq
            · exact .inr ⟨fun l => by rw [k.1, ip.1, iq.1, m.1], fun l => by rw [k.2, ip.2, iq.2, m.2]⟩
            · rw [ip.1, iq.2, zc] at pq; cases pq
            · rw [ip.1, iq.2, cz] at pq; cases pq
            · refine .inl ⟨fun l => ?_, fun l => ?_⟩
              · rw [k.1, ip.1, iq.1, m.1, no, no]; cases D z l <;> rfl
              · rw [k.2, ip.2, iq.2, m.2, no, no]; cases D l z <;> rfl
        rcases like w i with l | l
        · rw [l.1, l.2, cz, zc] at n; exact n.elim (fun h => nomatch h) fun h => nomatch h
        · exact wk (l.1 k)
#print axioms four
#print axioms with_quiet
#print axioms quiet_of_three
#print axioms three_or_more
#print axioms someone_else
end Someone
