import Protected
import Cube

namespace Passage
open ForkBeal
set_option autoImplicit false
variable {X I : Type} [Fintype X] {A B : Bank X} {g h : X → K}
         {u v : Wire X} {d s : Nat}

def value (b : Bool) : K := if b then 1 else 0
def cut (g : X → K) (u : Wire X) : X → K := fun x => g x * value (u x)

/-- Every product of at most d available wires has zero parity under g.
    The empty product is included. -/
def Silent (A : Bank X) : Nat → (X → K) → Prop
  | 0, g => (∑ x, g x) = 0
  | d+1, g => (∑ x, g x) = 0 ∧ ∀ a, A a → Silent A d (cut g a)

omit [Fintype X] in
theorem swaps (g : X → K) (u v : Wire X) :
    cut (cut g u) v = cut (cut g v) u := by
  funext x; exact mul_right_comm _ _ _

omit [Fintype X] in
theorem twice (g : X → K) (u : Wire X) : cut (cut g u) u = cut g u := by
  funext x; cases h : u x <;> simp [cut,h,value]

omit [Fintype X] in
theorem pairCut (g : X → K) (u v : Wire X) :
    cut g (change u v) = cut (cut g u) v := by
  funext x
  cases a : u x <;> cases b : v x <;> simp [cut,change,value,a,b]

theorem reduce (p : Silent A (d+1) g) : Silent A d g := by
  induction d generalizing g with
  | zero => exact p.1
  | succ d ih => exact ⟨p.1,fun u a => ih (p.2 u a)⟩

theorem restrict (ab : ∀ u, B u → A u) (p : Silent A d g) : Silent B d g := by
  induction d generalizing g with
  | zero => exact p
  | succ d ih => exact ⟨p.1,fun u a => ih (p.2 u (ab u a))⟩

theorem addSilent (p : Silent A d g) (q : Silent A d h) :
    Silent A d (fun x => g x + h x) := by
  induction d generalizing g h with
  | zero =>
    simp only [Silent,Finset.sum_add_distrib] at *
    rw [p,q,zero_add]
  | succ d ih =>
    refine ⟨by rw [Finset.sum_add_distrib,p.1,q.1,zero_add],?_⟩
    intro a m
    have z := ih (p.2 a m) (q.2 a m)
    unfold cut; simpa only [cut,add_mul] using z

theorem emptySilent (A : Bank X) (d : Nat) : Silent A d (fun _ => 0) := by
  induction d with
  | zero => simp [Silent]
  | succ d ih =>
    refine ⟨by simp,fun a _ => ?_⟩
    unfold cut; simpa only [zero_mul] using ih

theorem cutFree (p : Silent A (d+1) g) (a : Free A u) : Silent A d (cut g u) := by
  induction a with
  | raw m => exact p.2 _ m
  | bit b =>
    cases b
    · unfold cut; simpa only [value,Bool.false_eq_true,↓reduceIte,mul_zero] using emptySilent A d
    · unfold cut; simpa only [value,↓reduceIte,mul_one] using reduce p
  | @other u v _ _ l r =>
    have e (i j : Bool) : value (i ^^ j) = value i + value j := by decide +revert
    unfold cut; simpa only [cut,e,mul_add] using addSilent l r

theorem expose (ab : ∀ a, B a → Free A a) (p : Silent A d g) : Silent B d g := by
  induction d generalizing g with
  | zero => exact p
  | succ d ih => exact ⟨p.1,fun a m => ih (cutFree p (ab a m))⟩

theorem appendIff (A : Bank X) (d : Nat) (g : X → K) (w : Wire X) :
    Silent (adjoin A w) (d+1) g ↔ Silent A (d+1) g ∧ Silent A d (cut g w) := by
  constructor
  · intro p
    have inc : ∀ a, A a → adjoin A w a := fun _ h => .inl h
    exact ⟨restrict inc p,restrict inc (p.2 w (.inr rfl))⟩
  · induction d generalizing g with
    | zero =>
      rintro ⟨p,q⟩
      refine ⟨p.1,?_⟩
      rintro a (h|rfl)
      · exact p.2 _ h
      · exact q
    | succ d ih =>
      rintro ⟨p,q⟩
      refine ⟨p.1,?_⟩
      rintro a (h|rfl)
      · apply ih
        exact ⟨p.2 _ h,by rw [swaps];exact q.2 _ h⟩
      · apply ih
        exact ⟨q,by rw [twice];exact reduce q⟩

theorem gateIff (A : Bank X) (d : Nat) (g : X → K) (u v : Wire X) :
    Silent (adjoin A (change u v)) (d+1) g ↔
    Silent A (d+1) g ∧ Silent A d (cut (cut g u) v) := by rw [appendIff,pairCut]

theorem step (p : Silent A (d+1) g) (a : Free A u) (b : Free A v) :
    Silent (adjoin A (change u v)) d g := by
  cases d with
  | zero => exact p.1
  | succ d => exact (gateIff ..).mpr ⟨reduce p,cutFree (cutFree p a) b⟩

theorem shared {O : I → Wire X} (prog : Can A s O)
    (p : Silent A (d+s) g) : Silent (fun u => ∃ i, O i = u) d g := by
  induction prog with
  | done m =>
    refine expose ?_ p
    rintro _ ⟨i,rfl⟩
    exact m i
  | pay a b _ ih => exact ih (step p a b)

theorem split (g : X → K) (v : Wire X) :
    (∑ x, cut g (fun x => !(v x)) x) + (∑ x, cut g v x) = ∑ x, g x := by
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  cases e : v x <;> simp [cut,value,e]

#print axioms swaps
#print axioms twice
#print axioms cutFree
#print axioms appendIff
#print axioms gateIff
#print axioms step
#print axioms shared
#print axioms split
end Passage
