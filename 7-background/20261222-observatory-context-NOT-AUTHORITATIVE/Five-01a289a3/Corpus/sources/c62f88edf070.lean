import Continuation
open Continuation Continuation.Eight
namespace Endogenous

-- A positive pair remains positive even under repeated internal exchanges.
theorem pair (b : Bool) : (b != false) = b := by cases b <;> rfl

-- Work in aligned coordinates. Rows may include every external column.
abbrev Table := Nat → Nat → Bool
def change (g : Table) (a b : Nat) : Table := fun i j =>
  if i = b then (if j = b then false else g i j != g a j)
  else if j = b then g i j != g i a else g i j
def run (g : Table) : List (Nat × Nat) → Table
  | [] => g
  | (a,b)::w => run (change g a b) w
theorem internal (S : Nat → Prop) (g h : Table) (w : List (Nat × Nat))
    (agree : ∀ i, S i → ∀ j, g i j = h i j)
    (inside : ∀ e ∈ w, S e.1 ∧ S e.2) :
    ∀ i, S i → ∀ j, run g w i j = run h w i j := by
  induction w generalizing g h with
  | nil => exact agree
  | cons e w ih =>
    obtain ⟨a,b⟩ := e
    have ha : S a := (inside (a,b) (by simp)).1
    apply ih
    · intro i hi j
      simp only [change, agree i hi, agree a ha]
    · exact fun e he => inside e (List.mem_cons_of_mem _ he)

def fork (p : Point) := decide (2 ≤ (next p).length)
def echoes (p : Point) :=
  let children := next p
  let grandchildren := children.flatMap next
  decide (2 ≤ ((p::grandchildren).filter fork).length) ||
    decide (2 ≤ (children.filter fork).length)
def alive (p : Point) := core.contains p
theorem audit : (reachable.all fun p =>
    (echoes p == alive p) &&
    ((next p).filter echoes).length == (if echoes p then 1 else 0)) = true := by
  native_decide

def pick (b : Bool) : Point :=
  if b then ⟨[98,29,218,134,38,209,165,108],2,3⟩
  else ⟨[98,13,218,150,236,209,181,124],4,3⟩
def shape (p : Point) := ((next p).map fun q => (next q).length).mergeSort
theorem witness : ([true,false].all fun b =>
    reachable.contains (pick b) && alive (pick b) == b &&
    shape (pick b) == [1,1]) = true := by native_decide
theorem shallow : ¬ Recovers (fun b => shape (pick b)) (fun b => alive (pick b)) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : alive (pick true) ≠ alive (pick false))
    (h true false (by native_decide))
theorem repair {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (shape (pick b),r b)) (fun b => alive (pick b)) ↔
    r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : alive (pick true) ≠ alive (pick false))
      (h true false (Prod.ext (by change shape (pick true) = shape (pick false); native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all
def Domain := {p : Point // p ∈ reachable}
theorem deep : Recovers (fun p : Domain => echoes p.val) (fun p => alive p.val) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  have test : (reachable.all fun p => echoes p == alive p) = true := by native_decide
  have ok (p : Domain) : echoes p.val = alive p.val := by
    apply eq_of_beq
    apply List.all_eq_true.mp test
    exact p.property
  intro p q e
  exact (ok p).symm.trans (e.trans (ok q))

def hard : Point := ⟨[114,21,154,68,199,193,185,116],4,0⟩
def aligned (b : Bool) (i : Nat) :=
  if b then i else [7,2,1,3,4,5,6,0].getD i i
def localRows (b : Bool) := [6,4,0,7].map fun i =>
  vertices.map fun j => linked hard (aligned b i) (aligned b j)
def outside (b : Bool) := linked hard (aligned b 1) 3
def selected (b : Bool) := alive {hard with b := aligned b 0}
theorem blocked : ¬ Recovers localRows selected := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : selected true ≠ selected false) (h true false (by native_decide))
theorem extra {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (localRows b,r b)) selected ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : selected true ≠ selected false)
      (h true false (Prod.ext (by change localRows true = localRows false; native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all
theorem exterior : Recovers outside selected := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q
  cases p <;> cases q <;> native_decide

def exchange (g : Graph) (a b : Nat) :=
  let d := (g.getD a 0) ^^^ (1 <<< b)
  vertices.map fun i => (g.getD i 0) ^^^ (if i == b then d else 0) ^^^
    (if d.testBit i then 1 <<< b else 0)
def check : Graph → List (Nat × Nat) → Bool
  | _, [] => false
  | g, (a,b)::w =>
    let p : Point := ⟨g,a,b⟩
    Eight.proper p && if w.isEmpty then
      match next p with
      | [q] => q.a == 4 && q.b == 0 && !linked q 4 7 &&
        (next q).length == 1 && ((next q).flatMap next).length == 2 &&
        (((next q).flatMap next).flatMap next).isEmpty
      | _ => false
    else check (exchange g a b) w
theorem falsePositive : (alive hard && reachable.contains {hard with b := 7} &&
    !alive {hard with b := 7} &&
    check hard.g [(1,0),(2,7),(6,0),(6,7),(6,4),(3,4)]) = true := by native_decide

def prior : Point := ⟨[12,52,75,197,34,146,12,40],2,0⟩
def sample (b : Bool) : Point :=
  if b then ⟨[98,21,218,84,46,209,173,100],3,6⟩
  else ⟨[70,53,75,196,34,146,13,40],0,1⟩
def three (p : Point) := ((next p).map shape).mergeSort
def layer (p : Point) (n : Nat) :=
  (List.range n).foldl (fun u _ => u.flatMap next) [p]
def fourth (b : Bool) := decide (2 ≤ (layer (sample b) 4).length)
theorem elsewhere : (Eight.proper prior && (next prior).contains (sample false) &&
    alive (sample true) && echoes (sample false) &&
    three (sample true) == [[2,2]] && three (sample false) == [[2,2]] &&
    ((List.range 12).map fun i => (layer (sample false) i).length) ==
      [1,1,2,4,1,1,1,1,1,1,1,0]) = true := by native_decide
theorem across : ¬ Recovers (fun b => three (sample b)) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.noConfusion (h true false (by native_decide))
theorem acrossRepair : Recovers fourth id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro a b
  cases a <;> cases b <;> native_decide
end Endogenous
