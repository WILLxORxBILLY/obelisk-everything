import Std

/- Kernels for the five-port experiment. No group relations assumed in the cost lemma. -/
namespace Five
def pm (x : Bool) : Int := if x then 1 else -1

def pairs (a b c d e : Int) : Int :=
  a*(b+c+d+e) + b*(c+d+e) + c*(d+e) + d*e

theorem parity : ∀ a b c d e : Bool,
    -2 ≤ pairs (pm a) (pm b) (pm c) (pm d) (pm e) := by decide

-- A mixture of deterministic tables, with arbitrary nonnegative integer weights.
def score (s : (Nat × Bool × Bool × Bool × Bool × Bool)) : Int :=
  match s with
  | (n,a,b,c,d,e) => (n : Int) * pairs (pm a) (pm b) (pm c) (pm d) (pm e)

abbrev Atom := Nat × Bool × Bool × Bool × Bool × Bool

theorem weighted (rows : List Atom) :
    -2 * ((rows.map (fun r => (r.1 : Int))).sum) ≤ (rows.map score).sum := by
  induction rows with
  | nil => simp
  | cons r tail ih =>
    obtain ⟨n,a,b,c,d,e⟩ := r
    have h := Int.mul_le_mul_of_nonneg_left (parity a b c d e) (Int.natCast_nonneg n)
    simp only [List.map_cons, List.sum_cons, score, Int.mul_add]
    rw [Int.mul_comm (-2) (n : Int)]
    exact Int.add_le_add h ih

theorem noNegativeQuarter (rows : List Atom)
    (pos : 0 < (rows.map (fun r => (r.1 : Int))).sum) :
    4 * (rows.map score).sum ≠ -10 * (rows.map (fun r => (r.1 : Int))).sum := by
  have := weighted rows
  omega

-- Response function. Moving a stored pattern permutes the answers.
variable {X A G : Type}
def viewAfter (step : X → A → X) (read : X → Bool) (x : X) (w : List A) :=
  read (w.foldl step x)

theorem translate (step : X → A → X) (read : X → Bool) (x : X)
    (u v : List A) :
    viewAfter step read (u.foldl step x) v = viewAfter step read x (u ++ v) := by
  simp [viewAfter, List.foldl_append]

-- If two paths give the same observed address, a common physical rewind of
-- the first followed by the second has perfect echo. The rewind need not
-- be exposed as an inverse letter.
theorem descend (run : X → List A → X) (read : X → Bool)
    (address : List A → G) (x : X)
    (back : List A → List A) (undo : ∀ u, run (run x u) (back u) = x)
    (echo : ∀ u v, address u = address v →
      read (run x u) = read (run (run (run x u) (back u)) v))
    (u v : List A) (same : address u = address v) :
    read (run x u) = read (run x v) := by
  simpa only [undo] using echo u v same

-- Boolean frame with two orthogonal symplectic pairs.
abbrev Port := Bool × Bool × Bool × Bool
def add (x y : Port) : Port :=
 (xor x.1 y.1, xor x.2.1 y.2.1, xor x.2.2.1 y.2.2.1, xor x.2.2.2 y.2.2.2)
def B (x y : Port) : Bool :=
 xor (xor (x.1 && y.2.1) (x.2.1 && y.1))
     (xor (x.2.2.1 && y.2.2.2) (x.2.2.2 && y.2.2.1))
def T (x y : Port) := if B x y then add x y else y
def v : Fin 5 → Port
 | 0 => (true,false,false,false)
 | 1 => (false,true,false,false)
 | 2 => (true,true,true,false)
 | 3 => (true,true,false,true)
 | 4 => (true,true,true,true)
def swap (i j k : Fin 5) := if k = i then j else if k = j then i else k

theorem frame : ∀ i j : Fin 5, B (v i) (v j) = decide (i ≠ j) := by decide
set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem exchange : ∀ i j k : Fin 5,
    T (add (v i) (v j)) (v k) = v (swap i j k) := by decide

#print axioms parity
#print axioms weighted
#print axioms noNegativeQuarter
#print axioms translate
#print axioms descend
#print axioms frame
#print axioms exchange
end Five
