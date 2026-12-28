import OrderDifference

/-! The endpoint transformation, when it exists, is a uniquely determined
involution. The extra parity coordinate is derived from regularity. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def shear (g : G) := if aa g = 1 then gmul (4 : G) g else g

theorem label (ok : m.Test) (h : Swap m i j d) : home d = (4 : G) := by
  have a := (same m ok (0,0) (d ++ [j,i]) [i,j]).mp (by rw [at_append]; exact h.2 _)
  rw [(Joint.append false (wired false) _ _).1] at a
  exact (by decide +kernel : ∀ i j : Key, i ≠ j → ∀ g,
    gmul g (home [j,i]) = home [i,j] → g = (4 : G)) i j h.1 _ a

theorem action (ok : m.Test) (h : Swap m i j d) (w : Path) :
    home (change d w) = shear (home w) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [change,(Joint.append false (wired false) _ _).1,label ok h,home,ih,home]
    exact (by decide +kernel : ∀ i : Key, ∀ g : G,
      gmul (4 : G) (gmul (mark i) (shear g)) = shear (gmul (mark i) g)) _ _

theorem works_iff (r : Reuse m x) (h : Swap m i j d) : Works m x d ↔ m.Regular := by
  refine ⟨necessary r h,fun reg => (fibres _ _).mpr ?_⟩
  have ok := m.regular_iff.mpr reg
  intro u v e
  apply (same m ok x _ _).mpr
  rw [action ok h,action ok h,(same m ok x u v).mp e]

def Implements (m : Machine) (x : X) (d : Path) (f : Move) :=
  f x = x ∧ ∀ a y, f (step m a y) = act m d (step m a (f y))

theorem run_switch {f : Move} (p : Implements m x d f) (w : Path) :
    f (act m w x) = act m (change d w) x := by
  induction w with
  | nil => exact p.1
  | cons a w ih =>
    rw [next,← ih]
    exact p.2 _ _

theorem switch_iff (r : Reuse m x) (h : Swap m i j d) :
    (∃ f, Implements m x d f) ↔ m.Regular := by
  constructor
  · rintro ⟨f,p⟩
    apply necessary r h
    exact (fibres _ _).mpr fun u v e => (run_switch p u).symm.trans
      ((congrArg f e).trans (run_switch p v))
  · intro reg
    obtain ⟨dec,t⟩ := (works_iff r h).mpr reg
    let f : Move := fun y => dec ⟨y,onto r x y⟩
    have eval (w) : f (act m w x) = act m (change d w) x := t w
    refine ⟨f,eval [],fun a y => ?_⟩
    obtain ⟨w,rfl⟩ := onto r x y
    rw [eval,← next]
    exact eval (a::w)

theorem rigidity (r : Reuse m x) (h : Swap m i j d) {f : Move} (p : Implements m x d f) :
    (∀ y, f (f y) = y) ∧ (∀ g, Implements m x d g → g = f) ∧
    (∀ y, (f y).1 = y.1) ∧ (∀ a, f (step m a x) ≠ step m a x) := by
  have ok := m.regular_iff.mpr ((switch_iff r h).mp ⟨_,p⟩)
  refine ⟨fun y => ?_,fun g b => ?_,fun y => ?_,fun a => ?_⟩
  · obtain ⟨w,rfl⟩ := onto r x y
    rw [run_switch p,run_switch p]
    apply (same m ok x _ _).mpr
    rw [action ok h,action ok h]
    exact (by decide +kernel : ∀ g, shear (shear g) = g) _
  · funext y
    obtain ⟨w,rfl⟩ := onto r x y
    rw [run_switch p,run_switch b]
  · obtain ⟨w,rfl⟩ := onto r x y
    induction w with
    | nil => exact congrArg Prod.fst p.1
    | cons a w ih =>
      change (f (step m a (act m w x))).1 = (step m a (act m w x)).1
      rw [p.2,hidden h,visible,visible,ih]
  · rw [p.2,p.1]; exact free h _

#print axioms action
#print axioms works_iff
#print axioms switch_iff
#print axioms rigidity
#print axioms label
#print axioms run_switch
end TwistStudy.Memory.React
