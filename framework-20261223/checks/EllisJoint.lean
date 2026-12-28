/-! # Three sides share a record. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Three sides = three charge planes. A profile = 3 digits in base 4: 0 neither, 1 x, 2 j, 3 y, as in `Three.lean`. -/
namespace Joint
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (u v : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
/-- on how many sides an item is -/
def sides (u : Nat) : Nat := (List.range 3).countP fun i => dig u i != 0
def q (u : Nat) : Bool := sides u % 2 == 1
def all : List Nat := [1, 2, 3, 4, 8, 12, 16, 21, 22, 23, 25, 26, 27, 29, 30, 31, 32, 37, 38, 39, 41, 42, 43, 45, 46, 47, 48, 53, 54, 55, 57, 58, 59, 61, 62, 63]
/-- **1. No charged item is on just two sides.** Of the 36 charged items, 9 are on one side and 27 on all three. -/
theorem never_on_two : (List.range 64).filter q = all ∧ (all.filter (sides · == 1)).length = 9 ∧ (all.filter (sides · == 3)).length = 27 := by decide +kernel
/-- all sets of four places (`Near.sets`) -/
def sets : List (List Nat) := all.flatMap fun a => (all.filter fun b => Nat.blt a b && !B a b).flatMap fun b => (all.filter fun c => Nat.blt b c && !B a c && !B b c).filterMap fun c => let d := Nat.xor a (Nat.xor b c); if Nat.blt c d then some [a, b, c, d] else none
def singles (s : List Nat) : Nat := s.countP (sides · == 1)
/-- **2. Three kinds of record.** 27 sets have a place on each side by itself: nothing is shared. 54 have one side by itself: the other two share. 54 have none: all three share. -/
theorem three_kinds : sets.length = 135 ∧ (sets.filter (singles · == 3)).length = 27 ∧ (sets.filter (singles · == 1)).length = 54 ∧ (sets.filter (singles · == 0)).length = 54 := by decide +kernel
/-- the sum of two members, for the three ways to split four into two and two -/
def ties (s : List Nat) : List Nat := [Nat.xor (s.getD 0 0) (s.getD 1 0), Nat.xor (s.getD 0 0) (s.getD 2 0), Nat.xor (s.getD 0 0) (s.getD 3 0)]
/-- **3. Two sides share when the third is read by itself.** In each of the 54 sets with one side k by itself, the three ties are all on the other two sides and on nothing else, with three different meanings on each: a full matching of the two sides. -/
theorem two_share : ((sets.filter (singles · == 1)).all fun s => (List.range 3).any fun k => s.any (fun p => sides p == 1 && dig p k != 0) &&
    (ties s).all (fun t => dig t k == 0 && sides t == 2) && [0,1,2].all fun i => i == k || (((ties s).map (dig · i)).eraseDups.length == 3)) = true := by decide +kernel
/-- **4. All three share.** In each of the 54 sets with no side by itself, the three ties are one for each two sides. -/
theorem three_share : ((sets.filter (singles · == 0)).all fun s => [0,1,2].all fun k => (ties s).countP (fun t => dig t k == 0 && sides t == 2) == 1) = true := by decide +kernel
/-! ## The sign -/
/-- a signed word on three sides: minus?, x bits, z bits; the product takes a minus when a z passes an x on the same side. x = X, j = Z. -/
abbrev W := Bool × Nat × Nat
def par (n : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (n.testBit i)) false
def mul (a b : W) : W := (xor (xor a.1 b.1) (par (Nat.land a.2.2 b.2.1)), Nat.xor a.2.1 b.2.1, Nat.xor a.2.2 b.2.2)
/-- the place d = xxx, and the three edges round the triangle opposite: jjx, jxj, xjj -/
def d : W := (false, 7, 0)
def e12 : W := (false, 4, 3)
def e13 : W := (false, 2, 5)
def e23 : W := (false, 1, 6)
/-- **5. The law of the cell has a sign.** The four words are silent to each other and each squares to one. The loop of the three edges is minus the place opposite. -/
theorem loop_is_minus_the_place : ([d, e12, e13, e23].all fun a => mul a a == (false, 0, 0) && [d, e12, e13, e23].all fun b => mul a b == mul b a) = true ∧ mul (mul e12 e13) e23 = (true, 7, 0) := by decide +kernel
/-- a fixed table: a sign for x and for j on each side -/
def v (t n : Nat) : Int := if t.testBit n then -1 else 1
/-- jjx + jxj + xjj - xxx -/
def number (t : Nat) : Int := v t 3 * v t 4 * v t 2 + v t 3 * v t 1 * v t 5 + v t 0 * v t 4 * v t 5 - v t 0 * v t 1 * v t 2
/-- **6. No fixed table can have that sign.** In every fixed table the loop is plus the place. So jjx + jxj + xjj - xxx is at most 2, and for the record it is 1 + 1 + 1 + 1 = 4. -/
theorem tables_give_two : ((List.range 64).all fun t => decide (number t ≤ 2) && (v t 3 * v t 4 * v t 2) * (v t 3 * v t 1 * v t 5) * (v t 0 * v t 4 * v t 5) == v t 0 * v t 1 * v t 2) = true ∧ number 0 = 2 := by decide +kernel
/-! ## The sign, in every set. x = X, j = Z, y = i X Z, so each squares to one. -/
/-- the power of i in the product on one side: x j = -i y, j y = -i x, y x = -i j, and i the other way round -/
def pw (a b : Nat) : Nat := if a == 0 || b == 0 || a == b then 0 else if (a, b) == (1, 2) || (a, b) == (2, 3) || (a, b) == (3, 1) then 3 else 1
def turns (u v : Nat) : Nat := (List.range 3).foldl (fun s i => s + pw (dig u i) (dig v i)) 0
/-- the power of i in the product of the four places -/
def total (s : List Nat) : Nat := match s with
  | [a, b, c, d] => (turns a b + turns (Nat.xor a b) c + turns (Nat.xor (Nat.xor a b) c) d) % 4
  | _ => 9
/-- **7. The sign is forced where all three share.** There the product of the four places is minus one in all 54 sets. When nothing is shared it is plus one in all 27. When two share it goes either way, 27 and 27, by which meaning is matched with which. -/
theorem the_sign : (sets.all fun s => (singles s != 0 || total s == 2) && (singles s != 3 || total s == 0)) = true ∧
    (sets.filter fun s => singles s == 1 && total s == 2).length = 27 ∧ (sets.filter fun s => singles s == 1 && total s == 0).length = 27 := by decide +kernel
/-- how often side i sees the meaning m in a set -/
def seen (s : List Nat) (i m : Nat) : Nat := s.countP (dig · i == m)
/-- **8. Three sides cannot carry it in a table, two sides can.** When all three share, each side sees two meanings, each of them twice. So in every fixed table the product is plus one, against 7. When two share, each of the two sees x, j and y once each, so a table can have the minus. -/
theorem who_can_carry_it : (sets.all fun s => (List.range 3).all fun i =>
    let t := [seen s i 1, seen s i 2, seen s i 3]
    if singles s == 0 then t.all (fun n => n == 0 || n == 2) && t.foldl (· + ·) 0 == 4
    else singles s == 3 || s.any (fun p => sides p == 1 && dig p i != 0) || t == [1, 1, 1]) = true := by decide +kernel
end Joint
#print axioms Joint.the_sign
#print axioms Joint.who_can_carry_it
#print axioms Joint.never_on_two
#print axioms Joint.three_kinds
#print axioms Joint.two_share
#print axioms Joint.three_share
#print axioms Joint.loop_is_minus_the_place
#print axioms Joint.tables_give_two
