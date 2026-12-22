import Residual

namespace Encounter
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

def map4 (f : P → P) (r : Quad P) := (f r.1,f r.2.1,f r.2.2.1,f r.2.2.2)

theorem covariance (h : Axiom H) (a b : P) (r : Quad P) :
    square H (map4 (s H a b) r) = map4 (s H a b) (square H r) := by
  obtain ⟨x,y,z,w⟩ := r
  simp only [square,map4,((axiom_iff H).mp h).carry a b]

theorem stationary (h : Axiom H) (m : Room P) (p q : P) :
    map4 (s H p q) (paired p q) = paired p q := by
  simp [map4,paired,(ends h m p q).1,(ends h m p q).2]

-- Every active predecessor has a different active predecessor related
-- by an internal symmetry fixing every output in the same position.
theorem twin (h : Axiom H) (m : Room P) (p q : P) (pq : p ≠ q) (r : Quad P)
    (act : active r) (hit : square H r = paired p q) :
    let v := map4 (s H p q) r
    square H v = paired p q ∧ active v ∧
    control H r p ≠ control H v p ∧ map4 (s H p q) v = r := by
  have L := (axiom_iff H).mp h
  have inj : Function.Injective (s H p q) := by
    intro x y e
    have t := congrArg (s H p q) e
    rwa [L.twice,L.twice] at t
  have h2 : square H (map4 (s H p q) r) = paired p q := by
    rw [covariance h,hit,stationary h m]
  have ne := separated h r.1 r.2.1 r.2.2.1 r.2.2.2 act p q hit
  refine ⟨h2,?_,?_,?_⟩
  · obtain ⟨a,b,c,d,e,f⟩ := act
    exact ⟨mt (@inj _ _) a,mt (@inj _ _) b,mt (@inj _ _) c,mt (@inj _ _) d,
      mt (@inj _ _) e,mt (@inj _ _) f⟩
  · have e := echo h (⟨r,hit⟩ : Fibre H p q)
    have k := echo h (⟨_,h2⟩ : Fibre H p q)
    change control H r p = r.1 at e
    change control H (map4 (s H p q) r) p = s H p q r.1 at k
    rw [e,k]
    exact fun eq => ((L.fixed m p q pq r.1).mp eq.symm).elim ne.1.symm ne.2.2.2.2.1.symm
  · simp only [map4,L.twice]

-- Even choosing ANY compatible old live control, rather than the correct
-- one, is impossible for a rule respecting just this one symmetry.
theorem cannot_choose (h : Axiom H) (m : Room P) (p q : P) (pq : p ≠ q)
    (F : P → P) (comm : ∀ x, F (s H p q x) = s H p q (F x)) :
    ¬ ∃ r : Quad P, active r ∧ square H r = paired p q ∧ F = control H r := by
  rintro ⟨r,act,hit,eq⟩
  have fix : s H p q (F p) = F p := (comm p).symm.trans (congrArg F (ends h m p q).1)
  have ne := separated h r.1 r.2.1 r.2.2.1 r.2.2.2 act p q hit
  have k : F p = r.1 := (congrFun eq p).trans (echo h (⟨r,hit⟩ : Fibre H p q))
  rw [k] at fix
  exact ((((axiom_iff H).mp h).fixed m p q pq r.1).mp fix).elim ne.1.symm ne.2.2.2.2.1.symm

-- A completely label-invariant tag, of arbitrary cardinality, cannot
-- distinguish the two previous operations. Even an entire invariant
-- record of the old arrangement fails.
theorem invariantTag (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q)
    {K : Type} (tag : Quad P → K)
    (inv : ∀ r, tag (map4 (s H p q) r) = tag r) :
    let World := {r : Quad P // active r ∧ square H r = paired p q}
    ¬ Rec (fun w : World => (square H w.val,tag w.val)) (fun w => control H w.val) := by
  obtain ⟨x,px,qx⟩ := m p q pq
  let r := make H p q x
  have a : active r := fresh h p q x pq px qx
  have t : square H r = paired p q := forward h p q x pq px qx
  obtain ⟨v,b,ne,_⟩ := twin h m p q pq r a t
  let W := {s : Quad P // active s ∧ square H s = paired p q}
  change ¬ Rec (fun w : W => (square H w.val,tag w.val)) (fun w => control H w.val)
  intro ok
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok (⟨r,a,t⟩ : W)
    (⟨_,b,v⟩ : W) (Prod.ext (t.trans v.symm) (inv r).symm)
  exact ne (congrFun e p)

-- The ambiguity is visible even with precisely the same four old
-- values. The output symmetry is the reflection swapping equal-reply sites.
theorem reflection (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q)
    (r : Quad P) (hit : square H r = paired p q) :
    map4 (s H p q) r = reflect r := by
  have l : square H (map4 (s H p q) r) = paired p q := by
    rw [covariance h,hit,stationary h m]
  have t : square H (reflect r) = paired p q := by rw [mirror,hit]; rfl
  let a : Fibre H p q := ⟨_,l⟩
  let b : Fibre H p q := ⟨_,t⟩
  have f : s H p q r.1 = r.2.1 := by
    rcases (classify h m pq r).mp hit with eq | ⟨_,_,eq⟩
    · rw [eq]
      exact (ends h m p q).1
    · exact (congrArg (fun z : Quad P => z.2.1) eq).symm
  exact congrArg Subtype.val (old_port h m pq (a₁ := a) (a₂ := b) f)

#print axioms reflection
#print axioms covariance
#print axioms stationary
#print axioms twin
#print axioms cannot_choose
#print axioms invariantTag
end
end Encounter
