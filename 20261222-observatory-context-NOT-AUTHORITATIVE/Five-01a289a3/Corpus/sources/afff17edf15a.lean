import Third
import Force.Incidence
namespace Directions
namespace Positive
open Static
set_option maxHeartbeats 3000000
variable {V I J K : Type} [Fintype I] [Fintype J] [DecidableEq K]
variable {s : Space V} [Fintype (Site s)]
variable (G : Certificate (Site s) I J)
variable (link : ∀ x y, G.adj x y ↔ pos s x y)
include link

theorem third_signature (a b : Site s) (e : pos s a b) :
    triple G a b (third s a b e) := by
  refine ⟨(link _ _).mpr e,?_⟩
  intro z
  rw [link,link,link]
  change s.B (s.add a.val b.val) z.val = true ↔
    ¬(s.B a.val z.val = true ↔ s.B b.val z.val = true)
  rw [s.bil]
  cases s.B a.val z.val <;> cases s.B b.val z.val <;> decide

theorem signature_unique (F : Frame s K) (a b c : Site s) (e : pos s a b)
    (h : triple G a b c) : c = third s a b e := by
  apply Subtype.ext
  apply F.sep
  intro j
  let z : Site s := ⟨F.e j,F.unit j⟩
  have w : pos s c z ↔ pos s (third s a b e) z := by
    rw [← link,← link,h.2 z,(third_signature G link a b e).2 z]
  change s.B c.val (F.e j) = true ↔ s.B (third s a b e).val (F.e j) = true at w
  cases u : s.B c.val (F.e j) <;> cases v : s.B (third s a b e).val (F.e j) <;> simp [u,v] at w ⊢

theorem pair_to_composition (F : Frame s K) (h : localPaths G) (p : globalPaths G)
    (f : Site s → Site s) (positive : ∀ x y, pos s x y → pos s (f x) (f y))
    (nc : ¬ coloring G f) :
    Function.Bijective f ∧
    (∀ x y (e : pos s x y), f (third s x y e) = third s (f x) (f y) (positive x y e)) ∧
    Recover f id := by
  have k : Keeps G f := fun x y e => (link _ _).mpr (positive _ _ ((link x y).mp e))
  obtain ⟨bij,d,r⟩ := rigid G f k h p nc
  exact ⟨bij,fun x y e => signature_unique G link F _ _ _ _ (d x y _ (third_signature G link x y e)),r⟩

omit link in
theorem reversal_capacity (m : Nat) (n : 3 ≤ m) (minus : Bool)
    (reversal : 4 ≤ m ∨ minus = true)
    (v : Fintype.card (Site s) = (if minus then 2^m+1 else 2^m-1) * 2^(m-1))
    (f : Site s → Site s)
    (cl : coloring G f → ∃ q : Site s → Fin (2*m+1), ∀ x y, q x = q y → f x = f y)
    (ind : ∃ r : Site s → Fin (2^(m-1)), ∀ x y, f x = f y → r x = r y → x = y) :
    ¬ coloring G f := by
  apply no_coloring G f _ _ _ cl ind
  rw [v]
  apply Nat.mul_lt_mul_of_pos_right _ (Nat.pow_pos (by decide : 0 < 2))
  by_cases u : 4 ≤ m
  · have a := exponential_gap m u
    split <;> omega
  · have a : m = 3 := by omega
    rw [a,reversal.resolve_left u]
    decide

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms third_signature
#print axioms signature_unique
#print axioms pair_to_composition
#print axioms reversal_capacity
end Positive
end Directions
