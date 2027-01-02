import Obelisk
open ObeliskV6.Bridges.IsingBraidImage
open ObeliskSearch
namespace BraidStudy
def intensity (m : BraidM3) := 1 + m.a + m.e + m.i
def panel (m : BraidM3) :=
  (intensity m, intensity (m.mul R1), intensity (m.mul R2),
   intensity ((m.mul R1).mul R2))

set_option maxHeartbeats 4000000 in
theorem separates : rotations.all (fun x => rotations.all fun y =>
    !(panel x == panel y) || x == y) = true := by decide +kernel

theorem recover : ∃ decode : {r // ∃ x : {m // m ∈ rotations}, panel x.val = r} → BraidM3,
    ∀ x : {m // m ∈ rotations}, decode ⟨panel x.val, x, rfl⟩ = x.val := by
  apply (Obelisk.recovery_iff_constant_on_fibres
    (fun x : {m // m ∈ rotations} => panel x.val) (fun x => x.val)).mpr
  intro x y h
  have z := List.all_eq_true.mp (List.all_eq_true.mp separates x.val x.property) y.val y.property
  change panel x.val = panel y.val at h
  simp [h] at z
  exact z

theorem collision :
    intensity (R1.mul R1) = intensity (R2.mul R2) ∧
    intensity ((R1.mul R1).mul R1) ≠ intensity ((R2.mul R2).mul R1) := by decide

-- Singleton cuts with either choice of reference sign. A success means all
-- independent parities have been read. Future tests can be freely appended.
def edge {I : Type} (i : I) (p : I × Bool) : Prop := p.1 = i
theorem irr {I : Type} : Irredundant (edge (I := I)) := by
  intro i j h
  exact ⟨(j,false),rfl, fun e => h (Eq.symm e)⟩

theorem future {I : Type} (s t : I × Bool → Prop) :
    SameFuture edge s t ↔ ∀ i, (∃ b, s (i,b)) ↔ (∃ b, t (i,b)) := by
  have a (u : I × Bool → Prop) (i : I) : Hit (edge i) u ↔ ∃ b, u (i,b) := by
    constructor
    · rintro ⟨⟨j,b⟩,h,hb⟩
      change j = i at h
      subst j
      exact ⟨b,hb⟩
    · rintro ⟨b,hb⟩
      exact ⟨(i,b),rfl,hb⟩
  rw [memory_iff irr]
  simp only [a]

def answers {I : Type} (x : I → Bool) (p : I × Bool) := xor (x p.1) p.2
theorem identifies {I : Type} (s : I × Bool → Prop) :
    (∀ x y : I → Bool, (∀ p, s p → answers x p = answers y p) → x = y) ↔
    ∀ i, ∃ b, s (i,b) := by
  classical
  constructor
  · intro h i
    apply Classical.byContradiction
    intro no
    have e := h (fun _ => false) (fun j => decide (j = i)) (by
      rintro ⟨j,b⟩ hb
      have ne : j ≠ i := by
        intro hji
        subst j
        exact no ⟨b,hb⟩
      simp [answers,ne])
    have z := congrFun e i
    simp at z
  · intro h x y eq
    funext i
    obtain ⟨b,hb⟩ := h i
    have z := eq (i,b) hb
    cases b <;> simp [answers] at z <;> exact z
-- A common unknown sign and the adjacent-pair exponents.
def knots {I : Type} (x : Bool × (I → Bool)) : Option I → Bool
 | none => x.1
 | some i => xor x.1 (x.2 i)
def unpack {I : Type} (k : Option I → Bool) :=
  (k none, fun i => xor (k none) (k (some i)))
theorem unpack_knots {I : Type} (x : Bool × (I → Bool)) : unpack (knots x) = x := by
  rcases x with ⟨b,y⟩
  cases b <;> simp [knots,unpack]
theorem knots_unpack {I : Type} (k : Option I → Bool) : knots (unpack k) = k := by
  funext o
  cases o with
  | none => rfl
  | some i =>
    simp only [knots,unpack]
    cases k none <;> cases k (some i) <;> rfl
theorem sign_required {I R : Type} (record : Bool × (I → Bool) → R)
    (h : ∀ a b, record a = record b → knots a = knots b) (x y : Bool × (I → Bool))
    (e : record x = record y) : x = y := by
  exact (unpack_knots x).symm.trans ((congrArg unpack (h x y e)).trans (unpack_knots y))
end BraidStudy
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms BraidStudy.separates
#print axioms BraidStudy.recover
#print axioms BraidStudy.collision
#print axioms BraidStudy.irr
#print axioms BraidStudy.future
#print axioms BraidStudy.identifies

#print axioms BraidStudy.unpack_knots
#print axioms BraidStudy.knots_unpack
#print axioms BraidStudy.sign_required
