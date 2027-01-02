import ThreeSlots

/-! If no word returns the first triangle to the preparation, each
nonempty continuation of it misses the preparation. A two-cycle below
it would force a right-fixed fourth value, and hence a fifth slot. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def Lost (f : Rules) (x : X) := ∀ w, play w (T (start f x)) ≠ start f x

theorem no_pair (r : Tests f x) (lost : Lost f x) (w : Path)
    (p : Base (play w (T o))) (s : play w (T (T o)) = T (play w (T o)))
    (q : T (T (play w (T o))) = play w (T o)) : False := by
  let y := play w (T o)
  let z := U y
  have ty : Base (T y) := (stays r p).1
  have uz : Base z := (stays r p).2.1
  have full {a : Reach f x} (e : Base a) :=
    exhaust (a := o) rfl p ty uz e (lost w).symm (lost (0::1::2::w)).symm
      (lost (1::0::2::w)).symm (r.tri y).1.symm (r.tri y).2.1.symm (r.tri y).2.2
  have eq : U (T y) = z := by
    rcases full (stays r ty).2.1 with h|h|h|h
    · exact False.elim (lost (1::0::2::0::1::2::w) h)
    · exact False.elim ((r.tri (T y)).2.2 (q.trans h.symm))
    · exact False.elim ((r.tri (T y)).2.1 h)
    · exact h
  have add (a b : Path) (y : Reach f x) : play (a ++ b) y = play a (play b y) := by
    apply Subtype.ext; rw [play_val,play_val,play_val,join]
  let l := w ++ [0,1,2]
  have first : play l o = y := add w [0,1,2] o
  have second : play l (T o) = T y := (add w [0,1,2] (T o)).trans s
  have fixed : play (1::0::2::l) (T o) = z := (congrArg U second).trans eq
  have diff (a : Path) (e : play a (T o) ≠ play a o) : T z ≠ play a o := by
    intro h
    have h' : play (0::1::2::1::0::2::l) o = play a o := (congrArg T (congrArg U first)).trans h
    exact e ((slide r _ _ h' (T o)).symm.trans ((congrArg T fixed).trans h))
  have k : play l (T o) ≠ play l o := fun h =>
    (r.tri y).1 (second.symm.trans (h.trans first))
  have j : play (0::1::2::l) (T o) ≠ play (0::1::2::l) o := fun h =>
    (r.tri (T y)).1 ((congrArg T second).symm.trans (h.trans (congrArg T first)))
  rcases full (stays r uz).1 with h|h|h|h
  · exact lost (0::1::2::1::0::2::w) h
  · exact diff l k (h.trans first.symm)
  · exact diff _ j (h.trans (congrArg T first).symm)
  · exact (r.tri z).1 h

theorem returns (r : Tests f x) : ∃ w, play w (T o) = o := by
  apply Classical.byContradiction
  intro no
  have lost : Lost f x := fun w h => no ⟨w,h⟩
  have a := (stays r (y := o) rfl).1
  have b := (stays r a).1
  have c := (stays r b).1
  have full {y : Reach f x} (p : Base y) :=
    exhaust (a := o) rfl a b c p (lost []).symm (lost [0,1,2]).symm
      (lost [0,1,2,0,1,2]).symm (r.tri (T o)).1.symm
      (fun h => no_pair r lost [] a rfl h.symm) (r.tri (T (T o))).1.symm
  apply no_three r
  · rcases full (stays r c).1 with h|h|h|h
    · exact False.elim (lost [0,1,2,0,1,2,0,1,2] h)
    · exact h
    · exact False.elim (no_pair r lost [0,1,2] b rfl h)
    · exact False.elim ((r.tri (T (T (T o)))).1 h)
  · exact fun _ p n => (full p).resolve_left n

#print axioms no_pair
#print axioms returns
end TwistStudy.Memory.React.Formation.Raw
