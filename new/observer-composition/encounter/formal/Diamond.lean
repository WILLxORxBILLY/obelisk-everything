import Std
set_option autoImplicit false
namespace Aperture

variable {I V : Type} [DecidableEq I]
def write (T : V → V → V) (s : I → V) (i j : I) : I → V :=
  fun r => if r = j then T (s i) (s j) else s r

theorem outside (T : V → V → V) (s : I → V) (i j r : I) (h : r ≠ j) :
    write T s i j r = s r := by simp [write,h]

theorem diamond (T : V → V → V) (s : I → V) (i j a k : I)
    (hj : j ≠ k) (hi : i ≠ k) (ha : a ≠ j) :
    write T (write T s a k) i j = write T (write T s i j) a k := by
  funext r
  by_cases h : r = j
  · simp [write,h,hj,hi]
  · simp [write,h,ha,Ne.symm hj]

-- A grant carried by a launch symmetry becomes a second grant.
-- A support avoiding k makes the first grant insensitive to a k-only write.
theorem two_orderings (T : V → V → V) (s : I → V) (i j a k : I)
    (G : (I → V) → I → I → Prop)
    (open1 : G s i j)
    (rotate : G s i j → G s a k)
    (mirror : G (write T s a k) i j → G (write T s i j) a k)
    (skip : ∀ t, (∀ r, r ≠ k → t r = s r) → G t i j) :
    (G s i j ∧ G (write T s i j) a k) ∧ (G s a k ∧ G (write T s a k) i j) := by
  have h := skip (write T s a k) (outside T s a k)
  exact ⟨⟨open1,mirror h⟩,rotate open1,h⟩

theorem cannot_decode (T : V → V → V) (s : I → V) (i j a k : I)
    (hj : j ≠ k) (hi : i ≠ k) (ha : a ≠ j)
    (D : (I → V) → I → Prop)
    (first : D (write T (write T s i j) a k) j)
    (second : ∀ r, D (write T (write T s a k) i j) r → r = a ∨ r = k) : False := by
  rw [← diamond T s i j a k hj hi ha] at first
  exact (second j first).elim (Ne.symm ha) hj

-- A locally checked potential suffices for every finite walk.
variable {X A Y : Type}
inductive Run (step : X → A → X) (ok : X → A → Prop) (f : X → A → Y → Y)
    (x : X) (y : Y) : X → Y → Prop
  | start : Run step ok f x y x y
  | next {z : X} {a : A} {u : Y} : Run step ok f x y z u → ok z a →
      Run step ok f x y (step z a) (f z a u)

theorem potential (step : X → A → X) (ok : X → A → Prop) (f : X → A → Y → Y)
    (x : X) (y : Y) (D : X → Y) :
    (∀ z u, Run step ok f x y z u → D z = u) ↔
    (D x = y ∧ ∀ z u, Run step ok f x y z u → ∀ a, ok z a → D (step z a) = f z a (D z)) := by
  constructor
  · intro h
    exact ⟨h _ _ .start,fun z u r a e => by rw [h z u r]; exact h _ _ (.next r e)⟩
  · rintro ⟨h,q⟩ z u r
    induction r with
    | start => exact h
    | next r e ih => rw [q _ _ r _ e,ih]

#print axioms outside
#print axioms diamond
#print axioms two_orderings
#print axioms cannot_decode
#print axioms potential
end Aperture
