import Std
namespace Center
variable {X : Type}
abbrev Wire (X : Type) := X → Bool
abbrev Bank (X : Type) := Wire X → Prop
def c (o : X) (f : Wire X) : Wire X := fun x => xor (f x) (f o)
def prod (f g : Wire X) : Wire X := fun x => f x && g x
inductive Free (P : Bank X) (allow : Bool) : Wire X → Prop
| base {f} : P f → Free P allow f
| zero : Free P allow (fun _ => false)
| one : allow = true → Free P allow (fun _ => true)
| add {f g} : Free P allow f → Free P allow g → Free P allow (fun x => xor (f x) (g x))
def extend (P : Bank X) (w : Wire X) : Bank X := fun f => P f ∨ f = w
inductive Circuit (a : Bool) (T : Bank X) : Nat → Bank X → Prop
| done {P} : (∀ f, T f → Free P a f) → Circuit a T 0 P
| gate {n P f g} : Free P a f → Free P a g →
    Circuit a T n (extend P (prod f g)) → Circuit a T (n+1) P
variable {P Q T : Bank X} {f g : Wire X}
theorem free_map (h : Free P false f) (w : Wire X) : Free (extend P w) false f := by
  induction h with
  | base b => exact .base (.inl b)
  | zero => exact .zero
  | one e => contradiction
  | add _ _ i j => exact .add i j
theorem move (o : X) (b : ∀ u, P u → Free Q false (c o u))
    (h : Free P true f) : Free Q false (c o f) := by
  induction h with
  | base s => exact b _ s
  | zero => exact .zero
  | one _ => exact .zero
  | @add f g _ _ i j =>
    have e : c o (fun x => xor (f x) (g x)) = fun x => xor (c o f x) (c o g x) := by
      funext x
      simp only [c]
      cases f x <;> cases f o <;> cases g x <;> cases g o <;> rfl
    rw [e]
    exact .add i j
theorem scale (b : Bool) (h : Free Q false f) : Free Q false (fun x => b && f x) := by
  cases b
  · exact .zero
  · simpa using h
theorem step (o : X) (i : Free Q false (c o f)) (j : Free Q false (c o g)) :
    Free (extend Q (prod (c o f) (c o g))) false (c o (prod f g)) := by
  have e : c o (prod f g) = fun x => xor (prod (c o f) (c o g) x)
      (xor (f o && c o g x) (g o && c o f x)) := by
    funext x
    simp only [c, prod]
    cases f x <;> cases f o <;> cases g x <;> cases g o <;> rfl
  rw [e]
  exact .add (.base (.inr rfl)) (.add (scale _ (free_map j _)) (scale _ (free_map i _)))
theorem eliminate (o : X) {n : Nat} (h : Circuit true T n P)
    (out : ∀ f, T f → f o = false) (b : ∀ u, P u → Free Q false (c o u)) :
    Circuit false T n Q := by
  induction h generalizing Q with
  | done h =>
    apply Circuit.done
    intro f hf
    have e : c o f = f := by funext x; simp [c,out f hf]
    exact e ▸ move o b (h f hf)
  | gate i j _ ih =>
    apply Circuit.gate (move o b i) (move o b j)
    apply ih
    intro u hu
    rcases hu with s | rfl
    · exact free_map (b u s) _
    · exact step o (move o b i) (move o b j)
#print axioms eliminate
end Center
