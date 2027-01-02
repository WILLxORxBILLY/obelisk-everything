import Std

namespace Acquisition

-- An exact adversarial condition, for arbitrary outputs and error balls.
def Decodes {X Y R Z : Type} (r : X → R) (t : X → Y) (reach : X → Z → Prop) :=
  ∃ g : R → Z → Option Y, ∀ x z, reach x z → g (r x) z = some (t x)

theorem collision_iff {X Y R Z : Type} (r : X → R) (t : X → Y) (reach : X → Z → Prop) :
    Decodes r t reach ↔ ∀ x y z, r x = r y → reach x z → reach y z → t x = t y := by
  classical
  constructor
  · rintro ⟨g,h⟩ x y z eq hx hy
    have p := h x z hx
    rw [eq, h y z hy] at p
    exact Option.some.inj p.symm
  · intro h
    refine ⟨fun b z => if e : ∃ x, r x = b ∧ reach x z then some (t e.choose) else none, ?_⟩
    intro x z hx
    have e : ∃ a, r a = r x ∧ reach a z := ⟨x,rfl,hx⟩
    simp only [dite_eq_left e]
    exact congrArg some (h _ _ z e.choose_spec.1 e.choose_spec.2 hx)

-- Exact criterion for a conjunction of linear local tests to read one parity.
theorem row_criterion {S I : Type} (add : S → S → S) (a : S → Bool)
    (c : I → S → Bool) (ha : ∀ x y, a (add x y) = (a x ^^ a y))
    (hc : ∀ i x y, c i (add x y) = (c i x ^^ c i y))
    (u : S) (hu : a u = true) :
    (∀ s, (∀ i, c i s = false) ↔ a s = false) ↔
    (∀ i, c i = (fun _ => false) ∨ c i = a) ∧ ∃ i, c i = a := by
  classical
  constructor
  · intro h
    have factor (i : I) (s : S) : c i s = (a s && c i u) := by
      cases e : a s with
      | false => exact (h s).mpr e i
      | true =>
        have k := (h (add s u)).mpr (by simp [ha,e,hu]) i
        rw [hc] at k
        cases t : c i s <;> cases v : c i u <;> simp_all
    constructor
    · intro i
      cases e : c i u
      · left; funext s; simp [factor i s,e]
      · right; funext s; simp [factor i s,e]
    · apply Classical.byContradiction
      intro bad
      have z : a u = false := (h u).mp (by
        intro i
        cases e : c i u
        · rfl
        · exact False.elim (bad ⟨i, funext fun s => by simp [factor i s,e]⟩))
      simp [hu] at z
  · rintro ⟨h,⟨i,e⟩⟩ s
    constructor
    · intro f; rw [← e]; exact f i
    · intro hs j; rcases h j with hj|hj <;> simp [hj,hs]

-- Projective ratio multiplication, with denominators cleared.
theorem fold (x y : Rat) :
    (1+x*y+(x+y))*(1-x)*(1-y) = (1+x)*(1+y)*(1+x*y-(x+y)) := by
  grind

theorem normSquare (u v q : Rat) :
    u*u+(-q*v)*v = u*u-q*(v*v) ∧ u*(-q*v)+(-q*v)*(-u) = 0 := by
  constructor <;> grind

-- Diagonal exclusion for an admissible family, requiring only one legal diagonal.
theorem no_code {R B : Type} (same : B → B → Prop) (f : B → B)
    (moves : ∀ b, ¬same (f b) b) (eval : R → R → B) :
    ¬∃ d, ∀ x, same (f (eval x x)) (eval d x) := by
  rintro ⟨d,h⟩
  exact moves _ (h d)

-- Distinct nonzero check columns separate all one-error syndromes.
theorem sec {I V : Type} (c : I → V) (z : V)
    (nz : ∀ i, c i ≠ z) (inj : ∀ i j, c i = c j → i = j) :
    ∀ i j : Option I, i.elim z c = j.elim z c → i = j := by
  intro i j
  cases i <;> cases j <;> simp [nz,Ne.symm (nz _)]
  all_goals grind

#print axioms collision_iff
#print axioms row_criterion
#print axioms fold
#print axioms normSquare
#print axioms no_code
#print axioms sec
end Acquisition
