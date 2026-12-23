/-! Own checks of Dec 23 claims (framework session). Plain Lean 4 core, no Mathlib. -/

/-! 1. The crossing is forced (gamma-logic §3).
A question on the two-point orbit is a row (u,v) of two bits. s swaps the entries.
Every term in XOR and s has the form a·x ⊕ b·sx ⊕ c·y ⊕ d·sy. -/
abbrev Row := Bool × Bool
def sw (r : Row) : Row := (r.2, r.1)
def xr (p q : Row) : Row := (xor p.1 q.1, xor p.2 q.2)
def sc (k : Bool) (r : Row) : Row := if k then r else (false, false)
def term (a b c d : Bool) (x y : Row) : Row :=
  xr (xr (sc a x) (sc b (sw x))) (xr (sc c y) (sc d (sw y)))
def rows : List Row := [(false,false),(false,true),(true,false),(true,true)]
def keeps (f : Row → Row → Row) : Bool := rows.all fun x => f x x == x
def invertible (f : Row → Row → Row) : Bool :=
  rows.all fun x => (rows.map (f x)).eraseDups.length == 4
def active (f : Row → Row → Row) : Bool := rows.any fun x => rows.any fun y => f x y != y
def bools : List Bool := [false, true]
def classified : List (Bool × Bool × Bool × Bool × Bool) :=
  bools.bind fun a => bools.bind fun b => bools.bind fun c => bools.bind fun d =>
    if keeps (term a b c d) && invertible (term a b c d)
    then [(a,b,c,d, active (term a b c d))] else []
-- Exactly two survive: passive exchange (c=1) and the active rule (a=1,b=1,d=1).
theorem two_survive : classified = [(false,false,true,false,false),(true,true,false,true,true)] := by decide
def F (x y : Row) : Row := xr x (sw (xr x y))
theorem F_is_term : ∀ a b c d : Bool, F (a,b) (c,d) = term true true false true (a,b) (c,d) := by decide

/-! 2. In the chart is=0 (10), neither=1 (00), is not=2 (01), both=3 (11), F is 2x−y mod 4. -/
def rail : Fin 4 → Row
  | 0 => (true,false) | 1 => (false,false) | 2 => (false,true) | 3 => (true,true)
theorem chart : ∀ x y : Fin 4, F (rail x) (rail y) = rail (2*x - y) := by decide

/-! 3. Two replies (axiom-return-1220 §2): S swap, D compare with input, N reverse both. -/
def S (r : Row) : Row := (r.2, r.1)
def D (r : Row) : Row := (r.1, !r.2)
def N (r : Row) : Row := (!r.1, !r.2)
theorem SD_NDS : ∀ a b : Bool, S (D (a,b)) = N (D (S (a,b))) := by decide
theorem SDSD_N : ∀ a b : Bool, S (D (S (D (a,b)))) = N (a,b) := by decide
theorem S_NS_commute : ∀ a b : Bool, S (N (S (a,b))) = N (S (S (a,b))) := by decide

/-! 4. Gamma-necessity §1, wiring 0: 97 viable, 119 edges, K sequence, 29 classes. -/
def M0 : List Nat := [76, 84, 59, 181, 110, 156, 147, 104]
def L0 : List Nat := [0, 0, 35, 161, 98, 128, 131, 0]
def pop (n : Nat) : Nat := (List.range 8).countP fun i => n.testBit i
def legal (s i : Nat) : Bool := s.testBit i && pop (s &&& L0[i]!) == 1
def nxt (s i : Nat) : Nat := s ^^^ M0[i]!
def prune (live : List Nat) : List Nat :=
  live.filter fun s => (List.range 8).any fun i => legal s i && live.contains (nxt s i)
def viable : List Nat := (List.range 100).foldl (fun l _ => prune l) (List.range 256)
def edges : List (Nat × Nat × Nat) :=
  viable.bind fun s => (List.range 8).filterMap fun i =>
    if legal s i && viable.contains (nxt s i) then some (s, i, nxt s i) else none
def succ (s i : Nat) : Option Nat :=
  if legal s i && viable.contains (nxt s i) then some (nxt s i) else none
def step (K : List (Nat × Nat)) : List (Nat × Nat) :=
  K.filter fun (x, y) => (List.range 8).any fun i =>
    match succ x i, succ y i with
    | some x', some y' => (K.contains (x', y'))
    | _, _ => false
def K0 : List (Nat × Nat) := viable.bind fun x => viable.map fun y => (x, y)
-- refinement: K_{n+1} ⊆ K_n holds because K_n is decreasing; we iterate the defining map on K0.
def Kseq : List Nat := ((List.range 7).foldl (fun (acc : List (List (Nat × Nat))) _ =>
    acc ++ [step' acc.getLast!]) [K0]).map List.length
  where step' (K : List (Nat × Nat)) : List (Nat × Nat) :=
    K0.filter fun (x, y) => (List.range 8).any fun i =>
      match succ x i, succ y i with
      | some x', some y' => K.contains (x', y')
      | _, _ => false
def Kfin : List (Nat × Nat) := (List.range 8).foldl (fun K _ => Kseq.step' K) K0
def classes : Nat := (viable.map fun x => viable.filter fun y => Kfin.contains (x, y)).eraseDups.length
#eval (viable.length, edges.length)
#eval Kseq
#eval classes
