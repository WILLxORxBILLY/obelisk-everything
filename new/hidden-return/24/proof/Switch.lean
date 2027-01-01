import Std
set_option autoImplicit false
namespace Switch

-- Words here are stored newest first. These are the unscaled shear columns.
abbrev V := Nat × Nat
def turn (b : Bool) (v : V) : V :=
  if b then (v.1,v.1+v.2) else (v.1+v.2,v.2)

def point : List Bool → V
  | [] => (1,0)
  | b :: w => turn b (point w)

theorem pos (w : List Bool) : 0 < (point w).1 := by
  induction w with
  | nil => decide
  | cons b w ih => cases b <;> simp [point,turn] <;> omega

theorem recover (b : Bool) (w : List Bool) :
    decide ((point (b :: w)).1 ≤ (point (b :: w)).2) = b := by
  have := pos w
  cases b <;> simp [point,turn] <;> omega

theorem cancel (b : Bool) (x y : V) (h : turn b x = turn b y) : x = y := by
  cases x; cases y; cases b <;> simp [turn] at * <;> omega

theorem distinct (u v : List Bool) (n : u.length = v.length) (e : point u = point v) :
    u = v := by
  induction u generalizing v with
  | nil => simpa using n.symm
  | cons b u ih =>
    cases v with
    | nil => simp at n
    | cons c v =>
      have t : b = c := by rw [← recover b u, ← recover c v, e]
      subst c
      exact congrArg (List.cons b) (ih v (by simpa using n) (cancel b _ _ e))

-- Signed excess of B in a block comparison whose mismatches alternate.
inductive Alternates : Bool → List Int → Prop where
  | empty (b) : Alternates b []
  | same {b w} : Alternates b w → Alternates b (0::w)
  | plus {w} : Alternates false w → Alternates true (1::w)
  | minus {w} : Alternates true w → Alternates false ((-1)::w)
theorem balance {w : List Int} {b : Bool} (h : Alternates b w) :
    (if b then 0 else -1 : Int) ≤ w.sum ∧ w.sum ≤ (if b then 1 else 0 : Int) := by
  induction h with
  | empty b => cases b <;> decide
  | same _ ih => simpa using ih
  | plus _ ih | minus _ ih => simp at *; omega

-- Crossed positive slopes contradict the two supporting inequalities.
theorem crossed (r s f g : Int) (a : s < r) (b : f < g) :
    (1+f*r)*(1+g*s) < (1+f*s)*(1+g*r) := by
  have h := Int.mul_pos (show 0 < r-s by omega) (show 0 < g-f by omega)
  have t : (1+f*s)*(1+g*r)-(1+f*r)*(1+g*s) = (r-s)*(g-f) := by grind
  omega

-- Constant counts on q+1 consecutive windows force a square.
def count (w : Nat → Nat) (i q : Nat) := (List.range q).foldr (fun j n => w (i+j)+n) 0
theorem slide (w : Nat → Nat) (i q : Nat) :
    count w i q + w (i+q) = w i + count w (i+1) q := by
  induction q with
  | zero => simp [count]
  | succ q ih =>
    have add (j : Nat) : count w j (q+1) = count w j q + w (j+q) := by
      simp only [count,List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil]
      induction List.range q with
      | nil => simp
      | cons a l hh => simp only [List.foldr_cons];omega
    rw [add,add]
    rw [show i+1+q = i+(q+1) by omega]
    omega

theorem square (w : Nat → Nat) (q p : Nat)
    (h : ∀ i, i ≤ q → count w i q = p) (i : Nat) (hi : i < q) :
    w (i+q) = w i := by
  have e := slide w i q
  rw [h i (by omega), h (i+1) (by omega)] at e
  omega

-- Integer form of 0 <= 1-r <= 4d from r+s >= 1-d and s <= 3d.
theorem squeeze (r s d unit : Nat) (h : unit ≤ r+s+d) (k : s ≤ 3*d) :
    unit ≤ r+4*d := by omega

#print axioms pos
#print axioms recover
#print axioms cancel
#print axioms distinct
#print axioms balance
#print axioms crossed
#print axioms slide
#print axioms square
#print axioms squeeze
end Switch
namespace Switch
variable {X : Type}
/-- In the return proof, equal ranges give Q T = T. Factoring through T gives Q T = Q. -/
theorem same_projection (T Q S : X → X)
    (pt : ∀ x, T (T x) = T x) (pq : ∀ x, Q (Q x) = Q x)
    (fact : ∀ x, Q x = S (T x)) (onto : ∀ x, ∃ y, Q y = T x) : Q = T := by
  funext x
  obtain ⟨y,h⟩ := onto x
  calc
    Q x = S (T x) := fact x
    _ = S (T (T x)) := by rw [pt]
    _ = Q (T x) := (fact _).symm
    _ = Q (Q y) := by rw [h]
    _ = Q y := pq y
    _ = T x := h

/-- Algebraic forward stability on the tuple, once secured, propagates to every power. -/
theorem preserve (F : X → X) (V : X → Prop)
    (step : ∀ x, V x → V (F x)) (x : X) (hx : V x) (n : Nat) :
    V (Nat.repeat F n x) := by
  induction n with
  | zero => exact hx
  | succ n ih => exact step _ ih

/-- Boundary gain identity for integer shear blocks. -/
theorem gain (a b c d x y u v : Int) :
    u*(d*x+b*y)+v*(c*x+a*y)-(u*(a*x+b*y)+v*(c*x+d*y)) =
    (d-a)*(u*x-v*y) := by grind

theorem uniform_gap (p q u v err : Int)
    (a : p-u ≤ err) (b : v-q ≤ err) (e : u = v) : p-q ≤ 2*err := by omega

#print axioms same_projection
#print axioms preserve
#print axioms gain
#print axioms uniform_gap
end Switch
