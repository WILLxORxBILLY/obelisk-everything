import Arrow
open Arrow Obelisk
namespace Present

-- Counts of the center and of each of the other two classes.
structure Tally where
  a : Int
  b : Int

def combine (x y : Tally) : Tally :=
  ⟨x.a*y.a + 2*x.b*y.b, x.a*y.b + x.b*y.a + x.b*y.b⟩

def mass (x : Tally) := x.a + 2*x.b
def gap (x : Tally) := x.a - x.b

theorem massProduct (x y : Tally) :
    mass (combine x y) = mass x * mass y := by
  unfold mass combine
  dsimp
  grind

theorem gapProduct (x y : Tally) :
    gap (combine x y) = gap x * gap y := by
  unfold gap combine
  dsimp
  grind

inductive Tree where
  | leaf
  | join (l r : Tree)

def leaves : Tree → Nat
  | .leaf => 1
  | .join l r => leaves l + leaves r

def tally : Tree → Tally
  | .leaf => ⟨0,1⟩
  | .join l r => combine (tally l) (tally r)

theorem localClock (t : Tree) :
    mass (tally t) = (2 : Int) ^ leaves t ∧
    gap (tally t) = (-1 : Int) ^ leaves t := by
  induction t with
  | leaf => decide
  | join l r hl hr =>
    rw [leaves, tally, massProduct, gapProduct, hl.1, hr.1, hl.2, hr.2,
      Int.pow_add, Int.pow_add]
    exact ⟨rfl,rfl⟩

theorem powerJoin (i j k : Nat) :
    2^i + 2^j = 2^k ↔ i = j ∧ k = i + 1 := by
  have lt (a b : Nat) (h : a < b) : 2^a < (2:Nat)^b :=
    Nat.pow_lt_pow_right (by decide) h
  have gapless (a b c : Nat) (h : a < b) (e : 2^a + 2^b = 2^c) : False := by
    have ab := lt a b h
    have pos : 0 < (2:Nat)^a := Nat.pow_pos (by decide)
    by_cases w : c ≤ b
    · have le : (2:Nat)^c ≤ 2^b := Nat.pow_le_pow_right (by decide) w
      omega
    · have le : (2:Nat)^(b+1) ≤ 2^c := Nat.pow_le_pow_right (by decide) (by omega)
      rw [Nat.pow_succ] at le
      omega
  constructor
  · intro e
    have h : i = j := by
      by_cases a : i < j
      · exact False.elim (gapless i j k a e)
      by_cases b : j < i
      · exact False.elim (gapless j i k b ((Nat.add_comm _ _).trans e))
      omega
    subst j
    refine ⟨rfl, (Nat.pow_right_inj (show 1 < (2:Nat) by decide)).mp ?_⟩
    rw [Nat.pow_succ]
    omega
  · rintro ⟨rfl,rfl⟩
    rw [Nat.pow_succ]
    omega

def good : Tree → Prop
  | .leaf => True
  | .join l r => good l ∧ good r ∧ ∃ d : Nat, leaves l + leaves r = 2^d

def balanced : Tree → Nat → Prop
  | .leaf, k => k = 0
  | .join _ _, 0 => False
  | .join l r, k+1 => balanced l k ∧ balanced r k

theorem allLocal (t : Tree) (d : Nat) :
    good t ∧ leaves t = 2^d ↔ balanced t d := by
  induction t generalizing d with
  | leaf =>
    simp only [good, leaves, true_and, balanced]
    have h := Nat.pow_right_inj (show 1 < (2:Nat) by decide) (m := d) (n := 0)
    simpa only [Nat.pow_zero, eq_comm (a := 1)] using h
  | join l r hl hr =>
    constructor
    · rintro ⟨⟨a,b,_⟩,e⟩
      have knows (s : Tree) (p : good s) : ∃ n : Nat, leaves s = 2^n := by
        cases s with
        | leaf => exact ⟨0,rfl⟩
        | join _ _ => exact p.2.2
      obtain ⟨i,hi⟩ := knows l a
      obtain ⟨j,hj⟩ := knows r b
      rw [leaves,hi,hj] at e
      obtain ⟨rfl,rfl⟩ := (powerJoin i j d).mp e
      exact ⟨(hl _).mp ⟨a,hi⟩,(hr _).mp ⟨b,hj⟩⟩
    · cases d with
      | zero => intro h; exact False.elim h
      | succ d =>
        intro h
        obtain ⟨a,e⟩ := (hl d).mpr h.1
        obtain ⟨b,f⟩ := (hr d).mpr h.2
        have q : leaves l + leaves r = 2^(d+1) := by
          rw [e,f]
          exact (powerJoin d d _).mpr ⟨rfl,rfl⟩
        exact ⟨⟨a,b,_,q⟩,q⟩

-- The demand to agree with every possible partner separates every depth.
def tests (i j : Nat) := ∃ k : Nat, 2^i + 2^j = 2^k

theorem testIff (i j : Nat) : tests i j ↔ i = j := by
  constructor
  · rintro ⟨k,h⟩
    exact ((powerJoin i j k).mp h).1
  · intro e
    exact ⟨i+1,(powerJoin i j _).mpr ⟨e,rfl⟩⟩

theorem testCost (n m : Nat) :
    (∃ s : Fin n → Fin m, Rec (fun x => ((),s x))
      (fun x => fun y : Fin n => tests x.val y.val)) ↔ n ≤ m := by
  refine exactRepair (fun _ => ()) _ id (fun _ _ => rfl) ?_ id ?_
  · intro x y e
    have hy : tests y.val x.val :=
      Eq.mp (congrFun e x) ((testIff _ _).mpr rfl)
    exact Fin.ext ((testIff _ _).mp hy).symm
  · intro x y _ e
    change x = y at e
    subst y
    rfl

theorem thresholdCost (m : Nat) :
    (∃ s : Fin 2 → Fin m, Rec (fun x => ((),s x)) id) ↔ 2 ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

-- A whole atlas without a pointer is independent of the alleged "now".
theorem noPointer {A : Type} (atlas : Nat → A) :
    ¬ Rec (fun _ : Nat => atlas) id := by
  intro h
  have bad := (recovery_iff_constant_on_fibres _ _).mp h 0 1 rfl
  exact absurd bad (by decide)

-- A stationary extension preserves any readability test.
theorem hold {A B C : Type} (read : A → B) (target : A → C)
    (ok : Rec read target) : Rec (fun x => id (read x)) target :=
  stopAllowed _ _ ok

-- If every edge advances one level, every directed walk advances by its length.
inductive Walk {V : Type} (edge : V → V → Prop) : V → V → Nat → Prop
  | nil (v : V) : Walk edge v v 0
  | step {u v w : V} {n : Nat} : Walk edge u v n → edge v w → Walk edge u w (n+1)

theorem path {V : Type} {edge : V → V → Prop} (grade : V → Nat)
    (rule : ∀ u v, edge u v → grade v = grade u + 1)
    {u v : V} {n : Nat} (p : Walk edge u v n) :
    grade v = grade u + n := by
  induction p with
  | nil => rfl
  | step _ e ih => rw [rule _ _ e, ih, Nat.add_assoc]

#print axioms noPointer
#print axioms hold
#print axioms path
#print axioms localClock
#print axioms powerJoin
#print axioms allLocal
#print axioms testCost
#print axioms thresholdCost
end Present

namespace Present
open Obelisk Arrow
-- First-level and height alternatives once the period-12 condition is known.
theorem period : 2^12 % 45 = 1 ∧
    (∀ k : Fin 12, k.val ≠ 0 → 2^k.val % 45 ≠ 1 ∧ 2^k.val % 45 ≠ 44) := by
  decide

theorem slots (s d : Fin 13) (hs : s.val > 0) (hd : d.val > 0)
    (e : Nat) (h : 2^s.val + 4095*e = 2^d.val) :
    s = d ∧ e = 0 := by
  have lo : 2 ≤ (2:Nat)^s.val := Nat.pow_le_pow_right (n := 2) (i := 1) (by decide) hs
  have hi : (2:Nat)^d.val ≤ 2^12 := Nat.pow_le_pow_right (by decide) (by omega)
  have ez : e = 0 := by omega
  rw [ez, Nat.mul_zero, Nat.add_zero] at h
  exact ⟨Fin.ext ((Nat.pow_right_inj (show 1 < (2:Nat) by decide)).mp h),ez⟩

theorem first (s : Fin 13) (hs : s.val > 0)
    (e : Nat) (h : 2^s.val + 4095*e = 8192) :
    s.val = 1 ∧ e = 2 := by
  have lo : 2 ≤ (2:Nat)^s.val := Nat.pow_le_pow_right (n := 2) (i := 1) (by decide) hs
  have hi : (2:Nat)^s.val ≤ 2^12 := Nat.pow_le_pow_right (by decide) (by omega)
  have eq : (2:Nat)^s.val = 2^1 := by omega
  exact ⟨(Nat.pow_right_inj (show 1 < (2:Nat) by decide)).mp eq,by omega⟩

theorem pointerPrice (n m : Nat) :
    (∃ s : Fin n → Fin m, Rec (fun x => ((),s x)) id) ↔ n ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

#print axioms period
#print axioms slots
#print axioms first
#print axioms pointerPrice
end Present
