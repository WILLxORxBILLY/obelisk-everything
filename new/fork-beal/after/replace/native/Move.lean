import Init
set_option autoImplicit false

namespace Replace
abbrev Word := List Bool

def parity : Word → Bool
  | [] => false
  | a :: t => a ^^ parity t

def dist : Word → Word → Nat
  | [], t => t.length
  | t, [] => t.length
  | a::s, b::t => (if a = b then 0 else 1) + dist s t

/-- Every step remains in the successful (odd) fibre. Stutters are allowed. -/
inductive Walk (r : Nat) : Nat → Word → Word → Prop where
  | stop (x : Word) (onx : parity x = true) : Walk r 0 x x
  | step {x y z : Word} {k : Nat} (onx : parity x = true)
      (len : x.length = y.length) (move : dist x y ≤ r)
      (rest : Walk r k y z) : Walk r (k+1) x z

theorem zeroDist {x y : Word} (len : x.length = y.length) (step : dist x y = 0) :
    x = y := by
  induction x generalizing y with
  | nil => cases y <;> simp_all
  | cons a x ih =>
    cases y with
    | nil => simp at len
    | cons b y =>
      simp only [dist] at step
      have h : a = b := by split at step <;> simp_all
      rw [h,ih (y:=y) (by simpa using len) (by omega)]

theorem single {x y : Word} (len : x.length = y.length) (eq : parity x = parity y)
    (step : dist x y ≤ 1) : x = y := by
  induction x generalizing y with
  | nil => cases y <;> simp_all
  | cons a x ih =>
    cases y with
    | nil => simp at len
    | cons b y =>
      simp only [dist] at step
      simp only [parity] at eq
      have e : x.length = y.length := by simpa using len
      by_cases h : a = b
      · subst b
        have q : parity x = parity y := by
          cases a <;> cases ex : parity x <;> cases ey : parity y <;> simp_all
        rw [ih e q (by omega)]
      · have q : x = y := zeroDist e (by simp [h] at step; omega)
        subst y
        cases a <;> cases b <;> cases ex : parity x <;> simp_all

theorem start {r k : Nat} {x y : Word} (w : Walk r k x y) : parity x = true := by
  cases w <;> assumption

theorem frozen {k : Nat} {x y : Word} (w : Walk 1 k x y) : x = y := by
  induction w with
  | stop => rfl
  | step hx hlen hm rest ih => exact (single hlen (hx.trans (start rest).symm) hm).trans ih

theorem parityLast (x : Word) (b : Bool) : parity (x ++ [b]) = (parity x ^^ b) := by
  induction x with
  | nil => simp [parity]
  | cons a x ih => simp [parity,ih]

def encode (x : Word) := x ++ [!(parity x)]

theorem enabled (x : Word) : parity (encode x) = true := by
  rw [encode,parityLast]
  cases parity x <;> rfl

theorem complete (x : Word) (b : Bool) (onx : parity (x ++ [b]) = true) :
    x ++ [b] = encode x := by
  rw [parityLast] at onx
  unfold encode
  cases b <;> cases e : parity x <;> simp_all

theorem lastDist (x : Word) (a b : Bool) : dist (x ++ [a]) (x ++ [b]) ≤ 1 := by
  induction x with
  | nil => cases a <;> cases b <;> decide
  | cons c x ih => simpa [dist] using ih

theorem prefixZero {k : Nat} {x y : Word} (w : Walk 2 k x y) :
    Walk 2 k (false :: x) (false :: y) := by
  induction w with
  | stop x hx => exact Walk.stop _ (by simp [parity,hx])
  | step hx hlen hm _ ih =>
    exact Walk.step (by simp [parity,hx]) (by simp [hlen]) (by simpa [dist] using hm) ih

theorem route (x : Word) :
    Walk 2 x.length (encode x) (List.replicate x.length false ++ [true]) := by
  induction x with
  | nil => exact Walk.stop _ (enabled [])
  | cons a x ih =>
    rw [List.length_cons,List.replicate_succ,List.cons_append]
    apply Walk.step (enabled (a::x)) _ _ (prefixZero ih)
    · simp [encode]
    · have q := lastDist x (!(parity (a::x))) (!(parity x))
      simp only [encode,List.cons_append,dist]
      split <;> omega

#print axioms zeroDist
#print axioms single
#print axioms start
#print axioms frozen
#print axioms parityLast
#print axioms enabled
#print axioms complete
#print axioms lastDist
#print axioms prefixZero
#print axioms route
end Replace
