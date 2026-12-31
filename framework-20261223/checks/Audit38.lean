/-
Audit38.lean -- audit of SOMEONE.md, Someone.lean, Bystander.lean (round 38). Lean 4.15.0, core only. No `sorry`. Imports Someone.
1. `someone_else_loud`   `Someone.someone_else` also when silent ones may make: in `Own` as well as in `Alone`.
2. Two answers, "someone" and G o o = o:
   `quiet_both_ways`     then what a is to b, b is to a, with no start pair asked. So G o o = o buys F2's line 2 as well.
   `quiet_gives_new`     and what is made is new to its own makers. So "someone" with G o o = o asks MORE than step 196's "new to its own makers".
   `new_without_quiet`   and not the other way: stone, paper, scissors has "new to its own makers", and not G o o = o. `new_without_quiet_two_way`: nor does it follow with a start pair (the rule "unless both are", on x and y).
3. `an_answer_never_given`  with three answers allowed, G o o = o comes from "the ways have no names" even if only two are ever given.
-/
import Someone
namespace Audit38
open SameAndOther Someone
variable {U : Type} {D : U → U → Bool} {G : Bool → Bool → Bool}
/-! ## 1 -/
theorem someone_else_loud {z : U} (fair : ∀ s t, G s t = G t s)
    (makes : D z z = true → ∃ c, By D G z z c ∧ (∃ w, Own D G z z w ∧ (∃ k, D w k ≠ D c k) ∧ (D c w = true ∨ D w c = true)) ∧ ∃ w, Own D G z z w ∧ (D c w ≠ D z w ∨ D w c ≠ D w z)) : D z z = false := by
  cases zz : D z z with
  | false => rfl
  | true =>
    exfalso
    obtain ⟨c, m, ⟨w, i, ⟨k, wk⟩, n⟩, ⟨w', i', n'⟩⟩ := makes zz
    cases t : G true true with
    | true =>
      have same : ∀ w, Own D G z z w → D z w = true ∧ D w z = true := fun w i => by
        induction i with
        | first => exact ⟨zz, zz⟩
        | second => exact ⟨zz, zz⟩
        | made _ _ k ip iq => exact ⟨by rw [k.2, ip.1, iq.1, t], by rw [k.1, ip.2, iq.2, t]⟩
      exact n'.elim (fun n => n (by rw [m.1, (same w' i').1, t])) fun n => n (by rw [m.2, (same w' i').2, t])
    | false =>
      have cz : D c z = false := by rw [m.1, zz, t]
      have zc : D z c = false := by rw [m.2, zz, t]
      cases f : G false false with
      | false =>
        have s := silent_to_all (o := false) f cz cz zc zc w i
        rw [s.1, s.2] at n; exact n.elim (fun h => nomatch h) fun h => nomatch h
      | true =>
        have no : ∀ s, G s s = !s := fun s => by cases s with | true => exact t | false => exact f
        -- c answers the opposite of z, everywhere, both ways
        have cr : ∀ k, D c k = !D z k := fun k => by rw [m.1, no]
        have rc : ∀ k, D k c = !D k z := fun k => by rw [m.2, no]
        have cc : D c c = true := by rw [cr, zc]; rfl
        -- so nothing can be there that is made of one like z and one like c: z and c would give it the same answer
        have none : ∀ {p q r : U}, By D G p q r → (∀ k, D k p = D k z) → (∀ k, D k q = D k c) → False := fun {p q r} k hp hq => by
          have a : D c r = G false true := by rw [k.2, hp, hq, cz, cc]
          have b : D z r = G true false := by rw [k.2, hp, hq, zz, zc]
          have e := cr r; rw [a, b, fair true false] at e
          cases h : G false true <;> rw [h] at e <;> cases e
        have like : ∀ w, Own D G z z w → ((∀ k, D w k = D z k) ∧ ∀ k, D k w = D k z) ∨ ((∀ k, D w k = D c k) ∧ ∀ k, D k w = D k c) := fun w i => by
          induction i with
          | first => exact .inl ⟨fun _ => rfl, fun _ => rfl⟩
          | second => exact .inl ⟨fun _ => rfl, fun _ => rfl⟩
          | made _ _ k ip iq =>
            rcases ip with ip | ip <;> rcases iq with iq | iq
            · exact .inr ⟨fun l => by rw [k.1, ip.1, iq.1, m.1], fun l => by rw [k.2, ip.2, iq.2, m.2]⟩
            · exact (none k ip.2 iq.2).elim
            · exact (none ⟨fun w => by rw [k.1, fair], fun w => by rw [k.2, fair]⟩ iq.2 ip.2).elim
            · refine .inl ⟨fun l => ?_, fun l => ?_⟩
              · rw [k.1, ip.1, iq.1, no, cr]; cases D z l <;> rfl
              · rw [k.2, ip.2, iq.2, no, rc]; cases D l z <;> rfl
        rcases like w i with l | l
        · rw [l.1, l.2, cz, zc] at n; exact n.elim (fun h => nomatch h) fun h => nomatch h
        · exact wk (l.1 k)
/-! ## 2 -/
theorem quiet_both_ways (h : Someone.World false D G) (quiet : G false false = false) : ∀ a b, D a b = D b a := by
  have self := with_quiet h quiet
  have key : ∀ u v, D u v = true → D v u = true := fun u v uv => by
    cases vu : D v u with
    | true => rfl
    | false =>
      exfalso
      obtain ⟨c, m⟩ := h.makes u v (by rw [uv]; decide)
      have cu : D c u = false := by rw [m.goes.1, self, vu, quiet]
      have vc : D v c = false := by rw [m.goes.2, vu, self, quiet]
      have uc : D u c = G false true := by rw [m.goes.2, self, uv]
      have cv : D c v = G true false := by rw [m.goes.1, uv, self]
      cases g : G false true with
      | true =>
        have cc := m.goes.1 c
        rw [self, uc, vc, g, h.fair, g] at cc; cases cc
      | false =>
        obtain ⟨w, i, n⟩ := m.noticed
        have s := silent_to_all quiet cu (cv.trans ((h.fair _ _).trans g)) (uc.trans g) vc w i
        rw [s.1, s.2] at n; exact n.elim (fun k => k rfl) fun k => k rfl
  intro a b
  cases ab : D a b <;> cases ba : D b a
  · rfl
  · rw [key b a ba] at ab; cases ab
  · rw [key a b ab] at ba; cases ba
  · rfl
/-- **"Someone" with G o o = o gives "new to its own makers".** -/
theorem quiet_gives_new (h : Someone.World false D G) (quiet : G false false = false) : SameAndOther.World false D G := by
  have self := with_quiet h quiet
  have sym := quiet_both_ways h quiet
  refine ⟨fun u v uv => ?_, h.fair, h.nameless⟩
  have uv : D u v = true := by cases k : D u v with | true => rfl | false => exact absurd k uv
  obtain ⟨c, m⟩ := h.makes u v (by rw [uv]; decide)
  have cu : D c u = G false true := by rw [m.goes.1, self, sym v u, uv]
  have cv : D c v = G false true := by rw [m.goes.1, uv, self, h.fair]
  have g : G false true = true := by
    cases g : G false true with
    | true => rfl
    | false =>
      obtain ⟨w, i, n⟩ := m.noticed
      have s := silent_to_all quiet (cu.trans g) (cv.trans g) ((sym _ _).trans (cu.trans g)) ((sym _ _).trans (cv.trans g)) w i
      rw [s.1, s.2] at n; exact n.elim (fun k => absurd rfl k) fun k => absurd rfl k
  rw [g] at cu cv
  exact ⟨c, m.goes.1, m.goes.2, fun k => by rw [cu] at k; exact absurd k.1 (by decide), fun k => by rw [cu, self] at k; exact absurd k.1 (by decide), fun k => by rw [cv, self] at k; exact absurd k.2 (by decide)⟩
def ring (a b : Fin 3) : Bool := b == a + 1
theorem same_swap (s : Bool) : swap true true s = s := by
  cases s with
  | true => exact swap_l _ _
  | false => exact swap_n (by decide) (by decide)
theorem nameless2 (G : Bool → Bool → Bool) : ∀ p q : Bool, p ≠ false → q ≠ false → ∀ s t, G (swap p q s) (swap p q t) = swap p q (G s t) := fun p q hp hq s t => by
  have : ∀ r : Bool, r ≠ false → r = true := fun r h => by cases r with | true => rfl | false => exact absurd rfl h
  rw [this p hp, this q hq, same_swap, same_swap, same_swap]
def nand (s t : Bool) : Bool := !(s && t)
def three (a b : Fin 3) : Bool := a != b
/-- a table that makes c for u and v by a rule c = 0 - (u + v) -/
theorem by_rule {D : Fin 3 → Fin 3 → Bool} {G : Bool → Bool → Bool} (fair : ∀ s t, G s t = G t s)
    (h : ∀ u v, D u v = true → (∀ w, D (0 - (u + v)) w = G (D u w) (D v w)) ∧ (∀ w, D w (0 - (u + v)) = G (D w u) (D w v)) ∧ ¬ (D (0 - (u + v)) u = false ∧ D (0 - (u + v)) v = false) ∧ ¬ (D (0 - (u + v)) u = D u u ∧ D (0 - (u + v)) v = D u v) ∧ ¬ (D (0 - (u + v)) u = D v u ∧ D (0 - (u + v)) v = D v v)) :
    SameAndOther.World false D G := ⟨fun u v uv => by
      obtain ⟨a, b, c, d, e⟩ := h u v (by cases k : D u v with | true => rfl | false => exact absurd k uv)
      exact ⟨_, a, b, c, d, e⟩, fair, nameless2 G⟩
theorem new_without_quiet : SameAndOther.World false ring nor ∧ nor false false = true ∧ ring 0 1 ≠ ring 1 0 := ⟨by_rule (by decide) (by decide), rfl, by decide⟩
theorem new_without_quiet_two_way : SameAndOther.World false three nand ∧ Start three 0 1 ∧ nand false false = true := ⟨by_rule (by decide) (by decide), ⟨by decide, by decide, by decide⟩, rfl⟩
/-! ## 3 -/
/-- Let three answers be allowed. Then G o o = o, whatever is given in the world. Not a word on D. -/
theorem an_answer_never_given {A : Type} {o : A} {G : A → A → A} (nameless : ∀ p q, p ≠ o → q ≠ o → ∀ s t, G (swap p q s) (swap p q t) = swap p q (G s t)) {p q : A} (p0 : p ≠ o) (q0 : q ≠ o) (pq : p ≠ q) : G o o = o := by
  apply Classical.byContradiction; intro r
  have key : ∀ s, s ≠ o → s ≠ G o o → False := fun s s0 sr => by
    have e := nameless (G o o) s r s0 o o
    rw [swap_n (Ne.symm r) (Ne.symm s0), swap_l] at e; exact sr e.symm
  by_cases e : p = G o o
  · exact key q q0 fun k => pq (e.trans k.symm)
  · exact key p p0 e
end Audit38
#print axioms Audit38.someone_else_loud
#print axioms Audit38.quiet_both_ways
#print axioms Audit38.quiet_gives_new
#print axioms Audit38.new_without_quiet
#print axioms Audit38.new_without_quiet_two_way
#print axioms Audit38.an_answer_never_given
