import DualityGame

namespace Duality
open Halfway Cross TwistStudy Junction
variable {g : Map2} {p : Arrow} {F : Obj} {C X : Prop}
def WinsTest (p : Arrow) (C X : Prop) :=
  ∃ g, Can p C X g ∧ Kraus g ∧ beats g

theorem noMixing (e : Hom F F p) (o : ¬ odd p) (b : Can p C X g) (z : ¬ C) :
    phaseWin g = 0 := by
  have u : weights 1 1 (outer plusV) := by
    constructor <;> intros <;> simp only [outer,plusZ] <;> grind
  have v : weights (-1) (-1) (outer minusV) := by
    constructor <;> intros <;> simp only [outer,minusZ] <;> grind
  have i := (keeps u b e o (fun c => (z c).elim) (fun _ => rfl)).2 0 0
  have j := (keeps u b e o (fun c => (z c).elim) (fun _ => rfl)).2 2 0
  have k := (keeps v b e o (fun c => (z c).elim) (fun _ => rfl)).2 0 0
  have l := (keeps v b e o (fun c => (z c).elim) (fun _ => rfl)).2 2 0
  change g _ 0 2 = _ at i k
  change g _ 2 2 = _ at j l
  unfold phaseWin mass off
  grind

theorem missesPos (k : Kraus g) : 0 ≤ misses g := by
  obtain ⟨L,rfl⟩ := k
  unfold misses
  rw [entry,entry]
  have a := nonnegative L 2 0
  have b := nonnegative L 0 2
  grind

theorem converts (e : Hom F F p) : WinsTest p C X ↔ Full p C X := by
  constructor
  · rintro ⟨g,b,k,h⟩
    apply (exactClosure e).mpr
    by_cases o : odd p
    · exact .inl o
    right
    unfold beats at h
    constructor
    · apply Classical.byContradiction
      intro z
      rw [total (adds b)] at h
      unfold wins at h
      rw [noMixing e o b z] at h
      have q := missesPos k
      grind
    · apply Classical.byContradiction
      intro z
      have d := ceiling (adds b) (planar b e o z) k
      grind
  · intro a
    refine ⟨signed,fullGives e a,realizes,?_⟩
    unfold beats
    rw [ideal.1,ideal.2]
    grind

theorem bareK : Kraus coincide := by
  let proj := fun (s : Fin 2) (x y : I) => if x = y ∧ parity x = s then (1 : Rat) else 0
  refine ⟨[proj 0,proj 1],?_⟩
  funext v x y
  rcases cases4 x with u|u|u|u <;> rcases cases4 y with w|w|w|w <;>
    subst x <;> subst y <;>
    simp [eval,Resolve.sum,gram,proj,coincide,parity,Fin.ofNat] <;> grind

theorem bare : Can p C X coincide ∧ Kraus coincide ∧ seen coincide = 6 ∧ wins coincide = 4 := by
  refine ⟨.old (coVisible _),bareK,?_⟩
  simp [seen,wins,basisWin,phaseWin,mass,off,coincide,box,outer,plusV,minusV,parity,Fin.ofNat]
    <;> grind

theorem tight (e : Hom F F p) :
    (¬ Full p C X ↔
      ∀ g, Can p C X g → Kraus g → 3 * wins g ≤ 2 * seen g) ∧
    (∃ g, Can p C X g ∧ Kraus g ∧ seen g = 6 ∧ wins g = 4) ∧
    (Full p C X ↔ ∃ g, Can p C X g ∧ Kraus g ∧ seen g = 6 ∧ wins g = 6) := by
  refine ⟨?_,⟨coincide,bare⟩,?_⟩
  · rw [← converts e]
    unfold WinsTest beats
    grind
  · constructor
    · exact fun f => ⟨signed,fullGives e f,realizes,ideal⟩
    · rintro ⟨g,b,k,s,w⟩
      exact (converts e).mp ⟨g,b,k,by unfold beats; rw [s,w]; grind⟩

theorem bulkTest {t : Fin 2} (B : Box t) (s r : Bool) (e : Exchanges (route B s r) p)
    (f : Bulk) (bl : Blind f) (m : Matches f (Contact.repr t)) (C X : Prop) :
    let d := closedLine p p
    (WinsTest d C X ↔ Matches f twist ∨ (C ∧ X)) ∧
    ((¬ (C ∧ X)) → (WinsTest d C X ↔ Matches f twist)) ∧
    (WinsTest d C X ↔ Can d C X signed) ∧
    (WinsTest d C X ↔ Full d C X) ∧
    (WinsTest d C X ↔ ∃ g, Can d C X g ∧ Kraus g ∧ seen g = 6 ∧ wins g = 6) := by
  obtain ⟨l,n,_⟩ := repeated B s r e
  have w := n.trans ((Contact.normal f bl).2 t m).1
  have h := (converts (C:=C) (X:=X) l).trans (exactClosure l)
  have q := h.trans (or_congr w Iff.rfl)
  exact ⟨q,fun a => q.trans (or_iff_left a),
    (converts l).trans ⟨fullGives l,fullOfSign⟩,converts l,(converts l).trans (tight l).2.2⟩

end Duality
#print axioms Duality.noMixing
#print axioms Duality.missesPos
#print axioms Duality.converts
#print axioms Duality.bareK
#print axioms Duality.bare
#print axioms Duality.tight
#print axioms Duality.bulkTest
