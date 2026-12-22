import Obelisk
open Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.meridian_square
#print axioms Obelisk.arms_equal
#print axioms Obelisk.swap_exchanges_strict_domains
#print axioms Obelisk.fourBin_paired_pooled_witness
#print axioms Obelisk.SetpointPairing.setpoint_pairing_without_labels
#print axioms Obelisk.SetpointPairing.interleaved_cell_not_admissible
#check FormOverlap.minimum_overlap
#print axioms FormOverlap.minimum_overlap

theorem visualExchange :
    (∀ e ∈ SetpointPairing.prepP (1/8 : Rat) (3/8) (5/8) (7/8), IsCell (ofPair e.1 e.2 ())) ∧
    (∀ e ∈ SetpointPairing.prepQ (1/8 : Rat) (3/8) (5/8) (7/8), IsCell (ofPair e.1 e.2 ())) := by
  have w := SetpointPairing.setpoint_pairing_without_labels (1/8 : Rat) (3/8) (5/8) (7/8) ()
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact ⟨w.1, w.2.1⟩
#print axioms visualExchange

theorem interleavedControl : ¬IsCell (ofPair (5/8 : Rat) (3/8) ()) :=
  SetpointPairing.interleaved_cell_not_admissible _ _ _ (by decide +kernel)
#print axioms interleavedControl

theorem lostPairing : ¬ ∃ decode : {y // ∃ _ : Bool, () = y} → Bool,
    ∀ b : Bool, decode ⟨(), b, rfl⟩ = b := by
  intro h
  have heq := (recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h false true rfl
  exact Bool.noConfusion heq
#print axioms lostPairing

theorem oneBit : ∃ decode : Bool → Bool, ∀ q : Bool,
    decode (decide (((1/8 : Rat), (5/8 : Rat)) ∈
    (if q then SetpointPairing.prepQ else SetpointPairing.prepP) (1/8) (3/8) (5/8) (7/8))) = q := by
  exact ⟨Bool.not, by intro q; cases q <;> decide +kernel⟩
#print axioms oneBit

-- The time series is an external input. This pointwise decoder accepts any schedule.
def windowPairs (q : Bool) :=
  (if q then SetpointPairing.prepQ else SetpointPairing.prepP) (1/8 : Rat) (3/8) (5/8) (7/8)

theorem decodeWindows (signal : Nat → Fin 10 → Bool) :
    ∃ decode : Bool → Bool, ∀ t m,
      decode (decide (((1/8 : Rat), (5/8 : Rat)) ∈ windowPairs (signal t m))) = signal t m := by
  obtain ⟨decode, ok⟩ := oneBit
  exact ⟨decode, fun t m => ok (signal t m)⟩
#print axioms decodeWindows
