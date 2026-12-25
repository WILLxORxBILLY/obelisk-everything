import Obelisk
/-! # The chain against the existing Obelisk core (v6 `core/`, Lean 4.36.0)
Framework session, Dec 25. This file imports the existing core, which builds in full
(1,914 jobs, no errors, no `sorry`, no custom axioms), and shows that the chain's
definitions are the core's definitions. Then it records the core theorems that already
prove chain steps. -/
open ObeliskV6.Bridges.FourStates

/-! ## The chain's objects are the core's objects -/
-- Step 6: fusion is XOR of the rails, by the core's own definition.
theorem fuse_is_xor (p q : S) : fuse p q = (p.1 ^^ q.1, p.2 ^^ q.2) := rfl
-- Step 1: the two dualities are the swap s and complement-after-swap N ∘ s.
theorem d1_is_swap (p : S) : d1 p = (p.2, p.1) := rfl
theorem d2_is_complement_of_swap (p : S) : d2 p = (!p.2, !p.1) := rfl
-- Steps 3 and 5: the core's crossing Bq is (2x − y mod 4, x), the chain's crossing.
theorem Bq_is_chain_crossing : ∀ x y : Fin 4, Bq (x.val, y.val) = ((2 * x.val + 8 - y.val) % 4, x.val) := by decide
-- Step 5: in rails, the chain's derived active rule F(x,y) = x ⊕ s(x ⊕ y) is the core's crossing.
def rail : Nat → S | 0 => isS | 1 => neitherS | 2 => isNotS | _ => bothS
def chainF (x y : S) : S := let d := (x.1 ^^ y.1, x.2 ^^ y.2); (x.1 ^^ d.2, x.2 ^^ d.1)
theorem chainF_is_core_crossing : ∀ x y : Fin 4, chainF (rail x.val) (rail y.val) = rail (sq4 x.val y.val) := by decide
-- the chart labels agree with the core's rails
theorem rails_agree : rail 0 = isS ∧ rail 1 = neitherS ∧ rail 2 = isNotS ∧ rail 3 = bothS := ⟨rfl, rfl, rfl, rfl⟩

/-! ## Core theorems that already prove chain steps (statements printed by #check) -/
#check @Obelisk.recovery_iff_constant_on_fibres                  -- step 10
#check @ObeliskV6.Bridges.FourStates.B_braid                     -- steps 3, 44 (chart form)
#check @ObeliskV6.Bridges.FourStates.B_order                     -- step 5 (order 4)
#check @ObeliskV6.Bridges.FourStates.dualities_match             -- step 1
#check @ObeliskV6.Bridges.FourStates.no_equivariant_merge        -- steps 46-48 (same shape)
#check @ObeliskV6.Bridges.FourStates.holonomy_gauge_invariant    -- step 38
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.DistinctionFrame.arbitrary_lifts_anticommute  -- step 8
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.DistinctionFrame.neither_harmonic_forced      -- steps 1, 12
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.DistinctionFrame.constitutive_primitives_emerge -- steps 9, C4
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.DistinctionFrame.constitutive_four_det         -- step 9
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.DistinctionFrame.invariant_form_unique         -- steps 9, 12
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.noPreferred_forces_q8                         -- step 28
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.signed_turn_classified                        -- steps 4, 5
#check @ObeliskV6.Bridges.ConstitutiveDistinctions.otherness_eq_chiB                             -- steps 1, 6
#check @ObeliskV6.Bridges.ChartForced.chart_forced                                               -- steps 9, 15
#check @ObeliskV6.Bridges.DictionaryForced.dictionary_forced                                     -- steps 7, 8
#check @ObeliskV6.Bridges.Information.OneBitHarmonic.one_bit_harmonic                            -- step 41
#print axioms fuse_is_xor
#print axioms Bq_is_chain_crossing
#print axioms chainF_is_core_crossing
#print axioms ObeliskV6.Bridges.ConstitutiveDistinctions.DistinctionFrame.constitutive_primitives_emerge
#print axioms ObeliskV6.Bridges.ConstitutiveDistinctions.noPreferred_forces_q8
