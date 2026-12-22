import Precision
import Mathlib.Tactic.Ring

/-! The First Reading Theorem. The observer sees all four nine-bin
readings *before* the instrument writes to the state. Index zero is
the first reading. A transcript with last index n has length n+1. -/

set_option autoImplicit false
namespace ExchangeMemory.Persistent.FirstReading
open Finset Precision
abbrev Setting := Fin 10
def reset : Setting := 0
def partialWrite : Setting := 1
def passive : Setting := 9

/-- Denominator of the pre-read fraction of pi. Each half-bin is 2D
    units wide, so its midpoint is exactly representable. -/
def M : ℕ := 36 * D

def initial (x : Start) : ℕ := 36 * exactWire 2 x

def cell (u : ℕ) := u / (2 * D)
def offset (u : ℕ) := u % (2 * D)

/-- For λ=a/9 this gives the post-write numerator with denominator 9M.
    The terms are cell base, midpoint weight and live offset weight. -/
def write (a : Setting) (u : ℕ) : ℕ :=
  18 * D * cell u + (9 - a.val) * D + a.val * offset u

/-- Multiply by (-3)^4=81, cancel the factor 9, then reduce modulo M. -/
def next (a : Setting) (u : ℕ) : ℕ := 9 * write a u % M

def state (a : Setting) (n : ℕ) (x : Start) : ℕ :=
  (next a)^[n] (initial x)

def quantize (u : ℕ) := 9 * (u % M) / M
def signature (u : ℕ) : Signature :=
  (quantize u, quantize (u+18*D), quantize (M-u), quantize (54*D-u))

def reading (a : Setting) (n : ℕ) (x : Start) := signature (state a n x)
def history (a : Setting) (n : ℕ) (x : Start) (i : Fin (n+1)) := reading a i.val x

/-- The lookup decoder is unrestricted. The number k counts possible
    auxiliary labels, even when zero bits are used (k=1). -/
abbrev Recovers {R : Type} (r : Start → R) (k : ℕ) :=
  Feasible univ r (fun f : R → Start => f) k

theorem step (a : Setting) (n : ℕ) (x : Start) :
    state a (n+1) x = next a (state a n x) :=
  Function.iterate_succ_apply' _ _ _

theorem before (a : Setting) : reading a 0 = bins 0 := by
  funext x
  change signature (initial x) = bins 0 x
  exact (show ∀ y, signature (initial y) = bins 0 y by decide +kernel) x

theorem first_pairs (a : Setting) (x : Start) :
    ∃! y, y ≠ x ∧ reading a 0 x = reading a 0 y := by
  rw [before]
  exact paired 0 x

theorem first_labels (a : Setting) (k : ℕ) :
    Recovers (reading a 0) k ↔ 2 ≤ k := by
  rw [before]
  exact individual 0 k

theorem reset_action :
    (∀ x, cell (initial x) = 2 * pairBin 0 x) ∧
    (∀ x, state reset 1 x = 9 * D) ∧
    next reset (9 * D) = 9 * D ∧ signature (9 * D) = (2,6,6,2) := by
  decide +kernel

theorem reset_state (n : ℕ) (x : Start) : state reset (n+1) x = 9 * D := by
  induction n with
  | zero => exact reset_action.2.1 x
  | succ n ih => rw [step,ih]; exact reset_action.2.2.1

theorem reset_reading (n : ℕ) (x : Start) :
    reading reset (n+1) x = (2,6,6,2) := by
  unfold reading
  rw [reset_state]
  exact reset_action.2.2.2

theorem passive_table : ∀ j : Time, ∀ x, reading passive j.val x = bins j x := by
  decide +kernel

theorem weak_table : ∀ j : Time, ∀ x,
    reading partialWrite (2*j.val) x = bins j x ∧
    (j.val < 6 → reading partialWrite (2*j.val+1) x = (3,7,5,1)) := by
  decide +kernel

theorem fourteenth : ∀ x, reading partialWrite 13 x =
    if x.val < 5 then (3,7,5,1) else (3,8,5,0) := by decide +kernel

theorem periodic :
    (∀ x, state partialWrite 33 x = initial x) ∧
    (∀ x, state passive 33 x = initial x) := by decide +kernel

theorem live_orbits {a : Setting} (per : ∀ x, state a 33 x = initial x)
    (n : ℕ) : Function.Injective (state a n) := by
  intro x y e
  have same (u : Start) : state a (33*n) u = initial u := by
    unfold state
    rw [Function.iterate_mul]
    exact Function.iterate_fixed (per u) n
  have eq : initial x = initial y := by
    rw [← same x, ← same y]
    have h := congrArg ((next a)^[33*n-n]) e
    unfold state at *
    rw [← Function.iterate_add_apply, ← Function.iterate_add_apply,
      Nat.sub_add_cancel (by omega : n ≤ 33*n)] at h
    exact h
  exact (show ∀ x y, initial x = initial y → x = y by decide +kernel) _ _ eq

section Recovery
variable {R T : Type}

/-- One criterion for every deterministic readout with lookup allowed.
    A k-label bank suffices exactly when no fiber has more than k starts. -/
theorem fiber_cost [DecidableEq R] (r : Start → R) (k : ℕ) :
    Recovers r k ↔ ∀ y, (fiber univ r y).card ≤ k :=
  unrestricted_iff _ _ _

theorem injective_cost (r : Start → R) (inj : Function.Injective r) :
    Recovers r 1 :=
  ⟨fun _ => Function.invFun r, fun _ => 0, fun x => Function.leftInverse_invFun inj x.val⟩

theorem uniform_cost (r : Start → R) (same : ∀ x y, r x = r y) (k : ℕ) :
    Recovers r k ↔ 8 ≤ k := by
  classical
  rw [fiber_cost]
  constructor
  · intro bound
    have h := bound (r 0)
    have eq : fiber univ r (r 0) = univ := by
      ext x
      exact ⟨fun _ => mem_univ _, fun hx => mem_filter.mpr ⟨hx,same x 0⟩⟩
    rw [eq] at h
    simpa [Start] using h
  · intro le y
    apply le_trans (card_filter_le _ _)
    simpa [Start] using le

/-- Re-encoding a record preserves its cost if it neither joins nor
    separates any pair of starts. -/
theorem same_collisions (r : Start → R) (s : Start → T)
    (eq : ∀ x y, r x = r y ↔ s x = s y) (k : ℕ) : Recovers r k ↔ Recovers s k := by
  classical
  rw [fiber_cost, fiber_cost]
  have transfer {U V : Type} [DecidableEq U] [DecidableEq V] (u : Start → U) (v : Start → V)
      (h : ∀ x y, u x = u y → v x = v y)
      (bound : ∀ a, (fiber univ v a).card ≤ k) (b : U) :
      (fiber univ u b).card ≤ k := by
    by_cases ex : ∃ y, u y = b
    · obtain ⟨y, rfl⟩ := ex
      apply le_trans _ (bound (v y))
      apply card_le_card
      intro x hx
      exact mem_filter.mpr ⟨mem_univ _, h x y (mem_filter.mp hx).2⟩
    · have empty : fiber univ u b = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        exact fun x hx => ex ⟨x, (mem_filter.mp hx).2⟩
      simp [empty]
  exact ⟨transfer s r (fun x y => (eq x y).mpr), transfer r s (fun x y => (eq x y).mp)⟩

theorem two_readings {a : Setting} {n : ℕ} (i : Fin (n+1))
    (h : ∀ x, reading a i.val x = bins 1 x) : Recovers (history a n) 1 := by
  apply injective_cost
  intro x y e
  by_contra diff
  have eq (j : Fin (n+1)) : reading a j.val x = reading a j.val y := congrFun e j
  have a0 : bins 0 x = bins 0 y := by rw [← before a]; exact eq 0
  have a1 : bins 1 x = bins 1 y := by rw [← h, ← h]; exact eq i
  obtain ⟨j, _, only⟩ := once x y diff
  exact (by decide : (0:Time) ≠ 1) ((only 0 a0).trans (only 1 a1).symm)

end Recovery

theorem reset_history (n k : ℕ) : Recovers (history reset n) k ↔ 2 ≤ k := by
  apply Iff.trans _ (first_labels reset k)
  apply same_collisions
  intro x y
  constructor
  · exact fun eq => congrFun eq (0 : Fin (n+1))
  · intro eq
    funext i
    change reading reset i.val x = reading reset i.val y
    cases i.val with
    | zero => exact eq
    | succ m => rw [reset_reading,reset_reading]

theorem reset_latest (n k : ℕ) : Recovers (reading reset (n+1)) k ↔ 8 ≤ k :=
  uniform_cost _ (fun x y => (reset_reading n x).trans (reset_reading n y).symm) k

theorem passive_history (n : ℕ) : Recovers (history passive (n+1)) 1 :=
  two_readings ⟨1,by omega⟩ (passive_table 1)

theorem quiet : ∀ x, reading partialWrite 1 x = (3,7,5,1) :=
  fun x => (weak_table 0 x).2 (by decide)

theorem quiet_latest (k : ℕ) : Recovers (reading partialWrite 1) k ↔ 8 ≤ k :=
  uniform_cost _ (fun x y => (quiet x).trans (quiet y).symm) k

theorem quiet_history (k : ℕ) : Recovers (history partialWrite 1) k ↔ 2 ≤ k := by
  apply Iff.trans _ (first_labels partialWrite k)
  apply same_collisions
  intro x y
  constructor
  · exact fun eq => congrFun eq (0 : Fin 2)
  · intro eq
    funext i
    have h : i.val = 0 ∨ i.val = 1 := by omega
    change reading partialWrite i.val x = reading partialWrite i.val y
    rcases h with z|o
    · rw [z]; exact eq
    · rw [o,quiet,quiet]

theorem return_history (n : ℕ) : Recovers (history partialWrite (n+2)) 1 :=
  two_readings ⟨2,by omega⟩ (fun x => (weak_table 1 x).1)
end ExchangeMemory.Persistent.FirstReading

namespace ExchangeMemory.Persistent.FirstReading
open Finset Precision

theorem bit_threshold {R : Type} {r : Start → R} {a : ℕ}
    (h : ∀ k, Recovers r k ↔ 2^a ≤ k) (b : ℕ) :
    Recovers r (2^b) ↔ a ≤ b := by
  rw [h]
  constructor
  · intro le
    by_contra small
    exact Nat.not_le_of_lt (Nat.pow_lt_pow_right (by decide : 1 < (2:ℕ)) (by omega : b < a)) le
  · exact Nat.pow_le_pow_right (by decide)

/-- Reading one and reading three alone already suffice. -/
theorem first_and_third :
    Recovers (fun x => (reading partialWrite 0 x, reading partialWrite 2 x)) 1 := by
  apply injective_cost
  intro x y e
  by_contra diff
  have a0 : reading partialWrite 0 x = reading partialWrite 0 y := congrArg Prod.fst e
  have a1 : reading partialWrite 2 x = reading partialWrite 2 y := congrArg Prod.snd e
  rw [before] at a0
  have h (z : Start) : reading partialWrite 2 z = bins 1 z := (weak_table 1 z).1
  rw [h,h] at a1
  obtain ⟨j, _, only⟩ := once x y diff
  exact (by decide : (0 : Time) ≠ 1) ((only 0 a0).trans (only 1 a1).symm)

/-- The First Reading Theorem. In the reset arm a nonempty transcript
    costs one bit, whereas a single later read costs three. In the passive
    arm the first two reads together require no backup. -/
theorem first_reading (n b : ℕ) :
    (∀ x, ∃! y, y ≠ x ∧ reading reset 0 x = reading reset 0 y) ∧
    (∀ x, state reset (n+1) x = 9 * D) ∧
    (∀ x, reading reset (n+1) x = (2,6,6,2)) ∧
    (Recovers (history reset n) (2^b) ↔ 1 ≤ b) ∧
    (Recovers (reading reset (n+1)) (2^b) ↔ 3 ≤ b) ∧
    Recovers (history passive (n+1)) 1 :=
  ⟨first_pairs reset, reset_state n, reset_reading n,
   bit_threshold (a := 1) (reset_history n) b, bit_threshold (a := 3) (reset_latest n) b,
   passive_history n⟩

/-- The Silent Reading Theorem. With λ=1/9 the second observed tuple
    is constant, even though all exact pre-read states remain distinct. -/
theorem silent_reading (n b : ℕ) :
    (∀ x, reading partialWrite 1 x = (3,7,5,1)) ∧
    Function.Injective (state partialWrite n) ∧
    (Recovers (reading partialWrite 1) (2^b) ↔ 3 ≤ b) ∧
    (Recovers (history partialWrite 1) (2^b) ↔ 1 ≤ b) ∧
    Recovers (fun x => (reading partialWrite 0 x, reading partialWrite 2 x)) 1 ∧
    Recovers (history partialWrite (n+2)) 1 :=
  ⟨quiet, live_orbits periodic.1 n, bit_threshold (a := 3) quiet_latest b,
   bit_threshold (a := 1) quiet_history b, first_and_third, return_history n⟩
end ExchangeMemory.Persistent.FirstReading
open ExchangeMemory.Persistent
#print axioms FirstReading.before
#print axioms FirstReading.first_pairs
#print axioms FirstReading.reset_action
#print axioms FirstReading.passive_table
#print axioms FirstReading.weak_table
#print axioms FirstReading.fourteenth
#print axioms FirstReading.periodic
#print axioms FirstReading.live_orbits
#print axioms FirstReading.fiber_cost
#print axioms FirstReading.same_collisions
#print axioms FirstReading.reset_history
#print axioms FirstReading.reset_latest
#print axioms FirstReading.passive_history
#print axioms FirstReading.quiet_latest
#print axioms FirstReading.quiet_history
#print axioms FirstReading.first_and_third
#print axioms FirstReading.first_reading
#print axioms FirstReading.silent_reading

namespace ExchangeMemory.Persistent.FirstReading
open Precision
/-- Exact update identities on the integer lattice underlying the example. -/
theorem passive_formula (u : ℕ) : write passive u = 9 * u := by
  change 18 * D * cell u + 0 * D + 9 * offset u = 9 * u
  have eu : 2 * D * cell u + offset u = u := Nat.div_add_mod _ _
  calc
    _ = 9*(2*D*cell u + offset u) := by ring
    _ = 9*u := by rw [eu]

theorem weak_formula (u : ℕ) : next partialWrite u = (9 * u) % M := by
  have eu : 2 * D * cell u + offset u = u := Nat.div_add_mod _ _
  have eq : 9 * write partialWrite u = 9*u + M*(4*cell u+2) := by
    change 9 * (18 * D * cell u + 8 * D + 1 * offset u) = _
    unfold M
    calc
      _ = 9*(2*D*cell u + offset u) + 36*D*(4*cell u+2) := by ring
      _ = _ := by rw [eu]
  unfold next
  rw [eq,Nat.add_mul_mod_self_left]

theorem reset_formula (u : ℕ) :
    next reset u = if cell u % 2 = 0 then 9*D else 27*D := by
  change 9 * (18*D*cell u + 9*D+0*offset u) % M = _
  generalize cell u = c
  have eq := Nat.div_add_mod c 2
  have rem : c%2 = 0 ∨ c%2 = 1 := by omega
  rcases rem with h|h
  · rw [ite_eq_left h]
    rw [h, Nat.add_zero] at eq
    have e : 9 * (18*D*c + 9*D+0*offset u) = 9*D + M*(9*(c/2)+2) := by
      unfold M
      conv => lhs; rw [← eq]
      ring
    rw [e,Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by decide : 9*D < M)]
  · rw [ite_eq_right (by omega : c%2 ≠ 0)]
    rw [h] at eq
    have e : 9 * (18*D*c + 9*D+0*offset u) = 27*D + M*(9*(c/2)+6) := by
      unfold M
      conv => lhs; rw [← eq]
      ring
    rw [e,Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by decide : 27*D < M)]

theorem exact_writes {a : Setting} (per : ∀ x, state a 33 x = initial x) (n : ℕ) :
    Function.Injective (fun x => write a (state a n x)) := by
  intro x y eq
  apply live_orbits per (n+1)
  rw [step,step]
  unfold next
  change write a (state a n x) = write a (state a n y) at eq
  rw [eq]

end ExchangeMemory.Persistent.FirstReading
#print axioms FirstReading.passive_formula
#print axioms FirstReading.weak_formula
#print axioms FirstReading.reset_formula
#print axioms FirstReading.exact_writes

namespace ExchangeMemory.Persistent.FirstReading
open Finset Precision

theorem passive_step (u : ℕ) : next passive u = (81*u) % M := by
  unfold next
  rw [passive_formula,← Nat.mul_assoc]

theorem two_ticks (u : ℕ) : next passive u = next partialWrite (next partialWrite u) := by
  rw [passive_step,weak_formula,weak_formula,Nat.mul_mod_mod,← Nat.mul_assoc]

private theorem jump (f g : ℕ → ℕ) (eq : ∀ x, f x = g (g x)) (n y : ℕ) :
    f^[n] y = g^[2*n] y := by
  have h : f = g^[2] := funext eq
  rw [h, Function.iterate_mul]

theorem twice (n : ℕ) (x : Start) :
    state passive n x = state partialWrite (2*n) x := by
  exact jump (next passive) (next partialWrite) two_ticks n (initial x)

theorem reduce_time {a : Setting} (per : ∀ x, state a 33 x = initial x) (n : ℕ) (x : Start) :
    state a n x = state a (n%33) x := by
  have h : state a (33 * (n/33)) x = initial x := by
    unfold state
    rw [Function.iterate_mul]
    exact Function.iterate_fixed (per x) (n / 33)
  have eq : n = n%33 + 33*(n/33) := by
    rw [Nat.add_comm,Nat.div_add_mod]
  conv => lhs; rw [eq]
  change (next a)^[n%33 + 33*(n/33)] (initial x) = _
  rw [Function.iterate_add_apply]
  exact congrArg ((next a)^[n%33]) h

def doubleTime (j : Fin 33) : Fin 33 := ⟨2*j.val%33, Nat.mod_lt _ (by decide)⟩
def halfTime (j : Fin 33) : Fin 33 := ⟨17*j.val%33, Nat.mod_lt _ (by decide)⟩

def clock : Fin 33 ≃ Fin 33 where
  toFun := doubleTime
  invFun := halfTime
  left_inv := by unfold Function.LeftInverse; decide +kernel
  right_inv := by unfold Function.RightInverse Function.LeftInverse; decide +kernel

def cycleRead (a : Setting) (j : Fin 33) (x : Start) := reading a j.val x

theorem permutes (j : Fin 33) (x : Start) :
    cycleRead passive j x = cycleRead partialWrite (clock j) x := by
  unfold cycleRead reading
  rw [twice,reduce_time periodic.1]
  rfl

theorem clock_equivalence (k : ℕ) :
    Admits univ (cycleRead passive) decoder Set.univ k ↔
    Admits univ (cycleRead partialWrite) decoder Set.univ k := by
  constructor
  · rintro ⟨label,banks⟩
    refine ⟨label,?_⟩
    intro t _
    obtain ⟨bank,good⟩ := banks (clock.symm t) (Set.mem_univ _)
    refine ⟨bank, ?_⟩
    intro x
    have e := good x
    rw [permutes,Equiv.apply_symm_apply] at e
    exact e
  · rintro ⟨label,banks⟩
    refine ⟨label,?_⟩
    intro t _
    obtain ⟨bank,good⟩ := banks (clock t) (Set.mem_univ _)
    refine ⟨bank, ?_⟩
    intro x
    rw [permutes]
    exact good x

theorem full_cycle (k : ℕ) :
    Admits univ (cycleRead passive) decoder Set.univ k ↔ 8 ≤ k := by
  rw [clock_equivalence]
  constructor
  · intro ok
    exact (quiet_latest k).mp (ok.single (t := 1) (Set.mem_univ _))
  · intro enough
    apply Admits.widen _ enough
    exact ⟨fun x => x.val,fun _ _ => ⟨fun i _ => i, fun _ => rfl⟩⟩

/-- The Hidden Clock Theorem. All indices count reads starting at zero.
    Knowing the index and seeing one record from a full cycle still costs
    three bits. Retaining the entire ordered transcript is a different task. -/
theorem hidden_clock (n k : ℕ) :
    (∀ x, state passive n x = state partialWrite ((2*n)%33) x) ∧
    (∀ x, reading passive n x = reading partialWrite ((2*n)%33) x) ∧
    (∀ j x, cycleRead passive j x = cycleRead partialWrite (clock j) x) ∧
    (Admits univ (cycleRead passive) decoder Set.univ k ↔ 8 ≤ k) ∧
    (Admits univ (cycleRead partialWrite) decoder Set.univ k ↔ 8 ≤ k) := by
  have matchState (x : Start) := (twice n x).trans (reduce_time periodic.1 (2*n) x)
  exact ⟨matchState, fun x => congrArg signature (matchState x), permutes,
    full_cycle k, (clock_equivalence k).symm.trans (full_cycle k)⟩
end ExchangeMemory.Persistent.FirstReading
#print axioms FirstReading.passive_step
#print axioms FirstReading.two_ticks
#print axioms FirstReading.twice
#print axioms FirstReading.reduce_time
#print axioms FirstReading.permutes
#print axioms FirstReading.clock_equivalence
#print axioms FirstReading.full_cycle
#print axioms FirstReading.hidden_clock
