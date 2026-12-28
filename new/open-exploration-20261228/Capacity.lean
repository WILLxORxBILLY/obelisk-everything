import Std
set_option autoImplicit false
namespace Capacity

/-- A nondecreasing inward degree, bounded by N, on indices 0,...,last. -/
structure Degrees where
  N : Nat
  last : Nat
  c : Nat → Nat
  zero : c 0 = 0
  top : c last = N
  mono : ∀ i j, i ≤ j → j ≤ last → c i ≤ c j

variable (d : Degrees)
def step (f : Nat → Nat) (i : Nat) :=
  f i + d.c i * f (i-1) + (d.N - d.c i) * f (i+1)

def ordered (f : Nat → Nat) := ∀ i, i+2 ≤ d.last → f (i+2) ≤ f i

theorem preserves (f : Nat → Nat) (h : ordered d f) : ordered d (step d f) := by
  intro i hi
  have h₀ := h i hi
  have h₁ : d.c i * f (i+1) ≤ d.c i * f (i-1) := by
    by_cases e : i = 0
    · simp [e, d.zero]
    · have g := h (i-1) (by omega)
      rw [show i-1+2 = i+1 by omega] at g
      exact Nat.mul_le_mul_left _ g
  have h₂ : (d.N - d.c (i+2)) * f (i+3) ≤ (d.N - d.c (i+2)) * f (i+1) := by
    by_cases e : i+2 = d.last
    · simp [e, d.top]
    · exact Nat.mul_le_mul_left _ (h (i+1) (by omega))
  have h₃ := d.mono i (i+2) (by omega) hi
  have h₄ := d.mono (i+2) d.last hi (Nat.le_refl _)
  rw [d.top] at h₄
  have bal : d.c (i+2) * f (i+1) + (d.N - d.c (i+2)) * f (i+1) =
      d.c i * f (i+1) + (d.N - d.c i) * f (i+1) := by
    rw [← Nat.add_mul, ← Nat.add_mul, Nat.add_sub_of_le h₄, Nat.add_sub_of_le (Nat.le_trans h₃ h₄)]
  unfold step
  rw [show i+2-1 = i+1 by omega, show i+2+1 = i+3 by omega]
  omega

def row : Nat → Nat → Nat
  | 0 => fun i => if i = 0 then 1 else 0
  | t+1 => step d (row t)

theorem gap (t : Nat) : ordered d (row d t) := by
  induction t with
  | zero => intro i _; simp [row]
  | succ t ih => exact preserves d _ ih

/-- For an interior index, a letter with maximum inward count is optimal. -/
theorem optimal (t i r : Nat) (lo : 0 < i) (hi : i < d.last) (hr : r ≤ d.c i) :
    row d t i + r * row d t (i-1) + (d.N-r) * row d t (i+1) ≤ row d (t+1) i := by
  have h := gap d t (i-1) (by omega)
  rw [show i-1+2 = i+1 by omega] at h
  have h' := Nat.mul_le_mul_left (d.c i - r) h
  have bound := d.mono i d.last (by omega) (Nat.le_refl _)
  rw [d.top] at bound
  have e₁ : d.N-r = (d.c i-r) + (d.N-d.c i) := by omega
  have e₂ : d.c i * row d t (i-1) = r * row d t (i-1) + (d.c i-r)*row d t (i-1) := by
    rw [← Nat.add_mul, Nat.add_sub_of_le hr]
  rw [row, step, e₁, Nat.add_mul, e₂]
  omega

/-- A strategy can choose the next question separately after every reply. -/
inductive Test (Q R O : Type) where
  | done (out : O)
  | ask (q : Q) (branches : R → Test Q R O)

variable {X Q R O : Type} (move : X → Q → R → X → Prop)

def possible : Test Q R O → X → O → Prop
  | .done v, _, out => out = v
  | .ask q b, x, out => ∃ r x', move x q r x' ∧ possible (b r) x' out

theorem common (rel : X → X → Prop)
    (closed : ∀ x y, rel x y → ∀ q, ∃ r x' y', move x q r x' ∧ move y q r y' ∧ rel x' y')
    (test : Test Q R O) (x y : X) (h : rel x y) :
    ∃ out, possible move test x out ∧ possible move test y out := by
  induction test generalizing x y with
  | done v => exact ⟨v, rfl, rfl⟩
  | ask q b ih =>
    obtain ⟨r, u, v, hu, hv, huv⟩ := closed x y h q
    obtain ⟨o, ho, ho'⟩ := ih r u v huv
    exact ⟨o, ⟨r, u, hu, ho⟩, ⟨r, v, hv, ho'⟩⟩

#print axioms preserves
#print axioms gap
#print axioms optimal
#print axioms common
end Capacity
