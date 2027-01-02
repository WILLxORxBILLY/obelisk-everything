import Std
/- Four simultaneous changes at a first use, and terminal reversals. -/
namespace FirstUse
theorem p_side (u v e : Bool) (h : u = e) :
    ((u && v) ^^ (u && !v)) = e := by subst e; cases u <;> cases v <;> decide
theorem r_side (u v e : Bool) (h : (!(u ^^ v)) = e) :
    ((u && v) ^^ (!u && !v)) = e := by subst e; cases u <;> cases v <;> decide
theorem later (mask b g g' : Bool) :
    (b ^^ (mask && g)) = ((b ^^ (mask && (g ^^ g'))) ^^ (mask && g')) := by
  cases mask <;> cases b <;> cases g <;> cases g' <;> decide
theorem forced (x a : Bool) (h : ∀ z : Bool, z = x → a = z) : a = x := h x rfl
theorem obstruction (a : Bool)
    (h : ∀ t : Bool, ∃ u : Bool, (u = true → t = a) ∧ ((!u) = true → t = a)) :
    False := by
  obtain ⟨u,h₁,h₂⟩ := h (!a)
  cases u
  · have w := h₂ rfl
    cases a <;> contradiction
  · have w := h₁ rfl
    cases a <;> contradiction
theorem terminal (u v a b : Bool) :
    ¬ (∀ i j : Bool, (((u ^^ i) && (v ^^ j)) ^^ (u && v)) =
      ((a && i) ^^ (b && j))) := by
  cases a <;> cases b <;> cases u <;> cases v <;> decide
end FirstUse
