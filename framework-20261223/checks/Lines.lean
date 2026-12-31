/-
Lines.lean -- after round 39: two points of the framework session. Lean 4.15.0 core only. No `sorry`. Imports Audit39.
1. `f2`              F2's lines 1 and 2 from: the two clauses of `Audit39.Half` (a silent maker changes nothing), one way is enough to make something, and what a thing makes with itself is new to it. "Nothing is other to itself" is not put in.
2. Is the demand only round 32 ("silence makes nothing") with "what c is to w is set by its makers"?
   `not_from_that`   Not if "silence makes nothing" says that only others make: stone, paper, scissors has that, one table for both sides, and what is made is new to its makers.
   `from_silence`    Yes, if it says that what is silent to both makers is silent to what they make (o o gives o, on both sides), and what is made is new to its makers. A table L for the one side and R for the other are enough; it is not asked that they are the same, nor that they prefer no maker.
                     Then other goes both ways, and in both tables a silent maker changes nothing.
-/
import Audit39
namespace Lines
variable {U : Type} {D : U → U → Bool}
/-- **F2's lines 1 and 2.** -/
theorem f2 (makes : ∀ u v, D u v = true → ∃ c, Audit39.Half false D u v c) (itself : ∀ z, D z z = true → ∃ c, Quiet.NewToItself D z c) : (∀ a, D a a = false) ∧ ∀ a b, D a b = D b a :=
  ⟨Quiet.itself itself, Audit39.half_line_two (Quiet.itself itself) makes⟩
/-- c goes by L on the one side and by R on the other, and its makers can tell it from nothing, from u and from v, by what it is to them or they to it -/
structure Made (D : U → U → Bool) (L R : Bool → Bool → Bool) (u v c : U) : Prop where
  left : ∀ w, D c w = L (D u w) (D v w)
  right : ∀ w, D w c = R (D w u) (D w v)
  nothing : ¬ (D c u = false ∧ D c v = false ∧ D u c = false ∧ D v c = false)
  first : ¬ (D c u = D u u ∧ D c v = D u v ∧ D u c = D u u ∧ D v c = D v u)
  second : ¬ (D c u = D v u ∧ D c v = D v v ∧ D u c = D u v ∧ D v c = D v v)
theorem from_silence {L R : Bool → Bool → Bool} (self : ∀ a, D a a = false) (l : L false false = false) (r : R false false = false) (makes : ∀ u v, D u v = true → ∃ c, Made D L R u v c) :
    (∀ a b, D a b = D b a) ∧ ((∃ x y, D x y = true) → ∀ s, L false s = s ∧ L s false = s ∧ R false s = s ∧ R s false = s) := by
  have key : ∀ u v, D u v = true → D v u = true := fun u v uv => by
    cases vu : D v u with
    | true => rfl
    | false =>
      exfalso
      obtain ⟨c, m⟩ := makes u v uv
      have cu : D c u = false := by rw [m.left, self, vu, l]
      have vc : D v c = false := by rw [m.right, vu, self, r]
      have cv : D c v = L true false := by rw [m.left, uv, self]
      have uc : D u c = R false true := by rw [m.right, self, uv]
      have n := m.nothing; have f := m.first; have s := m.second
      rw [cu, cv, uc, vc] at n f s; rw [self, uv, vu] at f; rw [self, uv, vu] at s
      have cc : D c c = L (D u c) (D v c) := m.left c
      rw [self, uc, vc] at cc
      cases p : R false true with
      | true =>
        rw [p] at cc n s; rw [← cc] at n s
        exact s ⟨rfl, rfl, rfl, rfl⟩
      | false =>
        rw [p] at n f
        cases q : L true false with
        | true => rw [q] at f; exact f ⟨rfl, rfl, rfl, rfl⟩
        | false => rw [q] at n; exact n ⟨rfl, rfl, rfl, rfl⟩
  have two : ∀ a b, D a b = D b a := fun a b => by
    cases h : D a b <;> cases k : D b a
    · rfl
    · rw [key b a k] at h; cases h
    · rw [key a b h] at k; cases k
    · rfl
  refine ⟨two, fun ⟨x, y, xy⟩ => ?_⟩
  obtain ⟨c, m⟩ := makes x y xy
  have yx := key x y xy
  have cx : D c x = L false true := by rw [m.left, self, yx]
  have cy : D c y = L true false := by rw [m.left, xy, self]
  have xc : D x c = R false true := by rw [m.right, self, xy]
  have yc : D y c = R true false := by rw [m.right, yx, self]
  have e : L false true = R false true := by rw [← cx, ← xc]; exact two _ _
  have g : L true false = R true false := by rw [← cy, ← yc]; exact two _ _
  have n := m.nothing; have f := m.first; have s := m.second
  rw [cx, cy, xc, yc] at n f s; rw [self, xy, yx] at f; rw [self, xy, yx] at s
  rw [← e, ← g] at n f s
  have a : L false true = true ∧ L true false = true := by revert n f s; cases L false true <;> cases L true false <;> decide
  intro t; cases t with
  | false => exact ⟨l, l, r, r⟩
  | true => exact ⟨a.1, a.2, e ▸ a.1, g ▸ a.2⟩
/-- only others make, one table for both sides, no maker preferred, new to both makers: and it goes one way -/
theorem not_from_that : (∀ a, Quiet.ring a a = false) ∧ (∀ u v, Quiet.ring u v = true → ∃ c, Made Quiet.ring (fun s t => !(s || t)) (fun s t => !(s || t)) u v c) ∧ Quiet.ring 0 1 = true ∧ Quiet.ring 1 0 = false := by
  refine ⟨by decide, fun u v h => ⟨v + 1, ?_, ?_, ?_, ?_, ?_⟩, by decide, by decide⟩ <;> revert u v <;> decide
#print axioms f2
#print axioms from_silence
#print axioms not_from_that
end Lines
