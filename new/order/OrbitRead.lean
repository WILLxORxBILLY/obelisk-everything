import Consequences

open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace OrbitRead
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (U : P n → P n)
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile

-- Inside a program the supplied composite U may be applied as a whole.
-- Its internal actors, arbitrary probes, and coordinate inspection are excluded.
inductive Query where
  | target | actor
  | plus (u v : Query)
  | move (u : Query)
  | turn (u v : Query)
  | produce (u v : Query)

def eval (x a : P n) : Query → P n
  | .target => x
  | .actor => a
  | .plus u v => eval x a u +ₒ eval x a v
  | .move u => U (eval x a u)
  | .turn u v => T (eval x a u) (eval x a v)
  | .produce u v => F (eval x a u) (eval x a v)

def Blind (x a : P n) := ∀ u v,
  B (eval D U x a u) (eval D U x a v) =
  B (eval D U x (a +ₒ x) u) (eval D U x (a +ₒ x) v)

def power : Nat → P n → P n
  | 0 => id
  | i+1 => fun x => U (power i x)

local notation "M" => power U

def Flat (x a : P n) := ∀ i,
  B x (M i x) = false ∧ B x (M i a) = B a (M i x)

-- Subjects fed through the same orbit and fusion operations.
inductive Rel (x a : P n) : P n → P n → Prop where
  | target : Rel x a x x
  | actor : Rel x a a (a +ₒ x)
  | plus {u u' v v'} : Rel x a u u' → Rel x a v v' → Rel x a (u +ₒ v) (u' +ₒ v')
  | move {u u'} : Rel x a u u' → Rel x a (U u) (U u')

def Agree (u u' v v' : P n) :=
  ∀ i j, B (M i u) (M j v) = B (M i u') (M j v')

theorem power_keeps (k : Keeps D U) (i) : Keeps D (M i) := by
  induction i with
  | zero => intro x y; rfl
  | succ i ih => exact fun x y => (k _ _).trans (ih x y)

theorem advance (i) (x) : M i (U x) = M (i+1) x := by
  induction i with
  | zero => rfl
  | succ i ih => exact congrArg U ih

variable {x a u u' v v' w w' : P n}
include sym

theorem reverse (e : Agree D U u u' v v') : Agree D U v v' u u' := by
  intro i j
  rw [pairD_symm D sym (M i v),e j i,pairD_symm D sym (M j u')]

theorem add (k : Keeps D U) (e : Agree D U u u' v v') (f : Agree D U w w' v v') :
    Agree D U (u +ₒ w) (u' +ₒ w') v v' := by
  intro i j
  have lin := linear D sym (power_keeps D U k i)
  rw [side D sym (lin u w),side D sym (lin u' w'),Routing.add,Routing.add,e i j,f i j]

omit sym in
theorem next (e : Agree D U u u' v v') : Agree D U (U u) (U u') v v' := by
  intro i j
  rw [advance,advance];exact e _ _

theorem extend (k : Keeps D U) (e : Agree D U x x v v') (f : Agree D U a (a +ₒ x) v v')
    (h : Rel U x a u u') : Agree D U u u' v v' := by
  induction h with
  | target => exact e
  | actor => exact f
  | plus _ _ i j => exact add D sym U k i j
  | move _ i => exact next D U i

theorem lift_flat (k : Keeps D U) (h : Flat D U x a) (i j : Nat) :
    B (M i x) (M j x) = false ∧ B (M i x) (M j a) = B (M i a) (M j x) := by
  induction i generalizing j with
  | zero => exact h j
  | succ i ih =>
    cases j with
    | zero =>
      have e := h (i+1)
      change B _ x = false ∧ B _ a = B _ x
      rw [pairD_symm D sym _ x,pairD_symm D sym _ a,pairD_symm D sym (M (i+1) a) x]
      exact ⟨e.1,e.2.symm⟩
    | succ j =>
      rw [power,power,k,k,k]
      exact ih j

theorem aligned (k : Keeps D U) (h : Flat D U x a)
    (e : Rel U x a u u') (f : Rel U x a v v') : B u v = B u' v' := by
  have r : Agree D U x x x x := fun _ _ => rfl
  have lin (i : Nat) := linear D sym (power_keeps D U k i) a x
  have s : Agree D U x x a (a +ₒ x) := by
    intro i j
    rw [lin j,Routing.addR,(lift_flat D sym U k h i j).1,Bool.xor_false]
  have t : Agree D U a (a +ₒ x) a (a +ₒ x) := by
    intro i j
    obtain ⟨l,m⟩ := lift_flat D sym U k h i j
    rw [side D sym (lin i),lin j,Routing.add,Routing.addR,Routing.addR,l,m,Bool.xor_false]
    cases B (M i a) (M j a) <;> cases B (M i a) (M j x) <;> rfl
  exact extend D sym U k (reverse D sym U (extend D sym U k r (reverse D sym U s) f))
    (reverse D sym U (extend D sym U k s t f)) e 0 0

theorem expressions (k : Keeps D U) (h : Flat D U x a) (p : Query) :
    Rel U x a (eval D U x a p) (eval D U x (a +ₒ x) p) := by
  induction p with
  | actor => exact .actor
  | target => exact .target
  | plus _ _ i j => exact .plus i j
  | move _ i => exact .move i
  | turn _ _ i j =>
    simp only [eval,turnProfile,aligned D sym U k h i j]
    split
    · exact .plus j i
    · exact j
  | produce _ _ i j =>
    simp only [eval,produceProfile,aligned D sym U k h i j]
    split
    · exact .plus i j
    · have e : x +ₒ x = (fun _ : Fin n => false) := by funext; simp [otherProfile]
      rw [← e]
      exact .plus .target .target

def iter (p : Query) : Nat → Query
  | 0 => p
  | i+1 => .move (iter p i)

omit sym in
theorem iter_eval (x a : P n) (p : Query) (i : Nat) :
    eval D U x a (iter p i) = M i (eval D U x a p) := by
  induction i with
  | zero => rfl
  | succ i ih => exact congrArg U ih

-- Two scalar tests per lag settle all finite comparison expressions.
theorem exact (k : Keeps D U) : Blind D U x a ↔ Flat D U x a := by
  refine ⟨fun b i => ?_,fun h p q =>
    aligned D sym U k h (expressions D sym U k h p) (expressions D sym U k h q)⟩
  have t := b .actor (iter .target i)
  have s := b .actor (iter .actor i)
  simp only [iter_eval,eval,Routing.add] at t s
  have l := linear D sym (power_keeps D U k i) a x
  rw [l,l,Routing.addR,Routing.addR] at s
  have logic : ∀ a b c d : Bool, b = xor b d → a = xor (xor a b) (xor c d) →
      d = false ∧ c = b := by decide
  exact logic _ _ _ _ t s
end OrbitRead
#print axioms OrbitRead.power_keeps
#print axioms OrbitRead.advance
#print axioms OrbitRead.reverse
#print axioms OrbitRead.add
#print axioms OrbitRead.next
#print axioms OrbitRead.extend
#print axioms OrbitRead.lift_flat
#print axioms OrbitRead.aligned
#print axioms OrbitRead.expressions
#print axioms OrbitRead.iter_eval
#print axioms OrbitRead.exact
