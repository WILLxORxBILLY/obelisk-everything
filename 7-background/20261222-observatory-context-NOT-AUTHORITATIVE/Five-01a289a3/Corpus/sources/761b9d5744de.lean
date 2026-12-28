import Obelisk.Recovery

namespace EndOrder
variable {X I A : Type}
def Rec (r : X → A) {B : Type} (t : X → B) :=
  ∃ d : {y // ∃ x, r x = y} → B, ∀ x, d ⟨r x,x,rfl⟩ = t x

variable (p : X → I → Bool → A)
def cut (s : I → Bool) (x : X) := fun i => p x i (s i)
def seen (s : I → Bool) (S : I → Prop) (x : X) := fun i : Subtype S => p x i.val (s i.val)
def both (S : I → Prop) (x : X) := fun i : Subtype S => p x i.val
def closed (s : I → Bool) (S : I → Prop) := Rec (seen p s S) (both p S)

-- Worlds are full assignments of any chosen end from each participant.
def complete := ∀ s, Function.Injective (cut p s) ∧ (∀ r, ∃ z, cut p s z = r)

theorem transfer (h : complete p) (s t : I → Bool) (S : I → Prop)
    (c : closed p s S) : closed p t S := by
  classical
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  obtain ⟨z,hz⟩ := (h s).2 (fun i => if S i then p x i (s i) else p y i (s i))
  have zx : seen p s S z = seen p s S x := by
    funext i
    have z0 := congrFun hz i.val
    simpa only [seen,cut, ite_eq_left i.property] using z0
  have allzx := (Obelisk.recovery_iff_constant_on_fibres _ _).mp c z x zx
  have zy : z = y := by
    apply (h (fun i => if S i then t i else s i)).1
    funext i
    by_cases hi : S i
    · simp only [cut,ite_eq_left hi]
      exact (congrFun (congrFun allzx ⟨i,hi⟩) (t i)).trans (congrFun e ⟨i,hi⟩)
    · simpa only [cut, ite_eq_right hi] using congrFun hz i
  rw [← zy]
  exact allzx.symm

theorem invariant (h : complete p) (s t : I → Bool) (S : I → Prop) :
    closed p s S ↔ closed p t S := ⟨transfer p h s t S,transfer p h t s S⟩

def needs (s : I → Bool) (i j : I) := ∀ S, closed p s S → S j → S i
theorem independent (h : complete p) (s t : I → Bool) (i j : I) :
    needs p s i j ↔ needs p t i j :=
  ⟨fun e S c => e S (transfer p h t s S c),fun e S c => e S (transfer p h s t S c)⟩
theorem chain (s : I → Bool) (i j k : I)
    (a : needs p s i j) (b : needs p s j k) : needs p s i k :=
  fun S c h => a S c (b S c h)

-- Actual strict order in the three-line coupling. Three roles, two ends.
inductive Role | a | b | c
open Role
abbrev V := Bool × Bool × Bool
def triple (v : V) (i : Role) (t : Bool) : Bool :=
  match i with
  | a => v.1
  | b => v.2.1
  | c => xor v.2.2 (t && xor v.1 v.2.1)
def fill (s : Role → Bool) (r : Role → Bool) : V :=
  (r a,r b,xor (r c) (s c && xor (r a) (r b)))
theorem full : complete triple := by
  intro s
  have left (v : V) : fill s (cut triple s v) = v := by
    obtain ⟨a0,b0,c0⟩ := v
    simp [fill,cut,triple]
  constructor
  · intro x y e
    exact (left x).symm.trans ((congrArg (fill s) e).trans (left y))
  · intro r
    refine ⟨fill s r,?_⟩
    funext i
    cases i <;> simp [fill,cut,triple]

theorem strict : ∀ s, needs triple s a c ∧ ¬needs triple s c a := by
  intro s
  rw [independent triple full s (fun _ => false) a c,
      independent triple full s (fun _ => false) c a]
  constructor
  · intro S h hc
    apply Classical.byContradiction
    intro na
    have eq : seen triple (fun _ => false) S (false,false,false) =
        seen triple (fun _ => false) S (true,false,false) := by
      funext ⟨i,hi⟩
      cases i
      · exact (na hi).elim
      · rfl
      · rfl
    have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ eq
    exact Bool.false_ne_true (congrFun (congrFun e ⟨c,hc⟩) true)
  · intro rev
    have cl : closed triple (fun _ => false) (fun i => i=a) := by
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro x y eq
      funext ⟨i,hi⟩ t
      change i = a at hi
      subst i
      exact congrFun eq ⟨a,rfl⟩
    have bad : c = a := rev _ cl rfl
    cases bad

#print axioms invariant
#print axioms independent
#print axioms chain
#print axioms full
#print axioms strict
end EndOrder

namespace EndOrder
abbrev Equation := Bool × Bool
def result (x : Equation) := xor x.1 x.2
theorem equalStatus : ∀ a b c : Bool,
    (xor a b = c ↔ xor b c = a) ∧ (xor a b = c ↔ xor a c = b) := by decide +kernel

theorem pairLoss : ¬Rec result id := by
  intro h
  have e : (false,false) = (true,true) :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (false,false) (true,true) rfl
  cases e

theorem pairMinimum {Z : Type} (z : Equation → Z)
    (h : Rec (fun x => (result x,z x)) id) : z (false,false) ≠ z (true,true) := by
  intro e
  have d : (false,false) = (true,true) :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (false,false) (true,true)
      (Prod.ext rfl e)
  cases d

theorem pairFix : Rec (fun x => (result x,x.1)) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  simp only [Prod.forall]
  decide +kernel
#print axioms equalStatus
#print axioms pairLoss
#print axioms pairMinimum
#print axioms pairFix
end EndOrder
