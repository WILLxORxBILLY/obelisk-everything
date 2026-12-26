/-! # Pairs across a cut: the ledger pair, the 2022 experiment's words, teleportation, monogamy

Agent-written, Dec 26, 2026. Lean 4.15.0 core only, all by kernel evaluation (`decide +kernel`). -/
namespace Cuts
abbrev W := Nat × Nat
def par (n : Nat) : Bool := (List.range 10).foldl (fun b i => b ^^ n.testBit i) false
def B (a b : W) : Bool := par (a.1 &&& b.2) ^^ par (a.2 &&& b.1)
def mul (a b : W) : W := (a.1 ^^^ b.1, a.2 ^^^ b.2)
def span : List W → List W
  | [] => [(0, 0)]
  | g :: gs => let s := span gs; s ++ s.map (mul g)
def turn (a x : W) : W := if B x a then mul x a else x
def size (m n : Nat) : Nat := ((List.range n).filter m.testBit).length
def log2 (n : Nat) : Nat := n.log2
/-- entropy in bits of region `A` for the pure word-state with independent generators `g` on `n` cells:
`|A| − log₂ (number of its words that live on A)` (Fattal et al. 2004) -/
def S (g : List W) (n A : Nat) : Nat :=
  size A n - ((span g).filter fun w => ((w.1 ||| w.2) &&& ((2 ^ n - 1) ^^^ A)) == 0).length.log2

/-! ## The second pair of step 59 is a second cell, and the trace is the actor that joins them
`Grown.lean` has items u, v, t (the trace of u with v) and W (the reader of t), with
B(u,v) = B(u,t) = B(v,t) = B(t,W) = 1 and all else 0. Put u = X₁, v = Z₁, W = Z₂, t = Y₁X₂. -/
def u : W := (1, 0)
def v : W := (0, 1)
def w : W := (0, 2)
def t : W := (3, 1)

theorem ledger_gram : B u v = true ∧ B u t = true ∧ B v t = true ∧ B t w = true ∧
    B u w = false ∧ B v w = false := by decide +kernel

/-- `t` minus its profile twin `u + v` is a word on the second cell alone, silent to the first pair, and
other to the reader. So the second pair is (t − (u+v), W): the ledger cell. -/
theorem second_pair_is_the_ledger : mul t (mul u v) = (2, 0) ∧ B (mul t (mul u v)) u = false ∧
    B (mul t (mul u v)) v = false ∧ B (mul t (mul u v)) w = true := by decide +kernel

/-- Start with the first cell sharp in `u` and the ledger sharp in `W`: no pair across the cut. Turns by
`u`, `v` or `W` never make one. One turn by the trace makes exactly one. -/
theorem trace_makes_one_pair : S [u, w] 2 1 = 0 ∧
    ([u, v, w].all fun a => [u, v, w].all fun b => [u, v, w].all fun c =>
      S ([u, w].map fun x => turn a (turn b (turn c x))) 2 1 == 0) = true ∧
    S ([u, w].map (turn t)) 2 1 = 1 := by decide +kernel

/-! ## The seven-Majorana Hamiltonian of the 2022 "wormhole" experiment
Words as printed in Kobrin, Schuster, Yao, arXiv:2302.07897, eq. (1). Two Majorana words S, T are other
exactly when |S||T| − |S ∩ T| is odd. -/
def m (l : List Nat) : Nat := l.foldl (fun a i => a ||| (1 <<< i)) 0
def BM (s t : Nat) : Bool := (size s 8 * size t 8 + size (s &&& t) 8) % 2 == 1
def model1 : List Nat := [m [1,2,4,5], m [1,3,4,7], m [1,3,5,6], m [2,3,4,6], m [2,3,5,7]]
theorem model1_all_silent : (model1.all fun a => model1.all fun b => !BM a b) = true := by decide +kernel

/-! ## Teleportation: four outcomes, four different corrections -/
def words1 : List W := [(0, 0), (1, 0), (0, 1), (1, 1)]
/-- the sign flips an outcome word `o` causes on the three questions X, Z, Y -/
def flips (o : W) : List Bool := [B (1, 0) o, B (0, 1) o, B (1, 1) o]
theorem two_bits_needed : ((words1.map flips).eraseDups).length = 4 := by decide +kernel

/-! ## A record of words that no Ryu–Takayanagi geometry can have
Four cells, words XXXX, ZZII, IZZI, IIZZ. RT entropies obey S_A+S_B+S_C+S_ABC ≤ S_AB+S_BC+S_AC
(Hayden, Headrick, Maloney 2011). This record breaks it. -/
def ghz4 : List W := [(15, 0), (0, 3), (0, 6), (0, 12)]
theorem ghz4_silent : (ghz4.all fun a => ghz4.all fun b => !B a b) = true := by decide +kernel
theorem ghz4_breaks_monogamy :
    S ghz4 4 1 + S ghz4 4 2 + S ghz4 4 4 + S ghz4 4 7 = 4 ∧
    S ghz4 4 3 + S ghz4 4 6 + S ghz4 4 5 = 3 := by decide +kernel
end Cuts
#print axioms Cuts.ledger_gram
#print axioms Cuts.second_pair_is_the_ledger
#print axioms Cuts.trace_makes_one_pair
#print axioms Cuts.model1_all_silent
#print axioms Cuts.two_bits_needed
#print axioms Cuts.ghz4_breaks_monogamy
