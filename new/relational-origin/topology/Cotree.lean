import Std
namespace Cotree
abbrev Word := List Bool

-- One oriented physical move. Leading positions have larger weight.
inductive Down : Word → Word → Prop
 | flip : Down [true] [false]
 | slide (s : Word) : Down (true::false::s) (false::true::s)
 | keep (c : Bool) {s t} : Down s t → Down (c::s) (c::t)

def first : Word → Word
 | [] => []
 | [true] => [false]
 | true::false::s => false::true::s
 | false::s => false::first s
 | true::true::s => true::first (true::s)

-- The leftover edges lie inside the suffix after the FIRST 10.
def suffix : Word → Word → Prop
 | false::s,false::t => suffix s t
 | true::false::s,true::false::t => Down s t
 | true::true::s,true::true::t => suffix (true::s) (true::t)
 | _,_ => False

def potential : Word → Nat
 | [] => 0
 | a::s => potential s + if a then s.length+1 else 0
theorem descent {s t} (e : Down s t) :
    s.length = t.length ∧ potential s = potential t + 1 := by
  induction e with
  | flip => decide +kernel
  | slide s => simp [potential]; omega
  | keep a e ih => simp [potential,ih.1,ih.2]; omega

theorem chosen {s t} (e : Down s t) : Down s (first s) := by
  induction e with
  | flip => exact .flip
  | slide s => exact .slide _
  | @keep a x y e ih =>
    cases a
    · exact .keep _ ih
    · cases x with
      | nil => cases e
      | cons b s =>
        cases b
        · exact .slide _
        · exact .keep _ ih

theorem split (s t : Word) : suffix s t ↔ Down s t ∧ t ≠ first s := by
  induction s generalizing t with
  | nil => cases t <;> simp [suffix] <;> intro e <;> cases e
  | cons b s ih =>
    cases b
    · cases t with
      | nil => simp [suffix]; intro e; cases e
      | cons c t =>
        cases c
        · rw [suffix,ih,first]
          simp only [ne_eq,List.cons.injEq,true_and]
          exact and_congr ⟨.keep _,fun h => by cases h; assumption⟩ Iff.rfl
        · simp [suffix]; intro e; cases e
    · cases s with
      | nil =>
        constructor
        · cases t with
          | nil => simp [suffix]
          | cons c t => cases c <;> simp [suffix]
        · rintro ⟨h,e⟩
          cases h with
          | flip => exact False.elim (e rfl)
          | keep a h => cases h
      | cons c s =>
        cases c
        · constructor
          · cases t with
            | nil => simp [suffix]
            | cons a t =>
              cases a
              · simp [suffix]
              · cases t with
                | nil => simp [suffix]
                | cons b t =>
                  cases b
                  · rw [suffix]; exact fun e => ⟨.keep _ (.keep _ e),by simp [first]⟩
                  · simp [suffix]
          · rintro ⟨h,e⟩
            cases h with
            | slide _ => exact False.elim (e rfl)
            | keep a h => cases h with | keep b h => exact h
        · constructor
          · cases t with
            | nil => simp [suffix]
            | cons a t =>
              cases a
              · simp [suffix]
              · cases t with
                | nil => simp [suffix]
                | cons b t =>
                  cases b
                  · simp [suffix]
                  · rw [suffix,ih,first]
                    rintro ⟨e,h⟩
                    exact ⟨.keep _ e,by simpa using h⟩
          · rintro ⟨h,e⟩
            cases h with
            | keep a h =>
              rw [first] at e
              have r := (ih _).mpr ⟨h,fun z => e (congrArg (List.cons true) z)⟩
              rename_i u
              cases u with
              | nil => cases h
              | cons d t =>
                cases d
                · simp [suffix] at r
                · exact r
#print axioms split
#print axioms chosen
#print axioms descent

def pad (c : Bool) : Nat → Word → Word
 | 0, s => s
 | k+1, s => c :: pad c k s

theorem front (a : Nat) (s : Word) :
    first (pad false a s) = pad false a (first s) := by
  induction a with
  | zero => rfl
  | succ k ih => simp only [pad,first,ih]
theorem slide (b : Nat) (s : Word) :
    first (pad true (b+1) (false::s)) = pad true b (false::true::s) := by
  induction b with
  | zero => rfl
  | succ k ih => exact congrArg (List.cons true) ih
theorem here (c : Bool) (k : Nat) {s t} (h : Down s t) :
    Down (pad c k s) (pad c k t) := by
  induction k with
  | zero => exact h
  | succ k ih => exact Down.keep _ ih

-- Old parent enters the component whose two-bit suffix is 11.
-- New parent removes the sole edge of the one-bit component.
def label (a b : Nat) (s : Word) := pad false a (pad true (b+1) (false::s))
theorem exchange (a b : Nat) :
    first (label a (b+1) [true]) = label a b [true,true] ∧
    Down (label a (b+1) [true]) (label a (b+1) [false]) ∧
    label a (b+1) [false] ≠ label a b [true,true] := by
  refine ⟨?_,here false a (here true (b+2) (.keep _ .flip)),?_⟩
  · unfold label
    rw [front,slide]
  · have zeroes (c : Bool) (n : Nat) (s t : Word) (h : s ≠ t) :
        pad c n s ≠ pad c n t := by
      induction n with
      | zero => exact h
      | succ k ih => simp only [pad,ne_eq,List.cons.injEq,true_and]; exact ih
    have padRight (k : Nat) (s : Word) : pad true (k+1) s = pad true k (true::s) := by
      induction k with
      | zero => rfl
      | succ k ih => exact congrArg (List.cons true) ih
    unfold label
    rw [padRight (b+1)]
    exact zeroes false a _ _ (zeroes true (b+1) (true::[false,false]) [false,true,true] (by decide))

-- The components of positive size at suffix lengths 1 and 2 have
-- 1 and 3 edges. Larger suffixes have even size.
def edges : Nat → Nat
 | 0 => 0
 | 1 => 1
 | k+2 => (k+3) * 2^k
theorem oddExactly (n : Nat) : edges n % 2 = 1 ↔ n = 1 ∨ n = 2 := by
  match n with
  | 0 | 1 | 2 => decide +kernel
  | k+3 => simp [edges, Nat.pow_succ, Nat.mul_assoc, Nat.mul_mod]

-- The remaining prefix has a leading zeros, a single one and 01.
-- In this corner the one optional repair always swaps arrivals 2 and 5 at 4.
theorem repairArms (a : Nat) :
    first (pad false a [true,false,false]) = pad false a [false,true,false] ∧
    suffix (pad false a [true,false,true]) (pad false a [true,false,false]) := by
  rw [front]
  refine ⟨rfl,?_⟩
  induction a with
  | zero => exact Down.flip
  | succ k ih => exact ih
#print axioms exchange
#print axioms oddExactly
#print axioms repairArms
end Cotree
