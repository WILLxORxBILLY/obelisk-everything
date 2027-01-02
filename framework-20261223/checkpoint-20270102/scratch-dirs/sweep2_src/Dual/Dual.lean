import Obelisk
namespace Dual
variable {X I : Type} [DecidableEq I]

def linear (add : X → X → X) (f : X → Bool) :=
  ∀ x y, f (add x y) = (f x != f y)
def picks (v : I → X) (a : I) (f : X → Bool) :=
  ∀ i, f (v i) = decide (a = i)
def separates (add : X → X → X) (v : I → X) :=
  ∀ f g, linear add f → linear add g → (∀ i, f (v i) = g (v i)) → f = g
def exchange (add : X → X → X) (v : I → X) (a b : I) (i : I) :=
  if i = b then add (v b) (v a) else v i
def mix (f g : X → Bool) (x : X) := f x != g x

theorem unique {add : X → X → X} {v : I → X} {a : I} {f g : X → Bool}
    (h : separates add v) (lf : linear add f) (lg : linear add g)
    (p : picks v a f) (q : picks v a g) : f = g :=
  h f g lf lg (fun i => (p i).trans (q i).symm)

theorem linearMix {add : X → X → X} {f g : X → Bool}
    (lf : linear add f) (lg : linear add g) : linear add (mix f g) := by
  intro x y
  unfold mix
  rw [lf, lg]
  cases f x <;> cases f y <;> cases g x <;> cases g y <;> decide

theorem update {add : X → X → X} {v : I → X} {a b : I} {f g : X → Bool}
    (ne : a ≠ b) (lf : linear add f) (lg : linear add g)
    (p : picks v a f) (q : picks v b g) :
    picks (exchange add v a b) a (mix f g) ∧
    picks (exchange add v a b) b g ∧
    exchange add v a b a = v a ∧ exchange add v a b b ≠ v b ∧ mix f g ≠ f := by
  unfold linear at lf lg
  unfold picks at p q
  have rev := Ne.symm ne
  refine ⟨?_,?_,by simp [exchange,ne],?_,?_⟩
  · intro i
    by_cases e : i = b
    · subst i
      simp [exchange,mix,lf,lg,p,q,ne,rev]
    · simp [exchange,mix,p,q,e,Ne.symm e]
  · intro i
    by_cases e : i = b
    · subst i
      simp [exchange,lg,q,rev]
    · simp [exchange,e,q]
  · intro h
    have bad := congrArg f h
    simp [exchange,lf,p,ne] at bad
  · intro h
    have bad := congrFun h (v b)
    simp [mix,p,q,ne] at bad

-- The new actor functional stays a coordinate through every
-- intervening action by a different participant.
theorem persists {add : X → X → X} {v : I → X} {a c d : I} {f : X → Bool}
    (h : a ≠ c) (lf : linear add f) (p : picks v a f) :
    picks (exchange add v c d) a f := by
  unfold linear at lf
  unfold picks at p
  intro i
  by_cases e : i = d
  · subst i
    simp [exchange,lf,p,h]
  · simp [exchange,e,p]

-- No functional represented by this comparison can isolate slot 2 in v3:
-- the XOR of the picked rows 0,1,2,6 is the silent mask 69.
def profiles : List Nat := [98,29,218,134,38,209,165,108]
def hasInternal (x : Nat) :=
  (List.range 8).all fun i =>
    ((List.range 8).foldl (fun z j => z != (x.testBit j &&
      (profiles.getD i 0).testBit j)) false) == (i == 2)
theorem noInternal : ((List.range 256).any hasInternal) = false := by decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms unique
#print axioms linearMix
#print axioms update
#print axioms persists
#print axioms noInternal
end Dual
