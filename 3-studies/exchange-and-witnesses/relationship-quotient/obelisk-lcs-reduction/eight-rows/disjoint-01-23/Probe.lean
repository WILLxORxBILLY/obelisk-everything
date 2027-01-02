import Mathlib.Algebra.Group.Commute.Basic
import Obelisk
import Obelisk.Readings.BinarySign

namespace Gap
section
variable {G : Type} [Group G]

theorem shuffle (p q a b : G) (h : Commute a q) :
    (p*a)*(q*b)=(p*q)*(a*b) := by
  rw [← mul_assoc, mul_assoc p a, h.eq, ← mul_assoc, mul_assoc (p*q)]

theorem spectators (r s t w : G) (rr : r*r=1) (ss : s*s=1) (tt : t*t=1) (ww : w*w=1)
    (rs : Commute r s) (sw : Commute s w) :
    ((r*s)*(r*t))*((t*w)*(s*w))=1 := by
  rw [shuffle r r s t rs.symm, shuffle t s w w sw.symm, rr,ww,one_mul,mul_one,
      ← mul_assoc, mul_assoc s t, tt, mul_one, ss]

theorem pentagram (p q a b c g n : G)
    (aq : Commute a q) (cq : Commute c q)
    (abpq : Commute (a*b) (p*q)) (cancel : (a*b)*(c*g)=1)
    (odd : ((p*a)*(q*b))*((p*c)*(q*g))=n) :
    (p*q)*(p*q)=n := by
  rw [shuffle p q a b aq, shuffle p q c g cq, shuffle (p*q) (p*q) (a*b) (c*g) abpq,
    cancel,mul_one] at odd
  exact odd

theorem exterior (x y z d e f u v w : G)
    (a : x*d=u*v) (b : y*e=u*w) (c : z*f=v*w)
    (uv : Commute u v) (uu : u*u=1) :
    (x*d)*(y*e)=z*f := by
  rw [a,b,c,shuffle u u v w uv.symm,uu,one_mul]

theorem crossing (x y z d e f : G)
    (eq : (x*d)*(y*e)=z*f) (xx : x*x=1) (ee : e*e=1)
    (yx : Commute y x) (fe : Commute f e) (fd : Commute f d) (ed : Commute e d) :
    (y*d)*(y*d)=(x*y*z)*(d*e*f) := by
  have h := congrArg (fun g => x*g*e) eq
  rw [← mul_assoc x (x*d), ← mul_assoc x x, xx, one_mul, ← mul_assoc d y,
      mul_assoc (d*y),ee,mul_one, ← mul_assoc x z,mul_assoc (x*z),fe.eq] at h
  rw [← mul_assoc, mul_assoc y d, h, ← mul_assoc y (x*z), ← mul_assoc y x, yx.eq,
      mul_assoc (x*y*z), (ed.mul_left fd).eq, mul_assoc d e]

theorem negated (p F q n : G) (pp : p*p=1) (qq : q*q=1) (pf : Commute p F)
    (pn : Commute F n) (h : (p*q)*(p*q)=n) : p*(F*q)=n*((F*q)*p) := by
  have t := congrArg (fun k => k*q*p) h
  rw [← mul_assoc (p*q),mul_assoc (p*q*p), qq, mul_one, mul_assoc (p*q),pp,mul_one] at t
  rw [← mul_assoc, pf.eq,mul_assoc,t, ← mul_assoc F,← mul_assoc F, pn.eq,
    mul_assoc n,mul_assoc n]

theorem noCentral (p k n : G) (flip : p*k=n*(k*p)) (hn : n ≠ 1) : ¬ Commute p k := by
  intro h
  rw [h.eq] at flip
  exact hn (mul_right_cancel (flip.symm.trans (one_mul _).symm))

theorem commutesCross (x y d : G) (xy : Commute x y) (xd : Commute x d) :
    Commute x ((y*d)*(y*d)) :=
  (xy.mul_right xd).mul_right (xy.mul_right xd)

theorem flipThird (u v x d f l : G) (a : u*v=x*d) (vf : Commute v f)
    (df : Commute d f) (k : x*f=l*(f*x)) :
    u*f=l*(f*u) := by
  have t : (u*v)*f=l*(f*(u*v)) := by
    rw [a,mul_assoc x d, df.eq, ← mul_assoc x f,k, mul_assoc l, mul_assoc f x]
  rw [mul_assoc u v,vf.eq, ← mul_assoc u f,← mul_assoc f u,← mul_assoc l] at t
  exact mul_right_cancel t
end
#print axioms shuffle
#print axioms spectators
#print axioms pentagram
#print axioms exterior
#print axioms crossing
#print axioms negated
#print axioms noCentral
#print axioms commutesCross
#print axioms flipThird
-- Normalized eight-row obstruction. p=txyz, q=def. The four edges to
-- vertex 4 have been solved from their positive rows.
theorem forcedNoncentral {G : Type} [Group G]
    (p q r s j k x y z d e f u v w n : G)
    (pp : p*p=1) (qq : q*q=1) (rr : r*r=1) (ss : s*s=1)
    (jj : j*j=1) (kk : k*k=1) (rs : Commute r s) (sk : Commute s k)
    (aq : Commute (r*s) q) (cq : Commute (j*k) q)
    (mix : Commute ((r*s)*(r*j)) (p*q))
    (odd : ((p*(r*s))*(q*(r*j)))*((p*(j*k))*(q*(s*k)))=n)
    (a : x*d=u*v) (b : y*e=u*w) (c : z*f=v*w) (uv : Commute u v) (uu : u*u=1)
    (xx : x*x=1) (ee : e*e=1) (yx : Commute y x)
    (fe : Commute f e) (fd : Commute f d) (ed : Commute e d)
    (defq : d*e*f=q) (pf : Commute p (x*y*z))
    (fn' : Commute (x*y*z) n) (hn : n ≠ 1) :
    ¬ Commute p ((y*d)*(y*d)) := by
  have pair := pentagram p q (r*s) (r*j) (j*k) (s*k) n aq cq mix
    (spectators r s j k rr ss jj kk rs sk) odd
  have h := exterior x y z d e f u v w a b c uv uu
  rw [crossing x y z d e f h xx ee yx fe fd ed,defq]
  exact noCentral p _ n (negated p _ q n pp qq pf fn' pair) hn
#print axioms forcedNoncentral

-- Block dimensions after decomposing L,Q,x,y. true represents minus.
theorem equalBlocks (m : Bool → Bool → Bool → Bool → Nat)
    (p : ∀ q x y, m false q x y = m true (!q) x y)
    (u : ∀ q x y, m true q x y = m true (!q) x y)
    (e : ∀ q x y, m true q x y = m true q (!x) y)
    (d : ∀ q x y, m true q x y = m true q x (!y)) :
    ∀ l q x y, m l q x y = m true false false false := by
  have last (q x y : Bool) : m true q x y = m true q x false := by
    cases y
    · rfl
    · exact d q x true
  have mid (q x : Bool) : m true q x false = m true q false false := by
    cases x
    · rfl
    · exact e q true false
  have first (q : Bool) : m true q false false = m true false false false := by
    cases q
    · rfl
    · exact u true false false
  have neg (q x y : Bool) := (last q x y).trans ((mid q x).trans (first q))
  intro l q x y
  cases l
  · exact (p q x y).trans (neg (!q) x y)
  · exact neg q x y
#print axioms equalBlocks

abbrev Input := Bool × Bool × Bool × Bool × Bool × Bool
def readout (i : Input) := i.2
def phase (i : Input) := i.1
def probe (i : Input) := xor i.1 i.2.1
theorem collision : ¬ ∃ f : {y // ∃ x, readout x=y} → Bool,
    ∀ x, f ⟨readout x,x,rfl⟩ = phase x := by
  intro h
  have t := (Obelisk.recovery_iff_constant_on_fibres readout phase).mp h
    (false,false,false,false,false,false) (true,false,false,false,false,false) rfl
  exact Bool.false_ne_true t
theorem oneBit : ∃ f : {y // ∃ x, (readout x,probe x)=y} → Bool,
    ∀ x, f ⟨(readout x,probe x),x,rfl⟩ = phase x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (readout x,probe x)) phase).mpr
  rintro ⟨a,r⟩ ⟨b,s⟩ eq
  have z : r=s := congrArg Prod.fst eq
  subst s
  have k : xor a r.1 = xor b r.1 := congrArg Prod.snd eq
  exact (by decide +kernel : ∀ x y t : Bool, xor x t = xor y t → x=y) a b _ k
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms oneBit
open Obelisk.BinarySign
theorem compiled (a b : Word 6) (v : Mask 6) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms compiled

-- Signed basis index. The lowest six bits give qubits 1 to 6, bit six gives sign.
def bit (j i : Nat) := (i >>> j) &&& 1
def phaseFlip (i b : Nat) := i ^^^ (64*b)
def ctl (mask i : Nat) := i ^^^ (mask * (bit 0 i ^^^ bit 3 i))
def act (g i : Nat) := match g with
  | 1 => i ^^^ 2
  | 2 => i ^^^ 4
  | 3 => i ^^^ 7
  | 4 => phaseFlip i (bit 2 i)
  | 5 => phaseFlip i (bit 1 i)
  | 6 => phaseFlip (i ^^^ 1) (bit 1 i ^^^ bit 2 i)
  | 7 => phaseFlip (i ^^^ 2) (bit 0 i ^^^ bit 2 i)
  | 8 => phaseFlip (i ^^^ 4) (bit 0 i ^^^ bit 1 i)
  | 9 => phaseFlip (i ^^^ 1) (bit 3 i)
  | 10 => phaseFlip i (bit 4 i)
  | 11 => phaseFlip i (bit 5 i)
  | 12 => phaseFlip i (bit 3 i ^^^ bit 4 i ^^^ bit 5 i)
  | 13 => ctl 32 i
  | 14 => ctl 16 i
  | 15 => phaseFlip (ctl 48 i) (bit 0 i)
  | 16 => ctl 9 i
  | 17 => phaseFlip (ctl 41 i) (bit 4 i)
  | 18 => phaseFlip (ctl 25 i) (bit 5 i)
  | _ => i
def check (r : List Nat) (sign : Nat) : Bool :=
  (List.range 64).all fun i =>
    r.all (fun g =>
      decide (act g i < 128) && act g (act g i) == i &&
      act g (i ^^^ 64) == (act g i ^^^ 64) &&
      r.all (fun h => act g (act h i) == act h (act g i))) &&
    r.foldr act i == phaseFlip i sign
set_option maxHeartbeats 10000000
-- Concrete
theorem row0 : check [9, 10, 11, 12, 1, 2, 3] 0 = true := by decide +kernel
#print axioms row0
theorem row1 : check [9, 10, 11, 12, 4, 5, 6] 0 = true := by decide +kernel
#print axioms row1
theorem row2 : check [1, 4, 13, 14, 15, 7] 0 = true := by decide +kernel
#print axioms row2
theorem row3 : check [2, 5, 13, 14, 15, 8] 0 = true := by decide +kernel
#print axioms row3
theorem row4 : check [3, 6, 7, 8] 1 = true := by decide +kernel
#print axioms row4
theorem row5 : check [10, 13, 16, 17] 0 = true := by decide +kernel
#print axioms row5
theorem row6 : check [11, 14, 16, 18] 0 = true := by decide +kernel
#print axioms row6
theorem row7 : check [12, 15, 17, 18] 0 = true := by decide +kernel
#print axioms row7
end Gap
