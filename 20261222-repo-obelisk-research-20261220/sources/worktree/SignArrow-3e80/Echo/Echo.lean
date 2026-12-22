import Arrow
open Obelisk Arrow
namespace Echo
variable {A : Type} [DecidableEq A]

-- All ordered pairs of occurrences, including self pairs.
def square (op : A → A → A) (xs : List A) :=
  xs.flatMap (fun x => xs.map (op x))

private theorem prepend (op : A → A → A) (comm : ∀ x y, op x y = op y x)
    (a z : A) (xs ys : List A) :
    List.count z (xs.flatMap (fun x => (a :: ys).map (op x))) =
    List.count z (xs.map (op a)) +
      List.count z (xs.flatMap (fun x => ys.map (op x))) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons] at ih
    simp only [List.flatMap_cons, List.map_cons, List.count_append, List.count_cons,
      ih, comm x a]
    omega

theorem parity (op : A → A → A) (comm : ∀ x y, op x y = op y x)
    (idem : ∀ x, op x x = x) (xs : List A) (z : A) :
    (square op xs).count z % 2 = xs.count z % 2 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    unfold square at *
    rw [List.flatMap_cons, List.count_append, prepend op comm, List.map_cons,
      idem, List.count_cons, List.count_cons]
    omega

def series (op : A → A → A) (xs : List A) : Nat → List A
  | 0 => xs
  | n + 1 => square op (series op xs n)

theorem forever (op : A → A → A) (comm : ∀ x y, op x y = op y x)
    (idem : ∀ x, op x x = x) (xs : List A) (z : A) (n : Nat) :
    (series op xs n).count z % 2 = xs.count z % 2 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [series, parity op comm idem, ih]

-- The initial odd support is readable even with unknown depth.
theorem persistent (op : A → A → A) (comm : ∀ x y, op x y = op y x)
    (idem : ∀ x, op x x = x) :
    Rec (fun p : List A × Nat => fun z => (series op p.1 p.2).count z)
      (fun p => fun z => p.1.count z % 2) := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro p q same
  funext z
  rw [← forever op comm idem p.1 z p.2, ← forever op comm idem q.1 z q.2]
  exact congrArg (fun k : Nat => k % 2) (congrFun same z)

-- The one-bit fold has a neutral zero. Only XOR can distinguish 41 from 42.
def foldBit (f : Bool → Bool → Bool) : Nat → Bool
  | 0 => false
  | n+1 => f (foldBit f n) true

theorem uniqueBit (f : Bool → Bool → Bool)
    (zero : ∀ b, f false b = b) (neutral : ∀ b, f b false = b)
    (diff : foldBit f 41 ≠ foldBit f 42) : f = Bool.xor := by
  have h : f true true = false := by
    cases e : f true true with
    | false => rfl
    | true =>
      have all (n : Nat) : foldBit f (n+1) = true := by
        induction n with
        | zero => exact zero true
        | succ n ih => rw [foldBit, ih, e]
      exact False.elim (diff ((all 40).trans (all 41).symm))
  funext a b
  cases a <;> cases b <;> simp [zero, neutral, h]

-- A genuine one-bit arrow on a larger domain with an intact origin.
def projected (x : Origin × Fin 2) : Origin := x.1
theorem bitPrice (m : Nat) :
    (∃ s : Origin × Fin 2 → Fin m, Rec (fun x => (projected x,s x)) id) ↔ 2 ≤ m :=
  exactRepair projected id (fun i => (0,i)) (fun _ _ => rfl)
    (fun _ _ e => congrArg Prod.snd e) Prod.snd (fun _ _ a b => Prod.ext a b)

theorem noResurrection {X Y Z W : Type} (r : X → Y) (t : X → Z)
    (h : ¬ Rec r t) (mark : Y → W) : ¬ Rec (fun x => (r x, mark (r x))) t :=
  permanent r t (fun y => (y,mark y)) h

#print axioms forever
#print axioms persistent
#print axioms uniqueBit
#print axioms bitPrice
#print axioms noResurrection
end Echo

namespace Echo
open Obelisk Arrow

def center (x : Origin) := x.val / 12
theorem unorderedPrice (m : Nat) :
    (∃ s : Origin → Fin m, Rec (fun x => (center x,s x)) id) ↔ 12 ≤ m := by
  refine exactRepair center id (fun i : Fin 12 => ⟨i.val, by omega⟩) ?_ ?_
    (fun x => ⟨x.val % 12,by omega⟩) ?_
  · intro i j
    simp only [center]
    omega
  · intro i j e
    exact Fin.ext (congrArg (fun x : Origin => x.val) e)
  · intro x y a b
    simp only [center] at a
    have c := congrArg Fin.val b
    change x.val % 12 = y.val % 12 at c
    simp only [id]
    exact Fin.ext (by omega)

-- Exact local arithmetic for two missing inputs, on an odd cyclic group.
inductive Place where | center | hole | ordinary deriving DecidableEq
def diag : Place → Nat
  | .hole => 0
  | _ => 1
def witnesses : Place → Nat
  | .center => 43
  | .hole => 42
  | .ordinary => 41
theorem counts (p : Place) :
    witnesses p % 2 = diag p ∧
    (witnesses p + diag p) / 2 = (if p = .center then 22 else 21) := by
  cases p <;> decide

-- Assuming the comparison law is applied, a strict ranking forbids a halt.
theorem noRest {X : Type} (step : X → X) (rank : X → Nat) (x : X)
    (inc : ∀ y, rank y < rank (step y)) : step x ≠ x := by
  intro e
  have h := inc x
  rw [e] at h
  exact Nat.lt_irrefl _ h
#print axioms unorderedPrice
#print axioms counts
#print axioms noRest
end Echo

namespace Echo
variable {A : Type}
theorem mass (op : A → A → A) (xs ys : List A) :
    (xs.flatMap (fun x => ys.map (op x))).length = xs.length * ys.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.flatMap_cons, List.length_append, List.length_map, ih,
      List.length_cons, Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem strictMass (op : A → A → A) (xs : List A) (h : 1 < xs.length) :
    xs.length < (square op xs).length := by
  unfold square
  rw [mass]
  have e := Nat.mul_lt_mul_of_pos_left h (show 0 < xs.length by omega)
  simpa using e

-- Omitting the order of the inputs preserves this grading argument only
-- if the readout still counts the whole ordered list.
theorem depthMass (op : A → A → A) (xs : List A) (n : Nat) :
    (series op xs n).length = xs.length ^ (2 ^ n) := by
  induction n with
  | zero => simp [series]
  | succ n ih =>
    rw [series, square, mass, ih, ← Nat.pow_add, Nat.pow_succ 2 n, Nat.mul_two]

theorem stationaryParity [DecidableEq A] (op : A → A → A)
    (comm : ∀ x y, op x y = op y x) (idem : ∀ x, op x x = x)
    (xs : List A) (m n : Nat) :
    (fun z => (series op xs m).count z % 2) =
    (fun z => (series op xs n).count z % 2) := by
  funext z
  rw [forever op comm idem, forever op comm idem]

#print axioms strictMass
#print axioms depthMass
#print axioms stationaryParity
end Echo
