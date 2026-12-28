import Obelisk.Recovery
import Std

namespace Continuation
variable {X Y Z : Type}
def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

theorem exact (r : X → Y) (t : X → Z) (h : ∀ p q, r p = r q → t p = t q) :
    Recovers r t := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact h

-- Before bits u (actor to outsider) and v (target to outsider).
theorem triangle (u v : Bool) :
    (u && !v) = (u && (u != v)) ∧ (u != (u != v)) = v := by
  cases u <;> cases v <;> decide

-- Integer flow conservation has the same support consequence as real flow.
theorem noSink (incoming outgoing : Nat) (pos : 0 < incoming)
    (balance : incoming = outgoing) : 0 < outgoing := by omega

abbrev Graph := List Nat
def start : Graph := [52,16,65,48,43,25,4]
def finish : Graph := [114,53,66,64,3,67,45]
def V := List.range 7
def bit (g : Graph) (a b : Nat) := (g.getD a 0).testBit b
def proper (g : Graph) := V.all fun i =>
  !(bit g i i) && V.all fun j => bit g i j == bit g j i
def act (g : Graph) (a b : Nat) :=
  let d := (g.getD a 0) ^^^ (1 <<< b)
  V.map fun i => (g.getD i 0) ^^^ (if i == b then d else 0) ^^^
        (if d.testBit i then 1 <<< b else 0)
def exits (g : Graph) (a b : Nat) :=
  V.filter fun i => i != b && bit g a i && !bit g b i
def deg (g : Graph) (i : Nat) := (V.filter (bit g i)).length
def signature (g : Graph) := (V.map (deg g)).mergeSort
def word := [4,0,3,2,1,5,6,3]
-- Return all records. False flags a depth overflow or an illegal step.
abbrev Row := List Nat × Graph × Bool × Bool
def tree : Nat → Graph → Nat → Nat → List Nat → List Row
  | 0, g, _, _, w => [(w,g,false,false)]
  | n+1, g, a, b, w =>
    let h := act g a b
    let js := exits g a b
    (w,h,js.isEmpty,proper g && bit g a b && proper h && act h a b == g) ::
      js.flatMap (fun j => tree n h b j (w ++ [j]))
def allRuns := V.flatMap fun a =>
  (V.filter (bit start a)).flatMap fun b => tree 12 start a b [a,b]
def matchesEnd := allRuns.filter fun r => signature r.2.1 == signature finish
def audit := allRuns.length == 204 && allRuns.all (fun r => r.2.2.2) &&
  (allRuns.filter fun r => r.2.2.1).length == 64 &&
  matchesEnd == [(word,finish,true,true)] &&
  signature start != signature finish
theorem exhaustive : audit = true := by native_decide

-- Two rounds of comparing neighbors' signatures distinguish every final position.
def profile (g : Graph) (i : Nat) :=
  (deg g i, ((V.filter (bit g i)).map (deg g)).mergeSort)
def marks (g : Graph) (i : Nat) :=
  (profile g i, V.map fun j => ((V.filter (bit g i)).map (profile g)).count (profile finish j))
theorem distinct : (V.map (marks finish)).eraseDups.length = 7 := by native_decide

namespace Eight
structure Point where
  g : List Nat
  a : Nat
  b : Nat
deriving BEq, Repr

def seed : Point := ⟨[102,121,193,130,34,211,167,108],0,1⟩
def vertices := List.range 8
def linked (s : Point) (i j : Nat) := (s.g.getD i 0).testBit j
def proper (s : Point) := linked s s.a s.b && vertices.all fun i =>
  !(linked s i i) && vertices.all fun j => linked s i j == linked s j i
def next (s : Point) : List Point :=
  let d := (s.g.getD s.a 0) ^^^ (1 <<< s.b)
  let g := vertices.map fun i =>
    (s.g.getD i 0) ^^^ (if i == s.b then d else 0) ^^^
      (if d.testBit i then 1 <<< s.b else 0)
  (vertices.filter fun i => d.testBit i && !linked s s.b i).map fun i => ⟨g,s.b,i⟩


def forward : Nat → List Point
  | 0 => [seed]
  | n+1 => (forward n).flatMap next
def reachable := ((List.range 35).flatMap forward).eraseDups
def image := reachable.flatMap next
def reachTest :=
  reachable.length == 160 && image.length == 160 &&
  reachable.all (fun p => proper p && image.count p == 1) &&
  (reachable.filter (fun p => (next p).isEmpty)).length == 40
theorem census : reachTest = true := by native_decide

def prune (u : List Point) :=
  u.filter fun p => (next p).any fun q => u.contains q
def core := (List.range 10).foldl (fun u _ => prune u) reachable
theorem cycleSize :
    (core.length == 24 && prune core == core &&
      core.all (fun p => ((next p).filter fun q => core.contains q).length == 1)) = true := by
  native_decide
end Eight

-- If two admissible pointed states have the same predecessor, the predecessor
-- alone cannot identify which of the two occurred.
theorem noSplit (pred : X → X) :
    Recovers pred id ↔ Function.Injective pred := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ e, fun h _ _ e => h e⟩
end Continuation
