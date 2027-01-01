import Undo

/-! Signed residuals. The source list 'orders' is in lexicographic order, so
    filtering by prefix keeps a canonical residual suffix order. -/
namespace Undo
open Nine Paired
set_option autoImplicit false
set_option maxHeartbeats 22000000
set_option maxRecDepth 8192

def rights (w : List Nat) :=
  (orders.filter (fun x => ((issued x).take w.length).reverse == w)).map
    fun x => ((issued x).drop w.length, predicted x)

def record (w : List Nat) := (grades w, rights w)
def different (n : Nat) := ((layer orders n).map record).eraseDups
def minStates := (List.range 10).flatMap different

theorem residual_width :
    (List.range 10).map (fun k => (different k).length) = [1,2,6,10,18,18,14,10,4,2] ∧
    minStates.length = 85 := by decide

theorem controls_at_grade :
    let rs := minStates.map Prod.fst
    rs.count 128 = 15 ∧ (rs.eraseDups.map fun x => rs.count x).foldl max 0 = 15 := by decide

def indexPeak (L : List (List Nat)) (k : Nat) :=
  let v := (layer L k).map record
  (v.eraseDups.map fun x => v.count x).foldl max 0

theorem widest_inverse :
    ((List.range 10).map (indexPeak orders)).foldl max 0 = 28 ∧
    ((List.range 10).map (indexPeak routes16)).foldl max 0 = 8 := by decide

def plus := orders.filter (fun w => !predicted w)
def plusState := ((128 : Grade), [(([] : List Nat), false)])
def plusWords := plus.map fun w => (issued w).reverse

theorem plus_width : plusWords.length = 28 ∧ plusWords.Nodup ∧
    plusWords.all (fun w => record w == plusState) = true := by decide

theorem extra_index {S : Type*} [Fintype S] {O : Type*}
    (view : List Nat → O) (rest : List Nat → S)
    (decoder : O × S → Option (Nat × O × S))
    (hx : Exact (fun w => w ∈ allNodes) (fun w => (view w, rest w)) decoder)
    (o : O) (fixed : ∀ w ∈ plusWords, view w = o) : 28 ≤ Fintype.card S := by
  have live : ∀ w ∈ plusWords, w ∈ allNodes := by decide
  have b := with_observation _ rest view decoder hx plusWords plus_width.2.1 live o fixed
  exact plus_width.1 ▸ b

def code (k : Nat) (x : Nat) :=
  ((issued (routes16[x]?.getD [])).take k).reverse

def same (r : Nat → Bool) (s : Nat → Bool) :=
  (List.range 16).all fun i => (r i == s i)

theorem mask_six :
    (List.range 16).all (fun x =>
      same (fun y => code 6 x == code 6 y)
           (fun y => x % 4 == y % 4 && x / 8 == y / 8) &&
      same (fun y => record (code 6 x) == record (code 6 y))
           (fun y => par (BitVec.ofNat 8 (x%4)) == par (BitVec.ofNat 8 (y%4)) &&
                       x / 8 == y / 8)) = true := by decide

def predict (x : Nat) := predicted (routes16[x]?.getD [])
theorem seventh :
    (List.range 16).all (fun x =>
      same (fun y => code 7 x == code 7 y) (fun y => x == y) &&
      same (fun y => record (code 7 x) == record (code 7 y))
           (fun y => predict x == predict y && x / 4 == y / 4)) = true := by decide

theorem unique_missing_bit :
    (List.range 16).all (fun x =>
      same (fun y => code 6 x == code 6 y && predict x == predict y)
           (fun y => x == y) &&
      same (fun y => code 6 x == code 6 y && predict x != predict y)
           (fun y => x ^^^ 4 == y)) = true := by decide

def mSix (f : Nat → Nat) (x : Nat) :=
  let cell := (List.range 16).filter (fun y => f x == f y)
  let count (a : Bool) := ((cell.filter fun i => predict i == a).map
    fun k => frequencies[k]?.getD 0).sum
  (count false, count true)

def cellNumber (x : Nat) := x % 4 + 4 * (x/8)
def forward (x : Nat) := (par (BitVec.ofNat 8 (x%4))).toNat + 2 * (x/8)

theorem actual_six :
    (List.range 16).all (fun x => mSix forward x ==
      if par (BitVec.ofNat 8 (x%4)) == decide (8 ≤ x) then (70,70) else (58,58)) = true ∧
    ([0,1,2,3,8,9,10,11] : List Nat).map (mSix cellNumber) =
      [(38,34),(30,26),(28,32),(32,36),(30,26),(38,34),(32,36),(28,32)] := by decide

end Undo

#print axioms Undo.residual_width
#print axioms Undo.controls_at_grade
#print axioms Undo.widest_inverse
#print axioms Undo.plus_width
#print axioms Undo.extra_index
#print axioms Undo.mask_six
#print axioms Undo.seventh
#print axioms Undo.unique_missing_bit
#print axioms Undo.actual_six
