import MediationGeneration
import MediationReadout

/-! Comparison with the classified bulk family. The quantifier over
all scalar junctions is stronger than closing the given paths. -/
namespace Med
open Cross Cross.Phases Junction TwistStudy Lean.Grind
variable {M : Type} [IntModule M] (S : Scale M) {t : Fin 2} (B : Box t) (s r : Bool)
variable (w : Contact.Window)

def Presented {Y : Type} (u : Y → Y) := ∃ p : Y → Point,
  (∀ x, p x = field w false ∨ p x = field w true) ∧
  ∀ x, p (u x) = reverse (p x)

theorem presented {Y : Type} (u : Y → Y) : Presented w u ↔ Marks u := by
  constructor
  · rintro ⟨p,v,k⟩
    classical
    refine ⟨fun x => decide (p x = field w true),?_⟩
    intro x
    have z := (sides w).2.2.2.2
    rcases v x with g|g <;>
      simp only [k x,g,(paths w _).1,Bool.not_true,Bool.not_false] <;> grind
  · rintro ⟨m,k⟩
    refine ⟨fun x => field w (m x),?_,?_⟩
    · intro x
      cases g : m x <;> simp [g]
    · intro x
      simp only [k x,(paths w _).1]

def Every := ∀ (Y : Type) (u : Y → Y), Fourth u → Allowed S B s r u → Presented w u

theorem complete_iff : Every S B s r w ↔ Complete B s r := by
  unfold Every
  simp only [presented]
  exact (universalMark S B s r).trans (generated B s r).symm

theorem exactTest (f : Bulk) (hf : Blind f) (m : Matches f (Contact.repr t)) :
    (Matches f twist ↔ Complete B s r) ∧
    (Matches f twist ↔ Every S B s r w) ∧
    (Matches f zero ↔ Allowed S B s r (id : Unit → Unit)) ∧
    (Matches f twist ↔ ¬ direct B s) ∧
    (∀ F, Compatible S B s r F → (Matches f twist ↔ fan (shift F) ≠ fan F)) ∧
    (Matches f twist ↔ ¬ ExistsAction S (route B s r) 4) := by
  have d := (Contact.normal f hf).2 t m
  have k := exactBoundary B S f hf m s r
  refine ⟨d.1.symm.trans (generated B s r).symm,
    d.1.symm.trans ((generated B s r).symm.trans (complete_iff S B s r w).symm),
    d.2.symm.trans (singleton S B s r).symm,k.2.2.1,?_,k.1⟩
  intro F e
  rw [← d.1,← detected S,← forced S B s r e]
  grind

theorem survival :
    (∀ i : Fin 2, Coherent (exampleBox i) w ∧
       ∃ F : Bool → Obj, Realized (exampleBox i) s (!·) F ∧
         Copies (exampleBox i) s r (!·) F ∧ Presented w (!·)) ∧
    (∀ i : Fin 2, direct (exampleBox i) s ↔ i = 0) ∧
    (∀ i : Fin 2, Complete (exampleBox i) s r ↔ i = 1) := by
  refine ⟨?_,fun i => (diagonals (exampleBox i) s r).1,fun i => generated _ _ _⟩
  intro i
  obtain ⟨F,a,c⟩ := routeExists (exampleBox i) s r
  exact ⟨Cross.all _ w,F,a,c,(presented w _).mpr ⟨id,fun _ => rfl⟩⟩

/-- A silent helper cannot repair a fixed site. One exchanging bit
repairs any support while preserving the old transition by projection. -/
theorem repair {X : Type} (u : X → X) (x : X) (fixed : u x = x) :
    (∀ (Y : Type) (v : Y → Y), Presented w (fun a : X × Y => (u a.1,v a.2)) →
      ∀ y, v y ≠ y) ∧
    Presented w (fun a : X × Bool => (u a.1,!a.2)) ∧
    Allowed S B s r (fun a : X × Bool => (u a.1,!a.2)) := by
  have h : Marks (fun a : X × Bool => (u a.1,!a.2)) := ⟨Prod.snd,fun _ => rfl⟩
  refine ⟨?_,(presented w _).mpr h,allowedByMark S B s r _ h⟩
  intro Y v p y k
  exact noSection ((presented w _).mp p) (x,y) (Prod.ext fixed k)

theorem endTable (f : Bulk) (hf : Blind f) (m : Matches f (Contact.repr t))
    (d : ObeliskV6.Bridges.QuaternionFourClass.G) (hd : Central d)
    (odd : ObeliskV6.Bridges.QuaternionFourClass.aa d = 1)
    (i : Fin 4) (l : Circuit.Routes.I) :
    (∃ A, Memory.Decorates f d i l A) ∧
    ∀ A, Memory.Decorates f d i l A →
      (Complete B s r ↔ Memory.Table A Memory.H) ∧
      (Complete B s r ↔ Changes f d i) := by
  obtain ⟨a,k⟩ := Memory.end_iff f hf d hd odd i l
  have e := ((Contact.normal f hf).2 t m).1
  refine ⟨a,?_⟩
  intro A h
  obtain ⟨_,q,c⟩ := k A h
  have b := (generated B s r).trans (e.trans q.symm)
  exact ⟨b,b.trans c⟩
end Med
#print axioms Med.presented
#print axioms Med.complete_iff
#print axioms Med.exactTest
#print axioms Med.survival
#print axioms Med.repair
#print axioms Med.endTable
