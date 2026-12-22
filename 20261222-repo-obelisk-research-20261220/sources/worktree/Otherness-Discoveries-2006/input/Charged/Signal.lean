import Trajectory

/- Exact path sums. nat weights a and b give no-flip and flip odds.
   Divide the resulting integer by (a+b)^r to obtain the expectation.
   A program is indexed by its reverse mask, exchange count, read count
   and number of mixed reads. The evaluator acts on the input forwards. -/
set_option autoImplicit false
namespace Signal
open Trajectory

def sw : Nat → List Bool → List Bool
  | 0, a :: b :: t => b :: a :: t
  | n+1, a :: t => a :: sw n t
  | _, t => t

def bit (b : Bool) : Int := if b then -1 else 1

def sign : List Bool → List Bool → Int
  | i :: t, a :: x => bit (i && a) * sign t x
  | _, _ => 1

theorem zeroSign (n : Nat) (x : List Bool) :
    sign (List.replicate n false) x = 1 := by
  induction n generalizing x with
  | zero => rfl
  | succ _ ih =>
    cases x <;> simp [List.replicate_succ, sign, bit, ih]

theorem move (i : Nat) (t : List Bool) (hi : i + 1 < t.length) :
    Adj t (sw i t) ∧ (sw i t).length = t.length ∧
    ∀ x, x.length = t.length → sign t (sw i x) = sign (sw i t) x ∧
      (sw i x).length = t.length := by
  induction i generalizing t with
  | zero =>
    match t with
    | [] | [_] => simp at hi
    | a :: b :: r =>
      refine ⟨Adj.front _ _ _, rfl, ?_⟩
      intro x hx
      match x with
      | [] | [_] => simp at hx
      | v :: w :: z =>
        simp only [sw, sign,List.length_cons] at hx ⊢
        constructor
        · rw [← Int.mul_assoc, Int.mul_comm (bit (a && w)), Int.mul_assoc]
        · exact hx
  | succ i ih =>
    cases t with
    | nil => simp at hi
    | cons a r =>
      obtain ⟨e,f,g⟩ := ih r (by simp at hi; omega)
      refine ⟨Adj.later _ e, by simp [sw,f], ?_⟩
      intro x hx
      cases x with
      | nil => simp at hx
      | cons b z =>
        obtain ⟨p,q⟩ := g z (by simpa using hx)
        simp only [sw, sign, p, List.length_cons,q, and_self]

inductive Program : List Bool → Nat → Nat → Nat → Type
  | done (n : Nat) : Program (List.replicate n false) 0 0 0
  | swap {t : List Bool} {s r h : Nat} (i : Nat) (ok : i+1 < t.length)
      (rest : Program t s r h) : Program (sw i t) (s+1) r h
  | probe {u v : Bool} {t : List Bool} {s r h : Nat}
      (keep : Bool) (rest : Program (u :: v :: t) s r h) :
      Program (read keep u v t) s (r+1) (h + mixed u v)

variable {t : List Bool} {s r h : Nat}
theorem valid (p : Program t s r h) : Reach t s r h := by
  induction p with
  | done n => exact .zero n
  | swap i ok _ ih => exact .swap ih (move i _ ok).1
  | probe keep _ ih => exact .measure keep ih

def eval (a b : Nat) : {t : List Bool} → {s r h : Nat} →
    Program t s r h → List Bool → Int
  | _,_,_,_, .done _, _ => 1
  | _,_,_,_, .swap i _ rest, x => eval a b rest (sw i x)
  | _,_,_,_, .probe keep rest, x :: y :: z =>
    bit (keep && xor x y) * (a * eval a b rest (x :: y :: z) +
        b * eval a b rest ((!x) :: (!y) :: z))
  | _,_,_,_, .probe _ _, _ => 0

def scale (a b r h : Nat) : Int :=
  ((a:Int)+b)^(r-h) * ((a:Int)-b)^h

theorem one (a b : Nat) (keep u v x y : Bool) (t z : List Bool) :
    bit (keep && xor x y) * (a * sign (u :: v :: t) (x :: y :: z) +
      b * sign (u :: v :: t) ((!x) :: (!y) :: z)) =
    (if xor u v then (a:Int)-b else (a:Int)+b) *
      sign (read keep u v t) (x :: y :: z) := by
  cases keep <;> cases u <;> cases v <;> cases x <;> cases y <;>
    simp [Trajectory.read, bit, sign, xor] <;> grind

theorem attenuation (a b : Nat) (p : Program t s r h) (x : List Bool)
    (hx : x.length = t.length) :
    eval a b p x = scale a b r h * sign t x := by
  induction p generalizing x with
  | done n => simp [eval, scale, zeroSign]
  | swap i ok rest ih =>
    obtain ⟨_,e,f⟩ := move i _ ok
    rw [e] at hx
    obtain ⟨u,v⟩ := f x hx
    rw [eval, ih _ v, u]
  | @probe u v t s r h keep rest ih =>
    have bound : h ≤ r := by have := (costs (valid rest)).2.2.2; omega
    have recScale : scale a b (r+1) (h+mixed u v) =
        scale a b r h * (if xor u v then (a:Int)-b else (a:Int)+b) := by
      unfold scale mixed
      cases xor u v <;> simp [show r+1-h = r-h+1 by omega,Int.pow_succ] <;> grind
    have len : x.length = t.length + 2 := by
      cases keep <;> simpa [Trajectory.read] using hx
    match x with
    | [] | [_] => simp at len
    | c :: d :: z =>
      have w : z.length = t.length := by simpa using len
      rw [eval, ih _ (by simp [w]), ih _ (by simp [w]), recScale]
      have eq := one a b keep u v c d t z
      grind

/-- On the hard mask, saving j exchanges at the frontier forces
    EXACTLY j noise factors. No choice of fixed schedule can change this. -/
theorem frontier {k j : Nat} (a b : Nat) (p : Program (far k) s r h)
    (x : List Bool) (hx : x.length = (far k).length)
    (hs : s + j ≤ 2*(k*k)) (hr : r ≤ k+j) :
    h = j ∧ r = k + j ∧ s + j = 2*(k*k) ∧
    eval a b p x = ((a:Int)+b)^k * ((a:Int)-b)^j * sign (far k) x := by
  have c := worst_mask (valid p)
  have d := (costs (valid p)).2.2.2
  have w : W (far k) = 2*k := by
    simp only [far, W, show false.toNat = 0 by rfl, (occupied k).1, Nat.zero_add]
  rw [w] at d
  have hh : h = j := by omega
  have rr : r = k+j := by omega
  refine ⟨hh, rr, by omega, ?_⟩
  rw [attenuation _ _ p x hx, scale, hh, rr, Nat.add_sub_cancel]

end Signal
#print axioms Signal.valid
#print axioms Signal.attenuation
#print axioms Signal.frontier
