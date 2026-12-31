import Std
namespace Pool
variable {V I : Type} (o : V) (add : V → V → V) (b : V → V → Bool)
def total (f : I → V) : List I → V
  | [] => o
  | i :: is => add (f i) (total f is)
variable (z : ∀ x, b x o = false) (sym : ∀ x y, b x y = b y x)
  (lin : ∀ x y w, b x (add y w) = (b x y ^^ b x w))
include z lin in
theorem linear (f g : I → V) (u v : V) (h : ∀ i, b u (f i) = b v (g i))
    (l : List I) : b u (total o add f l) = b v (total o add g l) := by
  induction l with
  | nil => simp [total,z]
  | cons i is ih => simp only [total,lin,h,ih]

include z sym lin in
theorem gram (f g : I → V) (h : ∀ i j, b (f i) (f j) = b (g i) (g j)) :
    ∀ u v : List I, b (total o add f u) (total o add f v) =
      b (total o add g u) (total o add g v) := by
  intro u v
  apply linear o add b z lin
  intro i
  rw [sym _ (f i), sym _ (g i)]
  exact linear o add b z lin f g (f i) (g i) (h i) u

def supply (f : I → V) (p : V) : Option I → V
  | none => p
  | some i => f i

-- Even every pairwise comparison of arbitrarily many XORs is blind if
-- the single returned vector agrees against every old operand.
include z sym lin in
theorem oneReturn (alt : ∀ x, b x x = false) (f : I → V) (p q : V) :
    (∀ i, b p (f i) = b q (f i)) ↔
    ∀ u v : List (Option I),
      b (total o add (supply f p) u) (total o add (supply f p) v) =
      b (total o add (supply f q) u) (total o add (supply f q) v) := by
  constructor
  · intro h
    apply gram o add b z sym lin
    intro i j
    cases i <;> cases j <;> simp only [supply]
    · rw [alt,alt]
    · apply h
    · rw [sym _ p,sym _ q]; apply h
  · intro h i
    have e := h [none] [some i]
    have left (x y : V) : b (add x o) y = b x y := by
      rw [sym, lin,z, sym y x]; simp
    simp only [total,supply,left,lin,z,Bool.xor_false] at e
    exact e

-- Every Boolean coefficient on the three-operand local plane has four monomials.
theorem expansion (f : Bool → Bool → Bool) (h k : Bool) :
    f h k = (f false false ^^ (h && (f true false ^^ f false false)) ^^
      (k && (f false true ^^ f false false)) ^^
      ((h && k) && (f true true ^^ f true false ^^ f false true ^^ f false false))) := by
  cases h <;> cases k <;> simp <;> generalize f false false = a <;>
    generalize f false true = d <;> generalize f true false = c <;>
    generalize f true true = e <;> revert a d c e <;> decide

def xorAll (v : List Nat) := v.foldl (· ^^^ ·) 0
def bits (m : Nat) (x : Nat) := ((List.range 8).filter fun i => (m &&& x).testBit i).length % 2
def apply (J : List Nat) (x : Nat) :=
  xorAll (((J.zip (List.range J.length)).filter fun p => x.testBit p.2).map Prod.fst)
def delta (J : List Nat) (a x : Nat) := a * bits (apply J a) x
def decision (J F : List Nat) :=
  let y := 7 ^^^ delta J 32 7
  let d := F.map fun v => delta J v 7
  let s := xorAll d
  let c := xorAll (d.map fun v => delta J v y)
  (y, s, c, bits (apply J 7) (delta J s c))
def six := [36,20,11,4,2,1]
def eight := [22,41,73,134,97,146,148,104]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 6000000 in
theorem fixtures :
    decision six [1,2,4,8,16,32] = (39,59,58,1) ∧
    decision six [14,13,11,7,16,32] = (39,59,48,0) ∧
    decision eight [1,2,4,8,16,32,64,128] = (39,118,100,1) ∧
    decision eight [14,13,11,7,16,32,64,128] = (39,118,109,0) := by decide +kernel
#print axioms linear
#print axioms gram
#print axioms oneReturn
#print axioms expansion
#print axioms fixtures
end Pool
