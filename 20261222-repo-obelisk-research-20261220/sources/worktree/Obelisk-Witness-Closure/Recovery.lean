import Init
namespace Recovery
variable {X Y : Type}
def Same (D : X → X → Bool) (x y : X) := ∀ z, D x z = D y z

-- A record determines each comparison precisely when its fibers refine the rows.
theorem profile (D : X → X → Bool) (f : X → Y) :
    (∃ read : Y → X → Bool, ∀ x z, read (f x) z = D x z) ↔
    (∀ x y, f x = f y → Same D x y) := by
  constructor
  · rintro ⟨read,h⟩ x y e z
    rw [← h x z, ← h y z, e]
  · intro h
    classical
    refine ⟨fun b => if p : ∃ x, f x = b then D (Classical.choose p) else fun _ => false, ?_⟩
    intro x z
    have p : ∃ y, f y = f x := ⟨x,rfl⟩
    simp only [dite_eq_left p]
    exact h _ x (Classical.choose_spec p) z

theorem positive_survives (D : X → X → Bool) (irr : ∀ x, D x x = false)
    (x y : X) (pos : D x y = true) : ¬ Same D x y := by
  intro h
  have e := h y
  rw [pos, irr] at e
  contradiction

theorem separated (D : X → X → Bool) (f : X → Y)
    (sep : ∀ x y, Same D x y → x = y) :
    (∃ read : Y → X → Bool, ∀ x z, read (f x) z = D x z) ↔
    (∀ x y, f x = f y → x = y) := by
  rw [profile]
  exact ⟨fun h x y e => sep x y (h x y e), fun h x y e z => by rw [h x y e]⟩

-- Even all positive edges can survive while distinct profiles collapse.
def edge (x y : Fin 4) : Bool := (x.val + 1 == y.val) || (y.val + 1 == x.val)
def foldPath (x : Fin 4) : Fin 4 := if x.val % 2 == 0 then 0 else 1
theorem fold :
    (∀ x, edge x x = false) ∧ (∀ x y, edge x y = edge y x) ∧
    (∀ x y, edge x y = true → edge (foldPath x) (foldPath y) = true) ∧
    foldPath 0 = foldPath 2 ∧ edge 0 3 ≠ edge 2 3 := by decide
#print axioms profile
#print axioms positive_survives
#print axioms separated
#print axioms fold
end Recovery
