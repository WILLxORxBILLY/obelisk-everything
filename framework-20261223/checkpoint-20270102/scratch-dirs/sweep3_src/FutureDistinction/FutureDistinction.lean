import Std

namespace Endogenous

def pulse (shift time : Nat) : Prop :=
  ∃ exponent : Nat, time + shift = 2 ^ exponent

private theorem noPowerBetween (exponent n : Nat)
    (above : 2 ^ exponent < n) (below : n < 2 ^ (exponent + 1)) :
    ¬ ∃ other : Nat, n = 2 ^ other := by
  rintro ⟨other, rfl⟩
  by_cases le : other ≤ exponent
  · exact (Nat.not_lt_of_ge (Nat.pow_le_pow_right (by decide) le)) above
  · exact (Nat.not_lt_of_ge (Nat.pow_le_pow_right (by decide)
      (show exponent + 1 ≤ other by omega))) below

/-- An explicit pairwise distinguishing offset exists beyond every prescribed horizon.
Setting shift to zero gives the powers of two. Setting it to one gives the preceding times. -/
theorem pulse_distinguishes_lt (shift a b horizon : Nat) (ordered : a < b) :
    ∃ offset ≥ horizon, pulse shift (a + offset) ∧ ¬ pulse shift (b + offset) := by
  let exponent := b + shift + horizon + 1
  let power : Nat := 2 ^ exponent
  have large : exponent < power := Nat.lt_two_pow_self
  let offset := power - (a + shift)
  have first : a + offset + shift = power := by
    dsimp [exponent] at large
    dsimp [offset]
    omega
  refine ⟨offset, ?_, ⟨exponent, first⟩, ?_⟩
  · dsimp [exponent] at large
    omega
  · apply noPowerBetween exponent (b + offset + shift)
    · omega
    · rw [Nat.pow_succ]
      change b + offset + shift < power * 2
      dsimp [exponent] at large
      omega

def suffix (observe : Nat → Bool) (time : Nat) : Nat → Bool :=
  fun offset => observe (time + offset)

/-- Every two distinct dates have different future observations, even when the
initial observations before the onset do not follow the pulse specification. -/
theorem suffix_injective_after (shift onset : Nat) (observe : Nat → Bool)
    (spec : ∀ time, onset ≤ time → (observe time = true ↔ pulse shift time)) :
    Function.Injective (suffix observe) := by
  intro a b same
  rcases Nat.lt_trichotomy a b with less | equal | greater
  · obtain ⟨offset, late, on, off⟩ := pulse_distinguishes_lt shift a b onset less
    have observed : observe (a + offset) = observe (b + offset) := congrFun same offset
    have active : observe (a + offset) = true := (spec _ (by omega)).mpr on
    exact False.elim (off ((spec _ (by omega)).mp (observed.symm.trans active)))
  · exact equal
  · obtain ⟨offset, late, on, off⟩ := pulse_distinguishes_lt shift b a onset greater
    have observed : observe (a + offset) = observe (b + offset) := congrFun same offset
    have active : observe (b + offset) = true := (spec _ (by omega)).mpr on
    exact False.elim (off ((spec _ (by omega)).mp (observed.trans active)))

theorem suffix_injective (shift : Nat) (observe : Nat → Bool)
    (spec : ∀ time, observe time = true ↔ pulse shift time) :
    Function.Injective (suffix observe) :=
  suffix_injective_after shift 0 observe (fun time _ => spec time)

/-- Determinism forces equal internal states to have equal future observations. -/
theorem state_injective {State : Type} (shift : Nat) (run : Nat → State)
    (advance : State → State) (emit : State → Bool)
    (law : ∀ time, run (time + 1) = advance (run time))
    (spec : ∀ time, emit (run time) = true ↔ pulse shift time) :
    Function.Injective run := by
  intro a b same
  have future (offset : Nat) : run (a + offset) = run (b + offset) := by
    induction offset with
    | zero => exact same
    | succ offset ih =>
      rw [← Nat.add_assoc, ← Nat.add_assoc, law, law, ih]
  apply suffix_injective shift (fun time => emit (run time)) spec
  funext offset
  exact congrArg emit (future offset)

/-- No autonomous deterministic machine with an exhaustive finite state list can
reproduce the pulse stream. -/
theorem no_finite_machine {State : Type} (shift : Nat) (states : List State)
    (run : Nat → State) (advance : State → State) (emit : State → Bool)
    (covers : ∀ time, run time ∈ states)
    (law : ∀ time, run (time + 1) = advance (run time))
    (spec : ∀ time, emit (run time) = true ↔ pulse shift time) : False := by
  let visits := (List.range (states.length + 1)).map run
  have visitsNodup : visits.Nodup := by
    change List.Pairwise (· ≠ ·) ((List.range (states.length + 1)).map run)
    rw [List.pairwise_map]
    exact List.nodup_range.imp (fun distinct equal =>
      distinct (state_injective shift run advance emit law spec equal))
  have subset : visits ⊆ states := by
    intro state seen
    obtain ⟨time, _, rfl⟩ := List.mem_map.mp seen
    exact covers time
  have maxVisits := List.Nodup.length_le_of_subset visitsNodup subset
  simp [visits] at maxVisits
  omega

/-- The same radius-one XOR rule applies at every lattice site. The origin is
the sole initially occupied site. -/
def rule90 : Nat → Int → Bool
  | 0, site => decide (site = 0)
  | time + 1, site => rule90 time (site - 1) ^^ rule90 time (site + 1)

theorem rule90_reflection (time : Nat) (site : Int) :
    rule90 time (-site) = rule90 time site := by
  induction time generalizing site with
  | zero => simp [rule90]
  | succ time ih =>
    simp only [rule90]
    rw [show -site - 1 = -(site + 1) by omega, show -site + 1 = -(site - 1) by omega,
      ih, ih, Bool.xor_comm]

theorem rule90_origin_succ (time : Nat) : rule90 (time + 1) 0 = false := by
  change (rule90 time (-1) ^^ rule90 time 1) = false
  rw [rule90_reflection time 1, Bool.xor_self]

private theorem cancel_middle (a b c : Bool) :
    ((a ^^ b) ^^ (b ^^ c)) = (a ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem rule90_two_steps (time : Nat) (site : Int) :
    rule90 (time + 2) site = (rule90 time (site - 2) ^^ rule90 time (site + 2)) := by
  simp only [rule90]
  rw [show site - 1 - 1 = site - 2 by omega, show site + 1 + 1 = site + 2 by omega,
    show site - 1 + 1 = site by omega, show site + 1 - 1 = site by omega, cancel_middle]

theorem rule90_even_time (time : Nat) :
    (∀ site : Int, rule90 (2 * time) (2 * site) = rule90 time site) ∧
    (∀ site : Int, rule90 (2 * time) (2 * site + 1) = false) := by
  induction time with
  | zero =>
    constructor <;> intro site
    · simp [rule90]
      omega
    · simp [rule90, show 2 * site + 1 ≠ 0 by omega]
  | succ time ih =>
    rw [show 2 * (time + 1) = 2 * time + 2 by omega]
    constructor <;> intro site <;> rw [rule90_two_steps]
    · rw [show 2 * site - 2 = 2 * (site - 1) by omega,
        show 2 * site + 2 = 2 * (site + 1) by omega, ih.1, ih.1]
      rfl
    · rw [show 2 * site + 1 - 2 = 2 * (site - 1) + 1 by omega,
        show 2 * site + 1 + 2 = 2 * (site + 1) + 1 by omega, ih.2, ih.2]
      decide

theorem rule90_odd_time_even_site (time : Nat) (site : Int) :
    rule90 (2 * time + 1) (2 * site) = false := by
  simp only [rule90]
  rw [show 2 * site - 1 = 2 * (site - 1) + 1 by omega, (rule90_even_time time).2,
    (rule90_even_time time).2, Bool.xor_self]

theorem rule90_odd_time_odd_site (time : Nat) (site : Int) :
    rule90 (2 * time + 1) (2 * site + 1) =
      (rule90 time site ^^ rule90 time (site + 1)) := by
  simp only [rule90]
  rw [show 2 * site + 1 - 1 = 2 * site by omega,
    show 2 * site + 1 + 1 = 2 * (site + 1) by omega, (rule90_even_time time).1,
    (rule90_even_time time).1]

theorem rule90_site_one_odd_time (time : Nat) :
    rule90 (2 * time + 1) 1 = (rule90 time 0 ^^ rule90 time 1) :=
  rule90_odd_time_odd_site time 0

theorem rule90_occupied_parity (time : Nat) (site : Int)
    (on : rule90 time site = true) : (site - (time : Int)) % 2 = 0 := by
  induction time generalizing site with
  | zero =>
    have atOrigin : site = 0 := by simpa [rule90] using on
    simp [atOrigin]
  | succ time ih =>
    change (rule90 time (site - 1) ^^ rule90 time (site + 1)) = true at on
    cases left : rule90 time (site - 1) with
    | false =>
      rw [left, Bool.false_xor] at on
      have parity := ih (site + 1) on
      omega
    | true =>
      have parity := ih (site - 1) left
      omega

theorem rule90_adjacent_off (time : Nat) (site : Int)
    (on : rule90 time site = true) :
    rule90 time (site - 1) = false ∧ rule90 time (site + 1) = false := by
  have middleParity := rule90_occupied_parity time site on
  constructor
  · cases left : rule90 time (site - 1)
    · rfl
    · have leftParity := rule90_occupied_parity time (site - 1) left
      omega
  · cases right : rule90 time (site + 1)
    · rfl
    · have rightParity := rule90_occupied_parity time (site + 1) right
      omega

inductive Arrival where
  | silent
  | single
  | double
  deriving DecidableEq, Repr

def classifyArrival (left right : Bool) : Arrival :=
  match left, right with
  | false, false => .silent
  | true, true => .double
  | _, _ => .single

/-- Classify the pair of source sites at time t, whose contributions arrive at
the destination site at time t+1. -/
def arrival (time : Nat) (site : Int) : Arrival :=
  classifyArrival (rule90 time (site - 1)) (rule90 time (site + 1))

theorem arrival_even_time_even_site (time : Nat) (site : Int) :
    arrival (2 * time) (2 * site) = .silent := by
  unfold arrival
  rw [show 2 * site - 1 = 2 * (site - 1) + 1 by omega, (rule90_even_time time).2,
    (rule90_even_time time).2]
  rfl

/-- At an even destination, double the source time and add one. A live middle
site produces a double arrival. An unoccupied middle site preserves the event. -/
theorem arrival_odd_time_even_site (time : Nat) (site : Int) :
    arrival (2 * time + 1) (2 * site) =
      if rule90 time site then .double else arrival time site := by
  unfold arrival
  rw [show 2 * site - 1 = 2 * (site - 1) + 1 by omega, rule90_odd_time_odd_site,
    rule90_odd_time_odd_site, show site - 1 + 1 = site by omega]
  cases occupied : rule90 time site with
  | false => simp
  | true =>
    obtain ⟨left, right⟩ := rule90_adjacent_off time site occupied
    rw [left, right]
    rfl

theorem arrival_even_time_odd_site (time : Nat) (site : Int) :
    arrival (2 * time) (2 * site + 1) =
      classifyArrival (rule90 time site) (rule90 time (site + 1)) := by
  unfold arrival
  rw [show 2 * site + 1 - 1 = 2 * site by omega,
    show 2 * site + 1 + 1 = 2 * (site + 1) by omega, (rule90_even_time time).1,
    (rule90_even_time time).1]

theorem arrival_odd_time_odd_site (time : Nat) (site : Int) :
    arrival (2 * time + 1) (2 * site + 1) = .silent := by
  unfold arrival
  rw [show 2 * site + 1 - 1 = 2 * site by omega,
    show 2 * site + 1 + 1 = 2 * (site + 1) by omega, rule90_odd_time_even_site,
    rule90_odd_time_even_site]
  rfl

theorem arrival_odd_site_ne_double (time : Nat) (site : Int) :
    arrival time (2 * site + 1) ≠ .double := by
  rcases Nat.mod_two_eq_zero_or_one time with even | odd
  · have split : time = 2 * (time / 2) := by omega
    suffices arrival (2 * (time / 2)) (2 * site + 1) ≠ .double by
      exact (congrArg (fun t => arrival t (2 * site + 1) ≠ .double) split).mpr this
    rw [arrival_even_time_odd_site]
    cases occupied : rule90 (time / 2) site with
    | false => cases rule90 (time / 2) (site + 1) <;> decide
    | true => rw [(rule90_adjacent_off (time / 2) site occupied).2]; decide
  · have split : time = 2 * (time / 2) + 1 := by omega
    rw [split, arrival_odd_time_odd_site]
    decide

/-- The event at a destination is recorded on arrival. -/
def incoming : Nat → Int → Arrival
  | 0, _ => .silent
  | time + 1, site => arrival time site

theorem rule90_eq_true_iff_single (time : Nat) (site : Int) (unseeded : site ≠ 0) :
    rule90 time site = true ↔ incoming time site = .single := by
  cases time with
  | zero => simp [rule90, incoming, unseeded]
  | succ time =>
    simp only [rule90, incoming, arrival]
    cases rule90 time (site - 1) <;> cases rule90 time (site + 1) <;> decide

theorem incoming_odd_time_even_site (time : Nat) (site : Int) :
    incoming (2 * time + 1) (2 * site) = .silent :=
  arrival_even_time_even_site time site

/-- If two time steps are composed at an even unseeded destination, a prior
single arrival forces a double. Otherwise the current event is preserved. -/
theorem incoming_even_time_even_site (time : Nat) (site : Int) (unseeded : site ≠ 0) :
    incoming (2 * (time + 1)) (2 * site) =
      if incoming time site = .single then .double else incoming (time + 1) site := by
  rw [show 2 * (time + 1) = (2 * time + 1) + 1 by omega]
  change arrival (2 * time + 1) (2 * site) =
    if incoming time site = .single then .double else arrival time site
  rw [arrival_odd_time_even_site]
  simp only [rule90_eq_true_iff_single time site unseeded]

theorem incoming_odd_site_ne_double (time : Nat) (site : Int) :
    incoming time (2 * site + 1) ≠ .double := by
  cases time with
  | zero =>
    change Arrival.silent ≠ Arrival.double
    decide
  | succ time => exact arrival_odd_site_ne_double time site

private theorem pulse_even_time (time : Nat) (positive : 0 < time) :
    ¬ pulse 1 (2 * time) := by
  rintro ⟨exponent, equal⟩
  cases exponent with
  | zero => simp at equal; omega
  | succ exponent => rw [Nat.pow_succ] at equal; omega

private theorem pulse_odd_time (time : Nat) : pulse 1 (2 * time + 1) ↔ pulse 1 time := by
  constructor
  · rintro ⟨exponent, equal⟩
    cases exponent with
    | zero => simp at equal
    | succ exponent =>
      refine ⟨exponent, ?_⟩
      rw [Nat.pow_succ] at equal
      omega
  · rintro ⟨exponent, equal⟩
    refine ⟨exponent + 1, ?_⟩
    rw [Nat.pow_succ]
    omega

/-- A fixed observer at site +1 sees the pulse times 1, 3, 7, 15, ... . -/
theorem rule90_site_one_pulse (time : Nat) :
    rule90 time 1 = true ↔ pulse 1 time ∧ 0 < time := by
  induction time using Nat.strongRecOn with
  | ind time ih =>
    by_cases zero : time = 0
    · subst time
      simp [rule90]
    · rcases Nat.mod_two_eq_zero_or_one time with even | odd
      · have split : time = 2 * (time / 2) := by omega
        have positive : 0 < time / 2 := by omega
        have off : rule90 time 1 = false :=
          (congrArg (rule90 · 1) split).trans ((rule90_even_time (time / 2)).2 0)
        have notPulse : ¬ pulse 1 time := fun occurs =>
          pulse_even_time (time / 2) positive ((congrArg (pulse 1) split).mp occurs)
        simp [off, notPulse]
      · have split : time = 2 * (time / 2) + 1 := by omega
        by_cases small : time / 2 = 0
        · have one : time = 1 := by omega
          subst time
          have active : rule90 1 1 = true := by decide
          exact ⟨fun _ => ⟨⟨1, by decide⟩, by decide⟩, fun _ => active⟩
        · have smaller : time / 2 < time := by omega
          have positive : 0 < time / 2 := by omega
          have simplified : rule90 time 1 = rule90 (time / 2) 1 := by
            calc
              rule90 time 1 = rule90 (2 * (time / 2) + 1) 1 := congrArg (rule90 · 1) split
              _ = _ := by
                rw [rule90_site_one_odd_time, show rule90 (time / 2) 0 = false by
                  obtain ⟨previous, eq⟩ := Nat.exists_eq_succ_of_ne_zero small
                  rw [eq]
                  exact rule90_origin_succ previous, Bool.false_xor]
          have pulseIff : pulse 1 time ↔ pulse 1 (time / 2) := by
            exact (Iff.of_eq (congrArg (pulse 1) split)).trans (pulse_odd_time (time / 2))
          rw [simplified, ih (time / 2) smaller, pulseIff]
          simp [positive, Nat.pos_of_ne_zero zero]

/-- The center's local exposure reports whether both of its neighbors are live. -/
def centerExposure (time : Nat) : Bool :=
  rule90 time (-1) && rule90 time 1

theorem centerExposure_eq_site_one (time : Nat) :
    centerExposure time = rule90 time 1 := by
  simp [centerExposure, rule90_reflection time 1]

theorem centerExposure_pulse (time : Nat) :
    centerExposure time = true ↔ pulse 1 time ∧ 0 < time := by
  rw [centerExposure_eq_site_one, rule90_site_one_pulse]

theorem centerExposure_powers_minus_one (time : Nat) : centerExposure time = true ↔
    ∃ exponent : Nat, 1 ≤ exponent ∧ time = 2 ^ exponent - 1 := by
  rw [centerExposure_pulse]
  constructor
  · rintro ⟨⟨exponent, equal⟩, positive⟩
    exact ⟨exponent, by
      cases exponent with
      | zero => simp at equal; omega
      | succ exponent => omega, by omega⟩
  · rintro ⟨exponent, positive, equal⟩
    have large : 1 < 2 ^ exponent := Nat.one_lt_two_pow (by omega)
    exact ⟨⟨exponent, by omega⟩, by omega⟩

theorem rule90_suffixes_distinct :
    Function.Injective (suffix centerExposure) := by
  apply suffix_injective_after 1 1
  intro time afterOnset
  rw [centerExposure_pulse]
  simp [show 0 < time by omega]

/-- Any autonomous deterministic machine generating the local exposure would
need infinitely many reachable states. -/
theorem no_finite_rule90_generator {State : Type} (states : List State)
    (run : Nat → State) (advance : State → State) (emit : State → Bool)
    (covers : ∀ time, run time ∈ states)
    (law : ∀ time, run (time + 1) = advance (run time))
    (correct : ∀ time, emit (run time) = centerExposure time) : False := by
  apply no_finite_machine 2 states (fun time => run (time + 1)) advance emit
  · intro time
    exact covers (time + 1)
  · intro time
    exact law (time + 1)
  · intro time
    rw [correct, centerExposure_pulse]
    simp [pulse, Nat.add_assoc]

end Endogenous
