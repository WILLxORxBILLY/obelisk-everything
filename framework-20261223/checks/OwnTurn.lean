/-! # The register's own turn, in balance, is act enough. Lean 4.15.0, core only. Agent-written, Dec 31, 2026. (CHAIN step 230)
One pair with signs has six things (step 226), in the ring x, z = x + y, y, -x, -z, -y. Seat i at a place holds the i-th of them, or nobody. A state is a number below 64, its bits the seats. Seats i and i + 3 are one meaning by odd and even: kind i.
The turn by a thing w (F18, in the whole numbers of step 218): v becomes v - (v | w) w, with (x | x) = 2 and (x | y) = -1. w turns all that are other to it at its place at one beat, and stays.
1. `turn_is_the_turn`. 2. `count_kept`. 3. `direction_kept_iff`: the sum of all things there stays just when the others of w are in balance. 4. `balance_seen`: they are in balance, and something changes, just when of the two other meanings the one is there twice and the other not at all.
5. `act`: do that turn if one thing only can do it. `act_when`: that is when one meaning is there twice, one once, and one not at all. `act_keeps`, `own_way_back`. 6. `no_sign_read`: change x and -x at a place, or do so for any one kind: the act does not see it. So it reads which meanings are there and how often, and no sign.
7. `kept_iff`, `four_numbers`: of the amounts at a place four are kept. Three are the count and the direction. 8. `the_fourth`: the fourth is + at every second thing of the ring; its own flow, and its part in the push, are nothing.
9. `only_this`: ask that the number at a place stays and what all there make together stays, by meanings only and with no names: then nothing ever happens, or just this act. `it_is_the_turn`. -/
namespace OwnTurn
def vec : Nat → Int × Int
  | 0 => (1, 0) | 1 => (1, 1) | 2 => (0, 1) | 3 => (-1, 0) | 4 => (-1, -1) | _ => (0, -1)
def form (v w : Int × Int) : Int := 2 * v.1 * w.1 - v.1 * w.2 - v.2 * w.1 + 2 * v.2 * w.2
/-- where the turn by kind w sends seat i -/
def goes (w i : Nat) : Nat := if i % 3 = w then i else if w = 0 then [0, 2, 1, 3, 5, 4].getD i 0 else if w = 1 then [5, 1, 3, 2, 4, 0].getD i 0 else [1, 0, 2, 4, 3, 5].getD i 0
theorem turn_is_the_turn : ∀ w : Fin 3, ∀ i : Fin 6, i.val % 3 ≠ w.val →
    vec (goes w i) = ((vec i).1 - form (vec i) (vec w) * (vec w).1, (vec i).2 - form (vec i) (vec w) * (vec w).2) := by decide
def on (s i : Nat) : Bool := s.testBit i
def seats : List Nat := [0, 1, 2, 3, 4, 5]
def turn (w s : Nat) : Nat := (seats.map fun i => if on s i then 2 ^ goes w i else 0).foldl (· + ·) 0
def count (s : Nat) : Nat := (seats.filter (on s)).length
def sum (s : Nat) : Int × Int := (seats.filter (on s)).foldl (fun a i => (a.1 + (vec i).1, a.2 + (vec i).2)) (0, 0)
/-- how often meaning k is there -/
def often (s k : Nat) : Nat := (if on s k then 1 else 0) + (if on s (k + 3) then 1 else 0)
/-- what the others of w weigh by the form -/
def weigh (w s : Nat) : Int := (seats.filter fun i => on s i && i % 3 != w).foldl (fun a i => a + form (vec i) (vec w)) 0
theorem count_kept : ∀ w : Fin 3, ∀ s : Fin 64, count (turn w s) = count s := by decide
theorem direction_kept_iff : ∀ w : Fin 3, ∀ s : Fin 64, sum (turn w s) = sum s ↔ weigh w s = 0 := by decide
theorem balance_seen : ∀ w : Fin 3, ∀ s : Fin 64, (weigh w s = 0 ∧ turn w s ≠ s.val) ↔
    ((often s ((w + 1) % 3) = 2 ∧ often s ((w + 2) % 3) = 0) ∨ (often s ((w + 1) % 3) = 0 ∧ often s ((w + 2) % 3) = 2)) := by decide
/-- w is there, its others are in balance, and its turn changes something -/
def can (w s : Nat) : Bool := decide (0 < often s w) && decide (weigh w s = 0) && decide (turn w s ≠ s)
def act (s : Nat) : Nat := match [0, 1, 2].filter (can · s) with
  | [w] => turn w s
  | _ => s
theorem act_when : ∀ s : Fin 64, act s ≠ s.val ↔ (often s 0, often s 1, often s 2) ∈ [(2, 1, 0), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)] := by decide
theorem act_keeps : ∀ s : Fin 64, count (act s) = count s ∧ sum (act s) = sum s := by decide
theorem own_way_back : ∀ s : Fin 64, act (act s) = s := by decide
/-- change v and -v at a place, for one kind only -/
def flip (k s : Nat) : Nat := (seats.map fun i => if on s i then 2 ^ (if i % 3 = k then (i + 3) % 6 else i) else 0).foldl (· + ·) 0
theorem no_sign_read : ∀ k : Fin 3, ∀ s : Fin 64, act (flip k s) = flip k (act s) := by decide
/-- an amount for each of the six, added up over the things at a place -/
def total (f : Nat → Int) (s : Nat) : Int := (if on s 0 then f 0 else 0) + (if on s 1 then f 1 else 0) + (if on s 2 then f 2 else 0) + (if on s 3 then f 3 else 0) + (if on s 4 then f 4 else 0) + (if on s 5 then f 5 else 0)
theorem twelve : ∀ s : Fin 64, act s = s.val ∨ (s.val, act s) ∈ [(11, 38), (13, 22), (25, 52), (41, 50), (19, 37), (22, 13), (26, 44), (50, 41), (37, 19), (38, 11), (44, 26), (52, 25)] := by decide
/-- kept by the act: just the amounts that are the same for the three pairs v, -v -/
theorem kept_iff (f : Nat → Int) : (∀ s : Fin 64, total f (act s) = total f s) ↔ (f 0 + f 3 = f 1 + f 4 ∧ f 1 + f 4 = f 2 + f 5) := by
  constructor
  · intro h
    have a := h 13
    have b := h 11
    have ea : act (13 : Fin 64) = 22 := by decide
    have eb : act (11 : Fin 64) = 38 := by decide
    rw [ea] at a; rw [eb] at b
    simp [total, on, Nat.testBit, Nat.shiftRight_eq_div_pow] at a b
    omega
  · rintro ⟨p, q⟩ s
    rcases twelve s with h | h
    · rw [h]
    · simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at h
      rcases h with h | h | h | h | h | h | h | h | h | h | h | h <;> obtain ⟨u, v⟩ := h <;> rw [v, u] <;> simp [total, on, Nat.testBit, Nat.shiftRight_eq_div_pow] <;> omega
/-- four numbers: a count N, a direction (P, Q), and the fourth, E -/
theorem four_numbers (f0 f1 f2 f3 f4 f5 : Int) : (f0 + f3 = f1 + f4 ∧ f1 + f4 = f2 + f5) ↔
    ∃ N P Q E : Int, 6 * f0 = N + P + E ∧ 6 * f1 = N + (P + Q) - E ∧ 6 * f2 = N + Q + E ∧ 6 * f3 = N - P - E ∧ 6 * f4 = N - (P + Q) + E ∧ 6 * f5 = N - Q - E := by
  constructor
  · rintro ⟨a, b⟩
    exact ⟨3 * (f0 + f3), 3 * (f0 - f3) - ((f0 - f3) + (f2 - f5) - (f1 - f4)), 3 * (f2 - f5) - ((f0 - f3) + (f2 - f5) - (f1 - f4)), (f0 - f3) + (f2 - f5) - (f1 - f4), by omega, by omega, by omega, by omega, by omega, by omega⟩
  · rintro ⟨n, p, q, e, h⟩; omega
def sign (i : Nat) : Int := if i % 2 = 0 then 1 else -1
/-- **8.** the fourth amount: + and - by turns round the ring. Its flow (the sum of sign x step) and its push (sign x step x step) are nothing, so small waves of the count and the direction do not touch it. -/
theorem the_fourth : (seats.map fun i => sign i * (vec i).1).foldl (· + ·) 0 = 0 ∧ (seats.map fun i => sign i * (vec i).2).foldl (· + ·) 0 = 0 ∧
    (seats.map fun i => sign i * (vec i).1 * (vec i).1).foldl (· + ·) 0 = 0 ∧ (seats.map fun i => sign i * (vec i).1 * (vec i).2).foldl (· + ·) 0 = 0 ∧ (seats.map fun i => sign i * (vec i).2 * (vec i).2).foldl (· + ·) 0 = 0 := by decide
/-! ## 9. The act is forced.
What is at a place, by meanings only: how often x is there, how often y, how often z, each 0, 1 or 2. Ask of a change F of it: the number stays; what all there make together stays, by odd and even; and it names none of the three. -/
abbrev Here := Nat × Nat × Nat
def ok (s : Here) : Bool := decide (s.1 ≤ 2) && decide (s.2.1 ≤ 2) && decide (s.2.2 ≤ 2)
def all : List Here := [0, 1, 2].flatMap fun a => [0, 1, 2].flatMap fun b => [0, 1, 2].map fun c => (a, b, c)
def number (s : Here) : Nat := s.1 + s.2.1 + s.2.2
/-- a times x and b times y and c times x + y, by odd and even -/
def together (s : Here) : Nat × Nat := ((s.1 + s.2.2) % 2, (s.2.1 + s.2.2) % 2)
def xy (s : Here) : Here := (s.2.1, s.1, s.2.2)
def yz (s : Here) : Here := (s.1, s.2.2, s.2.1)
/-- if one is there twice, one once, one not at all: the first and the last change places -/
def A (s : Here) : Here := if s ∈ [(2, 1, 0), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)] then (2 - s.1, 2 - s.2.1, 2 - s.2.2) else s
/-- s may become t: the number and the joint meaning stay, and t looks the same after every renaming after which s does -/
def may (s t : Here) : Bool := number t == number s && together t == together s && (xy s != s || xy t == t) && (yz s != s || yz t == t) && (xy (yz (xy s)) != s || xy (yz (xy t)) == t)
theorem choices_b : (all.all fun s => all.all fun t => !may s t || t == s || t == A s) = true := by decide
theorem choices (s : Here) (hs : s ∈ all) (t : Here) (ht : t ∈ all) (n : number t = number s) (m : together t = together s) (a : xy s = s → xy t = t) (b : yz s = s → yz t = t)
    (c : xy (yz (xy s)) = s → xy (yz (xy t)) = t) : t = s ∨ t = A s := by
  have h := List.all_eq_true.1 (List.all_eq_true.1 choices_b s hs) t ht
  have k : may s t = true := by
    unfold may
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, bne_iff_ne, ne_eq]
    refine ⟨⟨⟨⟨n, m⟩, ?_⟩, ?_⟩, ?_⟩
    · exact (Classical.em (xy s = s)).elim (fun e => Or.inr (a e)) Or.inl
    · exact (Classical.em (yz s = s)).elim (fun e => Or.inr (b e)) Or.inl
    · exact (Classical.em (xy (yz (xy s)) = s)).elim (fun e => Or.inr (c e)) Or.inl
  rw [k] at h
  simpa using h
theorem still : ∀ s ∈ all, s ∉ [((2, 1, 0) : Here), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)] → A s = s := by decide
theorem closed : ∀ s ∈ all, xy s ∈ all ∧ yz s ∈ all := by decide
/-- **Nothing ever happens, or just this act.** -/
theorem only_this (F : Here → Here) (stays : ∀ s ∈ all, F s ∈ all) (n : ∀ s ∈ all, number (F s) = number s) (m : ∀ s ∈ all, together (F s) = together s)
    (nx : ∀ s ∈ all, F (xy s) = xy (F s)) (ny : ∀ s ∈ all, F (yz s) = yz (F s)) : (∀ s ∈ all, F s = s) ∨ (∀ s ∈ all, F s = A s) := by
  have pick : ∀ s ∈ all, F s = s ∨ F s = A s := fun s h => choices s h (F s) (stays s h) (n s h) (m s h)
    (fun e => by rw [← nx s h, e]) (fun e => by rw [← ny s h, e])
    (fun e => by rw [← nx s h, ← ny _ (closed s h).1, ← nx _ (closed _ (closed s h).1).2, e])
  have p1 : F (1, 2, 0) = xy (F (2, 1, 0)) := nx (2, 1, 0) (by decide)
  have p2 : F (2, 0, 1) = yz (F (2, 1, 0)) := ny (2, 1, 0) (by decide)
  have p3 : F (1, 0, 2) = yz (F (1, 2, 0)) := ny (1, 2, 0) (by decide)
  have p4 : F (0, 2, 1) = xy (F (2, 0, 1)) := nx (2, 0, 1) (by decide)
  have p5 : F (0, 1, 2) = xy (F (1, 0, 2)) := nx (1, 0, 2) (by decide)
  rcases pick (2, 1, 0) (by decide) with h | h
  · refine Or.inl fun s hs => ?_
    rw [h] at p1 p2; rw [p1] at p3; rw [p2] at p4; rw [p3] at p5
    rcases pick s hs with q | q
    · exact q
    · by_cases k : s ∈ [((2, 1, 0) : Here), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)]
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at k
        rcases k with k | k | k | k | k | k <;> subst k <;> assumption
      · rw [q, still s hs k]
  · refine Or.inr fun s hs => ?_
    rw [h] at p1 p2; rw [p1] at p3; rw [p2] at p4; rw [p3] at p5
    rcases pick s hs with q | q
    · by_cases k : s ∈ [((2, 1, 0) : Here), (2, 0, 1), (1, 2, 0), (0, 2, 1), (1, 0, 2), (0, 1, 2)]
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at k
        rcases k with k | k | k | k | k | k <;> subst k <;> assumption
      · rw [q, still s hs k]
    · exact q
/-- it does keep all that is asked, and it is the turn of 5 -/
theorem A_is_allowed : ∀ s ∈ all, A s ∈ all ∧ number (A s) = number s ∧ together (A s) = together s ∧ A (xy s) = xy (A s) ∧ A (yz s) = yz (A s) := by decide
theorem it_is_the_turn : ∀ s : Fin 64, (often (act s) 0, often (act s) 2, often (act s) 1) = A (often s 0, often s 2, often s 1) := by decide
end OwnTurn
#print axioms OwnTurn.turn_is_the_turn
#print axioms OwnTurn.count_kept
#print axioms OwnTurn.direction_kept_iff
#print axioms OwnTurn.balance_seen
#print axioms OwnTurn.act_when
#print axioms OwnTurn.act_keeps
#print axioms OwnTurn.own_way_back
#print axioms OwnTurn.no_sign_read
#print axioms OwnTurn.kept_iff
#print axioms OwnTurn.four_numbers
#print axioms OwnTurn.the_fourth
#print axioms OwnTurn.only_this
#print axioms OwnTurn.A_is_allowed
#print axioms OwnTurn.it_is_the_turn
