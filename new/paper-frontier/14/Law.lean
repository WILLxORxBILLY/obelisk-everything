import Std
namespace Contact
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 10000000

-- n = half dimension, r = available central dimensions, b triangular blocks,
-- c two-color blocks, m edges in the inconsistent circuit, z odd blocks.
theorem budget (n r b c m z : Nat)
    (space : r + b + c ≤ n)
    (rank : m ≤ r + 2*b + c + 1)
    (sizes : 3*b + 2*c ≤ m) (odd : z ≤ b)
    (paired : (m + z) % 2 = 0) :
    2*m + 2*z ≤ 8*((n+1)/2) := by omega

-- A fixed sequence of positive updates commuting with the tagged axes.
def accumulated (x : Bool) (a : List Bool) := a.foldl (fun s b => s ^^ b) x
theorem transport (x : Bool) (a : List Bool) :
    accumulated x a = (x ^^ accumulated false a) := by
  induction a generalizing x with
  | nil => simp [accumulated]
  | cons h t ih =>
    change accumulated (x ^^ h) t = (x ^^ accumulated (false ^^ h) t)
    rw [ih (x ^^ h),ih (false ^^ h)]
    cases x <;> cases h <;> simp

theorem returned (x : Bool) (a : List Bool) :
    (x ^^ accumulated x a) = accumulated false a := by
  rw [transport x]; cases x <;> simp

-- A complementary sign cannot be recovered by repeated grade-only reads.
theorem noDecoder {α : Type} (see : Bool → α) (blind : see false = see true) :
    ¬ ∃ f : α → Bool, ∀ x, f (see x) = x := by
  rintro ⟨f,h⟩
  have hh := h false
  rw [blind,h true] at hh
  contradiction

-- Discrete area. Nonzero edge flow is impossible after one odd twist.
def carry (xs : List Bool) (u : Int) := xs.foldl (fun a b => if b then -a else a) u
theorem winding (xs : List Bool) (u : Int) :
    carry xs u = if accumulated false xs then -u else u := by
  induction xs generalizing u with
  | nil => simp [carry,accumulated]
  | cons h t ih =>
    change carry t (if h then -u else u) = if accumulated (false ^^ h) t then -u else u
    rw [ih,transport (false ^^ h)]
    cases h <;> cases v : accumulated false t <;> simp
theorem blocked (xs : List Bool) (u : Int) (closed : carry xs u = u)
    (odd : accumulated false xs = true) : u = 0 := by
  rw [winding,odd] at closed
  simp at closed
  omega

-- Ordered monomials, no normalization. Check the 20-letter table directly.
abbrev Term := Nat × Int
def ins (x : Term) : List Term → List Term
  | [] => [x]
  | h::t => if h.1 = x.1 then
              if h.2+x.2 = 0 then t else (h.1,h.2+x.2)::t
            else h :: ins x t
def parity6 (u : Nat) := ((u%2 + u/2%2 + u/4%2 + u/8%2 + u/16%2 + u/32%2)%2 == 1)
def step (g : List Nat) (u : List Term) (j : Nat) : List Term :=
  u.foldl (fun acc x => [2*j,2*j+1].foldl (fun out i =>
    let neg := parity6 ((x.1 &&& (g.getD i 0)) >>> (i+1))
    ins (x.1 ^^^ (1 <<< i),if neg then -x.2 else x.2) out) acc) []
def expand (g w : List Nat) := w.foldl (step g) [(0,1)]
def witness := [0,1,0,1,2,0,1,0,1,2,0,1,0,1,2,0,1,0,1,2]
theorem twenty : expand [62,21,11,5,35,17] witness = [(0,-1024)] ∧
    witness.foldl (fun p i => p ^^^ (1 <<< i)) 0 = (0 : Nat) := by decide +kernel

#print axioms budget
#print axioms returned
#print axioms noDecoder
#print axioms blocked
#print axioms twenty
end Contact
