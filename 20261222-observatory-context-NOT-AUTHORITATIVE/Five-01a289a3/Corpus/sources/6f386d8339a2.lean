import RawWrites

/-! A collapse to three cyclic values is impossible even on the reachable
set. It would make each square a generator of the same central cycle. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

theorem impossible (r : Tests f x) (cycle : T (T (T (T o))) = T o)
    (rev : U o = T (T o))
    (sq : ∀ i, put i (put i o) = T o ∨ put i (put i o) = T (T o)) : False := by
  have rev' (y : Reach f x) : U y = T (T y) := slide r [1,0,2] [0,1,2,0,1,2] rev y
  have cyc (y : Reach f x) : T (T (T (T y))) = T y :=
    slide r [0,1,2,0,1,2,0,1,2,0,1,2] [0,1,2] cycle y
  have comm (i : Key) (y : Reach f x) : T (put i y) = put i (T y) := by
    rcases sq i with h|h
    · have a (z : Reach f x) : T z = put i (put i z) := slide r [0,1,2] [i,i] h.symm z
      rw [a,a y]
    · have a (z : Reach f x) : T (T z) = put i (put i z) :=
        slide r [0,1,2,0,1,2] [i,i] h.symm z
      have b (z : Reach f x) : T z = put i (put i (put i (put i z))) :=
        (cyc z).symm.trans (by rw [a,a z])
      rw [b,b y]
  have co (i : Key) (y : Reach f x) : U (put i y) = put i (U y) := by
    rw [rev',rev',comm i y,comm i (T y)]
  have cross (y : Reach f x) : put 2 (put 2 (put 0 y)) = put 0 (put 2 (put 2 y)) := by
    rcases sq 2 with h|h
    · have a (z : Reach f x) : put 2 (put 2 z) = T z := slide r [2,2] [0,1,2] h z
      rw [a,a y,comm]
    · have a (z : Reach f x) : put 2 (put 2 z) = T (T z) :=
        slide r [2,2] [0,1,2,0,1,2] h z
      rw [a,a y,comm 0 y,comm 0 (T y)]
  have aa (y : Reach f x) : T (T y) = put 0 (put 1 (T (put 2 y))) := by
    exact congrArg (fun z => put 0 (put 1 z)) (comm 2 y).symm
  have bb (y : Reach f x) : U (U y) = put 1 (put 0 (U (put 2 y))) := by
    exact congrArg (fun z => put 1 (put 0 z)) (co 2 y).symm
  have same (y : Reach f x) : T (T (put 0 y)) = put 0 (U (U y)) := by
    rw [aa,bb]
    exact congrArg (fun z => put 0 (put 1 (put 0 (put 1 z)))) (cross y)
  have eq (y : Reach f x) : T (T (put 0 y)) = T (put 0 y) := by
    rw [same,rev',rev',cyc,comm]
  exact (r.tri (T (put 0 o))).1 (eq o)

theorem no_three (r : Tests f x) (cycle : T (T (T (T o))) = T o)
    (small : ∀ y : Reach f x, Base y → y ≠ o → y = T o ∨ y = T (T o) ∨ y = T (T (T o))) :
    False := by
  have no (w : Path) (h : play w o = T (T (T o))) (n : ∀ y : Reach f x, play w y ≠ y) :
      False :=
    n (T o) ((slide r w [0,1,2,0,1,2,0,1,2] h (T o)).trans cycle)
  obtain ⟨_,u,s⟩ := stays r (y := o) rfl
  apply impossible r cycle
  · rcases small (U o) u (r.tri o).2.1 with h|h|h
    · exact False.elim ((r.tri o).2.2 h.symm)
    · exact h
    · exact False.elim (no [1,0,2] h (fun y => (r.tri y).2.1))
  · intro i
    rcases small _ (s i) (r.rep i o) with h|h|h
    · exact .inl h
    · exact .inr h
    · exact False.elim (no [i,i] h (r.rep i))

#print axioms impossible
#print axioms no_three
end TwistStudy.Memory.React.Formation.Raw
