import Selector
namespace Launch
set_option autoImplicit false
variable {X E : Type}
variable (r : X → Nat → Bool) (ok : X → E → Prop)
def same (x y : X) (n : Nat) := ∀ i, i < n → r x i = r y i

-- The table can say "wait" at a prefix. It need only stop on real inputs.
-- No effectiveness is asserted for an arbitrary table on infinitely many prefixes.
def Eventually : Prop :=
  ∃ f : X → Nat → Option E,
    (∀ x y n, same r x y n → f x n = f y n) ∧
    (∀ x n e, f x n = some e → ok x e) ∧
    ∀ x, ∃ n e, f x n = some e

def LocalBlock := ∃ x, ∀ e n, ∃ y, same r x y n ∧ ¬ ok y e

theorem online : Eventually r ok ↔ ¬ LocalBlock r ok := by
  constructor
  · rintro ⟨f,h,s,a⟩ ⟨x,b⟩
    obtain ⟨n,e,t⟩ := a x
    obtain ⟨y,d,g⟩ := b e n
    exact g (s y n e ((h x y n d).symm.trans t))
  · intro no
    classical
    let good := fun x n e => ∀ y, same r x y n → ok y e
    let choose := fun P : E → Prop => if h : ∃ e, P e then some (Classical.choose h) else none
    refine ⟨fun x n => choose (good x n),?_,?_,?_⟩
    · intro x y n a
      apply congrArg choose
      funext e
      apply propext
      exact ⟨fun g z b => g z (fun i hi => (a i hi).trans (b i hi)),
             fun g z b => g z (fun i hi => (a i hi).symm.trans (b i hi))⟩
    · intro x n e b
      by_cases h : ∃ e, good x n e
      · simp only [choose,dite_eq_left h,Option.some.injEq] at b
        rw [←b]
        exact (Classical.choose_spec h) x (fun _ _ => rfl)
      simp [choose,h] at b
    · intro x
      have g : ∃ n e, good x n e := by
        apply Classical.byContradiction
        intro missing
        apply no
        refine ⟨x,fun e n => ?_⟩
        apply Classical.byContradiction
        intro bad
        exact missing ⟨n,e,fun y m => Classical.byContradiction (fun ne => bad ⟨y,m,ne⟩)⟩
      obtain ⟨n,h⟩ := g
      exact ⟨n,Classical.choose h,dite_eq_left h⟩

def pin (x i : Nat) := decide (x = i)
theorem pin_online : Eventually pin parity := by
  rw [online]
  rintro ⟨x,h⟩
  obtain ⟨y,g,b⟩ := h (decide (x%2=1)) (x+1)
  have p := g x (by omega)
  simp [pin] at p
  exact b (by simp [parity,p])

theorem pin_not_finite : ¬ Fits pin parity (fun _ => True) := by
  rw [finite_selector]
  intro no
  apply no
  refine ⟨fun _ => false,fun e n => ?_⟩
  cases e
  · refine ⟨2*n+1,fun i hi => ?_,?_⟩
    · simp [pin,show 2*n+1 ≠ i by omega]
    · simp [parity,show (2*n+1)%2=1 by omega]
  · refine ⟨2*n,fun i hi => ?_,?_⟩
    · simp [pin,show 2*n ≠ i by omega]
    · simp [parity,show (2*n)%2=0 by omega]

theorem tail_not_online : ¬ Eventually tailRead parity := by
  rw [online]
  intro no
  apply no
  refine ⟨0,fun e n => ?_⟩
  cases e
  · refine ⟨2*n+1,fun i hi => ?_,?_⟩
    · simp [tailRead,show ¬2*n+1 ≤ i by omega]
    · simp [parity,show (2*n+1)%2=1 by omega]
  · exact ⟨0,fun _ _ => rfl,by simp [parity]⟩
end Launch
#print axioms Launch.online
#print axioms Launch.pin_online
#print axioms Launch.pin_not_finite
#print axioms Launch.tail_not_online
