import Exact

/-! Shortest cyclic tests. All comparisons are between trees on the two seeds. -/
namespace BareReturn
open TwoIsForced TwoIsForced.Reading
set_option autoImplicit false
variable (R : Reading)

def Short :=
  let z := R.op R.X R.Y
  let w := R.op R.Y R.X
  let a := R.op z R.Y
  let b := R.op R.X z
  R.op R.Y w = a ∧ R.op w R.X = b ∧ R.op z a = b ∧ R.op w b = a

variable {R}
theorem four_by_double (h : Round R) {s t : R.S} (o : R.m s ≠ R.m t)
    (d : R.op (R.op s t) t = R.op t (R.op t s)) : Four R s t := by
  have undo {a b : R.S} (k : R.m a ≠ R.m b) : R.op (R.op b a) b = a := by
    have e := h _ _ (Ne.symm (changes k.symm))
    rw [h _ _ k.symm] at e
    exact e
  unfold Four
  have p : R.m (R.op t s) ≠ R.m t := by
    rw [R.m_op _ _ o.symm]; exact (third_ne o.symm).1
  rw [d,undo p,undo o]

theorem short_table (q : Table R) : Short R :=
  ⟨q .y .z (by decide) false true,q .z .x (by decide) true false,
   q .z .x (by decide) false true,q .z .y (by decide) true true⟩

theorem sufficient (h : Round R) (q : Short R) : Probes R := by
  let x := R.X
  let y := R.Y
  let z := R.op x y
  let w := R.op y x
  have e : R.m x ≠ R.m y := by unfold x y; rw [R.mX,R.mY]; decide
  have yz : R.m y ≠ R.m z := Ne.symm (changes e)
  have xw : R.m x ≠ R.m w := Ne.symm (changes e.symm)
  obtain ⟨p,r,s,t⟩ := q
  refine ⟨four_by_double h e p.symm,four_by_double h e.symm r,
    four_by_double h yz ?_,four_by_double h xw ?_⟩
  · have u : R.op y z = x := h x y e
    rw [u]
    exact s.symm
  · have u : R.op x w = y := h y x e.symm
    rw [u]
    exact p.trans ((congrArg (R.op w) r).trans t).symm

theorem short_iff (h : Round R) : Short R ↔ Table R :=
  ⟨fun q => close h (sufficient h q),short_table⟩

theorem short_criterion (g : Generated R) (h : Round R) : R.Carries ↔ Short R :=
  (table_iff g (fun a b c o p => (recover h a b c o p).1)).trans (short_iff h).symm

#print axioms four_by_double
#print axioms short_table
#print axioms sufficient
#print axioms short_iff
#print axioms short_criterion
end BareReturn
