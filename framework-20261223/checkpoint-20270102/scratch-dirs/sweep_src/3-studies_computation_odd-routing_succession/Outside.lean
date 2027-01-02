import Necessity
namespace Succession
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
open Obelisk.Readings.MixedWrites.Persistent (V xor)

-- One site is protected. S indexes an arbitrary environment including
-- all the other participants, workspace and any record of earlier probes.
-- Allow even arbitrary updates of that environment based on its full
-- state and the protected site's visible label.
abbrev Test (S : Type) := V × (S → X) → Option V × (S → X)
def observe {S : Type} (x : X × (S → X)) := (x.1.1,x.2)
def probe {S : Type} (k : Separate.Law) (w : Test S) (x : X × (S → X)) :=
  let out := w (observe x)
  (match out.1 with | none => x.1 | some c => k.add x.1 c, out.2)
def allTests {S : Type} (k : Separate.Law) (x : X × (S → X)) : List (Test S) → V × (S → X)
  | [] => observe x
  | w :: ws => allTests k (probe k w x) ws

theorem protectedSite {S : Type} (k : Separate.Law) (x y : X × (S → X))
    (e : observe x = observe y) : allTests k x = allTests k y := by
  funext ws
  induction ws generalizing x y with
  | nil => exact e
  | cons w ws ih =>
    apply ih
    unfold probe
    rw [e]
    have d := congrArg Prod.fst e
    change x.1.1 = y.1.1 at d
    generalize w (observe y) = out
    obtain ⟨c,g⟩ := out
    cases c <;> simp [observe,k.showAdd,d]

theorem outside {S : Type} (env : S → X) {k : Separate.Law} {p : Meet → Bool}
    (a : Travels k p) {s : Meet} (t : Triangle s) (i : Bool) :
    let state := fun j : Bool => if j then hop k i s else s
    let record := fun j => allTests k (selected (state j) i,env)
    let target := fun j => p (state j)
    ¬ Reads record target ∧ Reads (fun j => (record j,target j)) target ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun j => (record j,tag j)) target →
      tag true ≠ tag false := by
  intro state record target
  have eq : record true = record false := by
    apply protectedSite
    have h := square k s i
    simp only [see,Prod.mk.injEq] at h
    refine Prod.ext ?_ rfl
    cases i
    · exact h.2.1
    · exact h.1
  have d : target true ≠ target false := by
    change p (hop k i s) ≠ p s
    rw [forced.mp a s t i]
    cases p s <;> decide
  refine ⟨fun r => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro j l e;exact congrArg Prod.snd e
  · intro Z tag r e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ (Prod.ext eq e))
