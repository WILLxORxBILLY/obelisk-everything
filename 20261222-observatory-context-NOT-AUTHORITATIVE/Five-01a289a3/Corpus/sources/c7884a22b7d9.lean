import Birth

/-! For any readout that changes only on actual contact, a comparison
with its initial value and the visible activity flags suffices to act
on the accumulated record. No boundary apparatus is used by the map.
A readable equality test and conditional execution are explicit. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {Y : Type} {f : X → Y} {c : Kit}

def toggle [DecidableEq Y] (f : X → Y) (x y : X) :=
  (decide (f y ≠ f x) ^^ active x.1 ^^ active y.1)
def respond [DecidableEq Y] (m : Machine) (f : X → Y) (x : X) (d : Path) (y : X) :=
  if toggle f x y then act m d y else y

theorem trigger [DecidableEq Y] (r : Reuse m x) (s : Stable m f) (v : Varies f) (w : Path) :
    toggle f x (act m w x) = odd (home w) := by
  have k : decide (f (act m w x) ≠ f x) = trace m x w := by
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_iff,response r s v]
  unfold toggle; rw [k,telescope]
  exact (by decide : ∀ a b c : Bool, (a ^^ b ^^ c ^^ b ^^ c) = a) _ _ _

theorem respond_ok [DecidableEq Y] (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (h : Swap m i j d) : Implements m x d (respond m f x d) := by
  have reg := participation r s v
  have ok := m.regular_iff.mpr reg
  obtain ⟨g,t⟩ := (switch_iff r h).mpr reg
  suffices e : respond m f x d = g by rw [e]; exact t
  funext y
  obtain ⟨w,rfl⟩ := onto r x y
  unfold respond
  rw [trigger r s v,run_switch t]
  simp only [odd,decide_eq_true_eq]
  split <;> rename_i k
  · unfold act; rw [← Auxiliary.at_append]
    apply (same m ok x _ _).mpr
    rw [(Joint.append false (wired false) _ _).1,label ok h,action ok h,shear,ite_eq_left k]
  · apply (same m ok x _ _).mpr
    rw [action ok h,shear,ite_eq_right k]

theorem complement (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (law : SameLaw c) (y : X) (a b : Path) :
    act m a y = act m b y ↔ Equivalent c a b ∧ f (act m a y) = f (act m b y) := by
  obtain ⟨k,l⟩ := law
  have reg := participation r s v
  have ok := m.regular_iff.mpr reg
  rw [l]
  constructor
  · intro e
    exact ⟨congrArg _ ((same m ok y _ _).mp e),congrArg f e⟩
  · rintro ⟨e,eq⟩
    by_cases sameG : home a = home b
    · exact (same m ok y _ _).mpr sameG
    have new : gmul (other k) (home a) = home b :=
      (by decide +kernel : ∀ k a b, project k a = project k b → a ≠ b →
        gmul (other k) a = b) _ _ _ e sameG
    have pair : ∃ p q t, perm p q t ∧ home [p,q,t] = other k := by
      cases k
      · exact ⟨1,0,2,by unfold perm; decide,rfl⟩
      · exact ⟨0,1,2,by unfold perm; decide,rfl⟩
    obtain ⟨p,q,t,g,z⟩ := pair
    have moved : act m [p,q,t] (act m a y) = act m b y := by
      unfold act; rw [← Auxiliary.at_append]
      apply (same m ok y _ _).mpr
      rw [(Joint.append false (wired false) _ _).1,z,new]
    have first : (act m a y).1 = (act m b y).1 := by
      rw [← moved]; exact (closedTri m g _).symm
    classical
    have k1 := trigger (reusable (unif r) y) s v a
    have k2 := trigger (reusable (unif r) y) s v b
    unfold toggle at k1 k2
    rw [eq,first,k2] at k1
    exact False.elim (sameG ((by decide +kernel : ∀ k a b, project k a = project k b →
      odd b = odd a → a = b) _ _ _ e k1))

theorem gate (r : Reuse m x) (h : Swap m i j d) :
    UsesContact m ↔ Works m x d := (necessary r).trans (works_iff r h).symm

theorem physical (r : Reuse m x) (h : Swap m i j d) :
    UsesContact m ↔ CanAct m x d := (necessary r).trans (field_iff r h).symm

open Circuit.Routes
theorem to_bulk (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (o : aa g = 1)
    (a : Fin 4) (l : I) {A : Dec} (ha : Decorates f g a l A)
    (r : Reuse m x) :
    (UsesContact m ∧ ∃ kit, Reading m x A kit) ↔ m.Regular ∧ Matches f twist := by
  obtain ⟨w,h⟩ := exists_swap r (by decide : (0 : Key) ≠ 1)
  rw [gate r h]
  exact bulk_iff f hf g hg o a l ha r h

#print axioms trigger
#print axioms respond_ok
#print axioms complement
#print axioms gate
#print axioms physical
#print axioms to_bulk
end TwistStudy.Memory.React.Formation
