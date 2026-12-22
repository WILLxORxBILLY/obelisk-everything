import MediationCover

/-! Equivariant coarse graining of supports. Retyping the coarse
support may use any compatible scalar phases. -/
namespace Med
open Cross Cross.Phases Junction Lean.Grind
variable {M : Type} [IntModule M] (S : Scale M) {t : Fin 2} (B : Box t) (s r : Bool)
variable {X Y : Type} (T : X → X) (U : Y → Y) (p : X → Y)

theorem erase (a : Fourth T) (o : ∀ y, ∃ x, p x = y)
    (k : ∀ x, p (T x) = U (p x)) :
    Allowed S B s r U ↔ t = 0 ∨ ∀ x, p (T x) ≠ p x := by
  have h : Fourth U := by
    intro y
    obtain ⟨x,rfl⟩ := o y
    rw [← k,← k,← k,← k,a]
  rw [support S B s r U h]
  have v : (∀ y, U y ≠ y) ↔ ∀ x, p (T x) ≠ p x := by
    constructor
    · intro z x
      rw [k]
      exact z _
    · intro z y
      obtain ⟨x,rfl⟩ := o y
      rw [← k]
      exact z x
  rw [v]

def ClosedUnderImages :=
  ∀ (A D : Type) (g : A → A) (h : D → D) (f : A → D), Fourth g →
    Allowed S B s r g → (∀ y, ∃ x, f x = y) →
    (∀ x, f (g x) = h (f x)) → Allowed S B s r h

theorem image_iff : ClosedUnderImages S B s r ↔ t = 0 := by
  constructor
  · intro h
    exact (singleton S B s r).mp
      (h Bool Unit (!·) id (fun _ => ()) (by intro x; cases x <;> rfl) (twoSite S B s r)
        (fun _ => ⟨false,rfl⟩) (fun _ => rfl))
  · intro z _ _ _ h _ _ _ _ _
    exact zeroAll S B s r h z

theorem exclusive :
    (Complete B s r ∨ ClosedUnderImages S B s r) ∧
    ¬ (Complete B s r ∧ ClosedUnderImages S B s r) := by
  rw [generated,image_iff]
  omega

/-- Two equally small admissible ways to forget the copy label. The
common image of both maps must merge the two exchanging sites. -/
def parallel (x : Bool × Bool) := (!x.1,x.2)
def left (x : Bool × Bool) := x.1
def skew (x : Bool × Bool) := x.1 ^^ x.2

theorem incompatible (z : t = 1) :
    Allowed S B s r parallel ∧ Allowed S B s r (!·) ∧
    (∀ y, ∃ x, left x = y) ∧ (∀ y, ∃ x, skew x = y) ∧
    (∀ x, left (parallel x) = !left x ∧ skew (parallel x) = !skew x) ∧
    ∀ (D : Type) (h : D → D) (f g : Bool → D),
       (∀ x, h (f x) = f (!x)) → (∀ x, f (left x) = g (skew x)) →
       ¬ Allowed S B s r h := by
  refine ⟨allowedByMark S B s r _ ⟨left,fun _ => rfl⟩,twoSite S B s r,
    fun y => ⟨(y,false),rfl⟩,fun y => ⟨(y,false),by cases y <;> rfl⟩,?_,?_⟩
  · rintro ⟨a,b⟩
    cases a <;> cases b <;> exact ⟨rfl,rfl⟩
  intro D h f g k v a
  have e : f false = g false := v (false,false)
  have d : f true = g false := v (true,true)
  have fixed : h (f false) = f false := (k false).trans (d.trans e.symm)
  obtain ⟨F,q,c⟩ := a
  have m := forced S B s r (q (f false))
  rw [← c,fixed] at m
  exact (detected S).mpr z (by grind)
end Med
#print axioms Med.erase
#print axioms Med.image_iff
#print axioms Med.exclusive
#print axioms Med.incompatible
