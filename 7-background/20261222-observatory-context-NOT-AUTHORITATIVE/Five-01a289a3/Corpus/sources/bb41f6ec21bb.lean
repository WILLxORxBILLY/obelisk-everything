import SharedOrder

/-! Count by recoverable equivalences, not by names or phase
conventions. Two distinct order-sensitive quotients jointly resolve
the entire sixteen-state record. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary
variable {m : Machine} {x : X} {t : Bool} {s z : Send} {c e : Kit}
set_option maxHeartbeats 12000000
set_option synthInstance.maxSize 4096

-- The witnesses are ordered. The first reading identifies two
-- words that the second distinguishes.
def Separate (c e : Kit) := ∃ u v, Equivalent c u v ∧ ¬ Equivalent e u v

theorem resolve (reuse : Reuse m x) (p : Models c t s) (q : Models e t z)
    (a : Sensitive c) (h : Sufficient m x c) (k : Sufficient m x e)
    (d : Separate c e) (u v : Path) (l : Equivalent c u v) (r : Equivalent e u v) :
    Joint.actual m x u = Joint.actual m x v := by
  classical
  obtain ⟨w,b,i,n⟩ := d
  have sur (j : E) : ∃ y, away t s y = j := by
    obtain ⟨_,y,_,g⟩ := (system ((sensitive p).mp a)).right j
    exact ⟨y,g⟩
  have diff (j : E) : ∃ y y', away t s y = j ∧ away t s y' = j ∧ away t z y ≠ away t z y' := by
    obtain ⟨g,o⟩ := sur (prod t (inv t (away t s w)) j)
    refine ⟨w++g,b++g,?_,?_,?_⟩
    · rw [(Joint.append _ _ _ _).2,o]
      exact (by decide +kernel : ∀ t f j, prod t f (prod t (inv t f) j) = j) _ _ _
    · rw [(Joint.append _ _ _ _).2,o,← (p _ _).mp i]
      exact (by decide +kernel : ∀ t f j, prod t f (prod t (inv t f) j) = j) _ _ _
    · rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
      exact fun y => n ((q _ _).mpr ((by decide +kernel :
        ∀ t f g j, prod t f j = prod t g j → f = g) _ _ _ _ y))
  let ref (j : E) := away t z (Classical.choose (sur j))
  let tag (w : Path) : G :=
    ⟨(away t s w).val + (if away t z w = ref (away t s w) then 0 else 8),by split <;> omega⟩
  have full (j : G) : ∃ w, tag w = j := by
    let y : E := ⟨j.val%8,by omega⟩
    by_cases low : j.val < 8
    · refine ⟨Classical.choose (sur y),?_⟩
      apply Fin.ext
      simp only [tag,Classical.choose_spec (sur y),ref,ite_true,y]; omega
    · obtain ⟨l,r,f,g,ne⟩ := diff y
      have high (w : Path) (h : away t s w = y) (e : away t z w ≠ ref y) : tag w = j := by
        apply Fin.ext
        simp only [tag,h,ite_eq_right e,y]; omega
      by_cases v : away t z l = ref y
      · exact ⟨r,high r g (fun o => ne (v.trans o.symm))⟩
      · exact ⟨l,high l f v⟩
  have read : Reads (Joint.actual m x) tag := by
    rw [fibres]
    intro u v eq
    apply Fin.ext
    simp only [tag,(p _ _).mp (h _ _ eq),(q _ _).mp (k _ _ eq)]
  obtain ⟨dec,correct⟩ := read
  have reach : ∀ y, ∃ w, Joint.actual m x w = y := by
    rcases some_pass reuse with g|g|g
    · exact orbit_full (by unfold perm; decide) g
    · exact orbit_full (by unfold perm; decide) g
    · exact orbit_full (by unfold perm; decide) g
  let decode (j : G) := dec ⟨state j,reach _⟩
  have eq (w) : decode (name (Joint.actual m x w)) = tag w := by
    have pack : ∀ y, state (name y) = y := by rintro ⟨a,b⟩; revert a b; decide
    exact (congrArg dec (Subtype.ext (pack _))).trans (correct w)
  have on : ∀ y : X, ∃ j, state (decode j) = y := by
    intro y
    obtain ⟨w,f⟩ := full (name y)
    refine ⟨name (Joint.actual m x w),?_⟩
    rw [eq,f]
    exact (by intro z; rcases z with ⟨a,b⟩; revert a b; decide : ∀ z, state (name z) = z) y
  have sameTag : tag u = tag v := by
    apply Fin.ext; simp only [tag,(p _ _).mp l,(q _ _).mp r]
  have out := Machine.faithful16 _ on (name (Joint.actual m x u)) (name (Joint.actual m x v))
    (by rw [eq,eq,sameTag])
  have pack : ∀ y, state (name y) = y := by rintro ⟨a,b⟩; revert a b; decide
  simpa only [pack] using congrArg state out
#print axioms resolve
end TwistStudy.Memory.Privilege
