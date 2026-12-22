import Memory
set_option autoImplicit false
noncomputable section
namespace IncWords
open Twisted Otherness.Return PxKernel Residual
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- Position multiplicities are part of the supplied expression. -/
def liftSum (w : List V) := (w.map D.sec).sum
def row (x : V) (w : List V) := (w.map (D.B x)).sum
def pairs : List V → F
  | [] => 0
  | x :: w => row D x w + pairs w
def bit (w : List V) := (w.length : F) + pairs D w
def test (w : List V) (y : V) := row D y w

theorem rowEval (x : V) (w : List V) :
    row D x w = D.Ω (D.sec x) (liftSum D w) := by
  induction w with
  | nil => simp [row,liftSum]
  | cons y w ih =>
    change D.B x y + row D x w = D.Ω (D.sec x) (D.sec y + liftSum D w)
    rw [map_add,D.sec_pair,ih]

theorem bitEval (w : List V) : bit D w = D.Q (liftSum D w) := by
  induction w with
  | nil => simp [bit,pairs,liftSum,D.qzero]
  | cons x w ih =>
    change bit D (x::w) = D.Q (D.sec x + liftSum D w)
    rw [D.polar,D.qsec,← ih,← rowEval]
    simp only [bit,pairs,List.length_cons,Nat.cast_add,Nat.cast_one]
    ac_rfl

theorem inside (w : List V) : liftSum D w ∈ perp D := by
  induction w with
  | nil => exact (perp D).zero_mem
  | cons x w ih => exact (perp D).add_mem (D.sec_r x) ih

theorem recognition (w : List V) :
    Population D (liftSum D w) ↔ bit D w = 1 ∧ ∃ y, test D w y = 1 := by
  rw [bitEval,axisRead D _ (inside D w)]
  simp only [test,rowEval]
  constructor
  · rintro ⟨x,n,e⟩
    obtain ⟨y,h⟩ := D.partner x n
    exact ⟨⟨x,e⟩,y,by rw [e,D.sec_pair,symm D.alt y x,h]⟩
  rintro ⟨⟨x,e⟩,y,h⟩
  refine ⟨x,?_,e⟩
  intro z
  rw [e,z,D.sec_zero,D.sec_r] at h
  exact zero_ne_one h

def Valid (V : Type) [Zero V] := {w : List V // ∀ x ∈ w, x ≠ 0}

theorem decoder :
    Rec (fun w : Valid V => (test D w.val,bit D w.val))
      (fun w => Population D (liftSum D w.val)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro a b e
  obtain ⟨p,q⟩ := Prod.mk.inj e
  exact propext (by rw [recognition,recognition,p,q])

theorem silent (x y : V) (h : D.B x y = 0) :
    liftSum D [x,y,x+y] = D.r := by
  simp only [liftSum,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,D.sec_add,h,one_smul]
  rw [← add_assoc,← add_assoc,double,zero_add]

theorem collision (x y : V) (nx : x ≠ 0) (ny : y ≠ 0) (nz : x+y ≠ 0) (h : D.B x y = 0) :
    ¬ Rec (fun w : Valid V => test D w.val) (fun w => Population D (liftSum D w.val)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro g
  let a : Valid V := ⟨[x],by simp [nx]⟩
  let b : Valid V := ⟨[x,x,y,x+y],by simp [nx,ny,nz]⟩
  have u : liftSum D a.val = D.sec x := by simp [a,liftSum]
  have v : liftSum D b.val = D.sec x + D.r := by
    change D.sec x + liftSum D [x,y,x+y] = _
    rw [silent D x y h]
  have e : test D a.val = test D b.val := by
    funext t
    simp only [test,rowEval,u,v,map_add,D.sec_r,add_zero]
  have z := g a b e
  rw [u,v] at z
  have p : Population D (D.sec x) := ⟨x,nx,rfl⟩
  obtain ⟨t,_,et⟩ := Eq.mp z p
  have q := D.qsec t
  rw [← et,D.polar,D.qsec,D.qr,D.sec_r,add_zero,double] at q
  exact zero_ne_one q

end IncWords
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms IncWords.rowEval
#print axioms IncWords.bitEval
#print axioms IncWords.inside
#print axioms IncWords.recognition
#print axioms IncWords.decoder
#print axioms IncWords.silent
#print axioms IncWords.collision
