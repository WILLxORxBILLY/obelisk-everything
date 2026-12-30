import Links
namespace Strict
open Links
variable {A X : Type}

-- Lists are newest first. Cancel at the exposed end.
def push [DecidableEq A] (a : A) : List A → List A
 | [] => [a]
 | b::l => if a=b then l else a::b::l

def reduce [DecidableEq A] : List A → List A
 | [] => []
 | a::t => push a (reduce t)

def run (U : A → X → X) (x : X) : List A → X
 | [] => x
 | a::t => U a (run U x t)

theorem factor [DecidableEq A] (U : A → X → X) (inv : ∀ a x, U a (U a x) = x)
    (x : X) (w : List A) : run U x (reduce w) = run U x w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [reduce,run,← ih]
    cases reduce w with
    | nil => rfl
    | cons b l =>
      by_cases e : a=b
      · subst b; simp [push,run,inv]
      · simp [push,run,e]

-- Mark is the most recent surviving actor, or the root on an empty word.
def Mark (v : A → Int) (a : A) :=
  v a < 0 ∧ ∀ i, i ≠ a → -(v a) ≤ v i

theorem unique {u : A → Int} {a b : A} (p : Mark u a) (q : Mark u b) : a=b := by
  apply Classical.byContradiction
  intro ne
  have := p.2 b (Ne.symm ne)
  have j := p.1
  have k := q.1
  omega

variable {K : Bank A} (d : ∀ a, K a a = -2) (h : ∀ i a, i ≠ a → 2 ≤ K i a)
include d h in
theorem advance {a b : A} {u : A → Int} (m : Mark u b) (e : a≠b) :
    Mark (step K a u) a := by
  have z := m.1
  have f := m.2 a e
  have pos : 0 < u a := by omega
  have val : step K a u a = -(u a) := by simp only [step,d]; omega
  constructor
  · rw [val]; omega
  intro i ne
  rw [val]
  have j := Int.mul_le_mul_of_nonneg_right (h i a ne) (Int.le_of_lt pos)
  unfold step
  by_cases y : i=b
  · subst i; omega
  · have := m.2 i y; omega

-- Describe reduced paths with the lifted odd-pivot guard.
inductive Path (K : Bank A) (x : A) : List A → A → (A → Int) → Prop where
 | start : Path K x [] x (fun i => K i x)
 | hit {w b u} (old : Path K x w b u) (a : A) (e : a ≠ b) (odd : u a % 2 = 1) :
      Path K x (a::w) a (step K a u)

include d h in
theorem marked {x w a u} (r : Path K x w a u) : Mark u a := by
  induction r with
  | start => simp [Mark,d]; exact fun i ne => h i x ne
  | hit old a e o ih => exact advance d h ih e

include d h in
theorem recover {x w a u} (r : Path K x w a u) :
    ∀ {y t b}, Path K y t b u → x=y ∧ w=t := by
  induction r with
  | start =>
    intro y t b s
    have m := marked d h s
    have j : Mark (fun i => K i x) x := marked d h (Path.start (K:=K) (x:=x))
    have same := unique j m
    subst b
    generalize eq : (fun i => K i x) = v at s
    cases s with
    | start => exact ⟨rfl,rfl⟩
    | @hit _ _ v' old e odd =>
      have f := congrFun eq x
      change K x x = step K x v' x at f
      rw [d] at f
      simp only [step,d] at f
      omega
  | @hit w b v old a ne odd ih =>
    intro y t c s
    have same := unique (advance d h (marked d h old) ne) (marked d h s)
    subst c
    generalize eq : step K a v = z at s
    cases s with
    | start =>
      have f := congrFun eq a
      change step K a v a = K a a at f
      simp only [step,d] at f
      omega
    | @hit _ _ v' old' e odd' =>
      have g := congrArg (step K a) eq
      rw [strictSquare K a v (d a),strictSquare K a v' (d a)] at g
      subst v'
      obtain ⟨rfl,rfl⟩ := ih old'
      exact ⟨rfl,rfl⟩

#print axioms factor
#print axioms advance
#print axioms recover
end Strict
