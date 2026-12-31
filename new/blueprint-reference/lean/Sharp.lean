import Init
namespace Sharp
set_option autoImplicit false
set_option maxHeartbeats 2000000
/- A list proof suffices even for an index domain too large to enumerate.
   Scope: counters are zero based. Auxiliary information is fixed
   throughout one fibre, or included in the indexed states. -/
theorem capacity {n m : Nat} {code : Nat → Nat}
    (cap : ∀ i, i < n → code i < m)
    (sep : ∀ i j, i < n → j < n → code i = code j → i = j) : n ≤ m := by
  have inj : ((List.range n).map code).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    exact fun i j ne e => ne (sep _ _ (List.mem_range.mp i) (List.mem_range.mp j) e)
  have sub : ((List.range n).map code) ⊆ List.range m := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (cap _ (List.mem_range.mp hi))
  simpa using inj.length_le_of_subset sub

/-- Exact sufficiency on a given fibre. The actions decoded after this
    cut can include undo, a later query, and an audit of the old result. -/
def Holds (n m : Nat) := ∃ save restore : Nat → Nat,
  ∀ i, i < n → save i < m ∧ restore (save i) = i
theorem holds (n m : Nat) : Holds n m ↔ n ≤ m := by
  constructor
  · rintro ⟨f,g,h⟩
    apply capacity (code:=f) (fun i hi => (h i hi).1)
    intro i j hi hj eq
    exact (h i hi).2.symm.trans ((congrArg g eq).trans (h j hj).2)
  · intro h
    exact ⟨id,id,fun _ hi => ⟨Nat.lt_of_lt_of_le hi h,rfl⟩⟩

/-- Off or 63 requested sites, with both ingress and response recorded
    for each live execution. Old response need not match a later one. -/
def physical (i : Nat) :=
  if i=0 then 0 else 1+(i-1)/4 + ((i-1)%4)*64
def logical (z : Nat) :=
  if z=0 then 0 else 1+4*(z%64-1)+z/64
theorem slot (i : Nat) (hi : i < 253) :
    physical i < 2^8 ∧ logical (physical i) = i := by
  simp only [physical,logical]
  split <;> split <;> omega

theorem widths :
    (¬Holds 63 (2^5)) ∧ Holds 64 (2^6) ∧
    (¬Holds 253 (2^7)) ∧ Holds 253 (2^8) ∧
    (¬Holds 1056 (2^10)) ∧ Holds 1056 (2^11) ∧
    (¬Holds 80 (2^6)) ∧ Holds 80 (2^7) ∧
    (¬Holds 16 (2^3)) ∧ Holds 16 (2^4) ∧
    (¬Holds 424 (2^8)) ∧ Holds 424 (2^9) := by
  simp only [holds]
  decide

/-- Independent old values on fresh executions are never recovered
    from a changed current bit alone. The equality is on the entire
    visible record, including any declared program shape or control. -/
theorem missing {W R Y : Type} (view : W → R) (need : W → Y)
    {a b : W} (same : view a = view b) (different : need a ≠ need b) :
    ¬∃ d : R → Y, ∀ w, d (view w) = need w := by
  rintro ⟨d,h⟩
  exact different ((h a).symm.trans ((congrArg d same).trans (h b)))

theorem copyCannotAuthenticate {R : Type} (visible : R) :
    ¬∃ check : R → Bool, check visible = true ∧ check visible = false := by
  rintro ⟨check,p,q⟩
  rw [p] at q; contradiction

/-- A protected live/spent slot. This is a resource assumption.
    The reversible operation alone offers no anti-rollback immunity. -/
def consume (live out : Bool) := (out,live)
def revertUse (live out : Bool) := (out,live)
theorem liveOneBit :
    (¬Holds 2 (2^0)) ∧ Holds 2 (2^1) ∧
    (consume true false = (false,true)) ∧ (consume false false = (false,false)) ∧
    (∀ s o, revertUse (consume s o).1 (consume s o).2 = (s,o)) := by
  simp only [holds]
  decide

#print axioms capacity
#print axioms holds
#print axioms slot
#print axioms widths
#print axioms missing
#print axioms copyCannotAuthenticate
#print axioms liveOneBit
end Sharp

namespace Fan
open Sharp
set_option autoImplicit false
set_option maxHeartbeats 2000000
/-
On the Boolean circuit model, let r_i be the packed vector of the n
input bits and all k charged single-bit product gates, XORed with its
value at the all-off input. Every output is then a linear functional on
these vectors, since the other operations are XOR and constants. If the
outputs are the nonzero address indicators we can recover every subset
of the rows from its sum, so n+k is at least the number of rows.
-/
def combine (r : Nat → Nat) (s : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => combine r s n ^^^ (if s.testBit n then r n else 0)
theorem bound {w n : Nat} {r : Nat → Nat} (s : Nat)
    (fit : ∀ i, i < n → r i < 2^w) : combine r s n < 2^w := by
  induction n with
  | zero => exact Nat.two_pow_pos _
  | succ n ih =>
    rw [combine]
    apply Nat.xor_lt_two_pow (ih (fun i hi => fit i (by omega)))
    split
    · exact fit n (by omega)
    · exact Nat.two_pow_pos _

theorem tap {n j s : Nat} {r : Nat → Nat} {f : Nat → Bool}
    (lin : ∀ a b, f (a ^^^ b) = (f a ^^ f b))
    (one : ∀ i, i < n → f (r i) = decide (i = j)) :
    f (combine r s n) = (if j<n then s.testBit j else false) := by
  have z := lin 0 0
  simp at z
  induction n with
  | zero => simp [combine,z]
  | succ n ih =>
    rw [combine,lin,ih (fun i hi => one i (by omega))]
    cases p : s.testBit n <;> simp only [Bool.false_eq_true, ↓reduceIte,z,one n (by omega)]
    all_goals
      by_cases h : n = j
      · subst n; simp [p]
      · have u : j<n+1 ↔ j<n := by omega
        simp [h,u]

theorem indicators {w n : Nat} {r : Nat → Nat}
    (fit : ∀ i, i < n → r i < 2^w)
    (read : ∀ j, j < n → ∃ f : Nat → Bool, (∀ a b, f (a ^^^ b) = (f a ^^ f b)) ∧
      ∀ i, i < n → f (r i) = decide (i=j)) :
    n ≤ w := by
  apply (Nat.pow_le_pow_iff_right (by decide : 1 < (2:Nat))).mp
  apply capacity (code:=fun s => combine r s n) (fun s _ => bound s fit)
  intro s t hs ht eq
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<n
  · obtain ⟨f,lin,one⟩ := read i hi
    have q := congrArg f eq
    simpa only [tap lin one,hi,ite_true] using q
  · have k := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_of_not_gt hi)
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hs k),
        Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le ht k)]

theorem need57 {k : Nat} {r : Nat → Nat}
    (fit : ∀ i, i < 63 → r i < 2^(6+k))
    (read : ∀ j, j < 63 → ∃ f : Nat → Bool, (∀ a b, f (a ^^^ b) = (f a ^^ f b)) ∧
      ∀ i, i < 63 → f (r i) = decide (i=j)) :
    57 ≤ k := by have h := indicators fit read; omega

#print axioms bound
#print axioms tap
#print axioms indicators
#print axioms need57
end Fan

namespace Fan
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 5000
/-- One 3-bit block. Four shared products q,a,b,c. No product
    is required for the unused zero row. -/
def half (x : Fin 8) (k : Nat) :=
  let p := x.val.testBit 0
  let r := x.val.testBit 1
  let z := x.val.testBit 2
  let q := p && r
  let a := (p ^^ q) && z
  let b := (r ^^ q) && z
  let c := q && z
  match k with
  | 1 => p ^^ q ^^ a
  | 2 => r ^^ q ^^ b
  | 3 => q ^^ c
  | 4 => z ^^ a ^^ b ^^ c
  | 5 => a
  | 6 => b
  | 7 => c
  | _ => false

theorem halfOK : ∀ x k : Fin 8, k.val ≠ 0 →
    half x k.val = decide (x = k) := by decide

/-- Matrix interior, one product per coordinate for 7×7 entries. -/
def cell (x y : Fin 8) (a b : Nat) := half x a && half y b
def edge (x y : Fin 8) (a : Fin 8) := half x a.val ^^
  cell x y a.val 1 ^^ cell x y a.val 2 ^^ cell x y a.val 3 ^^
  cell x y a.val 4 ^^ cell x y a.val 5 ^^ cell x y a.val 6 ^^ cell x y a.val 7

theorem row (x y a : Fin 8) (nz : a.val ≠ 0) : edge x y a =
    (decide (x=a) && decide (y.val=0)) := by
  have t : ∀ (w : Bool) (u : Fin 8),
      (w ^^ (w && half u 1) ^^ (w && half u 2) ^^ (w && half u 3) ^^
       (w && half u 4) ^^ (w && half u 5) ^^ (w && half u 6) ^^ (w && half u 7)) =
      (w && decide (u.val=0)) := by decide
  simp only [edge,cell,halfOK x a nz,t]

def selector (x y a b : Fin 8) : Bool :=
  if a.val=0 then edge y x b else
  if b.val=0 then edge x y a else cell x y a.val b.val

theorem oneHot (x y a b : Fin 8) (nz : a.val ≠ 0 ∨ b.val ≠ 0) :
    selector x y a b = (decide (x=a) && decide (y=b)) := by
  unfold selector
  split
  · rename_i p
    rw [row _ _ _ (nz.resolve_left (fun h => h p)),Bool.and_comm]
    simp only [Fin.ext_iff,p]
  · rename_i p
    split
    · rename_i q; rw [row _ _ _ p];simp only [Fin.ext_iff,q]
    · rename_i q; rw [cell,halfOK _ _ p,halfOK _ _ q]

theorem products : 4+4+7*7=57 := by decide
#print axioms halfOK
#print axioms row
#print axioms oneHot
#print axioms products
end Fan

namespace Fan
set_option autoImplicit false
/- Two ingress masks per name on 7 input bits, including both values
   of the selector bit in the no-site case. Enumerate nonzero input
   rows as sites on arm 0, sites on arm 1, then off on arm 1.
   Add the bit c itself and eliminate the last 63 exposed arm-1 values
   by XOR. The result is the missing singleton, off on arm 1. -/
def rangeSum (f : Nat → Nat → Bool) (t : Nat) : Nat → Nat → Bool
  | 0, _ => false
  | n+1, s => rangeSum f t n s ^^ f (t+n) s
theorem sumLinear {f : Nat → Nat → Bool} {n t : Nat}
    (lin : ∀ j, j<t+n → ∀ a b, f j (a ^^^ b) = (f j a ^^ f j b)) (a b : Nat) :
    rangeSum f t n (a ^^^ b) = (rangeSum f t n a ^^ rangeSum f t n b) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have ac : ∀ x y z w : Bool, (x ^^ y ^^ (z ^^ w)) =
        (x ^^ z ^^ (y ^^ w)) := by decide
    rw [rangeSum,rangeSum,rangeSum,lin _ (by omega),ih (fun j h => lin j (by omega)),ac]

theorem sumTap {r : Nat → Nat} {f : Nat → Nat → Bool} {n t i : Nat}
    (one : ∀ j, j<t+n → f j (r i) = decide (i=j)) :
    rangeSum f t n (r i) = decide (t ≤ i ∧ i < t+n) := by
  induction n with
  | zero => simp [rangeSum]
  | succ k ih =>
    rw [rangeSum,one _ (by omega),ih (fun j h => one j (by omega))]
    by_cases h : i = t+k
    · subst i; simp
    · simp only [h,decide_false,Bool.xor_false]
      simp only [show i<t+(k+1) ↔ i<t+k by omega]

theorem need120 {k : Nat} {r : Nat → Nat}
    (fit : ∀ i, i < 127 → r i < 2^(7+k))
    {f : Nat → Nat → Bool}
    (lin : ∀ j, j<126 → ∀ a b, f j (a ^^^ b) = (f j a ^^ f j b))
    (one : ∀ i, i<127 → ∀ j, j<126 → f j (r i) = decide (i=j))
    {c : Nat → Bool}
    (source : ∀ a b, c (a ^^^ b) = (c a ^^ c b))
    (arm : ∀ i, i<127 → c (r i) = decide (63 ≤ i)) :
    120 ≤ k := by
  suffices g : 127 ≤ 7+k by omega
  apply indicators fit
  intro j hj
  by_cases h : j < 126
  · exact ⟨f j,lin j h,fun i hi => one i hi j h⟩
  have e : j = 126 := by omega
  subst j
  refine ⟨fun s => c s ^^ rangeSum f 63 63 s,?_,?_⟩
  · intro a b
    have ac : ∀ x y z w : Bool, (x ^^ y ^^ (z ^^ w)) =
        (x ^^ z ^^ (y ^^ w)) := by decide
    simp only [source,sumLinear (t:=63) (n:=63) lin,ac (c a) (c b)]
  · intro i hi
    change (c (r i) ^^ rangeSum f 63 63 (r i)) = decide (i=126)
    rw [arm i hi,sumTap (n:=63) (t:=63) (r:=r) (i:=i) (one i hi)]
    by_cases q : i=126
    · subst i; decide
    · simp [show i<63+63 by omega,q]

theorem both (j : Nat) (c : Bool) (i : Nat) :
    let s := decide (j=i)
    let h := s && c
    (s ^^ h) = (s && !c) ∧ h = (s && c) := by
  cases c <;> simp

theorem gatedCost : 57+63=120 := by decide
#print axioms sumLinear
#print axioms sumTap
#print axioms need120
#print axioms both
#print axioms gatedCost
end Fan
