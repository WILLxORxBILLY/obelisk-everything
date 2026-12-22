import Formation
-- Abstract dimensions of reachable spans, in chronological order.
namespace Memory
structure Budget where
  A : ℕ → ℕ
  B : ℕ → ℕ
  C : ℕ → ℕ
  initial : 1 ≤ A 0 ∧ 1 ≤ B 0 ∧ 1 ≤ C 0
  retain : ∀ n, A n ≤ A (n+1)
  backB : ∀ n, B n ≤ A (n+1)
  backC : ∀ n, C n ≤ A (n+1)
  outB : ∀ n, 1 + A n ≤ B (n+1)
  outC : ∀ n, 1 + A n ≤ C (n+1)
theorem lower (d : Budget) (n : ℕ) :
    1 + n/2 ≤ d.A n ∧ 1 + (n+1)/2 ≤ d.B n ∧ 1 + (n+1)/2 ≤ d.C n := by
  induction n with
  | zero => exact d.initial
  | succ n ih =>
    have h := d.retain n
    have g := d.backB n
    have p := d.outB n
    have q := d.outC n
    omega
def attained : Budget where
  A n := 1+n/2
  B n := 1+(n+1)/2
  C n := 1+(n+1)/2
  initial := by decide
  retain := by intro n; omega
  backB := by intro n; omega
  backC := by intro n; omega
  outB := by intro n; omega
  outC := by intro n; omega
inductive Site | z | a (i : ℕ) | b (i : ℕ) | c (i : ℕ) deriving DecidableEq
open Site
def step : Orbit.P → Site → Site
| .a,z => z
| .a,a i => a i
| .a,b i => c i
| .a,c i => b i
| .b,z => c 0
| .b,a i => c (i+1)
| .b,b i => b i
| .b,c i => a i
| .c,z => b 0
| .c,a i => b (i+1)
| .c,b i => a i
| .c,c i => c i
def read : Site → Orbit.Reg
| z => Orbit.zero
| a _ => Orbit.A
| b _ => Orbit.B
| c _ => Orbit.C
def allowed (n : ℕ) : Site → Prop
| z => True
| a i => i ≤ n/2
| b i | c i => i ≤ (n+1)/2
theorem exactRead (u : Orbit.P) (x : Site) : read (step u x) = Internal.U u (read x) := by
  cases u <;> cases x <;> rfl
theorem injective (u : Orbit.P) : Function.Injective (step u) := by
  intro x y h
  cases u <;> cases x <;> cases y <;> simp [step] at h ⊢ <;> assumption
theorem fits (n : ℕ) (u : Orbit.P) (x : Site) (h : allowed n x) :
    allowed (n+1) (step u x) := by
  cases u <;> cases x <;> simp [step,allowed] at * <;> omega
theorem hiddenCross :
    step .c (step .b (c 0)) ≠ step .a (step .c (c 0)) := by decide
#print axioms lower
#print axioms attained
#print axioms exactRead
#print axioms injective
#print axioms fits
#print axioms hiddenCross
end Memory
namespace Memory
open Site
-- With only the empty history, no recurrent input is supplied at depth zero.
theorem rootedLower (A B C : ℕ → ℕ)
    (ba : ∀ n, B n ≤ A (n+1))
    (ab : ∀ n, 1 + A n ≤ B (n+1))
    (ac : ∀ n, 1 + A n ≤ C (n+1)) (n : ℕ) :
    n/2 ≤ A n ∧ (n+1)/2 ≤ B n ∧ (n+1)/2 ≤ C n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := ba n
    have p := ab n
    have q := ac n
    omega
def rooted (n : ℕ) : Site → Prop
| z => True
| a i => i < n/2
| b i | c i => i < (n+1)/2
theorem rootedFits (n : ℕ) (u : Orbit.P) (x : Site) (h : rooted n x) :
    rooted (n+1) (step u x) := by
  cases u <;> cases x <;> simp [step,rooted] at * <;> omega
#print axioms rootedLower
#print axioms rootedFits
end Memory
