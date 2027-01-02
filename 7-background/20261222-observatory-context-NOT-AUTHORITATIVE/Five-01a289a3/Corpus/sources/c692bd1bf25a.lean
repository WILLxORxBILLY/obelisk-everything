import CoupledBit

/-! Rigidity of the repair. The single extra bit may start either way
and its transition may read both fields, erase or overwrite. -/
namespace TwistStudy.Memory.Auxiliary
open Joint Return
variable {m : Machine} {t : Bool} {s : Send} {c : Kit} {x : X}

theorem opposite (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x y : X) :
    ∃ u v, Joint.actual m x u = y ∧ Joint.actual m x v = y ∧
      away t s v = flip t (away t s u) := by
  obtain ⟨g,h⟩ := m.onto ok x y
  obtain ⟨l,r,zero,two⟩ := loop_exists p a bad
  refine ⟨spell g,loopWord l r ++ spell g,?_,?_,?_⟩
  · rw [Joint.run m ok,reach,h]
  · rw [Joint.run m ok,(Joint.append t s _ _).1,zero,(unitG _).1,reach,h]
  · rw [(Joint.append _ _ _ _).2,two]; rfl

-- Even an offline one-bit code is unique up to swapping its two
-- names separately at each return. This includes every online repair.
theorem rigidity (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (b : Path → Bool) :
    Resolved m x c b ↔
      ∃ k : X → Bool, ∀ u, b u = (sign (away t s u) ^^ k (Joint.actual m x u)) := by
  constructor
  · intro res
    have localCode (y : X) : ∃ k : Bool, ∀ w, Joint.actual m x w = y →
        b w = (sign (away t s w) ^^ k) := by
      obtain ⟨u,v,e,f,h⟩ := opposite p a bad ok x y
      have ne : b u ≠ b v := fun eq =>
        (unitE t _).2.2.1 (h.symm.trans ((p _ _).mp (res _ _ (f.trans e.symm) eq.symm)))
      refine ⟨b u ^^ sign (away t s u),fun w hw => ?_⟩
      by_cases sameB : b w = b u
      · rw [sameB,(p _ _).mp (res _ _ (hw.trans e.symm) sameB)]
        exact (by decide : ∀ i j : Bool, i = (j ^^ (i ^^ j))) _ _
      · have q := (by decide : ∀ i j k : Bool, i ≠ j → k ≠ i → k = j) _ _ _ ne sameB
        rw [q,(p _ _).mp (res _ _ (hw.trans f.symm) q),h]
        exact (by decide +kernel : ∀ t z (i j : Bool), i ≠ j →
          j = (sign (flip t z) ^^ (i ^^ sign z))) _ _ _ _ ne
    exact ⟨fun y => Classical.choose (localCode y),fun w =>
      Classical.choose_spec (localCode _) w rfl⟩
  · rintro ⟨k,h⟩ u v e sameB
    rw [h,h,e] at sameB
    apply (p _ _).mpr
    apply unique
    · rw [visible_word,visible_word t s v,(same m ok x u v).mp e]
    · exact (by decide : ∀ i j k : Bool, (i ^^ k) = (j ^^ k) → i = j) _ _ _ sameB

def encBool (b : Bool) : R := if b then 1 else 0
theorem enc_inj : ∀ i j, encBool i = encBool j → i = j := by decide

theorem must_read (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (d : Update) (b : Bool) (res : Resolved m x c (feed m x d b)) :
    (∀ y r, ∃ w, Joint.actual m x w = y ∧ feed m x d b w = r) ∧
    (∀ i y r, d i y r = (r ^^ d i y false)) ∧
    ∃ i y z, d i y false ≠ d i z false := by
  have pair (y : X) : ∃ u v, Joint.actual m x u = y ∧ Joint.actual m x v = y ∧
      feed m x d b u ≠ feed m x d b v ∧
      ∀ i, d i y (feed m x d b u) ≠ d i y (feed m x d b v) := by
    obtain ⟨u,v,e,f,h⟩ := opposite p a bad ok x y
    have ne : away t s u ≠ away t s v := fun eq => (unitE t _).2.2.1 (h.symm.trans eq.symm)
    refine ⟨u,v,e,f,fun r => ne ((p _ _).mp (res _ _ (e.trans f.symm) r)),fun i r => ?_⟩
    have q := (p _ _).mp (res (i::u) (i::v) (by rw [Joint.actual,Joint.actual,e,f])
      (by rw [feed,feed,e,f]; exact r))
    exact ne ((by decide +kernel : ∀ t h j k, prod t h j = prod t h k → j = k) t (s i) _ _ q)
  have form (i y r) : d i y r = (r ^^ d i y false) := by
    obtain ⟨u,v,_,_,ne,h⟩ := pair y
    have aux (f : Bool → Bool) (j k : Bool) (diff : j ≠ k) (e : f j ≠ f k) :
        f r = (r ^^ f false) := by
      have z : f false ≠ f true := by
        cases j <;> cases k <;> exact (by first | contradiction | exact e | exact Ne.symm e)
      cases r
      · simp
      · exact (by decide : ∀ j k : Bool, j ≠ k → k = (true ^^ j)) _ _ z
    exact aux _ _ _ ne (h i)
  refine ⟨?_,form,?_⟩
  · intro y r
    obtain ⟨u,v,e,f,ne,_⟩ := pair y
    rcases (by decide : ∀ i j k : Bool, i ≠ j → i = k ∨ j = k) _ _ r ne with l|l
    · exact ⟨u,e,l⟩
    · exact ⟨v,f,l⟩
  · apply Classical.byContradiction
    intro no
    have const (i y z) : d i y false = d i z false :=
      Classical.byContradiction fun r => no ⟨i,y,z,r⟩
    obtain ⟨u,v,h,n,j⟩ := collision p a bad ok x
    let rule : Rule Bool := fun i r => r ^^ d i x false
    have sim (w) : feed m x d b w = scan rule w b := by
      induction w with
      | nil => rfl
      | cons i w ih =>
        rw [feed,form,const i _ x,ih]; rfl
    exact n (res _ _ h (by rw [sim,sim]; exact j Bool encBool enc_inj rule b))

#print axioms opposite
#print axioms rigidity
#print axioms must_read
end TwistStudy.Memory.Auxiliary
