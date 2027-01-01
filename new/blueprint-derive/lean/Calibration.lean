import Std

/- Fixed binary calibration of the twelve common installations.
   The bit coordinates are an algebraic chart, never physical addressing inputs. -/
namespace Calibrate

abbrev Key := BitVec 5
abbrev V := BitVec 8
abbrev Axis := Fin 5
def cases12 : List Key := [4,12,1,13,3,7,17,29,20,28,23,19]
def pick (k : Nat) (c : V) (x : Key) : V := if x.getLsbD k then c else 0
def tag := pick 4 43
def left (x : Key) := 72 ^^^ pick 0 3 x ^^^ pick 1 4 x ^^^ tag x
def right (x : Key) := 72 ^^^ pick 2 3 x ^^^ pick 3 4 x ^^^ tag x

def actor (i : Axis) (x : Key) : V :=
  match i with
  | 0 => 15 ^^^ tag x
  | 1 => left x
  | 2 => 67
  | 3 => right x
  | 4 => 76 ^^^ tag x ^^^ left x ^^^ right x

def row (x : Key) := [actor 0 x, actor 1 x, actor 2 x, actor 3 x, actor 4 x]
theorem rosters :
    cases12.map row = [
      [15,72,67,75,79],[15,72,67,79,75],[15,75,67,72,79],
      [15,75,67,79,72],[15,79,67,72,75],[15,79,67,75,72],
      [36,96,67,99,100],[36,96,67,100,99],[36,99,67,96,100],
      [36,99,67,100,96],[36,100,67,96,99],[36,100,67,99,96]] := by decide +kernel

-- All 32 differences, including zero, actually occur in the twelve cases.
theorem dense : ∀ z : Key, ∃ x ∈ cases12, ∃ y ∈ cases12, z = x ^^^ y := by decide +kernel

def affine (v : Key → V) :=
  ∀ a b c d : Key, a ^^^ b = c ^^^ d → v a ^^^ v b = v c ^^^ v d

private theorem fixed (c : V) : affine (fun _ => c) := fun _ _ _ _ _ => rfl

private theorem toggle (k : Nat) (c : V) : affine (pick k c) := by
  intro a b d e h
  have swap (p q : Bool) :
      (if p then c else (0 : V)) ^^^ (if q then c else 0) = if p ^^ q then c else 0 := by
    cases p <;> cases q <;> simp
  have bit := congrArg (fun x : Key => x.getLsbD k) h
  simp only [BitVec.getLsbD_xor] at bit
  unfold pick
  rw [swap,swap,bit]

private theorem xorV {u v} (a : affine u) (b : affine v) :
    affine (fun k => u k ^^^ v k) := by
  intro i j k l eq
  have align (x y z w : V) : (x ^^^ y) ^^^ (z ^^^ w) = (x ^^^ z) ^^^ (y ^^^ w) := by ac_rfl
  rw [align, a i j k l eq,b i j k l eq,align]

theorem coordinates (i : Axis) : affine (actor i) := by
  have c : affine tag := toggle _ _
  have l : affine left := xorV (xorV (xorV (fixed 72) (toggle _ _)) (toggle _ _)) c
  have r : affine right := xorV (xorV (xorV (fixed 72) (toggle _ _)) (toggle _ _)) c
  match i with
  | 0 => exact xorV (fixed 15) c
  | 1 => exact l
  | 2 => exact fixed 67
  | 3 => exact r
  | 4 => exact xorV (xorV (xorV (fixed 76) c) l) r

def rows : List Nat := [22,41,73,134,97,146,148,104]
def sites := rows.zipIdx.flatMap fun (r,i) =>
  ((List.range 8).filter (fun j => r.testBit j)).map (fun j => (i,j))
def form : List (Nat × Nat) → V → V → Bool
  | [],_,_ => false
  | (i,j)::t,x,y => ((x.getLsbD i && y.getLsbD j) ^^ form t x y)

def B := form sites

theorem bilinear (ls : List (Nat × Nat)) (x y z : V) :
    form ls (x ^^^ y) z = (form ls x z ^^ form ls y z) ∧
    form ls z (x ^^^ y) = (form ls z x ^^ form ls z y) := by
  have l : ∀ a b c d e : Bool, (((a ^^ b) && c) ^^ (d ^^ e)) =
      (((a && c) ^^ d) ^^ ((b && c) ^^ e)) := by decide
  have r : ∀ a b c d e : Bool, ((c && (a ^^ b)) ^^ (d ^^ e)) =
      (((c && a) ^^ d) ^^ ((c && b) ^^ e)) := by decide
  induction ls with
  | nil => exact ⟨rfl,rfl⟩
  | cons ij _ ih =>
    cases ij
    simp only [form,BitVec.getLsbD_xor,ih.1,ih.2]
    exact ⟨l _ _ _ _ _,r _ _ _ _ _⟩

set_option maxHeartbeats 8000000 in
theorem fixedPairs : ∀ x ∈ cases12, ∀ i j : Axis,
    B (actor i x) (actor j x) = decide (i ≠ j) := by decide +kernel

end Calibrate
#print axioms Calibrate.rosters
#print axioms Calibrate.dense
#print axioms Calibrate.coordinates
#print axioms Calibrate.bilinear
#print axioms Calibrate.fixedPairs
