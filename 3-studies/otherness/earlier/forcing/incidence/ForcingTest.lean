import Cohen
import Counter
import Unique

/-!
The paired-realization test, first with the fixed exchanges only, then with
the same exchange available at arbitrary anchors.
-/
namespace ExchangeIncidence
open Forcing
open Obelisk.ExteriorField Obelisk.SharedPorts
noncomputable section

namespace Collision
open Forcing.Incidence.Counter

/-- Pull data back to the same set of names along either identification. -/
def chart (b : Bool) : Point → Point := if b then Forcing.Incidence.Counter.flip else id

def localData (b : Bool) :=
  (chart b none, chart b (some 0), chart b (some 1), chart b (some (-1)),
    chart b ∘ neg ∘ chart b, chart b ∘ inv ∘ chart b)

def target (b : Bool) := interleaves (chart b (some 1)) (chart b (some 2))

theorem hidden : localData false = localData true ∧ target false ≠ target true := by
  have fneg : Forcing.Incidence.Counter.flip ∘ neg ∘ Forcing.Incidence.Counter.flip = neg := by
    funext t
    exact (preserves_neg (Forcing.Incidence.Counter.flip t)).trans (congrArg neg (Forcing.Incidence.Counter.twice t))
  have finv : Forcing.Incidence.Counter.flip ∘ inv ∘ Forcing.Incidence.Counter.flip = inv := by
    funext t
    exact (preserves_inv (Forcing.Incidence.Counter.flip t)).trans (congrArg inv (Forcing.Incidence.Counter.twice t))
  obtain ⟨h0,h1,h2,h3⟩ := marked
  constructor
  · simp [localData,chart,h0,h1,h2,h3,fneg,finv]
  · intro eq
    exact changes.2.1 (Eq.mpr eq changes.2.2)

theorem local_split : Function.Surjective (differs (r := localData) target) :=
  split_of_witness ⟨false,true,hidden⟩
end Collision

/-- All port pairs here are disjoint and internally distinct. -/
structure Test where
  a : P
  b : P
  c : P
  d : P
  ab : Distinct a b
  ac : Distinct a c
  ad : Distinct a d
  bc : Distinct b c
  bd : Distinct b d
  cd : Distinct c d

def test (x : Test) (p : P) : Prop :=
  Distinct x.a p ∧ Distinct x.b p ∧ Match (J x.a x.b p x.c) x.d

def linked (x : Test) := Linked ⟨x.a,x.b⟩ ⟨x.c,x.d⟩

theorem full : Recovers test linked := by
  refine ⟨fun z => ∃ p, z.val p, ?_⟩
  intro x
  exact propext (through_iff x.ab x.ac x.ad)

theorem cannot_split (w : Twin test) : differs linked w = false :=
  (all_agree _ _).mp full w

end
end ExchangeIncidence
#print axioms ExchangeIncidence.Collision.local_split
#print axioms ExchangeIncidence.cannot_split

