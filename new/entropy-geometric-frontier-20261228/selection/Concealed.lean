import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic

/-! Sharp hidden action under exchangeability of each group, and impossibility
of loss-neutral endpoint memory on the three-block packet. -/
set_option autoImplicit false
namespace Concealed
variable {G K : Type} [DecidableEq G] [DecidableEq K] [Nonempty K]

def flipGroup (g : G) (i j : K) (x : G → K → Bool) : G → K → Bool :=
  fun u k => if u = g then x u (Equiv.swap i j k) else x u k

omit [Nonempty K] in
theorem fixed (g : G) (i j : K) (x : G → K → Bool) :
    flipGroup g i j x = x ↔ x g i = x g j := by
  constructor
  · intro h
    have eq := congrFun (congrFun h g) i
    simpa [flipGroup,eq_comm] using eq
  · intro h
    funext u k
    by_cases a : u = g
    · subst u
      by_cases b : k = i
      · subst k
        simp [flipGroup,h]
      by_cases c : k = j
      · subst k
        simp [flipGroup,h]
      simp [flipGroup,Equiv.swap_apply_of_ne_of_ne b c]
    · simp [flipGroup,a]

/-- Injectivity suffices. This also covers reversible actions of arbitrary order. -/
theorem dichotomy (T : (G → K → Bool) → (G → K → Bool))
    (inj : Function.Injective T)
    (sym : ∀ g i j x, T (flipGroup g i j x) = flipGroup g i j (T x))
    (x : G → K → Bool) (g : G) :
    (T x g = x g) ∨ (T x g = fun k => !(x g k)) := by
  obtain ⟨i⟩ := ‹Nonempty K›
  have eq (j : K) : T x g i = T x g j ↔ x g i = x g j := by
    rw [← fixed, ← fixed, ← sym, inj.eq_iff]
  by_cases h : T x g i = x g i
  · left
    funext j
    have e := eq j
    rw [h] at e
    revert e
    cases x g i <;> cases T x g j <;> cases x g j <;> decide
  · right
    funext j
    have e := eq j
    revert h e
    cases T x g i <;> cases x g i <;> cases T x g j <;> cases x g j <;> decide

/-- For a nonidle intervention preserving an odd comparison in all groups
except one, all hidden signs reverse and every recorded group stays fixed. -/
theorem forced (T : (G → K → Bool) → (G → K → Bool))
    (inj : Function.Injective T)
    (sym : ∀ g i j x, T (flipGroup g i j x) = flipGroup g i j (T x))
    (h : G) (read : (K → Bool) → Bool)
    (odd : ∀ z, read (fun k => !(z k)) ≠ read z)
    (x : G → K → Bool) (move : T x ≠ x)
    (stay : ∀ g, g ≠ h → read (T x g) = read (x g)) :
    (∀ g, g ≠ h → T x g = x g) ∧
    (T x h = fun k => !(x h k)) ∧ read (T x h) ≠ read (x h) := by
  have vis (g) (ne : g ≠ h) : T x g = x g := by
    rcases dichotomy T inj sym x g with a|a
    · exact a
    · exact False.elim (odd (x g) (a ▸ stay g ne))
  refine ⟨vis, ?_⟩
  rcases dichotomy T inj sym x h with a|a
  · exfalso
    apply move
    funext g
    by_cases e : g = h
    · exact e ▸ a
    · exact vis g e
  · exact ⟨a, by rw [a]; exact odd _⟩

theorem odd3 (z : Fin 3 → Bool) :
    xor (xor (!z 0) (!z 1)) (!z 2) ≠ xor (xor (z 0) (z 1)) (z 2) := by
  cases z 0 <;> cases z 1 <;> cases z 2 <;> decide

/-- On a fixed label inside the all-even visible triple, let J count the
visible triples with two negative signs. Compare its conditional laws given
two hidden words whose negative counts differ by two. Same first two moments
and endpoint separation rule out J=2 in either word. -/
theorem no_code (a b : Fin 4 → ℝ)
    (ha : ∀ j, 0 ≤ a j) (_hb : ∀ j, 0 ≤ b j)
    (pa : a 0 + a 1 + a 2 + a 3 = 1)
    (_pb : b 0 + b 1 + b 2 + b 3 = 1)
    (ma : a 1 + 2*a 2 + 3*a 3 = 9/4)
    (mb : b 1 + 2*b 2 + 3*b 3 = 9/4)
    (sq : a 1 + 4*a 2 + 9*a 3 = b 1 + 4*b 2 + 9*b 3)
    (sep : ∀ j : Fin 3, a j.succ = 0 ∨ b j.castSucc = 0) :
    a 2 = 0 ∧ b 2 = 0 := by
  have h3 : a 3 > 0 := by linarith [ha 0, ha 1]
  have h2 : b 2 = 0 := (show a 3 = 0 ∨ b 2 = 0 from sep 2).resolve_left h3.ne'
  refine ⟨?_, h2⟩
  rcases (show a 2 = 0 ∨ b 1 = 0 from sep 1) with e|e
  · exact e
  · linarith [ha 1, ha 2]

#print axioms fixed
#print axioms dichotomy
#print axioms forced
#print axioms odd3
#print axioms no_code
/-- Unconditionally on the same label, the first two protected moments force
a positive probability of J=2. -/
theorem must_two (x : Fin 4 → ℝ)
    (pos : 0 ≤ x 0)
    (p : x 0 + x 1 + x 2 + x 3 = 1)
    (m : x 1 + 2*x 2 + 3*x 3 = 9/4)
    (sq : x 1 + 4*x 2 + 9*x 3 = 45/8) :
    3/8 ≤ x 2 := by linarith

#print axioms must_two

/-- Any conditional code incurs error on each opposite pair of minus-count
classes. Multiplicities of the two classes are 1:3 and 3:1 respectively. -/
theorem error (a b : Fin 4 → ℝ)
    (ha : ∀ j, 0 ≤ a j) (hb : ∀ j, 0 ≤ b j)
    (pa : a 0 + a 1 + a 2 + a 3 = 1)
    (pb : b 0 + b 1 + b 2 + b 3 = 1)
    (ma : a 1 + 2*a 2 + 3*a 3 = 9/4)
    (mb : b 1 + 2*b 2 + 3*b 3 = 9/4)
    (sq : a 1 + 4*a 2 + 9*a 3 = b 1 + 4*b 2 + 9*b 3) :
    1/4 ≤ a 3 ∧
    (a 2 + 3*b 2)/12 ≤ min (a 2) (3*b 1) + min (a 3) (3*b 2) ∧
    (3*a 2 + b 2)/4 ≤ min (3*a 2) (b 1) + min (3*a 3) (b 2) := by
  have l : 1/4 ≤ a 3 := by linarith [ha 0,ha 1]
  have r : b 2 ≤ 3/4 := by linarith [hb 0,hb 1]
  have h : a 2 - b 2 ≤ b 1 := by linarith [ha 1]
  have x : (a 2 - b 2)/12 ≤ min (a 2) (3*b 1) :=
    le_min (by linarith [ha 2,hb 2]) (by linarith [hb 1])
  have y : b 2 / 3 ≤ min (a 3) (3*b 2) :=
    le_min (by linarith) (by linarith [hb 2])
  have z : (3*a 2 - 3*b 2) / 4 ≤ min (3*a 2) (b 1) :=
    le_min (by linarith [ha 2,hb 2]) (by linarith [hb 1])
  refine ⟨l, by linarith, ?_⟩
  rw [min_eq_right (show b 2 ≤ 3*a 3 by linarith)]
  linarith

#print axioms error
end Concealed
