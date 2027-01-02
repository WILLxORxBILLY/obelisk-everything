import CrossingSwitch

/-! Final statements. Cohomology uses the previous normalization of
blind bulks. Crossing and composition do not select a class. The weak
order-four obstruction and failure of descent each do. -/
namespace Cross
open Junction TwistStudy Phases
variable {t : Fin 2} (B : Box t)

def Coherent (w : Contact.Window) :=
  (∀ s r, reaches (field w s) (foot w r) ∧ reaches (field w (!s)) (foot w r)) ∧
  (∀ s r u, ∀ A C D E L : Col Bool, Fixed (B.side s) A → Fixed (B.base r) C →
    Fixed (B.side (!s)) D → Fixed (B.base u) E → Fixed (B.side s) L →
    Round B s r u A C D E L) ∧
  (∀ s r u, ∃ i, Hom (route B s r) (route B s u) i) ∧
  (∀ s r, valid B s (route B s r) ∧ ∃ p, Exchanges (route B s r) p ∧
    Cyclic (route B s r) p 8)

theorem all (w : Contact.Window) : Coherent B w := by
  refine ⟨via w,fun s r => recross B s r,routeIso B,?_⟩
  intro s r
  obtain ⟨p,e⟩ := (square B s r).1
  exact ⟨typed B s r,p,e,(fourTest B s r e).2.2.2⟩

def admits (w : Contact.Window) (f : Bulk) :=
  ∃ i : Fin 2, ∃ b : Box i, Matches f (Contact.repr i) ∧ Coherent b w

theorem automatic (w : Contact.Window) (f : Bulk) (hf : Blind f) : admits w f := by
  obtain ⟨i,h⟩ := (Contact.normal f hf).1
  exact ⟨i,exampleBox i,h,all _ w⟩

theorem survival (w : Contact.Window) :
    (Blind zero ∧ admits w zero ∧ ¬ Matches zero twist) ∧
    (Blind twist ∧ admits w twist ∧ ¬ Matches twist zero) := by
  have z := controls.1
  have e := controls.2.1
  have a : ¬ Matches zero twist := fun k =>
    (Contact.instantiated w).2.2.1 ((Contact.classification w zero z).1.mpr k)
  exact ⟨⟨z,automatic w _ z,a⟩,
    ⟨e,automatic w _ e,fun k => controls.2.2 ((to_zero twist).mp k)⟩⟩

theorem exactBoundary {M : Type} [Lean.Grind.IntModule M] (S : Scale M)
    (f : Bulk) (hf : Blind f) (m : Matches f (Contact.repr t)) (s r : Bool) :
    (Matches f twist ↔ ¬ ExistsAction S (route B s r) 4) ∧
    (Matches f twist ↔ ¬ Forgets (route B s r)) ∧
    (Matches f twist ↔ ¬ direct B s) ∧
    (Matches f zero ↔ ExistsAction S (route B s r) 2) ∧
    ExistsAction S (route B s r) 8 := by
  have a := (Contact.normal f hf).2 t m
  rw [← a.1,← a.2,universal S,universal S,universal S,forget_iff B s r,(diagonals B s r).1]
  omega

/-- An individual lift can have coherent order four in the zero bulk.
The test of order four does not require identifying the lift class. -/
theorem lineTest (f : Bulk) (hf : Blind f) (m : Matches f (Contact.repr t))
    (s r : Bool) {p : Arrow} (e : Exchanges (route B s r) p) :
    (Matches f twist ↔ ¬ Cyclic (route B s r) p 4) ∧
    (Matches f twist ↔ ¬ Cancels p 2) ∧
    (Matches f twist ↔ ¬ Same p (backLine p)) ∧
    Cancels p 4 ∧ Cyclic (route B s r) p 8 := by
  obtain ⟨a,b,c,d⟩ := fourTest B s r e
  rw [← ((Contact.normal f hf).2 t m).1,b,c,(inverseTest B s r e).2.2]
  exact ⟨by omega,by omega,by omega,a,d⟩

/-- Complete geometric and balanced-site probes with a common labelling
cannot discriminate the models. -/
def report (w : Contact.Window) (b : Fin 2) (s : Bool) (l : List Bool) (r : Bool)
    (x : K4) :=
  let v := walk s l
  (field w v,foot w r,siteAt (exampleBox b) v r x)

theorem noGeometryDecoder (w : Contact.Window) :
    ¬ ∃ d : {y // ∃ b, report w b = y} → Fin 2,
      ∀ b, d ⟨report w b,b,rfl⟩ = b := by
  rw [Obelisk.recovery_iff_constant_on_fibres (report w) (fun t => t)]
  intro h
  have e : report w 0 = report w 1 := by
    funext s l r x
    simp only [report,siteFormula]
  exact (by decide : (0:Fin 2) ≠ 1) (h _ _ e)

end Cross
#print axioms Cross.all
#print axioms Cross.automatic
#print axioms Cross.survival
#print axioms Cross.exactBoundary
#print axioms Cross.lineTest
#print axioms Cross.noGeometryDecoder
