import Large0
set_option autoImplicit false
set_option maxRecDepth 16384
namespace CarbonHelixStudy

open Obelisk Obelisk.BinarySign
def Centralizer60 (w : Word 60) : Prop :=
  (∀ k : Fin 29, dot (rrefXMask k) w.z = false) ∧
  (∀ k : Fin 29, dot (rrefZMask k) w.x = false)

instance (w : Word 60) : Decidable (Centralizer60 w) :=
  inferInstanceAs (Decidable (_ ∧ _))

def sympWeight60 (w : Word 60) : Nat :=
  (List.finRange 60).countP (fun i => w.x i || w.z i)


def flatFin12 : List (Fin 12) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
theorem flatFin12_eq : flatFin12 = List.finRange 12 := by decide
theorem dot12_eq_flat (a b : Mask 12) : dot a b = dotList flatFin12 a b := by
  rw [dot_eq_dotList_finRange, ← flatFin12_eq]

def flatFin10 : List (Fin 10) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
theorem flatFin10_eq : flatFin10 = List.finRange 10 := by decide
theorem dot10_eq_flat (a b : Mask 10) : dot a b = dotList flatFin10 a b := by
  rw [dot_eq_dotList_finRange, ← flatFin10_eq]

def flatFin5 : List (Fin 5) := [0, 1, 2, 3, 4]
theorem flatFin5_eq : flatFin5 = List.finRange 5 := by decide

def flatFin4 : List (Fin 4) := [0, 1, 2, 3]
theorem flatFin4_eq : flatFin4 = List.finRange 4 := by decide

def c12XCheck (j : Fin 5) : Mask 12 := maskOfBits 12 (match j.val with
  | 0 => 0x00F | 1 => 0x0F0 | 2 => 0xF00 | 3 => 0x9A3 | _ => 0xA39)

def c12ZCheck (j : Fin 5) : Mask 12 := maskOfBits 12 (match j.val with
  | 0 => 0x00F | 1 => 0x0F0 | 2 => 0xF00 | 3 => 0x9C5 | _ => 0xC59)

def c12LogX0 : Mask 12 := maskOfBits 12 0xC09
def c12LogX1 : Mask 12 := maskOfBits 12 0x60A
def c12LogZ0 : Mask 12 := maskOfBits 12 0xA09
def c12LogZ1 : Mask 12 := maskOfBits 12 0x603

def t10XCheck (j : Fin 5) : Mask 10 := maskOfBits 10 (match j.val with
  | 0 => 201 | 1 => 402 | 2 => 773 | 3 => 554 | _ => 116)
def t10ZCheck (j : Fin 5) : Mask 10 := maskOfBits 10 (match j.val with
  | 0 => 294 | 1 => 588 | 2 => 184 | 3 => 337 | _ => 643)

def c12XRrefMask (k : Fin 5) : Mask 12 := maskOfBits 12 (match k.val with
  | 0 => 2761 | 1 => 3178 | 2 => 1708 | 3 => 240 | _ => 3840)
def c12XPiv (k : Fin 5) : Fin 12 := match k.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | _ => 8
def projC12X (m : Mask 12) : Fin 5 → Bool := fun k => m (c12XPiv k)
def inC12X (m : Mask 12) : Bool := let sm := evalSpanStrict c12XRrefMask c12XPiv m flatFin5; flatFin12.all (fun i => m i == sm i)
theorem inC12X_iff (m : Mask 12) : inC12X m = true ↔ m = spanFoldG c12XRrefMask (List.finRange 5) (projC12X m) := by unfold inC12X; dsimp only; rw [flatFin12_eq, flatFin5_eq, List.all_eq_true]; simp only [beq_iff_eq, List.mem_finRange, true_implies, evalSpanStrict_eq]; exact ⟨fun h => funext h, fun h i => congrFun h i⟩

def c12ZRrefMask (k : Fin 5) : Mask 12 := maskOfBits 12 (match k.val with
  | 0 => 3241 | 1 => 1738 | 2 => 2668 | 3 => 240 | _ => 3840)
def c12ZPiv (k : Fin 5) : Fin 12 := match k.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | _ => 8
def projC12Z (m : Mask 12) : Fin 5 → Bool := fun k => m (c12ZPiv k)
def inC12Z (m : Mask 12) : Bool := let sm := evalSpanStrict c12ZRrefMask c12ZPiv m flatFin5; flatFin12.all (fun i => m i == sm i)
theorem inC12Z_iff (m : Mask 12) : inC12Z m = true ↔ m = spanFoldG c12ZRrefMask (List.finRange 5) (projC12Z m) := by unfold inC12Z; dsimp only; rw [flatFin12_eq, flatFin5_eq, List.all_eq_true]; simp only [beq_iff_eq, List.mem_finRange, true_implies, evalSpanStrict_eq]; exact ⟨fun h => funext h, fun h i => congrFun h i⟩

def t10XRrefMask (k : Fin 4) : Mask 10 := maskOfBits 10 (match k.val with
  | 0 => 881 | 1 => 402 | 2 => 116 | _ => 952)
def t10XPiv (k : Fin 4) : Fin 10 := match k.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3
def projT10X (m : Mask 10) : Fin 4 → Bool := fun k => m (t10XPiv k)
def inT10X (m : Mask 10) : Bool := let sm := evalSpanStrict t10XRrefMask t10XPiv m flatFin4; flatFin10.all (fun i => m i == sm i)
theorem inT10X_iff (m : Mask 10) : inT10X m = true ↔ m = spanFoldG t10XRrefMask (List.finRange 4) (projT10X m) := by unfold inT10X; dsimp only; rw [flatFin10_eq, flatFin4_eq, List.all_eq_true]; simp only [beq_iff_eq, List.mem_finRange, true_implies, evalSpanStrict_eq]; exact ⟨fun h => funext h, fun h i => congrFun h i⟩

def t10ZRrefMask (k : Fin 4) : Mask 10 := maskOfBits 10 (match k.val with
  | 0 => 337 | 1 => 978 | 2 => 756 | _ => 184)
def t10ZPiv (k : Fin 4) : Fin 10 := match k.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3
def projT10Z (m : Mask 10) : Fin 4 → Bool := fun k => m (t10ZPiv k)
def inT10Z (m : Mask 10) : Bool := let sm := evalSpanStrict t10ZRrefMask t10ZPiv m flatFin4; flatFin10.all (fun i => m i == sm i)
theorem inT10Z_iff (m : Mask 10) : inT10Z m = true ↔ m = spanFoldG t10ZRrefMask (List.finRange 4) (projT10Z m) := by unfold inT10Z; dsimp only; rw [flatFin10_eq, flatFin4_eq, List.all_eq_true]; simp only [beq_iff_eq, List.mem_finRange, true_implies, evalSpanStrict_eq]; exact ⟨fun h => funext h, fun h i => congrFun h i⟩


def mkMask12 (b0 b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 : Bool) (i : Fin 12) : Bool :=
  match i.val with
  | 0 => b0 | 1 => b1 | 2 => b2 | 3 => b3 | 4 => b4 | 5 => b5
  | 6 => b6 | 7 => b7 | 8 => b8 | 9 => b9 | 10 => b10 | _ => b11

theorem mask12_eta (m : Mask 12) :
    m = mkMask12 (m 0) (m 1) (m 2) (m 3) (m 4) (m 5) (m 6) (m 7) (m 8) (m 9) (m 10) (m 11) := by
  funext i
  have hi := i.isLt
  rcases i with ⟨v, _⟩
  match v with
  | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl | 4 => rfl | 5 => rfl
  | 6 => rfl | 7 => rfl | 8 => rfl | 9 => rfl | 10 => rfl | 11 => rfl
  | n + 12 => omega

def mkMask10 (b0 b1 b2 b3 b4 b5 b6 b7 b8 b9 : Bool) (i : Fin 10) : Bool :=
  match i.val with
  | 0 => b0 | 1 => b1 | 2 => b2 | 3 => b3 | 4 => b4
  | 5 => b5 | 6 => b6 | 7 => b7 | 8 => b8 | _ => b9

theorem mask10_eta (m : Mask 10) :
    m = mkMask10 (m 0) (m 1) (m 2) (m 3) (m 4) (m 5) (m 6) (m 7) (m 8) (m 9) := by
  funext i
  have hi := i.isLt
  rcases i with ⟨v, _⟩
  match v with
  | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl | 4 => rfl
  | 5 => rfl | 6 => rfl | 7 => rfl | 8 => rfl | 9 => rfl
  | n + 10 => omega

def weight12 (m : Mask 12) : Nat := flatFin12.countP m

def activeBlocks10 (m : Mask 10) : Nat :=
  flatFin5.countP (fun b =>
    m ⟨b.val, by omega⟩ || m ⟨b.val + 5, by omega⟩)

theorem dot12_wt4_lo (m : Mask 12) (h : dot (maskOfBits 12 0x00F) m = false) :
    m 3 = (m 0 ^^ m 1 ^^ m 2) := by
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 1 ^^ (m 2 ^^ (m 3 ^^ false)))) = false at h
  revert h
  generalize m 0 = x0; generalize m 1 = x1; generalize m 2 = x2; generalize m 3 = x3
  revert x0 x1 x2 x3; decide

theorem dot12_wt4_mid (m : Mask 12) (h : dot (maskOfBits 12 0x0F0) m = false) :
    m 7 = (m 4 ^^ m 5 ^^ m 6) := by
  rw [dot12_eq_flat] at h
  change (m 4 ^^ (m 5 ^^ (m 6 ^^ (m 7 ^^ false)))) = false at h
  revert h
  generalize m 4 = x4; generalize m 5 = x5; generalize m 6 = x6; generalize m 7 = x7
  revert x4 x5 x6 x7; decide

theorem dot12_wt4_hi (m : Mask 12) (h : dot (maskOfBits 12 0xF00) m = false) :
    m 11 = (m 8 ^^ m 9 ^^ m 10) := by
  rw [dot12_eq_flat] at h
  change (m 8 ^^ (m 9 ^^ (m 10 ^^ (m 11 ^^ false)))) = false at h
  revert h
  generalize m 8 = x8; generalize m 9 = x9; generalize m 10 = x10; generalize m 11 = x11
  revert x8 x9 x10 x11; decide

theorem dot12_z3 (m : Mask 12) (h : dot (maskOfBits 12 0x9C5) m = false)
    (hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 5 = (m 0 ^^ m 2 ^^ m 4 ^^ m 9 ^^ m 10) := by
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 2 ^^ (m 6 ^^ (m 7 ^^ (m 8 ^^ (m 11 ^^ false)))))) = false at h
  rw [hb7, hb11] at h
  revert h
  generalize m 0 = x0; generalize m 2 = x2; generalize m 4 = x4; generalize m 5 = x5
  generalize m 6 = x6; generalize m 8 = x8; generalize m 9 = x9; generalize m 10 = x10
  revert x0 x2 x4 x5 x6 x8 x9 x10; decide

theorem dot12_z4 (m : Mask 12) (h : dot (maskOfBits 12 0xC59) m = false)
    (hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 6 = (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 9) := by
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 3 ^^ (m 4 ^^ (m 6 ^^ (m 10 ^^ (m 11 ^^ false)))))) = false at h
  rw [hb3, hb11] at h
  revert h
  generalize m 0 = x0; generalize m 1 = x1; generalize m 2 = x2; generalize m 4 = x4
  generalize m 6 = x6; generalize m 8 = x8; generalize m 9 = x9; generalize m 10 = x10
  revert x0 x1 x2 x4 x6 x8 x9 x10; decide

theorem dot12_x3 (m : Mask 12) (h : dot (maskOfBits 12 0x9A3) m = false)
    (hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 6 = (m 0 ^^ m 1 ^^ m 4 ^^ m 9 ^^ m 10) := by
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 1 ^^ (m 5 ^^ (m 7 ^^ (m 8 ^^ (m 11 ^^ false)))))) = false at h
  rw [hb7, hb11] at h
  revert h
  generalize m 0 = x0; generalize m 1 = x1; generalize m 4 = x4; generalize m 5 = x5
  generalize m 6 = x6; generalize m 8 = x8; generalize m 9 = x9; generalize m 10 = x10
  revert x0 x1 x4 x5 x6 x8 x9 x10; decide

theorem dot12_x4 (m : Mask 12) (h : dot (maskOfBits 12 0xA39) m = false)
    (hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 5 = (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 10) := by
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 3 ^^ (m 4 ^^ (m 5 ^^ (m 9 ^^ (m 11 ^^ false)))))) = false at h
  rw [hb3, hb11] at h
  revert h
  generalize m 0 = x0; generalize m 1 = x1; generalize m 2 = x2; generalize m 4 = x4
  generalize m 5 = x5; generalize m 8 = x8; generalize m 9 = x9; generalize m 10 = x10
  revert x0 x1 x2 x4 x5 x8 x9 x10; decide

set_option maxHeartbeats 1600000 in
theorem c12_x_centralizer_dichotomy (m : Mask 12)
    (hcomm : ∀ j : Fin 5, dot (c12ZCheck j) m = false) :
    let l0 := dot c12LogZ0 m
    let l1 := dot c12LogZ1 m
    let residual := BinarySign.xor m (BinarySign.xor (condMask l0 c12LogX0) (condMask l1 c12LogX1))
    inC12X residual = true ∧ ((l0 || l1) = true → weight12 m ≥ 4) := by
  have hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2) := dot12_wt4_lo m (hcomm 0)
  have hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6) := dot12_wt4_mid m (hcomm 1)
  have hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10) := dot12_wt4_hi m (hcomm 2)
  have hb5 : m 5 = (m 0 ^^ m 2 ^^ m 4 ^^ m 9 ^^ m 10) := dot12_z3 m (hcomm 3) hb7 hb11
  have hb6 : m 6 = (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 9) := dot12_z4 m (hcomm 4) hb3 hb11
  have hm : m = mkMask12 (m 0) (m 1) (m 2) (m 0 ^^ m 1 ^^ m 2)
                         (m 4) (m 0 ^^ m 2 ^^ m 4 ^^ m 9 ^^ m 10) (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 9)
                         (m 4 ^^ (m 0 ^^ m 2 ^^ m 4 ^^ m 9 ^^ m 10) ^^ (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 9))
                         (m 8) (m 9) (m 10) (m 8 ^^ m 9 ^^ m 10) := by
    have h0 := mask12_eta m
    rw [hb3, hb7, hb11, hb5, hb6] at h0
    exact h0
  dsimp only
  simp only [dot12_eq_flat]
  rw [hm]
  generalize m 0 = b0; generalize m 1 = b1; generalize m 2 = b2; generalize m 4 = b4
  generalize m 8 = b8; generalize m 9 = b9; generalize m 10 = b10
  revert b0 b1 b2 b4 b8 b9 b10
  decide

set_option maxHeartbeats 1600000 in
theorem c12_z_centralizer_dichotomy (m : Mask 12)
    (hcomm : ∀ j : Fin 5, dot (c12XCheck j) m = false) :
    let l0 := dot c12LogX0 m
    let l1 := dot c12LogX1 m
    let residual := BinarySign.xor m (BinarySign.xor (condMask l0 c12LogZ0) (condMask l1 c12LogZ1))
    inC12Z residual = true ∧ ((l0 || l1) = true → weight12 m ≥ 4) := by
  have hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2) := dot12_wt4_lo m (hcomm 0)
  have hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6) := dot12_wt4_mid m (hcomm 1)
  have hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10) := dot12_wt4_hi m (hcomm 2)
  have hb6 : m 6 = (m 0 ^^ m 1 ^^ m 4 ^^ m 9 ^^ m 10) := dot12_x3 m (hcomm 3) hb7 hb11
  have hb5 : m 5 = (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 10) := dot12_x4 m (hcomm 4) hb3 hb11
  have hm : m = mkMask12 (m 0) (m 1) (m 2) (m 0 ^^ m 1 ^^ m 2)
                         (m 4) (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 10) (m 0 ^^ m 1 ^^ m 4 ^^ m 9 ^^ m 10)
                         (m 4 ^^ (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 10) ^^ (m 0 ^^ m 1 ^^ m 4 ^^ m 9 ^^ m 10))
                         (m 8) (m 9) (m 10) (m 8 ^^ m 9 ^^ m 10) := by
    have h0 := mask12_eta m
    rw [hb3, hb7, hb11, hb5, hb6] at h0
    exact h0
  dsimp only
  simp only [dot12_eq_flat]
  rw [hm]
  generalize m 0 = b0; generalize m 1 = b1; generalize m 2 = b2; generalize m 4 = b4
  generalize m 8 = b8; generalize m 9 = b9; generalize m 10 = b10
  revert b0 b1 b2 b4 b8 b9 b10
  decide

theorem dot10_t10z0 (m : Mask 10) (h : dot (maskOfBits 10 294) m = false) :
    m 8 = (m 1 ^^ m 2 ^^ m 5) := by
  rw [dot10_eq_flat] at h
  change (m 1 ^^ (m 2 ^^ (m 5 ^^ (m 8 ^^ false)))) = false at h
  revert h
  generalize m 1 = x1; generalize m 2 = x2; generalize m 5 = x5; generalize m 8 = x8
  revert x1 x2 x5 x8; decide

theorem dot10_t10z1 (m : Mask 10) (h : dot (maskOfBits 10 588) m = false) :
    m 9 = (m 2 ^^ m 3 ^^ m 6) := by
  rw [dot10_eq_flat] at h
  change (m 2 ^^ (m 3 ^^ (m 6 ^^ (m 9 ^^ false)))) = false at h
  revert h
  generalize m 2 = x2; generalize m 3 = x3; generalize m 6 = x6; generalize m 9 = x9
  revert x2 x3 x6 x9; decide

theorem dot10_t10z2 (m : Mask 10) (h : dot (maskOfBits 10 184) m = false) :
    m 7 = (m 3 ^^ m 4 ^^ m 5) := by
  rw [dot10_eq_flat] at h
  change (m 3 ^^ (m 4 ^^ (m 5 ^^ (m 7 ^^ false)))) = false at h
  revert h
  generalize m 3 = x3; generalize m 4 = x4; generalize m 5 = x5; generalize m 7 = x7
  revert x3 x4 x5 x7; decide

theorem dot10_t10z3 (m : Mask 10) (h : dot (maskOfBits 10 368) m = false)
    (hb8 : m 8 = (m 1 ^^ m 2 ^^ m 5)) :
    m 6 = (m 1 ^^ m 2 ^^ m 4 ^^ m 5) := by
  rw [dot10_eq_flat] at h
  change (m 4 ^^ (m 6 ^^ (m 8 ^^ false))) = false at h
  rw [hb8] at h
  revert h
  generalize m 1 = x1; generalize m 2 = x2; generalize m 4 = x4; generalize m 5 = x5; generalize m 6 = x6
  revert x1 x2 x4 x5 x6; decide

theorem dot10_t10x0 (m : Mask 10) (h : dot (maskOfBits 10 201) m = false) :
    m 6 = (m 0 ^^ m 3 ^^ m 7) := by
  rw [dot10_eq_flat] at h
  change (m 0 ^^ (m 3 ^^ (m 6 ^^ (m 7 ^^ false)))) = false at h
  revert h
  generalize m 0 = x0; generalize m 3 = x3; generalize m 6 = x6; generalize m 7 = x7
  revert x0 x3 x6 x7; decide

theorem dot10_t10x1 (m : Mask 10) (h : dot (maskOfBits 10 402) m = false) :
    m 8 = (m 1 ^^ m 4 ^^ m 7) := by
  rw [dot10_eq_flat] at h
  change (m 1 ^^ (m 4 ^^ (m 7 ^^ (m 8 ^^ false)))) = false at h
  revert h
  generalize m 1 = x1; generalize m 4 = x4; generalize m 7 = x7; generalize m 8 = x8
  revert x1 x4 x7 x8; decide

theorem dot10_t10x2 (m : Mask 10) (h : dot (maskOfBits 10 804) m = false)
    (hb8 : m 8 = (m 1 ^^ m 4 ^^ m 7)) :
    m 9 = (m 1 ^^ m 2 ^^ m 4 ^^ m 7) := by
  rw [dot10_eq_flat] at h
  change (m 2 ^^ (m 8 ^^ (m 9 ^^ false))) = false at h
  rw [hb8] at h
  revert h
  generalize m 1 = x1; generalize m 2 = x2; generalize m 4 = x4; generalize m 7 = x7; generalize m 9 = x9
  revert x1 x2 x4 x7 x9; decide

theorem dot10_t10x3 (m : Mask 10) (h : dot (maskOfBits 10 554) m = false) :
    m 5 = (m 1 ^^ m 3 ^^ m 9) := by
  rw [dot10_eq_flat] at h
  change (m 1 ^^ (m 3 ^^ (m 5 ^^ (m 9 ^^ false)))) = false at h
  revert h
  generalize m 1 = x1; generalize m 3 = x3; generalize m 5 = x5; generalize m 9 = x9
  revert x1 x3 x5 x9; decide

set_option maxHeartbeats 1600000 in
theorem t10_x_centralizer_dichotomy (ox : Mask 10)
    (hcomm : ∀ j : Fin 5, dot (t10ZCheck j) ox = false) :
    inT10X ox = true ∨ activeBlocks10 ox ≥ 3 := by
  have hb8 : ox 8 = (ox 1 ^^ ox 2 ^^ ox 5) := dot10_t10z0 ox (hcomm 0)
  have hb9 : ox 9 = (ox 2 ^^ ox 3 ^^ ox 6) := dot10_t10z1 ox (hcomm 1)
  have hb7 : ox 7 = (ox 3 ^^ ox 4 ^^ ox 5) := dot10_t10z2 ox (hcomm 2)
  have hb6 : ox 6 = (ox 1 ^^ ox 2 ^^ ox 4 ^^ ox 5) := dot10_t10z3 ox (hcomm 3) hb8
  have hm : ox = mkMask10 (ox 0) (ox 1) (ox 2) (ox 3) (ox 4) (ox 5)
                          (ox 1 ^^ ox 2 ^^ ox 4 ^^ ox 5)
                          (ox 3 ^^ ox 4 ^^ ox 5) (ox 1 ^^ ox 2 ^^ ox 5)
                          (ox 2 ^^ ox 3 ^^ (ox 1 ^^ ox 2 ^^ ox 4 ^^ ox 5)) := by
    have h0 := mask10_eta ox
    rw [hb7, hb8, hb9, hb6] at h0
    exact h0
  rw [hm]
  generalize ox 0 = b0; generalize ox 1 = b1; generalize ox 2 = b2
  generalize ox 3 = b3; generalize ox 4 = b4; generalize ox 5 = b5
  revert b0 b1 b2 b3 b4 b5
  decide

set_option maxHeartbeats 1600000 in
theorem t10_z_centralizer_dichotomy (oz : Mask 10)
    (hcomm : ∀ j : Fin 5, dot (t10XCheck j) oz = false) :
    inT10Z oz = true ∨ activeBlocks10 oz ≥ 3 := by
  have hb6 : oz 6 = (oz 0 ^^ oz 3 ^^ oz 7) := dot10_t10x0 oz (hcomm 0)
  have hb8 : oz 8 = (oz 1 ^^ oz 4 ^^ oz 7) := dot10_t10x1 oz (hcomm 1)
  have hb9 : oz 9 = (oz 1 ^^ oz 2 ^^ oz 4 ^^ oz 7) := dot10_t10x2 oz (hcomm 2) hb8
  have hb5 : oz 5 = (oz 1 ^^ oz 3 ^^ (oz 1 ^^ oz 2 ^^ oz 4 ^^ oz 7)) := by
    rw [← hb9]; exact dot10_t10x3 oz (hcomm 3)
  have hm : oz = mkMask10 (oz 0) (oz 1) (oz 2) (oz 3) (oz 4)
                          (oz 1 ^^ oz 3 ^^ (oz 1 ^^ oz 2 ^^ oz 4 ^^ oz 7))
                          (oz 0 ^^ oz 3 ^^ oz 7) (oz 7) (oz 1 ^^ oz 4 ^^ oz 7)
                          (oz 1 ^^ oz 2 ^^ oz 4 ^^ oz 7) := by
    have h0 := mask10_eta oz
    rw [hb5, hb6, hb8, hb9] at h0
    exact h0
  rw [hm]
  generalize oz 0 = b0; generalize oz 1 = b1; generalize oz 2 = b2; generalize oz 3 = b3
  generalize oz 4 = b4; generalize oz 7 = b7
  revert b0 b1 b2 b3 b4 b7
  decide

def slice12 (m : Mask 60) (b : Fin 5) : Mask 12 :=
  fun q => m ⟨12 * b.val + q.val, by omega⟩

def embed12 (b : Fin 5) (m12 : Mask 12) : Mask 60 :=
  fun i => if h : i.val / 12 = b.val then m12 ⟨i.val % 12, Nat.mod_lt _ (by omega)⟩ else false

theorem dot_embed12_slice12 (b : Fin 5) (c : Mask 12) (m : Mask 60) :
    dot (embed12 b c) m = dot c (slice12 m b) := by
  -- Express embed12 b c as foldr over List.finRange 12 of condMask (c q) (unitMask (12*b + q))!
  let f (q : Fin 12) : Fin 60 := ⟨12 * b.val + q.val, by omega⟩
  have hemb : embed12 b c =
      (List.finRange 12).foldr (fun q acc => BinarySign.xor (condMask (c q) (unitMask (f q))) acc) (zeroMask 60) := by
    funext i
    have hi : i.val = 12 * (i.val / 12) + i.val % 12 := (Nat.div_add_mod i.val 12).symm
    -- Finite check on Fin 60? No, c is symbolic Mask 12! Rewrite c via mask12_eta? NO, prove foldr at i!
    have hfold : ∀ (l : List (Fin 12)),
        (l.foldr (fun q acc => BinarySign.xor (condMask (c q) (unitMask (f q))) acc) (zeroMask 60)) i =
        (l.foldr (fun q acc => (c q && decide (i = f q)) ^^ acc) false) := by
      intro l; induction l with
      | nil => rfl
      | cons q rest ih =>
        change ((condMask (c q) (unitMask (f q)) i) ^^
                ((rest.foldr (fun q acc => BinarySign.xor (condMask (c q) (unitMask (f q))) acc) (zeroMask 60)) i)) =
               ((c q && decide (i = f q)) ^^
                (rest.foldr (fun q acc => (c q && decide (i = f q)) ^^ acc) false))
        rw [ih]
        have hu : condMask (c q) (unitMask (f q)) i = (c q && decide (i = f q)) := by
          cases (c q) <;> simp [condMask, unitMask, zeroMask]
        rw [hu]
    rw [hfold]
    by_cases hdiv : i.val / 12 = b.val
    · simp only [embed12, hdiv, ↓reduceDIte]
      let qi : Fin 12 := ⟨i.val % 12, Nat.mod_lt _ (by omega)⟩
      have huniq : ∀ q : Fin 12, decide (i = f q) = decide (q = qi) := by
        intro q
        by_cases hqq : q = qi
        · subst hqq
          have heq : i = f qi := Fin.ext (by dsimp [f, qi]; omega)
          simp [heq]
        · have hne : i ≠ f q := by
            intro heq
            have hv : i.val = 12 * b.val + q.val := congrArg Fin.val heq
            apply hqq; apply Fin.ext; dsimp [qi]; omega
          simp [hne, hqq]
      have hfr : ∀ l : List (Fin 12), l.Nodup →
          l.foldr (fun q acc => (c q && decide (i = f q)) ^^ acc) false =
          (if qi ∈ l then c qi else false) := by
        intro l; induction l with
        | nil => intro _; simp
        | cons q rest ih =>
          intro hnd
          rcases List.nodup_cons.mp hnd with ⟨hq_ni, hnd_r⟩
          simp only [List.foldr_cons, huniq q, ih hnd_r]
          by_cases hq : q = qi
          · subst hq; simp [hq_ni]
          · have hne' : qi ≠ q := Ne.symm hq
            simp [hq, hne']
      rw [hfr _ (List.nodup_finRange 12)]
      simp [List.mem_finRange]
    · simp only [embed12, hdiv, ↓reduceDIte]
      have hnone : ∀ q : Fin 12, decide (i = f q) = false := by
        intro q
        suffices i ≠ f q by simp [this]
        intro heq
        have hv : i.val = 12 * b.val + q.val := congrArg Fin.val heq
        apply hdiv; have hq := q.isLt; omega
      have hzero : ∀ l : List (Fin 12),
          l.foldr (fun q acc => (c q && decide (i = f q)) ^^ acc) false = false := by
        intro l; induction l with
        | nil => rfl
        | cons q rest ih => simp [hnone q, ih]
      exact (hzero _).symm
  have hc_decomp : c =
      (List.finRange 12).foldr (fun q acc => BinarySign.xor (condMask (c q) (unitMask q)) acc) (zeroMask 12) := by
    funext q
    have hp := spanFoldG_eval_pivot (fun r : Fin 12 => unitMask r) id
      (fun j k => by simp [unitMask, eq_comm]) c q (List.finRange 12) (List.nodup_finRange 12)
    simpa [spanFoldG, List.mem_finRange] using hp.symm
  rw [hemb]
  conv => rhs; arg 1; rw [hc_decomp]
  have hloop : ∀ l : List (Fin 12),
      dot (l.foldr (fun q acc => BinarySign.xor (condMask (c q) (unitMask (f q))) acc) (zeroMask 60)) m =
      dot (l.foldr (fun q acc => BinarySign.xor (condMask (c q) (unitMask q)) acc) (zeroMask 12)) (slice12 m b) := by
    intro l; induction l with
    | nil => simp [dot_zero_left]
    | cons q rest ih =>
      simp only [List.foldr_cons, dot_left, dot_condMask_left, dot_unit_left, ih]
      rfl
  exact hloop (List.finRange 12)

theorem embed12_xor (b : Fin 5) (u v : Mask 12) :
    embed12 b (BinarySign.xor u v) = BinarySign.xor (embed12 b u) (embed12 b v) := by
  funext i
  dsimp only [embed12, BinarySign.xor]
  split <;> simp

theorem embed12_condMask (b : Fin 5) (cond : Bool) (u : Mask 12) :
    embed12 b (condMask cond u) = condMask cond (embed12 b u) := by
  cases cond
  · funext i; dsimp only [embed12, condMask, zeroMask]; split <;> rfl
  · rfl

theorem mask60_eq_sum_blocks (m : Mask 60) :
    m = BinarySign.xor (embed12 0 (slice12 m 0))
        (BinarySign.xor (embed12 1 (slice12 m 1))
        (BinarySign.xor (embed12 2 (slice12 m 2))
        (BinarySign.xor (embed12 3 (slice12 m 3))
                        (embed12 4 (slice12 m 4))))) := by
  funext i
  have hi := i.isLt
  have hdiv : i.val / 12 = 0 ∨ i.val / 12 = 1 ∨ i.val / 12 = 2 ∨ i.val / 12 = 3 ∨ i.val / 12 = 4 := by omega
  have hrem : 12 * (i.val / 12) + i.val % 12 = i.val := Nat.div_add_mod i.val 12
  dsimp only [BinarySign.xor, embed12, slice12]
  rcases hdiv with h0 | h1 | h2 | h3 | h4
  · simp only [h0, ↓reduceDIte, (by omega : (0 : Nat) ≠ 1), (by omega : (0 : Nat) ≠ 2),
      (by omega : (0 : Nat) ≠ 3), (by omega : (0 : Nat) ≠ 4), Bool.xor_false]
    congr 1; apply Fin.ext; dsimp; omega
  · simp only [h1, ↓reduceDIte, (by omega : (1 : Nat) ≠ 0), (by omega : (1 : Nat) ≠ 2),
      (by omega : (1 : Nat) ≠ 3), (by omega : (1 : Nat) ≠ 4), Bool.false_xor, Bool.xor_false]
    congr 1; apply Fin.ext; dsimp; omega
  · simp only [h2, ↓reduceDIte, (by omega : (2 : Nat) ≠ 0), (by omega : (2 : Nat) ≠ 1),
      (by omega : (2 : Nat) ≠ 3), (by omega : (2 : Nat) ≠ 4), Bool.false_xor, Bool.xor_false]
    congr 1; apply Fin.ext; dsimp; omega
  · simp only [h3, ↓reduceDIte, (by omega : (3 : Nat) ≠ 0), (by omega : (3 : Nat) ≠ 1),
      (by omega : (3 : Nat) ≠ 2), (by omega : (3 : Nat) ≠ 4), Bool.false_xor, Bool.xor_false]
    congr 1; apply Fin.ext; dsimp; omega
  · simp only [h4, ↓reduceDIte, (by omega : (4 : Nat) ≠ 0), (by omega : (4 : Nat) ≠ 1),
      (by omega : (4 : Nat) ≠ 2), (by omega : (4 : Nat) ≠ 3), Bool.false_xor]
    congr 1; apply Fin.ext; dsimp; omega

theorem embed12_inC12X_inCodeX (b : Fin 5) (m12 : Mask 12) (h : inC12X m12 = true) :
    inCodeX (embed12 b m12) = true := by
  have hrref_in : ∀ (b' : Fin 5) (k : Fin 5), inCodeX (embed12 b' (c12XRrefMask k)) = true := by decide
  rw [inC12X_iff] at h
  rw [h]
  have hfold : ∀ l : List (Fin 5),
      inCodeX (embed12 b (spanFoldG c12XRrefMask l (projC12X m12))) = true := by
    intro l; induction l with
    | nil =>
      have hz : embed12 b (zeroMask 12) = zeroMask 60 := by
        funext i; dsimp [embed12, zeroMask]; split <;> rfl
      change inCodeX (embed12 b (zeroMask 12)) = true
      rw [hz]; exact inCodeX_zero
    | cons k rest ih =>
      change inCodeX (embed12 b (BinarySign.xor (condMask (projC12X m12 k) (c12XRrefMask k))
                                                (spanFoldG c12XRrefMask rest (projC12X m12)))) = true
      rw [embed12_xor, embed12_condMask]
      refine inCodeX_xor ?_ ih
      cases (projC12X m12 k)
      · exact inCodeX_zero
      · exact hrref_in b k
  exact hfold (List.finRange 5)

theorem embed12_inC12Z_inCodeZ (b : Fin 5) (m12 : Mask 12) (h : inC12Z m12 = true) :
    inCodeZ (embed12 b m12) = true := by
  have hrref_in : ∀ (b' : Fin 5) (k : Fin 5), inCodeZ (embed12 b' (c12ZRrefMask k)) = true := by decide
  rw [inC12Z_iff] at h
  rw [h]
  have hfold : ∀ l : List (Fin 5),
      inCodeZ (embed12 b (spanFoldG c12ZRrefMask l (projC12Z m12))) = true := by
    intro l; induction l with
    | nil =>
      have hz : embed12 b (zeroMask 12) = zeroMask 60 := by
        funext i; dsimp [embed12, zeroMask]; split <;> rfl
      change inCodeZ (embed12 b (zeroMask 12)) = true
      rw [hz]; exact inCodeZ_zero
    | cons k rest ih =>
      change inCodeZ (embed12 b (BinarySign.xor (condMask (projC12Z m12 k) (c12ZRrefMask k))
                                                (spanFoldG c12ZRrefMask rest (projC12Z m12)))) = true
      rw [embed12_xor, embed12_condMask]
      refine inCodeZ_xor ?_ ih
      cases (projC12Z m12 k)
      · exact inCodeZ_zero
      · exact hrref_in b k
  exact hfold (List.finRange 5)

def outerBasisX (q : Fin 10) : Mask 60 :=
  if h : q.val < 5 then embed12 ⟨q.val, h⟩ c12LogX0
  else embed12 ⟨q.val - 5, by omega⟩ c12LogX1

def outerBasisZ (q : Fin 10) : Mask 60 :=
  if h : q.val < 5 then embed12 ⟨q.val, h⟩ c12LogZ0
  else embed12 ⟨q.val - 5, by omega⟩ c12LogZ1

def outerPairOrder : List (Fin 10) := [0, 5, 1, 6, 2, 7, 3, 8, 4, 9]

def liftOuterXMask (ox : Mask 10) : Mask 60 :=
  spanFoldG outerBasisX outerPairOrder ox

def liftOuterZMask (oz : Mask 10) : Mask 60 :=
  spanFoldG outerBasisZ outerPairOrder oz

set_option maxHeartbeats 1600000 in
theorem liftOuterX_inCodeX_of_inT10X (ox : Mask 10) (h : inT10X ox = true) :
    inCodeX (liftOuterXMask ox) = true := by
  have hrref : ∀ k : Fin 4, inCodeX (liftOuterXMask (t10XRrefMask k)) = true := by decide
  have hlin : ∀ u v : Mask 10,
      liftOuterXMask (BinarySign.xor u v) = BinarySign.xor (liftOuterXMask u) (liftOuterXMask v) :=
    fun u v => spanFoldG_xor outerBasisX outerPairOrder u v
  rw [inT10X_iff] at h; rw [h]
  have hfold : ∀ l : List (Fin 4),
      inCodeX (liftOuterXMask (spanFoldG t10XRrefMask l (projT10X ox))) = true := by
    intro l; induction l with
    | nil =>
      have hz : liftOuterXMask (zeroMask 10) = zeroMask 60 := spanFoldG_zero outerBasisX outerPairOrder
      change inCodeX (liftOuterXMask (zeroMask 10)) = true; rw [hz]; exact inCodeX_zero
    | cons k rest ih =>
      change inCodeX (liftOuterXMask (BinarySign.xor (condMask (projT10X ox k) (t10XRrefMask k))
                                                     (spanFoldG t10XRrefMask rest (projT10X ox)))) = true
      rw [hlin]
      refine inCodeX_xor ?_ ih
      cases (projT10X ox k)
      · have hz : liftOuterXMask (zeroMask 10) = zeroMask 60 := spanFoldG_zero outerBasisX outerPairOrder
        change inCodeX (liftOuterXMask (zeroMask 10)) = true; rw [hz]; exact inCodeX_zero
      · exact hrref k
  exact hfold (List.finRange 4)

set_option maxHeartbeats 1600000 in
theorem liftOuterZ_inCodeZ_of_inT10Z (oz : Mask 10) (h : inT10Z oz = true) :
    inCodeZ (liftOuterZMask oz) = true := by
  have hrref : ∀ k : Fin 4, inCodeZ (liftOuterZMask (t10ZRrefMask k)) = true := by decide
  have hlin : ∀ u v : Mask 10,
      liftOuterZMask (BinarySign.xor u v) = BinarySign.xor (liftOuterZMask u) (liftOuterZMask v) :=
    fun u v => spanFoldG_xor outerBasisZ outerPairOrder u v
  rw [inT10Z_iff] at h; rw [h]
  have hfold : ∀ l : List (Fin 4),
      inCodeZ (liftOuterZMask (spanFoldG t10ZRrefMask l (projT10Z oz))) = true := by
    intro l; induction l with
    | nil =>
      have hz : liftOuterZMask (zeroMask 10) = zeroMask 60 := spanFoldG_zero outerBasisZ outerPairOrder
      change inCodeZ (liftOuterZMask (zeroMask 10)) = true; rw [hz]; exact inCodeZ_zero
    | cons k rest ih =>
      change inCodeZ (liftOuterZMask (BinarySign.xor (condMask (projT10Z oz k) (t10ZRrefMask k))
                                                     (spanFoldG t10ZRrefMask rest (projT10Z oz)))) = true
      rw [hlin]
      refine inCodeZ_xor ?_ ih
      cases (projT10Z oz k)
      · have hz : liftOuterZMask (zeroMask 10) = zeroMask 60 := spanFoldG_zero outerBasisZ outerPairOrder
        change inCodeZ (liftOuterZMask (zeroMask 10)) = true; rw [hz]; exact inCodeZ_zero
      · exact hrref k
  exact hfold (List.finRange 4)

def extractOuterX (m : Mask 60) : Mask 10 :=
  fun q =>
    if h : q.val < 5 then dot c12LogZ0 (slice12 m ⟨q.val, h⟩)
    else dot c12LogZ1 (slice12 m ⟨q.val - 5, by omega⟩)

def extractOuterZ (m : Mask 60) : Mask 10 :=
  fun q =>
    if h : q.val < 5 then dot c12LogX0 (slice12 m ⟨q.val, h⟩)
    else dot c12LogX1 (slice12 m ⟨q.val - 5, by omega⟩)

def blockSympWeight12 (w : Word 60) (b : Fin 5) : Nat :=
  flatFin12.countP (fun q => slice12 w.x b q || slice12 w.z b q)

theorem blockSympWeight_ge_x (w : Word 60) (b : Fin 5) :
    blockSympWeight12 w b ≥ weight12 (slice12 w.x b) := by
  have hmono : ∀ (l : List (Fin 12)) (p q : Fin 12 → Bool),
      (∀ x, p x = true → q x = true) → l.countP p ≤ l.countP q := by
    intro l p q hpq; induction l with
    | nil => simp
    | cons a rest ih =>
      simp only [List.countP_cons]
      have hr := ih
      cases hp : p a <;> cases hq : q a
      · omega
      · omega
      · exfalso; have := hpq a hp; rw [hq] at this; contradiction
      · omega
  exact hmono flatFin12 (slice12 w.x b) (fun q => slice12 w.x b q || slice12 w.z b q)
    (fun q h => by simp [h])

theorem blockSympWeight_ge_z (w : Word 60) (b : Fin 5) :
    blockSympWeight12 w b ≥ weight12 (slice12 w.z b) := by
  have hmono : ∀ (l : List (Fin 12)) (p q : Fin 12 → Bool),
      (∀ x, p x = true → q x = true) → l.countP p ≤ l.countP q := by
    intro l p q hpq; induction l with
    | nil => simp
    | cons a rest ih =>
      simp only [List.countP_cons]
      cases hp : p a <;> cases hq : q a
      · omega
      · omega
      · exfalso; have := hpq a hp; rw [hq] at this; contradiction
      · omega
  exact hmono flatFin12 (slice12 w.z b) (fun q => slice12 w.x b q || slice12 w.z b q)
    (fun q h => by simp [h])

theorem sympWeight60_eq_sum_blocks (w : Word 60) :
    sympWeight60 w =
      blockSympWeight12 w 0 + blockSympWeight12 w 1 + blockSympWeight12 w 2 +
      blockSympWeight12 w 3 + blockSympWeight12 w 4 := by
  let p (i : Fin 60) : Bool := w.x i || w.z i
  have hsplit : (List.finRange 60).map p =
      flatFin12.map (fun q => p ⟨q.val, by omega⟩) ++
      flatFin12.map (fun q => p ⟨12 + q.val, by omega⟩) ++
      flatFin12.map (fun q => p ⟨24 + q.val, by omega⟩) ++
      flatFin12.map (fun q => p ⟨36 + q.val, by omega⟩) ++
      flatFin12.map (fun q => p ⟨48 + q.val, by omega⟩) := by
    have hidx : List.finRange 60 =
        flatFin12.map (fun q => (⟨q.val, by omega⟩ : Fin 60)) ++
        flatFin12.map (fun q => (⟨12 + q.val, by omega⟩ : Fin 60)) ++
        flatFin12.map (fun q => (⟨24 + q.val, by omega⟩ : Fin 60)) ++
        flatFin12.map (fun q => (⟨36 + q.val, by omega⟩ : Fin 60)) ++
        flatFin12.map (fun q => (⟨48 + q.val, by omega⟩ : Fin 60)) := by decide
    conv => lhs; rw [hidx]
    simp [List.map_append, List.map_map, Function.comp]
  have hcp : ∀ (α : Type) (f : α → Bool) (l : List α), l.countP f = (l.map f).countP id := by
    intro α f l; induction l with
    | nil => rfl
    | cons a rest ih => simp [List.countP_cons, ih]
  dsimp only [sympWeight60, blockSympWeight12, slice12]
  change (List.finRange 60).countP p = _
  rw [hcp _ p, hsplit]
  simp only [List.countP_append, ← hcp]
  rfl

theorem sum5_ge_12_of_count3 (w0 w1 w2 w3 w4 : Nat) (a0 a1 a2 a3 a4 : Bool)
    (h0 : a0 = true → w0 ≥ 4) (h1 : a1 = true → w1 ≥ 4) (h2 : a2 = true → w2 ≥ 4)
    (h3 : a3 = true → w3 ≥ 4) (h4 : a4 = true → w4 ≥ 4)
    (hcnt : ([a0, a1, a2, a3, a4].countP id) ≥ 3) :
    w0 + w1 + w2 + w3 + w4 ≥ 12 := by
  cases a0 <;> cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;>
    (simp only [List.countP_cons, List.countP_nil, id] at hcnt; try omega)
  all_goals (
    try (have := h0 rfl); try (have := h1 rfl); try (have := h2 rfl);
    try (have := h3 rfl); try (have := h4 rfl); omega
  )

theorem centralizer60_comm_all_raw (w : Word 60) (hc : Centralizer60 w) :
    (∀ i : Fin 30, dot (chRawXMask i) w.z = false) ∧
    (∀ i : Fin 30, dot (chRawZMask i) w.x = false) := by
  have hx_span : ∀ (l : List (Fin 29)) (c : Fin 29 → Bool),
      dot (spanFoldG rrefXMask l c) w.z = false := by
    intro l c; induction l with
    | nil => exact dot_zero_left _
    | cons k rest ih =>
      change dot (BinarySign.xor (condMask (c k) (rrefXMask k)) (spanFoldG rrefXMask rest c)) w.z = false
      rw [dot_left, dot_condMask_left, hc.1 k, ih]; simp
  have hz_span : ∀ (l : List (Fin 29)) (c : Fin 29 → Bool),
      dot (spanFoldG rrefZMask l c) w.x = false := by
    intro l c; induction l with
    | nil => exact dot_zero_left _
    | cons k rest ih =>
      change dot (BinarySign.xor (condMask (c k) (rrefZMask k)) (spanFoldG rrefZMask rest c)) w.x = false
      rw [dot_left, dot_condMask_left, hc.2 k, ih]; simp
  refine ⟨fun i => ?_, fun i => ?_⟩
  · have hi := (inCodeX_iff (chRawXMask i)).mp (all_30_defining_checks_in_code.1 i)
    rw [hi]; exact hx_span rrefList29 _
  · have hi := (inCodeZ_iff (chRawZMask i)).mp (all_30_defining_checks_in_code.2 i)
    rw [hi]; exact hz_span rrefList29 _

theorem carbon_helix_exact_distance_12 :
    (Centralizer60 logX0_60 ∧ ¬ modStab60 logX0_60 (Iw 60) ∧ sympWeight60 logX0_60 = 12) ∧
    (∀ w : Word 60, Centralizer60 w → ¬ (inCodeX w.x = true ∧ inCodeZ w.z = true) →
      sympWeight60 w ≥ 12) := by
  have hlog_cent : Centralizer60 logX0_60 ∧ ¬ modStab60 logX0_60 (Iw 60) ∧ sympWeight60 logX0_60 = 12 := by
    refine ⟨⟨?_, ?_⟩, by decide, by rw [show sympWeight60 logX0_60 = flatFin60.countP (fun i => logX0_60.x i || logX0_60.z i) by rw [flatFin60_eq]; rfl]; decide⟩
    · apply forall_fin29_of_flat
      have : flatFin29.all (fun k => !(dotList flatFin60 (rrefXMask k) logX0_60.z)) = true := by decide
      rw [List.all_eq_true] at this ⊢
      intro k hk; simp only [dot60_eq_flat, decide_eq_true_eq]; simpa using this k hk
    · apply forall_fin29_of_flat
      have : flatFin29.all (fun k => !(dotList flatFin60 (rrefZMask k) logX0_60.x)) = true := by decide
      rw [List.all_eq_true] at this ⊢
      intro k hk; simp only [dot60_eq_flat, decide_eq_true_eq]; simpa using this k hk
  refine ⟨hlog_cent, ?_⟩
  intro w hc hnotstab
  have hraw := centralizer60_comm_all_raw w hc
  -- Inner check commutation on each block b : Fin 5
  have hinner_z_eq : ∀ (b : Fin 5) (j : Fin 5),
      embed12 b (c12ZCheck j) = chRawZMask ⟨5 * b.val + j.val, by omega⟩ := by
    have hb : flatFin5.all (fun b => flatFin5.all (fun j => flatFin60.all (fun i =>
        embed12 b (c12ZCheck j) i == chRawZMask ⟨5 * b.val + j.val, by omega⟩ i))) = true := by decide
    intro b j; funext i
    rw [flatFin5_eq, List.all_eq_true] at hb
    have h1 := hb b (List.mem_finRange b)
    rw [List.all_eq_true] at h1
    have h2 := h1 j (List.mem_finRange j)
    rw [flatFin60_eq, List.all_eq_true] at h2
    exact beq_iff_eq.mp (h2 i (List.mem_finRange i))
  have hinner_x_eq : ∀ (b : Fin 5) (j : Fin 5),
      embed12 b (c12XCheck j) = chRawXMask ⟨5 * b.val + j.val, by omega⟩ := by
    have hb : flatFin5.all (fun b => flatFin5.all (fun j => flatFin60.all (fun i =>
        embed12 b (c12XCheck j) i == chRawXMask ⟨5 * b.val + j.val, by omega⟩ i))) = true := by decide
    intro b j; funext i
    rw [flatFin5_eq, List.all_eq_true] at hb
    have h1 := hb b (List.mem_finRange b)
    rw [List.all_eq_true] at h1
    have h2 := h1 j (List.mem_finRange j)
    rw [flatFin60_eq, List.all_eq_true] at h2
    exact beq_iff_eq.mp (h2 i (List.mem_finRange i))
  have hcomm_bx : ∀ (b : Fin 5) (j : Fin 5), dot (c12ZCheck j) (slice12 w.x b) = false := by
    intro b j; rw [← dot_embed12_slice12, hinner_z_eq]; exact hraw.2 _
  have hcomm_bz : ∀ (b : Fin 5) (j : Fin 5), dot (c12XCheck j) (slice12 w.z b) = false := by
    intro b j; rw [← dot_embed12_slice12, hinner_x_eq]; exact hraw.1 _
  -- Outer check commutation for extractOuterX w.x and extractOuterZ w.z
  have houter_z_decomp : ∀ j : Fin 5,
      chRawZMask ⟨25 + j.val, by omega⟩ = liftOuterZMask (t10ZCheck j) := by
    have hb : flatFin5.all (fun j => flatFin60.all (fun i =>
        chRawZMask ⟨25 + j.val, by omega⟩ i == liftOuterZMask (t10ZCheck j) i)) = true := by decide
    intro j; funext i
    rw [flatFin5_eq, List.all_eq_true] at hb
    have h1 := hb j (List.mem_finRange j)
    rw [flatFin60_eq, List.all_eq_true] at h1
    exact beq_iff_eq.mp (h1 i (List.mem_finRange i))
  have houter_x_decomp : ∀ j : Fin 5,
      chRawXMask ⟨25 + j.val, by omega⟩ = liftOuterXMask (t10XCheck j) := by
    have hb : flatFin5.all (fun j => flatFin60.all (fun i =>
        chRawXMask ⟨25 + j.val, by omega⟩ i == liftOuterXMask (t10XCheck j) i)) = true := by decide
    intro j; funext i
    rw [flatFin5_eq, List.all_eq_true] at hb
    have h1 := hb j (List.mem_finRange j)
    rw [flatFin60_eq, List.all_eq_true] at h1
    exact beq_iff_eq.mp (h1 i (List.mem_finRange i))
  have hperm10 : ∀ (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 : Bool),
      (a0 ^^ (a5 ^^ (a1 ^^ (a6 ^^ (a2 ^^ (a7 ^^ (a3 ^^ (a8 ^^ (a4 ^^ a9))))))))) =
      (a0 ^^ (a1 ^^ (a2 ^^ (a3 ^^ (a4 ^^ (a5 ^^ (a6 ^^ (a7 ^^ (a8 ^^ a9))))))))) := by decide
  have hdot10 : ∀ (u v : Mask 10),
      dot u v = ((u 0 && v 0) ^^ ((u 1 && v 1) ^^ ((u 2 && v 2) ^^ ((u 3 && v 3) ^^ ((u 4 && v 4) ^^
                 ((u 5 && v 5) ^^ ((u 6 && v 6) ^^ ((u 7 && v 7) ^^ ((u 8 && v 8) ^^ (u 9 && v 9)))))))))) := by
    intro u v
    dsimp only [dot, crossing_eq_and]
    simp only [Bool.xor_false]
    rfl
  have hdot_liftZ : ∀ (oz : Mask 10), dot (liftOuterZMask oz) w.x = dot oz (extractOuterX w.x) := by
    intro oz
    dsimp only [liftOuterZMask, spanFoldG, outerPairOrder, outerBasisZ, List.foldr]
    simp only [↓reduceDIte, dot_left, dot_condMask_left, dot_embed12_slice12, dot_zero_left, Bool.xor_false]
    rw [hdot10 oz (extractOuterX w.x)]
    dsimp only [extractOuterX]
    simp only [↓reduceDIte]
    exact hperm10 _ _ _ _ _ _ _ _ _ _
  have hdot_liftX : ∀ (ox : Mask 10), dot (liftOuterXMask ox) w.z = dot ox (extractOuterZ w.z) := by
    intro ox
    dsimp only [liftOuterXMask, spanFoldG, outerPairOrder, outerBasisX, List.foldr]
    simp only [↓reduceDIte, dot_left, dot_condMask_left, dot_embed12_slice12, dot_zero_left, Bool.xor_false]
    rw [hdot10 ox (extractOuterZ w.z)]
    dsimp only [extractOuterZ]
    simp only [↓reduceDIte]
    exact hperm10 _ _ _ _ _ _ _ _ _ _
  have hcomm_ox : ∀ j : Fin 5, dot (t10ZCheck j) (extractOuterX w.x) = false := by
    intro j; rw [← hdot_liftZ, ← houter_z_decomp]; exact hraw.2 _
  have hcomm_oz : ∀ j : Fin 5, dot (t10XCheck j) (extractOuterZ w.z) = false := by
    intro j; rw [← hdot_liftX, ← houter_x_decomp]; exact hraw.1 _
  -- Check whether inCodeX w.x = false or inCodeZ w.z = false!
  by_cases hwx : inCodeX w.x = true
  · have hwz : inCodeZ w.z = false := by
      cases h : inCodeZ w.z
      · rfl
      · exfalso; exact hnotstab ⟨hwx, h⟩
    rcases t10_z_centralizer_dichotomy (extractOuterZ w.z) hcomm_oz with hinZ | hactZ
    · -- Show hinZ implies inCodeZ w.z = true, contradicting hwz!
      exfalso
      have hresZ : ∀ b : Fin 5,
          inCodeZ (embed12 b (BinarySign.xor (slice12 w.z b)
            (BinarySign.xor (condMask (dot c12LogX0 (slice12 w.z b)) c12LogZ0)
                            (condMask (dot c12LogX1 (slice12 w.z b)) c12LogZ1)))) = true :=
        fun b => embed12_inC12Z_inCodeZ b _ (c12_z_centralizer_dichotomy _ (hcomm_bz b)).1
      have hwz_eq : w.z = BinarySign.xor
          (BinarySign.xor (embed12 0 (BinarySign.xor (slice12 w.z 0) (BinarySign.xor (condMask (dot c12LogX0 (slice12 w.z 0)) c12LogZ0) (condMask (dot c12LogX1 (slice12 w.z 0)) c12LogZ1))))
          (BinarySign.xor (embed12 1 (BinarySign.xor (slice12 w.z 1) (BinarySign.xor (condMask (dot c12LogX0 (slice12 w.z 1)) c12LogZ0) (condMask (dot c12LogX1 (slice12 w.z 1)) c12LogZ1))))
          (BinarySign.xor (embed12 2 (BinarySign.xor (slice12 w.z 2) (BinarySign.xor (condMask (dot c12LogX0 (slice12 w.z 2)) c12LogZ0) (condMask (dot c12LogX1 (slice12 w.z 2)) c12LogZ1))))
          (BinarySign.xor (embed12 3 (BinarySign.xor (slice12 w.z 3) (BinarySign.xor (condMask (dot c12LogX0 (slice12 w.z 3)) c12LogZ0) (condMask (dot c12LogX1 (slice12 w.z 3)) c12LogZ1))))
                          (embed12 4 (BinarySign.xor (slice12 w.z 4) (BinarySign.xor (condMask (dot c12LogX0 (slice12 w.z 4)) c12LogZ0) (condMask (dot c12LogX1 (slice12 w.z 4)) c12LogZ1))))))))
          (liftOuterZMask (extractOuterZ w.z)) := by
        conv => lhs; rw [mask60_eq_sum_blocks w.z]
        funext i
        dsimp only [liftOuterZMask, spanFoldG, outerPairOrder, outerBasisZ, extractOuterZ, List.foldr, BinarySign.xor]
        simp only [↓reduceDIte, embed12_xor, embed12_condMask, BinarySign.xor, zeroMask]
        have hb0 : ∀ (a l : Bool), (a ^^ l) ^^ l = a := by intro a l; cases a <;> cases l <;> rfl
        -- Direct boolean ring identity on the 15 bits at index i!
        generalize embed12 0 (slice12 w.z 0) i = s0
        generalize embed12 1 (slice12 w.z 1) i = s1
        generalize embed12 2 (slice12 w.z 2) i = s2
        generalize embed12 3 (slice12 w.z 3) i = s3
        generalize embed12 4 (slice12 w.z 4) i = s4
        generalize condMask (dot c12LogX0 (slice12 w.z 0)) (embed12 0 c12LogZ0) i = p0
        generalize condMask (dot c12LogX1 (slice12 w.z 0)) (embed12 0 c12LogZ1) i = q0
        generalize condMask (dot c12LogX0 (slice12 w.z 1)) (embed12 1 c12LogZ0) i = p1
        generalize condMask (dot c12LogX1 (slice12 w.z 1)) (embed12 1 c12LogZ1) i = q1
        generalize condMask (dot c12LogX0 (slice12 w.z 2)) (embed12 2 c12LogZ0) i = p2
        generalize condMask (dot c12LogX1 (slice12 w.z 2)) (embed12 2 c12LogZ1) i = q2
        generalize condMask (dot c12LogX0 (slice12 w.z 3)) (embed12 3 c12LogZ0) i = p3
        generalize condMask (dot c12LogX1 (slice12 w.z 3)) (embed12 3 c12LogZ1) i = q3
        generalize condMask (dot c12LogX0 (slice12 w.z 4)) (embed12 4 c12LogZ0) i = p4
        generalize condMask (dot c12LogX1 (slice12 w.z 4)) (embed12 4 c12LogZ1) i = q4
        have hxor_pair : ∀ (x a b : Bool), (x ^^ (a ^^ b)) = ((x ^^ a) ^^ b) := by
          intro x a b; cases x <;> cases a <;> cases b <;> rfl
        -- Cancel each block's (p_k ^^ q_k) with its copy in liftOuterZMask!
        have h5 : ∀ (s0 s1 s2 s3 s4 u0 u1 u2 u3 u4 : Bool),
            s0 ^^ (s1 ^^ (s2 ^^ (s3 ^^ s4))) =
            ((s0 ^^ u0) ^^ ((s1 ^^ u1) ^^ ((s2 ^^ u2) ^^ ((s3 ^^ u3) ^^ (s4 ^^ u4))))) ^^
            (u0 ^^ (u1 ^^ (u2 ^^ (u3 ^^ u4)))) := by decide
        have hgrp : ∀ (a b c : Bool), (a ^^ (b ^^ c)) = ((a ^^ b) ^^ c) := by decide
        simp only [Bool.xor_false]
        rw [← hgrp p0 q0, ← hgrp p1 q1, ← hgrp p2 q2, ← hgrp p3 q3]
        exact h5 s0 s1 s2 s3 s4 (p0 ^^ q0) (p1 ^^ q1) (p2 ^^ q2) (p3 ^^ q3) (p4 ^^ q4)
      have hin_all : inCodeZ w.z = true := by
        rw [hwz_eq]
        exact inCodeZ_xor
          (inCodeZ_xor (hresZ 0) (inCodeZ_xor (hresZ 1) (inCodeZ_xor (hresZ 2) (inCodeZ_xor (hresZ 3) (hresZ 4)))))
          (liftOuterZ_inCodeZ_of_inT10Z _ hinZ)
      rw [hwz] at hin_all; contradiction
    · rw [sympWeight60_eq_sum_blocks]
      have hb (b : Fin 5) :
          (extractOuterZ w.z ⟨b.val, by omega⟩ || extractOuterZ w.z ⟨b.val + 5, by omega⟩) = true →
          blockSympWeight12 w b ≥ 4 := by
        intro hact
        have hw4 := (c12_z_centralizer_dichotomy _ (hcomm_bz b)).2
        have heq_act : (extractOuterZ w.z ⟨b.val, by omega⟩ || extractOuterZ w.z ⟨b.val + 5, by omega⟩) =
            (dot c12LogX0 (slice12 w.z b) || dot c12LogX1 (slice12 w.z b)) := by
          dsimp [extractOuterZ]
          have hlt : b.val < 5 := b.isLt
          have hge : ¬ (b.val + 5 < 5) := by omega
          have hsub : (⟨b.val + 5 - 5, by omega⟩ : Fin 5) = b := Fin.ext (by dsimp; omega)
          simp [hlt, hge, hsub]
        rw [heq_act] at hact
        have := hw4 hact
        have := blockSympWeight_ge_z w b
        omega
      exact sum5_ge_12_of_count3 _ _ _ _ _ _ _ _ _ _ (hb 0) (hb 1) (hb 2) (hb 3) (hb 4) hactZ
  · rcases t10_x_centralizer_dichotomy (extractOuterX w.x) hcomm_ox with hinX | hactX
    · exfalso; apply hwx
      have hresX : ∀ b : Fin 5,
          inCodeX (embed12 b (BinarySign.xor (slice12 w.x b)
            (BinarySign.xor (condMask (dot c12LogZ0 (slice12 w.x b)) c12LogX0)
                            (condMask (dot c12LogZ1 (slice12 w.x b)) c12LogX1)))) = true :=
        fun b => embed12_inC12X_inCodeX b _ (c12_x_centralizer_dichotomy _ (hcomm_bx b)).1
      have hwx_eq : w.x = BinarySign.xor
          (BinarySign.xor (embed12 0 (BinarySign.xor (slice12 w.x 0) (BinarySign.xor (condMask (dot c12LogZ0 (slice12 w.x 0)) c12LogX0) (condMask (dot c12LogZ1 (slice12 w.x 0)) c12LogX1))))
          (BinarySign.xor (embed12 1 (BinarySign.xor (slice12 w.x 1) (BinarySign.xor (condMask (dot c12LogZ0 (slice12 w.x 1)) c12LogX0) (condMask (dot c12LogZ1 (slice12 w.x 1)) c12LogX1))))
          (BinarySign.xor (embed12 2 (BinarySign.xor (slice12 w.x 2) (BinarySign.xor (condMask (dot c12LogZ0 (slice12 w.x 2)) c12LogX0) (condMask (dot c12LogZ1 (slice12 w.x 2)) c12LogX1))))
          (BinarySign.xor (embed12 3 (BinarySign.xor (slice12 w.x 3) (BinarySign.xor (condMask (dot c12LogZ0 (slice12 w.x 3)) c12LogX0) (condMask (dot c12LogZ1 (slice12 w.x 3)) c12LogX1))))
                          (embed12 4 (BinarySign.xor (slice12 w.x 4) (BinarySign.xor (condMask (dot c12LogZ0 (slice12 w.x 4)) c12LogX0) (condMask (dot c12LogZ1 (slice12 w.x 4)) c12LogX1))))))))
          (liftOuterXMask (extractOuterX w.x)) := by
        conv => lhs; rw [mask60_eq_sum_blocks w.x]
        funext i
        dsimp only [liftOuterXMask, spanFoldG, outerPairOrder, outerBasisX, extractOuterX, List.foldr, BinarySign.xor]
        simp only [↓reduceDIte, embed12_xor, embed12_condMask, BinarySign.xor, zeroMask]
        generalize embed12 0 (slice12 w.x 0) i = s0
        generalize embed12 1 (slice12 w.x 1) i = s1
        generalize embed12 2 (slice12 w.x 2) i = s2
        generalize embed12 3 (slice12 w.x 3) i = s3
        generalize embed12 4 (slice12 w.x 4) i = s4
        generalize condMask (dot c12LogZ0 (slice12 w.x 0)) (embed12 0 c12LogX0) i = p0
        generalize condMask (dot c12LogZ1 (slice12 w.x 0)) (embed12 0 c12LogX1) i = q0
        generalize condMask (dot c12LogZ0 (slice12 w.x 1)) (embed12 1 c12LogX0) i = p1
        generalize condMask (dot c12LogZ1 (slice12 w.x 1)) (embed12 1 c12LogX1) i = q1
        generalize condMask (dot c12LogZ0 (slice12 w.x 2)) (embed12 2 c12LogX0) i = p2
        generalize condMask (dot c12LogZ1 (slice12 w.x 2)) (embed12 2 c12LogX1) i = q2
        generalize condMask (dot c12LogZ0 (slice12 w.x 3)) (embed12 3 c12LogX0) i = p3
        generalize condMask (dot c12LogZ1 (slice12 w.x 3)) (embed12 3 c12LogX1) i = q3
        generalize condMask (dot c12LogZ0 (slice12 w.x 4)) (embed12 4 c12LogX0) i = p4
        generalize condMask (dot c12LogZ1 (slice12 w.x 4)) (embed12 4 c12LogX1) i = q4
        have h5 : ∀ (s0 s1 s2 s3 s4 u0 u1 u2 u3 u4 : Bool),
            s0 ^^ (s1 ^^ (s2 ^^ (s3 ^^ s4))) =
            ((s0 ^^ u0) ^^ ((s1 ^^ u1) ^^ ((s2 ^^ u2) ^^ ((s3 ^^ u3) ^^ (s4 ^^ u4))))) ^^
            (u0 ^^ (u1 ^^ (u2 ^^ (u3 ^^ u4)))) := by decide
        have hgrp : ∀ (a b c : Bool), (a ^^ (b ^^ c)) = ((a ^^ b) ^^ c) := by decide
        simp only [Bool.xor_false]
        rw [← hgrp p0 q0, ← hgrp p1 q1, ← hgrp p2 q2, ← hgrp p3 q3]
        exact h5 s0 s1 s2 s3 s4 (p0 ^^ q0) (p1 ^^ q1) (p2 ^^ q2) (p3 ^^ q3) (p4 ^^ q4)
      rw [hwx_eq]
      exact inCodeX_xor
        (inCodeX_xor (hresX 0) (inCodeX_xor (hresX 1) (inCodeX_xor (hresX 2) (inCodeX_xor (hresX 3) (hresX 4)))))
        (liftOuterX_inCodeX_of_inT10X _ hinX)
    · rw [sympWeight60_eq_sum_blocks]
      have hb (b : Fin 5) :
          (extractOuterX w.x ⟨b.val, by omega⟩ || extractOuterX w.x ⟨b.val + 5, by omega⟩) = true →
          blockSympWeight12 w b ≥ 4 := by
        intro hact
        have hw4 := (c12_x_centralizer_dichotomy _ (hcomm_bx b)).2
        have heq_act : (extractOuterX w.x ⟨b.val, by omega⟩ || extractOuterX w.x ⟨b.val + 5, by omega⟩) =
            (dot c12LogZ0 (slice12 w.x b) || dot c12LogZ1 (slice12 w.x b)) := by
          dsimp [extractOuterX]
          have hlt : b.val < 5 := b.isLt
          have hge : ¬ (b.val + 5 < 5) := by omega
          have hsub : (⟨b.val + 5 - 5, by omega⟩ : Fin 5) = b := Fin.ext (by dsimp; omega)
          simp [hlt, hge, hsub]
        rw [heq_act] at hact
        have := hw4 hact
        have := blockSympWeight_ge_x w b
        omega
      exact sum5_ge_12_of_count3 _ _ _ _ _ _ _ _ _ _ (hb 0) (hb 1) (hb 2) (hb 3) (hb 4) hactX


/-! ## Section 5. Appendix B `(8,7)/(7,8)` Erratum & Physical 60-Qubit Gadget Verification -/


end CarbonHelixStudy
