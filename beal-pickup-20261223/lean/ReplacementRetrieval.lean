import Init
set_option maxRecDepth 100000
/-!
Joint primitive closure, lane claude/charming-lamport-jwhw0a (1 January 2027): the finite algebraic
core of "replacement is not retrieval", checked by the kernel.
Charge algebra on four generators x y z w (bit 0..3 of an index 0..15): e_a e_b = (-1)^beta(a,b) e_(a xor b),
beta(a,b) = sum_{i>j} a_i b_j om(i,j).  x,y anticommute; z,w anticommute; the cross matrix
M = (M11 M12 / M21 M22) = bits 0..3 of m gives om(z,x)=M11, om(w,x)=M12, om(z,y)=M21, om(w,y)=M22.
U = a x + b y and V = c z + d w with signs from the bits of s (unnormalized: U^2 = V^2 = 2).
-/
namespace ReplacementRetrieval

abbrev El := List Int

def om (m i j : Nat) : Bool :=
  if i = 1 ∧ j = 0 then true else if i = 3 ∧ j = 2 then true
  else if i = 2 ∧ j = 0 then m.testBit 0 else if i = 3 ∧ j = 0 then m.testBit 1
  else if i = 2 ∧ j = 1 then m.testBit 2 else if i = 3 ∧ j = 1 then m.testBit 3 else false

def beta (m a b : Nat) : Bool :=
  (List.range 4).foldl (fun acc i =>
    (List.range i).foldl (fun acc2 j => Bool.xor acc2 (a.testBit i && b.testBit j && om m i j)) acc) false

def coeff (x : El) (k : Nat) : Int := x.getD k 0

def mul (m : Nat) (x y : El) : El :=
  (List.range 16).map fun c =>
    (List.range 16).foldl (fun acc a =>
      acc + (if beta m a (a ^^^ c) then -1 else 1) * coeff x a * coeff y (a ^^^ c)) 0

def sgn (b : Bool) : Int := if b then -1 else 1
def U (s : Nat) : El := (List.range 16).map fun k => if k = 1 then sgn (s.testBit 0) else if k = 2 then sgn (s.testBit 1) else 0
def V (s : Nat) : El := (List.range 16).map fun k => if k = 4 then sgn (s.testBit 2) else if k = 8 then sgn (s.testBit 3) else 0
def Uneg (s : Nat) : El := (U s).map (fun v => -v)

/-- the sign (-1)^M_ij carried by each of the four grades x+z (5), x+w (9), y+z (6), y+w (10) -/
def gradeSign (m k : Nat) : Int :=
  if k = 5 then sgn (m.testBit 0) else if k = 9 then sgn (m.testBit 1)
  else if k = 6 then sgn (m.testBit 2) else if k = 10 then sgn (m.testBit 3) else 1

/-- coefficient law on all 16 grades, and the support of UV is exactly the four cross grades -/
def lawHolds (m : Nat) (uv vu : El) : Bool :=
  (List.range 16).all fun k =>
    coeff uv k == gradeSign m k * coeff vu k &&
    ((coeff uv k != 0) == (k == 5 || k == 9 || k == 6 || k == 10))

theorem cross_law : ∀ m : Fin 16, ∀ s : Fin 16,
    lawHolds m.val (mul m.val (U s.val) (V s.val)) (mul m.val (V s.val) (U s.val)) = true := by
  decide +kernel

/-- all-one: the two orders are literally opposite (the order is one sign); all-zero: literally equal -/
theorem all_one_opposite : ∀ s : Fin 16,
    mul 15 (U s.val) (V s.val) = (mul 15 (V s.val) (U s.val)).map (fun v => -v) := by decide +kernel
theorem all_zero_equal : ∀ s : Fin 16,
    mul 0 (U s.val) (V s.val) = mul 0 (V s.val) (U s.val) := by decide +kernel

/-- the opposite signed action word: negating both coefficients of U negates every product -/
theorem opposite_word : ∀ m : Fin 16, ∀ s : Fin 16,
    mul m.val (Uneg s.val) (V s.val) = (mul m.val (U s.val) (V s.val)).map (fun v => -v) := by decide +kernel

/-- the letters square to the positive scalar 2 (inserting U U changes no literal class) -/
theorem squares : ∀ m : Fin 16, ∀ s : Fin 16,
    mul m.val (U s.val) (U s.val) = (List.range 16).map (fun k => if k = 0 then 2 else 0) := by decide +kernel

end ReplacementRetrieval
#print axioms ReplacementRetrieval.cross_law
#print axioms ReplacementRetrieval.all_one_opposite
