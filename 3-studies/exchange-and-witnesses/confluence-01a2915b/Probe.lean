import Obelisk
open Obelisk.Readings.PortRecovery
open Obelisk.Readings.ClosureMemory
namespace PairPorts

-- Abstract detector. Nothing here requires addition or associativity.
variable {H : Type}
theorem dark (e : H) (j : H → H) (u : H × H → H × H)
    (inv : ∀ a, j (j a) = a)
    (inj : ∀ a b, u a = u b → a = b)
    (l : ∀ a, u (a,e) = (a,a)) (r : ∀ a, u (e,a) = (a,j a))
    (sym : ∀ a, (u (a,j a)).1 = (u (j a,a)).1)
    (cov : ∀ a b, (u (j a,j b)).1 = j (u (a,b)).1) (x : H) :
    (u (x,j x)).1 = e := by
  let h := (u (x,j x)).1
  have fixed : j h = h := by
    dsimp [h]
    rw [← cov,inv,← sym]
  have eq : u (h,e) = u (e,h) := by rw [l,r,fixed]
  exact (Prod.mk.inj (inj _ _ eq)).1

-- Output order is x0y0, x1y0, x0y1, x1y1
def run (e : H) (u g : H × H → H × H) (p : H) :=
  let v := g (p,e)
  let a := u (v.1,e)
  let b := u (v.2,e)
  (g (a.1,b.1),g (b.2,a.2))
theorem triple (e : H) (u g : H × H → H × H)
    (ug : ∀ z, u (g z) = z) (gu : ∀ z, g (u z) = z)
    (l : ∀ a, u (a,e) = (a,a)) (p : H) :
    ((run e u g p).1.2 = e ∧ (run e u g p).2.2 = e) ↔
       (g (p,e)).1 = (g (p,e)).2 := by
  generalize h : g (p,e) = v
  obtain ⟨a,b⟩ := v
  simp only [run,h,l]
  constructor
  · intro ok
    have rep : g (a,b) = ((g (a,b)).1,e) := Prod.ext rfl ok.1
    have q := ug (a,b)
    rw [rep,l] at q
    exact (Prod.mk.inj q).1.symm.trans (Prod.mk.inj q).2
  · intro eq
    subst b
    have k := gu (a,e)
    rw [l] at k
    simp [k]

abbrev P := Bool × Bool
def z : P := (false,false)
def t : P := (true,false)
def s : P := (false,true)
def r : P := (true,true)
def b (x y : P) := (x.1 && y.2) ^^ (x.2 && y.1)
def turn (x y : P) := if b x y then plusR x y else y
def j (x : P) := turn r x
def chart (x : P) := plusR (j x) r
def gate (back : Bool) (p : P × P) :=
  let x := chart p.1
  let y := chart p.2
  let q := turn x y
  let m := if back then q else j q
  let n := if back then j x else x
  (chart m,chart (turn m n))
def f := gate false
def g := gate true
def mix (x y : P) := (f (x,y)).1
def steer (p : P × P) := (p.1,turn (plusR (j p.1) p.1) p.2)
def rival (p : P × P) := f (steer p)
def undo (p : P × P) := steer (g p)
abbrev ext (x : P) := x ≠ r

theorem residue : plusR t s = r ∧ r ≠ z ∧ j t = s ∧ j s = t ∧
    b t r = true ∧ b t z = false := by decide
theorem exchange (a c d : Bool) :
    net [false,true,false,true] (a,c) (a,d) ↔ d = !c := by
  rw [central_sign]
  cases a <;> cases c <;> cases d <;> decide
theorem xorRoute (x y : Bool) (v : Rec) :
    square 1 (y,x) v ↔ v = (y,x ^^ y) := by
  rw [square_law]
  cases x <;> cases y <;> rfl
set_option maxHeartbeats 4000000
theorem whole : ∀ p, g (f p) = p ∧ f (g p) = p ∧ undo (rival p) = p ∧ rival (undo p) = p := by
  simp only [Prod.forall]; decide +kernel
theorem closed : ∀ x y, ext x → ext y →
    ext (mix x y) ∧ f (x,y) = (mix x y,mix x (j y)) ∧
    f (f (x,y)) = (j x,j y) ∧ mix x y = mix y x := by simp only [Prod.forall]; decide +kernel
theorem axes : ∀ x, ext x → f (x,z) = (x,x) ∧ f (z,x) = (x,j x) ∧
    rival (x,z) = (x,x) ∧ rival (z,x) = (x,j x) := by simp only [Prod.forall]; decide +kernel
theorem regroup : ∀ x y k, ext x → ext y → ext k →
    mix (mix x y) k = mix x (mix y k) := by simp only [Prod.forall]; decide +kernel
theorem different : f (t,s) = (z,s) ∧ rival (t,s) = (s,z) ∧
    f (s,t) = (z,t) ∧ rival (s,t) = (t,z) := by decide +kernel
theorem transfer : ∀ x, ext x → run z f g x = ((j x,z),(j x,z)) ∧
    run z rival undo x = ((z,j x),(z,x)) := by simp only [Prod.forall]; decide +kernel
theorem f7loss (j0 : P → P) (h : j0 r = r) :
    (plusR r z,plusR r (j0 z)) = (plusR z r,plusR z (j0 r)) ∨ j0 z ≠ z := by
  by_cases e : j0 z = z
  · left; rw [e,h]; rfl
  · exact Or.inr e
def readPair (p : P × P) := (plusR p.1 p.2,plusR p.1 (j p.2))
theorem loss : ¬ ∃ d : {c // ∃ p, readPair p = c} → P × P,
    ∀ p, d ⟨readPair p,p,rfl⟩ = p := by
  rw [Obelisk.recovery_iff_constant_on_fibres readPair (fun x => x)]
  intro h
  have wrong := h (z,z) (r,r) (by decide)
  exact absurd wrong (by decide)
theorem repair : ∀ a c : P × P, readPair a = readPair c → a.1.1 = c.1.1 → a = c := by
  simp only [Prod.forall]; decide +kernel
#print axioms PairPorts.dark
#print axioms PairPorts.triple
#print axioms PairPorts.residue
#print axioms PairPorts.exchange
#print axioms PairPorts.xorRoute
#print axioms PairPorts.whole
#print axioms PairPorts.closed
#print axioms PairPorts.axes
#print axioms PairPorts.regroup
#print axioms PairPorts.different
#print axioms PairPorts.transfer
#print axioms PairPorts.f7loss
#print axioms PairPorts.loss
#print axioms PairPorts.repair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.ClosureMemory.central_sign
#print axioms Obelisk.Readings.PortRecovery.square_law
end PairPorts

namespace PairPorts
-- A single response on each of two port profiles is enough to rule out F7 silence.
theorem opposite {W : Type} (f g : W → Bool) (w : W) (d : f w ≠ g w) :
    (f w ^^ g w) = true := by
  cases a : f w <;> cases b0 : g w <;> simp_all
-- On a fixed carrier, if both a and j a are admissible as one-sided inputs,
-- lossless calibrated routes exclude any nonempty exchange-fixed record.
theorem noFixed {K : Type} (e : K) (j0 : K → K) (u : K × K → K × K)
    (inj : ∀ a b, u a = u b → a = b)
    (l : ∀ a, u (a,e) = (a,a)) (r0 : ∀ a, u (e,a) = (a,j0 a))
    (x : K) (h : j0 x = x) : x = e := by
  have eq : u (x,e) = u (e,x) := by rw [l,r0,h]
  exact (Prod.mk.inj (inj _ _ eq)).1
-- With three symbols the only remaining freedom in the first component is
-- the image of the equal pairs. Associativity forbids the idempotent choice.
theorem double {K : Type} (e a d : K) (mul : K → K → K)
    (ex : ∀ x, x = e ∨ x = a ∨ x = d)
    (ne : a ≠ e) (diff : a ≠ d)
    (un : ∀ x, mul e x = x) (ur : ∀ x, mul x e = x)
    (reg : ∀ x y v, mul (mul x y) v = mul x (mul y v))
    (cancel : mul a d = e) : mul a a = d := by
  have eq := reg a a d
  rw [cancel,ur] at eq
  rcases ex (mul a a) with h|h|h
  · rw [h,un] at eq
    exact absurd eq.symm diff
  · rw [h,cancel] at eq
    exact absurd eq.symm ne
  · exact h
#print axioms PairPorts.opposite
#print axioms PairPorts.noFixed
#print axioms PairPorts.double
end PairPorts

namespace PairPorts
-- No finiteness, linearity or coefficients. Reaching every one-sided
-- output is the only onto premise needed here.
theorem recombine {K : Type} (e : K) (j0 : K → K) (m : K → K → K)
    (left : ∀ x, m e x = x) (reg : ∀ x y z, m (m x y) z = m x (m y z))
    (sym : ∀ x y, m x y = m y x)
    (inv : ∀ x, j0 (j0 x) = x) (zero : j0 e = e)
    (cov : ∀ x y, j0 (m x y) = m (j0 x) (j0 y))
    (reach : ∀ p, ∃ a b, m a b = e ∧ m a (j0 b) = p) (p : K) :
    m p (j0 p) = e := by
  obtain ⟨a,b,h,k⟩ := reach p
  have hj : m (j0 a) (j0 b) = e := by rw [← cov,h,zero]
  rw [← k,cov,inv,reg,← reg (j0 b),sym (j0 b),hj,left,h]
-- With inverses already established, equivariance forces commutativity.
theorem commutes {K : Type} (e : K) (j0 : K → K) (m : K → K → K)
    (left : ∀ x, m e x = x) (right : ∀ x, m x e = x)
    (reg : ∀ x y z, m (m x y) z = m x (m y z))
    (inv : ∀ x, j0 (j0 x) = x)
    (cov : ∀ x y, j0 (m x y) = m (j0 x) (j0 y))
    (dark0 : ∀ x, m x (j0 x) = e) (x y : K) : m x y = m y x := by
  have h : m (j0 (m (j0 x) (j0 y))) e = m y x := by
    have c : m (m (j0 x) (j0 y)) (m y x) = e := by
      have cy := dark0 (j0 y)
      have cx := dark0 (j0 x)
      rw [inv] at cy cx
      rw [reg,← reg (j0 y),cy,left,cx]
    have i := dark0 (j0 (m (j0 x) (j0 y)))
    rw [inv] at i
    rw [← c,← reg,i,left]
  rw [right,cov,inv,inv] at h
  exact h
#print axioms PairPorts.recombine
#print axioms PairPorts.commutes
end PairPorts
