import Std
set_option autoImplicit false
namespace Response
class Bank (V : Type) extends Zero V, Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  zeroB : ∀ x, B 0 x = false
  unit : ∀ x : V, x + 0 = x
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x

open Bank
variable {V : Type} [Bank V]
def turn (x y : V) : V := (if B x y then x else 0) + y
def P (x y : V) : V := turn x y + y
theorem coord (x y : V) : P x y = if B x y then x else 0 := cancel _ _
theorem zeroRight (x : V) : B x 0 = false := by rw [recp,zeroB]
theorem right (x y z : V) : B x (y+z) = (B x y ^^ B x z) := by
  rw [recp,lin,recp y,recp z]

theorem fusion_forces (x x' y : V) (m : x ≠ x') : x+y ≠ x'+y := by
  intro h
  exact m ((cancel x y).symm.trans ((congrArg (· + y) h).trans (cancel x' y)))

theorem comparison_delta (x x' y y' : V) :
    (B x y ^^ B x' y') = (B (x+x') y ^^ B x' (y+y')) := by
  rw [lin,right]
  cases B x y <;> cases B x' y <;> cases B x' y' <;> decide

theorem transported (a x y : V) :
    B (turn a x) (turn a y) = B x y := by
  unfold turn
  rw [lin,right,right]
  cases hx : B a x <;> cases hy : B a y <;> simp [silent,zeroB,zeroRight,hx,hy,recp x a]

inductive Term (I : Type) where
  | port : I → Term I
  | fuse : Term I → Term I → Term I
  | step : Term I → Term I → Term I

variable {I : Type}
open Term
def ev (X : I → V) : Term I → V
  | port i => X i
  | fuse u v => ev X u + ev X v
  | step u v => turn (ev X u) (ev X v)

-- A comparison between terms is a function of the input table.
def weight : Term I → Nat
  | port _ => 1
  | fuse s t | step s t => weight s + weight t + 1

theorem same (X Y : I → V) (g : ∀ i j, B (X i) (X j) = B (Y i) (Y j))
    (s t : Term I) : B (ev X s) (ev X t) = B (ev Y s) (ev Y t) := by
  cases s with
  | port i =>
    cases t with
    | port j => exact g i j
    | fuse u v =>
      rw [show ev X (fuse u v) = ev X u + ev X v from rfl,show ev Y (fuse u v) = ev Y u + ev Y v from rfl,right,right]
      rw [same X Y g (port i) u,same X Y g (port i) v]
    | step u v =>
      change B (ev X (port i)) (turn (ev X u) (ev X v)) =
        B (ev Y (port i)) (turn (ev Y u) (ev Y v))
      unfold turn
      rw [right,right,same X Y g u v,same X Y g (port i) v]
      split
      · rw [same X Y g (port i) u]
      · rw [zeroRight,zeroRight]
  | fuse u v =>
    rw [show ev X (fuse u v) = ev X u + ev X v from rfl,show ev Y (fuse u v) = ev Y u + ev Y v from rfl,lin,lin]
    rw [same X Y g u t,same X Y g v t]
  | step u v =>
    rw [show ev X (step u v) = turn (ev X u) (ev X v) from rfl,show ev Y (step u v) = turn (ev Y u) (ev Y v) from rfl]
    unfold turn
    rw [lin,lin,same X Y g u v,same X Y g v t]
    split
    · rw [same X Y g u t]
    · rw [zeroB,zeroB]
termination_by weight s + weight t
decreasing_by all_goals simp only [weight]; all_goals omega

theorem self (x : V) : x+x=0 := by
  have h := cancel (0:V) x
  rwa [comm 0 x,unit] at h

def takeBit (p q : Term I) := fuse (step p q) q
theorem takeEval (X : I → V) (p q : Term I) :
    ev X (takeBit p q) = if B (ev X p) (ev X q) then ev X p else 0 :=
  coord _ _

variable (X Y : I → V)
theorem one (p q : Term I) (h : B (ev X p) (ev X q) ≠ B (ev Y p) (ev Y q)) :
    ∃ w, ev X w = 0 ∧ ev Y w = ev Y p := by
  cases hx : B (ev X p) (ev X q)
  · exact ⟨takeBit p q, by simp [takeEval,hx], by simp [takeEval,show B (ev Y p) (ev Y q) = true from by cases hy : B (ev Y p) (ev Y q) <;> simp_all]⟩
  · have hy : B (ev Y p) (ev Y q) = false := by cases hy : B (ev Y p) (ev Y q) <;> simp_all
    exact ⟨fuse p (takeBit p q),by simp [ev,takeEval,hx,self],by simp [ev,takeEval,hy,unit]⟩

theorem switched (p q z : Term I) (h : B (ev X p) (ev X q) ≠ B (ev Y p) (ev Y q)) :
    ∃ w, ev X w = 0 ∧ ev Y w = ev Y z := by
  by_cases e : B (ev X z) (ev X q) = B (ev Y z) (ev Y q)
  · have h' : B (ev X (fuse z p)) (ev X q) ≠ B (ev Y (fuse z p)) (ev Y q) := by
      simp only [ev,lin,e]
      cases B (ev Y z) (ev Y q) <;> simp_all
    obtain ⟨a,ha,ga⟩ := one X Y (fuse z p) q h'
    obtain ⟨b,hb,gb⟩ := one X Y p q h
    exact ⟨fuse a b, by simp [ev,ha,hb,unit],by rw [ev,ga,gb,ev,cancel]⟩
  · exact one X Y z q e

theorem anyPair (p q s t : Term I) (h : B (ev X p) (ev X q) ≠ B (ev Y p) (ev Y q)) :
    ∃ w, ev X w = ev X s ∧ ev Y w = ev Y t := by
  obtain ⟨a,ha,ga⟩ := switched X Y p q (fuse t s) h
  exact ⟨fuse a s, by rw [ev,ha,comm,unit], by rw [ev,ga,ev,cancel]⟩

#print axioms fusion_forces
#print axioms comparison_delta
#print axioms transported
#print axioms same
#print axioms switched
#print axioms anyPair

-- The exact record needed, with no independence or realizability of a product assumed.
theorem record {Ω A H : Type} [DecidableEq A] (x : Ω → A) (r : Ω → H) :
    (∀ s t, x s ≠ x t → r s ≠ r t) ↔
    (∀ s t, r s = r t → x s = x t) := by
  constructor
  · intro h s t he
    exact Decidable.byContradiction fun hx => h s t hx he
  · intro h s t hx he
    exact hx (h s t he)

theorem orbit_peer (a b : V) (h : B a b = true) :
    P a b = a ∧ turn (P a b) b = a+b ∧ P a (a+b) = a ∧
    B a (a+b) = B a b ∧ B b (a+b) ≠ B b b := by
  simp only [coord,h,ite_true,turn,right,silent,recp b a]
  simp
#print axioms record
#print axioms orbit_peer
end Response
