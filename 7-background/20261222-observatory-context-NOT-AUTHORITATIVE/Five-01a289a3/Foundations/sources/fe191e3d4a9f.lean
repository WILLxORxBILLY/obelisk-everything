import Boundary
import Interference

/-! What scalar comparisons of composition orders can produce.
A turn measured on each triple is reusable independently of its surroundings.
No law identifying those triple turns with a prescribed bulk is assumed. -/
open ObeliskV6.Bridges ObeliskV6.Cited.PointedMorita
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy
set_option maxHeartbeats 4000000

abbrev Reassociate := G → G → G → Rat
-- The two paths from (((ab)c)d) to a(b(cd)).
def longPath (R : Reassociate) (a b c d : G) :=
  R a b c + R a (gmul b c) d + R b c d
def shortPath (R : Reassociate) (a b c d : G) :=
  R (gmul a b) c d + R a b (gmul c d)
def difference (R : Reassociate) : Bulk :=
  fun a b c d => longPath R a b c d - shortPath R a b c d

-- Attach any scalar to a binary junction. The phase difference is
-- right-associated minus left-associated, in turns.
def reassociate (J : G → G → Rat) : Reassociate := fun p q r =>
  (J q r + J p (gmul q r)) - (J p q + J (gmul p q) r)

theorem pair_coherent (J : G → G → Rat) : difference (reassociate J) = zero := by
  funext p q r s
  simp only [difference, longPath, shortPath, reassociate, gmul_assoc, zero]
  grind

theorem path_formula (R : Reassociate) : difference R = cob3 gmul R := by
  funext p q r s
  simp only [difference, longPath, shortPath, cob3]
  grind

theorem path_cocycle (R : Reassociate) : CocycleQZ gmul (difference R) := by
  intro p q r s t
  refine ⟨0, ?_⟩
  simp only [cob4, path_formula, cob3, gmul_assoc]
  push_cast
  grind

theorem path_flat (R : Reassociate) (K : G → Bool) : TrivialOn gmul K (difference R) := by
  rw [path_formula]
  exact ⟨R, fun _ _ _ _ _ _ _ _ => ⟨0, by push_cast; grind⟩⟩

-- Can a single table of triple comparisons account for all the relative
-- phases on this set without referring to the fourth input?
def ScalarExplanation (f : Bulk) (K : G → Bool) :=
  ∃ R : Reassociate, ∀ p q r s, K p = true → K q = true → K r = true → K s = true →
    ∃ n : Int, f p q r s + shortPath R p q r s - longPath R p q r s = n

theorem explanation (f : Bulk) (K : G → Bool) :
    ScalarExplanation f K ↔ TrivialOn gmul K f := by
  have e (R : Reassociate) (p q r s : G) :
      f p q r s + shortPath R p q r s - longPath R p q r s =
      f p q r s - cob3 gmul R p q r s := by
    rw [← path_formula]
    unfold difference
    grind
  simp only [ScalarExplanation, TrivialOn, e]

theorem local_vs_global (K : G → Bool) (h0 : K 0 = true)
    (cl : ∀ p q, K p = true → K q = true → K (gmul p q) = true) :
    ScalarExplanation twist K ↔ K ≠ univ :=
  (explanation _ _).trans (RestrictionAudit.restriction K h0 cl)

theorem exact_failure (f : Bulk) (hf : Blind f) :
    ¬ ScalarExplanation f univ ↔ Matches f twist := by
  rw [explanation, ← (minimal f hf 0).2.1, single_test f hf tt QuaternionDomainWall.tt_central 0]
  exact and_iff_right (by decide)

-- Every global table fails the positive panel test, even when it has a
-- nontrivial numerical phase on individual quadruples.
theorem scalar_obstruction (R : Reassociate) (d : G) (hd : Central d) (i : Fin 4) :
    ¬ Panel (difference R) d i (fun _ => True) :=
  fun h => panel_excludes _ _ hd i h (path_flat R univ)

-- The untwisted model even admits a nonconstant pair phase, exact pentagon
-- coherence and a coherent order experiment with perfect contrast.
def tagged (p q : G) : Rat := if p = a ∧ q = b then 1/2 else 0

open Circuit in
theorem coherent_flat_model :
    Blind zero ∧ TrivialOn gmul univ zero ∧
    difference (reassociate tagged) = zero ∧
    reassociate tagged a b c = -1/2 ∧
    plus (productState odd even) = 1 ∧
    plus (pull echo (productState odd even)) = 0 ∧
    ¬ Glue zero tt 0 beta :=
  ⟨controls.1, flat _, pair_coherent _, by decide +kernel,
    different_orders.1, different_orders.2.1, (doubling 0).1⟩

#print axioms pair_coherent
#print axioms path_cocycle
#print axioms path_flat
#print axioms local_vs_global
#print axioms exact_failure
#print axioms scalar_obstruction
#print axioms coherent_flat_model
end TwistStudy
