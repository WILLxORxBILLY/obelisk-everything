import Arrow
open Obelisk Arrow
namespace Passage
variable {X Y Z Q A S : Type}

-- Any deterministic adaptive continuation with the same starting state.
def run (read : X → Y) (step : Y → S → S) (s : S) (x : X) : Nat → S
  | 0 => s
  | n+1 => step (read x) (run read step s x n)

theorem indist (read : X → Y) (step : Y → S → S) (s : S)
    {x y : X} (eq : read x = read y) :
    run read step s x = run read step s y := by
  funext n
  induction n with
  | zero => rfl
  | succ n ih => rw [run,run,ih,eq]

theorem noFuture (read : X → Y) (target : X → Z) (step : Y → S → S) (s : S)
    (bad : ¬ Rec read target) :
    ¬ Rec (fun x => (read x, run read step s x)) target := by
  intro ok
  apply bad
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  exact (recovery_iff_constant_on_fibres _ _).mp ok x y
    (Prod.ext h (indist read step s h))

-- An internal observer cannot even decide whether its answer is correct
-- on a nonconstant target fibre by a further function of that reading.
theorem noSelfCheck (read : X → Y) (target : X → Z) (guess : Y → Z)
    {x y : X} (e : read x = read y) (good : guess (read x) = target x)
    (bad : target x ≠ target y) :
    ¬ Rec read (fun t => guess (read t) = target t) := by
  intro ok
  have h := (recovery_iff_constant_on_fibres _ _).mp ok x y e
  have hy : guess (read y) = target y := Eq.mp h good
  exact bad (good.symm.trans ((congrArg guess e).trans hy))

-- A witness in the same target fibre can hold forever, even when a correct
-- reply from the local state is impossible.
theorem stutter (read : X → Y) (target : X → Z) (bad : ¬ Rec read target) :
    ∃ step : Y → Y, (∀ y, step y = y) ∧ ¬ Rec (fun x => step (read x)) target :=
  ⟨id, fun _ => rfl, bad⟩

def bit (a : Bool) : Nat := if a then 1 else 0
def separated (p : Bool × Bool) := bit (p.1 ^^ p.2)
def mass (p : Bool × Bool) := bit p.1 + bit p.2

theorem one (a b : Bool) :
    mass (a,b) % 2 = separated (a,b) % 2 := by
  cases a <;> cases b <;> decide

def weight (ps : List (Bool × Bool)) := (ps.map mass).sum
def contacts (ps : List (Bool × Bool)) := (ps.map separated).sum

theorem perfect (ps : List (Bool × Bool)) :
    weight ps % 2 = contacts ps % 2 := by
  unfold weight contacts
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rw [List.map_cons, List.map_cons, List.sum_cons, List.sum_cons]
    have h : mass p % 2 = separated p % 2 := one p.1 p.2
    omega

theorem portRecovery :
    Rec (fun p : List (Bool × Bool) => contacts p % 2)
        (fun p => weight p % 2) := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (perfect x).trans (e.trans (perfect y).symm)

theorem oneBit (m : Nat) :
    (∃ s : Fin 2 → Fin m, Rec (fun x => ((),s x)) id) ↔ 2 ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

-- Native contact R_i ★ R_j at the two aligned ports, with arbitrary common swap.
def port (a : Bool) : Nat := if a then 8 else 37
def star (i j : Nat) := ((i+j)*23)%45
theorem aligned (a b swap : Bool) :
    (star (port (a ^^ swap)) (port (b ^^ swap)) = 0) ↔ (a ^^ b) = true := by
  cases a <;> cases b <;> cases swap <;> decide

-- Every component decomposition after fewer than m questions can realize
-- the balanced and singleton possibilities.
theorem gapImpossible (m s : Nat) (hs : s < m)
    (budget : s + (m+1-s)*(s+2) ≤ 2*m) : False := by
  have h : s+(m+1-s)*(s+2) = 2*m+2+s*(m-s) := by
    have a : m+1-s = m-s+1 := by omega
    have b : m = (m-s)+s := by omega
    rw [a]
    grind
  omega
#print axioms noFuture
#print axioms noSelfCheck
#print axioms stutter
#print axioms perfect
#print axioms portRecovery
#print axioms aligned
#print axioms oneBit
#print axioms gapImpossible
end Passage

namespace Passage
open Arrow Obelisk

inductive Pick : List Nat → Nat → Prop
  | done : Pick [] 0
  | skip {xs t} (x : Nat) : Pick xs t → Pick (x::xs) t
  | take {xs t} (x : Nat) : Pick xs t → Pick (x::xs) (x+t)

theorem pickZero (xs : List Nat) : Pick xs 0 := by
  induction xs with
  | nil => exact .done
  | cons x _ ih => exact .skip x ih

theorem minSum (xs : List Nat) (a : Nat) (h : ∀ x ∈ xs, a ≤ x) :
    xs.length * a ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have th := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    rw [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem cover (xs : List Nat) (m s : Nat)
    (ord : xs.Pairwise (· ≤ ·)) (pos : ∀ x ∈ xs, 0 < x)
    (count : m+1 ≤ s+xs.length) (total : s+xs.sum = 2*m)
    (t : Nat) (ht : t ≤ m) :
    ∃ r k, r ≤ s ∧ r+k = t ∧ Pick xs k := by
  induction xs generalizing s with
  | nil =>
    simp only [List.length_nil] at count
    exact ⟨t,0,by omega,by omega,.done⟩
  | cons x xs ih =>
    by_cases full : m ≤ s
    · exact ⟨t,0,by omega,by omega,pickZero _⟩
    have hx := pos x (by simp)
    have ⟨le,sorted⟩ := List.pairwise_cons.mp ord
    have small : x ≤ s+1 := by
      apply Classical.byContradiction
      intro big
      have bound := minSum (x::xs) (s+2) (by
        intro y mem
        rcases List.mem_cons.mp mem with eq | rest
        · omega
        · have := le y rest
          omega)
      have mul := Nat.mul_le_mul_right (s+2)
        (show m+1-s ≤ (x::xs).length by omega)
      exact gapImpossible m s (by omega) (by omega)
    rw [List.length_cons] at count
    rw [List.sum_cons] at total
    obtain ⟨r,k,hr,he,p⟩ := ih (s+x) sorted
      (fun y hy => pos y (List.mem_cons_of_mem _ hy)) (by omega) (by omega)
    by_cases low : r ≤ s
    · exact ⟨r,k,low,he,.skip x p⟩
    · exact ⟨r-x,x+k,by omega,by omega,.take x p⟩

theorem adversary (xs : List Nat) (m : Nat) (hm : 0 < m)
    (ord : xs.Pairwise (· ≤ ·)) (pos : ∀ x ∈ xs, 0 < x)
    (count : m < xs.length) (total : xs.sum = 2*m) :
    Pick xs 1 ∧ Pick xs m := by
  have get (t : Nat) (ht : t ≤ m) : Pick xs t := by
    obtain ⟨r,k,hr,he,p⟩ := cover xs m 0 ord pos (by omega) (by omega) t ht
    have eq : k = t := by omega
    exact eq ▸ p
  exact ⟨get 1 hm,get m (by omega)⟩

-- If the transcript can still occur at both heights, exact recovery fails.
theorem conflict {X Y : Type} (q : X → Y) (h : X → Nat)
    {x y : X} (eq : q x = q y) (a : h x = 13) (b : h y = 25) :
    ¬ Rec q h := by
  intro ok
  have e := (recovery_iff_constant_on_fibres _ _).mp ok x y eq
  omega
#print axioms adversary
#print axioms conflict
end Passage

namespace Passage
open Obelisk Arrow

-- For any proposed final question, the relation lists the attainable
-- (true height class, split bit) pairs. The graph argument identifies
-- these relations at the all-same transcript.
inductive Kind where | repeat | oldOld | mixed | last deriving DecidableEq

def possible : Kind → Bool → Bool → Prop
  | .repeat, _, x => x = false
  | .oldOld, h, x => h = true → x = false
  | .mixed, _, _ => True
  | .last, h, x => x = h

abbrev Case (k : Kind) := {p : Bool × Bool // possible k p.1 p.2}
theorem forced (k : Kind) :
    Rec (fun p : Case k => p.val.2) (fun p => p.val.1) ↔ k = .last := by
  unfold Rec
  rw [recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_cases e : k = .last
    · exact e
    have ht : possible k true false := by cases k <;> simp_all [possible]
    have hf : possible k false false := by cases k <;> simp_all [possible]
    exact absurd (h ⟨(true,false),ht⟩ ⟨(false,false),hf⟩ rfl) (show true ≠ false by decide)
  · rintro rfl x y eq
    have a : x.val.2 = x.val.1 := x.property
    have b : y.val.2 = y.val.1 := y.property
    exact a.symm.trans (eq.trans b)

#print axioms forced
end Passage
