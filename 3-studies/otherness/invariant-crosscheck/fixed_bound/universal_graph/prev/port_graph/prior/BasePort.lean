import Obelisk
import ObeliskV6.Analysis.Propagation.SymplecticPopulation
import Unbounded

/- A comparison of exchange functions using just equality of outputs.
   No carrier quotient, profile operation or restoration hypothesis. -/
namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

abbrev Act (H : Op P) := {f : P → P // ∃ u v, u ≠ v ∧ f = s H u v}
def pair (H : Op P) (ab : a ≠ b) : Act H := ⟨s H a b, a,b,ab,rfl⟩
def B (f g : Act H) : Bool := decide (∃! p, f.val p = g.val p)
def mark (f : Act H) (p : P) : Bool := decide (f.val p = p)

theorem sym (f g : Act H) : B f g = B g f := by
  apply Bool.eq_iff_iff.mpr
  simp only [B,decide_eq_true_eq]
  exact existsUnique_congr fun _ => eq_comm

theorem diag (f : Act H) : B f f = false := by
  obtain ⟨x,y,xy,_⟩ := f.property
  simp only [B,decide_eq_false_iff_not]
  rintro ⟨p,_,uniq⟩
  exact xy ((uniq x trivial).trans (uniq y trivial).symm)

section
variable (h : Axiom H) (room : Room P)
include h

theorem twice (f : Act H) (p : P) : f.val (f.val p) = p := by
  obtain ⟨x,y,_,eq⟩ := f.property
  rw [eq]
  exact ((axiom_iff H).mp h).twice x y p

theorem stationary (f g : Act H) (k : B f g = true) :
    ∃ p, f.val p = p ∧ g.val p = p ∧ f ≠ g := by
  obtain ⟨p,eq,uniq⟩ := of_decide_eq_true k
  have fp : f.val p = p := uniq (f.val p) (by change f.val (f.val p) = g.val (f.val p); rw [twice h f,eq,twice h g])
  exact ⟨p,fp,eq.symm.trans fp,fun e => by rw [e,diag] at k; contradiction⟩

include room

theorem fixed (ab : a ≠ b) (p : P) :
    (pair H ab).val p = p ↔ p = a ∨ p = b :=
  ((axiom_iff H).mp h).fixed room a b ab p

theorem rebase (f : Act H) {p : P} (hp : f.val p = p) :
    ∃ q, ∃ pq : p ≠ q, f = pair H pq := by
  obtain ⟨x,y,xy,eq⟩ := f.property
  rw [eq] at hp
  rcases (fixed h room xy p).mp hp with rfl | rfl
  · exact ⟨y,xy,Subtype.ext eq⟩
  · exact ⟨x,xy.symm,Subtype.ext (eq.trans (funext (((axiom_iff H).mp h).sym x _)))⟩

theorem corner (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    B (pair H ab) (pair H ac) = true := by
  have l := (axiom_iff H).mp h
  apply decide_eq_true
  refine ⟨a,(l.anchor room a b ab).trans (l.anchor room a c ac).symm,?_⟩
  intro x xeq
  apply ((l.contact ab ac (.inl rfl) (.inl rfl) x).mp ?_).resolve_left bc
  change s H a b x = s H a c x at xeq
  rw [← xeq,l.twice]

theorem shared (f g : Act H) :
    B f g = true ↔ (∃ p, f.val p = p ∧ g.val p = p) ∧ f ≠ g := by
  constructor
  · intro k
    obtain ⟨p,u,v,n⟩ := stationary h f g k
    exact ⟨⟨p,u,v⟩,n⟩
  · rintro ⟨⟨p,u,v⟩,n⟩
    obtain ⟨q,pq,rfl⟩ := rebase h room f u
    obtain ⟨r,pr,rfl⟩ := rebase h room g v
    exact corner h room pq pr (by rintro rfl; exact n rfl)

theorem fixes_both (f : Act H) (ab : a ≠ b) :
    f.val a = a ∧ f.val b = b ↔ f = pair H ab := by
  constructor
  · rintro ⟨ha,hb⟩
    obtain ⟨q,aq,rfl⟩ := rebase h room f ha
    have := ((fixed h room aq b).mp hb).resolve_left ab.symm
    subst q
    rfl
  · rintro rfl
    exact ⟨(fixed h room ab a).mpr (.inl rfl),(fixed h room ab b).mpr (.inr rfl)⟩

theorem incidence (f : Act H) (ab : a ≠ b) :
    B f (pair H ab) = (mark f a ^^ mark f b) := by
  have meet : (∃ p, f.val p = p ∧ (pair H ab).val p = p) ↔
      f.val a = a ∨ f.val b = b := by
    simp only [fixed h room ab]
    grind
  apply Bool.eq_iff_iff.mpr
  rw [shared h room,meet,ne_eq,← fixes_both h room f ab]
  by_cases ha : f.val a = a <;> by_cases hb : f.val b = b <;> simp [ha,hb,mark]

def Bears (f g w : Act H) : Prop := ∀ t : Act H, B w t = (B f t ^^ B g t)

theorem triangle (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Bears (pair H ab) (pair H ac) (pair H bc) := by
  intro t
  rw [sym _ t,sym _ t,sym _ t,incidence h room t bc,incidence h room t ab,incidence h room t ac]
  cases mark t a <;> cases mark t b <;> cases mark t c <;> rfl

theorem closed : Outside.Closed (B (H := H)) := by
  intro f g k
  obtain ⟨p,u,v,n⟩ := stationary h f g k
  obtain ⟨q,pq,rfl⟩ := rebase h room f u
  obtain ⟨r,pr,rfl⟩ := rebase h room g v
  have qr : q ≠ r := by rintro rfl; exact n rfl
  exact ⟨pair H qr,triangle h room pq pr qr⟩

theorem restoration : Collective.Test (B (H := H)) :=
  (Collective.iffTest _ sym diag).mp (closed h room)

/-- Exchange invariance alone implies constancy away from the diagonal.
    The second argument may vary while the first remains fixed. -/
theorem constant_row (R : P → P → Bool)
    (inv : ∀ i j x y, R (s H i j x) (s H i j y) = R x y)
    (ab : a ≠ b) (ac : a ≠ c) : R a b = R a c := by
  let L := ((axiom_iff H).mp h).exchange room
  obtain ⟨u,⟨ua,move⟩,_⟩ := L.center ab.symm ac.symm
  have fix := ((axiom_iff H).mp h).anchor room a u ua.symm
  change s H a u b = c at move
  have e := inv a u a b
  rw [fix,move] at e
  exact e.symm

theorem raw_obstruction (R : P → P → Bool)
    (inv : ∀ i j x y, R (s H i j x) (s H i j y) = R x y)
    (flip : ∀ i j, R i j = R j i) (silent : ∀ i, R i i = false)
    (pos : R a b = true) : ¬ Collective.Test R := by
  have ab : a ≠ b := by rintro rfl; rw [silent] at pos; contradiction
  obtain ⟨z,az,bz⟩ := room a b ab
  have := h.infinite ab az bz
  intro test
  obtain ⟨w,hw⟩ := ((Collective.iffTest R flip silent).mpr test) a b pos
  have wa : R w a = true := by simpa [silent,flip b a,pos] using hw a
  have nwa : w ≠ a := by rintro rfl; rw [silent] at wa; contradiction
  obtain ⟨t,ht⟩ := Infinite.exists_notMem_finset ({a,b,w} : Finset P)
  simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at ht
  have step := fun {x y z : P} (xy : x ≠ y) (xz : x ≠ z) =>
    constant_row h room R inv xy xz
  have at' := (step ab (Ne.symm ht.1)).symm.trans pos
  have bt := (step ab.symm (Ne.symm ht.2.1)).symm.trans ((flip b a).trans pos)
  have wt := (step nwa (Ne.symm ht.2.2)).symm.trans wa
  have bad := hw t
  rw [at',bt,wt] at bad
  contradiction

end
end
end PortPairs
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Collective.iffTest
-- AUDIT
#print axioms PortPairs.sym
#print axioms PortPairs.diag
#print axioms PortPairs.twice
#print axioms PortPairs.stationary
#print axioms PortPairs.fixed
#print axioms PortPairs.rebase
#print axioms PortPairs.corner
#print axioms PortPairs.shared
#print axioms PortPairs.fixes_both
#print axioms PortPairs.incidence
#print axioms PortPairs.triangle
#print axioms PortPairs.closed
#print axioms PortPairs.restoration
#print axioms PortPairs.constant_row
#print axioms PortPairs.raw_obstruction
