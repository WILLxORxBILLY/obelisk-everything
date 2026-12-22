import Selection

/-! No cohomology test is included in the local rule. Normalize a blind
bulk by the existing comparison theorem and allow all decorations in
those coordinates. Locality is imposed only on full contacts. -/
namespace Contact
open Obelisk TwistStudy ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass

def repr (t : Fin 2) := if t = 0 then zero else twist

theorem scale (t : Fin 2) (a b c d e : G) :
    (Junction.bulk t a b c d e : Rat) =
    8 * repr t (Junction.step a b) (Junction.step b c) (Junction.step c d)
      (Junction.step d e) := by
  unfold Junction.bulk repr
  split
  · simp [zero] <;> grind
  · unfold Junction.C76 twist half4
    push_cast
    grind

theorem normal (f : Bulk) (hf : Blind f) :
    (∃ t, Matches f (repr t)) ∧ ∀ t, Matches f (repr t) →
      (t = 1 ↔ Matches f twist) ∧ (t = 0 ↔ Matches f zero) := by
  have exc (a : Matches f twist) (b : Matches f zero) : False :=
    exclude_flat f tt QuaternionDomainWall.tt_central 0 ((minimal f hf 0).1.mpr a)
      ((to_zero f).mp b)
  constructor
  · rcases cases_bulk f hf with g | g
    · exact ⟨0,g⟩
    · exact ⟨1,g⟩
  · intro t m
    by_cases q : t = 0
    · subst t
      change Matches f zero at m
      exact ⟨⟨by intro h; omega,fun k => (exc k m).elim⟩,iff_of_true rfl m⟩
    · have j : t = 1 := by omega
      subst t
      change Matches f twist at m
      exact ⟨iff_of_true rfl m,⟨by intro h; omega,fun k => (exc m k).elim⟩⟩

/-- No fixed or preselected labels in this test. -/
def Admits (w : Window) (f : Bulk) :=
  ∃ t p, Matches f (repr t) ∧ Covers p t ∧ Local p t w

theorem classification (w : Window) (f : Bulk) (hf : Blind f) :
    (Admits w f ↔ Matches f twist) ∧
    (Admits w f ↔ ¬ TrivialOn gmul univ f) ∧
    (∀ t p, Matches f (repr t) → Covers p t →
      (Local p t w ↔ Admits w f)) := by
  obtain ⟨⟨s,hs⟩,cl⟩ := normal f hf
  have a : Admits w f ↔ Matches f twist := by
    constructor
    · rintro ⟨t,p,h,c,l⟩
      exact (cl t h).1.mp ((select p t w c).mp l)
    · intro h
      exact ⟨1,demo 1,h,both 1,(select _ _ w (both 1)).mpr rfl⟩
  refine ⟨a,?_,fun t p h c => (select p t w c).trans ((cl t h).1.trans a.symm)⟩
  rw [a,← (to_zero f),← (cl s hs).1,← (cl s hs).2]
  omega

theorem diagonal (w : Window) (f : Bulk) (hf : Blind f)
    (d : G) (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : Circuit.Routes.I) :
    (∃ A, Memory.Decorates f d i l A) ∧
    ∀ A, Memory.Decorates f d i l A →
      (Admits w f ↔ Memory.Table A Memory.H) ∧
      (Admits w f ↔ Changes f d i) ∧
      (¬ Admits w f ↔ Memory.Table A Memory.D) := by
  obtain ⟨h,r⟩ := Memory.end_iff f hf d hd odd i l
  refine ⟨h,?_⟩
  intro A m
  obtain ⟨z,k,c⟩ := r A m
  have a := (classification w f hf).1.trans k.symm
  refine ⟨a,a.trans c,?_⟩
  rw [(classification w f hf).2.1,z,to_zero,Classical.not_not]

theorem self (f : Bulk) : Matches f f := by
  have h : (fun u v w s => f u v w s - f u v w s) = zero := by
    funext u v w s; simp [zero] <;> grind
  rw [Matches,h]
  exact flat _

theorem instantiated (w : Window) :
    Blind zero ∧ Blind twist ∧ ¬ Admits w zero ∧ Admits w twist := by
  exact ⟨controls.1,controls.2.1,fun h =>
    (classification w _ controls.1).2.1.mp h (flat _),
    (classification w _ controls.2.1).1.mpr (self _)⟩

end Contact
#print axioms Contact.scale
#print axioms Contact.normal
#print axioms Contact.classification
#print axioms Contact.diagonal
#print axioms Contact.self
#print axioms Contact.instantiated
