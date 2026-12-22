import Recovery
namespace Constraint
variable {X Y Z : Type} (R : X → Y → Prop)
-- No identification between the carriers.
def Free := ∀ x y, (∃ b, R x b) → (∃ a, R a y) → R x y
def Block := ∀ a b x y, R a b → R x b → R a y → R x y
def Test (p : X → Prop) (q : Y → Prop) := ∀ a b, R a b → (p a ↔ q b)
def Hull (x : X) (y : Y) := ∀ p q, Test R p q → (p x ↔ q y)
def Varies := ∃ p q, Test R p q ∧ ∃ a b x y, R a b ∧ R x y ∧ p a ∧ ¬ p x

-- An absence within the active product is exactly a forbidden recombination.
theorem exclusion : ¬ Free R ↔ ∃ x b a y, R x b ∧ R a y ∧ ¬ R x y := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro k
    apply h
    rintro x y ⟨b,u⟩ ⟨a,v⟩
    exact Classical.byContradiction fun n => k ⟨x,b,a,y,u,v,n⟩
  · rintro ⟨x,b,a,y,u,v,n⟩ f
    exact n (f x y ⟨b,u⟩ ⟨a,v⟩)

theorem contained {a b} (e : R a b) : Hull R a b := fun _ _ h => h a b e
theorem closed : Block (Hull R) := by
  intro a b x y ab xb ay p q k
  exact (xb p q k).trans ((ab p q k).symm.trans (ay p q k))

-- In any larger block relation, membership in a given row is an equality test.
theorem least (S : X → Y → Prop) (sub : ∀ x y, R x y → S x y)
    (k : Block S) {x y} (h : Hull R x y) : S x y := by
  let p := fun a => ∀ b, S a b → S x b
  have t : Test R p (S x) := by
    intro a b e
    exact ⟨fun u => u b (sub a b e), fun u j v => k a b x j (sub a b e) u v⟩
  exact (h p (S x) t).mp (fun _ g => g)

theorem exact_iff : (∀ x y, Hull R x y ↔ R x y) ↔ Block R := by
  constructor
  · intro h a b x y u v w
    exact (h x y).mp (closed R a b x y (contained R u) (contained R v) (contained R w))
  · exact fun k _ _ => ⟨least R R (fun _ _ e => e) k,contained R⟩

theorem gap : Varies R ↔ ¬ Free (Hull R) := by
  constructor
  · rintro ⟨p,q,k,a,b,x,y,u,v,r,n⟩ h
    have e := h x b ⟨y,contained R v⟩ ⟨a,contained R u⟩
    exact n ((e p q k).mpr ((k a b u).mp r))
  · intro n
    apply Classical.byContradiction
    intro m
    apply n
    rintro x y ⟨b,u⟩ ⟨a,v⟩ p q h
    have activeX : ∃ j, R x j := by
      have t : Test R (fun i => ∃ j, R i j) (fun _ => True) :=
        fun i j e => ⟨fun _ => trivial,fun _ => ⟨j,e⟩⟩
      exact (u _ _ t).mpr trivial
    have activeY : ∃ i, R i y := by
      have t : Test R (fun _ => True) (fun j => ∃ i, R i j) :=
        fun i j e => ⟨fun _ => ⟨i,e⟩,fun _ => trivial⟩
      exact (v _ _ t).mp trivial
    obtain ⟨d,e⟩ := activeX
    obtain ⟨c,f⟩ := activeY
    refine Iff.trans ?_ (h c y f)
    constructor
    · intro hx
      exact Classical.byContradiction fun no => m ⟨p,q,h,x,d,c,y,e,f,hx,no⟩
    · intro hc
      exact Classical.byContradiction fun no => m ⟨p,q,h,c,y,x,d,f,e,hc,no⟩

def Rule (p : X → Prop) (q : Y → Prop) := ∀ x y, R x y → p x → q y

theorem implications (x : X) (y : Y) :
    (∀ p q, Rule R p q → p x → q y) ↔ R x y := by
  constructor
  · intro h
    exact h (fun a => ∀ b, R a b → R x b) (R x)
      (fun _ b e g => g b e) (fun _ e => e)
  · exact fun e _ _ k => k x y e

-- A proper implication across two allowed alternatives, with no agreed value required.
def Informative := ∃ p q, Rule R p q ∧ ∃ x b a y, R x b ∧ R a y ∧ p x ∧ ¬ q y

theorem information : Informative R ↔ ¬ Free R := by
  rw [exclusion]
  constructor
  · rintro ⟨p,q,h,x,b,a,y,u,v,g,n⟩
    exact ⟨x,b,a,y,u,v,fun e => n (h x y e g)⟩
  · rintro ⟨x,b,a,y,u,v,n⟩
    exact ⟨fun i => ∀ j, R i j → R x j,R x,fun _ j e g => g j e,
      x,b,a,y,u,v,fun _ g => g,n⟩

abbrev Edge := {e : X × Y // R e.1 e.2}
def L (e : Edge R) := e.val.1
def T (e : Edge R) := e.val.2
def Rec {A B : Type} (r : A → B) (g : A → Z) :=
  ∃ f : {b // ∃ i, r i = b} → Z, ∀ i, f ⟨r i,i,rfl⟩ = g i

theorem common_iff :
    (∃ H : Edge R → Prop, Rec (L R) H ∧ Rec (T R) H ∧
      ∃ i j, H i ∧ ¬ H j) ↔ Varies R := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨H,l,r,i,j,u,v⟩
    let p := fun x => ∃ k, L R k = x ∧ H k
    let q := fun y => ∃ k, T R k = y ∧ H k
    refine ⟨p,q,?_,_,_,_,_,i.property,j.property,⟨i,rfl,u⟩,?_⟩
    · intro a b e
      let k : Edge R := ⟨(a,b),e⟩
      constructor
      · rintro ⟨w,h,g⟩
        exact ⟨k,rfl,(l w k h).mp g⟩
      · rintro ⟨w,h,g⟩
        exact ⟨k,rfl,(r w k h).mp g⟩
    · rintro ⟨w,h,g⟩
      exact v ((l w j h).mp g)
  · rintro ⟨p,q,h,x,b,a,y,u,v,g,n⟩
    refine ⟨fun k => p (L R k),fun _ _ e => congrArg p e,?_,⟨(x,b),u⟩,⟨(a,y),v⟩,g,n⟩
    intro i j e
    have k (w : Edge R) : p (L R w) = q (T R w) := propext (h _ _ w.property)
    exact (k i).trans ((congrArg q e).trans (k j).symm)

theorem flat {H : Edge R → Z} (l : Rec (L R) H) (r : Rec (T R) H)
    (n : ¬ Varies R) (i j : Edge R) : H i = H j := by
  apply Classical.byContradiction
  intro g
  apply n
  apply (common_iff R).mp
  unfold Rec at l r
  refine ⟨fun k => H i = H k,?_,?_,i,j,rfl,g⟩
  · rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
    exact fun a b e => congrArg (fun z => H i = z)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp l a b e)
  · rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
    exact fun a b e => congrArg (fun z => H i = z)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r a b e)
end Constraint
#print axioms Constraint.implications
#print axioms Constraint.information
#print axioms Constraint.exact_iff
#print axioms Constraint.gap
#print axioms Constraint.common_iff
#print axioms Constraint.flat

namespace Constraint
variable {X Y : Type} (R : X → Y → Prop)
def StrictRule := ∃ p q, Rule R p q ∧ (∃ x, ∃ y, R x y ∧ p x) ∧
    (∃ a, ∃ b, R a b ∧ ¬ q b) ∧ (∃ i, ∃ j, R i j ∧ q j ∧ ¬ p i)

theorem alternative : Informative R ↔ Varies R ∨ StrictRule R := by
  constructor
  · rintro ⟨p,q,h,x,b,a,y,u,v,r,n⟩
    by_cases k : ∃ i j, R i j ∧ q j ∧ ¬ p i
    · exact Or.inr ⟨p,q,h,⟨x,b,u,r⟩,⟨a,y,v,n⟩,k⟩
    · exact Or.inl ⟨p,q,fun i j e => ⟨h _ _ e,fun g => Classical.byContradiction
        fun w => k ⟨i,j,e,g,w⟩⟩,x,b,a,y,u,v,r,fun f => n (h _ _ v f)⟩
  · rintro (⟨p,q,h,x,b,a,y,u,v,r,n⟩|⟨p,q,h,⟨x,b,u,r⟩,⟨a,y,v,n⟩,_⟩)
    · exact ⟨p,q,fun i j e => (h i j e).mp,x,b,a,y,u,v,r,fun f => n ((h a y v).mpr f)⟩
    · exact ⟨p,q,h,x,b,a,y,u,v,r,n⟩

theorem missingCorner (a : ¬ Free R) (b : ¬ Varies R) : ¬ Block R := by
  intro k
  apply b
  rw [gap]
  intro f
  exact a fun x y u v => ((exact_iff R).mpr k x y).mp
    (f x y (u.imp fun _ => contained R) (v.imp fun _ => contained R))
end Constraint
#print axioms Constraint.alternative
#print axioms Constraint.missingCorner
