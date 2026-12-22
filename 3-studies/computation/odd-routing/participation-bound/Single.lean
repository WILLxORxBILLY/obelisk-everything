import Attain
/-! Any hidden payload at one site. The surrounding registers are prepared
independently of the secret. A single allowed contact can already transfer
the entire visible label onto an output, with an active partner and a known
blank output. All postprocessings of the public report count as guesses. -/
namespace Participation
open Shared Spare Joint ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X I : Type} [DecidableEq I] {p : I}

def transferred (m : Device X) (partner x : X) :=
  m.showV (send m m.start (F (m.showV x) (m.showV partner)))

theorem restoreLabel (m : Device X) (s : X) (live : m.showV s ≠ 0) (x : X) :
    F (transferred m s x) (m.showV s) = m.showV x := by
  unfold transferred
  rw [sent,m.blank]
  exact (show ∀ u v : V, v ≠ 0 → F (0 ^^^ F u v) v = u by decide) _ _ live

def perform (m : Device X) (z : I → X) (a : Test I X Bool p) (x : X) := ask m a (put p z x)
def rule (m : Device X) (s : X) (z : I → X) (a : Test I X Bool p) (v : V) :=
  perform m z a (send m m.start (F v (m.showV s)))

theorem factors (m : Device X) (s : X) (live : m.showV s ≠ 0)
    (z : I → X) (a : Test I X Bool p) (x : X) :
    rule m s z a (transferred m s x) = perform m z a x := by
  apply adaptive
  apply lifted
  rw [restoreLabel _ _ live,sent,m.blank]
  exact (show ∀ u : V, 0 ^^^ u = u by decide) _

theorem reportComplete (m : Device X) (s : X) (live : m.showV s ≠ 0) (z : I → X)
    (a : Test I X Bool p) : Decode (transferred m s) (perform m z a) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (factors m s live z a x).symm.trans
    ((congrArg (rule m s z a) e).trans (factors m s live z a y))

structure TrialRow (X : Type) where
  msg : X
  x : Bool
  y : Bool
def trialGuesses (m : Device X) (z : I → X) (a b : Test I X Bool p) (t : TrialRow X) : Row :=
  ⟨t.x,t.y,perform m z a t.msg,perform m z b t.msg⟩
def parityTrial (m : Device X) (s : X) (d : V → Bool) (t : TrialRow X) :=
  hit (d (transferred m s t.msg)) (t.x ^^ t.y)

theorem singleBound (m : Device X) (s : X) (live : m.showV s ≠ 0)
    (z : I → X) (a b : Test I X Bool p) (ts : List (TrialRow X)) (leak : Nat)
    (hidden : ∀ d, 2*(ts.map (parityTrial m s d)).sum ≤ ts.length + leak) :
    2 * (ts.map (fun t => wins (trialGuesses m z a b t))).sum ≤ 3*ts.length + leak := by
  let d := fun v => rule m s z a v ^^ rule m s z b v
  have eq : correctParity ∘ trialGuesses m z a b = parityTrial m s d := by
    funext t
    simp only [Function.comp_apply,correctParity,trialGuesses,parityTrial,d,factors m s live]
  have pr := hidden d
  rw [← eq,← List.map_map] at pr
  have k := tradeoff (ts.map (trialGuesses m z a b)) leak
  unfold parityWins points at k
  rw [List.length_map] at k
  simpa only [List.map_map,Function.comp_def] using k pr

theorem usable (m : Device X) (s : X) (live : m.showV s ≠ 0) (x : X) :
    (gate m (prepare x s m.start m.start) wireU 0 = x ∧
     gate m (prepare x s m.start m.start) wireU 1 = s ∧
     m.showV (gate m (prepare x s m.start m.start) wireU 3) = transferred m s x) ∧
    F (transferred m s x) (m.showV s) = m.showV x :=
  ⟨⟨rfl,rfl,rfl⟩,restoreLabel m s live x⟩
end Participation
