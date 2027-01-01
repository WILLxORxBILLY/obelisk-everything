import Std
/-!
  Blueprint 29, local residue of three connected alternating streams.
  Only the bundled Lean library is used. The two ordered contacts are AB
  followed by BC, with B at the centre. Variables with subscript 0 count
  unmarked letters before the first contact, subscript 1 in the gap.
-/
namespace Contrast

def eps (n : Nat) : Int := if n % 2 = 0 then 1 else -1
def equal (x y : Nat) : Int := if x % 2 = y % 2 then 1 else 0

theorem product_sign (x y : Nat) : eps x * eps y = eps (x+y) := by
  unfold eps
  split <;> split <;> split <;> omega

theorem filter (x y : Nat) : 2 * equal x y = 1 + eps (x+y) := by
  unfold equal eps
  split <;> split <;> omega

theorem marked_parity (a₀ b₀ c₀ b₁ c₁ : Nat) :
    eps (a₀ + b₀) * eps (c₀ + c₁ + (b₀ + b₁ + 1))
      = - eps (a₀ + c₀ + b₁ + c₁) := by
  rw [product_sign]
  unfold eps
  split <;> split <;> omega

theorem product4 (x y : Int) : 4*(x*y) = 2*x*(2*y) := by grind

theorem tree_character (a₀ b₀ c₀ b₁ c₁ : Nat) :
    4 * (equal a₀ b₀ * equal (c₀+c₁) (b₀+b₁+1)) =
      1 + eps (a₀+b₀) + eps (c₀+c₁+(b₀+b₁+1)) - eps (a₀+c₀+b₁+c₁) := by
  rw [product4, filter, filter]
  have h := marked_parity a₀ b₀ c₀ b₁ c₁
  grind

theorem joint_character (a₀ b₀ c₀ : Nat) :
    4 * (equal a₀ b₀ * equal c₀ b₀) =
      1 + eps (a₀+b₀) + eps (c₀+b₀) + eps (a₀+c₀) := by
  rw [product4, filter, filter]
  have h : eps (a₀+b₀) * eps (c₀+b₀) = eps (a₀+c₀) := by
    rw [product_sign]
    unfold eps
    split <;> split <;> omega
  grind

namespace Polynomial
open Lean.Grind
variable {R : Type} [CommRing R]
/-- h_n(x,z) = x^n + x^(n-1) z + ... + z^n. -/
def h2 (x z : R) : Nat → R
  | 0 => 1
  | n+1 => x^(n+1) + z * h2 x z n

/-- Complete homogeneous sum over three successive stretches. -/
def h3 (x y z : R) : Nat → R
  | 0 => 1
  | n+1 => h2 x y (n+1) + z * h3 x y z n

theorem two_tel (x y : R) (n : Nat) :
    (x-y)*h2 x y n = x^(n+1) - y^(n+1) := by
  induction n with
  | zero => simp [h2,Semiring.pow_one] <;> grind
  | succ n ih =>
    rw [h2, Semiring.pow_succ x (n+1), Semiring.pow_succ y (n+1)]
    grind

theorem three_tel (x y z : R) (n : Nat) :
    (x-y)*h3 x y z n = h2 x z (n+1) - h2 y z (n+1) := by
  induction n with
  | zero => simp [h2,h3,Semiring.pow_one] <;> grind
  | succ n ih =>
    rw [h3, h2.eq_2 x z (n+1), h2.eq_2 y z (n+1)]
    have hh := two_tel x y (n+1)
    rw [show ∀ u v w : R, u*(v+z*w) = u*v+z*(u*w) by intros;grind, hh, ih]
    grind

theorem scale (x y c : R) (n : Nat) :
    h2 (c*x) (c*y) n = c^n * h2 x y n := by
  induction n with
  | zero => rw [h2, h2, Semiring.pow_zero]; grind
  | succ n ih =>
    rw [h2, h2.eq_2 x y n, ih, CommSemiring.mul_pow, Semiring.pow_succ c n]
    grind

theorem stretch_difference (a b c : R) (n : Nat) :
    h2 ((-a+b-c)-(a+b+c)) ((a-b-c)-(a+b+c)) n =
      (-2)^n * h2 (a+c) (b+c) n := by
  rw [show (-a+b-c)-(a+b+c) = -2 * (a+c) by grind,
      show (a-b-c)-(a+b+c) = -2 * (b+c) by grind, scale]

def regular (r : R) := ∀ u v : R, r*u = r*v → u=v

theorem frob_pair (x z : R) (n : Nat)
    (frob : ∀ a b : R, (a-b)^(n+2) = a^(n+2)-b^(n+2))
    (ok : regular (x-z)) : h2 x z (n+1) = (x-z)^(n+1) := by
  apply ok
  rw [two_tel, ← frob, Semiring.pow_succ (x-z) (n+1)]
  grind

theorem frob_three (x y z : R) (n : Nat)
    (frob : ∀ a b : R, (a-b)^(n+2) = a^(n+2)-b^(n+2))
    (ok₁ : regular (x-z)) (ok₂ : regular (y-z)) (ok₃ : regular (x-y)) :
    h3 x y z n = h2 (x-z) (y-z) n := by
  apply ok₃
  rw [three_tel, frob_pair x z n frob ok₁, frob_pair y z n frob ok₂,
      ← two_tel (x-z) (y-z) n, show x-z-(y-z) = x-y by grind]
end Polynomial

def pas : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => pas n k + pas n (k+1)

def diag (n a b : Nat) : Nat :=
  ((List.range (n+1)).map (fun j => pas j a * pas (n-j) b)).sum

theorem separate_sum (f g : Nat → Nat) (l : List Nat) :
    (l.map (fun j => f j + g j)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => rfl
  | cons h t ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

theorem diag_zero (n a : Nat) : diag (n+1) a 0 = diag n a 0 + pas (n+1) a := by
  unfold diag
  rw [List.range_succ, List.map_append, List.sum_append]
  simp [pas]

theorem diag_step (n a b : Nat) :
    diag (n+1) a (b+1) = diag n a b + diag n a (b+1) := by
  unfold diag
  rw [List.range_succ, List.map_append, List.sum_append]
  simp only [Nat.sub_self, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    pas.eq_2, Nat.mul_zero, Nat.add_zero]
  rw [← separate_sum]
  apply congrArg List.sum
  apply List.map_congr_left
  intro j hj
  have := List.mem_range.mp hj
  rw [show n+1-j = n-j+1 by omega, pas.eq_3, Nat.mul_add]

theorem vandermonde (n a b : Nat) : diag n a b = pas (n+1) (a+b+1) := by
  induction n generalizing b with
  | zero =>
    cases a <;> cases b <;> simp [diag,List.range_succ,pas]
  | succ n ih =>
    cases b with
    | zero => rw [diag_zero, ih, Nat.add_zero, Nat.add_zero, pas.eq_3 (n+1) a, Nat.add_comm]
    | succ b =>
      rw [diag_step, ih, ih, show a+b.succ+1 = a+b+1+1 by omega, pas.eq_3 (n+1) (a+b+1)]

/-- Euclid's divisibility criterion is used only for primes. -/
def euclid (p : Nat) : Prop := ∀ m n, p ∣ m*n → p ∣ m ∨ p ∣ n

theorem point (n k : Nat) : (k+1) * pas (n+1) (k+1) = (n+1) * pas n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [pas]
  | succ n ih =>
    cases k with
    | zero => rw [pas.eq_3 (n+1) 0, pas.eq_1]
              have hs := ih 0
              simp only [pas.eq_1, Nat.zero_add, Nat.one_mul, Nat.mul_one] at *
              omega
    | succ k =>
      have h₀ := ih k
      have h₁ := ih (k+1)
      rw [pas.eq_3 (n+1) (k+1)]
      have hp := pas.eq_3 n k
      grind

theorem interior {p k : Nat} (prime : euclid p) (hk : 0 < k) (h : k < p) :
    p ∣ pas p k := by
  cases p with
  | zero => omega
  | succ n =>
    cases k with
    | zero => omega
    | succ j =>
      have hmul : n+1 ∣ (j+1)*pas (n+1) (j+1) := by
        rw [point]
        exact Nat.dvd_mul_right _ _
      rcases prime _ _ hmul with e | e
      · have := Nat.le_of_dvd hk e
        omega
      · exact e

theorem retarget {a b c : Int} (h : a ∣ b) (e : b = c) : a ∣ c := e ▸ h

theorem even_row {n : Nat} (prime : euclid (n+1)) (j : Nat) (h : 2*j ≤ n) :
    ((n+1 : Nat) : Int) ∣ (pas n (2*j) : Int) - 1 := by
  induction j with
  | zero => simp [pas]
  | succ j ih =>
    have h₁ := interior (k := 2*j+1) prime (by omega) (by omega)
    have h₂ := interior (k := 2*j+2) prime (by omega) (by omega)
    have hsub := Int.dvd_sub (Int.ofNat_dvd.mpr h₂) (Int.ofNat_dvd.mpr h₁)
    rw [pas.eq_3 n (2*j+1),pas.eq_3 n (2*j),Int.natCast_add,Int.natCast_add] at hsub
    have result := Int.dvd_add hsub (ih (by omega))
    rw [show 2*j.succ = 2*j+1+1 by omega]
    apply retarget result
    omega

/-- Pascal row prefix, sum over k < t. -/
def row (n : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => row n t + pas n t

theorem above (n k : Nat) (h : n < k) : pas n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> first | omega | rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => rw [pas.eq_3,ih k (by omega),ih (k+1) (by omega)]

theorem tip (n : Nat) : pas n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pas.eq_3,ih,above n (n+1) (by omega)]

theorem row_step (n t : Nat) : row (n+1) (t+1) = row n (t+1) + row n t := by
  induction t with
  | zero => simp [row,pas]
  | succ t ih =>
    rw [row.eq_2 (n+1) (t+1), ih, pas.eq_3, row.eq_2 n (t+1),row.eq_2 n t]
    omega

theorem full_row (n : Nat) : row n (n+1) = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [row_step,row.eq_2 n (n+1),above n (n+1) (by omega), ih,Nat.pow_succ]
    omega

theorem row_mod {p : Nat} (prime : euclid p) (n : Nat) (h : n+1 ≤ p) :
    (p : Int) ∣ (row p (n+1) : Int) - 1 := by
  induction n with
  | zero => simp [row,pas]
  | succ n ih =>
    have ht := interior (k := n+1) prime (by omega) (by omega)
    have hv := Int.dvd_add (ih (by omega)) (Int.ofNat_dvd.mpr ht)
    rw [row.eq_2 p (n+1),Int.natCast_add]
    apply retarget hv
    omega

theorem pow_two {n : Nat} (prime : euclid (n+3)) :
    ((n+3 : Nat) : Int) ∣ (2 : Int)^(n+2) - 1 := by
  have hm := row_mod prime (n+2) (by omega)
  have hf := full_row (n+3)
  rw [row.eq_2 (n+3) (n+3),tip,Nat.pow_succ] at hf
  have hv : n+3 ∣ 2*(2^(n+2)-1) := by
    apply Int.ofNat_dvd.mp
    have hpos : 0 < (2 : Nat)^(n+2) := Nat.pow_pos (by decide)
    change ((n+3 : Nat) : Int) ∣ (row (n+3) (n+3) : Int) - 1 at hm
    rw [Int.natCast_mul, Int.natCast_sub hpos]
    simp only [Int.natCast_one]
    change ((n+3 : Nat) : Int) ∣ (2 : Int) * (((2^(n+2)) : Nat) - (1 : Int))
    apply retarget hm
    omega
  have hr : n+3 ∣ (2^(n+2)-1) := by
    rcases prime _ _ hv with h | h
    · have := Nat.le_of_dvd (by decide : 0 < 2) h
      omega
    · exact h
  have hcast := Int.ofNat_dvd.mpr hr
  rw [Int.natCast_sub (by exact Nat.pow_pos (by decide)), Int.natCast_pow] at hcast
  simpa using hcast

theorem neg_pow (n : Nat) : (-2 : Int)^n = eps n * 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Int.pow_succ, ih, Int.pow_succ, ← product_sign n 1]
    have h : eps 1 = -1 := rfl
    rw [h]
    grind

/-- For p=n+3 odd prime and a,b,c odd > 1 summing to p+2, the ordinary
    coefficient of h_(p-2)(A+C,B+C), scaled by 2·(-2)^(p-2), is -1 mod p. -/
theorem residue {n a b c : Nat} (prime : euclid (n+3))
    (ha : a > 1) (hb : b > 1) (hc : c > 1)
    (oa : a%2 = 1) (ob : b%2 = 1) (oc : c%2 = 1)
    (budget : a+b+c = (n+3)+2) :
    ((n+3 : Nat) : Int) ∣
      2 * ((-2 : Int)^(n+1) * diag (n+1) (a-1) (b-2)) + 1 := by
  rw [vandermonde]
  let j := ((a-1)+(b-2)+1)/2
  have he : a-1+(b-2)+1 = 2*j := by unfold j; omega
  rw [he,neg_pow,show eps (n+1) = -1 by unfold eps; split <;> omega]
  have hp := pow_two prime
  have hx := even_row (n := n+2) prime j (by omega)
  have hz := Int.dvd_add (Int.dvd_mul_of_dvd_left (c := (pas (n+2) (2*j) : Int)) hp) hx
  apply retarget (Int.dvd_neg.mpr hz)
  rw [Int.pow_succ 2 (n+1)]
  grind

/-- Transfer from the three vanishing terms and the signed diagonal. -/
theorem tree_residue (p ordered constant left right coeff : Int)
    (decomp : 4*ordered = constant + left + right - coeff)
    (h₀ : p ∣ constant) (h₁ : p ∣ left) (h₂ : p ∣ right)
    (diagResidue : p ∣ 2*coeff + 1) : p ∣ 8*ordered - 1 := by
  have ht := Int.dvd_add (Int.dvd_add h₀ h₁) h₂
  have h := Int.dvd_sub (Int.dvd_add ht ht) diagResidue
  apply retarget h
  omega

theorem six_orders (p j x₁ x₂ x₃ x₄ x₅ x₆ : Int) (hj : p ∣ j)
    (h₁ : p ∣ 8*x₁-1) (h₂ : p ∣ 8*x₂-1) (h₃ : p ∣ 8*x₃-1)
    (h₄ : p ∣ 8*x₄-1) (h₅ : p ∣ 8*x₅-1) (h₆ : p ∣ 8*x₆-1) :
    p ∣ 8*(2*j+x₁+x₂+x₃+x₄+x₅+x₆)-6 := by
  have base := Int.dvd_mul_of_dvd_right (b := 16) hj
  apply retarget (Int.dvd_add (Int.dvd_add (Int.dvd_add (Int.dvd_add
    (Int.dvd_add (Int.dvd_add base h₁) h₂) h₃) h₄) h₅) h₆)
  omega

/-- Exhaustive extension count for odd stream lengths a+1, b, c+1.
    The a,c leaf counts and the b centre count are remaining multiplicities
    after merging the contacts. The mode requests no more marks (0),
    a BC mark (1), AB then BC marks (2), or one common mark (3).
    The number of earlier A tokens has the parity of a, and similarly for C.
    Earlier B tokens have the opposite parity to b. -/
def walk : Nat → Nat → Nat → Nat → Nat → Nat
  | 0, a, b, c, m => if a+b+c+m = 0 then 1 else 0
  | t+1,a,b,c,m =>
    (if a = 0 then 0 else walk t (a-1) b c m) +
    (if c = 0 then 0 else walk t a b (c-1) m) +
    (if b = 0 then 0 else
      walk t a (b-1) c m +
      match m with
      | 1 => if c%2 = (b+1)%2 then walk t a (b-1) c 0 else 0
      | 2 => if a%2 = (b+1)%2 then walk t a (b-1) c 1 else 0
      | 3 => if c%2 = (b+1)%2 ∧ a%2 = (b+1)%2 then walk t a (b-1) c 0 else 0
      | _ => 0)

def marks (a b c m : Nat) := walk (a+b+c-2) (a-1) b (c-1) m
def controls (a b c : Nat) : List Nat :=
  [marks a b c 3, marks a b c 2, marks c b a 2, marks b a c 2,
    marks c a b 2, marks a c b 2, marks b c a 2]

set_option maxHeartbeats 2000000 in
theorem seven : controls 3 3 3 = [252,218,218,218,218,218,218] := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem eleven : controls 3 5 5 = [12100,21556,21556,11106,11106,21556,21556] := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem thirteen : controls 3 5 7 = [60580,110596,110596,56386,56386,161166,161166] := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem nine : controls 3 3 5 = [1404,1262,1262,1262,1262,2396,2396] := by decide +kernel

def checkOrders (p : Nat) : List Nat → Bool
  | [] => false
  | j::xs => j % p == 0 && xs.all (fun x => 8 * x % p == 1)

theorem orders_test :
    checkOrders 7 (controls 3 3 3) = true ∧
    checkOrders 11 (controls 3 5 5) = true ∧
    checkOrders 13 (controls 3 5 7) = true ∧
    checkOrders 9 (controls 3 3 5) = false := by
  rw [seven,eleven,thirteen,nine]
  decide

end Contrast
