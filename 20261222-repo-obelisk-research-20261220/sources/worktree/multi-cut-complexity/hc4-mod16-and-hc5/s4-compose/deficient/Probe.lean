import Obelisk
open Obelisk
namespace Deficient
set_option maxHeartbeats 12000000
set_option maxRecDepth 16000
#print axioms Obelisk.recovery_iff_constant_on_fibres

def odd (t : Nat) : Bool :=
  let t := t ^^^ (t >>> 16)
  let t := t ^^^ (t >>> 8)
  let t := t ^^^ (t >>> 4)
  let t := t ^^^ (t >>> 2)
  (t ^^^ (t >>> 1)) % 2 == 1

def mix (x : List Nat) (a : Nat) : Nat :=
  match x with
  | [] => 0
  | r::xs => (if a % 2 == 1 then r else 0) ^^^ mix xs (a >>> 1)

def probe (d a b c e f g u tau : Nat) : Bool :=
  let one : Nat := if d == 4 then 65535 else 4294967295
  let X := [2863311530,3435973836,4042322160,4278255360,4294901760,0].map
    (fun n : Nat => n &&& one)
  let A := mix X a
  let B := mix X b
  let y := A &&& B
  let C := mix (X ++ [y]) c
  let E := mix (X ++ [y]) e
  let z := C &&& E
  let F := mix (X ++ [y,z]) f
  let G := mix (X ++ [y,z]) g
  let V := [one,A,B,C,E,F,G]
  let T := if tau == 1 then y else z
  let Y := F &&& G
  let w := mix X u
  let test := fun m => odd (w &&& m)
  (u > 0 && u < 2^d) && V.all (fun r => !(test r)) &&
  (if d == 4 then test Y else
    d == 5 && (tau == 1 || tau == 2) && test (T &&& Y) &&
    V.all (fun v => (T::Y::V).all (fun s => !(test (v &&& s)))))

theorem silentSum {α : Type} (f : α → Bool) (g : List α)
    (h : ∀ v ∈ g, f v = false) :
    (g.map f).foldr Bool.xor true = true := by
  induction g with
  | nil => rfl
  | cons a g ih =>
    simp only [List.map_cons, List.foldr_cons, h a (by simp)]
    rw [ih (fun v hv => h v (by simp [hv]))]
    rfl
#print axioms silentSum

theorem zeroCell (li lj si sj b : Bool) :
    ((b ^^ (li && sj) ^^ (lj && si)) ^^
      ((li ^^ si) && sj) ^^ ((lj ^^ sj) && si)) = b := by
  revert li lj si sj b
  decide
#print axioms zeroCell
theorem oneCell (li lj mi mj b c : Bool) :
    ((li && lj) ^^ c ^^ (li && mj) ^^ (lj && mi) ^^ b ^^
     ((li ^^ mi) && (lj ^^ mj))) = (b ^^ c ^^ (mi && mj)) := by
  revert li lj mi mj b c
  decide
#print axioms oneCell

def words : List Nat := [43690,52428,61680,65280,65535,41120,52224]
def m : Nat := 4369
theorem fourCells :
    words.all (fun z => !(odd (z &&& m))) = true ∧
    (m &&& 59520) = 0 ∧ (m &&& 1056) = 0 ∧ (m &&& 26752) = 0 ∧
    odd (m &&& 31696) = true := by decide
#print axioms fourCells
theorem face :
    [false,false,true,true].foldr Bool.xor false = false ∧
    [false,true,false,true].foldr Bool.xor false = false ∧
    ([(false,false),(false,true),(true,false),(true,true)].map
     (fun z => BinarySign.crossing z.1 z.2)).foldr Bool.xor false = true := by
  simp only [BinarySign.crossing_eq_and]
  decide
#print axioms face

def rec0 (_ : Bool) := (59520,1056,26752)
theorem lostBit : ¬ ∃ d : {r // ∃ x, rec0 x = r} → Bool,
    ∀ x, d ⟨rec0 x,x,rfl⟩ = x := by
  intro hd
  exact Bool.false_ne_true ((recovery_iff_constant_on_fibres rec0 id).mp hd false true rfl)
#print axioms lostBit
theorem oneBit (x : Bool) : (rec0 x,x).2 = x := rfl
#print axioms oneBit
def edge (i : Nat) (j : Nat) : Prop := i = j
theorem allFuture (s t : Nat → Prop) :
    ObeliskSearch.SameFuture edge s t ↔ (∀ i, s i ↔ t i) := by
  have irr : ObeliskSearch.Irredundant edge := by
    intro i j ne
    exact ⟨j, rfl, ne⟩
  rw [ObeliskSearch.memory_iff irr]
  simp [ObeliskSearch.Hit, edge]
#print axioms allFuture
namespace Projection
-- Each original coordinate belongs to one black and one white witness.
def black : List Nat := [16843009,33687560,67633696,134480960,270540802,537935876,1077940240,2155905152]
def white : List Nat := [16908802,33620996,67371280,134744192,269488129,539000840,1082138656,2151694400]
def partition (R : List Nat) : Bool :=
  (R.foldl (fun x y => x ||| y) 0 == 4294967295) && (R.sum == 4294967295)
theorem colors : partition black && partition white := by decide
#print axioms colors
def readMask (P : List (Nat × Nat)) (full w : Nat) :=
  P.foldl (fun x p => if w.testBit p.1 then x &&& p.2 else x) full
def whites (full : Nat) : List (Nat × Nat) → Nat → Nat
  | [], _ => full
  | (w,u)::xs, missing =>
    (if w &&& missing == 0 then full ^^^ u else u) &&& whites full xs missing
def cumul (B W : List (Nat × Nat)) (full r missing : Nat) : Nat :=
  match B with
  | [] => r &&& whites full W missing
  | (w,u)::xs => cumul xs W full (r &&& u) missing ^^^ cumul xs W full r (missing ||| w)
def table (P : List (Nat × Nat)) (full : Nat) :=
  let rest := 4294967295 ^^^ P.foldl (fun x p => x ||| (1 <<< p.1)) 0
  let row := fun (w : Nat) => (w &&& rest, readMask P full w)
  cumul (black.map row) (white.map row) full full 0


def projected := table [(0,12297829382473034410),(1,14757395258967641292),
    (8,17361641481138401520),(9,18374966859414961920),
    (24,18446462603027742720),(28,18446744069414584320)] 18446744073709551615
set_option maxHeartbeats 30000000 in
theorem realProjection : projected = 8921652098285764592 := by decide +kernel
#print axioms realProjection
def slab (u j : Nat) := (u >>> (16*j)) &&& 65535
theorem actualCells :
    (slab projected 0 ^^^ slab projected 1 ^^^ slab projected 2 ^^^ slab projected 3) = 59520 ∧
    (slab projected 1 ^^^ slab projected 3) = 1056 ∧
    (slab projected 2 ^^^ slab projected 3) = 26752 ∧
    slab projected 3 = 31696 := by
  rw [realProjection]
  decide
#print axioms actualCells
def s := (43690 : Nat) ^^^ 52428 ^^^ 61680 ^^^ 65280
theorem fitsMass :
    ((43690 : Nat) &&& 61680) = 41120 ∧
    ((52428 : Nat) &&& 65280) = 52224 ∧
    (((s ^^^ 41120) &&& (s ^^^ 52224)) ^^^ s) = 59520 := by decide
#print axioms fitsMass
end Projection

-- The four relations on zero cells are self-dual in reverse order.
def labels : List Nat := [4369,4626,4420,4680]
theorem duality : labels.map (fun l =>
    labels.reverse.map (fun t => odd (t &&& l))) =
    [[true,false,false,false],[false,true,false,false],
     [false,false,true,false],[false,false,false,true]] ∧
    labels.all (fun t => (t &&& 59520 == 0) &&
      words.all (fun w => !(odd (t &&& w)))) = true := by decide
#print axioms duality

def sign (b : Bool) : Int := if b then -1 else 1
theorem characterSum (base a b c d : Bool) :
    (sign base * (1 + sign a) * (1 + sign b) * (1 + sign c) *
      (1 + sign d)) % 16 = 0 := by
  revert base a b c d
  decide
#print axioms characterSum

abbrev Record := Fin 1512 → Bool
def accepts (s f : Record) : Prop := ∀ i, (s i ^^ f i) = false
theorem distinguish (s t : Record) :
    (∀ f, accepts s f ↔ accepts t f) ↔ s = t := by
  constructor
  · intro h
    have ss : accepts s s := by
      intro i
      cases s i <;> decide
    have ts := (h s).mp ss
    funext i
    have hi := ts i
    cases hs : s i <;> cases ht : t i <;> simp_all only [Bool.true_eq_false,
      Bool.xor_true, Bool.xor_false, Bool.not_false, Bool.not_true]
  · intro h
    rw [h]
    exact fun _ => Iff.rfl
#print axioms distinguish
theorem necessary {R : Type} (encode : Record → R) (run : R → Record → Prop)
    (ok : ∀ s f, run (encode s) f ↔ accepts s f) : Function.Injective encode := by
  intro s t eq
  apply (distinguish s t).mp
  intro f
  rw [← ok, ← ok, eq]
#print axioms necessary
theorem attaining (s f : Record) : accepts (id s) f ↔ accepts s f := Iff.rfl
#print axioms attaining

-- Mixed Walsh difference on a single input point factors over its four bits.
theorem fourthDigit (a b c d : Bool) :
    -((sign a - 1) * (sign b - 1) * (sign c - 1) * (sign d - 1)) =
    (if a && b && c && d then (-16 : Int) else 0) := by
  revert a b c d
  decide
#print axioms fourthDigit
theorem digitRecovers (n : Int) : (-16 * n) % 32 = 16 * (n % 2) := by
  omega
#print axioms digitRecovers
-- With three directions fixed, the fourth differential is linear in the last.
theorem freeColumn (b : Bool → Bool → Bool)
    (linear : ∀ x y, b x y = ((if x then b true false else false) ^^
                              (if y then b false true else false))) :
    (b true true ^^ b false true) = b true false := by
  rw [linear true true]
  cases b true false <;> cases b false true <;> rfl
#print axioms freeColumn

theorem changesExactlyOne {I : Type} [DecidableEq I] (i j k : I)
    (shift : I → Bool) :
    ((shift k ^^ (decide (k = i) ^^ decide (k = j))) ^^ decide (k = j)) =
    (shift k ^^ decide (k = i)) := by
  cases shift k <;> cases decide (k = i) <;> cases decide (k = j) <;> rfl
#print axioms changesExactlyOne

theorem case0 : (
    probe 5 1 2 4 64 8 16 1 2 &&
    probe 5 1 2 4 64 72 16 1 2 &&
    probe 5 1 2 4 64 136 16 1 2 &&
    probe 5 1 2 4 64 200 16 1 2 &&
    probe 5 1 2 4 64 72 144 1 2) = true := by decide
#print axioms case0
theorem case5 : (
    probe 4 1 2 4 64 8 128 1 0 &&
    probe 4 1 2 4 64 8 129 1 0 &&
    probe 4 1 2 4 64 8 131 1 0 &&
    probe 4 1 2 4 64 8 132 1 0 &&
    probe 4 1 2 4 64 8 133 1 0) = true := by decide
#print axioms case5
theorem case10 : (
    probe 4 1 2 4 64 8 135 1 0 &&
    probe 4 1 2 4 64 8 192 1 0 &&
    probe 4 1 2 4 64 8 193 1 0 &&
    probe 4 1 2 4 64 8 195 1 0 &&
    probe 4 1 2 4 64 8 196 1 0) = true := by decide
#print axioms case10
theorem case15 : (
    probe 4 1 2 4 64 8 197 1 0 &&
    probe 4 1 2 4 64 8 199 1 0 &&
    probe 4 1 2 4 64 72 128 1 0 &&
    probe 4 1 2 4 64 72 129 1 0 &&
    probe 4 1 2 4 64 72 131 1 0) = true := by decide
#print axioms case15
theorem case20 : (
    probe 4 1 2 4 64 72 132 1 0 &&
    probe 4 1 2 4 64 72 133 1 0 &&
    probe 4 1 2 4 64 72 135 1 0 &&
    probe 4 1 2 4 64 72 192 1 0 &&
    probe 4 1 2 4 64 72 193 1 0) = true := by decide
#print axioms case20
theorem case25 : (
    probe 4 1 2 4 64 72 195 1 0 &&
    probe 4 1 2 4 64 72 196 1 0 &&
    probe 4 1 2 4 64 72 197 1 0 &&
    probe 4 1 2 4 64 72 199 1 0 &&
    probe 4 1 2 4 67 8 128 4 0) = true := by decide
#print axioms case25
theorem case30 : (
    probe 4 1 2 4 67 8 129 4 0 &&
    probe 4 1 2 4 67 8 132 4 0 &&
    probe 4 1 2 4 67 8 133 4 0 &&
    probe 4 1 2 4 67 72 128 4 0 &&
    probe 4 1 2 4 67 72 129 4 0) = true := by decide
#print axioms case30
theorem case35 : (
    probe 4 1 2 4 67 72 132 4 0 &&
    probe 4 1 2 4 67 72 133 4 0 &&
    probe 5 1 2 4 8 16 64 1 2 &&
    probe 5 1 2 4 8 16 68 1 2 &&
    probe 5 1 2 4 8 144 64 1 2) = true := by decide
#print axioms case35
theorem case40 : (
    probe 5 1 2 4 8 144 68 1 2 &&
    probe 5 1 2 4 8 16 128 4 1 &&
    probe 5 1 2 4 8 16 129 4 1 &&
    probe 5 1 2 4 8 80 128 4 1 &&
    probe 5 1 2 4 8 80 129 4 1) = true := by decide
#print axioms case40
theorem case45 : (
    probe 4 1 2 4 8 64 128 1 0 &&
    probe 4 1 2 4 8 64 129 1 0 &&
    probe 4 1 2 4 8 64 131 1 0 &&
    probe 4 1 2 4 8 64 140 1 0 &&
    probe 4 1 2 4 8 64 141 1 0) = true := by decide
#print axioms case45
theorem case50 : (
    probe 4 1 2 4 8 64 143 1 0 &&
    probe 4 1 2 4 8 67 128 4 0 &&
    probe 4 1 2 4 8 67 129 4 0 &&
    probe 4 1 2 4 8 68 128 1 0 &&
    probe 4 1 2 4 8 68 129 1 0) = true := by decide
#print axioms case50
theorem case55 : (
    probe 4 1 2 4 8 68 131 1 0 &&
    probe 4 1 2 4 8 68 136 1 0 &&
    probe 4 1 2 4 8 68 137 1 0 &&
    probe 4 1 2 4 8 68 139 1 0 &&
    probe 4 1 2 4 8 68 140 1 0) = true := by decide
#print axioms case55
theorem case60 : (
    probe 4 1 2 4 8 68 141 1 0 &&
    probe 4 1 2 4 8 68 143 1 0 &&
    probe 4 1 2 4 8 71 128 4 0 &&
    probe 4 1 2 4 8 71 129 4 0 &&
    probe 4 1 2 4 8 71 136 8 0) = true := by decide
#print axioms case60
theorem case65 : (
    probe 4 1 2 4 8 71 137 8 0 &&
    probe 5 1 2 68 8 16 64 1 2 &&
    probe 5 1 2 68 8 16 4 1 2 &&
    probe 5 1 2 68 8 16 72 1 2 &&
    probe 5 1 2 68 8 80 4 1 2) = true := by decide
#print axioms case65
theorem case70 : (
    probe 5 1 2 68 8 144 64 1 2 &&
    probe 5 1 2 68 8 144 4 1 2 &&
    probe 5 1 2 68 8 144 72 1 2 &&
    probe 5 1 2 68 8 208 4 1 2 &&
    probe 5 1 2 68 8 16 128 8 1) = true := by decide
#print axioms case70
theorem case75 : (
    probe 5 1 2 68 8 16 129 8 1 &&
    probe 5 1 2 68 8 80 128 8 1 &&
    probe 5 1 2 68 8 80 129 8 1 &&
    probe 4 1 2 68 8 64 128 1 0 &&
    probe 4 1 2 68 8 64 129 1 0) = true := by decide
#print axioms case75
theorem case80 : (
    probe 4 1 2 68 8 64 131 1 0 &&
    probe 4 1 2 68 8 64 196 1 0 &&
    probe 4 1 2 68 8 64 197 1 0 &&
    probe 4 1 2 68 8 64 199 1 0 &&
    probe 4 1 2 68 8 64 204 1 0) = true := by decide
#print axioms case80
theorem case85 : (
    probe 4 1 2 68 8 64 205 1 0 &&
    probe 4 1 2 68 8 64 207 1 0 &&
    probe 4 1 2 68 8 67 128 8 0 &&
    probe 4 1 2 68 8 67 129 8 0 &&
    probe 4 1 2 68 8 4 128 1 0) = true := by decide
#print axioms case85
theorem case90 : (
    probe 4 1 2 68 8 4 129 1 0 &&
    probe 4 1 2 68 8 4 131 1 0 &&
    probe 4 1 2 68 8 4 196 1 0 &&
    probe 4 1 2 68 8 4 197 1 0 &&
    probe 4 1 2 68 8 4 199 1 0) = true := by decide
#print axioms case90
theorem case95 : (
    probe 4 1 2 68 8 4 136 1 0 &&
    probe 4 1 2 68 8 4 137 1 0 &&
    probe 4 1 2 68 8 4 139 1 0 &&
    probe 4 1 2 68 8 4 204 1 0 &&
    probe 4 1 2 68 8 4 205 1 0) = true := by decide
#print axioms case95
theorem case100 : (
    probe 4 1 2 68 8 4 207 1 0 &&
    probe 4 1 2 68 8 7 128 8 0 &&
    probe 4 1 2 68 8 7 129 8 0 &&
    probe 4 1 2 68 8 7 136 8 0 &&
    probe 4 1 2 68 8 7 137 8 0) = true := by decide
#print axioms case100
theorem case105 : (
    probe 4 1 2 68 8 72 128 1 0 &&
    probe 4 1 2 68 8 72 129 1 0 &&
    probe 4 1 2 68 8 72 131 1 0 &&
    probe 4 1 2 68 8 72 196 1 0 &&
    probe 4 1 2 68 8 72 197 1 0) = true := by decide
#print axioms case105
theorem case110 : (
    probe 4 1 2 68 8 72 199 1 0 &&
    probe 4 1 2 68 8 72 204 1 0 &&
    probe 4 1 2 68 8 72 205 1 0 &&
    probe 4 1 2 68 8 72 207 1 0 &&
    probe 4 1 2 68 8 75 128 8 0) = true := by decide
#print axioms case110
theorem case115 : (
    probe 4 1 2 68 8 75 129 8 0) = true := by decide
#print axioms case115
end Deficient
