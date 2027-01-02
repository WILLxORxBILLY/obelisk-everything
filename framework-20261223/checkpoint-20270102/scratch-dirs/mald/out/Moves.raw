/-! # Moving loops with turns: the 36-cell circuit

Agent-written, Dec 26, 2026. Lean 4.15.0 core only, by kernel evaluation (`decide +kernel`).

The one-hub model of `Joint.lean`, written out in 36 cells. Vertex `i` holds nine: a copy of each of its
three questions (ring edge `i-1`, ring edge `i`, its spoke), two cells for each ring line end, two cells
for its spoke end. A loop state `c` is four bits, one per ring edge; the even family has an even number.
A signed word `(k, x, z)` stands for `i^k X^x Z^z`. States are tracked as signed word groups, so a
statement about a state is a statement up to one overall phase. -/
namespace Moves
abbrev W := Nat × Nat × Nat
/-- parity of the number of 1s in a 36-bit number: spread the bits six apart, then add the digits -/
def par (n : Nat) : Nat := (((n * 49039857308065255390646190987503751671442222558155374593) &&& 106983915345835872201059583678649328069988668343414970163109564481) % 63) % 2
def mul (a b : W) : W := ((a.1 + b.1 + 2 * par (a.2.2 &&& b.2.1)) % 4, a.2.1 ^^^ b.2.1, a.2.2 ^^^ b.2.2)
def other (a b : W) : Bool := par (a.2.1 &&& b.2.2) != par (a.2.2 &&& b.2.1)
/-- effect of the turn `(1 + iP)/√2` on a word -/
def turn (P v : W) : W := if other P v then mul (1, 0, 0) (mul P v) else v
/-- effect of applying the word `X^f` outright -/
def flip (f : Nat) (v : W) : W := if par (f &&& v.2.2) == 1 then ((v.1 + 2) % 4, v.2.1, v.2.2) else v

def zmask : Nat := 941362695
def hubA : List W := [(0, 128, 33619972), (0, 256, 17246978052), (0, 33554432, 131204), (0, 67108864, 34359738628)]
def hubB : List W := [(0, 65536, 17179871360), (0, 131072, 34393294848), (0, 17179869184, 67840), (0, 34359738368, 67241984)]
def ringT : List (List W) := [[(1, 4128, 34), (1, 8256, 66)],
  [(1, 2113536, 17408), (1, 4227072, 33792)],
  [(1, 1082130432, 8912896), (1, 2164260864, 17301504)],
  [(1, 4294967304, 4563402752), (1, 8589934608, 8858370048)]]
def ringF : List Nat := [514, 263168, 134742016, 268435457]
def hubF : List Nat := [1048580, 536872960]
def zcell : List (Nat × Nat) := -- (cell mask, which question it copies: 0-3 ring edge, 4 p, 5 q)
  [(1, 3), (2, 0), (4, 4), (512, 0), (1024, 1), (2048, 5), (262144, 1), (524288, 2), (1048576, 4), (134217728, 2), (268435456, 3), (536870912, 5)]
def free : List Nat := [8, 16, 32, 64, 128, 256, 4096, 8192, 16384, 32768, 65536, 131072, 2097152, 4194304, 8388608, 16777216, 33554432, 67108864, 1073741824, 2147483648, 4294967296, 8589934592, 17179869184, 34359738368]
def atVertex : List Nat := [511, 261632, 133955584, 68585259008]

def ring (c i : Nat) : Bool := c.testBit (i % 4)
def spoke (c i : Nat) : Bool := ring c (i + 3) ^^ ring c i
def even : List Nat := [0, 3, 5, 6, 9, 10, 12, 15]
def question (c q : Nat) : Bool := if q < 4 then ring c q else spoke c (q - 4)
def on {α : Type} (b : Bool) (l : List α) : List α := if b then l else []
/-- the turns of a move: ring edges in the loop, then the two halves of the hub -/
def words (l : Nat) : List W :=
  ((List.range 4).flatMap fun e => on (ring l e) (ringT.getD e [])) ++ on (spoke l 0) hubA ++ on (spoke l 1) hubB
def flips (l : Nat) : Nat :=
  (((List.range 4).filter (ring l)).foldl (fun f e => f ^^^ ringF.getD e 0) 0)
    ^^^ (if spoke l 0 then hubF.getD 0 0 else 0) ^^^ (if spoke l 1 then hubF.getD 1 0 else 0)
def move (l : Nat) (v : W) : W := flip (flips l) ((words l).foldl (fun v P => turn P v) v)

/-- the same words without the copies of the questions: these build the state from sharp cells -/
def bare (P : W) : W := (P.1, P.2.1, P.2.2 ^^^ (P.2.2 &&& zmask))
def sharp (c : Nat) (m : Nat × Nat) : W := (if question c m.2 then 2 else 0, 0, m.1)
def zgens (c : Nat) : List W := zcell.map (sharp c)
def fgens (c : Nat) : List W := free.map fun m => ((words c).map bare).foldl (fun v P => turn P v) (0, 0, m)
/-- multiply by the sharp words of loop state `c` until no copy of a question is left in the word -/
def clear (c : Nat) (v : W) : W := zcell.foldl (fun v m => if v.2.2 &&& m.1 == 0 then v else mul (sharp c m) v) v

/-- **All 16 turn words are silent with each other**, so the order never matters. -/
theorem turns_silent : (let ws := hubA ++ hubB ++ ringT.flatten;
    ws.length == 16 && ws.all fun a => ws.all fun b => !other a b) = true := by decide +kernel

/-- **Turns move loops exactly.** For all 8 loop states `c` and all 8 loops `l` of the even family, the
circuit for `l` takes the signed words of `c` to the signed words of `c + l`. -/
theorem moves_exact : (even.all fun c => even.all fun l =>
    (zgens c).map (move l) == zgens (c ^^^ l) &&
    (fgens c).map (fun g => clear (c ^^^ l) (move l g)) == fgens (c ^^^ l)) = true := by decide +kernel

/-! ## The area rule for these states -/
def rk (rows : List Nat) : Nat := (rows.foldl (fun bs v =>
  let w := bs.foldl (fun v b => min v (v ^^^ b)) v; if w == 0 then bs else bs ++ [w]) []).length
def cellsOf (A : Nat) : Nat := ((List.range 4).filter A.testBit).foldl (fun m i => m ||| atVertex.getD i 0) 0
def label (keep : Nat) (v : W) : Nat := (v.2.1 &&& keep) + (v.2.2 &&& keep) * 2 ^ 36
def entropy (c A : Nat) : Nat :=
  9 * ((List.range 4).filter A.testBit).length + rk ((zgens c ++ fgens c).map (label (cellsOf (15 ^^^ A)))) - 36
def least (c A : Nat) : Nat :=
  ((List.range 4).filter fun i => ring c i && (A.testBit i != A.testBit ((i + 1) % 4))).length +
  min ((List.range 4).filter fun i => spoke c i && A.testBit i).length
      ((List.range 4).filter fun i => spoke c i && !A.testBit i).length
def cuts : List Nat := [1, 2, 4, 8, 5, 3, 9]
theorem area_rule : (even.all fun c => cuts.all fun A => entropy c A == 2 * least c A) = true := by
  decide +kernel

/-- **The areas fix the loops.** Two different loop states differ in area on some cut. So no move keeps
every area. -/
theorem areas_fix_loops : (even.all fun c => even.all fun d =>
    c == d || cuts.any fun A => least c A != least d A) = true := by decide +kernel

/-- **The turn counts are the least possible.** Start from no loops. The number of independent labels that
must change equals the number of turns used, for every move. `MovesGen.turns_needed` says that no list of
turns can do it with fewer. (`rk` is elimination; that it equals the dimension is standard, not proved here.) -/
theorem counts_are_least : (even.all fun l =>
    rk ((zgens 0 ++ fgens 0 ++ zgens l ++ fgens l).map (label (2 ^ 36 - 1))) - 36 == (words l).length) = true := by
  decide +kernel
theorem counts : even.map (fun l => (words l).length) = [0, 8, 12, 8, 8, 12, 8, 8] := by decide +kernel

/-- can both sides of the cut tell loop states `c` and `d` apart? For one vertex: only through the two ring
edges it touches. For two vertices: always. -/
def same (A c d : Nat) : Bool :=
  match A with
  | 1 => ring c 3 == ring d 3 && ring c 0 == ring d 0
  | 2 => ring c 0 == ring d 0 && ring c 1 == ring d 1
  | 4 => ring c 1 == ring d 1 && ring c 2 == ring d 2
  | 8 => ring c 2 == ring d 2 && ring c 3 == ring d 3
  | _ => c == d
theorem same_area : (cuts.all fun A => even.all fun c => even.all fun d =>
    !same A c d || least c A == least d A) = true := by decide +kernel
/-- **Turns cannot make a superposition of loops.** A state reached from sharp cells by turns has equal
weights on the loop states in it and a flat spectrum on every cut. Take any set of two or more loop states
with equal weights. On some cut the spectrum values (states in the block) / 2^area are not all equal. -/
theorem never_flat : ((List.range 256).all fun m =>
    let s := (List.range 8).filterMap fun i => if m.testBit i then even[i]? else none
    s.length < 2 || cuts.any fun A => s.any fun c => s.any fun d =>
      (s.filter (same A c)).length * 2 ^ (2 * least d A) != (s.filter (same A d)).length * 2 ^ (2 * least c A))
    = true := by decide +kernel
end Moves
#print axioms Moves.turns_silent
#print axioms Moves.moves_exact
#print axioms Moves.area_rule
#print axioms Moves.areas_fix_loops
#print axioms Moves.counts_are_least
#print axioms Moves.counts
#print axioms Moves.same_area
#print axioms Moves.never_flat
