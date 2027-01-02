import Encounter
set_option autoImplicit false
noncomputable section
namespace Interior.Mutual
open Interior.Encounter
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V) (alt : ∀ v, B v v = 0)

include alt in
theorem sym (u v : V) : B u v = B v u := by
  have h := alt (u+v)
  simp only [map_add, LinearMap.add_apply,alt,zero_add,add_zero] at h
  exact Eq.symm ((by decide +kernel : ∀ a b : F, a+b=0 → a=b) _ _ h)

def prep (p : V × V) := (p.1,turn B p.1 p.2)
def cross (p q : V × V) := (p.1,turn B q.1 p.2)
def marked (x z : Slot B s) := cross B (prep B (pair B s x)) (prep B (pair B s z))
def localBit (p : V × V) := B p.1 p.2

include alt in
theorem prepared (x : Slot B s) : prep B (pair B s x) = (x.val,s) := by
  simp only [prep,pair,turn,map_add B,LinearMap.add_apply,x.property,alt,add_zero,
    one_smul,add_assoc,twice]

include alt in
theorem shown (x z : Slot B s) : marked B s x z = (x.val,s+z.val) := by

  simp only [marked,prepared B s alt,cross,turn,z.property,one_smul]

include alt in
theorem both (x z : Slot B s) :
    localBit B (marked B s x z) = 1 + B x.val z.val ∧
    localBit B (marked B s z x) = 1 + B x.val z.val := by
  simp only [shown B s alt,localBit,map_add,sym B alt x.val s,sym B alt z.val s,
    x.property,z.property,sym B alt z.val x.val,and_self]

include alt in
theorem back (x z : Slot B s) :
    prep B (cross B (marked B s x z) (marked B s z x)) = pair B s x := by
  simp only [shown B s alt,prep,cross,turn,pair,map_add B,LinearMap.add_apply,
    alt,z.property,x.property,add_zero,one_smul,add_assoc,twice]

def flip (x : Slot B s) (a : ∀ v, B v v = 0) : Slot B s :=
  ⟨s+x.val,by rw [map_add,a,zero_add,x.property]⟩

include alt in
theorem stamp (x : Slot B s) :
    (turn B s (pair B s x).1,turn B s (pair B s x).2) = pair B s (flip B s x alt) := by
  have e := sym B alt x.val s
  simp only [turn,pair,flip,map_add B,LinearMap.add_apply,e,x.property,alt,zero_add,
    one_smul]
  rw [add_comm x.val s,add_comm (s+x.val) s]

-- Zero-comparison initial domain, optional controlled turn. Decode any initial bit too.
include alt in
theorem toggle (x z : Slot B s) :
    B (flip B s x alt).val z.val = 1 + B x.val z.val := by
  change B (s+x.val) z.val = _
  rw [map_add B,LinearMap.add_apply,z.property]

-- Post-states represent all independent choices. Every post-state is reached
-- from initial comparison zero by exactly one choice of event bit.
include alt in
theorem reach (x z : Slot B s) :
    ∃ u : Slot B s, B u.val z.val = 0 ∧
      (if B x.val z.val = 0 then u else flip B s u alt) = x := by
  by_cases e : B x.val z.val = 0
  · exact ⟨x,e,by rw [ite_eq_left e]⟩
  · have k : B x.val z.val = 1 :=
      (by decide +kernel : ∀ t : F, t ≠ 0 → t=1) _ e
    refine ⟨flip B s x alt,by rw [toggle,k,show (1:F)+1=0 by decide],?_⟩
    rw [ite_eq_right e]
    apply Subtype.ext
    exact (show s+(s+x.val)=x.val by rw [← add_assoc,twice,zero_add])

abbrev World := Slot B s × Slot B s
def bit (w : World B s) := B w.1.val w.2.val
def own (left : Bool) (w : World B s) := if left then w.1 else w.2

include alt in
theorem split (left : Bool) (x : Slot B s) :
    ∃ p q : World B s, own B s left p = x ∧ own B s left q = x ∧
      bit B s p = 0 ∧ bit B s q = 1 := by
  have t := toggle B s alt x x
  rw [alt,add_zero] at t
  cases left
  · exact ⟨(x,x),(flip B s x alt,x),rfl,rfl,alt _,t⟩
  · exact ⟨(x,x),(x,flip B s x alt),rfl,rfl,alt _,(sym B alt _ _).trans t⟩

include alt in
theorem lost (left : Bool) (x : Slot B s) :
    ¬ Recovers (own B s left) (bit B s) := by
  obtain ⟨p,q,l,r,h,k⟩ := split B s alt left x
  intro dec
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec p q (l.trans r.symm)
  rw [h,k] at e
  exact zero_ne_one e

include alt in
theorem repair (left : Bool) (x : Slot B s) {M : Type} [Fintype M] :
    (∃ save : World B s → M,
      Recovers (fun w => (own B s left w,save w)) (bit B s)) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,dec⟩
    obtain ⟨p,q,l,r,h,k⟩ := split B s alt left x
    have ne : save p ≠ save q := by
      intro same
      have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec p q
        (Prod.ext (l.trans r.symm) same)
      rw [h,k] at e
      exact zero_ne_one e
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F,ZMod.card] using h)
    exact ⟨fun w => f (bit B s w),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩

theorem joint : Recovers (fun w : World B s => (pair B s w.1,pair B s w.2)) (bit B s) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q e
  exact congrArg (bit B s) (Prod.ext (Subtype.ext (congrArg (fun t => t.1.1) e))
    (Subtype.ext (congrArg (fun t => t.2.1) e)))

#print axioms both
#print axioms back
#print axioms stamp
#print axioms reach
#print axioms lost
#print axioms repair
#print axioms joint
end Interior.Mutual
