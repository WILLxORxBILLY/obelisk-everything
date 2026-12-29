import Consequences
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Oriented
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile

-- Rightmost function acts first, as in F19.
def rot (a b x : P n) := T a (T b x)
local notation "R" => rot D
def slots (u v a b : P n) := Row D u a ∧ Row D v b

theorem undo {n : Nat} (x y : P n) : (x +ₒ y) +ₒ y = x := by
  rw [Activity.comm _ y,Activity.comm x y,Activity.cancel]

include sym
theorem congrTurn {x y} (h : Row D a b) (e : Row D x y) : Row D (T a x) (T b y) := by
  intro r
  simp only [turnProfile,side D sym h x,e b]
  split
  · rw [Routing.addR,Routing.addR,e,h]
  · exact e r

theorem congrPair (h : slots D u v a b) : Same D (R u v) (R a b) :=
  fun _ => congrTurn D sym h.1 (congrTurn D sym h.2 (fun _ => rfl))

include diag
theorem cross (a b x : P n) : T a (T b x) = T (T a b) (T a x) := by
  have lin : T a (x +ₒ b) = T a x +ₒ T a b := by
    funext i
    cases h : B a x <;> cases q : B a b <;>
      simp [turnProfile,Routing.addR,h,q,otherProfile,Bool.xor_left_comm,Bool.xor_comm]
  conv => rhs; rw [turnProfile,Turns.invariant D sym diag]
  unfold turnProfile at * -- only the gate at b remains to split
  split <;> simp_all

theorem back (a b x : P n) : R b a (R a b x) = x := by
  have inv (t z : P n) : T t (T t z) = z := Consequences.cancellation D sym diag t z
  rw [rot,rot,inv,inv]

theorem keepsRot (a b : P n) : Keeps D (R a b) :=
  fun x y => Consequences.every_word D sym diag [b,a] x y

theorem cycle (h : B a b = true) :
    R a b a = b ∧ R a b b = a +ₒ b ∧ R a b (a +ₒ b) = a := by
  obtain ⟨i,j,k,_⟩ := Consequences.plane D sym diag b a ((pairD_symm D sym _ _).trans h)
  rw [Activity.comm b a] at i j
  exact ⟨k,i,j⟩

theorem phases (h : B a b = true) :
    R a b = R (a +ₒ b) a ∧ R a b = R b (a +ₒ b) := by
  have l : T a b = a +ₒ b := by rw [turnProfile,ite_eq_left h,Activity.comm]
  have g : T b a = a +ₒ b := by rw [turnProfile,ite_eq_left ((pairD_symm D sym _ _).trans h)]
  constructor
  · funext x; rw [rot,cross D sym diag a b,l,rot]
  · funext x; rw [rot,rot,cross D sym diag b (a +ₒ b),← g]
    have inv : T b (T b a) = a := Consequences.cancellation D sym diag b a
    rw [inv]

theorem distinct (h : B a b = true) : ¬ Same D (R a b) (R b a) := by
  intro e
  have f := e a b
  rw [(cycle D sym diag h).1,(cycle D sym diag ((pairD_symm D sym _ _).trans h)).2.1,
      Routing.addR,pairD_self D sym diag,pairD_symm D sym b a,h] at f
  contradiction

theorem must_hit (h : B a b = true) (e : Same D (R u v) (R a b)) : B u v = true := by
  cases q : B u v with
  | true => rfl
  | false =>
    exfalso
    apply distinct D sym diag h
    have swap (x) : R u v x = R v u x := by
      rw [rot,cross D sym diag u v,show T u v = v by simp [turnProfile,q],rot]
    intro x r
    have t : Row D (R a b (R b a x)) x := by rw [back D sym diag];intro;rfl
    have f : Row D (R v u (R b a x)) x := fun z =>
      (congrArg (B z) (swap _).symm).trans ((e _ z).trans (t z))
    have m := respects D sym (keepsRot D sym diag u v) f r
    rw [back D sym diag] at m
    exact (e _ r).symm.trans m.symm

theorem displacement (h : B a b = true) (x : P n) (hit : B x (R a b x) = true) :
    delta (R a b) x = a ∨ delta (R a b) x = b ∨ delta (R a b) x = a +ₒ b := by
  cases i : B a x <;> cases j : B b x <;>
    simp [rot,turnProfile,i,j,Routing.addR,h,pairD_self D sym diag,delta,Activity.cancel,
      show (x +ₒ b) +ₒ a = x +ₒ (a +ₒ b) by
        rw [Activity.comm a b];funext r; exact Bool.xor_assoc _ _ _] at hit ⊢

-- No locality hypothesis on u and v. Every alternative pair lies on this plane.
theorem factors (h : B a b = true) :
    Same D (R u v) (R a b) ↔
    slots D u v a b ∨ slots D u v (a +ₒ b) a ∨ slots D u v b (a +ₒ b) := by
  have m := phases D sym diag h
  constructor
  · intro e
    have hv := must_hit D sym diag h e
    have cv := cycle D sym diag hv
    have hv' := (pairD_symm D sym v u).trans hv
    have t : B v (R a b v) = true := by
      rw [← e,cv.2.1,Routing.addR,hv',pairD_self D sym diag]; rfl
    have f : Row D u (delta (R a b) v) := by
      intro r
      rw [delta,Routing.addR,← e,cv.2.1,Routing.addR]
      cases B r u <;> cases B r v <;> rfl
    have g {z} (w : delta (R a b) v = z) : slots D u v z (R a b z) := by
      rw [w] at f
      refine ⟨f,fun r => ?_⟩
      rw [← cv.1,e u,respects D sym (keepsRot D sym diag a b) f]
    obtain ⟨i,j,k⟩ := cycle D sym diag h
    rcases displacement D sym diag h v t with d|d|d
    · left; simpa only [i] using g d
    · right; right; simpa only [j] using g d
    · right; left; simpa only [k] using g d
  · rintro (q|q|q)
    · exact congrPair D sym q
    · rw [m.1]; exact congrPair D sym q
    · rw [m.2]; exact congrPair D sym q
end Oriented
#print axioms Oriented.undo
#print axioms Oriented.congrTurn
#print axioms Oriented.congrPair
#print axioms Oriented.cross
#print axioms Oriented.back
#print axioms Oriented.keepsRot
#print axioms Oriented.cycle
#print axioms Oriented.phases
#print axioms Oriented.distinct
#print axioms Oriented.must_hit
#print axioms Oriented.displacement
#print axioms Oriented.factors
