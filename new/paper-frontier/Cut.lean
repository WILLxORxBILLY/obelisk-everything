-- Core Lean 4.15.0. A trajectory is indexed by all its current comparison bits.
-- level is a finite shortest-path label. Only actors reachable from sensors are needed.
namespace Frontier
variable {I : Type} (edge : I → I → Bool) (level cost : I → Nat)

def update (a : I) (x : I → Bool) (b : I) :=
  xor (x b) (edge a b && x a)

def crosses (a : I) (h : Nat) : Prop := level a - cost a < h ∧ h ≤ level a

def agree (h : Nat) (x y : I → Bool) := ∀ b, level b < h → x b = y b

def matched (h : Nat) : List I → (I → Bool) → (I → Bool) → Prop
  | [], _, _ => True
  | a::w, x, y => (crosses level cost a h → x a = y a) ∧
    matched h w (update edge a x) (update edge a y)

def seen (h : Nat) : List I → (I → Bool) → (I → Bool) → Prop
  | [], x, y => agree level h x y
  | a::w, x, y => agree level h x y ∧ seen h w (update edge a x) (update edge a y)

theorem simulation
    (route : ∀ a b, edge a b = true → level a ≤ level b + cost a)
    (h : Nat) (w : List I) (x y : I → Bool)
    (start : agree level h x y) (logEq : matched edge level cost h w x y) :
    seen edge level h w x y := by
  induction w generalizing x y with
  | nil => exact start
  | cons a w ih =>
    change (_ → x a = y a) ∧ _ at logEq
    refine ⟨start, ih _ _ ?_ logEq.2⟩
    intro b hb
    unfold update
    rw [start b hb]
    cases e : edge a b with
    | false => simp
    | true =>
      have ha : x a = y a := by
        by_cases hin : level a < h
        · exact start a hin
        · apply logEq.1
          have := route a b e
          unfold crosses
          omega
      rw [ha]

-- Count all integer thresholds charged for one executed turn.
theorem width (a : I) :
    level a - (level a - cost a) ≤ cost a := by omega

-- The q,a,b,c path in comparison coordinates. Below are the bits observed
-- at times 0,1,3,6 on one evolving input.
inductive Site | q | a | b | c
open Site
def path : Site → Site → Bool
  | q,a | a,q | a,b | b,a | b,c | c,b => true
  | _,_ => false

def dist : Site → Nat | q => 0 | a => 2 | b => 5 | c => 10
def price : Site → Nat | q => 1 | a => 2 | b => 3 | c => 5
theorem routes (i j : Site) : path i j = true → dist i ≤ dist j + price i := by
  cases i <;> cases j <;> decide

def observe (x : Site → Bool) :=
  let y := update path a x
  let z := update path a (update path b y)
  let t := update path a (update path b (update path c z))
  (x q, y q, z q, t q)

theorem decode (x : Site → Bool) :
    let (u,v,w,t) := observe x
    (u, xor u v, xor v w, xor w t) = (x q, x a, x b, x c) := by
  simp only [observe,update,path]
  cases x q <;> cases x a <;> cases x b <;> cases x c <;> decide

#print axioms simulation
#print axioms width
#print axioms routes
#print axioms decode
end Frontier
