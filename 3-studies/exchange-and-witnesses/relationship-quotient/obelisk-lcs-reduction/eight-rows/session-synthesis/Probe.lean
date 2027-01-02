import Obelisk
namespace Synthesis
-- Exact answerability on an entire set of permitted continuations.
theorem profile {X Y U Z : Type} (r : X → Y) (f : U → X → Z) :
    (∃ d : {y // ∃ x, r x = y} → U → Z, ∀ x u, d ⟨r x,x,rfl⟩ u = f u x) ↔
    (∀ x y, r x = r y → ∀ u, f u x = f u y) := by
  have h := Obelisk.recovery_iff_constant_on_fibres r (fun x u => f u x)
  constructor
  · rintro ⟨d,hd⟩ x y e u
    exact congrFun (h.mp ⟨d,fun a => funext (hd a)⟩ x y e) u
  · intro c
    obtain ⟨d,hd⟩ := h.mpr (fun x y e => funext (c x y e))
    exact ⟨d,fun x => congrFun (hd x)⟩
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms profile
-- Two-bit diagnostic in the written proof. Erasing either sign loses the table.
abbrev X := Bool × Bool
theorem forget : ¬ ∃ d : {y // ∃ x : X, x.1 = y} → Bool,
    ∀ x : X, d ⟨x.1,x,rfl⟩ = x.2 := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres
    (fun x : X => x.1) Prod.snd).mp h (false,false) (false,true) rfl)
theorem repair : ∃ d : {y // ∃ x : X, id x = y} → Bool,
    ∀ x : X, d ⟨id x,x,rfl⟩ = x.2 := by
  apply (Obelisk.recovery_iff_constant_on_fibres (id : X → X) Prod.snd).mpr
  intro x y e
  exact congrArg Prod.snd e
#print axioms forget
#print axioms repair
def countBits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + countBits (n/2) k
def prod (a b : Nat × Nat) : Nat × Nat :=
  ((a.1 + b.1 + 2 * countBits ((a.2 >>> 1) &&& b.2 &&& 5461) 14) % 4, a.2 ^^^ b.2)
def pauliCheck (row : List (Nat × Nat)) (b : Nat) : Bool :=
  (row.all fun a => prod a a == (0,0) && row.all fun c => prod a c == prod c a) &&
    row.foldl prod (0,0) == (2*b,0)

def rows : List (List Nat) := [[0, 1, 2, 3, 4, 5, 6, 7], [0, 8, 9, 10, 11, 12, 13, 14], [1, 2, 3, 8, 9, 15, 16, 17, 18, 19], [4, 5, 10, 11, 15, 16, 17, 20, 21], [6, 7, 12, 13, 14, 18, 19, 20, 21], [1, 3, 4, 5, 11, 13, 15, 22, 23], [2, 9, 14, 16, 19, 20, 22, 24], [3, 5, 7, 17, 18, 19, 21, 23, 24]]
def tables : List (List Nat) := [[1703936, 18891776, 10491904, 1065984, 17318400, 21248, 12715520, 4198144, 26214560, 240, 29360330, 524420, 4325412, 0, 58, 0, 0, 4161, 0, 2065, 8388873, 4194310, 2102464, 1049924, 1298], [9994240, 18891776, 10491904, 1065984, 17318400, 21248, 67072, 102144, 5243040, 240, 202, 524420, 21037092, 16973824, 8552506, 16793729, 8401088, 4218880, 0, 2065, 8388873, 4194310, 2232576, 1130501, 45074], [1703936, 18891776, 10491904, 1065984, 17318400, 21248, 8619520, 102144, 5243040, 240, 202, 524420, 29589540, 16973824, 8552506, 16797888, 8401088, 4223041, 0, 2065, 8388873, 4194310, 2232576, 1134660, 45074], [9994240, 18891776, 10491904, 1065984, 17318400, 21248, 4228608, 4198144, 26214560, 240, 29360330, 524420, 12615716, 0, 58, 4161, 0, 0, 0, 2065, 8388873, 4194310, 2102464, 1053957, 1298], [18415616, 18891776, 10491904, 1065984, 17318400, 21248, 29427200, 4198144, 26214560, 240, 29360330, 524420, 21037092, 0, 58, 0, 4161, 0, 0, 2065, 8388873, 4194310, 2102464, 1049924, 5459], [26968064, 18891776, 10491904, 1065984, 17318400, 21248, 16909824, 102144, 5243040, 240, 202, 524420, 4325412, 16973824, 8552506, 16793729, 8396929, 4223041, 0, 2065, 8388873, 4194310, 2232576, 1130501, 41043], [18415616, 18891776, 10491904, 1065984, 17318400, 21248, 25200128, 102144, 5243040, 240, 202, 524420, 12615716, 16973824, 8552506, 16797888, 8396929, 4218880, 0, 2065, 8388873, 4194310, 2232576, 1134660, 41043], [26968064, 18891776, 10491904, 1065984, 17318400, 21248, 21202432, 4198144, 26214560, 240, 29360330, 524420, 29589540, 0, 58, 4161, 4161, 4161, 0, 2065, 8388873, 4194310, 2102464, 1053957, 5459], [31064064, 18891776, 10491904, 1065984, 17318400, 21248, 16909824, 4198144, 26214560, 240, 29360330, 524420, 25296932, 0, 58, 0, 0, 4161, 0, 2065, 8388873, 4194310, 2098305, 1053957, 5459], [22577152, 18891776, 10491904, 1065984, 17318400, 21248, 29427200, 102144, 5243040, 240, 202, 524420, 8454180, 16973824, 8552506, 16793729, 8401088, 4218880, 0, 2065, 8388873, 4194310, 2228545, 1134660, 41043], [31064064, 18891776, 10491904, 1065984, 17318400, 21248, 21202432, 102144, 5243040, 240, 202, 524420, 229412, 16973824, 8552506, 16797888, 8401088, 4223041, 0, 2065, 8388873, 4194310, 2228545, 1130501, 41043], [22577152, 18891776, 10491904, 1065984, 17318400, 21248, 25200128, 4198144, 26214560, 240, 29360330, 524420, 16810020, 0, 58, 4161, 0, 0, 0, 2065, 8388873, 4194310, 2098305, 1049924, 5459], [14221312, 18891776, 10491904, 1065984, 17318400, 21248, 67072, 4198144, 26214560, 240, 29360330, 524420, 8454180, 0, 58, 0, 4161, 0, 0, 2065, 8388873, 4194310, 2098305, 1053957, 1298], [5996544, 18891776, 10491904, 1065984, 17318400, 21248, 12715520, 102144, 5243040, 240, 202, 524420, 25296932, 16973824, 8552506, 16793729, 8396929, 4223041, 0, 2065, 8388873, 4194310, 2228545, 1134660, 45074], [14221312, 18891776, 10491904, 1065984, 17318400, 21248, 4228608, 102144, 5243040, 240, 202, 524420, 16810020, 16973824, 8552506, 16797888, 8396929, 4218880, 0, 2065, 8388873, 4194310, 2228545, 1130501, 45074], [5996544, 18891776, 10491904, 1065984, 17318400, 21248, 8619520, 4198144, 26214560, 240, 29360330, 524420, 229412, 0, 58, 4161, 4161, 4161, 0, 2065, 8388873, 4194310, 2098305, 1049924, 1298]]
def k10 : List Nat := [0, 0, 10487808, 0, 17039872, 0, 0, 4292608, 29360128, 10485776, 29360128, 17039364, 0, 16973824, 8552448, 16793728, 8396928, 4218880, 2064, 0, 0, 516, 132480, 83716, 44304]
def tops : List Nat := [368640, 434176, 466944]

def zeros (m : List Nat) : Nat :=
  (List.range 25).foldl (fun a i => if m[i]! == 0 then a ||| (1 <<< i) else a) 0
theorem containment : (tables.all fun m =>
    tops.any fun t => (zeros m &&& t) == zeros m) = true := by decide +kernel
theorem separation : (tops.all fun t => (zeros k10 &&& t) == 0) = true := by decide +kernel
#print axioms containment
#print axioms separation
def g0 : List (Nat × Nat) := [(2, 1), (0, 4), (2, 16), (0, 68), (0, 256), (0, 1280), (0, 4421), (0, 5396), (2, 2112), (0, 512), (0, 8), (0, 32), (0, 6241), (0, 0), (0, 4616), (0, 0), (0, 0), (0, 2), (0, 0), (0, 2578), (0, 130), (0, 1192), (0, 8196), (0, 9316), (0, 14988)]
theorem deletion0 : ([13, 15, 16, 18].all fun j => g0[j]! == (0,0)) = true := by decide +kernel
#print axioms deletion0
theorem row0_0 : pauliCheck (rows[0]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_0
theorem row0_1 : pauliCheck (rows[1]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_1
theorem row0_2 : pauliCheck (rows[2]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_2
theorem row0_3 : pauliCheck (rows[3]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_3
theorem row0_4 : pauliCheck (rows[4]!.map fun k => g0[k]!) 1 = true := by decide +kernel
#print axioms row0_4
theorem row0_5 : pauliCheck (rows[5]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_5
theorem row0_6 : pauliCheck (rows[6]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_6
theorem row0_7 : pauliCheck (rows[7]!.map fun k => g0[k]!) 0 = true := by decide +kernel
#print axioms row0_7
def g1 : List (Nat × Nat) := [(2, 1), (0, 4), (2, 16), (0, 68), (0, 256), (0, 1280), (0, 4421), (0, 5396), (2, 2112), (0, 512), (0, 8), (0, 32), (0, 6241), (0, 0), (0, 4616), (0, 0), (0, 2), (0, 0), (0, 0), (0, 2578), (0, 130), (0, 1192), (0, 8196), (0, 9316), (0, 14990)]
theorem deletion1 : ([13, 15, 17, 18].all fun j => g1[j]! == (0,0)) = true := by decide +kernel
#print axioms deletion1
theorem row1_0 : pauliCheck (rows[0]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_0
theorem row1_1 : pauliCheck (rows[1]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_1
theorem row1_2 : pauliCheck (rows[2]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_2
theorem row1_3 : pauliCheck (rows[3]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_3
theorem row1_4 : pauliCheck (rows[4]!.map fun k => g1[k]!) 1 = true := by decide +kernel
#print axioms row1_4
theorem row1_5 : pauliCheck (rows[5]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_5
theorem row1_6 : pauliCheck (rows[6]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_6
theorem row1_7 : pauliCheck (rows[7]!.map fun k => g1[k]!) 0 = true := by decide +kernel
#print axioms row1_7
def g2 : List (Nat × Nat) := [(2, 1), (0, 4), (2, 16), (0, 68), (0, 256), (0, 1280), (0, 4421), (0, 5396), (2, 2112), (0, 512), (0, 8), (0, 32), (0, 6241), (0, 0), (0, 4616), (0, 2), (0, 0), (0, 0), (0, 0), (0, 2578), (0, 130), (0, 1192), (0, 8196), (0, 9318), (0, 14988)]
theorem deletion2 : ([13, 16, 17, 18].all fun j => g2[j]! == (0,0)) = true := by decide +kernel
#print axioms deletion2
theorem row2_0 : pauliCheck (rows[0]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_0
theorem row2_1 : pauliCheck (rows[1]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_1
theorem row2_2 : pauliCheck (rows[2]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_2
theorem row2_3 : pauliCheck (rows[3]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_3
theorem row2_4 : pauliCheck (rows[4]!.map fun k => g2[k]!) 1 = true := by decide +kernel
#print axioms row2_4
theorem row2_5 : pauliCheck (rows[5]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_5
theorem row2_6 : pauliCheck (rows[6]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_6
theorem row2_7 : pauliCheck (rows[7]!.map fun k => g2[k]!) 0 = true := by decide +kernel
#print axioms row2_7
def k12 : List Nat := [0, 18891776, 10487808, 1065984, 17318400, 17152, 0, 4198144, 26214560, 176, 29360266, 524420, 0, 0, 58, 0, 0, 0, 0, 2064, 8388872, 4194310, 2098304, 1049860, 1298]
def k16 : List Nat := [0, 18891776, 10487808, 1065984, 17318400, 17152, 0, 102144, 5243040, 176, 138, 524420, 0, 16973824, 8552506, 16793728, 8396928, 4218880, 0, 2064, 8388872, 4194310, 2228480, 1130500, 40978]
def k4 : List Nat := [0, 0, 10487808, 0, 17039872, 0, 0, 0, 0, 10485776, 0, 17039364, 0, 0, 0, 0, 0, 0, 2064, 0, 0, 516, 0, 516, 2064]
def outside : Nat := 4161
def small : Nat := 1572906
def large : Nat := 499712
theorem masks :
    (zeros k10 = (small ||| outside)) ∧
    (zeros k12 = (large ||| outside)) ∧
    (zeros k16 = (262144 ||| outside)) ∧
    ((small &&& large) = 0) ∧
    ((tables.all fun m => (zeros m &&& outside) == 0) = true) := by decide +kernel
#print axioms masks
theorem selector :
    (([k4,k10,k12,k16].map (fun m => (m[1]! >>> 10) &&& 1)) = [0,0,1,1]) := by decide +kernel
#print axioms selector
theorem noMix (x a b : Nat) (ha : x &&& a = x) (hb : x &&& b = x)
    (hd : a &&& b = 0) : x = 0 := by
  calc
    x = (x &&& a) &&& b := by rw [ha,hb]
    _ = 0 := by rw [Nat.and_assoc, hd, Nat.and_zero]
#print axioms noMix
theorem count : 2^25 - ((2^5-1) + (2^2*(2^3-1)-1) + 1 : Nat) = 33554373 := by decide +kernel
#print axioms count
end Synthesis
