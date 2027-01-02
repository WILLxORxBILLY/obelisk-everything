import Std
namespace Fork
-- A stable relation E that knows one bit also knows the bit of any neighbor.
-- No assumption about which rows the preparation can reach is needed.
theorem propagate {S : Type} (E : S → S → Prop) (turn : S → S)
    (hot read : S → Bool)
    (neighbor : ∀ x, read (turn x) = (read x ^^ hot x))
    (stable : ∀ x y, E x y → E (turn x) (turn y))
    (known : ∀ x y, E x y → read x = read y) (x y : S) (h : E x y) :
    hot x = hot y := by
  have z := known _ _ (stable x y h)
  rw [neighbor,neighbor,known _ _ h] at z
  cases h1 : read y <;> simp [h1] at z <;> exact z

def actor : List Nat := [66,5,90,68,36,80,45]
def step (x i : Nat) := if x &&& (2^i) = 0 then x else x ^^^ actor[i]?.getD 0
def cut : List Nat := [96,77,15,10,78,20,48]
def arms : List (Nat × Nat) := [(2,0),(1,1),(3,2),(4,0),(4,4),(16,16),(4,0)]
def movers (x : Nat) := (List.range 7).filter fun i =>
  let a := arms[i]?.getD (0,0)
  step x i != x && (x &&& a.1) == a.2
theorem orbit :
  cut.map movers = [[6],[0],[1],[3],[2],[4],[5]] ∧
  cut.map (fun x => step x ((movers x).headD 0)) = [77,15,10,78,20,48,96] := by
  decide +kernel

-- Every singleton column fails at actor 2. The first two together suffice.
def wrong : List Nat := [77,15,20]
theorem collision :
  (List.range 7).all (fun k => wrong.any (fun u =>
     ((u ^^^ 78) &&& (2^k)) == 0)) = true ∧
  wrong.all (fun u => ((u ^^^ 78) &&& 3) != 0) = true := by decide +kernel

theorem stale :
    (96 &&& 70 : Nat) = (113 &&& 70) ∧
    (step 96 0 &&& 70) ≠ (step 113 0 &&& 70) := by decide +kernel

def allRows : List Nat := [3,6,9,10,15,18,20,23,24,33,40,48,51,54,60,65,75,77,
                            78,85,92,96,99,102,108,113,120]
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
theorem forward : allRows.all (fun x =>
    (List.range 7).all (fun i => allRows.contains (step x i))) = true := by decide +kernel

-- The 6 low bits are coordinates on even rows of length seven.
theorem everyDifference : (List.range 64).all (fun v =>
    allRows.any (fun x => allRows.any (fun y => ((x ^^^ y) &&& 63) == v))) = true := by
  decide +kernel

#print axioms propagate
#print axioms orbit
#print axioms collision
#print axioms stale
#print axioms forward
#print axioms everyDifference
end Fork
