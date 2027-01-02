import FormationResult

/-! For later writes alone, a single image test suffices on any finite
orbit. A reversible example separates this from two-sided use even
under the full repeat, triangle and order tests. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def FutureOnly (f : Rules) (x : X) := ∀ u v l, run f x u ≠ run f x v →
    run f x (l ++ u) ≠ run f x (l ++ v)

theorem triangle_image : FutureOnly f x ↔ ∀ y : Reach f x, ∃ z, T z = y := by
  have test (w : Path) (y z : Reach f x) (e : play w y = play w z) (p : FutureOnly f x) :
      y = z := by
    have eq := congrArg Subtype.val e
    rw [play_val,play_val] at eq
    obtain ⟨a,l⟩ := y.property
    obtain ⟨b,k⟩ := z.property
    apply Subtype.ext
    rw [← l,← k]
    exact Classical.byContradiction fun n => p _ _ w n (by rw [join,join,l,k,eq])
  constructor
  · intro p
    exact surj (a := T) (fun y z e => test [0,1,2] y z e p)
  intro full
  have pre {g : Reach f x → Reach f x} (q : ∀ y, ∃ z, g z = y) : OneOne g := by
    let a y := Classical.choose (q y)
    have left (y) : g (a y) = y := Classical.choose_spec (q y)
    have h : OneOne a := fun y z e => (left y).symm.trans ((congrArg g e).trans (left z))
    intro y z e
    obtain ⟨u,rfl⟩ := surj h y
    obtain ⟨v,rfl⟩ := surj h z
    rw [left,left] at e
    exact congrArg a e
  have a : OneOne (put (f := f) (x := x) 0) := by
    apply pre; intro y; obtain ⟨z,h⟩ := full y; exact ⟨put 1 (put 2 z),h⟩
  have b : OneOne (put (f := f) (x := x) 1) := by
    apply pre; intro y; obtain ⟨z,h⟩ := full (put 0 y); exact ⟨put 2 z,a _ _ h⟩
  have c : OneOne (put (f := f) (x := x) 2) :=
    fun y z e => pre (g := T) full _ _ (congrArg (fun t => put 0 (put 1 t)) e)
  have all (w : Path) : OneOne (play (f := f) (x := x) w) := by
    induction w with
    | nil => exact fun _ _ e => e
    | cons i w ih =>
      have k : OneOne (put (f := f) (x := x) i) := by
        rcases (by decide : ∀ i : Key, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl
        · exact a
        · exact b
        · exact c
      exact fun y z e => ih _ _ (k _ _ e)
  intro u v l n e
  rw [join,join] at e
  exact n (congrArg Subtype.val (all l ⟨_,u,rfl⟩ ⟨_,v,rfl⟩
    (Subtype.ext (by rw [play_val,play_val]; exact e))))

def reversible (i : Key) (y : X) : X :=
  let rows : List (List Nat) := [
    [6,5,7,4,2,0,3,1,12,13,14,15,10,8,11,9],
    [9,8,10,11,14,13,15,12,0,1,3,2,5,7,6,4],
    [15,14,12,13,9,10,11,8,4,7,6,5,3,2,0,1]]
  slot ((rows[i.val]!).getD (num y) 0)

attribute [local instance] allX
theorem strict :
    (∀ i y, (reversible i y).1 = xor y.1 (key i) ∧ reversible i (reversible i y) ≠ y) ∧
    (∀ i j k, perm i j k → ∀ y, reversible i (reversible j (reversible k y)) ≠ y ∧
      reversible i (reversible j y) ≠ reversible j (reversible i y)) ∧
    FutureOnly reversible (0,0) ∧ ¬Right reversible (0,0) ∧ ¬Compose reversible (0,0) := by
  have no : ¬Compose reversible (0,0) := by
    intro h
    have bad := (fibres _ _).mp h ([2],[1,1,0]) ([1,0],[1,1,0]) rfl
    exact (by decide : (2,1) ≠ ((2,2) : X)) bad
  refine ⟨by decide +kernel,by unfold perm; decide +kernel,?_,mt sufficient no,no⟩
  have k : ∀ i y z, reversible i y = reversible i z → y = z := by decide +kernel
  intro u v l n
  induction l with
  | nil => exact n
  | cons i l ih => exact fun e => ih (k i _ _ e)

#print axioms triangle_image
#print axioms strict
end TwistStudy.Memory.React.Formation.Raw
