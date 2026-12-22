import Choice
namespace Continuing
open Compatibility
open Moving (active axis compose Good Legal Pure)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul gmul_assoc pq pq_hom)
set_option maxHeartbeats 12000000

-- Given the continuing history, the new history distinguishes active
-- contributions. This has to be tested separately from returning u.
def Faithful (f : Law) := ∀ u v w, active u v → active u w → f u v = f u w → v = w

theorem roles (f : Law) (h : Legal f) (v w : G) (a : active v w) :
    active w v ∧ active (gmul v w) w ∧ active w (gmul w v) ∧ active w (f v w) := by
  have t : ∀ v w x : G, active v w → ok ⟨x,v,w⟩ →
      active w v ∧ active (gmul v w) w ∧ active w (gmul w v) ∧ active w x := by decide +kernel
  exact t v w _ a (h v w a true)

theorem cancellation {f : Law} (h : Legal f) (internalCut : SameCut f f)
    (ordinaryCut : SameCut f bundle) (v w : G) (a : active v w) :
    f w (f v w) = f w (gmul w v) := by
  obtain ⟨b,c,d,_⟩ := roles f h v w a
  rw [← internalCut w v w b c a d,ordinaryCut w v w b c a d,bundleValue]

theorem general {f : Law} (h : Legal f) (internalCut : SameCut f f)
    (ordinaryCut : SameCut f bundle) : Faithful f ↔ Matches f true := by
  constructor
  · intro k v w a
    have s := (roles f h v w a).2.2
    exact k w _ _ s.2 s.1 (cancellation h internalCut ordinaryCut v w a)
  · intro m u v w a b e
    rw [m u v a,m u w b] at e
    exact (by decide +kernel : ∀ u v w : G, compose true u v = compose true u w →
      v = w) u v w e

-- Erase the independent central coordinate of the incoming history.
def drop (x : G) : G := ⟨x.val % 8,by omega⟩
def loses (u v : G) := gmul (drop v) u
theorem dropLaw :
    (∀ v w, drop (gmul v w) = gmul (drop v) (drop w)) ∧
    (∀ v, drop (drop v) = drop v ∧ pq (drop v) = pq v) := by decide +kernel

theorem weakCuts : SameCut loses loses ∧ SameCut loses bundle ∧ ¬ Faithful loses := by
  obtain ⟨m,d⟩ := dropLaw
  refine ⟨?_,?_,?_⟩
  · intro u v w _ _ _ _
    unfold loses;rw [m,(d w).1,gmul_assoc]
  · intro u v w _ _ _ _
    rw [bundleValue];unfold loses;rw [m,gmul_assoc]
  · intro k
    exact (by decide : (2 : G) ≠ 10) (k 1 2 10 (by decide) (by decide) (by decide))

theorem stillReturns : Legal loses ∧
    (∀ u v, active u v → loses (loses u v) v = minus u) ∧
    (∀ u v, active u v → ∀ i, yes (Moving.seat i (loses u v) u v) = !i) := by
  unfold Legal
  decide +kernel

theorem stillRecovers : Good loses := by
  apply (Moving.criterion stillReturns.1).mpr
  intro u v x y a b e
  have d := congrArg (fun t => decide (pq t = 4)) e
  change yes (Moving.seat true (loses u v) u v) =
    yes (Moving.seat false (loses x y) x y) at d
  rw [stillReturns.2.2 u v a,stillReturns.2.2 x y b] at d
  contradiction

theorem weakReturns : Returns loses := by
  intro u w _ h
  have d : ∀ (x : G) (p : List G), run loses x p = gmul (drop (ordinary 0 p)) x := by
    have prod (p : List G) (x : G) : ordinary x p = gmul (ordinary 0 p) x := by
      have e : ∀ x : G, gmul 0 x = x ∧ gmul x 0 = x := by decide
      induction p generalizing x with
      | nil => exact (e x).1.symm
      | cons v p ih =>
        change ordinary (gmul v x) p = gmul (ordinary (gmul v 0) p) x
        rw [(e v).2,ih (gmul v x),ih v,gmul_assoc]
    intro x p
    induction p generalizing x with
    | nil => exact (by decide : ∀ x, x = gmul (drop 0) x) x
    | cons v p ih =>
      change run loses (loses x v) p = gmul (drop (ordinary (gmul v 0) p)) x
      rw [ih,prod p (gmul v 0),(by decide : ∀ v : G, gmul v 0 = v) v,dropLaw.1,gmul_assoc]
      rfl
  have e := (nativeReturns u w).mp h
  have act (p : List G) (x y : G) :
      ordinary (gmul x y) p = gmul (ordinary x p) y := by
    induction p generalizing x with
    | nil => rfl
    | cons v p ih =>
      change ordinary (gmul v (gmul x y)) p = gmul (ordinary (gmul v x) p) y
      rw [← gmul_assoc,ih]
  have q := act w 0 u
  rw [(by decide : ∀ x : G, gmul 0 x = x) u,e] at q
  have z := (by decide +kernel : ∀ a b : G, b = gmul a b → a = 0) _ _ q
  rw [d,z]
  exact (by decide : ∀ x : G, gmul (drop 0) x = x) u
