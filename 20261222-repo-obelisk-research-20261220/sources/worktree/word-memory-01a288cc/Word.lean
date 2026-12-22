import Std
set_option autoImplicit false
namespace Word
variable {H A W O : Type}
def Enough (word : H → W) (future : H → List A → O) :=
  ∀ h k, word h = word k → ∀ t, future h t = future k t

-- A common dictionary and a live word. No requirement to define unreachable codes.
theorem exact (word : H → W) (future : H → List A → O) :
    Enough word future ↔
    ∃ d : {w // ∃ h, word h = w} → List A → O,
      ∀ h t, d ⟨word h, h, rfl⟩ t = future h t := by
  constructor
  · intro ok
    refine ⟨fun w => future (Classical.choose w.property), ?_⟩
    intro h t
    exact ok _ _ (Classical.choose_spec (show ∃ k, word k = word h from ⟨h,rfl⟩)) t
  · rintro ⟨d, dec⟩ h k e t
    rw [← dec h t, ← dec k t]
    exact congrArg (fun w => d w t) (Subtype.ext e)

theorem dictionary_only (future : H → List A → O) :
    Enough (fun _ : H => ()) future ↔ ∀ h k t, future h t = future k t :=
  ⟨fun ok h k => ok h k rfl, fun ok h k _ => ok h k⟩

abbrev Plane := Bool × Bool
def B (a x : Plane) : Bool := xor (a.1 && x.2) (a.2 && x.1)
def turn (a x : Plane) : Plane :=
  if B a x then (xor x.1 a.1, xor x.2 a.2) else x
def read (x : Plane) := B (true,false) x
def test (x : Plane) : List Unit → Bool
  | [] => read x
  | _ :: rest => test (turn (false,true) x) rest

theorem exact_plane (x y : Plane) :
    (∀ t, test x t = test y t) ↔ x = y := by
  constructor
  · intro h
    have sep : ∀ p q : Plane, test p [] = test q [] →
        test p [()] = test q [()] → p = q := by
      rintro ⟨a,b⟩ ⟨c,d⟩
      cases a <;> cases b <;> cases c <;> cases d <;> decide
    exact sep x y (h []) (h [()])
  · intro e t
    rw [e]

theorem fail : ¬ Enough read test := by
  intro h
  have eq := (exact_plane (false,false) (true,false)).mp
    (h (false,false) (true,false) rfl)
  contradiction
#print axioms exact
#print axioms dictionary_only
#print axioms exact_plane
#print axioms fail
end Word
