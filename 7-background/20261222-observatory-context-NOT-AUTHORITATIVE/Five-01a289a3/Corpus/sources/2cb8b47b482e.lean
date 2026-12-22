import FifthBit

/-! No amplitude assumption. Compare the two copies of a block w in ww.
They start at y and at the return of w from y. A successful repair of
a failed joint law must act differently on those two inputs for at
least one of six blocks, at every y. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Joint Return
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X} {b : Bool}

theorem at_append (m : Machine) (x : X) (u v : Path) :
    Joint.actual m x (u++v) = Joint.actual m (Joint.actual m x v) u := by
  induction u with
  | nil => rfl
  | cons i w ih => simp only [List.cons_append,Joint.actual,ih]

theorem feed_append (m : Machine) (d : Update) (b : Bool) (x : X) (u v : Path) :
    feed m x d b (u++v) = feed m (Joint.actual m x v) d (feed m x d b v) u := by
  induction u with
  | nil => rfl
  | cons i w ih => simp only [List.cons_append,feed,at_append,ih]

def Toggles (d : Update) := ∀ i y r, d i y r = (r ^^ d i y false)
def toggleAt (m : Machine) (d : Update) (w : Path) (y : X) := feed m y d false w

theorem toggle_word (m : Machine) (form : Toggles d) (w : Path) (y : X) (r : Bool) :
    feed m y d r w = (r ^^ toggleAt m d w y) := by
  unfold toggleAt
  induction w with
  | nil => simp [feed]
  | cons i w ih =>
    rw [feed,feed,form i _ (feed _ _ _ r _),form i _ (feed _ _ _ false _),ih,Bool.xor_assoc]

def splitAt (m : Machine) (d : Update) (y : X) (w : Path) :=
  toggleAt m d w y ^^ toggleAt m d w (Joint.actual m y w)

theorem repeat_bit (m : Machine) (form : Toggles d) (y : X) (w : Path) (r : Bool) :
    feed m y d r (twice w) = (r ^^ splitAt m d y w) := by
  rw [twice,feed_append,toggle_word m form,toggle_word m form w y,Bool.xor_assoc]; rfl

-- If none of the six squares is a rotation square, some noncentral
-- element commutes with every letter, contradicting generation.
theorem no_rotation : ∀ t x y z,
    sample.all (fun w => sq t (away t (triple x y z) w) != 2) →
    ∃ h : E, (∃ k, prod t h k ≠ prod t k h) ∧
      ∀ i, prod t h (triple x y z i) = prod t (triple x y z i) h := by decide +kernel

theorem rotation (t : Bool) (s : Send) (a : Active t s) :
    ∃ w ∈ sample, sq t (away t s w) = 2 := by
  apply Classical.byContradiction; intro no
  have h : sample.all (fun w => sq t (away t s w) != 2) := by
    apply List.all_eq_true.mpr
    exact fun w e => bne_iff_ne.mpr fun r => no ⟨w,e,r⟩
  rw [tab s] at h
  obtain ⟨r,⟨k,n⟩,e⟩ := no_rotation _ _ _ _ h
  rw [← tab s] at e
  obtain ⟨_,w,hw,rfl⟩ := (system a).right k
  apply n
  clear n hw
  induction w with
  | nil => rw [away,(unitE t r).2.1,(unitE t r).1]
  | cons i w ih => rw [away,← assoc,e,assoc,ih,← assoc]

theorem six_mixed (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c) :
    ∃ u ∈ sample, ∃ v ∈ sample, sq t (away t s u) ≠ sq t (away t s v) := by
  obtain ⟨w,h,e⟩ := rotation t s ((sensitive p).mp a)
  apply Classical.byContradiction; intro no
  have all : sample.all (fun v => sq t (away t s v) == 2) := by
    apply List.all_eq_true.mpr
    intro v hv
    exact beq_iff_eq.mpr (Classical.byContradiction fun d =>
      no ⟨v,hv,w,h,fun r => d (r.trans e)⟩)
  apply bad; apply (seven_iff p).mp
  rw [observed p]
  rw [tab s] at all ⊢
  exact square_screen _ _ _ _ all

theorem six_split (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ u ∈ sample, ∃ v ∈ sample, splitAt m d y u ≠ splitAt m d y v := by
  obtain ⟨_,form,_⟩ := must_read p a bad ok d b res
  obtain ⟨u,hu,v,hv,ne⟩ := six_mixed p a bad
  obtain ⟨g,h⟩ := m.onto ok x y
  let l := spell g
  have hy : Joint.actual m x l = y := by rw [Joint.run m ok,show home l = g from reach _,h]
  have ret : Joint.actual m x (twice u ++ l) = Joint.actual m x (twice v ++ l) := by
    apply (same m ok x _ _).mpr
    simp only [twice,(Joint.append t s _ _).1,sample_return u hu,sample_return v hv]
  refine ⟨u,hu,v,hv,fun eq => ?_⟩
  have z := (p _ _).mp (res _ _ ret (by
    rw [feed_append,feed_append,hy,repeat_bit m form,repeat_bit m form,eq]))
  simp only [twice,(Joint.append t s _ _).2] at z
  exact ne ((by decide +kernel : ∀ t j k l, prod t j l = prod t k l → j = k) _ _ _ _ z)

theorem hit (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ w ∈ sample, splitAt m d y w = true := by
  obtain ⟨u,h,v,k,ne⟩ := six_split p a bad ok res y
  rcases (by decide : ∀ i j : Bool, i ≠ j → i = true ∨ j = true) _ _ ne with e|e
  · exact ⟨u,h,e⟩
  · exact ⟨v,k,e⟩

#print axioms toggle_word
#print axioms repeat_bit
#print axioms rotation
#print axioms six_mixed
#print axioms six_split
#print axioms hit
end TwistStudy.Memory.Auxiliary
