import Obelisk.Recovery
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fintype.EquivFin

namespace Recursive
def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

-- Once a record is all that remains, downstream computation cannot split it.
theorem downstream {X S T U : Type} (r : X → S) (g : S → T) (q : X → U)
    (ok : Recovers (fun x => g (r x)) q) : Recovers r q := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres] at *
  exact fun x y h => ok x y (congrArg g h)

theorem noFixedSize {S : Type} [Finite S] (r : ℤ → S) :
    ¬ Recovers r id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have inj : Function.Injective r := fun x y eq => h x y eq
  exact Infinite.not_finite (Finite.of_injective r inj)

-- Signs label the two input channels. Integers belong to the specification,
-- not to the state of an observer.
abbrev Word := List Bool
def net : Word → ℤ
  | [] => 0
  | c :: w => (if c then 1 else -1) + net w

theorem netAppend (x y : Word) : net (x ++ y) = net x + net y := by
  induction x with
  | nil => simp [net]
  | cons c x ih => simp [net,ih,add_assoc]

def opposite : Word → Word := List.map Bool.not
theorem netOpp (x : Word) : net (opposite x) = -net x := by
  induction x with
  | nil => rfl
  | cons c w ih =>
    change net ((!c) :: opposite w) = -net (c :: w)
    cases c <;> simp only [net,ih] <;> simp <;> omega

theorem repeats (c : Bool) (n : ℕ) :
    net (List.replicate n c) = if c then (n : ℤ) else -(n : ℤ) := by
  induction n with
  | zero => simp [net]
  | succ n ih =>
    rw [List.replicate_succ,net,ih]
    cases c <;> simp; omega

def wordFor : ℤ → Word
  | .ofNat n => List.replicate n true
  | .negSucc n => List.replicate (n+1) false

theorem realizes (n : ℤ) : net (wordFor n) = n := by
  cases n <;> simp [wordFor,repeats, Int.negSucc_eq]

-- External task: are the two channel multiplicities equal after a continuation?
def balance (x y : Word) : Prop := net (x ++ y) = 0

theorem sameFuture (x y : Word) : balance x = balance y ↔ net x = net y := by
  constructor
  · intro h
    have e : balance y (opposite x) := by
      rw [← h]
      simp [balance,netAppend,netOpp]
    simp only [balance,netAppend,netOpp] at e
    omega
  · intro h
    funext z
    simp [balance,netAppend,h]

theorem balanceIff {S : Type} (r : Word → S) : Recovers r balance ↔ Recovers r net := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres,
      Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => (sameFuture x y).mp (h x y e),
    fun h x y e => (sameFuture x y).mpr (h x y e)⟩

theorem noFiniteBalance {S : Type} [Finite S] (r : Word → S) : ¬ Recovers r balance := by
  rw [balanceIff, Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  apply noFixedSize (fun n => r (wordFor n))
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  simpa [realizes] using h (wordFor x) (wordFor y) e

-- A dynamic realization. At each finite time keep a finite list of
-- unmatched channel tokens. The last token is at the front.
def push (c : Bool) : Word → Word
  | [] => [c]
  | d :: t => if c = d then c :: d :: t else t

def store (w : Word) := w.foldl (fun t c => push c t) []

theorem pushed (c : Bool) (w : Word) :
    net (push c w) = net w + (if c then 1 else -1) := by
  cases w with
  | nil => simp [push,net]
  | cons d t => cases c <;> cases d <;> simp [push,net] <;> omega

theorem faithful (w : Word) : net (store w) = net w := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    have st : store (w ++ [c]) = push c (store w) := by simp [store]
    rw [st,pushed,ih,netAppend]
    simp [net]

theorem liveMemory : Recovers store balance := by
  rw [balanceIff,Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  rw [← faithful x, ← faithful y,h]

end Recursive
namespace Recursive
open Equiv
-- Each finite stage is the orbit of a blank profile under one reversible
-- action. These profiles already identify every invisible opposite pair.
structure Stage where
  S : Type
  fin : Finite S
  p : Perm S
  blank : S
  reach : ∀ x : S, ∃ z : ℤ, (p ^ z) blank = x

namespace Stage
variable (s : Stage)
noncomputable def period := orderOf s.p
def atNet (z : ℤ) := (s.p ^ z) s.blank
theorem positive : 0 < s.period := by
  let := s.fin
  exact orderOf_pos _

theorem cycle (x y : ℤ) : s.atNet x = s.atNet y ↔ (s.period : ℤ) ∣ y - x := by
  rw [← Int.modEq_iff_dvd, period, ← zpow_eq_zpow_iff_modEq (x := s.p)]
  constructor
  · intro h
    apply Perm.ext
    intro t
    obtain ⟨i,rfl⟩ := s.reach t
    have exchange (n : ℤ) : (s.p ^ n) ((s.p ^ i) s.blank) =
        (s.p ^ i) ((s.p ^ n) s.blank) := by
      rw [← Perm.mul_apply, ← zpow_add, add_comm, zpow_add, Perm.mul_apply]
    rw [exchange,exchange y]
    exact congrArg (s.p ^ i) h
  · intro h
    rw [atNet, atNet, h]

theorem finiteReturn : s.atNet 0 = s.atNet s.period := by
  rw [cycle,sub_zero]

-- A recoverable refinement of an old stage must have multiple period.
theorem refineIff (t : Stage) : Recovers t.atNet s.atNet ↔ s.period ∣ t.period := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have e := (s.cycle _ _).mp (h _ _ t.finiteReturn)
    rwa [sub_zero,Int.ofNat_dvd] at e
  · intro h x y eq
    exact (s.cycle _ _).mpr (dvd_trans (Int.ofNat_dvd.mpr h) ((t.cycle _ _).mp eq))

-- Isolating the old return is exactly proper growth, given refinement.
theorem strictIff (t : Stage) (h : Recovers t.atNet s.atNet) :
    t.atNet 0 ≠ t.atNet s.period ↔ ∃ k : ℕ, 2 ≤ k ∧ t.period = s.period * k := by
  rw [ne_eq,t.cycle,sub_zero,Int.ofNat_dvd]
  constructor
  · intro ne
    obtain ⟨k,hk⟩ := (s.refineIff t).mp h
    refine ⟨k,?_,hk⟩
    have pos := t.positive
    by_contra! lt
    rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl
    · simp [hk] at pos
    · exact ne (by simp [hk])
  · rintro ⟨k,hk,e⟩ dv
    have le := Nat.le_of_dvd s.positive dv
    have big := Nat.mul_le_mul_left s.period hk
    have pos := s.positive
    omega

-- The all-depth profile is a mathematical separating family, not a
-- physically installed infinite register.
def view (a : ℕ → Stage) (z : ℤ) : ∀ i, (a i).S := fun i => (a i).atNet z

theorem separates (a : ℕ → Stage) :
    Recovers (view a) id ↔ ∀ b : ℕ, ∃ i, b < (a i).period := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h b
    by_contra! bounded
    have e : view a 0 = view a b.factorial := by
      funext i
      exact ((a i).cycle _ _).mpr (by
        rw [sub_zero,Int.ofNat_dvd]
        exact Nat.dvd_factorial (a i).positive (bounded i))
    have z : (0 : ℤ) = b.factorial := h _ _ e
    have p := Nat.factorial_pos b
    omega
  · intro h x y eq
    change x = y
    by_contra ne
    obtain ⟨i,hi⟩ := h (y-x).natAbs
    have dv := ((a i).cycle x y).mp (congrFun eq i)
    have le := Int.natAbs_le_of_dvd_ne_zero dv (by omega)
    omega

theorem finitePrefix (a : ℕ → Stage) (k : ℕ) :
    ¬ Recovers (fun z : ℤ => fun i : Fin k => (a i.val).atNet z) id := by
  let : ∀ i : Fin k, Finite (a i.val).S := fun i => (a i.val).fin
  exact noFixedSize _

end Stage
end Recursive

namespace Recursive.Stage
variable (a : ℕ → Stage)

-- A bounded observer followed by any deterministic tower can simply keep cycling.
theorem duplicate (s : Stage) : ¬ Recovers (view (fun _ => s)) id := by
  rw [separates]
  intro h
  obtain ⟨_,e⟩ := h s.period
  exact (Nat.lt_irrefl _ e)

-- Even adaptive queries that stop in finite time on z see a collision.
theorem finiteTranscript (z : ℤ) (is : List ℕ) :
    ∃ w : ℤ, z ≠ w ∧ ∀ i ∈ is, (a i).atNet z = (a i).atNet w := by
  induction is with
  | nil => exact ⟨z+1,by omega, by simp⟩
  | cons i is ih =>
    obtain ⟨w,ne,h⟩ := ih
    refine ⟨z + (w-z) * (a i).period,?_,?_⟩
    · have pos := (a i).positive
      have nz : (w-z) * (a i).period ≠ 0 := mul_ne_zero (by omega) (by omega)
      omega
    · intro j hj
      rw [cycle,add_sub_cancel_left]
      rcases List.mem_cons.mp hj with rfl | mem
      · exact dvd_mul_left _ _
      · exact dvd_mul_of_dvd_left (((a j).cycle _ _).mp (h j mem)) _

theorem growth (h : ∀ n, Recovers (a (n+1)).atNet (a n).atNet)
    (fresh : ∀ n, (a (n+1)).atNet 0 ≠ (a (n+1)).atNet (a n).period) (n : ℕ) :
    2 ^ n ≤ (a n).period := by
  induction n with
  | zero => exact (a 0).positive
  | succ n ih =>
    obtain ⟨k,hk,e⟩ := ((a n).strictIff _ (h n)).mp (fresh n)
    rw [e,pow_succ]
    exact Nat.mul_le_mul ih hk

theorem growthSeparates (h : ∀ n, Recovers (a (n+1)).atNet (a n).atNet)
    (fresh : ∀ n, (a (n+1)).atNet 0 ≠ (a (n+1)).atNet (a n).period) :
    Recovers (view a) id := by
  rw [separates]
  exact fun n => ⟨n,lt_of_lt_of_le Nat.lt_two_pow_self (growth a h fresh n)⟩

-- Any block of L consecutive signed integers. The shift may be negative.
variable (s : Stage) (start : ℤ) (L : ℕ)
def block (i : Fin L) := s.atNet (start + i.val)

theorem equalBlock (i j : Fin L) :
    s.block start L i = s.block start L j ↔ i.val % s.period = j.val % s.period := by
  unfold block
  rw [cycle,add_sub_add_left_eq_sub,← Int.modEq_iff_dvd]
  exact Int.natCast_modEq_iff

theorem window : Recovers (s.block start L) id ↔ L ≤ s.period := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra! lt
    have e := h ⟨0,by omega⟩ ⟨s.period,lt⟩ ((s.equalBlock start L _ _).mpr (by simp))
    have z : (0 : ℕ) = s.period := congrArg Fin.val e
    have p := s.positive
    omega
  · intro h x y e
    have em := (s.equalBlock start L x y).mp e
    rw [Nat.mod_eq_of_lt (lt_of_lt_of_le x.isLt h),
        Nat.mod_eq_of_lt (lt_of_lt_of_le y.isLt h)] at em
    exact Fin.ext em

-- For L > 0 the largest residue class in this window has 1+(L-1)/period members.
noncomputable def needed (n : ℕ) := n / s.period + 1

theorem repairLower (n : ℕ) {R : Type} [Fintype R] (f : Fin (n+1) → R)
    (ok : Recovers (fun i => (s.block start (n+1) i, f i)) id) :
    s.needed n ≤ Fintype.card R := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  let slot : Fin (s.needed n) → Fin (n+1) := fun t =>
    ⟨t.val * s.period, Nat.lt_succ_of_le ((Nat.le_div_iff_mul_le s.positive).mp
      (Nat.le_of_lt_succ t.isLt))⟩
  have inj : Function.Injective (fun t => f (slot t)) := by
    intro i j e
    have es : slot i = slot j := h _ _ (Prod.ext
      ((s.equalBlock start (n+1) (slot i) (slot j)).mpr (by simp [slot])) e)
    exact Fin.ext (Nat.eq_of_mul_eq_mul_right s.positive (congrArg Fin.val es))
  simpa using Fintype.card_le_of_injective _ inj

noncomputable def supplement (n : ℕ) (i : Fin (n+1)) : Fin (s.needed n) :=
  ⟨i.val / s.period, Nat.lt_succ_of_le (Nat.div_le_div_right (Nat.le_of_lt_succ i.isLt))⟩

theorem repairAttained (n : ℕ) :
    Recovers (fun i => (s.block start (n+1) i,s.supplement n i)) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  have r := (s.equalBlock start (n+1) i j).mp (Prod.mk.inj e).1
  have q : i.val / s.period = j.val / s.period := congrArg Fin.val (Prod.mk.inj e).2
  apply Fin.ext
  calc
    i.val = i.val % s.period + s.period * (i.val / s.period) := (Nat.mod_add_div _ _).symm
    _ = j.val := by rw [r,q,Nat.mod_add_div]
end Recursive.Stage

namespace Recursive.Stage
open Equiv
open scoped Classical
variable (s : Stage)

-- An actual extension. The new observer toggles when the old observer
-- leaves blank. It sees only an equality test. Reversing uses the inverse.
noncomputable def carry : Perm (s.S × Bool) where
  toFun w := (s.p w.1, if w.1 = s.blank then !w.2 else w.2)
  invFun w := (s.p.symm w.1, if s.p.symm w.1 = s.blank then !w.2 else w.2)
  left_inv := by
    rintro ⟨x,b⟩
    by_cases e : x = s.blank <;> simp [e]
  right_inv := by
    rintro ⟨x,b⟩
    by_cases e : s.p.symm x = s.blank <;> simp [e]
    exact (congrArg s.p e.symm).trans (s.p.apply_symm_apply x)

theorem natView (n : ℕ) : s.atNet n = (s.p ^ n) s.blank := by
  rw [atNet,zpow_natCast]

theorem firstRound (n : ℕ) (lt : n < s.period) (b : Bool) :
    (s.carry ^ (n+1)) (s.blank,b) = ((s.p ^ (n+1)) s.blank,!b) := by
  induction n with
  | zero =>
    rw [Nat.zero_add,pow_one,pow_one]
    simp [carry]
  | succ n ih =>
    have ne : (s.p ^ (n+1)) s.blank ≠ s.blank := by
      intro h
      have e : s.atNet 0 = s.atNet (↑(n+1 : ℕ)) := by
        rw [natView,h]
        simp [atNet]
      rw [cycle,sub_zero,Int.ofNat_dvd] at e
      exact (Nat.not_le_of_gt lt) (Nat.le_of_dvd (by omega) e)
    rw [pow_succ',pow_succ' s.p,Perm.mul_apply,ih (by omega),Perm.mul_apply]
    simp [carry,ne]

theorem afterRound (b : Bool) :
    (s.carry ^ s.period) (s.blank,b) = (s.blank,!b) := by
  have p := s.positive
  have h := s.firstRound (s.period-1) (by omega) b
  rw [Nat.sub_add_cancel p, period, pow_orderOf_eq_one, Perm.one_apply] at h
  exact h

theorem natReach (x : s.S) : ∃ n : ℕ, n < s.period ∧ (s.p ^ n) s.blank = x := by
  obtain ⟨z,h⟩ := s.reach x
  have p := s.positive
  have lo := Int.emod_nonneg z (show (s.period : ℤ) ≠ 0 by omega)
  have hi := Int.emod_lt_of_pos z (show (0 : ℤ) < s.period by omega)
  refine ⟨(z % s.period).toNat,by omega,?_⟩
  rw [← natView,Int.toNat_of_nonneg lo,← h]
  exact (s.cycle _ _).mpr (Int.modEq_iff_dvd.mp (Int.mod_modEq _ _))

theorem carryReach (w : s.S × Bool) :
    ∃ z : ℤ, (s.carry ^ z) (s.blank,false) = w := by
  obtain ⟨x,b⟩ := w
  obtain ⟨n,lt,rfl⟩ := s.natReach x
  have step (d : Bool) : (s.carry ^ n) (s.blank,d) =
      ((s.p ^ n) s.blank,if n = 0 then d else !d) := by
    cases n with
    | zero => simp
    | succ n => exact s.firstRound n (by omega) d
  by_cases e : (if n = 0 then false else true) = b
  · exact ⟨n,by rw [zpow_natCast,step]; simp [← e]⟩
  · refine ⟨↑(n+s.period),?_⟩
    rw [zpow_natCast,pow_add,Perm.mul_apply,afterRound,step]
    cases b <;> by_cases h : n = 0 <;> simp_all

noncomputable def lift : Stage where
  S := s.S × Bool
  fin := by let _ := s.fin; infer_instance
  p := s.carry
  blank := (s.blank,false)
  reach := s.carryReach

theorem doublePeriod : s.lift.period = 2 * s.period := by
  have eq : s.lift.atNet 0 = s.lift.atNet (↑(s.period+s.period : ℕ)) := by
    rw [natView]
    change (s.carry ^ (0 : ℤ)) (s.blank,false) =
      (s.carry ^ (s.period+s.period)) (s.blank,false)
    rw [zpow_zero,pow_add,Perm.mul_apply,afterRound,afterRound]
    rfl
  rw [cycle,sub_zero,Int.ofNat_dvd] at eq
  have pos := s.positive
  have pos' := s.lift.positive
  have le := Nat.le_of_dvd (by omega) eq
  have gt : s.period < s.lift.period := by
    by_contra! small
    have e := s.lift.finiteReturn
    rw [natView] at e
    change (s.carry ^ (0 : ℤ)) (s.blank,false) =
      (s.carry ^ s.lift.period) (s.blank,false) at e
    obtain ⟨n,en⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt pos')
    rw [zpow_zero,Perm.one_apply,en,s.firstRound n (by omega)] at e
    exact Bool.false_ne_true (congrArg Prod.snd e)
  obtain ⟨k,hk⟩ := eq
  rcases (show k = 0 ∨ k = 1 ∨ 2 ≤ k by omega) with e | e | e
  · simp [e] at hk; omega
  · simp [e] at hk; omega
  · have h := Nat.mul_le_mul_left s.lift.period e
    omega
end Recursive.Stage

namespace Recursive.Stage
open Equiv
variable (s : Stage)
noncomputable def tower : ℕ → Stage
  | 0 => s
  | n+1 => (tower n).lift

theorem towerPeriod (n : ℕ) : (s.tower n).period = 2^n * s.period := by
  induction n with
  | zero => simp [tower]
  | succ n ih => rw [tower,doublePeriod,ih,pow_succ',mul_assoc]

theorem noLateLift : ¬ Recovers s.atNet s.lift.atNet := by
  rw [refineIff, doublePeriod]
  intro h
  have hp := s.positive
  have e := Nat.le_of_dvd hp h
  omega

theorem refines : Recovers s.lift.atNet s.atNet := by
  rw [refineIff,doublePeriod]
  exact dvd_mul_left _ _

theorem towerSufficient : Recovers (view s.tower) id := by
  rw [separates]
  intro n
  refine ⟨n,?_⟩
  rw [towerPeriod]
  have pos := s.positive
  exact lt_of_lt_of_le Nat.lt_two_pow_self (Nat.le_mul_of_pos_right _ pos)

-- One finite level per promised range, including negative totals.
theorem signedWindow (B : ℕ) :
    Recovers (s.block (-(B : ℤ)) (2*B+1)) id ↔ 2*B+1 ≤ s.period :=
  s.window _ _

theorem finiteLevel (B : ℕ) :
    ∃ n, Recovers ((s.tower n).block (-(B : ℤ)) (2*B+1)) id := by
  obtain ⟨n,h⟩ := (separates _).mp s.towerSufficient (2*B)
  exact ⟨n, ((s.tower n).signedWindow B).mpr h⟩

end Recursive.Stage

namespace Recursive
theorem storePlus (n : ℕ) : store (List.replicate n true) = List.replicate n true := by
  induction n with
  | zero => rfl
  | succ n h =>
    rw [List.replicate_succ']
    have append (w : Word) : store (w ++ [true]) = push true (store w) := by simp [store]
    rw [append,h]
    cases n with
    | zero => rfl
    | succ n =>
      rw [← List.replicate_succ']
      simp [push,List.replicate_succ]

-- Net is the minimum sufficient label for balance. Each signed total in
-- [-B,B] can be tested using one opposite continuation.
def signed (B : ℕ) (i : Fin (2*B+1)) := (i.val : ℤ) - B
def challenge (B : ℕ) (i j : Fin (2*B+1)) :=
  balance (wordFor (signed B i)) (opposite (wordFor (signed B j)))
theorem challengeEq (B : ℕ) (i j : Fin (2*B+1)) : challenge B i j ↔ i = j := by
  simp only [challenge,balance,netAppend,netOpp,realizes,signed]
  omega
theorem finiteDemand (B : ℕ) {R : Type} [Fintype R] (f : Fin (2*B+1) → R)
    (ok : Recovers f (challenge B)) : 2*B+1 ≤ Fintype.card R := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have inj : Function.Injective f := by
    intro x y e
    apply (challengeEq B x y).mp
    rw [h x y e]
    exact (challengeEq B y y).mpr rfl
  simpa using Fintype.card_le_of_injective f inj
theorem finiteEnough (B : ℕ) : Recovers (id : Fin (2*B+1) → _) (challenge B) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ h => congrArg (challenge B) h
end Recursive

namespace Recursive
open Equiv
-- A test stated entirely as a distinction from the starting profile after
-- nonempty runs of one kind. No query reading a number.
variable {S : Type} (p : Perm S) (b : S)
def pulse (z : ℤ) := (p ^ z) b
def visible : Prop := ∀ n : ℕ, 0 < n → (p ^ n) b ≠ b

theorem noLoop (h : visible p b) (x y : ℤ) (lt : x < y) :
    pulse p b x ≠ pulse p b y := by
  intro eq
  have pos : 0 < (y-x).toNat := by omega
  apply h _ pos
  apply (p ^ x).injective
  rw [← zpow_natCast,Int.toNat_of_nonneg (by omega),← Perm.mul_apply,
      ← zpow_add,show x + (y-x) = y by omega]
  exact eq.symm

theorem visibilityIff : Recovers (pulse p b) id ↔ visible p b := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h n pos e
    have z : (n : ℤ) = 0 := h n 0 (by simp [pulse,e])
    omega
  · intro h x y eq
    rcases lt_trichotomy x y with lt | e | gt
    · exact False.elim (noLoop p b h x y lt eq)
    · exact e
    · exact False.elim (noLoop p b h y x gt eq.symm)

-- The continuation can consist merely of repetitions of a single input.
-- The profile question is whether we have returned to the starting state.
def tests (x y : ℤ) : Prop := pulse p b (x+y) = b

theorem testsIff : Recovers (tests p b) id ↔ visible p b := by
  constructor
  · intro ok
    apply (visibilityIff p b).mp
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
    intro x y e
    apply ok
    funext z
    unfold tests
    have shift (u : ℤ) : pulse p b (u+z) = (p ^ z) (pulse p b u) := by
      rw [add_comm, pulse, zpow_add,Perm.mul_apply]
      rfl
    rw [shift,shift y,e]
  · intro h
    rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
    intro x y e
    have hx : tests p b x (-x) := by simp [tests,pulse]
    rw [e] at hx
    have hh := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ((visibilityIff p b).mpr h)
    have z : y + -x = 0 := hh _ _ (show pulse p b (y + -x) = pulse p b 0 by
      rw [show pulse p b 0 = b by simp [pulse]]
      exact hx)
    change x = y
    omega
end Recursive
#print axioms Recursive.downstream
#print axioms Recursive.noFixedSize
#print axioms Recursive.netAppend
#print axioms Recursive.netOpp
#print axioms Recursive.repeats
#print axioms Recursive.realizes
#print axioms Recursive.sameFuture
#print axioms Recursive.balanceIff
#print axioms Recursive.noFiniteBalance
#print axioms Recursive.pushed
#print axioms Recursive.faithful
#print axioms Recursive.liveMemory
#print axioms Recursive.Stage.positive
#print axioms Recursive.Stage.cycle
#print axioms Recursive.Stage.finiteReturn
#print axioms Recursive.Stage.refineIff
#print axioms Recursive.Stage.strictIff
#print axioms Recursive.Stage.separates
#print axioms Recursive.Stage.finitePrefix
#print axioms Recursive.Stage.duplicate
#print axioms Recursive.Stage.finiteTranscript
#print axioms Recursive.Stage.growth
#print axioms Recursive.Stage.growthSeparates
#print axioms Recursive.Stage.equalBlock
#print axioms Recursive.Stage.window
#print axioms Recursive.Stage.repairLower
#print axioms Recursive.Stage.repairAttained
#print axioms Recursive.Stage.natView
#print axioms Recursive.Stage.firstRound
#print axioms Recursive.Stage.afterRound
#print axioms Recursive.Stage.natReach
#print axioms Recursive.Stage.carryReach
#print axioms Recursive.Stage.doublePeriod
#print axioms Recursive.Stage.towerPeriod
#print axioms Recursive.Stage.noLateLift
#print axioms Recursive.Stage.refines
#print axioms Recursive.Stage.towerSufficient
#print axioms Recursive.Stage.signedWindow
#print axioms Recursive.Stage.finiteLevel
#print axioms Recursive.storePlus
#print axioms Recursive.challengeEq
#print axioms Recursive.finiteDemand
#print axioms Recursive.finiteEnough
#print axioms Recursive.noLoop
#print axioms Recursive.visibilityIff
#print axioms Recursive.testsIff
