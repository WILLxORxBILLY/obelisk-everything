import Encounter

namespace Encounter
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

theorem separated (h : Axiom H) (x y z w : P)
    (a : active (x,y,z,w)) (p q : P) (hit : square H (x,y,z,w) = paired p q) :
    p ≠ x ∧ p ≠ y ∧ p ≠ z ∧ p ≠ w ∧ q ≠ x ∧ q ≠ y ∧ q ≠ z ∧ q ≠ w := by
  obtain ⟨xy,xz,xw,yz,yw,zw⟩ := a
  simp only [square,paired,Prod.mk.injEq] at hit
  obtain ⟨f,g,u,v⟩ := hit
  obtain ⟨py,pw,px,_⟩ := h.fourth y w x yw xy.symm xw.symm
  obtain ⟨_,pz,_,_⟩ := h.fourth x z y xz xy yz.symm
  obtain ⟨qy,qw,qz,_⟩ := h.fourth y w z yw yz zw.symm
  obtain ⟨qx,_⟩ := h.fourth x z w xz xw zw
  rw [f] at px py pw
  rw [g] at pz
  rw [u] at qy qw qz
  rw [v] at qx
  exact ⟨px,py,pz,pw,qx,qy,qz,qw⟩

-- No unlisted partially active predecessor can hide in this fibre.
theorem classify (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) (r : Quad P) :
    square H r = paired p q ↔
      r = paired p q ∨ (p ≠ r.1 ∧ q ≠ r.1 ∧ r = make H p q r.1) := by
  constructor
  · obtain ⟨x,y,z,w⟩ := r
    intro hit
    have L := (axiom_iff H).mp h
    have eq := hit
    simp only [square,paired,Prod.mk.injEq] at eq
    obtain ⟨f,g,u,v⟩ := eq
    have xz : x ≠ z := by
      intro e
      subst z
      exact pq (f.symm.trans u)
    have yw : y ≠ w := by
      intro e
      subst w
      exact pq (g.symm.trans v)
    have xw : x ≠ w := by
      intro e
      subst w
      rw [(ends h m y x).2] at f
      rw [(ends h m x z).1] at v
      exact pq (f.symm.trans v)
    have yz : y ≠ z := by
      intro e
      subst z
      rw [(ends h m x y).2] at g
      rw [(ends h m y w).1] at u
      exact pq (g.symm.trans u)
    by_cases xy : x = y
    · subst y
      rw [(ends h m x w).1] at f
      have zw : z = w := by
        apply Classical.byContradiction
        intro ne
        exact (h.fourth x z w xz xw ne).2.2.2.2.2.2 (v.trans u.symm)
      subst w
      rw [(ends h m x z).2] at u
      exact .inl (by rw [f,u]; rfl)
    have zw : z ≠ w := by
      intro eq
      subst w
      rw [L.sym y z] at f
      rw [L.sym x z] at g
      exact (h.fourth z x y xz.symm yz.symm xy).2.2.2.2.2.2 (g.trans f.symm)
    obtain ⟨_,px,qx,t,e⟩ := forced h x y z w p ⟨xy,xz,xw,yz,yw,zw⟩ f g
    have same : s H x y p = q := congrArg (fun b => b.2.2.1) (e.symm.trans hit)
    rw [same] at t qx
    exact Or.inr ⟨px,qx,t⟩
  · rintro (rfl|⟨px,qx,eq⟩)
    · exact fixed h m _ _
    · exact (congrArg (square H) eq).trans (forward h p q _ pq px qx)

-- A former exchange is an operational relationship, represented by its
-- action on arbitrary ports. Its own identical delivered answer is enough
-- to separate any two rival actions at this site.
def control (H : Op P) (r : Quad P) : P → P := s H r.2.1 r.2.2.2
def Fibre (H : Op P) (p q : P) := {r : Quad P // square H r = paired p q}

theorem echo (h : Axiom H) {p q : P} (w : Fibre H p q) :
    control H w.val p = w.val.1 := by
  have t : control H w.val w.val.1 = p := congrArg Prod.fst w.property
  exact (congrArg (control H w.val) t.symm).trans (((axiom_iff H).mp h).twice _ _ _)

theorem old_port (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) :
    Function.Injective (fun w : Fibre H p q => w.val.1) := by
  intro r t eq
  change r.val.1 = t.val.1 at eq
  apply Subtype.ext
  rcases (classify h m pq r.val).mp r.property with u | ⟨ru,_,u⟩ <;>
    rcases (classify h m pq t.val).mp t.property with v | ⟨tv,_,v⟩
  · exact u.trans v.symm
  · exact False.elim (tv ((congrArg Prod.fst u).symm.trans eq))
  · exact False.elim (ru ((congrArg Prod.fst v).symm.trans eq.symm))
  · exact u.trans ((congrArg (make H p q) eq).trans v.symm)

theorem exactTag (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q)
    {K : Type} (tag : Fibre H p q → K) :
    Rec (fun w => (square H w.val,tag w)) (fun w => control H w.val) ↔
    Function.Injective tag := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok a b eq
    have e := ok a b (Prod.ext (a.property.trans b.property.symm) eq)
    apply old_port h m pq
    exact (echo h a).symm.trans ((congrFun e p).trans (echo h b))
  · intro inj a b eq
    exact congrArg (fun w : Fibre H p q => control H w.val) (inj (congrArg Prod.snd eq))

theorem repair (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) :
    Rec (fun w : Fibre H p q => (square H w.val,w.val.1)) (fun w => w.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b eq
  exact congrArg Subtype.val (old_port h m pq (congrArg Prod.snd eq))

-- On all square states, regardless of collisions, the observed answers
-- and a single old *operation* suffice to recover the complete predecessor.
def undoWith (H : Op P) (r : Quad P) (F : P → P) : Quad P :=
  let x := F r.1
  let z := F r.2.2.1
  (x,s H x z r.2.1,z,s H x z r.2.2.2)

theorem undo (h : Axiom H) (r : Quad P) :
    undoWith H (square H r) (control H r) = r := by
  obtain ⟨x,y,z,w⟩ := r
  simp [undoWith,control,square,((axiom_iff H).mp h).twice]

#print axioms separated
#print axioms classify
#print axioms echo
#print axioms old_port
#print axioms exactTag
#print axioms repair
#print axioms undo
end
end Encounter
