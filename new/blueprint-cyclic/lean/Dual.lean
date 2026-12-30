import Init

/-!
Integer certificates for an explicitly supplied list of controller states
and rows. A row names a target and the predecessor set for one fixed input.
Input availability is already accounted for by that set. This file uses
natural counts, so no conversion to floating point or subtraction is needed.
-/
namespace Cyclic

def total {S : Type} (states : List S) (f : S → Nat) : Nat :=
  match states with
  | [] => 0
  | s :: ss => f s + total ss f

namespace Total
variable {S I : Type}

theorem mono (ss : List S) {f g : S → Nat}
    (h : ∀ s ∈ ss, f s ≤ g s) : total ss f ≤ total ss g := by
  induction ss with
  | nil => exact Nat.le_refl _
  | cons a l ih =>
    apply Nat.add_le_add (h a (by simp))
    exact ih fun s hs => h s (by simp [hs])

theorem strict (ss : List S) {f g : S → Nat}
    (h : ∀ s ∈ ss, f s ≤ g s) (lt : ∃ s ∈ ss, f s < g s) :
    total ss f < total ss g := by
  induction ss with
  | nil => simp at lt
  | cons a l ih =>
    have tail : ∀ s ∈ l, f s ≤ g s := fun s hs => h s (by simp [hs])
    obtain ⟨s, hs, less⟩ := lt
    rcases List.mem_cons.mp hs with rfl | hs
    · exact Nat.add_lt_add_of_lt_of_le less (mono l tail)
    · exact Nat.add_lt_add_of_le_of_lt (h a (by simp)) (ih tail ⟨s, hs, less⟩)

theorem plus (ss : List S) (f g : S → Nat) :
    total ss (fun s => f s + g s) = total ss f + total ss g := by
  induction ss with
  | nil => rfl
  | cons a l ih =>
    simp only [total, ih]
    omega

theorem zero (ss : List S) : total ss (fun _ => 0) = 0 := by
  induction ss with
  | nil => rfl
  | cons a l ih => simp only [total,ih,Nat.zero_add]

theorem right (ss : List S) (f : S → Nat) (b : Nat) :
    total ss (fun s => f s * b) = total ss f * b := by
  induction ss with
  | nil => exact (Nat.zero_mul _).symm
  | cons a l ih => simp only [total,ih,Nat.add_mul]

theorem swap (rr : List I) (ss : List S) (m : I → S → Nat) :
    total rr (fun i => total ss (m i)) =
    total ss (fun s => total rr (fun i => m i s)) := by
  induction rr with
  | nil => exact (zero ss).symm
  | cons a l ih =>
    simp only [total,ih]
    exact (plus ss (m a) (fun s => total l (fun i => m i s))).symm

theorem combine (rr : List I) (ss : List S) (m : I → S → Nat) (c : S → Nat) :
    total rr (fun i => total ss (fun s => m i s * c s)) =
    total ss (fun s => total rr (fun i => m i s) * c s) := by
  rw [swap rr ss (fun i s => m i s * c s)]
  simp only [right]

theorem missing [DecidableEq S] (ss : List S) (d : S) (k : Nat) (h : d ∉ ss) :
    total ss (fun s => if s = d then k else 0) = 0 := by
  induction ss with
  | nil => rfl
  | cons a l ih =>
    have ne : a ≠ d := fun e => h (by simp [e])
    have notin : d ∉ l := fun hd => h (by simp [hd])
    simp [total, ne, ih notin]

theorem single [DecidableEq S] (ss : List S) (d : S) (k : Nat)
    (unique : ss.Nodup) (h : d ∈ ss) :
    total ss (fun s => if s = d then k else 0) = k := by
  induction ss with
  | nil => simp at h
  | cons a l ih =>
    obtain ⟨absent, uniq⟩ := List.nodup_cons.mp unique
    rcases List.mem_cons.mp h with rfl | hd
    · simp [total, missing l d k absent]
    · have ne : a ≠ d := fun e => absent (e.symm ▸ hd)
      simp [total, ne, ih uniq hd]

end Total

/-- Compare two incidence matrices through nonnegative row multipliers.
Every column must be weakly overloaded and some column strictly overloaded. -/
def dualOK {I S : Type} (rr : List I) (ss : List S)
    (L U : I → S → Nat) (y : I → Nat) : Bool :=
  let fromRows := fun s => total rr (fun i => L i s * y i)
  let toRows := fun s => total rr (fun i => U i s * y i)
  ss.all (fun s => decide (toRows s ≤ fromRows s)) &&
  ss.any (fun s => decide (toRows s < fromRows s))

def dot {S : Type} (ss : List S) (r c : S → Nat) :=
  total ss (fun s => r s * c s)

theorem scaled {S : Type} (ss : List S) (r c : S → Nat) (b : Nat) :
    total ss (fun s => r s * b * c s) = dot ss r c * b := by
  unfold dot
  rw [← Total.right]
  simp only [Nat.mul_assoc, Nat.mul_comm b]

theorem dual_sound {I S : Type} {rr : List I} {ss : List S}
    {L U : I → S → Nat} {y : I → Nat}
    (proof : dualOK rr ss L U y = true) :
    ¬ ∃ c : S → Nat, (∀ s ∈ ss, 0 < c s) ∧
       ∀ i ∈ rr, dot ss (L i) c ≤ dot ss (U i) c := by
  rintro ⟨c, pos, feasible⟩
  simp only [dualOK, Bool.and_eq_true, List.all_eq_true, List.any_eq_true,
    decide_eq_true_eq] at proof
  have h :
      total rr (fun i => total ss (fun s => L i s * y i * c s)) ≤
      total rr (fun i => total ss (fun s => U i s * y i * c s)) := by
    apply Total.mono
    intro i hi
    rw [scaled, scaled]
    exact Nat.mul_le_mul_right (y i) (feasible i hi)
  rw [Total.combine rr ss (fun i s => L i s * y i),
      Total.combine rr ss (fun i s => U i s * y i)] at h
  apply Nat.not_lt.mpr h
  apply Total.strict
  · intro s hs
    exact Nat.mul_le_mul_right (c s) (proof.1 s hs)
  · obtain ⟨s, hs, lt⟩ := proof.2
    exact ⟨s, hs, Nat.mul_lt_mul_of_pos_right lt (pos s hs)⟩

/-- A row is the entire incoming set for one input and target. -/
structure Row (S : Type) where
  fromState : S → Bool
  target : S

def L {I S : Type} (rows : I → Row S) (i : I) (s : S) :=
  if (rows i).fromState s then 1 else 0

def U {I S : Type} [DecidableEq S] (rows : I → Row S) (R : Nat) (i : I) (s : S) :=
  if s = (rows i).target then R else 0

def feasible {I S : Type} (rr : List I) (ss : List S) (rows : I → Row S)
    (R : Nat) (c : S → Nat) :=
  (∀ s ∈ ss, 0 < c s) ∧
  ∀ i ∈ rr, total ss (fun s => if (rows i).fromState s then c s else 0)
       ≤ R * c (rows i).target

theorem capacity_obstruction {I S : Type} [DecidableEq S]
    {rr : List I} {ss : List S} {rows : I → Row S} {R : Nat} {y : I → Nat}
    (unique : ss.Nodup) (targets : ∀ i ∈ rr, (rows i).target ∈ ss)
    (proof : dualOK rr ss (L rows) (U rows R) y = true) :
    ¬ ∃ c, feasible rr ss rows R c := by
  rintro ⟨c, pos, ok⟩
  apply dual_sound proof
  refine ⟨c, pos, ?_⟩
  intro i hi
  have src : dot ss (L rows i) c =
      total ss (fun s => if (rows i).fromState s then c s else 0) := by
    apply congrArg (total ss)
    funext s
    cases h : (rows i).fromState s <;> simp [L,h]
  have dst : dot ss (U rows R i) c = R * c (rows i).target := by
    have h : (fun s => U rows R i s * c s) =
        (fun s => if s = (rows i).target then R * c (rows i).target else 0) := by
      funext s
      by_cases hs : s = (rows i).target <;> simp [U, hs]
    unfold dot
    rw [h]
    exact Total.single ss _ _ unique (targets i hi)
  rw [src,dst]
  exact ok i hi

#print axioms dual_sound
#print axioms capacity_obstruction

namespace Pair

/-- State 0 is x, 1 is y, 2 is z. False and true denote distinct inputs.
False takes x,y,z to x. True takes x,y to y and is disabled on z. -/
def rows : Bool → Row (Fin 3)
  | false => ⟨fun _ => true, 0⟩
  | true => ⟨fun s => s != 2, 1⟩

def states : List (Fin 3) := [0,1,2]
def inputs : List Bool := [false,true]

theorem unit_dual :
    dualOK inputs states (L rows) (U rows 2) (fun _ => 1) = true := by decide

theorem critical_impossible : ¬ ∃ c, feasible inputs states rows 2 c :=
  capacity_obstruction (by decide) (by decide) unit_dual

/-- Two possibilities per receipt leave total pressure one higher each tick.
z has no incoming edge and its capacity remains one. -/
def step (p : Nat × Nat) : Nat × Nat :=
  (max p.1 ((p.1 + p.2 + 1 + 1) / 2), max p.2 ((p.1 + p.2 + 1) / 2))

def rounds : Nat → Nat × Nat
  | 0 => (1,1)
  | t + 1 => step (rounds t)

theorem exact_critical (t : Nat) :
    rounds t = (1 + (t+1)/2, 1 + t/2) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [rounds,ih,step, Prod.mk.injEq]
    omega

theorem total_critical (t : Nat) :
    (rounds t).1 + (rounds t).2 + 1 = t + 3 := by
  rw [exact_critical]
  simp only
  omega

theorem radix_three : feasible inputs states rows 3 (fun _ => 1) := by
  constructor
  · intro s _; exact Nat.zero_lt_one
  · intro i _
    cases i <;> decide

/-- Removing the z → x transition leaves the same internal x,y pressure
and admits an all-ones witness even at radix two. -/
def internal (a : Bool) : Row (Fin 3) := ⟨fun s => s != 2, (rows a).target⟩

theorem critical_bounded : feasible inputs states internal 2 (fun _ => 1) := by
  constructor
  · intro s _; exact Nat.zero_lt_one
  · intro i _
    cases i <;> decide

#print axioms unit_dual
#print axioms critical_impossible
#print axioms exact_critical
#print axioms total_critical
#print axioms radix_three
#print axioms critical_bounded

end Pair
end Cyclic
