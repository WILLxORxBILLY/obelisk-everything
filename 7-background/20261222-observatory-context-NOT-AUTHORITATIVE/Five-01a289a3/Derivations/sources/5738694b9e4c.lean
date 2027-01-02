import Selection
namespace Directions
set_option maxHeartbeats 12000000
set_option maxRecDepth 16384
set_option synthInstance.maxSize 8192

def soloQ : Quad 8 := (combine (combine (combine (combine (lin 0) (lin 1)) (combine (lin 2) (lin 3))) (combine (combine (lin 4) (lin 5)) (combine (lin 6) (combine (lin 7) (prod 0 2))))) (combine (combine (combine (prod 1 6) (prod 2 3)) (combine (prod 2 7) (combine (prod 3 6) (prod 3 7)))) (combine (combine (prod 4 5) (prod 4 6)) (combine (prod 4 7) (combine (prod 5 6) (prod 5 7))))))
def soloD (i : Fin 8) : Vec 8 := ([190,193,1,177,41,25,2,11] : List (Vec 8))[i.val]!
def soloTree : Nat := 0x756565558500750065555545004500356757574772006200514246360037002767575747720062005142463600370027000000000037002700000000b600c100000076660067860076660000005693007767000082000025000035259700001777670000820000240000342497000017847400009400001700002717a40000070000000097008700776767578200720055454535003500250000000000250016544444340034002400000000002400164132362600230016000000000016000675650000005597008575000095000015665600000046a4007363000082000005665600000046a500736300008200000400002313a70000030000120200010000

theorem solo_unit : ∀ j : Fin 8, soloQ.Q (unitV j) = true := by decide +kernel
theorem solo_dual : ∀ i j : Fin 8, soloQ.B (soloD i) (unitV j) = delta i j := by decide +kernel
theorem solo_sep : ∀ i : Fin (2^8), nonzeroTest soloQ (BitVec.ofFin i) = true := by decide +kernel
theorem solo_check : ∀ i : Fin (2^8), ok soloQ soloTree (by decide) (BitVec.ofFin i) = true := by decide +kernel
theorem solo_size : ((List.finRange (2^8)).filter fun i => soloQ.Q (BitVec.ofFin i)).length = 136 :=
  by decide +kernel
def solo : Frame (make soloQ) (Fin 8) where
  e := unitV
  d := soloD
  unit := solo_unit
  dual := solo_dual
  sep := separated _ solo_sep
  full := generate _ soloTree (by decide) solo_unit solo_check

theorem solo_unique : ∀ i, Recover (read solo i) Subtype.val ↔ i = 0 := by
  simp only [recover_iff,safe]
  decide +kernel

def LeafAt (i j : Fin 8) : Prop :=
  ∀ t, A solo i t = true ↔ t = j
def ThreeAt (i : Fin 8) : Prop :=
  ∀ a b c d, A solo i a = true → A solo i b = true → A solo i c = true →
    A solo i d = true → a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d

theorem leaf_list : ∀ i j, LeafAt i j → (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 6) := by
  unfold LeafAt
  decide +kernel

theorem leaf_transport (g : Aut solo) : LeafAt (g.val 0) (g.val 2) := by
  have m : LeafAt 0 2 := by unfold LeafAt;decide +kernel
  intro t
  obtain ⟨k,rfl⟩ := g.property.1.2 t
  rw [g.property.2,g.property.1.1.eq_iff]
  exact m _

theorem under_four (g : Aut solo) : ThreeAt (g.val 2) := by
  have m : ThreeAt 2 := by unfold ThreeAt;decide +kernel
  intro a b c d
  obtain ⟨i,rfl⟩ := g.property.1.2 a
  obtain ⟨j,rfl⟩ := g.property.1.2 b
  obtain ⟨k,rfl⟩ := g.property.1.2 c
  obtain ⟨l,rfl⟩ := g.property.1.2 d
  simp only [g.property.2,g.property.1.1.eq_iff]
  exact m _ _ _ _

theorem solo_fixed : fixed solo 0 := by
  intro g
  rcases leaf_list _ _ (leaf_transport g) with t|t
  · exact t.1
  · have m := under_four g
    rw [t.2] at m
    have e := m 1 3 4 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    simp at e

theorem solo_selection : selectable solo :=
  ⟨0,(solo_unique _).mpr rfl,solo_fixed⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms solo_unit
#print axioms solo_dual
#print axioms solo_sep
#print axioms solo_check
#print axioms solo_size
#print axioms solo_unique
#print axioms leaf_list
#print axioms leaf_transport
#print axioms under_four
#print axioms solo_fixed
#print axioms solo_selection
end Directions
