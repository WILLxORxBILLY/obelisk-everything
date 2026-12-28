import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Backup labels for exact inversion on a finite set.
The decoder is a bank of fixed programs, selected by a label depending on the
original input. Neither the program alphabet nor the record space has to be finite.
An input need not have a unique successful label. -/

set_option autoImplicit false
namespace ExchangeMemory
open Finset

section Cover
variable {X R P : Type*} (A : Finset X) (record : X → R) (run : P → R → X)

/-- A bank of k programs and an arbitrary encoder for the allowed starts. -/
def Feasible (k : ℕ) : Prop :=
  ∃ (bank : Fin k → P) (label : ↥A → Fin k),
    ∀ x : ↥A, run (bank (label x)) (record x) = x

/-- A solver does not have to search over encoders separately. -/
theorem feasible_iff_cover (k : ℕ) :
    Feasible A record run k ↔
    ∃ bank : Fin k → P, ∀ x ∈ A, ∃ i, run (bank i) (record x) = x := by
  constructor
  · rintro ⟨bank, label, valid⟩
    exact ⟨bank, fun x hx => ⟨label ⟨x,hx⟩, valid ⟨x,hx⟩⟩⟩
  · rintro ⟨bank, cover⟩
    exact ⟨bank, fun x => Classical.choose (cover x x.2),
      fun x => Classical.choose_spec (cover x x.2)⟩

variable [DecidableEq X]

def wins (p : P) : Finset X := A.filter fun x => run p (record x) = x

theorem feasible_iff_union (k : ℕ) :
    Feasible A record run k ↔
    ∃ bank : Fin k → P, A = univ.biUnion (fun i => wins A record run (bank i)) := by
  rw [feasible_iff_cover]
  constructor
  · rintro ⟨bank, cover⟩
    refine ⟨bank, Subset.antisymm ?_ ?_⟩
    · intro x hx
      obtain ⟨i, hi⟩ := cover x hx
      exact mem_biUnion.mpr ⟨i, mem_univ _, mem_filter.mpr ⟨hx,hi⟩⟩
    · intro x hx
      obtain ⟨_,_,hi⟩ := mem_biUnion.mp hx
      exact (mem_filter.mp hi).1
  · rintro ⟨bank, eq⟩
    refine ⟨bank, ?_⟩
    intro x hx
    obtain ⟨i,_,hi⟩ := mem_biUnion.mp (eq ▸ hx : x ∈ univ.biUnion (fun i => wins A record run (bank i)))
    exact ⟨i, (mem_filter.mp hi).2⟩

theorem capacity {k cap : ℕ} (ok : Feasible A record run k)
    (bound : ∀ p, (wins A record run p).card ≤ cap) : A.card ≤ k * cap := by
  obtain ⟨bank, cov⟩ := (feasible_iff_union A record run k).mp ok
  calc
    A.card = (univ.biUnion (fun i => wins A record run (bank i))).card :=
      congrArg Finset.card cov
    _ ≤ ∑ i : Fin k, (wins A record run (bank i)).card := card_biUnion_le
    _ ≤ univ.card • cap := sum_le_card_nsmul _ _ _ (fun i _ => bound (bank i))
    _ = k * cap := by simp

end Cover

section Fibers
variable {X R P : Type*} [DecidableEq R] (A : Finset X) (record : X → R)

def fiber (y : R) : Finset X := A.filter fun x => record x = y

/-- A collision imposes a second lower bound independent of program power. -/
theorem fiber_bound {run : P → R → X} {k : ℕ} (ok : Feasible A record run k)
    (y : R) : (fiber A record y).card ≤ k := by
  obtain ⟨bank, label, correct⟩ := ok
  let code (x : ↥(fiber A record y)) := label ⟨x, (mem_filter.mp x.2).1⟩
  have decode (x : ↥(fiber A record y)) : run (bank (code x)) y = x := by
    have good := correct ⟨x, (mem_filter.mp x.2).1⟩
    change run (bank (code x)) (record x) = x at good
    rwa [(mem_filter.mp x.2).2] at good
  have inj : Function.Injective code := by
    intro x z e
    apply Subtype.ext
    exact (decode x).symm.trans ((congrArg (fun i => run (bank i) y) e).trans (decode z))
  simpa using Fintype.card_le_of_injective code inj

/-- With arbitrary lookup the collision bound is exact, even for partial
    images. Nonempty X supplies a default on records never reached. -/
theorem unrestricted_iff [Nonempty X] (k : ℕ) :
    Feasible A record (fun f : R → X => f) k ↔
      ∀ y, (fiber A record y).card ≤ k := by
  constructor
  · exact fun ok => fiber_bound A record ok
  · intro h
    have existsCode (y : R) : ∃ code : ↥(fiber A record y) → Fin k, Function.Injective code := by
      have le : Fintype.card ↥(fiber A record y) ≤ k := by simpa using h y
      exact ⟨fun x => Fin.castLE le (Fintype.equivFin _ x),
        (Fin.castLE_injective le).comp (Fintype.equivFin _).injective⟩
    let code (y : R) := Classical.choose (existsCode y)
    let label (x : ↥A) := code (record x) ⟨x, mem_filter.mpr ⟨x.2,rfl⟩⟩
    let defaultOut := Classical.arbitrary X
    let dec (y : R) := Function.extend (code y)
      (fun x : ↥(fiber A record y) => (x : X)) (fun _ => defaultOut)
    refine ⟨fun i y => dec y i, label, ?_⟩
    intro x
    exact (Classical.choose_spec (existsCode (record x))).extend_apply
      (fun x : ↥(fiber A record (record x)) => (x : X)) (fun _ => defaultOut)
      ⟨x, mem_filter.mpr ⟨x.2,rfl⟩⟩
end Fibers
end ExchangeMemory

namespace ExchangeMemory
open Finset
variable {X R P : Type*}

/-- Increasing the number of slots permits the old bank with unused extra entries. -/
theorem Feasible.mono [Nonempty P] {A : Finset X} {record : X → R} {run : P → R → X}
    {k m : ℕ} (ok : Feasible A record run k) (le : k ≤ m) :
    Feasible A record run m := by
  obtain ⟨bank, label, valid⟩ := ok
  let g := Function.extend (Fin.castLE le) bank (fun _ => Classical.arbitrary P)
  refine ⟨g, fun x => Fin.castLE le (label x), ?_⟩
  intro x
  have eq : g (Fin.castLE le (label x)) = bank (label x) :=
    (Fin.castLE_injective le).extend_apply bank _ _
  rw [eq]
  exact valid x

/-- Fixed schedules can read a literal, a record wire, or a previous gate.
    Newest computed wire is index zero. -/
inductive Wire (X : Type*) (k : ℕ)
  | literal (x : X)
  | input (i : Fin 4)
  | gate (i : Fin k)

abbrev Record (X : Type*) := Fin 4 → X

def Wire.read {k : ℕ} (r : Record X) (wires : Fin k → X) : Wire X k → X
  | .literal x => x
  | .input i => r i
  | .gate i => wires i

inductive Schedule (X : Type*) : ℕ → Type _
  | empty : Schedule X 0
  | push {k : ℕ} (prev : Schedule X k) (a b z : Wire X k) : Schedule X (k+1)

variable (S : X → X → X → X)

def Schedule.eval (r : Record X) : ∀ {k}, Schedule X k → Fin k → X
  | _, .empty => Fin.elim0
  | _, .push prev a b z =>
    let h := Schedule.eval r prev
    let f := Wire.read r h
    Fin.cases (S (f a) (f b) (f z)) h

structure Program (X : Type*) (L : ℕ) where
  size : ℕ
  fits : size ≤ L
  schedule : Schedule X size
  out : Wire X size

variable (A : Finset X) (record : X → Record X)

def Program.run {L : ℕ} (p : Program X L) (r : Record X) : X :=
  Wire.read r (p.schedule.eval S r) p.out

def constant (L : ℕ) (x : X) : Program X L :=
  ⟨0, Nat.zero_le _, .empty, .literal x⟩

instance [Nonempty X] {L : ℕ} : Nonempty (Program X L) :=
  ⟨constant L (Classical.arbitrary X)⟩

def Solves (L k : ℕ) : Prop :=
  Feasible A record (Program.run S (L := L)) k

theorem one_per_start (L : ℕ) : Solves S A record L A.card := by
  let e := Fintype.equivFinOfCardEq (Fintype.card_coe A)
  refine ⟨fun i => constant L (e.symm i).val, e, ?_⟩
  intro x
  change (e.symm (e x)).val = x
  rw [e.symm_apply_apply]

theorem exists_bank (L : ℕ) : ∃ k, Solves S A record L k :=
  ⟨_, one_per_start S A record L⟩

noncomputable def minimumLabels (L : ℕ) : ℕ := by
  classical
  exact Nat.find (exists_bank S A record L)

theorem solves_iff [Nonempty X] (L k : ℕ) :
    Solves S A record L k ↔ minimumLabels S A record L ≤ k := by
  classical
  constructor
  · exact Nat.find_min' (exists_bank S A record L)
  · exact fun le => Feasible.mono (Nat.find_spec (exists_bank S A record L)) le

theorem bits_iff [Nonempty X] [DecidableEq X] (L b : ℕ) :
    minimumLabels S A record L ≤ 2^b ↔
    ∃ bank : Fin (2^b) → Program X L,
      A = univ.biUnion (fun i => wins A record (Program.run S) (bank i)) := by
  rw [← solves_iff]
  exact feasible_iff_union _ _ _ _

theorem budget_mono [Nonempty X] {L M : ℕ} (le : L ≤ M) :
    minimumLabels S A record M ≤ minimumLabels S A record L := by
  apply (solves_iff S A record M _).mp
  obtain ⟨bank, label, valid⟩ := (solves_iff S A record L _).mpr (le_refl _)
  refine ⟨fun i => ⟨(bank i).size,(bank i).fits.trans le,(bank i).schedule,(bank i).out⟩,
    label, valid⟩

/-- Three degree bounds, from largest to smallest. -/
def degrees : ℕ → ℕ × ℕ × ℕ
  | 0 => (1,1,1)
  | n+1 =>
    let z := degrees n
    (z.1 + z.2.1 + z.2.2,z.1,z.2.1)

/-- Number of exceptions charged by summing the two leading bounds before every gate. -/
def exceptions : ℕ → ℕ
  | 0 => 0
  | n+1 => exceptions n + (degrees n).1 + (degrees n).2.1

theorem telescope (L : ℕ) :
    exceptions L + 3 = (degrees L).1 + (degrees L).2.1 + (degrees L).2.2 := by
  induction L with
  | zero => rfl
  | succ n ih => simp only [exceptions, degrees]; omega

def perLabel (t L : ℕ) : ℕ := 3^t * (degrees L).1 + 1 + exceptions L

theorem ten :
    degrees 10 = (653,355,193) ∧ exceptions 10 = 1198 ∧ perLabel 1 10 = 3158 := by
  decide +kernel

/-- This inequality is the hypothesis coming from projective algebra.
    No requirement about the success sets is built into Program or Solves. -/
def Cap [DecidableEq X] (t L : ℕ) : Prop :=
  ∀ p : Program X L, (wins A record (Program.run S) p).card ≤ perLabel t L

theorem lower [DecidableEq X] {t L b : ℕ}
    (cap : Cap S A record t L) (ok : Solves S A record L (2^b)) :
    A.card ≤ 2^b * perLabel t L :=
  capacity _ _ _ ok cap

theorem fifty_three [DecidableEq X] {b : ℕ}
    (size : A.card = 2^64) (cap : Cap S A record 1 10)
    (ok : Solves S A record 10 (2^b)) : 53 ≤ b := by
  by_contra h
  have small : 2^b ≤ (2:ℕ)^52 := Nat.pow_le_pow_right (by decide) (by omega)
  have bound := (lower S A record cap ok).trans (Nat.mul_le_mul_right _ small)
  rw [size, ten.2.2] at bound
  exact (by decide : ¬(2:ℕ)^64 ≤ 2^52 * 3158) bound

end ExchangeMemory
#print axioms ExchangeMemory.feasible_iff_cover
#print axioms ExchangeMemory.feasible_iff_union
#print axioms ExchangeMemory.capacity
#print axioms ExchangeMemory.fiber_bound
#print axioms ExchangeMemory.unrestricted_iff
#print axioms ExchangeMemory.Feasible.mono
#print axioms ExchangeMemory.one_per_start
#print axioms ExchangeMemory.solves_iff
#print axioms ExchangeMemory.bits_iff
#print axioms ExchangeMemory.budget_mono
#print axioms ExchangeMemory.telescope
#print axioms ExchangeMemory.ten
#print axioms ExchangeMemory.lower
#print axioms ExchangeMemory.fifty_three

namespace ExchangeMemory.Ten
open Finset
abbrev Z := Fin 10

def ports (u : Z) (j : Fin 4) : Z :=
  if j = 0 then u else if j = 1 then u+5 else if j = 2 then -u else -u+5

def step (x : Z) : Z := 7*x
def first (x : Z) : Record Z := ports (step x)
def second (x : Z) : Record Z := ports (step (step x))

theorem arithmetic :
    (∀ x, 3 * step x = x) ∧ (∀ x, second x 2 = x) ∧
    (∀ x i, first x i = x → x = 0 ∨ x = 5) := by
  decide +kernel

def rep (j : Fin 9) : Z := if j.val < 5 then j.castSucc else j.succ

theorem distinct :
    Function.Injective rep ∧
    (∀ i, ∀ a b, first (rep a) i = rep a → first (rep b) i = rep b → a = b) := by
  unfold Function.Injective
  decide +kernel

variable (S : Z → Z → Z → Z)

/-- With zero exchanges each wire, including every constant, can win
    on at most one of the nine representatives omitting 5. -/
theorem sparse (p : Program Z 0) (a b : Fin 9)
    (ha : p.run S (first (rep a)) = rep a)
    (hb : p.run S (first (rep b)) = rep b) : a = b := by
  rcases p with ⟨n, hn, sched, out⟩
  obtain rfl : n = 0 := by omega
  cases out with
  | literal c =>
    change c = rep a at ha
    change c = rep b at hb
    exact distinct.1 (ha.symm.trans hb)
  | input i => exact distinct.2 i a b ha hb
  | gate i => exact Fin.elim0 i

def readOnly (i : Fin 4) : Program Z 0 := ⟨0, le_rfl, .empty, .input i⟩
def nine (a : Fin 9) : Program Z 0 :=
  if a = 0 then readOnly 0 else constant 0 (rep a)

theorem covered : ∀ x, ∃ a, (nine a).run S (first x) = x := by
  have h : ∀ x, ∃ a : Fin 9, (if a = 0 then first x 0 else rep a) = x := by
    decide +kernel
  intro x
  obtain ⟨a, eq⟩ := h x
  refine ⟨a, ?_⟩
  unfold nine
  by_cases h0 : a = 0
  · rw [ite_eq_left h0] at eq ⊢
    exact eq
  · rw [ite_eq_right h0] at eq ⊢
    exact eq

theorem zero_exact : minimumLabels S univ first 0 = 9 := by
  apply Nat.le_antisymm
  · apply (solves_iff S univ first 0 9).mp
    exact (feasible_iff_cover _ _ _ _).mpr ⟨nine, fun x _ => covered S x⟩
  · let k := minimumLabels S univ first 0
    obtain ⟨bank, label, valid⟩ := (solves_iff S univ first 0 k).mpr (le_refl _)
    let code (a : Fin 9) := label ⟨rep a, mem_univ _⟩
    have inj : Function.Injective code := by
      intro a b eq
      apply sparse S (bank (code a)) a b (valid ⟨rep a, mem_univ _⟩)
      rw [eq]
      exact valid ⟨rep b, mem_univ _⟩
    simpa using Fintype.card_le_of_injective code inj

def triple : Program Z 1 :=
  ⟨1, le_rfl, .push .empty (.input 0) (.input 1) (.input 2), .gate 0⟩

theorem one_of_program {L : ℕ} {r : Z → Record Z} (p : Program Z L)
    (h : ∀ x, p.run S (r x) = x) : minimumLabels S univ r L = 1 := by
  apply Nat.le_antisymm
  · apply (solves_iff S univ r L 1).mp
    exact ⟨fun _ => p, fun _ => 0, fun x => h x⟩
  · have pos : minimumLabels S univ r L ≠ 0 := by
      intro eq
      obtain ⟨_, lab, _⟩ := (solves_iff S univ r L 0).mpr (le_of_eq eq)
      exact Fin.elim0 (lab ⟨0, mem_univ _⟩)
    omega

/-- Only this partner exchange ever needs to be defined geometrically. -/
theorem one_gate (h : ∀ u, S u (u+5) (-u) = 3*u) :
    minimumLabels S univ first 1 = 1 := by
  apply one_of_program S triple
  intro x
  exact (h (step x)).trans (arithmetic.1 x)

theorem two_rounds : minimumLabels S univ second 0 = 1 :=
  one_of_program S (readOnly 2) arithmetic.2.1

theorem four_bits : Solves S univ first 0 (2^4) ∧ ¬ Solves S univ first 0 (2^3) := by
  rw [solves_iff, solves_iff, zero_exact]
  decide

end ExchangeMemory.Ten
#print axioms ExchangeMemory.Ten.arithmetic
#print axioms ExchangeMemory.Ten.sparse
#print axioms ExchangeMemory.Ten.zero_exact
#print axioms ExchangeMemory.Ten.one_gate
#print axioms ExchangeMemory.Ten.two_rounds
#print axioms ExchangeMemory.Ten.four_bits

namespace ExchangeMemory.Ten
open Finset
variable (S : Z → Z → Z → Z)

/-- Renaming the four record wires does not change zero-gate backup cost. -/
def remap (perm : Fin 4 → Fin 4) (p : Program Z 0) : Program Z 0 :=
  match p with
  | ⟨0, _, _, .literal x⟩ => constant 0 x
  | ⟨0, _, _, .input i⟩ => readOnly (perm i)
  | ⟨0, _, _, .gate i⟩ => Fin.elim0 i
  | ⟨_+1, h, _, _⟩ => False.elim (by omega)

theorem le_remap {r q : Z → Record Z} (perm : Fin 4 → Fin 4)
    (h : ∀ x i, q x (perm i) = r x i) :
    minimumLabels S univ q 0 ≤ minimumLabels S univ r 0 := by
  let k := minimumLabels S univ r 0
  apply (solves_iff S univ q 0 k).mp
  obtain ⟨bank, label, valid⟩ := (solves_iff S univ r 0 k).mpr (le_refl _)
  refine ⟨fun i => remap perm (bank i), label, ?_⟩
  intro x
  change (remap perm (bank (label x))).run S (q x) = x
  refine Eq.trans ?_ (valid x)
  generalize bank (label x) = p
  rcases p with ⟨n, hn, sched, out⟩
  obtain rfl : n = 0 := by omega
  cases out with
  | literal c => rfl
  | input i => exact h x i
  | gate i => exact Fin.elim0 i

def third (x : Z) := ports (step (step (step x)))
def mirror (i : Fin 4) := i+2

theorem third_exact : minimumLabels S univ third 0 = 9 := by
  rw [← zero_exact S]
  apply Nat.le_antisymm
  · apply le_remap S mirror
    decide +kernel
  · apply le_remap S mirror
    decide +kernel

def tripleOther : Program Z 1 :=
  ⟨1, le_rfl, .push .empty (.input 2) (.input 3) (.input 0), .gate 0⟩

theorem third_one (h : ∀ u, S u (u+5) (-u) = 3*u) :
    minimumLabels S univ third 1 = 1 := by
  apply one_of_program S tripleOther
  intro x
  have equations : ∀ y, third y 3 = third y 2 + 5 ∧
      third y 0 = -third y 2 ∧ 3 * third y 2 = y := by decide +kernel
  change S (third x 2) (third x 3) (third x 0) = x
  rw [(equations x).1, (equations x).2.1, h, (equations x).2.2]

def after (n : ℕ) (x : Z) := ports (step^[n] x)

theorem period (n : ℕ) : after (n+4) = after n := by
  have cyc : ∀ x, step^[4] x = x := by decide +kernel
  funext x
  unfold after
  rw [Function.iterate_add_apply,cyc]

theorem all_rounds (h : ∀ u, S u (u+5) (-u) = 3*u) (n L : ℕ) :
    minimumLabels S univ (after n) L =
      if n % 2 = 1 ∧ L = 0 then 9 else 1 := by
  have pos (r : Z → Record Z) (m : ℕ) : 1 ≤ minimumLabels S univ r m := by
    have nz : minimumLabels S univ r m ≠ 0 := by
      intro eq
      obtain ⟨_, lab, _⟩ := (solves_iff S univ r m 0).mpr (le_of_eq eq)
      exact Fin.elim0 (lab ⟨0, mem_univ _⟩)
    omega
  have extend (r : Z → Record Z) (m : ℕ) (le : m ≤ L)
      (eq : minimumLabels S univ r m = 1) : minimumLabels S univ r L = 1 :=
    Nat.le_antisymm ((budget_mono S univ r le).trans (le_of_eq eq)) (pos r L)
  match n with
  | 0 =>
    exact extend (after 0) 0 (Nat.zero_le _) (one_of_program S (readOnly 0) (fun _ => rfl))
  | 1 =>
    cases L with
    | zero => exact zero_exact S
    | succ m => exact extend (after 1) 1 (by omega) (one_gate S h)
  | 2 => exact extend (after 2) 0 (Nat.zero_le _) (two_rounds S)
  | 3 =>
    cases L with
    | zero => exact third_exact S
    | succ m => exact extend (after 3) 1 (by omega) (third_one S h)
  | n+4 =>
    rw [period, show (n+4)%2 = n%2 by omega]
    exact all_rounds h n L
end ExchangeMemory.Ten

#print axioms ExchangeMemory.Ten.third_exact
#print axioms ExchangeMemory.Ten.third_one
#print axioms ExchangeMemory.Ten.period
#print axioms ExchangeMemory.Ten.all_rounds

namespace ExchangeMemory
open Finset
variable {X : Type*} [DecidableEq X] {S : X → X → X → X}
  {A : Finset X} {record : X → Record X}

/-- The analytical obligations can be stated separately as a count of
    ordinary starts and a count of exceptional *records*. -/
theorem cap_of_split {t L : ℕ}
    (h : ∀ p : Program X L, ∃ (ordinary : Finset X) (special : Finset (Record X)),
      ordinary.card ≤ 3^t * (degrees L).1 + 1 ∧ special.card ≤ exceptions L ∧
      ∀ x ∈ wins A record (Program.run S) p, x ∈ ordinary ∨ record x ∈ special) :
    Cap S A record t L := by
  intro p
  obtain ⟨ordinary, special, ho, hs, split⟩ := h p
  have sub : wins A record (Program.run S) p ⊆ ordinary ∪ special.image (p.run S) := by
    intro x hx
    rcases split x hx with left|right
    · exact mem_union.mpr (.inl left)
    · exact mem_union.mpr (.inr (mem_image.mpr ⟨record x, right, (mem_filter.mp hx).2⟩))
  exact (card_le_card sub).trans ((card_union_le _ _).trans
    (Nat.add_le_add ho (card_image_le.trans hs)))

namespace Ten
theorem bits (S : Z → Z → Z → Z) (h : ∀ u, S u (u+5) (-u) = 3*u) (n L b : ℕ) :
    Solves S univ (after n) L (2^b) ↔
      (if n % 2 = 1 ∧ L = 0 then 4 else 0) ≤ b := by
  rw [solves_iff, all_rounds S h]
  split
  · constructor
    · intro le
      by_contra small
      have : 2^b ≤ (2:ℕ)^3 := Nat.pow_le_pow_right (by decide) (by omega)
      omega
    · intro le
      exact (show 9 ≤ (2:ℕ)^4 by decide).trans (Nat.pow_le_pow_right (by decide) le)
  · exact iff_of_true (Nat.one_le_pow b 2 (by decide)) (Nat.zero_le _)
end Ten
end ExchangeMemory
#print axioms ExchangeMemory.cap_of_split
#print axioms ExchangeMemory.Ten.bits

namespace ExchangeMemory
open Finset

/-- Ceiling for a positive block length. -/
def blocks (N m : ℕ) := (N + m - 1) / m

theorem blocks_le {N m k : ℕ} (pos : 0 < m) :
    blocks N m ≤ k ↔ N ≤ k * m := by
  unfold blocks
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul pos, Nat.succ_mul]
  omega

section Interpolation
variable {X R P : Type*} {A : Finset X} {record : X → R} {run : P → R → X}

/-- An explicit interpolation hypothesis. Only the small injective
    subproblems of this input set need to admit a program. -/
def Interpolates (A : Finset X) (record : X → R) (run : P → R → X) (m : ℕ) : Prop :=
  ∀ B : Finset X, B ⊆ A → B.card ≤ m → Set.InjOn record B →
    ∃ p : P, ∀ x ∈ B, run p (record x) = x

/-- Partition the starts by quotient of their rank. Remainders certify
    that each block is small enough for the assumed interpolator. -/
theorem bank_of_interpolation {m k : ℕ} (pos : 0 < m)
    (inj : Set.InjOn record A) (inter : Interpolates A record run m)
    (enough : A.card ≤ k * m) : Feasible A record run k := by
  classical
  let e : ↥A ≃ Fin A.card := Fintype.equivFinOfCardEq (Fintype.card_coe A)
  let rank (x : X) : ℕ := if hx : x ∈ A then (e ⟨x,hx⟩).val else 0
  have lt (x : X) (hx : x ∈ A) : rank x < A.card := by
    dsimp only [rank]
    rw [dite_eq_left hx]
    exact (e _).isLt
  have unique (x y : X) (hx : x ∈ A) (hy : y ∈ A) (eq : rank x = rank y) : x = y := by
    dsimp only [rank] at eq
    rw [dite_eq_left hx, dite_eq_left hy] at eq
    exact congrArg Subtype.val (e.injective (Fin.ext eq))
  let part (i : Fin k) := A.filter fun x => rank x / m = i.val
  have sub (i : Fin k) : part i ⊆ A := filter_subset _ _
  have small (i : Fin k) : (part i).card ≤ m := by
    calc
      _ ≤ (range m).card := by
        refine card_le_card_of_injOn (fun x => rank x % m)
          (fun x _ => mem_range.mpr (Nat.mod_lt (rank x) pos)) ?_
        intro x hx y hy eq
        apply unique x y (sub i hx) (sub i hy)
        have div : rank x / m = rank y / m :=
          (mem_filter.mp hx).2.trans (mem_filter.mp hy).2.symm
        change rank x % m = rank y % m at eq
        have a := Nat.div_add_mod' (rank x) m
        rw [div, eq, Nat.div_add_mod'] at a
        exact a.symm
      _ = m := card_range _
  have get (i : Fin k) := inter (part i) (sub i) (small i) (inj.mono (coe_subset.mpr (sub i)))
  apply (feasible_iff_cover _ _ _ _).mpr
  refine ⟨fun i => Classical.choose (get i), ?_⟩
  intro x hx
  let i : Fin k := ⟨rank x / m, (Nat.div_lt_iff_lt_mul pos).mpr ((lt x hx).trans_le enough)⟩
  exact ⟨i, Classical.choose_spec (get i) x (mem_filter.mpr ⟨hx, rfl⟩)⟩

theorem ceil_bank {m : ℕ} (pos : 0 < m)
    (inj : Set.InjOn record A) (inter : Interpolates A record run m) :
    Feasible A record run (blocks A.card m) :=
  bank_of_interpolation pos inj inter ((blocks_le pos).mp (le_refl _))

theorem matching_cap [DecidableEq X] {m k : ℕ} (pos : 0 < m)
    (inj : Set.InjOn record A) (inter : Interpolates A record run m)
    (cap : ∀ p : P, (wins A record run p).card ≤ m) :
    Feasible A record run k ↔ blocks A.card m ≤ k := by
  rw [blocks_le pos]
  exact ⟨fun ok => capacity _ _ _ ok cap, bank_of_interpolation pos inj inter⟩

/-- Matching bit counts can hold even when the number of successes
    available by interpolation is strictly below the upper bound. -/
theorem bit_window [DecidableEq X] {m c b : ℕ} (pos : 0 < m)
    (inj : Set.InjOn record A) (inter : Interpolates A record run m)
    (cap : ∀ p : P, (wins A record run p).card ≤ c)
    (lo : 2^b * c < A.card) (hi : A.card ≤ 2^(b+1) * m) :
    Feasible A record run (2^(b+1)) ∧ ¬ Feasible A record run (2^b) :=
  ⟨bank_of_interpolation pos inj inter hi, fun ok => Nat.not_le_of_lt lo (capacity _ _ _ ok cap)⟩

theorem bits_of_cap [DecidableEq X] {b c b₀ : ℕ}
    (cap : ∀ p : P, (wins A record run p).card ≤ c)
    (lo : 2^b₀ * c < A.card) (ok : Feasible A record run (2^b)) : b₀+1 ≤ b := by
  by_contra h
  have le : (2:ℕ)^b ≤ 2^b₀ := Nat.pow_le_pow_right (by decide) (by omega)
  exact Nat.not_le_of_lt lo ((capacity _ _ _ ok cap).trans (Nat.mul_le_mul_right c le))

variable [DecidableEq X] {b : ℕ}

theorem uniform_54 (size : A.card = 2^64)
    (cap : ∀ p : P, (wins A record run p).card ≤ 2040)
    (ok : Feasible A record run (2^b)) : 54 ≤ b :=
  bits_of_cap (b₀ := 53) cap (by rw [size]; decide) ok

theorem unary_61 (size : A.card = 2^64)
    (cap : ∀ p : P, (wins A record run p).card ≤ 14)
    (ok : Feasible A record run (2^b)) : 61 ≤ b :=
  bits_of_cap (b₀ := 60) cap (by rw [size]; decide) ok

theorem generic_eight_61 (size : A.card = 2^64)
    (cap : ∀ p : P, (wins A record run p).card ≤ 15)
    (ok : Feasible A record run (2^b)) : 61 ≤ b :=
  bits_of_cap (b₀ := 60) cap (by rw [size]; decide) ok

theorem generic_ten_60 (size : A.card = 2^64)
    (cap : ∀ p : P, (wins A record run p).card ≤ 19)
    (ok : Feasible A record run (2^b)) : 60 ≤ b :=
  bits_of_cap (b₀ := 59) cap (by rw [size]; decide) ok

theorem exact_61 {m c : ℕ} (size : A.card = 2^64) (m8 : 8 ≤ m) (c15 : c ≤ 15)
    (inj : Set.InjOn record A) (inter : Interpolates A record run m)
    (cap : ∀ p : P, (wins A record run p).card ≤ c) :
    Feasible A record run (2^61) ∧ ¬ Feasible A record run (2^60) := by
  apply bit_window (b := 60) (by omega : 0 < m) inj inter cap
  · rw [size]
    exact (Nat.mul_le_mul_left _ c15).trans_lt (by decide)
  · rw [size]
    exact (show (2:ℕ)^64 ≤ 2^61 * 8 by decide).trans (Nat.mul_le_mul_left _ m8)

end Interpolation

theorem minimum_of_interpolation {X : Type*} [Nonempty X] {S : X → X → X → X}
    {A : Finset X} {record : X → Record X} {L : ℕ} (pos : 0 < L)
    (inj : Set.InjOn record A) (inter : Interpolates A record (Program.run S (L := L)) L) :
    minimumLabels S A record L ≤ blocks A.card L :=
  (solves_iff S A record L _).mp (ceil_bank pos inj inter)

end ExchangeMemory
#print axioms ExchangeMemory.blocks_le
#print axioms ExchangeMemory.bank_of_interpolation
#print axioms ExchangeMemory.ceil_bank
#print axioms ExchangeMemory.matching_cap
#print axioms ExchangeMemory.bit_window
#print axioms ExchangeMemory.bits_of_cap
#print axioms ExchangeMemory.uniform_54
#print axioms ExchangeMemory.unary_61
#print axioms ExchangeMemory.generic_eight_61
#print axioms ExchangeMemory.generic_ten_60
#print axioms ExchangeMemory.exact_61
#print axioms ExchangeMemory.minimum_of_interpolation

namespace ExchangeMemory
open Finset
section Dyadic
variable {X R P : Type*} [DecidableEq X] {A : Finset X}
  {record : X → R} {run : P → R → X}

theorem uniform_53 {b : ℕ} (size : A.card = 2^64)
    (cap : ∀ p : P, (wins A record run p).card ≤ 4076)
    (ok : Feasible A record run (2^b)) : 53 ≤ b :=
  bits_of_cap (b₀ := 52) cap (by rw [size]; decide) ok

/-- A gap of less than a factor two in success counts vanishes on
    dyadic sizes when interpolation reaches one full dyadic block. -/
theorem dyadic {p q b : ℕ} (size : A.card = 2^p) (qp : q ≤ p)
    (inj : Set.InjOn record A) (inter : Interpolates A record run (2^q))
    (cap : ∀ f : P, (wins A record run f).card < 2^(q+1)) :
    Feasible A record run (2^b) ↔ p-q ≤ b := by
  constructor
  · intro ok
    by_contra small
    have c : ∀ f : P, (wins A record run f).card ≤ 2^(q+1) - 1 := by
      intro f
      have lt := cap f
      omega
    have bound := capacity A record run ok c
    have strict : 2^b * (2^(q+1) - 1) < (2:ℕ)^p := by
      calc
        _ < (2:ℕ)^b * 2^(q+1) := by
          apply Nat.mul_lt_mul_of_pos_left _ (Nat.pow_pos (by decide))
          have pos : 0 < (2:ℕ)^(q+1) := Nat.pow_pos (by decide)
          omega
        _ = 2^(b+(q+1)) := (Nat.pow_add _ _ _).symm
        _ ≤ 2^p := Nat.pow_le_pow_right (by decide) (by omega)
    rw [size] at bound
    exact Nat.not_le_of_lt strict bound
  · intro enough
    apply bank_of_interpolation (Nat.pow_pos (by decide)) inj inter
    rw [size, ← Nat.pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)

/-- The number of forward rounds may vary. Both analytical statements
    must hold for the same start set and decoder class at each round. -/
theorem dyadic_chain {p q : ℕ} (size : A.card = 2^p) (qp : q ≤ p)
    (wide : 3 ≤ q) (round : ℕ → X → R)
    (inj : ∀ n, 0 < n → Set.InjOn (round n) A)
    (inter : ∀ n, 0 < n → Interpolates A (round n) run (2^q))
    (cap : ∀ n, 0 < n → ∀ f : P, (wins A (round n) run f).card ≤ 2^q + 4)
    (n b : ℕ) (pos : 0 < n) :
    Feasible A (round n) run (2^b) ↔ p-q ≤ b := by
  apply dyadic size qp (inj n pos) (inter n pos)
  intro f
  have lo : 2^3 ≤ (2:ℕ)^q := Nat.pow_le_pow_right (by decide) wide
  have hi := cap n pos f
  rw [Nat.pow_succ]
  omega

theorem dyadic_generic {p q b : ℕ} (size : A.card = 2^p) (qp : q ≤ p)
    (inj : Set.InjOn record A) (inter : Interpolates A record run (2^q))
    (cap : ∀ f : P, (wins A record run f).card ≤ 2 * 2^q - 1) :
    Feasible A record run (2^b) ↔ p-q ≤ b := by
  apply dyadic size qp inj inter
  intro f
  have lo : 0 < (2:ℕ)^q := Nat.pow_pos (by decide)
  have hi := cap f
  rw [Nat.pow_succ]
  omega

end Dyadic
end ExchangeMemory
#print axioms ExchangeMemory.uniform_53
#print axioms ExchangeMemory.dyadic
#print axioms ExchangeMemory.dyadic_chain
#print axioms ExchangeMemory.dyadic_generic
