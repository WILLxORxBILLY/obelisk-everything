import Parity
namespace Continuing
open Compatibility
open Moving (active axis compose Good Legal Pure)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul gmul_assoc)
open ObeliskV6.Bridges.ExchangeSelectors.Return (state name step)
set_option maxHeartbeats 6000000

def Matches (f : Law) (r : Bool) :=
  ∀ x y, active x y → f x y = compose r x y

theorem agrees {f : Law} {r : Bool} (a : Matches f r) (u : G) (w : List G)
    (h : live u w) : run f u w = run (compose r) u w := by
  suffices ∀ x b, x = mark b u →
      run f x w = run (compose r) x w by exact this u false rfl
  induction w generalizing u with
  | nil => intros;rfl
  | cons v w ih =>
    rintro _ b rfl
    obtain ⟨p,t⟩ := h
    rw [run,run,a _ _ (table u v p b).1]
    cases r
    · exact ih _ t _ (!b) (table u v p b).2
    · have m : ∀ x y b, compose true (mark b x) y = mark b (gmul y x) := by decide +kernel
      exact ih _ t _ b (m _ _ _)

-- The contributor is measured by executing its two parts on a clean
-- register, via the same guarded step used on occupied registers.
def bundle (v w : G) := name (step w (step v (state 0)))
theorem bundleValue (v w : G) : bundle v w = gmul w v := by
  have h : ∀ x : G, name (state x) = x := by decide
  have z : ∀ x : G, gmul x 0 = x := by decide
  simp only [bundle,step,h,z]

def SameCut (f g : Law) :=
  ∀ u v w, active u v → active (gmul v u) w → active v w → active u (gmul w v) →
    f (f u v) w = f u (g v w)

theorem relative (r s : Bool) :
    SameCut (compose r) (compose s) ↔ r = s := by
  constructor
  · intro h
    have p := h 13 10 9 (by decide) (by decide) (by decide) (by decide)
    revert p;cases r <;> cases s <;> decide
  · rintro rfl u v w _ _ _ _
    exact internal r u v w

def Returns (f : Law) :=
  ∀ u w, live u w → execute (state u) w = state u → run f u w = u

theorem nativeReturns (u : G) (w : List G) :
    execute (state u) w = state u ↔ ordinary u w = u := by
  rw [native]
  constructor
  · intro h
    have d : ∀ x : G, name (state x) = x := by decide
    exact (d _).symm.trans ((congrArg name h).trans (d _))
  · intro h;rw [h]

def test := [10,9,bundle 9 10]
theorem grounded :
    live 13 test ∧ (∀ x, execute (state x) test = state x) ∧
    run (compose true) 13 test = 13 ∧ run (compose false) 13 test = 9 ∧
    bundle 9 10 = 7 := by
  have p : live 13 test := by
    simp only [test,live];decide
  refine ⟨p,?_,by decide,by decide,by decide⟩
  intro x
  apply (nativeReturns x _).mpr
  exact (by decide +kernel : ∀ x, ordinary x test = x) x

theorem oneLoop {f : Law} (l : Legal f) (p : Pure f) (g : Good f) :
    run f 13 test = 13 ↔ Matches f true := by
  constructor
  · intro e
    obtain ⟨r,a⟩ := (Moving.uniform l p).mp g
    rw [agrees a _ _ grounded.1] at e
    cases r
    · rw [grounded.2.2.2.1] at e;contradiction
    · exact a
  · intro a
    rw [agrees a _ _ grounded.1];exact grounded.2.2.1

theorem allLoops {f : Law} (l : Legal f) (p : Pure f) (g : Good f) :
    Returns f ↔ Matches f true := by
  constructor
  · intro h
    exact (oneLoop l p g).mp (h _ _ grounded.1 (grounded.2.1 13))
  · intro a u w h t
    rw [agrees a u w h];exact (nativeReturns u w).mp t

theorem neutralPrimitive {f : Law} (l : Legal f) (p : Pure f) (g : Good f)
    (u : G) (w : List G) (h : live u w) (m : primitive w)
    (e : execute (state u) w = state u) : run f u w = u := by
  obtain ⟨r,a⟩ := (Moving.uniform l p).mp g
  rw [agrees a u w h]
  have d := (nativeReturns u w).mp e
  cases r
  · exact (primitiveNull u w m h d).2
  · exact d

theorem grouping {f : Law} (l : Legal f) (p : Pure f) (g : Good f) :
    SameCut f bundle ↔ Matches f true := by
  constructor
  · intro h
    obtain ⟨r,a⟩ := (Moving.uniform l p).mp g
    cases r
    · have e := h 13 10 9 (by decide) (by decide) (by decide) (by decide)
      rw [a 13 10 (by decide),a _ 9 (by decide),a 13 _ (by decide)] at e
      contradiction
    · exact a
  · intro a u v w t b _ c
    rw [a _ _ t,bundleValue]
    change f (gmul v u) w = f u (gmul w v)
    rw [a _ _ b,a _ _ c]
    exact internal true u v w
