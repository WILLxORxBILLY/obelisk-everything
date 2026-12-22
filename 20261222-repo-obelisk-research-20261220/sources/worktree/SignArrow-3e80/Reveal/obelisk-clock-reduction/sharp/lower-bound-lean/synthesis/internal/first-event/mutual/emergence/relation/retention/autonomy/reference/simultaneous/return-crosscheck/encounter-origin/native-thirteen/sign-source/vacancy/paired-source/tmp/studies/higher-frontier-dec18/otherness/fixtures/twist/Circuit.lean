import Exchange

/-! The fixed-side program from the restored-field session, strict.word.
A=1, B=2, C=3. Histories act by right multiplication, in execution order. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Circuit
set_option maxHeartbeats 80000000
set_option maxRecDepth 8000

abbrev V := Fin 4
abbrev State := V × V × V × V
def xor (p q : V) : V := ⟨(p.val ^^^ q.val) % 4, Nat.mod_lt _ (by decide)⟩
def F (p q : V) : V :=
  if p = 0 ∨ q = 0 then 0 else if p = q then p else xor p q

inductive Op where
  | xrd | xry | rxd | rxy | dxy | dry
open Op

def step (s : State) (op : Op) : State :=
  let (x,r,d,y) := s
  match op with
  | xrd => (xor x (F r d),r,d,y)
  | xry => (xor x (F r y),r,d,y)
  | rxd => (x,xor r (F x d),d,y)
  | rxy => (x,xor r (F x y),d,y)
  | dxy => (x,r,xor d (F x y),y)
  | dry => (x,r,xor d (F r y),y)

def word : List Op :=
  [dry, rxy, xrd, rxd, dxy, rxy, rxd, xrd, dry, dxy, xrd, rxy, rxd, xrd, dry,
   rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd,
   dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, xrd, rxd, rxy, dxy, rxd,
   xrd, rxy, dry, xrd, rxy, rxd, dry, xrd, dxy, dry, dxy, xrd, rxy, rxd, xrd,
   dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd,
   xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dxy, rxy, xrd, dry,
   dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy,
   dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry,
   rxy, xrd, rxy, xrd, dry, rxd, rxy, xrd, dry, dxy, xrd, dry, xry, rxd, xrd,
   dxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd,
   dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd,
   xrd, dry, rxy, dxy, xrd, rxd, xry, dry, rxd, dxy, rxy, rxd, xrd, rxy, dry,
   xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy,
   dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry,
   xrd, rxd, rxy, dxy, rxd, xrd, dxy, dry, xry, xrd, rxd, dry, xry, xrd, rxy,
   dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry,
   rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd,
   dry, xrd, xry, dxy, xrd, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy,
   xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry,
   dxy, xrd, rxy, rxd, xrd, dry, rxy, xrd, dxy, dry, rxd, xrd, dxy, rxy, xry,
   rxd, xry, xrd, rxd, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd,
   rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy,
   xrd, rxy, rxd, xrd, dry, rxy, rxd, xrd, xry, rxd, xry, rxy, dxy, xry, rxy]

def S (y : V) (x r : V) : V × V :=
  (if y = 0 then x else F y x, xor r (if x = y then y else 0))

theorem restored : word.length = 345 ∧ ∀ x r d y : V,
    word.foldl step (x,r,d,y) = ((S y x r).1, (S y x r).2, d, y) := by
  decide +kernel

def enc (g : G) : V × V :=
  [(0,0),(1,0),(3,3),(2,2),(0,1),(1,1),(3,2),(2,3),
   (1,3),(0,2),(2,0),(3,0),(1,2),(0,3),(2,1),(3,1)][g.val]!

def m (x : V) : V := if x = 2 ∨ x = 3 then 1 else 0

theorem faithful :
    (∀ g h, enc g = enc h → g = h) ∧ (∀ x r, ∃ g, enc g = (x,r)) ∧
    ∀ g, let (x,r) := enc g
         enc (gmul g a) = (x, xor (xor (xor r 2) (m x)) (m r)) ∧
         enc (gmul g b) = (xor x 2, xor r (m x)) ∧
         enc (gmul g c) = (xor x 3, xor (xor r (m x)) (if x = 1 ∨ x = 2 then 1 else 0)) ∧
         enc (gmul g z) = (x, xor r 1) ∧ S 1 x r = enc (U g) := by decide +kernel

def start (g : G) (d : V) : State := ((enc g).1, (enc g).2, d, 1)
theorem implements (g : G) (d : V) : word.foldl step (start g d) = start (U g) d := by
  have h : S 1 (enc g).1 (enc g).2 = enc (U g) := (faithful.2.2 g).2.2.2.2
  unfold start
  rw [restored.2, h]

-- Full basis histories of any circuit, including all borrowed registers.
def trace (_device : Device) (s : State) : List Op → List State
  | [] => [s]
  | op :: ops => s :: trace _device (step s op) ops

theorem same_writes (s : State) (ops : List Op) :
    trace untwisted s ops = trace twisted s ops := by
  induction ops generalizing s with
  | nil => rfl
  | cons op ops ih => simp only [trace, ih]

theorem real_control (d : V) : word.foldl step (start tt d) = start (gmul z tt) d ∧
    trace untwisted (start tt d) word = trace twisted (start tt d) word :=
  ⟨by rw [implements, show U tt = gmul z tt by decide], same_writes _ _⟩

#print axioms restored
#print axioms faithful
#print axioms implements
#print axioms real_control
end TwistStudy.Circuit
