import Std

namespace TraceAudit

variable {X A M Y : Type}

def walk (step : M → A → M) (q : M) (w : List A) := w.foldl step q

theorem suffix (step : M → A → M)
    (inj : ∀ x y a, step x a = step y a → x = y)
    (u v : M) (s : List A) (e : walk step u s = walk step v s) : u = v := by
  induction s generalizing u v with
  | nil => exact e
  | cons a as ih => exact inj u v a (ih _ _ e)

theorem pullback (step : M → A → M)
    (inj : ∀ x y a, step x a = step y a → x = y) (test : M → Y)
    (u v : M) (s : List A) (different : test u ≠ test v) :
    walk step u s ≠ walk step v s := by
  intro h
  exact different (congrArg test (suffix step inj u v s h))

theorem collapsed (view : X → M) (read : M → Y)
    {x y : X} (e : view x = view y) : read (view x) = read (view y) :=
  congrArg read e

theorem cell (view : X → M) (target : X → Y) (encode : X → A)
    (out : M → A → Y) (works : ∀ x, out (view x) (encode x) = target x)
    {x y : X} (e : view x = view y) (d : target x ≠ target y) :
    encode x ≠ encode y := by
  intro h
  exact d (by rw [← works x, ← works y, e, h])

theorem consecutive (a b c d : Nat)
    (s : a ≤ b) (u : c ≤ d) : a+c ≤ b+d := by omega

theorem reversal : ∀ x y : Bool, ((x != y) != y) = x := by decide
theorem forcedThree : ¬ ∃ i : Fin 3, ∀ x : Fin 3, i ≠ x := by decide
theorem pairs : ∀ i j : Fin 3, ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by decide

def B (x a : Nat) : Nat :=
  (x%2*(a/2%2)+x/2%2*(a%2)+x/4%2*(a/8%2)+x/8%2*(a/4%2))%2
def step4 (x a : Nat) : Nat := if B x a = 1 then x ^^^ a else 0
def run (x : Nat) (w : List Nat) := walk step4 x w
def guard (x : Nat) := if B x 1 = 1 ∧ B x 4 = 1 then x ^^^ 4 else 0
theorem triple : ∀ i : Fin 16, run i [1,1,4] = guard i ∧
    run i [1,4,1] = guard i ∧ run i [4,1,1] = guard i := by decide

def header := [2,1,3,6,12,10]
def loop0 := [2,1,3,7,8,15]
def loop1 := [6,12,10,7,8,15]
theorem singleStart : ∀ i : Fin 16, run i header = (if i.val = 1 then 1 else 0) := by decide
theorem returnPair : run 1 loop0 = 1 ∧ run 1 loop1 = 1 := by decide
theorem emptySeparate : run 1 [] ≠ run 1 [1,1] := by decide
theorem window : ∀ i : Fin 4, run i [2,1,3] = run i [3,1,2] := by decide
theorem oneProbe : B 2 2 ≠ B 3 2 := by decide
theorem phaseCharge (a b : Nat) (h : a ≤ b) :
    2*a + 1 ≤ 2*b + 1 := by omega

abbrev cost (n b : Nat) := 2^(b-1) < n ∧ n ≤ 2^b
theorem four : cost 991872 20 ∧ cost 1053864 21 ∧ cost 1075200 21 := by decide
theorem six : cost 15759699148800 44 ∧ cost 16793929405440 44 ∧
    cost 16862860541952 44 := by decide
theorem tagged : cost 92881 17 ∧ cost 876062944 30 ∧
    cost 119 7 ∧ cost 54972 16 := by decide
theorem rank4total : 15*991872+120*1053864+90*1075200 = 15*254*252*248 := by decide
theorem rank6total : 63*15759699148800+2016*16793929405440+1890*16862860541952 =
    63*1022*1020*1016*1008*992 := by decide

theorem historyDefect (a b : Int) : (a+b)^2-(a-b)^2 = 4*a*b := by
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.add_mul, Int.mul_add,
    Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  rw [Int.mul_comm b a]
  omega
end TraceAudit
#print axioms TraceAudit.suffix
#print axioms TraceAudit.pullback
#print axioms TraceAudit.collapsed
#print axioms TraceAudit.cell
#print axioms TraceAudit.consecutive
#print axioms TraceAudit.reversal
#print axioms TraceAudit.forcedThree
#print axioms TraceAudit.pairs
#print axioms TraceAudit.triple
#print axioms TraceAudit.singleStart
#print axioms TraceAudit.returnPair
#print axioms TraceAudit.emptySeparate
#print axioms TraceAudit.window
#print axioms TraceAudit.oneProbe
#print axioms TraceAudit.phaseCharge
#print axioms TraceAudit.four
#print axioms TraceAudit.six
#print axioms TraceAudit.tagged
#print axioms TraceAudit.rank4total
#print axioms TraceAudit.rank6total
#print axioms TraceAudit.historyDefect
