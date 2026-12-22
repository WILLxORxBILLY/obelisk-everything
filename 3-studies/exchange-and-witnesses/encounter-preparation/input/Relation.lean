import Twist
namespace Physical
open ChangeQuestion Return
set_option autoImplicit false

def B (x y : P) := match y with
  | none => false
  | some i => N.answer i x

variable {S : Type}
structure Other (R : S → S → Bool) : Prop where
  symm : ∀ p q, R p q = R q p
  zero : ∀ p, R p p = false

def separates (R : S → S → Bool) := ∀ p q, (∀ t, R p t = R q t) → p = q
def paired (M : Machine Q S) (s : S) (R : S → S → Bool) (u v : Word) :=
  R (go M s u) (go M s v)

def sourced (M : Machine Q S) (s : S) (R : S → S → Bool) :=
  ∀ i p, M.answer i p = R p (go M s [i])

theorem nativeB : Other B ∧ separates B := by
  refine ⟨⟨?_,?_⟩,?_⟩ <;> simp only [separates,Option.forall] <;> decide +kernel

def combine {A : Type} (R : A → A → Bool) (p q : P × A) :=
  xor (B p.1 q.1) (R p.2 q.2)

theorem both {A : Type} {R : A → A → Bool} (h : Other R) :
    Other (combine R) := by
  constructor
  · intro p q
    unfold combine; rw [nativeB.1.symm p.1 q.1,h.symm p.2 q.2]
  · intro p
    simp [combine,nativeB.1.zero,h.zero]

theorem detects {A : Type} {R : A → A → Bool} (sep : separates R)
    (z : A) (silent : ∀ p, R p z = false) : separates (combine R) := by
  rintro ⟨p,x⟩ ⟨q,y⟩ e
  refine Prod.ext (nativeB.2 p q (fun t => ?_)) (sep x y (fun t => ?_))
  · simpa [combine,silent] using e (t,z)
  · simpa [combine,B] using e (none,t)

theorem twisted : Other (combine B) ∧ separates (combine B) ∧
    sourced Twist.machine Twist.origin (combine B) ∧
    paired Twist.machine Twist.origin (combine B) [0,1] [1,0] = true ∧
    B (state [0,1]) (state [1,0]) = false := by
  refine ⟨both nativeB.1,detects nativeB.2 none (fun _ => rfl),?_,rfl,rfl⟩
  intro i p
  change N.answer i p.1 = xor (N.answer i p.1) false
  simp

theorem unseen : Other (fun p q : Twist.T => B p.1 q.1) ∧
    sourced Twist.machine Twist.origin (fun p q => B p.1 q.1) ∧
    ∀ u v, paired Twist.machine Twist.origin (fun p q => B p.1 q.1) u v =
      B (state u) (state v) := by
  exact ⟨⟨fun _ _ => nativeB.1.symm _ _,fun _ => nativeB.1.zero _⟩,fun _ _ => rfl,
    fun u v => by simp [paired,Twist.path,state,Twist.origin]⟩

theorem all_pairs (M : Machine Q S) (s : S) (R : S → S → Bool)
    (reach : live M s) (sep : separates R)
    (eq : ∀ u v, paired M s R u v = B (state u) (state v)) :
    ∀ u v, meet M s u v ↔ state u = state v := by
  intro u v
  constructor
  · intro h
    apply nativeB.2
    intro p
    rw [← base p,← eq,← eq]
    unfold paired; rw [show go M s u = go M s v from h]
  · intro h
    apply sep
    intro p
    obtain ⟨w,rfl⟩ := reach p
    exact (eq u w).trans (by rw [h,← eq]; rfl)

end Physical
#print axioms Physical.nativeB
#print axioms Physical.both
#print axioms Physical.detects
#print axioms Physical.twisted
#print axioms Physical.unseen
#print axioms Physical.all_pairs
