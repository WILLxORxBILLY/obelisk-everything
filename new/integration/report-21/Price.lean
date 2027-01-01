import Std

namespace Price21

def Covers (f : X → Y) (g : X → Z) := ∀ x y, f x = f y → g x = g y

theorem twins (view : X → Y) (goal : X → Z) (x y : X)
    (h : view x = view y) (d : goal x ≠ goal y) :
    ¬ ∃ g : Y → Z, ∀ t, g (view t) = goal t := by
  rintro ⟨g, s⟩
  exact d ((s x).symm.trans ((congrArg g h).trans (s y)))

theorem two_way (f : X → Y) (u : Y → Y)
    (inj : ∀ i j, u i = u j → i = j) (x y : X) :
    u (f x) = u (f y) ↔ f x = f y :=
  ⟨inj _ _, congrArg u⟩

theorem live_pair (f : X → Y) (l : X → L) (fin : L → Y → X)
    (ok : ∀ x, fin (l x) (f x) = x) {x y : X}
    (a : l x = l y) (b : f x = f y) : x = y := by
  calc
    x = fin (l x) (f x) := (ok x).symm
    _ = fin (l y) (f y) := by rw [a,b]
    _ = y := ok y

theorem cancelSuffix (mul : X → X → X)
    (inj : ∀ t x y, mul x t = mul y t → x = y) (u v t : X) :
    mul u t = mul v t ↔ u = v :=
  ⟨inj _ _ _, fun h => by rw [h]⟩

-- Sum the independent bad-symbol injections for all depths.
def width : List Nat → Nat
  | [] => 0
  | x :: xs => x + width xs

def clock : List Nat → Nat
  | [] => 0
  | x :: xs => (xs.length + 1) * x + clock xs

def feasible (prev : Nat) : List Nat → List Nat → Prop
  | [], [] => True
  | x :: xs, y :: ys => prev + x ≤ y ∧ feasible y xs ys
  | _, _ => False

theorem clockLower (xs ys : List Nat) (p : Nat) (h : feasible p xs ys) :
    xs.length * p + clock xs ≤ width ys := by
  induction xs generalizing ys p with
  | nil => simp [clock]
  | cons x xs ih =>
    cases ys with
    | nil => simp [feasible] at h
    | cons y ys =>
      simp only [feasible] at h
      have r := ih ys y h.2
      have t := Nat.mul_le_mul_left xs.length h.1
      rw [Nat.mul_add] at t
      simp only [List.length_cons,clock,width,Nat.add_mul,Nat.one_mul]
      omega

def layers (prev : Nat) : List Nat → List Nat
  | [] => []
  | x :: xs => (prev+x) :: layers (prev+x) xs

theorem clockExact (xs : List Nat) (p : Nat) :
    width (layers p xs) = xs.length * p + clock xs := by
  induction xs generalizing p with
  | nil => simp [layers,width,clock]
  | cons x xs ih =>
    simp only [layers,width,ih,List.length_cons,clock,Nat.mul_add,Nat.add_mul,Nat.one_mul]
    omega

theorem twoRoles (d m : Nat) : clock [d,2*d,m] = 7*d + m := by
  simp [clock]
  omega

-- Four independent terms. A scalar sign must flip every term together.
def constantFlip (a b c d : Bool) : Prop :=
  ∃ z : Bool, a = z ∧ b = z ∧ c = z ∧ d = z

theorem cross : ∀ a b c d : Bool, constantFlip a b c d ↔
    (a = false ∧ b = false ∧ c = false ∧ d = false) ∨
    (a = true ∧ b = true ∧ c = true ∧ d = true) := by unfold constantFlip; decide

theorem noActor (Q : X → Bool) (B : X → X → Bool) (plus : X → X → X)
    (polar : ∀ u v, Q (plus u v) = ((Q u ^^ Q v) ^^ B u v))
    (p q a : X) (hp : Q p = false) (hq : Q q = false)
    (h : B p q = true) (ha : Q a = false) : plus p q ≠ a := by
  intro eq
  have f := polar p q
  rw [eq,ha,hp,hq,h] at f
  contradiction

-- The dark output of the unnormalised signed mixer.
theorem dark (a b : Int) : a - b = 0 ↔ a = b := by omega

-- Exact two-answer tradeoff, after clearing the common denominator.
theorem circle (a b : Int) :
    (2*a*b)^2 + (a^2-b^2)^2 = (a^2+b^2)^2 := by
  grind

theorem witness : (2*2*1 : Nat)^2 + (2^2-1^2)^2 = (2^2+1^2)^2 ∧
    clock [1,2,1] = 8 ∧ clock [1,2,2] = 9 ∧
    clock [1,3,6,6] = 31 := by decide

#print axioms clockLower
#print axioms clockExact
#print axioms noActor
#print axioms circle
-- Complement of a 6-subset of the eight possible answer strings has only two elements.
def pop3 (x : Nat) := (x%2) + (x/2)%2 + (x/4)%2

theorem distinctMiss : ∀ a b : Fin 8, a ≠ b → pop3 a.val + pop3 b.val ≤ 5 := by
  decide

theorem popTotal : (List.range 8 |>.map pop3).sum = 12 := by decide

theorem threeFixed (a b : Fin 8) (different : a ≠ b)
    (ones : Nat) (count : ones + pop3 a.val + pop3 b.val = 12)
    (pairs : ones = 3*2) : False := by
  have hx := distinctMiss a b different
  omega

-- Four incident edges are singular only under the designated parity pattern.
def star (i j k l m : Bool) : Prop := i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ i ≠ m

theorem oriented : ∀ i j k l m : Bool, (i ^^ j ^^ k ^^ l ^^ m) = false →
    (star i j k l m ↔ i=false ∧ j=true ∧ k=true ∧ l=true ∧ m=true) := by
  unfold star
  decide

#print axioms oriented
#print axioms threeFixed
end Price21
