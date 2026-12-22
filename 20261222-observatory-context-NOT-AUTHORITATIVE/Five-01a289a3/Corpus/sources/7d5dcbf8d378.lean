import ReversibleCost

/-! Use the existing active-otherness test on the two visible values
across one write. Equivalently it compares the old value with the
incoming translation. Only positive commands are allowed in a route.
No observer, clock, parity law or choice of transport is assumed. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def key (a : Key) : V := if a = 0 then 1 else if a = 1 then 2 else 3
def hit (m : Machine) (a : Key) (x : X) := Two.chi x.1 (step m a x).1
def active (a : V) := a != 0

theorem projection (m : Machine) (a : Key) (x : X) :
    (step m a x).1 = xor x.1 (key a) := visible _ _ _

theorem local_rule (m : Machine) (a : Key) (x : X) :
    hit m a x = Two.chi x.1 (key a) ∧
    hit m a x = Two.pairing x.1 (key a) ∧
    hit m a x = Two.chi (step m a x).1 x.1 ∧
    (hit m a x = false ↔ x.1 = 0 ∨ (step m a x).1 = 0) ∧
    hit m a x = (true ^^ active x.1 ^^ active (step m a x).1) := by
  unfold hit
  rw [projection]
  generalize x.1 = p
  revert a p; decide +kernel

def Quiet (m : Machine) (x : X) : Path → Prop
  | [] => True
  | a::w => Quiet m x w ∧ hit m a (act m w x) = false
def Route (m : Machine) (x y : X) (n : Nat) :=
  ∃ w, w.length ≤ n ∧ Quiet m x w ∧ act m w x = y

theorem quiet_append (m : Machine) (x : X) (u v : Path) :
    Quiet m x (u ++ v) ↔ Quiet m x v ∧ Quiet m (act m v x) u := by
  induction u with
  | nil => simp [Quiet]
  | cons a u ih =>
    simp only [List.cons_append,Quiet,ih,and_assoc,act,Auxiliary.at_append]

theorem Route.chain {n k : Nat} (p : Route m x y n) (q : Route m y z k) :
    Route m x z (n+k) := by
  obtain ⟨u,l,a,rfl⟩ := p
  obtain ⟨v,f,b,rfl⟩ := q
  exact ⟨v++u,by rw [List.length_append]; omega,(quiet_append _ _ _ _).mpr ⟨a,b⟩,
    Auxiliary.at_append _ _ _ _⟩

theorem still (m : Machine) (x : X) (n) : Route m x x n := ⟨[],Nat.zero_le _,trivial,rfl⟩

theorem edge (m : Machine) (a : Key) (x : X) (h : x.1 = 0 ∨ (step m a x).1 = 0) :
    Route m x (step m a x) 1 :=
  ⟨[a],Nat.le_refl _,⟨trivial,(local_rule m a x).2.2.2.1.mpr h⟩,rfl⟩

theorem hubs (m : Machine) (x : X) :
    (∃ y : X, y.1 = 0 ∧ Route m x y 1) ∧ (∃ z : X, z.1 = 0 ∧ Route m z x 1) := by
  by_cases e : x.1 = 0
  · exact ⟨⟨x,e,still _ _ _⟩,x,e,still _ _ _⟩
  obtain ⟨a,h⟩ := (by decide : ∀ t : V, t ≠ 0 → ∃ a, key a = t) _ e
  have q : (step m a x).1 = 0 := by
    rw [projection,h]
    exact (by decide : ∀ b : V, xor b b = 0) _
  refine ⟨⟨_,q,edge m a _ (.inr q)⟩,?_⟩
  obtain ⟨z,l⟩ := letterOn m a x
  have k := congrArg Prod.fst l
  rw [projection,h] at k
  have o := (by decide : ∀ s t : V, xor s t = t → s = 0) _ _ k
  exact ⟨z,o,l ▸ edge m a z (.inl o)⟩

theorem repeat_route (m : Machine) (a : Key) (e : x.1 = 0) :
    Route m x (step m a (step m a x)) 2 :=
  (edge m a x (.inl e)).chain (edge m a _ (.inr ((closedSq m a x).trans e)))

#print axioms projection
#print axioms local_rule
#print axioms quiet_append
#print axioms Route.chain
#print axioms still
#print axioms edge
#print axioms hubs
#print axioms repeat_route
end TwistStudy.Memory.React.Formation
