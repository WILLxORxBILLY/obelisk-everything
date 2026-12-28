import Sharp
import Concrete

namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

/-- Every expression using only the two maps, their common fixed point
    and the normalized port operation stays at that point. -/
inductive Generated (H : Op P) (a b c : P) : P → Prop
  | start : Generated H a b c a
  | left {x} : Generated H a b c x → Generated H a b c (s H a b x)
  | right {x} : Generated H a b c x → Generated H a b c (s H a c x)
  | apply {x y z} : Generated H a b c x → Generated H a b c y → Generated H a b c z →
      Generated H a b c (s H x y z)

theorem cannot_generate (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ¬ Generated H a b c (s H b c a) := by
  have l := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  have stuck {x : P} (hx : Generated H a b c x) : x = a := by
    induction hx with
    | start => rfl
    | left _ k => rw [k,l.anchor m a b ab]
    | right _ k => rw [k,l.anchor m a c ac]
    | apply _ _ _ i j k => rw [i,j,k,Obelisk.One.diag]; rfl
  exact fun g => ((l.fixed m b c bc a).mp (stuck g)).elim ab ac

/-- Unknown two other anchors. The common port a and table H are known. -/
abbrev State (a : P) := {x : P × P // a ≠ x.1 ∧ a ≠ x.2 ∧ x.1 ≠ x.2}
def observe (H : Op P) {a : P} (q : P) (x : State a) : P × P :=
  (s H a x.val.1 q,s H a x.val.2 q)
def output (H : Op P) {a : P} (x : State a) : P → P := s H x.val.1 x.val.2

def endpoint (H : Op P) (a q r : P) : P := if q = r then q else s H q r a
def decoder (H : Op P) (a q : P) (r : P × P) :=
  s H (endpoint H a q r.1) (endpoint H a q r.2)

theorem reconstruct (h : Axiom H) (m : Room P) (ab : a ≠ b) {q : P} (aq : a ≠ q) :
    endpoint H a q (s H a b q) = b := by
  let L := ((axiom_iff H).mp h).exchange m
  unfold endpoint
  split
  next e => exact ((L.fixed a b ab q).mp e.symm).resolve_left aq.symm
  next e => exact L.reciprocal ab e rfl

theorem attains (h : Axiom H) {q : P} (aq : a ≠ q) (x : State a) :
    decoder H a q (observe H q x) = output H x := by
  have m := of_triple x.property.1 x.property.2.1 x.property.2.2
  unfold decoder observe output
  rw [reconstruct h m x.property.1 aq,reconstruct h m x.property.2.1 aq]

def panel (H : Op P) {a : P} (U : P → Prop) (x : State a) :=
  fun q : {q // U q} => observe H q.val x

theorem minimum (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (U : P → Prop) :
    (∃ decode : {r // ∃ x : State a, panel H U x = r} → (P → P),
      ∀ x : State a, decode ⟨panel H U x,x,rfl⟩ = output H x) ↔ ∃ q, U q ∧ a ≠ q := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro adequate
    by_contra no
    let d := s H a b c
    have k := h.fourth a b c ab ac bc
    have da : d ≠ a := k.1
    have db : d ≠ b := k.2.1
    have dc : d ≠ c := k.2.2.1
    let x : State a := ⟨(b,c),ab,ac,bc⟩
    let y : State a := ⟨(b,d),ab,da.symm,db.symm⟩
    have l := (axiom_iff H).mp h
    have m := of_triple ab ac bc
    have collide : panel H U x = panel H U y := by
      funext q
      have aq : a = q.val := by
        by_contra n
        exact no ⟨q.val,q.property,n⟩
      change (s H a b q.val,s H a c q.val) = (s H a b q.val,s H a d q.val)
      rw [← aq,l.anchor m a c ac,l.anchor m a d da.symm]
    have same : s H b c a = s H b d a := congrFun (adequate x y collide) a
    have e := (l.contact bc db.symm (.inl rfl) (.inl rfl) a).mp
      (by rw [← same,l.twice])
    exact e.elim dc.symm ab
  · rintro ⟨q,hq,aq⟩ x y e
    have eq : observe H q x = observe H q y := congrFun e ⟨q,hq⟩
    rw [← attains h aq x,← attains h aq y,eq]

theorem instance_Q :
    Axiom Line.table ∧ Collective.Test (B (H := Line.table)) ∧
    (∃ f g : Act Line.table, B f g = true) ∧
    (∃ f g : Act Line.table, f ≠ g ∧ B f g = false) := by
  let a : Line.Pt := none
  let b : Line.Pt := some 0
  let c : Line.Pt := some 1
  let d : Line.Pt := some 2
  have ab : a ≠ b := by decide
  have ac : a ≠ c := by decide
  have bc : b ≠ c := by decide
  have cd : c ≠ d := by decide
  have h := Line.rational_model
  have m := of_triple ab ac bc
  refine ⟨h,restoration h m,⟨_,_,corner h m ab ac bc⟩,pair Line.table ab,pair Line.table cd,?_,?_⟩
  · intro e
    have k := (fixed h m ab a).mpr (.inl rfl)
    rw [e] at k
    exact (show ¬ (a = c ∨ a = d) by decide) ((fixed h m cd a).mp k)
  · rw [← Bool.not_eq_true, shared h m]
    simp only [fixed h m ab,fixed h m cd]
    rintro ⟨⟨p,hp,hp'⟩,_⟩
    rcases hp with rfl|rfl <;> revert hp' <;> decide
end
end PortPairs
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms PortPairs.cannot_generate
#print axioms PortPairs.reconstruct
#print axioms PortPairs.attains
#print axioms PortPairs.minimum
#print axioms PortPairs.instance_Q
