import Obelisk.Recovery
import Cross
namespace Feedback
open Cross (Rec)
abbrev V := Bool × Bool × Bool
def a (x : V) := x.1
def b (x : V) := x.2.1
def s (x : V) := x.2.2
def T (x : V) : V :=
  (xor (a x) (s x && b x), xor (b x) ((!s x) && a x), s x)
def rel (x : Cross.V) : V :=
  (xor x.1 x.2.2.2,xor x.2.1 x.2.2.2,xor x.2.2.1 x.2.2.2)
theorem bridge : ∀ x, rel (Cross.pick (true,true,true,true) x) = T (rel x) := by
  simp only [Prod.forall]; decide +kernel

def K (x : V) : V := (a x,b x,xor (s x) (xor (a x) (b x)))
def F (x : V) := K (T x)
def cut (m x : V) : V :=
  (if a m then a (F x) else a x, if b m then b (F x) else b x,
   if s m then s (F x) else s x)
def flip (x : V) : V := (!a x,!b x,!s x)
def lo : V := (false,false,false)
def hi := flip lo
def H (x : V) := if s x then b x else a x
def naive (x : V) : V := (a (T x),b (T x),xor (s x) (H x))
theorem directFails : ¬ Rec naive id ∧ Rec (fun x => (naive x,s x)) id := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]; simp only [Prod.forall]; decide +kernel

theorem dynamics : ∀ x, T (T x) = x ∧ K (K x) = x ∧ T (K (F x)) = x ∧
    F (F (F x)) = x ∧ K (F (K x)) = F (F x) ∧
    (F x = x ↔ a x = false ∧ b x = false) := by
  simp only [Prod.forall]; decide +kernel

set_option maxHeartbeats 3000000
theorem cuts : ∀ m, (Rec (cut m) id ↔ s m = false ∨ (a m = true ∧ b m = true)) ∧
    Rec (fun x => (cut m x,s x)) id := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]; simp only [Prod.forall]; decide +kernel

def paired (m : V) := Rec (cut m) id ∧ Rec (cut (flip m)) id
def good (m : V) := s m = false ∨ (a m = true ∧ b m = true)
instance (m : V) : Decidable (good m) := by unfold good; infer_instance
def neighbors (m : V) : Nat :=
  (if good (!a m,b m,s m) then 1 else 0) +
  (if good (a m,!b m,s m) then 1 else 0) +
  (if good (a m,b m,!s m) then 1 else 0)
theorem orientation : ∀ m, paired m ↔
    (m = lo ∧ neighbors m = 2) ∨ (m = hi ∧ neighbors m = 1) := by
  have h : ∀ m, Rec (cut m) id ↔ good m := fun m => (cuts m).1
  simp only [paired,h,Prod.forall]; decide +kernel

theorem necessary {Z : Type} (r : V → V) (bad : ¬Rec r id) (z : V → Z)
    (ok : Rec (fun x => (r x,z x)) id) : ∃ x y, r x = r y ∧ z x ≠ z y := by
  classical
  apply Classical.byContradiction
  intro h
  apply bad
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok x y
  exact Prod.ext e (Classical.byContradiction fun n => h ⟨x,y,e,n⟩)

def rule (f : V → Bool) (x : V) : V := (a (T x),b (T x),xor (s x) (f x))
def mix (f : V → Bool) (m x : V) : V :=
  (a (cut m x),b (cut m x),if s m then s (rule f x) else s x)
def J (x : V) : V := (a x,b x,!s x)
def R (x : V) := T (J (T x))
theorem endpoint (f : V → Bool) :
    Rec (rule f) id ↔ ∀ x, f x = f (R x) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok x
    by_cases e : f x = f (R x)
    · exact e
    have h : ∀ x p q, p ≠ q → x ≠ R x ∧
        (a (T x),b (T x),xor (s x) p) =
        (a (T (R x)),b (T (R x)),xor (s (R x)) q) := by
      simp only [Prod.forall]; decide +kernel
    exact False.elim ((h x _ _ e).1 (ok x (R x) (h x _ _ e).2))
  · intro h x y e
    have k : ∀ x y p q, (a (T x),b (T x),xor (s x) p) =
        (a (T y),b (T y),xor (s y) q) → x = y ∨ (y = R x ∧ p ≠ q) := by
      simp only [Prod.forall]; decide +kernel
    rcases k x y (f x) (f y) e with r | ⟨r,n⟩
    · exact r
    · exact False.elim (n (r.symm ▸ h x : f x = f y))

def policy (u v : Bool) (x : V) := if a x || b x then v else u
theorem rigidity (f : V → Bool) :
    (∀ m, Rec (mix f m) id) ↔ ∃ u v, f = policy u v := by
  constructor
  · intro h
    have hR := (endpoint f).mp (h hi)
    have hJ : ∀ x, f x = f (J x) := by
      intro x
      have k : ∀ x p q, p ≠ q → x ≠ J x ∧
          (a x,b x,xor (s x) p) = (a (J x),b (J x),xor (s (J x)) q) := by
        simp only [Prod.forall]; decide +kernel
      apply Classical.byContradiction
      intro n
      exact (k x _ _ n).1 ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
        (h (false,false,true)) x (J x) (k x _ _ n).2)
    let z : V := (false,true,false)
    refine ⟨f lo,f z,?_⟩
    have path : ∀ x, (if a x || b x then z else lo) = x ∨
        (if a x || b x then z else lo) = J x ∨
        (if a x || b x then z else lo) = R x ∨
        (if a x || b x then z else lo) = J (R x) ∨
        (if a x || b x then z else lo) = R (J x) ∨
        (if a x || b x then z else lo) = R (J (R x)) := by
      simp only [Prod.forall]; decide +kernel
    funext x
    unfold policy
    rw [← apply_ite f]
    rcases path x with e|e|e|e|e|e <;> rw [e]
    · exact hJ x
    · exact hR x
    · exact (hR x).trans (hJ _)
    · exact (hJ x).trans (hR _)
    · exact (hR x).trans ((hJ _).trans (hR _))
  · rintro ⟨u,v,rfl⟩
    revert u v
    simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
    simp only [Prod.forall]; decide +kernel

theorem frozen (f : V → Bool) (h : ∀ m, Rec (mix f m) id) :
    ∀ x, f (rule f x) = f x := by
  obtain ⟨u,v,rfl⟩ := (rigidity f).mp h
  clear h
  revert u v
  simp only [Prod.forall]; decide +kernel

#print axioms bridge
#print axioms directFails
#print axioms dynamics
#print axioms cuts
#print axioms orientation
#print axioms necessary
#print axioms endpoint
#print axioms rigidity
#print axioms frozen
end Feedback

namespace Feedback
open Cross (Rec)
def mirror (x : V) : V := (b x,a x,!s x)
def symmetricTable (u v w : Bool) (x : V) : Bool :=
  if a (T x) then (if b (T x) then w else v) else (if b (T x) then v else u)
theorem tables (f : V → Bool) (ok : Rec (rule f) id)
    (sym : ∀ x, f (mirror x) = f x) : ∃ u v w, f = symmetricTable u v w := by
  let p (i j : Bool) : V := T (i,j,false)
  refine ⟨f (p false false),f (p false true),f (p true true),?_⟩
  let rep (x : V) := p (a (T x) && b (T x)) (a (T x) || b (T x))
  have path : ∀ x, rep x = x ∨ rep x = R x ∨ rep x = mirror x ∨ rep x = R (mirror x) := by
    simp only [Prod.forall]; decide +kernel
  have r := (endpoint f).mp ok
  funext x
  have e : f x = f (rep x) := by
    rcases path x with h|h|h|h <;> rw [h]
    · exact r x
    · exact (sym x).symm
    · exact (sym x).symm.trans (r _)
  rw [e]
  unfold rep symmetricTable
  cases a (T x) <;> cases b (T x) <;> rfl

set_option maxHeartbeats 5000000
theorem dichotomy (f : V → Bool) (ok : Rec (rule f) id)
    (sym : ∀ x, f (mirror x) = f x) :
    (∀ x, f (rule f x) = f x) ∧ (∀ m, Rec (mix f m) id) ∨
    (∃ x, f (rule f x) ≠ f x) ∧ (∀ m, Rec (mix f m) id ↔ good m) := by
  obtain ⟨u,v,w,rfl⟩ := tables f ok sym
  clear ok sym
  revert u v w
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  simp only [Prod.forall,Prod.exists]; decide +kernel

theorem unique (f : V → Bool) (ok : Rec (rule f) id)
    (sym : ∀ x, f (mirror x) = f x)
    (quiet : ∀ x, a (T x) = b (T x) → f x = false)
    (active : ∃ x, f x = true) : rule f = F := by
  obtain ⟨u,v,w,rfl⟩ := tables f ok sym
  clear ok sym
  suffices ∀ x, rule (symmetricTable u v w) x = F x from funext this
  revert u v w
  simp only [Prod.forall,Prod.exists]; decide +kernel

theorem actual : ∃ f, rule f = F ∧ Rec (rule f) id ∧
    (∀ x, f (mirror x) = f x) ∧ (∃ x, f (rule f x) ≠ f x) := by
  refine ⟨symmetricTable false true false,funext ?_,?_⟩
  · simp only [Prod.forall]; decide +kernel
  · simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
    simp only [Prod.forall,Prod.exists]; decide +kernel
#print axioms tables
#print axioms dichotomy
#print axioms unique
#print axioms actual
end Feedback

namespace Feedback
open Cross (Rec)
def one (x y : V) := y = (!a x,b x,s x) ∨ y = (a x,!b x,s x) ∨ y = (a x,b x,!s x)
theorem paths : ∀ p q, (one lo p ∧ one p q ∧ one q hi ∧ Rec (cut p) id ∧ Rec (cut q) id) ↔
    ((p = (true,false,false) ∨ p = (false,true,false)) ∧ q = (true,true,false)) := by
  have h : ∀ m, Rec (cut m) id ↔ good m := fun m => (cuts m).1
  simp only [h,one,good,Prod.forall]; set_option synthInstance.maxSize 4096 in decide +kernel

theorem monotone {Y : Type} (le : Y → Y → Prop)
    (trans : ∀ i j k, le i j → le j k → le i k)
    (anti : ∀ i j, le i j → le j i → i = j)
    (g : V → Y) (h : ∀ x, le (g x) (g (F x))) (x : V) : g x = g (F x) := by
  apply anti _ _ (h x)
  have e := trans _ _ _ (h (F x)) (h (F (F x)))
  rw [(dynamics x).2.2.2.1] at e
  exact e
#print axioms paths
#print axioms monotone
end Feedback
