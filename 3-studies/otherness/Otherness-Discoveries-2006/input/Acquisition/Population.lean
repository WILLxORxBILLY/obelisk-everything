import Std

/- Signed multiplicities on all words of n bits, and their parity sums.
   No real analysis, asymptotics or imported population hypotheses. -/
set_option autoImplicit false
namespace Charged.Population

inductive Table : Nat → Type where
  | leaf (z : Int) : Table 0
  | node {n : Nat} (l r : Table n) : Table (n+1)

inductive Test : Nat → Type where
  | unit : Test 0
  | skip {n : Nat} (q : Test n) : Test (n+1)
  | take {n : Nat} (q : Test n) : Test (n+1)

variable {n k : Nat}
open Test Table

def order : {n : Nat} → Test n → Nat
  | _, unit => 0
  | _, skip q => order q
  | _, take q => order q + 1

def moment : {n : Nat} → Table n → Test n → Int
  | _, leaf z, unit => z
  | _, node l r, skip q => moment l q + moment r q
  | _, node l r, take q => moment l q - moment r q

def mass : {n : Nat} → Table n → Nat
  | _, leaf z => z.toNat
  | _, node l r => mass l + mass r

def null : {n : Nat} → Table n → Prop
  | _, leaf z => z = 0
  | _, node l r => null l ∧ null r

def low (k : Nat) (t : Table n) : Prop :=
  ∀ q : Test n, order q ≤ k → moment t q = 0

theorem allZero {t : Table n} (h : null t) (q : Test n) :
    moment t q = 0 := by
  induction t with
  | leaf z => cases q; exact h
  | node l r il ir =>
    change null l ∧ null r at h
    cases q <;> simp only [moment, il h.1, ir h.2] <;> decide

def empty : (n : Nat) → Test n
  | 0 => unit
  | n+1 => skip (empty n)

theorem ordEmpty (i : Nat) : order (empty i) = 0 := by
  induction i with
  | zero => rfl
  | succ _ ih => exact ih

theorem negIfNoMass (t : Table n) (h : mass t = 0) :
    moment t (empty n) ≤ 0 ∧ (moment t (empty n) = 0 → null t) := by
  induction t with
  | leaf z => simp [mass] at h; simp [moment,empty,null]; omega
  | node l r il ir =>
    simp [mass] at h
    obtain ⟨u,v⟩ := il h.1
    obtain ⟨s,t⟩ := ir h.2
    simp only [empty,moment,null]
    exact ⟨by omega,fun _ => ⟨v (by omega),t (by omega)⟩⟩

/-- If two integer tables differ but agree through order k,
    their positive difference contains at least 2^k records. -/
theorem massBound (a : Table n) (z : ¬null a) (h : low k a) :
    2^k ≤ mass a := by
  induction a generalizing k with
  | leaf v => exact (z (h unit (Nat.zero_le k))).elim
  | node l r il ir =>
    by_cases u : null l
    · have v : ¬ null r := fun w => z ⟨u,w⟩
      have f : low k r := by
        intro q hq
        have w := h (skip q) hq
        simpa only [moment,allZero u,Int.zero_add] using w
      rw [mass]; exact Nat.le_add_left_of_le (ir v f)
    by_cases v : null r
    · have f : low k l := by
        intro q hq
        have w := h (skip q) hq
        simpa only [moment,allZero v,Int.add_zero] using w
      rw [mass]; exact Nat.le_add_right_of_le (il u f)
    cases k with
    | zero =>
      have w := h (empty _) (by rw [ordEmpty]; omega)
      have p : mass (node l r) ≠ 0 := fun e => z ((negIfNoMass _ e).2 w)
      rw [Nat.pow_zero]; omega
    | succ k =>
      have both : ∀ q, order q ≤ k → moment l q = 0 ∧ moment r q = 0 := by
        intro q hq
        have s := h (skip q) (Nat.le_succ_of_le hq)
        have t := h (take q) (Nat.succ_le_succ hq)
        change moment l q + moment r q = 0 at s
        change moment l q - moment r q = 0 at t
        omega
      have left := il u (k := k) (fun q hq => (both q hq).1)
      have right := ir v (k := k) (fun q hq => (both q hq).2)
      rw [Nat.pow_succ,mass]; omega

/-- One positive copy at each word of the chosen parity, one negative
    copy at each word of the opposite parity. -/
def checker : (n : Nat) → Bool → Table n
  | 0, b => leaf (if b then 1 else -1)
  | n+1, b => node (checker n b) (checker n (!b))

theorem cancel (i : Nat) (b : Bool) (q : Test i) :
    moment (checker i b) q + moment (checker i (!b)) q = 0 := by
  induction q generalizing b with
  | unit => cases b <;> rfl
  | skip q ih =>
    simp only [checker,moment,Bool.not_not]
    have := ih b; omega
  | take q ih =>
    simp only [checker,moment,Bool.not_not]; omega

theorem vanish (i : Nat) (b : Bool) (q : Test i) (p : order q < i) :
    moment (checker i b) q = 0 := by
  induction q generalizing b with
  | unit => exact (Nat.not_lt_zero _ p).elim
  | skip q _ => exact cancel _ b q
  | take q ih =>
    rw [order] at p
    simp only [checker,moment,ih b (Nat.lt_of_succ_lt_succ p),
      ih (!b) (Nat.lt_of_succ_lt_succ p),Int.sub_self]

theorem extremizer (i : Nat) (b : Bool) :
    mass (checker (i+1) b) = 2^i ∧ low i (checker (i+1) b) := by
  constructor
  · induction i generalizing b with
    | zero => cases b <;> rfl
    | succ i ih =>
      rw [checker,mass,ih,ih,Nat.pow_succ]; omega
  · exact fun q hq => vanish _ _ _ (Nat.lt_succ_of_le hq)

end Charged.Population
#print axioms Charged.Population.massBound
#print axioms Charged.Population.extremizer
