import SpReduction
set_option autoImplicit false
namespace PauliWord
open Obelisk.BinarySign Signed
variable {n : ℕ}

/-- Arbitrary Pauli postcorrection after the two chosen Clifford turns.
It acts on signed observables, so multiplying the operator by a scalar has no effect. -/
def act (a r d w : Word n) : Word n :=
  let y := cliff a (cliff r w)
  bump (phase (skew y d)) y

theorem postPauli (d w u : Word n) (inv : d.mul u = Iw n) :
    (d.mul w).mul u = bump (phase (skew w d)) w := by
  rw [commuteSign d w,bump_left,grouping,inv,unitR,skew_swap d w]

theorem cliffBump (x w : Word n) (p : Fin 4) :
    cliff x (bump p w) = bump p (cliff x w) := by
  unfold cliff
  rw [show skew (bump p w) x = skew w x from rfl,bump_left]
  split
  · rw [bump_bump,bump_bump,add_comm p]
  · rfl

theorem actBump (a r d w : Word n) (p : Fin 4) :
    act a r d (bump p w) = bump p (act a r d w) := by
  unfold act
  simp only [cliffBump]
  have h (t : Word n) : skew (bump p t) d = skew t d := rfl
  rw [h,bump_bump,bump_bump,add_comm p]

theorem squareTest (a r d w : Word n) (ha : axis a)
    (ar : skew r a = false) (wr : skew w r = false) (wa : skew w a = true) :
    act a r d (act a r d w) = w ↔ skew a d = true := by
  let k := phase (skew (cliff a (cliff r w)) d)
  change act a r d (bump k (cliff a (cliff r w))) = w ↔ _
  rw [actBump]
  unfold act k
  simp only [(involutionDefect a r w ha ar wr wa).1]
  rw [show skew (bump 2 w) d = skew w d from rfl,silent a r w wr,
    cliff_pair,wa,Bool.true_and,bump_bump,bump_bump]
  cases skew w d <;> cases skew a d <;>
    simp only [Bool.false_xor,Bool.true_xor,Bool.not_true,Bool.not_false,phase,
      Bool.false_eq_true,ite_false,ite_true]
  all_goals first | exact iff_of_false (phase_ne w) (by decide) | exact iff_of_true (bump_zero w) trivial

theorem commuteTest (a b r d f w : Word n) (wa : skew w a = false)
    (wr : skew w r = false) (wb : skew w b = true)
    (ba : skew b a = false) (br : skew b r = false) :
    act a r d (act b r f w) = act b r f (act a r d w) ↔ skew b d = false := by
  have quiet (v : Word n) (h : skew v a = false) (g : skew v r = false) :
      cliff a (cliff r v) = v := by rw [silent a r v g]; simp [cliff,h]
  have ea : skew (cliff b w) a = false := by rw [cliff_pair,ba,wa]; simp
  have er : skew (cliff b w) r = false := by rw [cliff_pair,br,wr]; simp
  have l : act b r f w = bump (phase (skew (cliff b w) f)) (cliff b w) := by
    simp only [act,silent b r w wr]
  have m : act a r d w = bump (phase (skew w d)) w := by
    simp only [act,quiet w wa wr]
  rw [l,m,actBump,actBump,l]
  simp only [act,quiet (cliff b w) ea er]
  have inj (x : Word n) (p q : Fin 4) : bump p x = bump q x ↔ p = q := by
    constructor
    · intro h
      exact add_left_cancel (show x.p + p = x.p + q from congrArg SignedWord.p h)
    exact fun h => congrArg (fun t => bump t x) h
  rw [bump_bump,bump_bump,cliff_pair b w d,wb,Bool.true_and,inj]
  cases skew w d <;> cases skew b d <;> cases skew (cliff b w) f <;> decide

def A := xword ![true,false,false,true]
def B := xword ![false,true,false,true]
def C := xword ![false,false,true,true]
def D := xword ![true,true,true,true]
def Z₁ := zword ![true,false,false,false]
def Z₂ := zword ![false,true,false,false]
def Z₃ := zword ![false,false,true,false]
def U (a d : Word 4) := act a radical d

theorem six (d : Word 4) :
    skew A d = (skew B d ^^ skew C d ^^ skew D d) := by
  have e : A = (B.mul C).mul D := by
    apply dataInj
    decide +kernel
  rw [e,skew_mul,skew_mul]

set_option maxRecDepth 10000 in
theorem impossible (p q s t : Word 4)
    (square : U A p (U A p Z₁) = Z₁)
    (ab : U A p (U B q Z₂) = U B q (U A p Z₂))
    (ac : U A p (U C s Z₃) = U C s (U A p Z₃))
    (ad : U A p (U D t Z₂) = U D t (U A p Z₂)) : False := by
  have aa : axis A := by unfold axis; apply dataInj; decide +kernel
  have one := (squareTest A radical p Z₁ aa (by decide) (by decide) (by decide)).mp square
  have hb := (commuteTest A B radical p q Z₂ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp ab
  have hc := (commuteTest A C radical p s Z₃ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp ac
  have hd := (commuteTest A D radical p t Z₂ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp ad
  rw [six,hb,hc,hd] at one
  contradiction

theorem noAssignment (d : Word 4 → Word 4) :
    ¬ ((Function.Involutive (U A (d A))) ∧
        Function.Commute (U A (d A)) (U B (d B)) ∧
        Function.Commute (U A (d A)) (U C (d C)) ∧
        Function.Commute (U A (d A)) (U D (d D))) := by
  rintro ⟨a,b,c,e⟩
  exact impossible _ _ _ _ (a Z₁) (b Z₂) (c Z₃) (e Z₂)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms postPauli
#print axioms cliffBump
#print axioms actBump
#print axioms squareTest
#print axioms commuteTest
#print axioms six
#print axioms impossible
#print axioms noAssignment
end PauliWord
