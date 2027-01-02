import Interference
open Continuation Continuation.Eight Endogenous Interference
namespace Support

-- True at a joint means the preceding edge shares its changed participant.
-- False means the following edge shares its changed participant.
-- A target left unsupported is exactly a true-to-false change.
theorem propagates (sign : Nat → Bool) (period : Nat) (pos : 0 < period)
    (wrap : ∀ n, sign (n + period) = sign n)
    (cover : ∀ n, sign n = true → sign (n+1) = true) :
    ∀ n, sign n = sign 0 := by
  have up (i k : Nat) (h : sign i = true) : sign (i+k) = true := by
    induction k with
    | zero => exact h
    | succ k ih => exact cover _ ih
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← ih]
    cases e : sign n with
    | true => exact cover n e
    | false =>
      cases f : sign (n+1) with
      | false => rfl
      | true =>
        have h := up (n+1) (period-1) f
        rw [show n+1+(period-1) = n+period by omega, wrap, e] at h
        contradiction

def alt : List Edge := [(0,1),(1,2),(2,4),(6,2),(0,6),(6,1),
  (1,7),(2,1),(0,2),(2,6),(6,3),(1,6)]
def opposite (g : Graph) (a b c d : Nat) :=
  a == d && b != c && bit g b c
def ring : Graph → List Edge → Bool
  | g, [] => g == seed.g
  | g, (a,b)::w =>
    let h := exchange g a b
    let (c,d) := w.headD (0,1)
    Eight.proper ⟨g,a,b⟩ && bit h c d &&
      ((b == c && a != d && bit h a d) || opposite h a b c d) && ring h w
def signs (w : List Edge) := (w.zip (w.drop 1 ++ w.take 1)).map fun e =>
  e.1.2 == e.2.1
def repeatWord (w : List Edge) (n : Nat) := (List.replicate n w).flatten
def returns (w : List Edge) (n : Nat) :=
  charges (repeatWord w n) == charges []
def point (w : List Edge) : Point :=
  let e := w.getD 2 (8,8)
  ⟨update startState (w.take 2),e.1,e.2⟩
theorem rings : (ring seed.g lap && ring seed.g alt &&
    lap.take 2 == alt.take 2 && alive (point lap) &&
    reachable.contains (point alt) && !alive (point alt) &&
    signs lap == List.replicate 24 true &&
    signs alt == (List.replicate 3 [true,true,false,false]).flatten &&
    [1,2,3].map (returns lap) == [false,false,true] &&
    [1,2,3,4].map (returns alt) == [false,false,false,true]) = true := by native_decide

-- The unoriented exchange incident to the seed has two possible starts.
def back : Point := ⟨exchange seed.g 0 1,0,1⟩
theorem noBack : (((layer back 7).isEmpty) &&
    ((List.range 7).flatMap (layer back)).eraseDups.length == 38) = true := by
  native_decide

-- Undirected pruning on the frozen set of exchange occurrences.
def neighbors (v : List Point) (p : Point) := v.filter fun q =>
  (next p).contains q || (next q).contains p
def strip (v : List Point) := v.filter fun p => decide (2 ≤ (neighbors v p).length)
def residue := (List.range 10).foldl (fun v _ => strip v) reachable
theorem stripped : (residue == core && strip residue == residue &&
    residue.all (fun p => (neighbors residue p).length == 2)) = true := by native_decide

def choose (b : Bool) := if b then lap else alt
def common (b : Bool) := charges ((choose b).take 2)
def branch (b : Bool) := (point (choose b)).b
theorem ambiguous : ¬ Recovers common branch := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : branch true ≠ branch false) (h true false (by native_decide))
theorem minimum {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (common b,r b)) branch ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : branch true ≠ branch false)
      (h true false (Prod.ext (by change common true = common false; native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all
theorem localBit : Recovers (fun b => (signs (choose b)).getD 2 false) branch := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro a b
  cases a <;> cases b <;> native_decide
def walk : Graph → List Edge → List Point
  | _, [] => []
  | g, (a,b)::w => ⟨g,a,b⟩ :: walk (exchange g a b) w
def traceLap := walk seed.g lap
theorem uniqueLap : (traceLap.length == 24 &&
    traceLap.all (fun p => alive p && traceLap.count p == 1) &&
    (traceLap.zip (traceLap.drop 1 ++ [seed])).all (fun pq =>
      ((next pq.1).filter alive) == [pq.2]) &&
    (traceLap.map Point.g).eraseDups.length == 24 &&
    ((walk seed.g alt).map Point.g).eraseDups.length == 12 &&
    (layer (point alt) 8).isEmpty && !(layer (point alt) 7).isEmpty) = true := by
  native_decide
end Support
