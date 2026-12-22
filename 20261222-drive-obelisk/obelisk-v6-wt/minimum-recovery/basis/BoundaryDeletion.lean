import Locked
import Obelisk.Recovery
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.FinCases

set_option autoImplicit false
namespace MinimumBasis
open Obelisk Locked

abbrev LegalPoint :=
  {p : Pt Rat Unit // ObeliskV6.Bridges.FormBoundary.Reads p p.r 0 ∧ 0 ≤ p.h ∧ p.h ≤ 1}

def Collision (keep : Six → Six) : Prop :=
  ∃ p q : LegalPoint, keep (facts p.val) = keep (facts q.val) ∧ facts p.val ≠ facts q.val

theorem collision_at {keep : Six → Six} {r h s k : Rat}
    {a i g e c z a' i' g' e' c' z' : Prop}
    (p : row r h a i g e c z) (q : row s k a' i' g' e' c' z')
    (same : keep (a,i,g,e,c,z) = keep (a',i',g',e',c',z'))
    (different : (a,i,g,e,c,z) ≠ (a',i',g',e',c',z')) : Collision keep := by
  refine ⟨⟨point r h,p.1,p.2.1,p.2.2.1⟩,⟨point s k,q.1,q.2.1,q.2.2.1⟩,?_⟩
  show keep (facts (point r h)) = keep (facts (point s k)) ∧ _
  rw [p.2.2.2,q.2.2.2]
  exact ⟨same,different⟩

/-- A, E, C and K are selected from the six existing answers. Drop each
    selected answer in turn while keeping the other three. -/
theorem boundary_deletions :
    Collision (mask False False False True True True) ∧
    Collision (mask True False False False True True) ∧
    Collision (mask True False False True False True) ∧
    Collision (mask True False False True True False) := by
  obtain ⟨sil,apex,inside,interface,cell,exterior⟩ := rows
  refine ⟨collision_at apex inside ?_ ?_,
    collision_at sil exterior ?_ ?_,
    collision_at interface cell ?_ ?_,
    collision_at cell exterior ?_ ?_⟩ <;> simp [mask]

theorem collision_precludes_decode {keep : Six → Six} (h : Collision keep) :
    ¬ (∃ d : {y // ∃ p : LegalPoint, keep (facts p.val) = y} → Six,
        ∀ p : LegalPoint, d ⟨keep (facts p.val),p,rfl⟩ = facts p.val) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨p,q,same,different⟩ := h
  exact fun correct => different (correct p q same)

def pattern : Fin 6 → Six
  | 0 => (False,False,False,False,False,False)
  | 1 => (True,False,False,False,True,False)
  | 2 => (False,True,False,False,True,False)
  | 3 => (False,False,True,True,True,True)
  | 4 => (False,False,False,True,False,True)
  | _ => (False,False,False,True,False,False)

theorem six_patterns (p : Pt Rat Unit) : ∃ n, facts p = pattern n := by
  classical
  have contains_apex (h : p.r = 0 ∧ p.h = 1) : InCone p := by
    rcases h with ⟨r,v⟩
    simp [InCone,r,v]
    decide +kernel
  have apex_not_exterior (h : p.r = 0 ∧ p.h = 1) : ¬ IsExteriorSite p := by
    simp [IsExteriorSite,h.2]
  have cell_if (e : IsExteriorSite p) (c : InCone p) : IsCell p := by
    simp only [InCone,IsExteriorSite] at c e
    have hr : p.r = 1 - p.h := by grind
    refine ⟨e, ?_⟩
    unfold TwoSetpointAdmissible radialSetpoint verticalSetpoint InCone
    dsimp
    grind
  by_cases e : IsExteriorSite p
  · have a : ¬ (p.r = 0 ∧ p.h = 1) := fun h => apex_not_exterior h e
    by_cases c : InCone p
    · exact ⟨3, by simp [geometry,decode,pattern,a,e,c,cell_if e c]⟩
    · by_cases z : IsCell p
      · exact ⟨4,by simp [geometry,decode,pattern,a,e,c,z]⟩
      · exact ⟨5,by simp [geometry,decode,pattern,a,e,c,z]⟩
  · have z : ¬ IsCell p := fun h => e h.1
    by_cases a : p.r = 0 ∧ p.h = 1
    · exact ⟨1,by simp [geometry,decode,pattern,a,e,z,contains_apex a]⟩
    · by_cases c : InCone p
      · exact ⟨2,by simp [geometry,decode,pattern,a,e,c,z]⟩
      · exact ⟨0,by simp [geometry,decode,pattern,a,e,c,z]⟩

theorem pattern_injective : Function.Injective pattern := by
  intro x y
  fin_cases x <;> fin_cases y <;> simp [pattern]

theorem all_six_realized (n : Fin 6) : ∃ p : LegalPoint, facts p.val = pattern n := by
  have lift {r h : Rat} {a i g e c z : Prop} (w : row r h a i g e c z) :
      ∃ p : LegalPoint, facts p.val = (a,i,g,e,c,z) :=
    ⟨⟨point r h,w.1,w.2.1,w.2.2.1⟩,w.2.2.2⟩
  obtain ⟨sil,ap,inside,interface,cell,exterior⟩ := rows
  fin_cases n
  · exact lift sil
  · exact lift ap
  · exact lift inside
  · exact lift interface
  · exact lift cell
  · exact lift exterior

theorem six_value_record :
    ∃ r : LegalPoint → Fin 6, ∀ p, pattern (r p) = facts p.val := by
  classical
  refine ⟨fun p => Classical.choose (six_patterns p.val), ?_⟩
  intro p
  exact (Classical.choose_spec (six_patterns p.val)).symm

theorem no_four_value_record :
    ¬ ∃ r : LegalPoint → Fin 4, ∀ x y, r x = r y → facts x.val = facts y.val := by
  classical
  rintro ⟨r, correct⟩
  let representative (n : Fin 6) := Classical.choose (all_six_realized n)
  have represented (n) : facts (representative n).val = pattern n :=
    Classical.choose_spec (all_six_realized n)
  have distinct : Function.Injective (fun n => r (representative n)) := by
    intro i j eq
    apply pattern_injective
    rw [← represented i, ← represented j]
    exact correct _ _ eq
  have bound := Fintype.card_le_of_injective _ distinct
  simp at bound

#print axioms boundary_deletions
#print axioms collision_precludes_decode
#print axioms six_patterns
#print axioms six_value_record
#print axioms no_four_value_record
end MinimumBasis
