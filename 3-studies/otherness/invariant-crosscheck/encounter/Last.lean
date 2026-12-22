import Symmetry

namespace Encounter
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

-- True means this equation still needs its arguments. A completed
-- equation contributes only its answer. Slots follow the same cycle.
abbrev Wire (P : Type) := Sum (Tri P) P
def wire (H : Op P) (left right x : P) (pending : Bool) : Wire P :=
  if pending then .inl (x,left,right) else .inr (s H left right x)
def cut (H : Op P) (mask : Quad Bool) (r : Quad P) : Quad (Wire P) :=
  let (a,b,c,d) := mask
  let (x,y,z,w) := r
  (wire H y w x a, wire H x z y b, wire H y w z c, wire H x z w d)

-- The opposite wire uses exactly these anchors. If already finished,
-- a second application to its answer restores the sole missing input.
def back (H : Op P) (a b : P) : Wire P → P
  | .inl (x,_,_) => x
  | .inr t => s H a b t

theorem opposite (h : Axiom H) (a b x : P) (k : Bool) :
    back H a b (wire H a b x k) = x := by
  cases k <;> simp [back,wire,((axiom_iff H).mp h).twice]

def readCut (H : Op P) : Quad (Wire P) → Quad P
  | (.inl (x,y,w),_,c,_) => (x,y,back H y w c,w)
  | (.inr _,.inl (y,x,z),_,d) => (x,y,z,back H x z d)
  | (.inr a,.inr _,.inl (z,y,w),_) => (s H y w a,y,z,w)
  | (.inr _,.inr b,.inr _,.inl (w,x,z)) => (x,s H x z b,z,w)
  | (.inr a,.inr b,.inr c,.inr d) => (a,b,c,d)

abbrev done : Quad Bool := (false,false,false,false)

theorem beforeLast (h : Axiom H) (mask : Quad Bool) (pending : mask ≠ done) (r : Quad P) :
    readCut H (cut H mask r) = r := by
  obtain ⟨a,b,c,d⟩ := mask
  obtain ⟨x,y,z,w⟩ := r
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [done,cut,readCut,back,wire,((axiom_iff H).mp h).twice] at pending ⊢

theorem last (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) (mask : Quad Bool) :
    (Rec (fun v : Fibre H p q => cut H mask v.val) (fun v => control H v.val)) ↔
    mask ≠ done := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro good finished
    subst mask
    obtain ⟨x,px,qx⟩ := m p q pq
    have a := fresh h p q x pq px qx
    have e := forward h p q x pq px qx
    obtain ⟨e',_,ne,_⟩ := twin h m p q pq _ a e
    let r : Fibre H p q := ⟨_,e⟩
    let t : Fibre H p q := ⟨_,e'⟩
    let answers : Quad P → Quad (Wire P) :=
      fun (a,b,c,d) => (.inr a,.inr b,.inr c,.inr d)
    have pack (u : Quad P) : cut H done u = answers (square H u) := rfl
    have same : cut H done r.val = cut H done t.val := by
      rw [pack,pack,r.property,t.property]
    exact ne (congrFun (good r t same) p)
  · intro pending u v eq
    have k := congrArg (readCut H) eq
    rw [beforeLast h mask pending,beforeLast h mask pending] at k
    exact congrArg (control H) k

#print axioms opposite
#print axioms beforeLast
#print axioms last
end
end Encounter
