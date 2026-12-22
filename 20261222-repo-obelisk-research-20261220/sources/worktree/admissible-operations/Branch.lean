import Obelisk.Recovery
import Std

namespace Branch
variable {X Y Z : Type}
def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

-- Histories include their endpoints and every performed step.
theorem lower (r : X → Y) (plane : X → Z)
    (collision : ∃ p q, r p = r q ∧ plane p ≠ plane q) :
    ¬ Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨p,q,h,e⟩ := collision
  exact fun f => e (f p q h)

theorem upper (r : X → Y) (plane : X → Z) (decode : Y → Z)
    (ok : ∀ p, decode (r p) = plane p) : Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  rw [← ok p, ← ok q, h]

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

-- Count the current contact. Fuel zero returns an overflow sentinel.
def life : Nat → Point → Nat
  | 0, _ => 100
  | n+1, s => 1 + ((next s).map (life n)).foldl max 0

def rename (x : Nat) := [0,2,5,3,1,4,7,6].getD x 99
def verify : List Nat → Point → List Point → Bool
  | [], s, seen => s == seed && seen.length == 24
  | k::ks, s, seen =>
    let v := ((List.range (k/6)).foldl (fun x _ => rename x)
      ([2,3,6,4,0,2].getD (k%6) 99))
    let opts := next s
    let others := (opts.filter fun t => t.b != v).map (life 11)
    proper s && !seen.contains s &&
      others == ([[],[8],[4],[],[10],[1]] : List (List Nat)).getD (k%6) [] &&
      match opts.filter (fun t => t.b == v) with
      | [t] => verify ks t (s::seen)
      | _ => false

theorem uniqueInfiniteCertificate : verify (List.range 24) seed [] = true := by native_decide

-- Two targets of one actor: the mutual comparison after both turns.
theorem diamond (r : Bool) : ((r != true) != true) = r := by cases r <;> decide

-- Two competing actors positive to one another and to the same target.
theorem disable (prior cross : Bool) (h : prior = true) (k : cross = true) :
    (prior != cross) = false := by simp [h,k]

-- Any attempt to classify a live and a doomed contact by a common observation.
theorem minimum (read : Bool → Y) :
    Recovers read id ↔ read true ≠ read false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.noConfusion (h true false e)
  · intro h p q e
    cases p <;> cases q <;> simp_all
-- After 6 acts on 4 the next choices are 4 on 0 and 4 on 7.
def forkGraph : Point := ⟨[114,21,154,68,199,193,185,116],4,0⟩
def swap (i : Nat) := [7,2,1,3,4,5,6,0].getD i 99
def sameRows := [6,4,0,7].all fun i =>
  vertices.all fun j => linked forkGraph i j == linked forkGraph (swap i) (swap j)
def prefixRun (s : Point) : List Nat → Point
  | [] => s
  | v::vs => prefixRun ((next s).find? (fun t => t.b == v) |>.getD seed) vs
theorem tightFork : (sameRows &&
    (prefixRun seed [2,3,6,4,0] == forkGraph) &&
    (linked forkGraph 1 3 != linked forkGraph 2 3) &&
    (life 11 { forkGraph with b := 7 } == 10)) = true := by native_decide

def outsideBit (live : Bool) := linked forkGraph (if live then 1 else 2) 3
theorem forkRepair : Recovers outsideBit id := by
  rw [minimum]
  native_decide
end Branch

