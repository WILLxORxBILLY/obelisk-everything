import Unbounded

/-! Two local exchanges with the same wiring. Sequential application
is reversible, simultaneous evaluation collapses an infinite family.
All four ports are different throughout the family of active trials. -/
namespace Obelisk.Reversibility.Pair
open Obelisk.One Function
noncomputable section

variable {P R : Type} {H : Op P} {a b e : P}

def left (H : Op P) (a : P) (p : P × P) := (s H a p.2 p.1,p.2)
def right (H : Op P) (b : P) (p : P × P) := (p.1,s H b p.1 p.2)
def together (H : Op P) (a b : P) (p : P × P) := (s H a p.2 p.1,s H b p.1 p.2)
def start (H : Op P) (a b y : P) := (s H a y b,y)

/-- Even if a,b are part of the state, all four registers have outputs. -/
def full (H : Op P) (v : (P × P) × (P × P)) :=
  (v.1,together H v.1.1 v.1.2 v.2)

variable (h : Axiom H)
include h

theorem local_steps (a b : P) : Involutive (left H a) ∧ Involutive (right H b) := by
  have k := (axiom_iff H).mp h
  constructor <;> intro p <;> simp [left,right,k.twice]

theorem sequential (a b : P) :
    LeftInverse (left H a ∘ right H b) (right H b ∘ left H a) ∧
    RightInverse (left H a ∘ right H b) (right H b ∘ left H a) := by
  obtain ⟨l,r⟩ := local_steps h a b
  constructor <;> intro p <;> simp only [comp_apply,l _,r _]

theorem restore (a b : P) (p : P × P) :
    left H a ((together H a b p).1,p.2) = p ∧
    right H b (p.1,(together H a b p).2) = p :=
  ⟨(local_steps h a b).1 p,(local_steps h a b).2 p⟩

variable (ab : a ≠ b)
include ab

theorem collapse {y : P} (ay : a ≠ y) (by' : b ≠ y) :
    let x := s H a y b
    x ≠ a ∧ x ≠ y ∧ x ≠ b ∧
    together H a b (x,y) = (b,a) ∧
    (right H b ∘ left H a) (x,y) = (b,y) ∧
    (left H a ∘ right H b) (x,y) = (x,a) := by
  obtain ⟨xa,xy,xb,one,_,two,_⟩ := h.fourth a y b ay ab by'.symm
  exact ⟨xa,xy,xb,Prod.ext one two,by simp [comp_apply,left,right,one],
    by simp [comp_apply,left,right,two]⟩

theorem exact_fiber (room : Room P) (x y : P) :
    together H a b (x,y) = (b,a) ↔ x = s H a y b ∧ y ≠ b := by
  constructor
  · intro eq
    have first : s H a y x = b := congrArg Prod.fst eq
    have second : s H b x y = a := congrArg Prod.snd eq
    have k := (axiom_iff H).mp h
    refine ⟨by rw [← first,k.twice],?_⟩
    rintro rfl
    by_cases bx : y = x
    · simp [bx] at second
      exact ab (second.symm.trans bx.symm)
    exact ab (second.symm.trans (k.anchor room y x bx))
  · rintro ⟨rfl,yb⟩
    by_cases ay : a = y
    · subst y
      simp [together]
    exact (collapse h ab ay yb.symm).2.2.2.1

variable (ae : a ≠ e) (be : b ≠ e)
include ae be

theorem infinitely_many :
    {v : P × P | v.1 ≠ a ∧ v.1 ≠ b ∧ v.2 ≠ a ∧ v.2 ≠ b ∧ v.1 ≠ v.2 ∧
      full H ((a,b),v) = ((a,b),(b,a))}.Infinite := by
  have inf := h.infinite ab ae be
  have s' : Injective (start H a b) := fun _ _ eq => congrArg Prod.snd eq
  have big := Set.infinite_univ.sdiff ((Set.finite_singleton b).insert a)
  apply (big.image (Set.injOn_of_injective s')).mono
  rintro _ ⟨y,hy,rfl⟩
  have ya : y ≠ a := fun eq => hy.2 (.inl eq)
  have yb : y ≠ b := fun eq => hy.2 (.inr eq)
  obtain ⟨xa,xy,xb,hit,_⟩ := collapse h ab ya.symm yb.symm
  exact ⟨xa,xb,ya,yb,xy,congrArg (fun p => ((a,b),p)) hit⟩

theorem not_injective : ¬Injective (together H a b) := by
  obtain ⟨da,db,de,_⟩ := h.fourth a b e ab ae be
  have hit := (collapse h ab ae be).2.2.2.1
  have more := (collapse h ab da.symm db.symm).2.2.2.1
  exact fun inj => de (congrArg Prod.snd (inj (more.trans hit.symm)))

theorem residual {r : P × P → R}
    (recover : Injective (fun v => (together H a b v,r v))) :
    Set.InjOn (r ∘ start H a b) {y | y ≠ b} ∧ (Set.range r).Infinite := by
  have room := of_triple ab ae be
  have inj : Set.InjOn (r ∘ start H a b) {y | y ≠ b} := by
    intro x hx y hy eq
    have xhit := (exact_fiber h ab room _ x).mpr ⟨rfl,hx⟩
    have yhit := (exact_fiber h ab room _ y).mpr ⟨rfl,hy⟩
    exact congrArg Prod.snd (recover (a₁:=start H a b x) (a₂:=start H a b y)
      (Prod.ext (xhit.trans yhit.symm) eq))
  have inf := h.infinite ab ae be
  have large : {y | y ≠ b}.Infinite := by
    apply (Set.infinite_univ.sdiff (Set.finite_singleton b)).mono
    intro y hy
    exact hy.2
  refine ⟨inj,(large.image inj).mono ?_⟩
  rintro _ ⟨x,_,rfl⟩
  exact ⟨_,rfl⟩

end
end Obelisk.Reversibility.Pair
#print axioms Obelisk.Reversibility.Pair.sequential
#print axioms Obelisk.Reversibility.Pair.restore
#print axioms Obelisk.Reversibility.Pair.collapse
#print axioms Obelisk.Reversibility.Pair.exact_fiber
#print axioms Obelisk.Reversibility.Pair.infinitely_many
#print axioms Obelisk.Reversibility.Pair.not_injective
#print axioms Obelisk.Reversibility.Pair.residual
