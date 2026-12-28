import Obelisk
import PriorContacts

/- The primitive tests read only function equality, outputs and the two
   possible orders of evaluation. No membership in a fixed-set class. -/
namespace PortChoice
open Obelisk.One PortPairs Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

def OrderFree (f g : Act H) : Prop :=
  f ≠ g ∧ ∀ x, f.val (g.val x) = g.val (f.val x)

def Contact (f g : Act H) : Prop := f ≠ g ∧ ∃ x, f.val x = g.val x

def Via (f g : Act H) : Prop := ∃ t : Act H, OrderFree f t ∧ OrderFree g t

def Residual (f g : Act H) : Prop := Contact f g ∧ ¬ Via f g

theorem reverse (f g : Act H) : OrderFree f g ↔ OrderFree g f :=
  ⟨fun z => ⟨Ne.symm z.1,fun x => (z.2 x).symm⟩,
   fun z => ⟨Ne.symm z.1,fun x => (z.2 x).symm⟩⟩

section
variable (h : Axiom H) (m : Room P)
include h m

/-- Function commutation on a distinct pair is exactly one entry of the port law. -/
theorem switch (f : Act H) (ab : a ≠ b) :
    OrderFree f (pair H ab) ↔ f.val a = b := by
  have fixed' := fixed h m ab
  constructor
  · rintro ⟨ne,comm⟩
    have perm (x : P) (hx : (pair H ab).val x = x) :
        f.val x = a ∨ f.val x = b := by
      apply (fixed' _).mp
      rw [← comm,hx]
    have fa := perm a ((fixed' _).mpr (.inl rfl))
    have fb := perm b ((fixed' _).mpr (.inr rfl))
    rcases fa with e|e
    · rcases fb with u|u
      · have inv := twice h f b
        rw [u,e] at inv
        exact (ab inv).elim
      · exact (ne ((fixes_both h m f ab).mp ⟨e,u⟩)).elim
    · exact e
  · intro fa
    have fb : f.val b = a := by rw [← fa,twice h f]
    constructor
    · intro same
      rw [same,(fixed' _).mpr (.inl rfl)] at fa
      exact ab fa
    · intro x
      obtain ⟨i,j,_,eq⟩ := f.property
      have l := (axiom_iff H).mp h
      rw [eq] at fa fb
      change f.val (s H a b x) = s H a b (f.val x)
      rw [eq,l.carry,fa,fb,l.sym b a]

/-- The third exchanges are exactly the unordered two-cycles of agreement. -/
theorem witness (f g : Act H) (ab : a ≠ b) :
    OrderFree f (pair H ab) ∧ OrderFree g (pair H ab) ↔
    f.val a = b ∧ g.val a = b := by
  rw [switch h m,switch h m]

theorem via_iff (f g : Act H) :
    Via f g ↔ ∃ p, f.val p = g.val p ∧ f.val p ≠ p := by
  constructor
  · rintro ⟨t,u,v⟩
    obtain ⟨i,j,ij,eq⟩ := t.property
    have e : t = pair H ij := Subtype.ext eq
    rw [e] at u v
    obtain ⟨fi,gi⟩ := (witness h m f g ij).mp ⟨u,v⟩
    exact ⟨i,fi.trans gi.symm,fun k => ij (k.symm.trans fi)⟩
  · rintro ⟨p,eq,moved⟩
    exact ⟨pair H moved.symm,(witness h m f g moved.symm).mpr ⟨rfl,eq.symm⟩⟩

/-- A universal characterization with no prescribed count in the new test. -/
theorem elimination (f g : Act H) : Residual f g ↔ B f g = true := by
  rw [Residual,via_iff h m]
  constructor
  · rintro ⟨⟨ne,p,eq⟩,absent⟩
    have stay : f.val p = p := by
      by_contra move
      exact absent ⟨p,eq,move⟩
    exact (shared h m f g).mpr ⟨⟨p,stay,eq.symm.trans stay⟩,ne⟩
  · intro k
    obtain ⟨p,fp,gp,ne⟩ := stationary h f g k
    refine ⟨⟨ne,p,fp.trans gp.symm⟩,?_⟩
    rintro ⟨q,eq,move⟩
    obtain ⟨x,_,uniq⟩ := of_decide_eq_true k
    have qp := (uniq q eq).trans (uniq p (fp.trans gp.symm)).symm
    exact move (by rw [qp,fp])

theorem disjoint (f g : Act H) (u : OrderFree f g) (p : P) :
    f.val p ≠ g.val p := by
  obtain ⟨i,j,ij,fi⟩ := f.property
  obtain ⟨k,l,kl,gj⟩ := g.property
  have e : g = pair H kl := Subtype.ext gj
  rw [e] at u
  have fk := (switch h m f kl).mp u
  rw [fi] at fk
  have o : ¬ (k = i ∨ k = j) := fun a =>
    kl (((fixed h m ij k).mpr a).symm.trans fk)
  rw [fi,gj,← fk]
  exact nowhere h ij (fun e => o (.inl e.symm)) (fun e => o (.inr e.symm)) p

theorem commute_exists (f : Act H) : ∃ t, OrderFree f t := by
  obtain ⟨i,j,ij,eq⟩ := f.property
  obtain ⟨k,ik,jk⟩ := m i j ij
  have move : k ≠ f.val k := by
    rw [eq]
    exact Ne.symm (h.fourth i j k ij ik jk).2.2.1
  exact ⟨pair H move,(switch h m f move).mpr rfl⟩

end
end
end PortChoice
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms PortPairs.shared
-- PRINT
#print axioms PortChoice.reverse
#print axioms PortChoice.switch
#print axioms PortChoice.witness
#print axioms PortChoice.via_iff
#print axioms PortChoice.elimination
#print axioms PortChoice.disjoint
#print axioms PortChoice.commute_exists
