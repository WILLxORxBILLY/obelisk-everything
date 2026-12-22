import RawCollapse

/-! A local test using only generator pairs. Three maps on reachable
states act like the original commands at the preparation and commute
across the two positions. Their existence is characterized, not inferred
from the bare local comparisons. No laws within a row are stipulated. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def Interchange (f : Rules) (x : X) := ∃ h : Key → Reach f x → Reach f x,
  (∀ i, h i (start f x) = put i (start f x)) ∧
  ∀ i j y, h i (put j y) = put j (h i y)

theorem local_iff : Interchange f x ↔ Compose f x := by
  constructor
  · rintro ⟨h,a,b⟩
    have one (i : Key) (w : Path) : h i (play w o) = play (w ++ [i]) o := by
      induction w with
      | nil => exact a i
      | cons j w ih => exact (b i j _).trans (congrArg (put j) ih)
    have extend (v : Path) : ∀ w u, play w o = play u o → play (w ++ v) o = play (u ++ v) o := by
      induction v with
      | nil => simp
      | cons i v ih =>
        intro w u e
        have k := ih (w ++ [i]) (u ++ [i]) (by rw [← one,← one,e])
        simpa using k
    apply (fibres _ _).mpr
    rintro ⟨w,v⟩ ⟨u,t⟩ eq
    obtain ⟨l,k⟩ := Prod.mk.inj eq
    have e := congrArg Subtype.val (extend v w u (Subtype.ext (by rw [play_val,play_val]; exact l)))
    rw [play_val,play_val] at e
    exact e.trans ((join _ _ _ _).trans
      ((congrArg (fun z => run f z u) k).trans (join _ _ _ _).symm))
  · intro c
    let h (i : Key) (y : Reach f x) := play (Classical.choose y.property ++ [i]) o
    have k (i : Key) (w : Path) : h i (play w o) = play (w ++ [i]) o := by
      have a := Classical.choose_spec (play w o).property
      have code := a.trans (play_val w o)
      apply Subtype.ext
      unfold h
      rw [play_val,play_val (w ++ [i]) o]
      exact (fibres _ _).mp c (Classical.choose (play w o).property,[i]) (w,[i])
        (congrArg (fun z => (z,run f x [i])) code)
    refine ⟨h,fun i => k i [],fun i j y => ?_⟩
    obtain ⟨w,e⟩ := y.property
    have eq : play w o = y := Subtype.ext ((play_val _ _).trans e)
    rw [← eq,k]
    exact k i (j::w)

theorem forced (r : Tests f x) {h : Key → Reach f x → Reach f x}
    (a : ∀ i, h i o = put i o) (b : ∀ i j y, h i (put j y) = put j (h i y))
    (i : Key) : OneOne (h i) := by
  have one (w : Path) : h i (play w o) = play (w ++ [i]) o := by
    induction w with
    | nil => exact a i
    | cons j w ih => exact (b i j _).trans (congrArg (put j) ih)
  intro y z e
  obtain ⟨u,l⟩ := y.property
  obtain ⟨v,k⟩ := z.property
  have left : play u o = y := Subtype.ext ((play_val _ _).trans l)
  have right : play v o = z := Subtype.ext ((play_val _ _).trans k)
  rw [← left,← right,one,one] at e
  have p := congrArg Subtype.val e
  rw [play_val,play_val,join,join] at p
  exact Subtype.ext (l.symm.trans ((uniform_eq r u v _ _ p).trans k))

#print axioms local_iff
#print axioms forced
end TwistStudy.Memory.React.Formation.Raw
