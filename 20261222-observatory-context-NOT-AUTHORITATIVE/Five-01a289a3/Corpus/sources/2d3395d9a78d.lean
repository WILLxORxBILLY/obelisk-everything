import Compulsory

/-! Chosen two-coset model for the order-four stabilizers. Rotate i,j,k
to use i as the local generator. Phase coordinates below count quarters
of a turn. The wall input is read from the registered four-cocycle. -/
open ObeliskV6.Bridges.QuaternionClass (Q x y mul c3)
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory
open Circuit.Routes
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000

def rot (a : I) (g : Q) : Q :=
  if g.val%4 = 0 then g else
    ⟨(4*(g.val/4)+1+(g.val%4-1+a.val)%3)%8,Nat.mod_lt _ (by decide)⟩

theorem axes : (∀ a g h, rot a (mul g h) = mul (rot a g) (rot a h)) ∧
    (∀ a g h, rot a g = rot a h → g = h) ∧
    rot 0 1 = 1 ∧ rot 1 1 = 2 ∧ rot 2 1 = 3 := by decide +kernel

def site (s : Bool) (g : Q) := s ^^ (y g == 1)
def sec (s : Bool) : Q := if s then 2 else 0
def powI (n : Fin 4) : Q := if n = 0 then 0 else if n = 1 then 1 else if n = 2 then 4 else 5
def localI (s : Bool) (g : Q) : Fin 4 :=
  let v := mul (mul (if site s g then 6 else 0) g) (sec s)
  ⟨(2*(v.val/4)+x v)%4,Nat.mod_lt _ (by decide)⟩
theorem cosets : (∀ s g, mul g (sec s) = mul (sec (site s g)) (powI (localI s g))) ∧
    (∀ s a b, site (site s b) a = site s (mul a b)) ∧
    (∀ g, site false g = false ↔ ∃ n, g = powI n) := by decide +kernel

def bulk (t : Bool) := if t then twist else zero
def alpha (t : Bool) (l : I) (a b c : Q) :=
  if t then c3 (rot l a) (rot l b) (rot l c) else 0
theorem wall_input (t : Bool) (l : I) (d : G) (hd : Central d)
    (odd : aa d = 1) (i : Fin 4) (a b c : Q) :
    -4 * slide (bulk t) d i (rot l a) (rot l b) (rot l c) = 2 * (alpha t l a b c : Rat) := by
  cases t
  · simp [bulk,zero,slide,alpha]; grind
  · simp only [bulk,ite_true,response d hd i,odd,alpha,beta]
    unfold ObeliskV6.Bridges.QuaternionClass.half
    grind

-- The second summand changes only the common gauge, on both sites.
def common (l : I) (a b : Q) : Nat :=
  Circuit.Routes.bit (if l = 0 then 0 else if l = 1 then maskAt 0 0 2 else maskAt 2 2 1) a b
def B (t : Bool) (l : I) (s : Bool) (a b : Q) : Nat :=
  if t then 2*((s.toNat*x a*x b + common l a b)%2) else 0

-- Groupoid differential dB = 2 alpha modulo four.
theorem decoration : ∀ l s a b c,
    (B true l s b c + B true l s a (mul b c))%4 =
    (B true l s (mul a b) c + B true l (site s c) a b + 2*alpha true l a b c)%4 := by
  decide +kernel

def factor (t e : Bool) (a b : Q) : Nat := 2*t.toNat*e.toNat*x a*x b
theorem multiplier : ∀ t l s e a b,
    B t l (s ^^ e) a b %4 = (B t l s a b + factor t e a b)%4 := by decide +kernel

def shift (a : E) := decide (4 ≤ a.val)
def phase (t : Bool) (a : E) (s : Bool) (g : Q) : Nat :=
  t.toNat*(shift a).toNat*x g + a.val%4 * (localI s g).val
theorem solves : ∀ t a s g h,
    (phase t a (site s h) g + phase t a s h)%4 =
    (phase t a s (mul g h) + factor t (shift a) g h)%4 := by decide +kernel

theorem loop_product : ∀ t a b,
    shift (prod t a b) = (shift a ^^ shift b) ∧
    (phase t a false 1 + phase t b (shift a) 1)%4 =
      phase t (prod t a b) false 1 %4 := by decide +kernel

#print axioms axes
#print axioms cosets
#print axioms wall_input
#print axioms decoration
#print axioms multiplier
#print axioms solves
#print axioms loop_product
end TwistStudy.Memory
