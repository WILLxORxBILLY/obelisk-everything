import Boundary
namespace Encounter
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

def reflect : Quad P → Quad P | (x,y,z,w) => (y,x,w,z)
def half : Quad P → Quad P | (x,y,z,w) => (z,w,x,y)

theorem mirror (H : Op P) (a : Quad P) :
    square H (reflect a) = reflect (square H a) := rfl

theorem turn (h : Axiom H) (a : Quad P) :
    square H (half a) = half (square H a) := by
  obtain ⟨x,y,z,w⟩ := a
  have L := (axiom_iff H).mp h
  simp only [square,half,L.sym w y,L.sym z x]

theorem anySite (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q)
    (u v : Fibre H p q) :
    (u.val.1 = v.val.1 ∨ u.val.2.1 = v.val.2.1 ∨ u.val.2.2.1 = v.val.2.2.1 ∨
      u.val.2.2.2 = v.val.2.2.2) → u = v := by
  let R : Fibre H p q → Fibre H p q := fun a => ⟨reflect a.val,by rw [mirror,a.property]; rfl⟩
  let T : Fibre H p q → Fibre H q p := fun a => ⟨half a.val,by rw [turn h,a.property]; rfl⟩
  let B : Fibre H p q → Fibre H q p := fun a => T (R a)
  rintro (e|e|e|e)
  · exact old_port h m pq e
  · have k : R u = R v := old_port h m pq (a₁ := R u) (a₂ := R v) e
    exact Subtype.ext (congrArg (fun a : Fibre H p q => reflect a.val) k)
  · have k : T u = T v := old_port h m pq.symm (a₁ := T u) (a₂ := T v) e
    exact Subtype.ext (congrArg (fun a : Fibre H q p => half a.val) k)
  · have k : B u = B v := old_port h m pq.symm (a₁ := B u) (a₂ := B v) e
    exact Subtype.ext (congrArg (fun a : Fibre H q p => reflect (half a.val)) k)

inductive FromPair (H : Op P) (p q : P) : P → Prop
  | left : FromPair H p q p
  | right : FromPair H p q q
  | fire {u v x} : FromPair H p q u → FromPair H p q v → FromPair H p q x →
      FromPair H p q (s H u v x)

theorem pairClosed (h : Axiom H) (m : Room P) {p q t : P} (g : FromPair H p q t) :
    t = p ∨ t = q := by
  induction g with
  | left => exact .inl rfl
  | right => exact .inr rfl
  | fire _ _ _ a b c =>
    rcases a with f|f <;> rcases b with k|k <;> rcases c with l|l <;>
      simp [f,k,l,(ends h m p q).1,(ends h m p q).2,(ends h m q p).1,(ends h m q p).2]

-- Even without naming the old site externally, the old exchange itself
-- could act on its own delivered response p. No remaining exchange word can.
theorem unavailable (h : Axiom H) (m : Room P) {p q : P} (w : Fibre H p q)
    (a : active w.val) : ¬ FromPair H p q (control H w.val p) := by
  intro g
  rw [echo h w] at g
  have ne := separated h w.val.1 w.val.2.1 w.val.2.2.1 w.val.2.2.2 a p q w.property
  exact (pairClosed h m g).elim ne.1.symm ne.2.2.2.2.1.symm

-- Either a report is already paired, or it started with four interacting
-- sites. One exact comparison is needed if this is the only question.
theorem activity (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) :
    let old := fun w : Fibre H p q => active w.val
    ¬ Rec (fun w : Fibre H p q => square H w.val) old ∧
    Rec (fun w : Fibre H p q => (square H w.val, w.val.1 = w.val.2.1)) old := by
  let static : Fibre H p q := ⟨paired p q,fixed h m p q⟩
  obtain ⟨x,px,qx⟩ := m p q pq
  let live : Fibre H p q := ⟨make H p q x,forward h p q x pq px qx⟩
  have k (w : Fibre H p q) : active w.val ↔ w.val.1 ≠ w.val.2.1 := by
    constructor
    · exact fun a => a.1
    · intro ne
      rcases (classify h m pq w.val).mp w.property with eq | ⟨p1,q1,eq⟩
      · exact False.elim (ne (by rw [eq]; rfl))
      · exact (congrArg active eq).mpr (fresh h p q _ pq p1 q1)
  constructor
  · intro ok
    have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok live static
      (live.property.trans static.property.symm)
    exact ((k static).mp (e.mp (fresh h p q x pq px qx))) rfl
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v eq
    have e : (u.val.1 = u.val.2.1) = (v.val.1 = v.val.2.1) := congrArg Prod.snd eq
    apply propext
    rw [k u,k v,Ne,Ne,e]

#print axioms mirror
#print axioms turn
#print axioms anySite
#print axioms pairClosed
#print axioms unavailable
#print axioms activity
end
end Encounter
