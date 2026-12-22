import Obelisk

set_option autoImplicit false

/-!
# Exact Signed-Pauli Analysis of the `[[20, 2, 6]]` `C_4`-Helix Logical Clifford Gadgets

Standalone Lean 4.36.0 formalization connected to `Obelisk.BinarySign` (`Word`, `Word.mul`,
`compiled_action`, `grouping`) and `Obelisk.recovery_iff_constant_on_fibres`.

1. **20-Qubit Physical Stabilizer & Normalizer Verification**:
   Formalizes the `[[20, 2, 6]]` `C_4`-Helix code (`arXiv:2609.03194`, Table I), its `2^18`-element
   `+1` signed stabilizer group, its four weight-6 logical Pauli operators, and all physical
   Clifford circuits (Fig. 4 and Fig. 5c, plus the `i = 0..3` truncation check and the depth-1
   hardware-debiased circuits), proving exact stabilizer invariance and signed logical coset actions.
2. **Symplectic Fibre Collision & 4-Bit Minimum Repair**:
   Applies `Obelisk.recovery_iff_constant_on_fibres` to prove that no unsigned `Sp_4(F_2)` lookup
   compiler eliminates residual logical Paulis, and that 4 extra bits per symplectic fibre (`16`
   Pauli-frame states) are both strictly necessary and sufficient.
3. **Full `11,520` Signed Clifford Completeness, `|G_aut| = 576`, & Optimal `g_SS` Cost**:
   Proves that the 4 zero-cost physical automorphisms alone synthesize all 16 logical Paulis in
   word length `≤ 9` (`|G_aut| = 36 × 16 = 576`), and that the 5 unmodified physical gadgets
   generate all `11,520` elements of `Cl_2 / U(1)` with zero residual logical Pauli and exact
   minimal global-phase gate distribution `{0: 576, 1: 5184, 2: 5184, 3: 576}`.
-/

namespace C4HelixStudy

open Obelisk Obelisk.BinarySign

/-! ## Section 1. Algebraic helpers on `Obelisk.BinarySign.Word n` -/

def zeroMask (n : Nat) : Mask n := fun _ => false

def unitMask {n : Nat} (a : Fin n) : Mask n := fun i => decide (i = a)

def pairMask {n : Nat} (a b : Fin n) : Mask n := BinarySign.xor (unitMask a) (unitMask b)

def Iw (n : Nat) : Word n := ⟨zeroMask n, zeroMask n, 0⟩

def minusIw (n : Nat) : Word n := ⟨zeroMask n, zeroMask n, 2⟩

def bump {n : Nat} (dp : Fin 4) (w : Word n) : Word n := ⟨w.x, w.z, w.p + dp⟩

def wordInv {n : Nat} (w : Word n) : Word n :=
  ⟨w.x, w.z, -w.p - phase (dot w.z w.x)⟩

theorem extWord {n : Nat} {u v : Word n} (hx : u.x = v.x) (hz : u.z = v.z) (hp : u.p = v.p) :
    u = v := by
  cases u; cases v; simp only at hx hz hp; subst hx hz hp; rfl

theorem xor_self_mask {n : Nat} (m : Mask n) : BinarySign.xor m m = zeroMask n := by
  funext i; simp [BinarySign.xor, zeroMask]

theorem xor_zero_right {n : Nat} (m : Mask n) : BinarySign.xor m (zeroMask n) = m := by
  funext i; simp [BinarySign.xor, zeroMask]

theorem xor_zero_left {n : Nat} (m : Mask n) : BinarySign.xor (zeroMask n) m = m := by
  funext i; simp [BinarySign.xor, zeroMask]

theorem xor_comm_mask {n : Nat} (a b : Mask n) : BinarySign.xor a b = BinarySign.xor b a := by
  funext i; exact Bool.xor_comm (a i) (b i)

theorem xor_assoc_mask {n : Nat} (a b c : Mask n) :
    BinarySign.xor (BinarySign.xor a b) c = BinarySign.xor a (BinarySign.xor b c) := by
  funext i; exact xor_assoc' (a i) (b i) (c i)

theorem dot_zero_left {n : Nat} (m : Mask n) : dot (zeroMask n) m = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, zeroMask, crossing_eq_and, Bool.false_and, Bool.false_xor]
    exact ih (fun i => m i.succ)

theorem dot_zero_right {n : Nat} (m : Mask n) : dot m (zeroMask n) = false := by
  rw [dot_symm, dot_zero_left]

theorem dot_unit_right {n : Nat} (m : Mask n) (a : Fin n) : dot m (unitMask a) = m a := by
  induction n with
  | zero => exact Fin.elim0 a
  | succ n ih =>
    refine Fin.cases ?_ ?_ a
    · simp only [dot, crossing_eq_and]
      have h0 : (fun i : Fin n => unitMask (0 : Fin (n + 1)) i.succ) = zeroMask n := by
        funext i; simp [unitMask, zeroMask, Fin.succ_ne_zero]
      rw [h0, dot_zero_right, Bool.xor_false]
      simp [unitMask]
    · intro k
      simp only [dot, crossing_eq_and]
      have hhead : unitMask k.succ 0 = false := by
        simp [unitMask, Ne.symm (Fin.succ_ne_zero k)]
      have htail : (fun i : Fin n => unitMask k.succ i.succ) = unitMask k := by
        funext i; simp [unitMask, Fin.succ_inj]
      rw [hhead, Bool.and_false, Bool.false_xor, htail, ih]

theorem dot_unit_left {n : Nat} (a : Fin n) (m : Mask n) : dot (unitMask a) m = m a := by
  rw [dot_symm, dot_unit_right]

theorem mul_wordInv_right {n : Nat} (w : Word n) : Word.mul w (wordInv w) = Iw n := by
  apply extWord
  · exact xor_self_mask w.x
  · exact xor_self_mask w.z
  · simp only [Word.mul, wordInv, Iw]
    exact (by decide : ∀ (p q : Fin 4), p + (-p - q) + q = 0) w.p (phase (dot w.z w.x))

theorem mul_Iw_right {n : Nat} (w : Word n) : Word.mul w (Iw n) = w := by
  apply extWord
  · exact xor_zero_right w.x
  · exact xor_zero_right w.z
  · simp [Word.mul, Iw, dot_zero_right, phase]

theorem mul_Iw_left {n : Nat} (w : Word n) : Word.mul (Iw n) w = w := by
  apply extWord
  · exact xor_zero_left w.x
  · exact xor_zero_left w.z
  · simp [Word.mul, Iw, dot_zero_left, phase]

/-- Connection to `Obelisk.BinarySign.compiled_action` and `grouping`. -/
theorem compiled_action_chain {n : Nat} (a b c : Word n) (input : Mask n) (p : Fin 4) :
    Word.act (Word.mul (Word.mul a b) c) input p =
      Word.act a (Word.act b (Word.act c input p).1 (Word.act c input p).2).1
                 (Word.act b (Word.act c input p).1 (Word.act c input p).2).2 := by
  rw [grouping, compiled_action, compiled_action]

/-! ## Section 2. O(1)-branching physical Clifford conjugation homomorphisms on `Word n` -/

def condMask {n : Nat} (cond : Bool) (m : Mask n) : Mask n :=
  if cond then m else zeroMask n

theorem condMask_xor {n : Nat} (b1 b2 : Bool) (m : Mask n) :
    condMask (b1 ^^ b2) m = BinarySign.xor (condMask b1 m) (condMask b2 m) := by
  funext i; cases b1 <;> cases b2 <;> simp [condMask, BinarySign.xor, zeroMask]

theorem dot_condMask_right {n : Nat} (u : Mask n) (b : Bool) (m : Mask n) :
    dot u (condMask b m) = (b && dot u m) := by
  cases b <;> simp [condMask, dot_zero_right]

theorem dot_condMask_left {n : Nat} (b : Bool) (m u : Mask n) :
    dot (condMask b m) u = (b && dot m u) := by
  cases b <;> simp [condMask, dot_zero_left]

theorem dot_pairMask_self {n : Nat} (a b : Fin n) :
    dot (pairMask a b) (pairMask a b) = false := by
  unfold pairMask
  rw [dot_left, dot_unit_left, dot_unit_left]
  dsimp only [BinarySign.xor, unitMask]
  by_cases h : a = b
  · subst h; simp
  · have hba : b ≠ a := Ne.symm h
    simp [h, hba]

def swapMask {n : Nat} (a b : Fin n) (m : Mask n) : Mask n :=
  fun i => if i = a then m b else if i = b then m a else m i

theorem swapMask_eq_xor {n : Nat} (a b : Fin n) (m : Mask n) :
    swapMask a b m = BinarySign.xor m (condMask (m a ^^ m b) (pairMask a b)) := by
  funext i
  by_cases hia : i = a
  · subst hia
    by_cases hab : i = b
    · subst hab; cases h1 : m i <;> simp [swapMask, BinarySign.xor, condMask, zeroMask, h1]
    · cases h1 : m i <;> cases h2 : m b <;>
        simp [swapMask, BinarySign.xor, condMask, pairMask, unitMask, zeroMask, hab, h1, h2]
  · by_cases hib : i = b
    · subst hib
      cases h1 : m a <;> cases h2 : m i <;>
        simp [swapMask, BinarySign.xor, condMask, pairMask, unitMask, zeroMask, hia, h1, h2]
    · cases (m a ^^ m b) <;>
        simp [swapMask, BinarySign.xor, condMask, pairMask, unitMask, zeroMask, hia, hib]

theorem swapMask_xor {n : Nat} (a b : Fin n) (u v : Mask n) :
    swapMask a b (BinarySign.xor u v) = BinarySign.xor (swapMask a b u) (swapMask a b v) := by
  funext i
  by_cases hia : i = a
  · subst hia; simp [swapMask, BinarySign.xor]
  · by_cases hib : i = b
    · subst hib; simp [swapMask, BinarySign.xor, hia]
    · simp [swapMask, BinarySign.xor, hia, hib]

theorem dot_swapMask {n : Nat} (a b : Fin n) (z x : Mask n) :
    dot (swapMask a b z) (swapMask a b x) = dot z x := by
  rw [swapMask_eq_xor a b z, swapMask_eq_xor a b x]
  simp only [dot_left, dot_right, dot_condMask_left, dot_condMask_right,
    dot_pairMask_self, Bool.and_false]
  have hz : dot z (pairMask a b) = (z a ^^ z b) := by
    simp [pairMask, dot_right, dot_unit_right]
  have hx : dot (pairMask a b) x = (x a ^^ x b) := by
    simp [pairMask, dot_left, dot_unit_left]
  rw [hz, hx]
  cases (z a ^^ z b) <;> cases (x a ^^ x b) <;> cases (dot z x) <;> rfl

def wordSwap {n : Nat} (a b : Fin n) (w : Word n) : Word n :=
  ⟨swapMask a b w.x, swapMask a b w.z, w.p⟩

theorem wordSwap_mul {n : Nat} (a b : Fin n) (u v : Word n) :
    wordSwap a b (Word.mul u v) = Word.mul (wordSwap a b u) (wordSwap a b v) := by
  apply extWord
  · exact swapMask_xor a b u.x v.x
  · exact swapMask_xor a b u.z v.z
  · simp [wordSwap, Word.mul, dot_swapMask]

def wordH {n : Nat} (a : Fin n) (w : Word n) : Word n :=
  ⟨fun i => if i = a then w.z a else w.x i,
   fun i => if i = a then w.x a else w.z i,
   w.p + phase (w.x a && w.z a)⟩

theorem wordH_masks_eq {n : Nat} (a : Fin n) (w : Word n) :
    (wordH a w).x = BinarySign.xor w.x (condMask (w.x a ^^ w.z a) (unitMask a)) ∧
    (wordH a w).z = BinarySign.xor w.z (condMask (w.x a ^^ w.z a) (unitMask a)) := by
  constructor <;> (
    funext i
    by_cases h : i = a
    · subst h
      cases h1 : w.x i <;> cases h2 : w.z i <;>
        simp [wordH, BinarySign.xor, condMask, unitMask, zeroMask, h1, h2]
    · cases (w.x a ^^ w.z a) <;>
        simp [wordH, BinarySign.xor, condMask, unitMask, zeroMask, h])

theorem wordH_mul {n : Nat} (a : Fin n) (u v : Word n) :
    wordH a (Word.mul u v) = Word.mul (wordH a u) (wordH a v) := by
  apply extWord
  · funext i; dsimp only [wordH, Word.mul, BinarySign.xor]; by_cases h : i = a <;> simp [h]
  · funext i; dsimp only [wordH, Word.mul, BinarySign.xor]; by_cases h : i = a <;> simp [h]
  · simp only [Word.mul]
    rw [(wordH_masks_eq a u).2, (wordH_masks_eq a v).1]
    simp only [wordH, BinarySign.xor, dot_left, dot_right, dot_condMask_left,
      dot_condMask_right, dot_unit_left, dot_unit_right, phase_xor]
    have hself : unitMask a a = true := by simp [unitMask]
    have hcond : condMask (u.x a ^^ u.z a) (unitMask a) a = (u.x a ^^ u.z a) := by
      cases (u.x a ^^ u.z a) <;> simp [condMask, zeroMask, hself]
    rw [hcond]
    exact (by decide :
      ∀ (up vp dp : Fin 4) (ux uz vx vz : Bool),
        (up + vp + dp) + phase ((ux ^^ vx) && (uz ^^ vz)) =
        (up + phase (ux && uz)) + (vp + phase (vx && vz)) +
          ((dp + phase ((ux ^^ uz) && vx)) +
            phase ((vx ^^ vz) && (uz ^^ (ux ^^ uz)))))
      u.p v.p (phase (dot u.z v.x)) (u.x a) (u.z a) (v.x a) (v.z a)

def wordPhase1 {n : Nat} (a : Fin n) (dir : Fin 4) (w : Word n) : Word n :=
  ⟨w.x,
   fun i => if i = a then (w.z a ^^ w.x a) else w.z i,
   w.p + (if w.x a then dir else 0)⟩

def wordS {n : Nat} (a : Fin n) : Word n → Word n := wordPhase1 a 1
def wordSdg {n : Nat} (a : Fin n) : Word n → Word n := wordPhase1 a 3

theorem wordPhase1_z_eq {n : Nat} (a : Fin n) (dir : Fin 4) (w : Word n) :
    (wordPhase1 a dir w).z = BinarySign.xor w.z (condMask (w.x a) (unitMask a)) := by
  funext i
  by_cases h : i = a
  · subst h
    cases h1 : w.z i <;> cases h2 : w.x i <;>
      simp [wordPhase1, BinarySign.xor, condMask, unitMask, zeroMask, h1, h2]
  · cases h1 : w.x a <;>
      simp [wordPhase1, BinarySign.xor, condMask, unitMask, zeroMask, h, h1]

theorem wordS_mul {n : Nat} (a : Fin n) (u v : Word n) :
    wordS a (Word.mul u v) = Word.mul (wordS a u) (wordS a v) := by
  apply extWord
  · rfl
  · funext i
    dsimp only [wordS, wordPhase1, Word.mul, BinarySign.xor]
    by_cases h : i = a
    · subst h; simp only [↓reduceIte]; exact xor_shuffle _ _ _ _
    · simp [h]
  · simp only [Word.mul]
    unfold wordS
    rw [wordPhase1_z_eq a 1 u]
    simp only [wordPhase1, BinarySign.xor, dot_left, dot_condMask_left, dot_unit_left, phase_xor]
    exact (by decide :
      ∀ (up vp dp : Fin 4) (ux vx : Bool),
        (up + vp + dp) + (if (ux ^^ vx) then (1 : Fin 4) else 0) =
        (up + (if ux then 1 else 0)) + (vp + (if vx then 1 else 0)) + (dp + phase (ux && vx)))
      u.p v.p (phase (dot u.z v.x)) (u.x a) (v.x a)

theorem wordSdg_mul {n : Nat} (a : Fin n) (u v : Word n) :
    wordSdg a (Word.mul u v) = Word.mul (wordSdg a u) (wordSdg a v) := by
  apply extWord
  · rfl
  · funext i
    dsimp only [wordSdg, wordPhase1, Word.mul, BinarySign.xor]
    by_cases h : i = a
    · subst h; simp only [↓reduceIte]; exact xor_shuffle _ _ _ _
    · simp [h]
  · simp only [Word.mul]
    unfold wordSdg
    rw [wordPhase1_z_eq a 3 u]
    simp only [wordPhase1, BinarySign.xor, dot_left, dot_condMask_left, dot_unit_left, phase_xor]
    exact (by decide :
      ∀ (up vp dp : Fin 4) (ux vx : Bool),
        (up + vp + dp) + (if (ux ^^ vx) then (3 : Fin 4) else 0) =
        (up + (if ux then 3 else 0)) + (vp + (if vx then 3 else 0)) + (dp + phase (ux && vx)))
      u.p v.p (phase (dot u.z v.x)) (u.x a) (v.x a)

def wordCZ {n : Nat} (a b : Fin n) (w : Word n) : Word n :=
  ⟨w.x,
   fun i => (w.z i ^^ (if i = a then w.x b else false)) ^^ (if i = b then w.x a else false),
   w.p + phase (w.x a && w.x b)⟩

theorem wordCZ_z_eq {n : Nat} (a b : Fin n) (w : Word n) :
    (wordCZ a b w).z =
      BinarySign.xor w.z (BinarySign.xor (condMask (w.x b) (unitMask a)) (condMask (w.x a) (unitMask b))) := by
  funext i
  have hite (P : Prop) [Decidable P] (x : Bool) : (if P then x else false) = (decide P && x) := by
    by_cases h : P <;> simp [h]
  have hcond (c : Bool) (m : Mask n) (j : Fin n) : condMask c m j = (c && m j) := by
    cases c <;> rfl
  dsimp only [wordCZ, BinarySign.xor, unitMask]
  rw [hite (i = a), hite (i = b), hcond, hcond]
  exact (by decide : ∀ (zi xa xb da db : Bool),
    ((zi ^^ (da && xb)) ^^ (db && xa)) = (zi ^^ ((xb && da) ^^ (xa && db))))
    (w.z i) (w.x a) (w.x b) (decide (i = a)) (decide (i = b))

theorem wordCZ_mul {n : Nat} (a b : Fin n) (u v : Word n) :
    wordCZ a b (Word.mul u v) = Word.mul (wordCZ a b u) (wordCZ a b v) := by
  apply extWord
  · rfl
  · rw [wordCZ_z_eq, show (Word.mul (wordCZ a b u) (wordCZ a b v)).z =
        BinarySign.xor (wordCZ a b u).z (wordCZ a b v).z from rfl,
        wordCZ_z_eq, wordCZ_z_eq]
    rw [show (Word.mul u v).x b = (u.x b ^^ v.x b) from rfl,
        show (Word.mul u v).x a = (u.x a ^^ v.x a) from rfl,
        condMask_xor, condMask_xor]
    funext i
    simp only [Word.mul, BinarySign.xor]
    cases (u.z i) <;> cases (v.z i) <;>
      cases (condMask (u.x b) (unitMask a) i) <;>
      cases (condMask (v.x b) (unitMask a) i) <;>
      cases (condMask (u.x a) (unitMask b) i) <;>
      cases (condMask (v.x a) (unitMask b) i) <;> rfl
  · simp only [Word.mul]
    rw [wordCZ_z_eq a b u]
    simp only [wordCZ, BinarySign.xor, dot_left, dot_condMask_left, dot_unit_left, phase_xor]
    exact (by decide :
      ∀ (up vp dp : Fin 4) (ua ub va vb : Bool),
        (up + vp + dp) + phase ((ua ^^ va) && (ub ^^ vb)) =
        (up + phase (ua && ub)) + (vp + phase (va && vb)) +
          (dp + (phase (ub && va) + phase (ua && vb))))
      u.p v.p (phase (dot u.z v.x)) (u.x a) (u.x b) (v.x a) (v.x b)

inductive ElemGate20 where
  | swap (a b : Fin 20)
  | h (a : Fin 20)
  | s (a : Fin 20)
  | sdg (a : Fin 20)
  | cz (a b : Fin 20)

def applyElem20 : ElemGate20 → Word 20 → Word 20
  | .swap a b => wordSwap a b
  | .h a => wordH a
  | .s a => wordS a
  | .sdg a => wordSdg a
  | .cz a b => wordCZ a b

def applyCircuit20 (circ : List ElemGate20) (w : Word 20) : Word 20 :=
  circ.foldl (fun acc g => applyElem20 g acc) w

theorem applyElem20_mul (g : ElemGate20) (u v : Word 20) :
    applyElem20 g (Word.mul u v) = Word.mul (applyElem20 g u) (applyElem20 g v) := by
  cases g with
  | swap a b => exact wordSwap_mul a b u v
  | h a => exact wordH_mul a u v
  | s a => exact wordS_mul a u v
  | sdg a => exact wordSdg_mul a u v
  | cz a b => exact wordCZ_mul a b u v

theorem applyCircuit20_mul (circ : List ElemGate20) (u v : Word 20) :
    applyCircuit20 circ (Word.mul u v) = Word.mul (applyCircuit20 circ u) (applyCircuit20 circ v) := by
  induction circ generalizing u v with
  | nil => rfl
  | cons g rest ih =>
    simp only [applyCircuit20, List.foldl_cons]
    rw [applyElem20_mul]
    exact ih (applyElem20 g u) (applyElem20 g v)

/-! ## Section 3. The `[[20, 2, 6]]` `C_4`-Helix Code (`arXiv:2609.03194`, Table I) -/

def memNatList : Nat → List Nat → Bool
  | _, [] => false
  | x, y :: ys => (x == y) || memNatList x ys

def maskOfList (qs : List Nat) : Mask 20 :=
  fun i => memNatList i.val qs

def tableISupports : Fin 10 → List Nat
  | 0 => [0, 1, 2, 3]
  | 1 => [4, 5, 6, 7]
  | 2 => [8, 9, 10, 11]
  | 3 => [12, 13, 14, 15]
  | 4 => [16, 17, 18, 19]
  | 5 => [0, 3, 6, 7, 10, 11, 12, 15]
  | 6 => [4, 7, 8, 9, 14, 15, 16, 19]
  | 7 => [1, 2, 8, 11, 12, 13, 18, 19]
  | 8 => [2, 3, 5, 6, 13, 14, 16, 17]
  | 9 => [0, 1, 4, 5, 9, 10, 17, 18]

def tableIMask (i : Fin 10) : Mask 20 := maskOfList (tableISupports i)

def rrefSupports : Fin 9 → List Nat
  | 0 => [0, 3, 9, 10, 14, 15, 18, 19]
  | 1 => [1, 3, 9, 11, 13, 14, 17, 18]
  | 2 => [2, 3, 10, 11, 13, 15, 17, 19]
  | 3 => [4, 7, 10, 11, 14, 15, 17, 18]
  | 4 => [5, 7, 9, 10, 13, 14, 17, 19]
  | 5 => [6, 7, 9, 11, 13, 15, 18, 19]
  | 6 => [8, 9, 10, 11]
  | 7 => [12, 13, 14, 15]
  | 8 => [16, 17, 18, 19]

def rrefMask (k : Fin 9) : Mask 20 := maskOfList (rrefSupports k)

def rrefPivot : Fin 9 → Fin 20
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 8 | 7 => 12 | 8 => 16

def rrefList : List (Fin 9) := [0, 1, 2, 3, 4, 5, 6, 7, 8]

def spanFold (l : List (Fin 9)) (c : Fin 9 → Bool) : Mask 20 :=
  l.foldr (fun k acc => BinarySign.xor (condMask (c k) (rrefMask k)) acc) (zeroMask 20)

def spanMap (c : Fin 9 → Bool) : Mask 20 := spanFold rrefList c

def projCoeffs (m : Mask 20) : Fin 9 → Bool :=
  fun k => m (rrefPivot k)

def inCodeMask (m : Mask 20) : Bool :=
  decide (∀ i : Fin 20, m i = spanMap (projCoeffs m) i)

theorem inCodeMask_iff (m : Mask 20) :
    inCodeMask m = true ↔ m = spanMap (projCoeffs m) := by
  unfold inCodeMask
  rw [decide_eq_true_eq]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

theorem rref_pivot_orth : ∀ j k : Fin 9, rrefMask j (rrefPivot k) = decide (j = k) := by
  decide

theorem projCoeffs_spanMap (c : Fin 9 → Bool) : projCoeffs (spanMap c) = c := by
  funext k
  have hk : ∀ j : Fin 9, (condMask (c j) (rrefMask j)) (rrefPivot k) = (c j && decide (j = k)) := by
    intro j; rw [← rref_pivot_orth j k]; cases (c j) <;> rfl
  dsimp only [projCoeffs, spanMap, spanFold, rrefList, List.foldr, BinarySign.xor, zeroMask]
  rw [hk 0, hk 1, hk 2, hk 3, hk 4, hk 5, hk 6, hk 7, hk 8]
  clear hk
  cases h0 : k.val with
  | zero => have hk0 : k = 0 := Fin.ext h0; subst hk0; simp
  | succ n0 =>
    cases n0 with
    | zero => have hk1 : k = 1 := Fin.ext h0; subst hk1; simp
    | succ n1 =>
      cases n1 with
      | zero => have hk2 : k = 2 := Fin.ext h0; subst hk2; simp
      | succ n2 =>
        cases n2 with
        | zero => have hk3 : k = 3 := Fin.ext h0; subst hk3; simp
        | succ n3 =>
          cases n3 with
          | zero => have hk4 : k = 4 := Fin.ext h0; subst hk4; simp
          | succ n4 =>
            cases n4 with
            | zero => have hk5 : k = 5 := Fin.ext h0; subst hk5; simp
            | succ n5 =>
              cases n5 with
              | zero => have hk6 : k = 6 := Fin.ext h0; subst hk6; simp
              | succ n6 =>
                cases n6 with
                | zero => have hk7 : k = 7 := Fin.ext h0; subst hk7; simp
                | succ n7 =>
                  have hk8 : k = 8 := Fin.ext (by have := k.isLt; omega)
                  subst hk8; simp

theorem spanMap_injective : Function.Injective spanMap := by
  intro c1 c2 h
  rw [← projCoeffs_spanMap c1, ← projCoeffs_spanMap c2, h]

theorem spanMap_inCodeMask (c : Fin 9 → Bool) : inCodeMask (spanMap c) = true := by
  rw [inCodeMask_iff, projCoeffs_spanMap]

theorem spanFold_zero (l : List (Fin 9)) : spanFold l (fun _ => false) = zeroMask 20 := by
  induction l with
  | nil => rfl
  | cons k rest ih =>
    change BinarySign.xor (zeroMask 20) (spanFold rest (fun _ => false)) = zeroMask 20
    rw [ih, xor_zero_left]

theorem spanMap_zero : spanMap (fun _ => false) = zeroMask 20 := spanFold_zero rrefList

theorem spanFold_xor (l : List (Fin 9)) (c1 c2 : Fin 9 → Bool) :
    spanFold l (fun k => c1 k ^^ c2 k) = BinarySign.xor (spanFold l c1) (spanFold l c2) := by
  induction l with
  | nil =>
    change zeroMask 20 = BinarySign.xor (zeroMask 20) (zeroMask 20)
    exact (xor_zero_left _).symm
  | cons k rest ih =>
    change BinarySign.xor (condMask (c1 k ^^ c2 k) (rrefMask k)) (spanFold rest (fun j => c1 j ^^ c2 j)) =
      BinarySign.xor (BinarySign.xor (condMask (c1 k) (rrefMask k)) (spanFold rest c1))
                     (BinarySign.xor (condMask (c2 k) (rrefMask k)) (spanFold rest c2))
    rw [condMask_xor, ih]
    funext i; simp only [BinarySign.xor]; exact xor_shuffle _ _ _ _

theorem spanMap_xor (c1 c2 : Fin 9 → Bool) :
    spanMap (fun k => c1 k ^^ c2 k) = BinarySign.xor (spanMap c1) (spanMap c2) :=
  spanFold_xor rrefList c1 c2

theorem inCodeMask_zero : inCodeMask (zeroMask 20) = true := by
  rw [← spanMap_zero]; exact spanMap_inCodeMask _

theorem inCodeMask_xor {u v : Mask 20} (hu : inCodeMask u = true) (hv : inCodeMask v = true) :
    inCodeMask (BinarySign.xor u v) = true := by
  rw [inCodeMask_iff] at hu hv
  rw [hu, hv, ← spanMap_xor]
  exact spanMap_inCodeMask _

set_option maxHeartbeats 800000 in
theorem tableI_all_inCodeMask : ∀ i : Fin 10, inCodeMask (tableIMask i) = true := by
  decide

set_option maxHeartbeats 800000 in
theorem rref_basis_orthogonal : ∀ j k : Fin 9, dot (rrefMask j) (rrefMask k) = false := by
  decide

theorem dot_rref_spanFold (j : Fin 9) (l : List (Fin 9)) (c : Fin 9 → Bool) :
    dot (rrefMask j) (spanFold l c) = false := by
  induction l with
  | nil => exact dot_zero_right _
  | cons k rest ih =>
    change dot (rrefMask j) (BinarySign.xor (condMask (c k) (rrefMask k)) (spanFold rest c)) = false
    rw [dot_right, dot_condMask_right, rref_basis_orthogonal j k, ih]
    simp

theorem dot_spanFold_spanFold (l1 l2 : List (Fin 9)) (c1 c2 : Fin 9 → Bool) :
    dot (spanFold l1 c1) (spanFold l2 c2) = false := by
  induction l1 with
  | nil => exact dot_zero_left _
  | cons j rest ih =>
    change dot (BinarySign.xor (condMask (c1 j) (rrefMask j)) (spanFold rest c1)) (spanFold l2 c2) = false
    rw [dot_left, dot_condMask_left, dot_rref_spanFold j l2 c2, ih]
    simp

theorem code_self_orthogonal {u v : Mask 20}
    (hu : inCodeMask u = true) (hv : inCodeMask v = true) :
    dot u v = false := by
  rw [inCodeMask_iff] at hu hv
  rw [hu, hv]
  exact dot_spanFold_spanFold rrefList rrefList _ _

def Stab20 (w : Word 20) : Prop :=
  inCodeMask w.x = true ∧ inCodeMask w.z = true ∧ w.p = 0

instance (w : Word 20) : Decidable (Stab20 w) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem stab20_id : Stab20 (Iw 20) :=
  ⟨inCodeMask_zero, inCodeMask_zero, rfl⟩

theorem stab20_minus_id_false : ¬ Stab20 (minusIw 20) := by
  rintro ⟨_, _, hp⟩; exact (by decide : (2 : Fin 4) ≠ 0) hp

theorem stab20_mul {u v : Word 20} (hu : Stab20 u) (hv : Stab20 v) :
    Stab20 (Word.mul u v) := by
  rcases hu with ⟨ux, uz, up⟩
  rcases hv with ⟨vx, vz, vp⟩
  refine ⟨inCodeMask_xor ux vx, inCodeMask_xor uz vz, ?_⟩
  simp only [Word.mul, up, vp, code_self_orthogonal uz vx, phase]
  decide

def xStabBasis (k : Fin 9) : Word 20 := ⟨rrefMask k, zeroMask 20, 0⟩
def zStabBasis (k : Fin 9) : Word 20 := ⟨zeroMask 20, rrefMask k, 0⟩

def xWordFold (l : List (Fin 9)) (c : Fin 9 → Bool) : Word 20 :=
  l.foldr (fun k acc => Word.mul (if c k then xStabBasis k else Iw 20) acc) (Iw 20)

def zWordFold (l : List (Fin 9)) (c : Fin 9 → Bool) : Word 20 :=
  l.foldr (fun k acc => Word.mul (if c k then zStabBasis k else Iw 20) acc) (Iw 20)

theorem xWordFold_eq (l : List (Fin 9)) (c : Fin 9 → Bool) :
    xWordFold l c = ⟨spanFold l c, zeroMask 20, 0⟩ := by
  induction l with
  | nil => rfl
  | cons k rest ih =>
    change Word.mul (if c k then xStabBasis k else Iw 20) (xWordFold rest c) =
      ⟨BinarySign.xor (condMask (c k) (rrefMask k)) (spanFold rest c), zeroMask 20, 0⟩
    rw [ih]
    cases (c k)
    · simp only [Bool.false_eq_true, ↓reduceIte, mul_Iw_left, condMask, xor_zero_left]
    · simp only [↓reduceIte, condMask]
      apply extWord
      · rfl
      · change BinarySign.xor (zeroMask 20) (zeroMask 20) = zeroMask 20
        exact xor_zero_left _
      · simp [Word.mul, xStabBasis, dot_zero_left, phase]

theorem zWordFold_eq (l : List (Fin 9)) (c : Fin 9 → Bool) :
    zWordFold l c = ⟨zeroMask 20, spanFold l c, 0⟩ := by
  induction l with
  | nil => rfl
  | cons k rest ih =>
    change Word.mul (if c k then zStabBasis k else Iw 20) (zWordFold rest c) =
      ⟨zeroMask 20, BinarySign.xor (condMask (c k) (rrefMask k)) (spanFold rest c), 0⟩
    rw [ih]
    cases (c k)
    · simp only [Bool.false_eq_true, ↓reduceIte, mul_Iw_left, condMask, xor_zero_left]
    · simp only [↓reduceIte, condMask]
      apply extWord
      · change BinarySign.xor (zeroMask 20) (zeroMask 20) = zeroMask 20
        exact xor_zero_left _
      · rfl
      · simp [Word.mul, zStabBasis, dot_zero_right, phase]

theorem circuit_preserves_stab20 (circ : List ElemGate20)
    (hx : ∀ k : Fin 9, Stab20 (applyCircuit20 circ (xStabBasis k)))
    (hz : ∀ k : Fin 9, Stab20 (applyCircuit20 circ (zStabBasis k))) :
    ∀ w : Word 20, Stab20 w → Stab20 (applyCircuit20 circ w) := by
  have hId : Stab20 (applyCircuit20 circ (Iw 20)) := by
    let u := applyCircuit20 circ (Iw 20)
    have hmul : u = Word.mul u u := by
      dsimp only [u]
      rw [← applyCircuit20_mul, mul_Iw_left]
    have hcancel := congrArg (fun t => Word.mul t (wordInv u)) hmul
    rw [mul_wordInv_right, grouping, mul_wordInv_right, mul_Iw_right] at hcancel
    change Stab20 u
    rw [← hcancel]
    exact stab20_id
  intro w ⟨hwx, hwz, hwp⟩
  rw [inCodeMask_iff] at hwx hwz
  let cx := projCoeffs w.x
  let cz := projCoeffs w.z
  have hw_decomp : w = Word.mul (xWordFold rrefList cx) (zWordFold rrefList cz) := by
    rw [xWordFold_eq, zWordFold_eq]
    apply extWord
    · rw [hwx]; exact (xor_zero_right _).symm
    · rw [hwz]; exact (xor_zero_left _).symm
    · simp [Word.mul, dot_zero_left, phase, hwp]
  have hfx : ∀ l : List (Fin 9), Stab20 (applyCircuit20 circ (xWordFold l cx)) := by
    intro l; induction l with
    | nil => exact hId
    | cons k rest ih =>
      change Stab20 (applyCircuit20 circ (Word.mul (if cx k then xStabBasis k else Iw 20) (xWordFold rest cx)))
      rw [applyCircuit20_mul]
      refine stab20_mul ?_ ih
      cases (cx k)
      · exact hId
      · exact hx k
  have hfz : ∀ l : List (Fin 9), Stab20 (applyCircuit20 circ (zWordFold l cz)) := by
    intro l; induction l with
    | nil => exact hId
    | cons k rest ih =>
      change Stab20 (applyCircuit20 circ (Word.mul (if cz k then zStabBasis k else Iw 20) (zWordFold rest cz)))
      rw [applyCircuit20_mul]
      refine stab20_mul ?_ ih
      cases (cz k)
      · exact hId
      · exact hz k
  rw [hw_decomp, applyCircuit20_mul]
  exact stab20_mul (hfx rrefList) (hfz rrefList)

/-! ## Section 4. Logical Pauli Operators & Physical Clifford Circuits (Fig. 4 and Fig. 5c) -/

def logX0 : Word 20 := ⟨maskOfList [2, 3, 8, 11, 12, 15], zeroMask 20, 0⟩
def logX1 : Word 20 := ⟨maskOfList [0, 3, 6, 7, 18, 19], zeroMask 20, 0⟩
def logZ0 : Word 20 := ⟨zeroMask 20, maskOfList [0, 3, 6, 7, 18, 19], 0⟩
def logZ1 : Word 20 := ⟨zeroMask 20, maskOfList [2, 3, 8, 11, 12, 15], 0⟩

def modStab (u v : Word 20) : Prop := Stab20 (Word.mul u (wordInv v))

instance (u v : Word 20) : Decidable (modStab u v) :=
  inferInstanceAs (Decidable (Stab20 _))

def physSWAP : List ElemGate20 :=
  [.swap 0 2, .swap 4 6, .swap 8 10, .swap 12 14, .swap 16 18,
   .swap 0 4, .swap 1 5, .swap 2 6, .swap 3 7,
   .swap 12 16, .swap 13 17, .swap 14 18, .swap 15 19,
   .swap 4 12, .swap 5 13, .swap 6 14, .swap 7 15]

def physCXSWAP : List ElemGate20 :=
  [.swap 0 2, .swap 4 6, .swap 8 10, .swap 12 14, .swap 16 18,
   .swap 0 3, .swap 4 7, .swap 8 11, .swap 12 15, .swap 16 19]

def physHSWAP : List ElemGate20 :=
  [.h 0, .h 1, .h 2, .h 3, .h 4, .h 5, .h 6, .h 7, .h 8, .h 9,
   .h 10, .h 11, .h 12, .h 13, .h 14, .h 15, .h 16, .h 17, .h 18, .h 19]

def physCZ : List ElemGate20 :=
  [.sdg 0, .sdg 3, .s 1, .s 2,
   .sdg 4, .sdg 7, .s 5, .s 6,
   .sdg 8, .sdg 11, .s 9, .s 10,
   .sdg 12, .sdg 15, .s 13, .s 14,
   .sdg 16, .sdg 19, .s 17, .s 18]

def physCZ_typo3 : List ElemGate20 :=
  [.sdg 0, .sdg 3, .s 1, .s 2,
   .sdg 4, .sdg 7, .s 5, .s 6,
   .sdg 8, .sdg 11, .s 9, .s 10,
   .sdg 12, .sdg 15, .s 13, .s 14]

def physSS : List ElemGate20 :=
  [.cz 0 1, .s 2, .s 3,
   .cz 4 5, .s 6, .s 7,
   .cz 8 19, .cz 9 17, .cz 10 18, .cz 11 16,
   .cz 12 14, .s 13, .s 15]

def physCZ_clean : List ElemGate20 :=
  [.sdg 0, .sdg 2, .s 1, .s 3,
   .sdg 4, .sdg 6, .s 5, .s 7,
   .sdg 8, .sdg 10, .s 9, .s 11,
   .sdg 12, .sdg 14, .s 13, .s 15,
   .sdg 16, .sdg 18, .s 17, .s 19]

def physSS_clean : List ElemGate20 :=
  [.cz 0 1, .sdg 2, .sdg 3,
   .cz 4 5, .sdg 6, .sdg 7,
   .cz 8 19, .cz 9 17, .cz 10 18, .cz 11 16,
   .cz 12 14, .sdg 13, .sdg 15]

theorem physCZ_typo3_breaks_stabilizer :
    ¬ Stab20 (applyCircuit20 physCZ_typo3 ⟨tableIMask 6, zeroMask 20, 0⟩) := by
  decide

theorem all_gadgets_preserve_stab20 :
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physSWAP w)) ∧
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physCXSWAP w)) ∧
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physHSWAP w)) ∧
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physCZ w)) ∧
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physSS w)) ∧
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physCZ_clean w)) ∧
    (∀ w, Stab20 w → Stab20 (applyCircuit20 physSS_clean w)) := by
  refine ⟨circuit_preserves_stab20 physSWAP (by decide) (by decide),
          circuit_preserves_stab20 physCXSWAP (by decide) (by decide),
          circuit_preserves_stab20 physHSWAP (by decide) (by decide),
          circuit_preserves_stab20 physCZ (by decide) (by decide),
          circuit_preserves_stab20 physSS (by decide) (by decide),
          circuit_preserves_stab20 physCZ_clean (by decide) (by decide),
          circuit_preserves_stab20 physSS_clean (by decide) (by decide)⟩

theorem physical_gadget_logical_actions :
    (modStab (applyCircuit20 physSWAP logX0) logX1 ∧
     modStab (applyCircuit20 physSWAP logX1) logX0 ∧
     modStab (applyCircuit20 physSWAP logZ0) logZ1 ∧
     modStab (applyCircuit20 physSWAP logZ1) logZ0) ∧
    (modStab (applyCircuit20 physCXSWAP logX0) logX1 ∧
     modStab (applyCircuit20 physCXSWAP logX1) (Word.mul logX0 logX1) ∧
     modStab (applyCircuit20 physCXSWAP logZ0) (Word.mul logZ0 logZ1) ∧
     modStab (applyCircuit20 physCXSWAP logZ1) logZ0) ∧
    (modStab (applyCircuit20 physHSWAP logX0) logZ1 ∧
     modStab (applyCircuit20 physHSWAP logX1) logZ0 ∧
     modStab (applyCircuit20 physHSWAP logZ0) logX1 ∧
     modStab (applyCircuit20 physHSWAP logZ1) logX0) ∧
    (modStab (applyCircuit20 physCZ logX0) (Word.mul logX0 logZ1) ∧
     modStab (applyCircuit20 physCZ logX1) (bump 2 (Word.mul logX1 logZ0)) ∧
     modStab (applyCircuit20 physCZ logZ0) logZ0 ∧
     modStab (applyCircuit20 physCZ logZ1) logZ1) ∧
    (modStab (applyCircuit20 physSS logX0) (bump 3 (Word.mul logX0 logZ0)) ∧
     modStab (applyCircuit20 physSS logX1) (bump 3 (Word.mul logX1 logZ1)) ∧
     modStab (applyCircuit20 physSS logZ0) logZ0 ∧
     modStab (applyCircuit20 physSS logZ1) logZ1) ∧
    (modStab (applyCircuit20 physCZ_clean logX0) (Word.mul logX0 logZ1) ∧
     modStab (applyCircuit20 physCZ_clean logX1) (Word.mul logX1 logZ0) ∧
     modStab (applyCircuit20 physCZ_clean logZ0) logZ0 ∧
     modStab (applyCircuit20 physCZ_clean logZ1) logZ1) ∧
    (modStab (applyCircuit20 physSS_clean logX0) (bump 1 (Word.mul logX0 logZ0)) ∧
     modStab (applyCircuit20 physSS_clean logX1) (bump 1 (Word.mul logX1 logZ1)) ∧
     modStab (applyCircuit20 physSS_clean logZ0) logZ0 ∧
     modStab (applyCircuit20 physSS_clean logZ1) logZ1) := by
  decide

/-! ## Section 5. Induced 2-Qubit Signed Clifford Algebra on `Obelisk.BinarySign.Word 2` -/

def mask2 (b0 b1 : Bool) : Mask 2
  | 0 => b0
  | 1 => b1

def mkW2 (x0 x1 z0 z1 : Bool) (p : Fin 4) : Word 2 :=
  ⟨mask2 x0 x1, mask2 z0 z1, p⟩

theorem word2_eta (w : Word 2) : w = mkW2 (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p := by
  apply extWord
  · funext i
    cases hi : i.val with
    | zero => have h0 : i = 0 := Fin.ext hi; subst h0; rfl
    | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; rfl
  · funext i
    cases hi : i.val with
    | zero => have h0 : i = 0 := Fin.ext hi; subst h0; rfl
    | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; rfl
  · rfl

def word2EqBool (u v : Word 2) : Bool :=
  (u.x 0 == v.x 0) && (u.x 1 == v.x 1) && (u.z 0 == v.z 0) && (u.z 1 == v.z 1) && (u.p == v.p)

theorem word2EqBool_iff (u v : Word 2) : word2EqBool u v = true ↔ u = v := by
  constructor
  · intro h
    simp only [word2EqBool, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, hp⟩
    rw [word2_eta u, word2_eta v, hx0, hx1, hz0, hz1, hp]
  · intro h; subst h; simp [word2EqBool]

instance : DecidableEq (Word 2) := fun u v =>
  decidable_of_iff (word2EqBool u v = true) (word2EqBool_iff u v)

def w2X0 : Word 2 := mkW2 true false false false 0
def w2X1 : Word 2 := mkW2 false true false false 0
def w2Z0 : Word 2 := mkW2 false false true false 0
def w2Z1 : Word 2 := mkW2 false false false true 0

structure Cl2 where
  x0 : Word 2
  x1 : Word 2
  z0 : Word 2
  z1 : Word 2

def cl2EqBool (a b : Cl2) : Bool :=
  word2EqBool a.x0 b.x0 && word2EqBool a.x1 b.x1 && word2EqBool a.z0 b.z0 && word2EqBool a.z1 b.z1

theorem cl2EqBool_iff (a b : Cl2) : cl2EqBool a b = true ↔ a = b := by
  constructor
  · intro h
    simp only [cl2EqBool, Bool.and_eq_true, word2EqBool_iff] at h
    rcases h with ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩
    cases a; cases b; simp only at h0 h1 h2 h3; subst h0 h1 h2 h3; rfl
  · intro h; subst h; simp [cl2EqBool, word2EqBool_iff]

instance : DecidableEq Cl2 := fun a b =>
  decidable_of_iff (cl2EqBool a b = true) (cl2EqBool_iff a b)

def evalCl2 (c : Cl2) (w : Word 2) : Word 2 :=
  let base : Word 2 := ⟨zeroMask 2, zeroMask 2, w.p⟩
  let a0 := if w.x 0 then Word.mul base c.x0 else base
  let a1 := if w.x 1 then Word.mul a0 c.x1 else a0
  let a2 := if w.z 0 then Word.mul a1 c.z0 else a1
  if w.z 1 then Word.mul a2 c.z1 else a2

def compCl2 (c1 c2 : Cl2) : Cl2 :=
  ⟨evalCl2 c2 c1.x0, evalCl2 c2 c1.x1, evalCl2 c2 c1.z0, evalCl2 c2 c1.z1⟩

def idCl2 : Cl2 := ⟨w2X0, w2X1, w2Z0, w2Z1⟩

def gSWAP   : Cl2 := ⟨w2X1, w2X0, w2Z1, w2Z0⟩
def gCXSWAP : Cl2 := ⟨w2X1, Word.mul w2X0 w2X1, Word.mul w2Z0 w2Z1, w2Z0⟩
def gHSWAP  : Cl2 := ⟨w2Z1, w2Z0, w2X1, w2X0⟩
def gCZ_Z1  : Cl2 := ⟨Word.mul w2X0 w2Z1, bump 2 (Word.mul w2X1 w2Z0), w2Z0, w2Z1⟩
def gSS_ZZ  : Cl2 := ⟨bump 3 (Word.mul w2X0 w2Z0), bump 3 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩

def idealCZ   : Cl2 := ⟨Word.mul w2X0 w2Z1, Word.mul w2X1 w2Z0, w2Z0, w2Z1⟩
def idealSS   : Cl2 := ⟨bump 1 (Word.mul w2X0 w2Z0), bump 1 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩
def idealCX01 : Cl2 := ⟨Word.mul w2X0 w2X1, w2X1, w2Z0, Word.mul w2Z0 w2Z1⟩
def idealCX10 : Cl2 := ⟨w2X0, Word.mul w2X0 w2X1, Word.mul w2Z0 w2Z1, w2Z1⟩
def idealH0   : Cl2 := ⟨w2Z0, w2X1, w2X0, w2Z1⟩
def idealH1   : Cl2 := ⟨w2X0, w2Z1, w2Z0, w2X1⟩
def idealH0H1 : Cl2 := ⟨w2Z0, w2Z1, w2X0, w2X1⟩
def idealS0   : Cl2 := ⟨bump 1 (Word.mul w2X0 w2Z0), w2X1, w2Z0, w2Z1⟩
def idealS1   : Cl2 := ⟨w2X0, bump 1 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩

def embedLog2 (w : Word 2) : Word 20 :=
  let base : Word 20 := ⟨zeroMask 20, zeroMask 20, w.p⟩
  let a0 := if w.x 0 then Word.mul base logX0 else base
  let a1 := if w.x 1 then Word.mul a0 logX1 else a0
  let a2 := if w.z 0 then Word.mul a1 logZ0 else a1
  if w.z 1 then Word.mul a2 logZ1 else a2

theorem bridge_20q_to_2q :
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physSWAP (embedLog2 b)) (embedLog2 (evalCl2 gSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physCXSWAP (embedLog2 b)) (embedLog2 (evalCl2 gCXSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physHSWAP (embedLog2 b)) (embedLog2 (evalCl2 gHSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physCZ (embedLog2 b)) (embedLog2 (evalCl2 gCZ_Z1 b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physSS (embedLog2 b)) (embedLog2 (evalCl2 gSS_ZZ b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physCZ_clean (embedLog2 b)) (embedLog2 (evalCl2 idealCZ b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab (applyCircuit20 physSS_clean (embedLog2 b)) (embedLog2 (evalCl2 idealSS b))) := by
  decide

/-! ## Section 6. Symplectic Collision & 4-Bit Minimum Pauli-Frame Repair (`Obelisk.recovery_iff_constant_on_fibres`) -/

def packBits4 (b0 b1 b2 b3 : Bool) : Fin 16 :=
  ⟨(if b0 then 1 else 0) + (if b1 then 2 else 0) + (if b2 then 4 else 0) + (if b3 then 8 else 0), by
    cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> decide⟩

def wordNibble (w : Word 2) : Nat :=
  (packBits4 (w.x 0) (w.x 1) (w.z 0) (w.z 1)).val

def sympRead (c : Cl2) : Nat :=
  wordNibble c.x0 + 16 * wordNibble c.x1 + 256 * wordNibble c.z0 + 4096 * wordNibble c.z1

def wordSignBit (w : Word 2) : Bool := decide (w.p.val ≥ 2)

def signRead (c : Cl2) : Fin 16 :=
  packBits4 (wordSignBit c.x0) (wordSignBit c.x1) (wordSignBit c.z0) (wordSignBit c.z1)

def pauliCl2 (m : Fin 16) : Cl2 :=
  let b0 := decide ((m.val &&& 1) ≠ 0)
  let b1 := decide ((m.val &&& 2) ≠ 0)
  let a0 := decide ((m.val &&& 4) ≠ 0)
  let a1 := decide ((m.val &&& 8) ≠ 0)
  ⟨bump (phase b0) w2X0, bump (phase b1) w2X1, bump (phase a0) w2Z0, bump (phase a1) w2Z1⟩

def skew2 (u v : Word 2) : Bool := dot u.z v.x ^^ dot u.x v.z

def isHermNonId2 (w : Word 2) : Bool :=
  (decide (wordNibble w ≠ 0)) && decide (Word.mul w w = Iw 2)

def ValidCl2 (c : Cl2) : Bool :=
  isHermNonId2 c.x0 && isHermNonId2 c.x1 && isHermNonId2 c.z0 && isHermNonId2 c.z1 &&
  skew2 c.x0 c.z0 && skew2 c.x1 c.z1 &&
  !(skew2 c.x0 c.x1) && !(skew2 c.x0 c.z1) && !(skew2 c.x1 c.z0) && !(skew2 c.z0 c.z1)

def gCXSWAP2 : Cl2 := compCl2 gCXSWAP gCXSWAP

def fig2d_ideal : Cl2 :=
  [gHSWAP, gCXSWAP2, gSWAP, idealSS, gCXSWAP2, gSWAP, idealCZ, gHSWAP, idealCZ].foldl compCl2 idCl2

def fig2d_phys : Cl2 :=
  [gHSWAP, gCXSWAP2, gSWAP, gSS_ZZ, gCXSWAP2, gSWAP, gCZ_Z1, gHSWAP, gCZ_Z1].foldl compCl2 idCl2

theorem explicit_symplectic_collisions :
    (ValidCl2 idealCZ = true ∧ ValidCl2 gCZ_Z1 = true ∧
     sympRead idealCZ = sympRead gCZ_Z1 ∧ idealCZ ≠ gCZ_Z1 ∧
     compCl2 idealCZ (pauliCl2 2) = gCZ_Z1) ∧
    (ValidCl2 idealSS = true ∧ ValidCl2 gSS_ZZ = true ∧
     sympRead idealSS = sympRead gSS_ZZ ∧ idealSS ≠ gSS_ZZ ∧
     compCl2 idealSS (pauliCl2 3) = gSS_ZZ) ∧
    (ValidCl2 fig2d_ideal = true ∧ ValidCl2 fig2d_phys = true ∧
     sympRead fig2d_ideal = sympRead fig2d_phys ∧ fig2d_ideal ≠ fig2d_phys ∧
     compCl2 fig2d_ideal (pauliCl2 2) = fig2d_phys) := by
  decide

theorem no_unsigned_symplectic_decoder :
    ¬ ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, sympRead c.1 = y} → Cl2,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨sympRead c.1, c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hc := explicit_symplectic_collisions.1
  let h1 : {x : Cl2 // ValidCl2 x = true} := ⟨idealCZ, hc.1⟩
  let h2 : {x : Cl2 // ValidCl2 x = true} := ⟨gCZ_Z1, hc.2.1⟩
  have hsame : sympRead h1.1 = sympRead h2.1 := hc.2.2.1
  exact hc.2.2.2.1 (hconst h1 h2 hsame)

def decodeWord2 (nib : Nat) (sgn : Bool) : Word 2 :=
  let x0 := decide ((nib &&& 1) ≠ 0)
  let x1 := decide ((nib &&& 2) ≠ 0)
  let z0 := decide ((nib &&& 4) ≠ 0)
  let z1 := decide ((nib &&& 8) ≠ 0)
  let yParity := (z0 && x0) ^^ (z1 && x1)
  let p : Fin 4 := (if sgn then 2 else 0) + (if yParity then 1 else 0)
  mkW2 x0 x1 z0 z1 p

theorem decodeWord2_correct (w : Word 2) (h : isHermNonId2 w = true) :
    decodeWord2 (wordNibble w) (wordSignBit w) = w := by
  rw [word2_eta w] at h ⊢
  exact (by decide :
    ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
      isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true →
      decodeWord2 (wordNibble (mkW2 x0 x1 z0 z1 p)) (wordSignBit (mkW2 x0 x1 z0 z1 p)) = mkW2 x0 x1 z0 z1 p)
    (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p h

def decodeValidCl2 (s : Nat) (m : Fin 16) : Cl2 :=
  ⟨decodeWord2 (s % 16) (decide ((m.val &&& 1) ≠ 0)),
   decodeWord2 ((s / 16) % 16) (decide ((m.val &&& 2) ≠ 0)),
   decodeWord2 ((s / 256) % 16) (decide ((m.val &&& 4) ≠ 0)),
   decodeWord2 ((s / 4096) % 16) (decide ((m.val &&& 8) ≠ 0))⟩

theorem nibble_lt_16 (w : Word 2) : wordNibble w < 16 :=
  (packBits4 (w.x 0) (w.x 1) (w.z 0) (w.z 1)).isLt

theorem signRead_bits (b0 b1 b2 b3 : Bool) :
    decide (((packBits4 b0 b1 b2 b3).val &&& 1) ≠ 0) = b0 ∧
    decide (((packBits4 b0 b1 b2 b3).val &&& 2) ≠ 0) = b1 ∧
    decide (((packBits4 b0 b1 b2 b3).val &&& 4) ≠ 0) = b2 ∧
    decide (((packBits4 b0 b1 b2 b3).val &&& 8) ≠ 0) = b3 := by
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> decide

theorem sympRead_nibbles (n0 n1 n2 n3 : Fin 16) :
    (n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) % 16 = n0.val ∧
    ((n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) / 16) % 16 = n1.val ∧
    ((n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) / 256) % 16 = n2.val ∧
    ((n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val) / 4096) % 16 = n3.val := by
  omega

theorem decodeValidCl2_correct (c : Cl2) (hv : ValidCl2 c = true) :
    decodeValidCl2 (sympRead c) (signRead c) = c := by
  cases c with
  | mk x0 x1 z0 z1 =>
    simp only [ValidCl2, Bool.and_eq_true] at hv
    rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
    have hn := sympRead_nibbles ⟨wordNibble x0, nibble_lt_16 _⟩ ⟨wordNibble x1, nibble_lt_16 _⟩
                 ⟨wordNibble z0, nibble_lt_16 _⟩ ⟨wordNibble z1, nibble_lt_16 _⟩
    have hs := signRead_bits (wordSignBit x0) (wordSignBit x1) (wordSignBit z0) (wordSignBit z1)
    dsimp only [decodeValidCl2, sympRead, signRead] at hn hs ⊢
    rw [hn.1, hn.2.1, hn.2.2.1, hn.2.2.2, hs.1, hs.2.1, hs.2.2.1, hs.2.2.2]
    rw [decodeWord2_correct x0 hx0, decodeWord2_correct x1 hx1,
        decodeWord2_correct z0 hz0, decodeWord2_correct z1 hz1]

theorem attaining_4bit_pauli_frame_decoder :
    ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, signRead c.1) = y} → Cl2,
      ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨(sympRead c.1, signRead c.1), c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro c1 c2 h
  have hs : sympRead c1.1 = sympRead c2.1 := congrArg Prod.fst h
  have hm : signRead c1.1 = signRead c2.1 := congrArg Prod.snd h
  rw [← decodeValidCl2_correct c1.1 c1.2, ← decodeValidCl2_correct c2.1 c2.2, hs, hm]

theorem pauli_fibre_16_distinct :
    (∀ p : Fin 16, ValidCl2 (pauliCl2 p) = true ∧ sympRead (pauliCl2 p) = sympRead idCl2) ∧
    (∀ p1 p2 : Fin 16, pauliCl2 p1 = pauliCl2 p2 → p1 = p2) := by
  decide

theorem fin_pigeonhole : ∀ {n m : Nat}, m < n → ∀ f : Fin n → Fin m, ∃ i j : Fin n, i ≠ j ∧ f i = f j
  | 0, _, h, _ => absurd h (Nat.not_lt_zero _)
  | _ + 1, 0, _, f => Fin.elim0 (f 0)
  | n + 1, m + 1, h, f => by
    by_cases hhit : ∃ i : Fin n, f i.castSucc = f (Fin.last n)
    · rcases hhit with ⟨i, hi⟩
      refine ⟨i.castSucc, Fin.last n, fun heq => Nat.ne_of_lt i.isLt (congrArg Fin.val heq), hi⟩
    · let g : Fin n → Fin (m + 1) := fun i => f i.castSucc
      by_cases hpair : ∃ i j : Fin n, i ≠ j ∧ g i = g j
      · rcases hpair with ⟨i, j, hij, hg⟩
        refine ⟨i.castSucc, j.castSucc, fun heq => ?_, hg⟩
        have hv : i.val = j.val := congrArg (fun x : Fin (n + 1) => x.val) heq
        exact hij (Fin.ext hv)
      · let lastVal := f (Fin.last n)
        let compress (y : Fin (m + 1)) (hy : y ≠ lastVal) : Fin m :=
          if hlt : y.val < lastVal.val then ⟨y.val, Nat.lt_of_lt_of_le hlt (Nat.le_of_lt_succ lastVal.isLt)⟩
          else ⟨y.val - 1, by
            have hne : y.val ≠ lastVal.val := fun hv => hy (Fin.ext hv)
            omega⟩
        let f' : Fin n → Fin m := fun i =>
          compress (g i) (fun heq => hhit ⟨i, heq⟩)
        rcases fin_pigeonhole (Nat.lt_of_succ_lt_succ h) f' with ⟨i, j, hij, hf'⟩
        exfalso
        apply hpair
        refine ⟨i, j, hij, ?_⟩
        have hi_ne : (g i).val ≠ lastVal.val := fun hv => hhit ⟨i, Fin.ext hv⟩
        have hj_ne : (g j).val ≠ lastVal.val := fun hv => hhit ⟨j, Fin.ext hv⟩
        have hval : (f' i).val = (f' j).val := congrArg Fin.val hf'
        dsimp only [f', compress] at hval
        split at hval <;> split at hval <;> (simp only at hval; apply Fin.ext; omega)

theorem four_bits_strictly_necessary {k : Nat} (hk : k < 16)
    (tag : {x : Cl2 // ValidCl2 x = true} → Fin k) :
    ¬ ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, (sympRead c.1, tag c) = y} → Cl2,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨(sympRead c.1, tag c), c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  let pElem (p : Fin 16) : {x : Cl2 // ValidCl2 x = true} :=
    ⟨pauliCl2 p, (pauli_fibre_16_distinct.1 p).1⟩
  rcases fin_pigeonhole hk (fun p => tag (pElem p)) with ⟨p1, p2, hpne, htag⟩
  have hsymp : sympRead (pElem p1).1 = sympRead (pElem p2).1 := by
    rw [(pauli_fibre_16_distinct.1 p1).2, (pauli_fibre_16_distinct.1 p2).2]
  have heq := hconst (pElem p1) (pElem p2) (Prod.ext hsymp htag)
  exact hpne (pauli_fibre_16_distinct.2 p1 p2 heq)

/-! ## Section 7. Native Gate Words, Exact `|G_aut| = 576`, `|G_native| = 11,520`, and Optimal `g_SS` Cost -/

inductive AutGen where
  | swap
  | cxswap
  | hswap
  | czZ1
  deriving DecidableEq

inductive NatGen where
  | aut (g : AutGen)
  | ssZZ
  deriving DecidableEq

def autGenCl2 : AutGen → Cl2
  | .swap => gSWAP
  | .cxswap => gCXSWAP
  | .hswap => gHSWAP
  | .czZ1 => gCZ_Z1

def natGenCl2 : NatGen → Cl2
  | .aut g => autGenCl2 g
  | .ssZZ => gSS_ZZ

def evalAut (w : List AutGen) : Cl2 :=
  w.foldl (fun acc g => compCl2 acc (autGenCl2 g)) idCl2

def evalNat (w : List NatGen) : Cl2 :=
  w.foldl (fun acc g => compCl2 acc (natGenCl2 g)) idCl2

def autToNat (w : List AutGen) : List NatGen :=
  w.map NatGen.aut

def ssCount (w : List NatGen) : Nat :=
  w.foldl (fun acc g => match g with | .ssZZ => acc + 1 | .aut _ => acc) 0

theorem ssCount_append (w1 w2 : List NatGen) :
    ssCount (w1 ++ w2) = ssCount w1 + ssCount w2 := by
  have aux : ∀ (l : List NatGen) (a : Nat),
      l.foldl (fun acc g => match g with | .ssZZ => acc + 1 | .aut _ => acc) a =
      a + l.foldl (fun acc g => match g with | .ssZZ => acc + 1 | .aut _ => acc) 0 := by
    intro l
    induction l with
    | nil => intro a; simp
    | cons g rest ih =>
      intro a
      cases g with
      | aut _ => simp only [List.foldl_cons]; exact ih a
      | ssZZ =>
        simp only [List.foldl_cons]
        rw [ih (a + 1), ih 1]
        omega
  unfold ssCount
  rw [List.foldl_append, aux w2]

theorem ssCount_autToNat (w : List AutGen) : ssCount (autToNat w) = 0 := by
  have aux : ∀ (l : List AutGen),
      (l.map NatGen.aut).foldl (fun acc g => match g with | .ssZZ => acc + 1 | .aut _ => acc) 0 = 0 := by
    intro l
    induction l with
    | nil => rfl
    | cons _ rest ih => simp only [List.map_cons, List.foldl_cons]; exact ih
  exact aux w

def pauliAutWord (m : Fin 16) : List AutGen :=
  match m.val with
  | 0 => []
  | 1 => [.cxswap, .czZ1, .cxswap, .czZ1, .cxswap]
  | 2 => [.cxswap, .cxswap, .czZ1, .cxswap, .czZ1]
  | 3 => [.swap, .czZ1, .swap, .czZ1]
  | 4 => [.cxswap, .cxswap, .hswap, .czZ1, .cxswap, .czZ1, .hswap]
  | 5 => [.cxswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap, .hswap, .czZ1, .hswap]
  | 6 => [.hswap, .czZ1, .cxswap, .cxswap, .hswap, .czZ1, .cxswap, .hswap, .czZ1]
  | 7 => [.czZ1, .cxswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap, .czZ1, .hswap]
  | 8 => [.cxswap, .hswap, .czZ1, .cxswap, .czZ1, .cxswap, .hswap]
  | 9 => [.czZ1, .cxswap, .hswap, .czZ1, .cxswap, .czZ1, .cxswap, .hswap, .czZ1]
  | 10 => [.cxswap, .hswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap, .hswap, .czZ1]
  | 11 => [.czZ1, .cxswap, .hswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap, .hswap]
  | 12 => [.swap, .hswap, .czZ1, .swap, .czZ1, .hswap]
  | 13 => [.hswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap]
  | 14 => [.hswap, .czZ1, .cxswap, .czZ1, .cxswap, .hswap, .czZ1, .cxswap, .czZ1]
  | 15 => [.hswap, .czZ1, .swap, .hswap, .czZ1, .swap, .hswap, .czZ1]
  | _ => []

theorem all_16_paulis_in_G_aut :
    ∀ m : Fin 16, (pauliAutWord m).length ≤ 9 ∧ evalAut (pauliAutWord m) = pauliCl2 m := by
  decide

theorem zero_residual_standard_clifford_table :
    (evalNat [.aut .cxswap, .aut .cxswap, .aut .czZ1, .aut .cxswap] = idealCZ ∧ ssCount [.aut .cxswap, .aut .cxswap, .aut .czZ1, .aut .cxswap] = 0) ∧
    (evalNat [.aut .czZ1, .aut .swap, .aut .czZ1, .aut .swap, .ssZZ] = idealSS ∧ ssCount [.aut .czZ1, .aut .swap, .aut .czZ1, .aut .swap, .ssZZ] = 1) ∧
    (evalNat [.aut .swap, .aut .cxswap] = idealCX01 ∧ ssCount [.aut .swap, .aut .cxswap] = 0) ∧
    (evalNat [.aut .cxswap, .aut .swap] = idealCX10 ∧ ssCount [.aut .cxswap, .aut .swap] = 0) ∧
    (evalNat [.aut .hswap, .aut .swap] = idealH0H1 ∧ ssCount [.aut .hswap, .aut .swap] = 0) ∧
    (evalNat [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .czZ1] = idealS0 ∧ ssCount [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .czZ1] = 1) ∧
    (evalNat [.aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .czZ1] = idealS1 ∧ ssCount [.aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .czZ1] = 1) ∧
    (evalNat [.aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .swap, .aut .cxswap, .ssZZ] = idealH0 ∧ ssCount [.aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .swap, .aut .cxswap, .ssZZ] = 3) ∧
    (evalNat [.ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ] = idealH1 ∧ ssCount [.ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ] = 3) := by
  decide

/-! ### Universal Lifting from `Sp_4(F_2)` (`720` matrices) to All `11,520` Signed Cliffords -/

theorem evalCl2_bump_any (dp : Fin 4) (c : Cl2) (w : Word 2) :
    evalCl2 c (bump dp w) = bump dp (evalCl2 c w) := by
  have h1 : ∀ (a b : Word 2), Word.mul (bump dp a) b = bump dp (Word.mul a b) := by
    intro a b
    apply extWord
    · rfl
    · rfl
    · simp only [Word.mul, bump]
      exact (by decide : ∀ (d p q r : Fin 4), (p + d) + q + r = (p + q + r) + d) dp a.p b.p _
  have s0 : (if w.x 0 then Word.mul ⟨zeroMask 2, zeroMask 2, (bump dp w).p⟩ c.x0
             else ⟨zeroMask 2, zeroMask 2, (bump dp w).p⟩) =
            bump dp (if w.x 0 then Word.mul ⟨zeroMask 2, zeroMask 2, w.p⟩ c.x0
                    else ⟨zeroMask 2, zeroMask 2, w.p⟩) := by
    cases (w.x 0)
    · rfl
    · exact h1 ⟨zeroMask 2, zeroMask 2, w.p⟩ c.x0
  have hbx : (bump dp w).x = w.x := rfl
  have hbz : (bump dp w).z = w.z := rfl
  have hstep (b : Bool) (acc img : Word 2) :
      (if b then Word.mul (bump dp acc) img else bump dp acc) =
      bump dp (if b then Word.mul acc img else acc) := by
    cases b
    · rfl
    · exact h1 acc img
  dsimp only [evalCl2]
  rw [hbx, hbz, s0, hstep, hstep, hstep]

theorem evalCl2_bump2 (c : Cl2) (w : Word 2) :
    evalCl2 c (bump 2 w) = bump 2 (evalCl2 c w) :=
  evalCl2_bump_any 2 c w

theorem evalCl2_basis (c : Cl2) :
    evalCl2 c w2X0 = c.x0 ∧ evalCl2 c w2X1 = c.x1 ∧
    evalCl2 c w2Z0 = c.z0 ∧ evalCl2 c w2Z1 = c.z1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change Word.mul (Iw 2) c.x0 = c.x0; exact mul_Iw_left _
  · change Word.mul (Iw 2) c.x1 = c.x1; exact mul_Iw_left _
  · change Word.mul (Iw 2) c.z0 = c.z0; exact mul_Iw_left _
  · change Word.mul (Iw 2) c.z1 = c.z1; exact mul_Iw_left _

theorem compCl2_pauli_left (m : Fin 16) (c : Cl2) :
    let b0 := decide ((m.val &&& 1) ≠ 0)
    let b1 := decide ((m.val &&& 2) ≠ 0)
    let a0 := decide ((m.val &&& 4) ≠ 0)
    let a1 := decide ((m.val &&& 8) ≠ 0)
    compCl2 (pauliCl2 m) c =
      ⟨if b0 then bump 2 c.x0 else c.x0,
       if b1 then bump 2 c.x1 else c.x1,
       if a0 then bump 2 c.z0 else c.z0,
       if a1 then bump 2 c.z1 else c.z1⟩ := by
  have hb (b : Bool) (w : Word 2) :
      evalCl2 c (bump (phase b) w) = (if b then bump 2 (evalCl2 c w) else evalCl2 c w) := by
    cases b
    · change evalCl2 c (bump 0 w) = evalCl2 c w
      have h0 : bump 0 w = w := extWord rfl rfl (by simp [bump])
      rw [h0]
    · exact evalCl2_bump2 c w
  dsimp only [compCl2, pauliCl2]
  rw [hb _ w2X0, hb _ w2X1, hb _ w2Z0, hb _ w2Z1,
      (evalCl2_basis c).1, (evalCl2_basis c).2.1, (evalCl2_basis c).2.2.1, (evalCl2_basis c).2.2.2]

theorem wordSignBit_bump2 (w : Word 2) : wordSignBit (bump 2 w) = !(wordSignBit w) := by
  rw [word2_eta w]
  exact (by decide : ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
    wordSignBit (bump 2 (mkW2 x0 x1 z0 z1 p)) = !(wordSignBit (mkW2 x0 x1 z0 z1 p)))
    (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p

theorem sympRead_pauli_left (m : Fin 16) (c : Cl2) :
    sympRead (compCl2 (pauliCl2 m) c) = sympRead c := by
  rw [compCl2_pauli_left]
  have hn (b : Bool) (w : Word 2) : wordNibble (if b then bump 2 w else w) = wordNibble w := by
    cases b <;> rfl
  simp only [sympRead, hn]

theorem signDiff_pauli_left (c target : Cl2)
    (hvc : ValidCl2 c = true) (hvt : ValidCl2 target = true)
    (hsymp : sympRead c = sympRead target) :
    ∃ m : Fin 16, compCl2 (pauliCl2 m) c = target := by
  let d0 := wordSignBit c.x0 ^^ wordSignBit target.x0
  let d1 := wordSignBit c.x1 ^^ wordSignBit target.x1
  let d2 := wordSignBit c.z0 ^^ wordSignBit target.z0
  let d3 := wordSignBit c.z1 ^^ wordSignBit target.z1
  let m : Fin 16 := packBits4 d0 d1 d2 d3
  refine ⟨m, ?_⟩
  have hbits := signRead_bits d0 d1 d2 d3
  have hvm : ValidCl2 (compCl2 (pauliCl2 m) c) = true := by
    rw [compCl2_pauli_left]
    have hbmp (b : Bool) (w : Word 2) :
        isHermNonId2 (if b then bump 2 w else w) = isHermNonId2 w := by
      cases b
      · rfl
      · rw [word2_eta w]
        exact (by decide : ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
          isHermNonId2 (bump 2 (mkW2 x0 x1 z0 z1 p)) = isHermNonId2 (mkW2 x0 x1 z0 z1 p))
          (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p
    have hskL (b : Bool) (u v : Word 2) : skew2 (if b then bump 2 u else u) v = skew2 u v := by
      cases b <;> rfl
    have hskR (b : Bool) (u v : Word 2) : skew2 u (if b then bump 2 v else v) = skew2 u v := by
      cases b <;> rfl
    simp only [ValidCl2, hbmp, hskL, hskR]
    exact hvc
  have hss : sympRead (compCl2 (pauliCl2 m) c) = sympRead target := by
    rw [sympRead_pauli_left, hsymp]
  have hsg : signRead (compCl2 (pauliCl2 m) c) = signRead target := by
    rw [compCl2_pauli_left]
    dsimp only [m]
    rw [hbits.1, hbits.2.1, hbits.2.2.1, hbits.2.2.2]
    have hflip (s1 s2 : Bool) (w : Word 2) :
        wordSignBit (if (s1 ^^ s2) then bump 2 w else w) = (if (s1 ^^ s2) then !wordSignBit w else wordSignBit w) := by
      cases (s1 ^^ s2)
      · rfl
      · exact wordSignBit_bump2 w
    apply Fin.ext
    dsimp only [signRead]
    rw [hflip, hflip, hflip, hflip]
    have hbx (b1 b2 : Bool) : (if (b1 ^^ b2) then !b1 else b1) = b2 := by
      cases b1 <;> cases b2 <;> rfl
    rw [hbx (wordSignBit c.x0) (wordSignBit target.x0),
        hbx (wordSignBit c.x1) (wordSignBit target.x1),
        hbx (wordSignBit c.z0) (wordSignBit target.z0),
        hbx (wordSignBit c.z1) (wordSignBit target.z1)]
  rw [← decodeValidCl2_correct (compCl2 (pauliCl2 m) c) hvm,
      ← decodeValidCl2_correct target hvt, hss, hsg]

theorem compCl2_pauli_assoc (m : Fin 16) (c g : Cl2) :
    compCl2 (compCl2 (pauliCl2 m) c) g = compCl2 (pauliCl2 m) (compCl2 c g) := by
  rw [compCl2_pauli_left, compCl2_pauli_left]
  have h (b : Bool) (w : Word 2) :
      evalCl2 g (if b then bump 2 w else w) = (if b then bump 2 (evalCl2 g w) else evalCl2 g w) := by
    cases b
    · rfl
    · exact evalCl2_bump2 g w
  simp only [compCl2, h]

theorem evalNat_pauli_prepend (m : Fin 16) (w : List NatGen) :
    evalNat (autToNat (pauliAutWord m) ++ w) = compCl2 (pauliCl2 m) (evalNat w) := by
  have hpre : (autToNat (pauliAutWord m)).foldl (fun acc g => compCl2 acc (natGenCl2 g)) idCl2 =
      evalAut (pauliAutWord m) := by
    have aux : ∀ (l : List AutGen) (a : Cl2),
        (l.map NatGen.aut).foldl (fun acc g => compCl2 acc (natGenCl2 g)) a =
        l.foldl (fun acc g => compCl2 acc (autGenCl2 g)) a := by
      intro l
      induction l with
      | nil => intro a; rfl
      | cons g rest ih => intro a; simp only [List.map_cons, List.foldl_cons, natGenCl2]; exact ih _
    exact aux (pauliAutWord m) idCl2
  have hfold : ∀ (l : List NatGen) (a : Cl2),
      l.foldl (fun acc g => compCl2 acc (natGenCl2 g)) (compCl2 (pauliCl2 m) a) =
      compCl2 (pauliCl2 m) (l.foldl (fun acc g => compCl2 acc (natGenCl2 g)) a) := by
    intro l
    induction l with
    | nil => intro a; rfl
    | cons g rest ih =>
      intro a
      simp only [List.foldl_cons]
      rw [compCl2_pauli_assoc]
      exact ih _
  unfold evalNat
  rw [List.foldl_append, hpre, (all_16_paulis_in_G_aut m).2]
  have hid : pauliCl2 m = compCl2 (pauliCl2 m) idCl2 :=
    (by decide : ∀ m' : Fin 16, pauliCl2 m' = compCl2 (pauliCl2 m') idCl2) m
  conv => lhs; arg 2; rw [hid]
  exact hfold w idCl2

theorem evalAut_pauli_prepend (m : Fin 16) (w : List AutGen) :
    evalAut (pauliAutWord m ++ w) = compCl2 (pauliCl2 m) (evalAut w) := by
  have hfold : ∀ (l : List AutGen) (a : Cl2),
      l.foldl (fun acc g => compCl2 acc (autGenCl2 g)) (compCl2 (pauliCl2 m) a) =
      compCl2 (pauliCl2 m) (l.foldl (fun acc g => compCl2 acc (autGenCl2 g)) a) := by
    intro l
    induction l with
    | nil => intro a; rfl
    | cons g rest ih =>
      intro a
      simp only [List.foldl_cons]
      rw [compCl2_pauli_assoc]
      exact ih _
  unfold evalAut
  rw [List.foldl_append,
      show (pauliAutWord m).foldl (fun acc g => compCl2 acc (autGenCl2 g)) idCl2 = evalAut (pauliAutWord m) from rfl,
      (all_16_paulis_in_G_aut m).2]
  have hid : pauliCl2 m = compCl2 (pauliCl2 m) idCl2 :=
    (by decide : ∀ m' : Fin 16, pauliCl2 m' = compCl2 (pauliCl2 m') idCl2) m
  conv => lhs; arg 2; rw [hid]
  exact hfold w idCl2

/-! ### Fast Symplectic Action & Balanced 720-Node `Sp_4(F_2)` Witness BST -/

def stepNib : NatGen → Fin 16 → Fin 16
  | .aut .swap, n =>
    let x0 := decide ((n.val &&& 1) ≠ 0); let x1 := decide ((n.val &&& 2) ≠ 0)
    let z0 := decide ((n.val &&& 4) ≠ 0); let z1 := decide ((n.val &&& 8) ≠ 0)
    packBits4 x1 x0 z1 z0
  | .aut .cxswap, n =>
    let x0 := decide ((n.val &&& 1) ≠ 0); let x1 := decide ((n.val &&& 2) ≠ 0)
    let z0 := decide ((n.val &&& 4) ≠ 0); let z1 := decide ((n.val &&& 8) ≠ 0)
    packBits4 x1 (x0 ^^ x1) (z0 ^^ z1) z0
  | .aut .hswap, n =>
    let x0 := decide ((n.val &&& 1) ≠ 0); let x1 := decide ((n.val &&& 2) ≠ 0)
    let z0 := decide ((n.val &&& 4) ≠ 0); let z1 := decide ((n.val &&& 8) ≠ 0)
    packBits4 z1 z0 x1 x0
  | .aut .czZ1, n =>
    let x0 := decide ((n.val &&& 1) ≠ 0); let x1 := decide ((n.val &&& 2) ≠ 0)
    let z0 := decide ((n.val &&& 4) ≠ 0); let z1 := decide ((n.val &&& 8) ≠ 0)
    packBits4 x0 x1 (z0 ^^ x1) (z1 ^^ x0)
  | .ssZZ, n =>
    let x0 := decide ((n.val &&& 1) ≠ 0); let x1 := decide ((n.val &&& 2) ≠ 0)
    let z0 := decide ((n.val &&& 4) ≠ 0); let z1 := decide ((n.val &&& 8) ≠ 0)
    packBits4 x0 x1 (z0 ^^ x0) (z1 ^^ x1)

def nibbleToW2 (n : Fin 16) : Word 2 :=
  mkW2 (decide ((n.val &&& 1) ≠ 0)) (decide ((n.val &&& 2) ≠ 0))
       (decide ((n.val &&& 4) ≠ 0)) (decide ((n.val &&& 8) ≠ 0)) 0

theorem wordNibble_eval_ignore_p (c : Cl2) (w : Word 2) :
    wordNibble (evalCl2 c w) = wordNibble (evalCl2 c (nibbleToW2 ⟨wordNibble w, nibble_lt_16 w⟩)) := by
  have hb := signRead_bits (w.x 0) (w.x 1) (w.z 0) (w.z 1)
  have hw : w = bump w.p (nibbleToW2 ⟨wordNibble w, nibble_lt_16 w⟩) := by
    apply extWord
    · funext i
      cases hi : i.val with
      | zero => have h0 : i = 0 := Fin.ext hi; subst h0; exact hb.1.symm
      | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; exact hb.2.1.symm
    · funext i
      cases hi : i.val with
      | zero => have h0 : i = 0 := Fin.ext hi; subst h0; exact hb.2.2.1.symm
      | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; exact hb.2.2.2.symm
    · simp [bump, nibbleToW2, mkW2]
  conv => lhs; rw [hw]
  rw [evalCl2_bump_any]
  rfl

theorem stepNib_eq_wordNibble (g : NatGen) (w : Word 2) :
    (stepNib g ⟨wordNibble w, nibble_lt_16 w⟩).val = wordNibble (evalCl2 (natGenCl2 g) w) := by
  rw [wordNibble_eval_ignore_p]
  have check : ∀ (g : NatGen) (n : Fin 16),
      (stepNib g n).val = wordNibble (evalCl2 (natGenCl2 g) (nibbleToW2 n)) := by
    intro g'
    cases g' with
    | ssZZ => decide
    | aut a => cases a <;> decide
  exact check g ⟨wordNibble w, nibble_lt_16 w⟩

def stepSymp16 (g : NatGen) (s : Nat) : Nat :=
  let n0 : Fin 16 := ⟨s % 16, Nat.mod_lt _ (by omega)⟩
  let n1 : Fin 16 := ⟨(s / 16) % 16, Nat.mod_lt _ (by omega)⟩
  let n2 : Fin 16 := ⟨(s / 256) % 16, Nat.mod_lt _ (by omega)⟩
  let n3 : Fin 16 := ⟨(s / 4096) % 16, Nat.mod_lt _ (by omega)⟩
  (stepNib g n0).val + 16 * (stepNib g n1).val + 256 * (stepNib g n2).val + 4096 * (stepNib g n3).val

def evalSympNat (w : List NatGen) : Nat :=
  w.foldl (fun acc g => stepSymp16 g acc) (sympRead idCl2)

theorem sympRead_comp_gen (c : Cl2) (g : NatGen) :
    sympRead (compCl2 c (natGenCl2 g)) = stepSymp16 g (sympRead c) := by
  have hn := sympRead_nibbles ⟨wordNibble c.x0, nibble_lt_16 _⟩ ⟨wordNibble c.x1, nibble_lt_16 _⟩
               ⟨wordNibble c.z0, nibble_lt_16 _⟩ ⟨wordNibble c.z1, nibble_lt_16 _⟩
  dsimp only [stepSymp16]
  have e0 : (⟨sympRead c % 16, Nat.mod_lt _ (by omega)⟩ : Fin 16) = ⟨wordNibble c.x0, nibble_lt_16 _⟩ :=
    Fin.ext hn.1
  have e1 : (⟨(sympRead c / 16) % 16, Nat.mod_lt _ (by omega)⟩ : Fin 16) = ⟨wordNibble c.x1, nibble_lt_16 _⟩ :=
    Fin.ext hn.2.1
  have e2 : (⟨(sympRead c / 256) % 16, Nat.mod_lt _ (by omega)⟩ : Fin 16) = ⟨wordNibble c.z0, nibble_lt_16 _⟩ :=
    Fin.ext hn.2.2.1
  have e3 : (⟨(sympRead c / 4096) % 16, Nat.mod_lt _ (by omega)⟩ : Fin 16) = ⟨wordNibble c.z1, nibble_lt_16 _⟩ :=
    Fin.ext hn.2.2.2
  rw [e0, e1, e2, e3, stepNib_eq_wordNibble, stepNib_eq_wordNibble, stepNib_eq_wordNibble, stepNib_eq_wordNibble]
  rfl

theorem sympRead_evalNat (w : List NatGen) : sympRead (evalNat w) = evalSympNat w := by
  have aux : ∀ (l : List NatGen) (c : Cl2),
      sympRead (l.foldl (fun acc g => compCl2 acc (natGenCl2 g)) c) =
      l.foldl (fun acc g => stepSymp16 g acc) (sympRead c) := by
    intro l
    induction l with
    | nil => intro c; rfl
    | cons g rest ih =>
      intro c
      simp only [List.foldl_cons, ← sympRead_comp_gen]
      exact ih _
  exact aux w idCl2

theorem word2_eq_bump_nibble (w : Word 2) :
    w = bump w.p (nibbleToW2 ⟨wordNibble w, nibble_lt_16 w⟩) := by
  have hb := signRead_bits (w.x 0) (w.x 1) (w.z 0) (w.z 1)
  apply extWord
  · funext i
    cases hi : i.val with
    | zero => have h0 : i = 0 := Fin.ext hi; subst h0; exact hb.1.symm
    | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; exact hb.2.1.symm
  · funext i
    cases hi : i.val with
    | zero => have h0 : i = 0 := Fin.ext hi; subst h0; exact hb.2.2.1.symm
    | succ _ => have h1 : i = 1 := Fin.ext (by have := i.isLt; omega); subst h1; exact hb.2.2.2.symm
  · simp [bump, nibbleToW2, mkW2]

theorem bump_mul_word2 (p q : Fin 4) (a b : Word 2) :
    Word.mul (bump p a) (bump q b) = bump (p + q) (Word.mul a b) := by
  apply extWord
  · rfl
  · rfl
  · simp only [Word.mul, bump]
    exact (by decide : ∀ (p q ap bp r : Fin 4), (ap + p) + (bp + q) + r = (ap + bp + r) + (p + q))
      p q a.p b.p _

theorem evalCl2_gen_mul (g : NatGen) (u v : Word 2) :
    evalCl2 (natGenCl2 g) (Word.mul u v) = Word.mul (evalCl2 (natGenCl2 g) u) (evalCl2 (natGenCl2 g) v) := by
  let nu : Fin 16 := ⟨wordNibble u, nibble_lt_16 u⟩
  let nv : Fin 16 := ⟨wordNibble v, nibble_lt_16 v⟩
  rw [word2_eq_bump_nibble u, word2_eq_bump_nibble v, bump_mul_word2,
      evalCl2_bump_any, evalCl2_bump_any, evalCl2_bump_any, bump_mul_word2]
  congr 1
  have check : ∀ (g' : NatGen) (a b : Fin 16),
      evalCl2 (natGenCl2 g') (Word.mul (nibbleToW2 a) (nibbleToW2 b)) =
      Word.mul (evalCl2 (natGenCl2 g') (nibbleToW2 a)) (evalCl2 (natGenCl2 g') (nibbleToW2 b)) := by
    intro g'
    cases g' with
    | ssZZ => decide
    | aut a => cases a <;> decide
  exact check g nu nv

theorem evalCl2_gen_nonId (g : NatGen) (w : Word 2) :
    decide (wordNibble (evalCl2 (natGenCl2 g) w) ≠ 0) = decide (wordNibble w ≠ 0) := by
  rw [← stepNib_eq_wordNibble]
  have check : ∀ (g' : NatGen) (n : Fin 16),
      decide ((stepNib g' n).val ≠ 0) = decide (n.val ≠ 0) := by
    intro g'
    cases g' with
    | ssZZ => decide
    | aut a => cases a <;> decide
  exact check g ⟨wordNibble w, nibble_lt_16 w⟩

theorem evalCl2_gen_Iw (g : NatGen) : evalCl2 (natGenCl2 g) (Iw 2) = Iw 2 := by
  cases g with
  | ssZZ => decide
  | aut a => cases a <;> decide

theorem skew2_comm_phase (u v : Word 2) :
    Word.mul u v = bump (phase (skew2 u v)) (Word.mul v u) := by
  apply extWord
  · exact xor_comm_mask u.x v.x
  · exact xor_comm_mask u.z v.z
  · simp only [Word.mul, bump, skew2, dot_symm v.z u.x]
    exact (by decide : ∀ (up vp : Fin 4) (b1 b2 : Bool),
      up + vp + phase b1 = (vp + up + phase b2) + phase (b1 ^^ b2))
      u.p v.p (dot u.z v.x) (dot u.x v.z)

theorem bump2_ne_self_word2 (w : Word 2) : bump 2 w ≠ w := by
  intro h
  have hp : w.p + 2 = w.p := congrArg SignedWord.p h
  revert hp
  exact (by decide : ∀ p : Fin 4, p + 2 ≠ p) w.p

theorem evalCl2_gen_skew2 (g : NatGen) (u v : Word 2) :
    skew2 (evalCl2 (natGenCl2 g) u) (evalCl2 (natGenCl2 g) v) = skew2 u v := by
  have h1 := skew2_comm_phase u v
  have h2 := skew2_comm_phase (evalCl2 (natGenCl2 g) u) (evalCl2 (natGenCl2 g) v)
  have h3 := congrArg (evalCl2 (natGenCl2 g)) h1
  rw [evalCl2_gen_mul, evalCl2_bump_any, evalCl2_gen_mul] at h3
  rw [h2] at h3
  cases hs1 : skew2 (evalCl2 (natGenCl2 g) u) (evalCl2 (natGenCl2 g) v) <;>
  cases hs2 : skew2 u v
  · rfl
  · rw [hs1, hs2] at h3
    change bump 0 _ = bump 2 _ at h3
    have h0 : ∀ w : Word 2, bump 0 w = w := fun w => extWord rfl rfl (by simp [bump])
    rw [h0] at h3
    exact absurd h3.symm (bump2_ne_self_word2 _)
  · rw [hs1, hs2] at h3
    change bump 2 _ = bump 0 _ at h3
    have h0 : ∀ w : Word 2, bump 0 w = w := fun w => extWord rfl rfl (by simp [bump])
    rw [h0] at h3
    exact absurd h3 (bump2_ne_self_word2 _)
  · rfl

theorem compCl2_gen_valid (c : Cl2) (g : NatGen) (hv : ValidCl2 c = true) :
    ValidCl2 (compCl2 c (natGenCl2 g)) = true := by
  have hherm (w : Word 2) (hw : isHermNonId2 w = true) :
      isHermNonId2 (evalCl2 (natGenCl2 g) w) = true := by
    simp only [isHermNonId2, Bool.and_eq_true] at hw ⊢
    refine ⟨by rw [evalCl2_gen_nonId]; exact hw.1, ?_⟩
    simp only [decide_eq_true_eq] at hw ⊢
    rw [← evalCl2_gen_mul, hw.2, evalCl2_gen_Iw]
  simp only [ValidCl2, compCl2, evalCl2_gen_skew2] at hv ⊢
  simp only [Bool.and_eq_true] at hv ⊢
  rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨hherm _ hx0, hherm _ hx1⟩, hherm _ hz0⟩, hherm _ hz1⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩

theorem evalNat_valid (w : List NatGen) : ValidCl2 (evalNat w) = true := by
  have h0 : ValidCl2 idCl2 = true := by decide
  have aux : ∀ (l : List NatGen) (c : Cl2), ValidCl2 c = true →
      ValidCl2 (l.foldl (fun acc g => compCl2 acc (natGenCl2 g)) c) = true := by
    intro l
    induction l with
    | nil => intro c hc; exact hc
    | cons g rest ih => intro c hc; exact ih _ (compCl2_gen_valid c g hc)
  exact aux w idCl2 h0

inductive SympBST where
  | leaf
  | node (l : SympBST) (key : Nat) (tier : Nat) (w : List NatGen) (r : SympBST)

def sp720BST : SympBST :=
(.node
  (.node
    (.node
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    4680 0 [.aut .hswap]
                    .leaf)
                  4682 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                  .leaf)
                4696 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    4698 1 [.ssZZ, .aut .hswap]
                    .leaf)
                  4713 0 [.aut .czZ1, .aut .hswap]
                  .leaf))
              4715 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    4729 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  4731 1 [.aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                5064 0 [.aut .hswap, .aut .cxswap, .aut .swap]
                (.node
                  (.node
                    .leaf
                    5067 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  5080 1 [.aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf)))
            5083 1 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    5097 1 [.aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  5098 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
                  .leaf)
                5113 0 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap]
                (.node
                  (.node
                    .leaf
                    5114 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  6210 3 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))
              6218 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    6226 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  6234 2 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf)
                6339 3 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  .leaf
                  6347 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
                  .leaf))))
          6355 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    6363 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  6498 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf)
                6507 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    6514 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  6523 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                  .leaf))
              6627 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    6634 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                    .leaf)
                  6643 3 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf)
                6650 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    6722 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                    .leaf)
                  6728 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)))
            6738 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    6744 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
                    .leaf)
                  6883 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)
                6889 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    6899 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                    .leaf)
                  6905 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
                  .leaf))
              7010 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    7017 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
                    .leaf)
                  7026 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)
                7033 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                (.node
                  .leaf
                  7107 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)))))
        7112 1 [.aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    7123 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ]
                    .leaf)
                  7128 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
                  .leaf)
                8580 0 [.aut .hswap, .aut .swap]
                (.node
                  (.node
                    .leaf
                    8581 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                    .leaf)
                  8598 0 [.aut .czZ1, .aut .hswap, .aut .swap]
                  .leaf))
              8599 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    8612 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
                    .leaf)
                  8613 1 [.ssZZ, .aut .hswap, .aut .swap]
                  .leaf)
                8630 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
                (.node
                  (.node
                    .leaf
                    8631 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  9156 0 [.aut .hswap, .aut .cxswap]
                  .leaf)))
            9159 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    9173 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  9174 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                  .leaf)
                9188 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    9191 1 [.ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  9205 1 [.aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf))
              9206 0 [.aut .czZ1, .aut .hswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    9345 3 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  9349 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap, .aut .cxswap]
                  .leaf)
                9377 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                (.node
                  .leaf
                  9381 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))))
          9411 3 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    9415 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap, .aut .swap]
                    .leaf)
                  9443 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ]
                  .leaf)
                9447 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    9601 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ]
                    .leaf)
                  9604 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf))
              9633 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
              (.node
                (.node
                  (.node
                    .leaf
                    9636 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap]
                    .leaf)
                  9683 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ]
                  .leaf)
                9686 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
                (.node
                  .leaf
                  9715 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf)))
            9718 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    9873 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ]
                    .leaf)
                  9879 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf)
                9905 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    9911 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  9939 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))
              9941 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    9971 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  9973 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ]
                  .leaf)
                10129 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ]
                (.node
                  .leaf
                  10134 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap]
                  .leaf))))))
      10161 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    10166 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  10179 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                  .leaf)
                10180 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    10211 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ]
                    .leaf)
                  10212 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap]
                  .leaf))
              12684 0 [.aut .hswap, .aut .cxswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    12685 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  12702 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf)
                12703 0 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    12718 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  12719 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf)))
            12732 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    12733 1 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  12876 0 [.aut .hswap, .aut .swap, .aut .cxswap]
                  .leaf)
                12878 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
                (.node
                  (.node
                    .leaf
                    12893 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                    .leaf)
                  12895 1 [.aut .swap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf))
              12909 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
              (.node
                (.node
                  (.node
                    .leaf
                    12911 0 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap]
                    .leaf)
                  12924 1 [.aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf)
                12926 1 [.ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                (.node
                  .leaf
                  15426 3 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf))))
          15438 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    15474 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  15486 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf)
                15489 3 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    15501 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap]
                    .leaf)
                  15537 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf))
              15549 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    15698 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  15711 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                15714 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                (.node
                  .leaf
                  15727 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf)))
            15745 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    15756 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  15793 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                15804 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    15938 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                    .leaf)
                  15948 1 [.aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf))
              15986 2 [.ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    15996 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  16017 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                16031 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  .leaf
                  16033 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                  .leaf)))))
        16047 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    16210 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  16221 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                  .leaf)
                16226 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    16237 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  16273 3 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf))
              16286 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    16289 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  16302 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                  .leaf)
                16920 3 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    16922 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                    .leaf)
                  16956 3 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf)))
            16958 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    16984 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
                    .leaf)
                  16986 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ]
                  .leaf)
                17020 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    17022 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  18072 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))
              18078 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    18106 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  18108 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                  .leaf)
                18136 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                (.node
                  .leaf
                  18142 2 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))))
          18170 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    18172 3 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  18450 0 [.aut .swap]
                  .leaf)
                18458 1 [.aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    18514 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  18522 1 [.aut .swap, .ssZZ]
                  .leaf))
              18582 0 [.aut .swap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    18590 1 [.aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                    .leaf)
                  18646 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf)
                18654 1 [.aut .swap, .aut .czZ1, .ssZZ]
                (.node
                  .leaf
                  18962 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)))
            18968 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    19026 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap]
                    .leaf)
                  19032 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)
                19126 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    19132 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
                    .leaf)
                  19190 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf))
              19196 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    19506 0 [.aut .cxswap]
                    .leaf)
                  19518 1 [.aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                19570 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                (.node
                  .leaf
                  19582 1 [.ssZZ, .aut .cxswap]
                  .leaf)))))))
    19638 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
    (.node
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    19642 1 [.ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  19702 0 [.aut .cxswap, .aut .czZ1]
                  .leaf)
                19706 1 [.aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    20018 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                    .leaf)
                  20028 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                  .leaf))
              20082 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    20092 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
                    .leaf)
                  20118 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap, .aut .hswap]
                  .leaf)
                20120 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    20182 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                    .leaf)
                  20184 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                  .leaf)))
            21016 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    21018 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                    .leaf)
                  21053 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf)
                21055 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    21064 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                    .leaf)
                  21066 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap]
                  .leaf))
              21101 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    21103 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap]
                    .leaf)
                  22424 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ]
                  .leaf)
                22431 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                (.node
                  .leaf
                  22458 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf))))
          22461 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    22472 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
                    .leaf)
                  22479 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf)
                22506 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    22509 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ]
                    .leaf)
                  22546 1 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf))
              22554 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    22594 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  22602 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf)
                22679 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                (.node
                  .leaf
                  22687 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                  .leaf)))
            22727 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    22735 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                    .leaf)
                  23058 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap]
                  .leaf)
                23064 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    23106 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  23112 1 [.aut .hswap, .ssZZ]
                  .leaf))
              23223 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap]
              (.node
                (.node
                  (.node
                    .leaf
                    23229 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  23271 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                  .leaf)
                23277 1 [.aut .czZ1, .aut .hswap, .ssZZ]
                (.node
                  .leaf
                  23858 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf)))))
        23871 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    23906 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                    .leaf)
                  23919 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                  .leaf)
                23991 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    23994 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  24039 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf))
              24042 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    24370 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                    .leaf)
                  24381 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                  .leaf)
                24418 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    24429 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                    .leaf)
                  24471 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                  .leaf)))
            24472 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    24519 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                    .leaf)
                  24520 1 [.aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                  .leaf)
                25113 3 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    25115 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  25149 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap, .ssZZ]
                  .leaf))
              25151 3 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    25181 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                    .leaf)
                  25183 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf)
                25209 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  .leaf
                  25211 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf))))
          25737 3 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    25741 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .hswap]
                    .leaf)
                  25771 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf)
                25775 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    25803 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap]
                    .leaf)
                  25807 3 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf))
              25833 2 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    25837 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  26898 0 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .czZ1]
                  .leaf)
                26907 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                (.node
                  .leaf
                  26994 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                  .leaf)))
            27003 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    27012 0 [.aut .hswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  27021 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                27108 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    27117 1 [.ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  27410 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                  .leaf))
              27417 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    27506 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap]
                    .leaf)
                  27513 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                  .leaf)
                27556 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                (.node
                  .leaf
                  27567 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                  .leaf))))))
      27588 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap]
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    27599 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  27954 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)
                27967 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    27986 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  27999 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf))
              28036 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    28041 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  28132 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)
                28137 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    28466 0 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  28477 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf)))
            28498 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    28509 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  28580 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                28587 1 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    28612 0 [.aut .hswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  28619 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf))
              29209 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    29211 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  29244 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap]
                  .leaf)
                29246 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                (.node
                  .leaf
                  29260 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap]
                  .leaf))))
          29262 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    29289 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  29291 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap]
                  .leaf)
                30089 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                (.node
                  (.node
                    .leaf
                    30092 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  30123 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                  .leaf))
              30126 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap]
              (.node
                (.node
                  (.node
                    .leaf
                    30171 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  30174 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                30201 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap]
                (.node
                  .leaf
                  30204 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap]
                  .leaf)))
            30994 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    31003 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  31074 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf)
                31083 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    31109 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  31116 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf))
              31221 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    31228 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  31506 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                  .leaf)
                31513 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                (.node
                  .leaf
                  31586 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf)))))
        31593 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    31653 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  31662 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                31701 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    31710 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  31794 1 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf))
              31806 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1, .aut .swap]
              (.node
                (.node
                  (.node
                    .leaf
                    31810 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  31822 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                31877 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1, .aut .swap]
                (.node
                  (.node
                    .leaf
                    31881 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  31989 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)))
            31993 1 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    32306 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  32316 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                  .leaf)
                32322 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    32332 1 [.aut .hswap, .aut .swap, .ssZZ, .aut .cxswap]
                    .leaf)
                  32421 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))
              32427 1 [.aut .czZ1, .aut .hswap, .aut .swap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    32469 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  32475 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                  .leaf)
                33060 3 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  .leaf
                  33061 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf))))
          33084 3 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    33085 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  33188 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                  .leaf)
                33189 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    33212 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                    .leaf)
                  33213 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))
              33825 0 []
              (.node
                (.node
                  (.node
                    .leaf
                    33829 1 [.aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  33897 0 [.aut .czZ1]
                  .leaf)
                33901 1 [.aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                (.node
                  .leaf
                  33953 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                  .leaf)))
            33957 1 [.ssZZ]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    34025 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  34029 1 [.aut .czZ1, .ssZZ]
                  .leaf)
                34081 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    34084 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                    .leaf)
                  34169 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf))
              34172 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    34209 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  34212 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf)
                34297 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                (.node
                  .leaf
                  34300 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf))))))))
  35172 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
  (.node
    (.node
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    35181 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                    .leaf)
                  35189 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf)
                35196 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    35300 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
                    .leaf)
                  35309 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf))
              35317 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    35324 3 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  35889 0 [.aut .cxswap, .aut .swap]
                  .leaf)
                35901 1 [.aut .cxswap, .aut .czZ1, .aut .swap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    35957 1 [.ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap]
                    .leaf)
                  35961 1 [.aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf)))
            36017 1 [.aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    36029 1 [.ssZZ, .aut .cxswap, .aut .swap]
                    .leaf)
                  36085 1 [.aut .cxswap, .aut .swap, .ssZZ]
                  .leaf)
                36089 0 [.aut .cxswap, .aut .czZ1, .aut .swap]
                (.node
                  (.node
                    .leaf
                    36145 1 [.aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                    .leaf)
                  36156 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf))
              36196 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    36201 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  36273 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                  .leaf)
                36284 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
                (.node
                  .leaf
                  36324 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf))))
          36329 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    37158 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  37159 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                  .leaf)
                37182 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                (.node
                  (.node
                    .leaf
                    37183 3 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  37294 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf))
              37295 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    37302 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                    .leaf)
                  37303 2 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                38433 0 [.aut .czZ1, .aut .hswap, .aut .czZ1]
                (.node
                  .leaf
                  38439 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                  .leaf)))
            38472 0 [.aut .hswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    38478 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  38577 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                38583 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    38616 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  38622 1 [.ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf))
              38689 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    38694 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  38744 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf)
                38751 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                (.node
                  .leaf
                  38833 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf)))))
        38838 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    38856 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  38863 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf)
                38982 3 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                (.node
                  (.node
                    .leaf
                    38990 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  38999 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                  .leaf))
              39007 2 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    39111 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  39119 3 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                  .leaf)
                39126 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    39134 2 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  40497 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap]
                  .leaf)))
            40511 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    40518 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  40520 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf)
                40609 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    40623 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  40662 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf))
              40664 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    40753 0 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  40766 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
                  .leaf)
                40791 1 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                (.node
                  .leaf
                  40792 1 [.aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                  .leaf))))
          40865 1 [.aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    40878 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  40903 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
                  .leaf)
                40904 0 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    41252 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
                    .leaf)
                  41253 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf))
              41278 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    41279 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
                    .leaf)
                  41348 1 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)
                41349 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
                (.node
                  .leaf
                  41374 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)))
            41375 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    42017 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  42021 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)
                42091 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    42095 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap]
                    .leaf)
                  42113 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
                  .leaf))
              42117 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    42187 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
                    .leaf)
                  42191 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                  .leaf)
                42273 1 [.aut .hswap, .ssZZ, .aut .hswap]
                (.node
                  .leaf
                  42276 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                  .leaf))))))
      42363 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap]
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    42366 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                    .leaf)
                  42369 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                  .leaf)
                42372 1 [.aut .hswap, .aut .swap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    42459 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                    .leaf)
                  42462 1 [.aut .czZ1, .aut .hswap, .aut .swap, .ssZZ]
                  .leaf))
              43876 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    43887 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap]
                    .leaf)
                  43893 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)
                43902 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    43972 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                    .leaf)
                  43983 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                  .leaf)))
            43989 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    43998 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                    .leaf)
                  44593 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)
                44607 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    44661 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  44667 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf))
              44689 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    44703 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap]
                    .leaf)
                  44757 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                  .leaf)
                44763 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                (.node
                  .leaf
                  44849 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap]
                  .leaf))))
          44862 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    44900 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap]
                    .leaf)
                  44907 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf)
                44945 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    44958 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  44996 1 [.aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf))
              45003 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    45350 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  45351 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                45372 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                (.node
                  .leaf
                  45373 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                  .leaf)))
            45452 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    45453 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  45462 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                45463 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    46625 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                    .leaf)
                  46631 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf))
              46666 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    46668 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap]
                    .leaf)
                  46737 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf)
                46743 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                (.node
                  .leaf
                  46842 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                  .leaf)))))
        46844 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    46881 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  46886 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                46938 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    46941 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  46993 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf))
              46998 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    47082 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  47085 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
                  .leaf)
                47686 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    47692 1 [.aut .hswap, .aut .swap, .ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  47703 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap, .aut .czZ1]
                  .leaf)))
            47709 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    47847 1 [.aut .czZ1, .aut .hswap, .aut .swap, .ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  47853 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap, .ssZZ]
                  .leaf)
                47862 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    47868 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  48177 1 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                  .leaf))
              48189 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    48198 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  48202 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf)
                48257 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  .leaf
                  48269 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                  .leaf))))
          48374 1 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .czZ1]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    48378 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap]
                    .leaf)
                  48433 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
                  .leaf)
                48444 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    48471 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  48474 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                  .leaf))
              48513 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    48524 1 [.aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  48615 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                  .leaf)
                48618 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap]
                (.node
                  .leaf
                  49944 3 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf)))
            49947 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    49956 3 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
                    .leaf)
                  49959 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1, .aut .cxswap]
                  .leaf)
                50136 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    50139 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  50148 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                  .leaf))
              50151 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    50211 0 [.aut .swap, .aut .cxswap]
                    .leaf)
                  50215 1 [.aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap, .aut .czZ1]
                  .leaf)
                50283 1 [.aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap]
                (.node
                  .leaf
                  50287 0 [.aut .swap, .aut .czZ1, .aut .cxswap]
                  .leaf)))))))
    50347 1 [.aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap]
    (.node
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    50351 1 [.aut .swap, .aut .cxswap, .ssZZ]
                    .leaf)
                  50403 1 [.aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ]
                  .leaf)
                50407 1 [.aut .swap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    50979 1 [.aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  50980 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf))
              51032 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    51039 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  51096 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                51103 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    51171 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
                    .leaf)
                  51172 2 [.ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)))
            51219 0 [.aut .cxswap, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    51227 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap]
                    .leaf)
                  51287 1 [.ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                  .leaf)
                51295 1 [.aut .cxswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    51351 1 [.aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  51359 0 [.aut .cxswap, .aut .czZ1, .aut .cxswap]
                  .leaf))
              51411 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    51419 1 [.ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  51987 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                51992 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                (.node
                  .leaf
                  52068 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf))))
          52079 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    52132 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  52143 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                  .leaf)
                52179 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    52184 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  53079 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap]
                  .leaf))
              53080 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    53092 3 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  53099 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap]
                  .leaf)
                53143 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
                (.node
                  .leaf
                  53144 3 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                  .leaf)))
            53156 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    53163 2 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  54040 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf)
                54043 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                (.node
                  (.node
                    .leaf
                    54053 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  54054 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                  .leaf))
              54216 1 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    54219 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  54261 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                  .leaf)
                54262 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  .leaf
                  54563 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                  .leaf)))))
        54566 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    54651 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  54654 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                  .leaf)
                54699 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    54702 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                    .leaf)
                  54771 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                  .leaf))
              54774 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    54819 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                    .leaf)
                  54821 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                  .leaf)
                54856 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    54862 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap]
                    .leaf)
                  54936 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf)))
            54942 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    55027 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                    .leaf)
                  55029 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf)
                55315 1 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    55323 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                    .leaf)
                  55366 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf))
              55374 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    55446 1 [.aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                    .leaf)
                  55454 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf)
                55491 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .czZ1]
                (.node
                  .leaf
                  55499 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf))))
          56083 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    56088 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  56181 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .cxswap, .aut .swap]
                  .leaf)
                56190 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    56229 2 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ]
                    .leaf)
                  56238 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap]
                  .leaf))
              56259 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    56264 1 [.aut .hswap, .ssZZ, .aut .cxswap, .aut .swap]
                    .leaf)
                  56902 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                56904 1 [.aut .hswap, .aut .czZ1, .ssZZ]
                (.node
                  .leaf
                  56949 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)))
            56955 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    56982 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
                    .leaf)
                  56984 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                56997 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ]
                (.node
                  (.node
                    .leaf
                    57003 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  58137 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf))
              58138 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    58148 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  58151 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf)
                58308 1 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                (.node
                  .leaf
                  58311 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .czZ1]
                  .leaf))))))
      58361 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .czZ1]
      (.node
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    58362 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ]
                    .leaf)
                  58403 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap]
                  .leaf)
                58407 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    58473 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap]
                    .leaf)
                  58477 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap]
                  .leaf))
              58505 2 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    58509 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap]
                    .leaf)
                  58563 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap]
                  .leaf)
                58567 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                (.node
                  (.node
                    .leaf
                    59171 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                    .leaf)
                  59172 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf)))
            59226 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    59229 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap]
                    .leaf)
                  59322 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf)
                59325 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    59331 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                    .leaf)
                  59332 1 [.aut .hswap, .ssZZ, .aut .cxswap]
                  .leaf))
              59667 1 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    59674 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                    .leaf)
                  59748 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf)
                59757 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                (.node
                  .leaf
                  59780 1 [.aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                  .leaf))))
          59789 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    59891 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .cxswap]
                    .leaf)
                  59898 2 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                  .leaf)
                59923 1 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    59929 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  59991 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap]
                  .leaf))
              59997 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    60087 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap]
                    .leaf)
                  60093 1 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap]
                  .leaf)
                60147 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap]
                (.node
                  .leaf
                  60153 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap]
                  .leaf)))
            60759 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    60762 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .czZ1, .ssZZ]
                    .leaf)
                  60772 2 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                  .leaf)
                60777 1 [.aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    60804 1 [.aut .hswap, .aut .swap, .aut .czZ1, .ssZZ]
                    .leaf)
                  60809 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1, .ssZZ]
                  .leaf))
              60855 1 [.aut .czZ1, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    60858 2 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1, .ssZZ]
                    .leaf)
                  62233 3 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                  .leaf)
                62234 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                (.node
                  .leaf
                  62245 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                  .leaf)))))
        62246 3 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
        (.node
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    62421 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  62422 2 [.aut .czZ1, .aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                  .leaf)
                62441 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap]
                (.node
                  (.node
                    .leaf
                    62442 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  62755 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf))
              62758 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
              (.node
                (.node
                  (.node
                    .leaf
                    62841 2 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  62844 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ, .aut .hswap]
                  .leaf)
                62857 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
                (.node
                  (.node
                    .leaf
                    62860 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                    .leaf)
                  62931 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ]
                  .leaf)))
            62934 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    63011 0 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  63013 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                  .leaf)
                63050 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    63052 0 [.aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                    .leaf)
                  63162 1 [.ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                  .leaf))
              63164 1 [.aut .swap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
              (.node
                (.node
                  (.node
                    .leaf
                    63187 1 [.aut .swap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  63189 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                63763 0 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                (.node
                  .leaf
                  63770 1 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                  .leaf))))
          63861 1 [.ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
          (.node
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    63868 1 [.aut .cxswap, .aut .czZ1, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  63877 1 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1]
                  .leaf)
                63884 0 [.aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    63971 1 [.aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap, .aut .czZ1]
                    .leaf)
                  63978 1 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .cxswap, .aut .czZ1]
                  .leaf))
              64019 1 [.aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap]
              (.node
                (.node
                  (.node
                    .leaf
                    64025 2 [.aut .czZ1, .ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                    .leaf)
                  64070 2 [.aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                  .leaf)
                64076 1 [.aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                (.node
                  .leaf
                  64182 2 [.ssZZ, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                  .leaf)))
            64188 1 [.aut .czZ1, .aut .hswap, .aut .cxswap, .aut .cxswap, .ssZZ, .aut .hswap]
            (.node
              (.node
                (.node
                  (.node
                    .leaf
                    64227 1 [.aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                    .leaf)
                  64233 2 [.aut .cxswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .swap, .ssZZ]
                  .leaf)
                64582 3 [.ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                (.node
                  (.node
                    .leaf
                    64586 2 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .hswap, .aut .cxswap]
                    .leaf)
                  64629 2 [.aut .czZ1, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                  .leaf))
              64633 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap, .ssZZ, .aut .cxswap]
              (.node
                (.node
                  (.node
                    .leaf
                    64645 2 [.aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap, .aut .czZ1, .aut .swap, .aut .hswap, .ssZZ, .aut .hswap, .aut .cxswap]
                    .leaf)
                  64649 3 [.aut .hswap, .aut .czZ1, .ssZZ, .aut .cxswap, .aut .hswap, .ssZZ, .aut .hswap, .aut .czZ1, .aut .hswap, .aut .swap, .aut .cxswap, .ssZZ]
                  .leaf)
                64694 2 [.aut .hswap, .aut .cxswap, .aut .czZ1, .ssZZ, .aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .cxswap]
                (.node
                  .leaf
                  64698 2 [.aut .hswap, .aut .cxswap, .ssZZ, .aut .cxswap, .aut .czZ1, .aut .cxswap, .aut .hswap, .ssZZ, .aut .cxswap, .aut .czZ1]
                  .leaf)))))))))

def bstLookup : SympBST → Nat → Option (Nat × List NatGen)
  | .leaf, _ => none
  | .node l key tier w r, k =>
    if k < key then bstLookup l k
    else if key < k then bstLookup r k
    else some (tier, w)

def bstCount : SympBST → Nat
  | .leaf => 0
  | .node l _ _ _ r => 1 + bstCount l + bstCount r

def bstCountTier (targetTier : Nat) : SympBST → Nat
  | .leaf => 0
  | .node l _ tier _ r =>
    (if tier = targetTier then 1 else 0) + bstCountTier targetTier l + bstCountTier targetTier r

def isAutOnlyWord : List NatGen → Bool
  | [] => true
  | (.aut _) :: rest => isAutOnlyWord rest
  | .ssZZ :: _ => false

theorem isAutOnly_eq_autToNat {w : List NatGen} (h : isAutOnlyWord w = true) :
    ∃ wa : List AutGen, w = autToNat wa := by
  induction w with
  | nil => exact ⟨[], rfl⟩
  | cons g rest ih =>
    cases g with
    | ssZZ => simp [isAutOnlyWord] at h
    | aut a =>
      simp only [isAutOnlyWord] at h
      rcases ih h with ⟨wa, rfl⟩
      exact ⟨a :: wa, rfl⟩

def bstValidSound : SympBST → Bool
  | .leaf => true
  | .node l key tier w r =>
    (evalSympNat w == key) &&
    (ssCount w == tier) &&
    (if tier == 0 then isAutOnlyWord w else true) &&
    (decide (w.length ≤ 13)) &&
    bstValidSound l &&
    bstValidSound r

theorem bstLookup_sound : ∀ (t : SympBST) (k tier : Nat) (w : List NatGen),
    bstValidSound t = true → bstLookup t k = some (tier, w) →
    evalSympNat w = k ∧ ssCount w = tier ∧ (tier = 0 → isAutOnlyWord w = true) ∧ w.length ≤ 13
  | .leaf, _, _, _, _, h => by simp [bstLookup] at h
  | .node l key ntier nw r, k, tier, w, hv, hlk => by
    simp only [bstValidSound, Bool.and_eq_true, beq_iff_eq] at hv
    rcases hv with ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, hvl⟩, hvr⟩
    simp only [bstLookup] at hlk
    split at hlk
    · exact bstLookup_sound l k tier w hvl hlk
    · split at hlk
      · exact bstLookup_sound r k tier w hvr hlk
      · have hkeq : key = k := by omega
        injection hlk with hpair
        have ht : ntier = tier := congrArg Prod.fst hpair
        have hw : nw = w := congrArg Prod.snd hpair
        subst hkeq ht hw
        refine ⟨h1, h2, ?_, by simpa using h4⟩
        intro ht0; subst ht0; simpa using h3

def bstOrderedBounds (lo hi : Nat) : SympBST → Bool
  | .leaf => true
  | .node l key _ _ r =>
    decide (lo < key) && decide (key < hi) &&
    bstOrderedBounds lo key l && bstOrderedBounds key hi r

def bstStepClosed (root : SympBST) : SympBST → Bool
  | .leaf => true
  | .node l key tier _ r =>
    let c0 := match bstLookup root (stepSymp16 (.aut .swap) key) with | some (t', _) => t' == tier | none => false
    let c1 := match bstLookup root (stepSymp16 (.aut .cxswap) key) with | some (t', _) => t' == tier | none => false
    let c2 := match bstLookup root (stepSymp16 (.aut .hswap) key) with | some (t', _) => t' == tier | none => false
    let c3 := match bstLookup root (stepSymp16 (.aut .czZ1) key) with | some (t', _) => t' == tier | none => false
    let c4 := match bstLookup root (stepSymp16 .ssZZ key) with | some (t', _) => decide (t' ≤ tier + 1) | none => false
    c0 && c1 && c2 && c3 && c4 && bstStepClosed root l && bstStepClosed root r

def nibSkew (a b : Fin 16) : Bool :=
  let ax0 := decide ((a.val &&& 1) ≠ 0); let ax1 := decide ((a.val &&& 2) ≠ 0)
  let az0 := decide ((a.val &&& 4) ≠ 0); let az1 := decide ((a.val &&& 8) ≠ 0)
  let bx0 := decide ((b.val &&& 1) ≠ 0); let bx1 := decide ((b.val &&& 2) ≠ 0)
  let bz0 := decide ((b.val &&& 4) ≠ 0); let bz1 := decide ((b.val &&& 8) ≠ 0)
  ((az0 && bx0) ^^ (az1 && bx1)) ^^ ((ax0 && bz0) ^^ (ax1 && bz1))

theorem nibSkew_eq_skew2 (u v : Word 2) :
    nibSkew ⟨wordNibble u, nibble_lt_16 u⟩ ⟨wordNibble v, nibble_lt_16 v⟩ = skew2 u v := by
  have hu := signRead_bits (u.x 0) (u.x 1) (u.z 0) (u.z 1)
  have hv := signRead_bits (v.x 0) (v.x 1) (v.z 0) (v.z 1)
  dsimp only [nibSkew, wordNibble]
  rw [hu.1, hu.2.1, hu.2.2.1, hu.2.2.2, hv.1, hv.2.1, hv.2.2.1, hv.2.2.2]
  dsimp only [skew2, dot]
  simp only [crossing_eq_and, Bool.xor_false]
  rfl

def allSympInBST : Bool :=
  decide (
    ∀ n0 : Fin 16, n0.val ≠ 0 →
    ∀ n2 : Fin 16, n2.val ≠ 0 → nibSkew n0 n2 = true →
    ∀ n1 : Fin 16, n1.val ≠ 0 → nibSkew n0 n1 = false → nibSkew n1 n2 = false →
    ∀ n3 : Fin 16, n3.val ≠ 0 → nibSkew n0 n3 = false → nibSkew n2 n3 = false → nibSkew n1 n3 = true →
      (bstLookup sp720BST (n0.val + 16 * n1.val + 256 * n2.val + 4096 * n3.val)).isSome = true
  )

theorem sp720BST_certificates :
    bstValidSound sp720BST = true ∧
    bstOrderedBounds 0 65536 sp720BST = true ∧
    bstCount sp720BST = 720 ∧
    bstCountTier 0 sp720BST = 36 ∧
    bstCountTier 1 sp720BST = 324 ∧
    bstCountTier 2 sp720BST = 324 ∧
    bstCountTier 3 sp720BST = 36 ∧
    bstStepClosed sp720BST sp720BST = true ∧
    allSympInBST = true := by
  decide

theorem validCl2_in_sp720BST (c : Cl2) (hv : ValidCl2 c = true) :
    ∃ tier : Nat, ∃ w : List NatGen,
      bstLookup sp720BST (sympRead c) = some (tier, w) ∧
      evalSympNat w = sympRead c ∧
      ssCount w = tier ∧
      (tier = 0 → isAutOnlyWord w = true) ∧
      w.length ≤ 13 := by
  have hcert := sp720BST_certificates
  have hall := hcert.2.2.2.2.2.2.2.2
  unfold allSympInBST at hall
  rw [decide_eq_true_eq] at hall
  simp only [ValidCl2, isHermNonId2, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hv
  rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨nx0, _⟩, ⟨nx1, _⟩⟩, ⟨nz0, _⟩⟩, ⟨nz1, _⟩⟩, s02⟩, s13⟩, s01⟩, s03⟩, s12⟩, s23⟩
  let n0 : Fin 16 := ⟨wordNibble c.x0, nibble_lt_16 _⟩
  let n1 : Fin 16 := ⟨wordNibble c.x1, nibble_lt_16 _⟩
  let n2 : Fin 16 := ⟨wordNibble c.z0, nibble_lt_16 _⟩
  let n3 : Fin 16 := ⟨wordNibble c.z1, nibble_lt_16 _⟩
  have hsome := hall n0 nx0 n2 nz0 (by rw [nibSkew_eq_skew2]; exact s02)
                  n1 nx1 (by rw [nibSkew_eq_skew2]; exact s01) (by rw [nibSkew_eq_skew2]; exact s12)
                  n3 nz1 (by rw [nibSkew_eq_skew2]; exact s03) (by rw [nibSkew_eq_skew2]; exact s23)
                  (by rw [nibSkew_eq_skew2]; exact s13)
  change (bstLookup sp720BST (sympRead c)).isSome = true at hsome
  cases hlk : bstLookup sp720BST (sympRead c) with
  | none => rw [hlk] at hsome; contradiction
  | some pair =>
    rcases pair with ⟨tier, w⟩
    have hsnd := bstLookup_sound sp720BST (sympRead c) tier w hcert.1 hlk
    exact ⟨tier, w, rfl, hsnd.1, hsnd.2.1, hsnd.2.2.1, hsnd.2.2.2⟩

theorem full_signed_clifford_zero_residual_synthesis (c : Cl2) (hv : ValidCl2 c = true) :
    ∃ (tier : Nat) (w_full : List NatGen),
      bstLookup sp720BST (sympRead c) ≠ none ∧
      evalNat w_full = c ∧
      ssCount w_full = tier ∧
      w_full.length ≤ 22 := by
  rcases validCl2_in_sp720BST c hv with ⟨tier, w, hlk, hsymp, hss, _, hwlen⟩
  have hvw : ValidCl2 (evalNat w) = true := evalNat_valid w
  have hsw : sympRead (evalNat w) = sympRead c := (sympRead_evalNat w).trans hsymp
  rcases signDiff_pauli_left (evalNat w) c hvw hv hsw with ⟨m, hm⟩
  let w_full := autToNat (pauliAutWord m) ++ w
  refine ⟨tier, w_full, by rw [hlk]; simp, ?_, ?_, ?_⟩
  · rw [evalNat_pauli_prepend, hm]
  · rw [ssCount_append, ssCount_autToNat, Nat.zero_add, hss]
  · simp only [w_full, List.length_append, autToNat, List.length_map]
    have hplen := (all_16_paulis_in_G_aut m).1
    omega

theorem bstLookup_self : ∀ (t : SympBST) (lo hi : Nat),
    bstOrderedBounds lo hi t = true →
    (∀ (k tier : Nat) (w : List NatGen), bstLookup t k = some (tier, w) → lo < k ∧ k < hi) ∧
    (∀ (root : SympBST), bstStepClosed root t = true →
      ∀ (k tier : Nat) (w : List NatGen), bstLookup t k = some (tier, w) →
        (∀ a : AutGen, ∃ w', bstLookup root (stepSymp16 (.aut a) k) = some (tier, w')) ∧
        (∃ t' w', bstLookup root (stepSymp16 .ssZZ k) = some (t', w') ∧ t' ≤ tier + 1))
  | .leaf, _, _, _ => ⟨fun _ _ _ h => by simp [bstLookup] at h, fun _ _ _ _ _ h => by simp [bstLookup] at h⟩
  | .node l key ntier _ r, lo, hi, hord => by
    simp only [bstOrderedBounds, Bool.and_eq_true, decide_eq_true_eq] at hord
    rcases hord with ⟨⟨⟨hlo, hhi⟩, hordL⟩, hordR⟩
    have ihL := bstLookup_self l lo key hordL
    have ihR := bstLookup_self r key hi hordR
    refine ⟨?_, ?_⟩
    · intro k tier w hlk
      simp only [bstLookup] at hlk
      split at hlk
      · exact ⟨(ihL.1 k tier w hlk).1, Nat.lt_trans (ihL.1 k tier w hlk).2 hhi⟩
      · split at hlk
        · exact ⟨Nat.lt_trans hlo (ihR.1 k tier w hlk).1, (ihR.1 k tier w hlk).2⟩
        · have hk : k = key := by omega
          subst hk; exact ⟨hlo, hhi⟩
    · intro root hcl k tier w hlk
      simp only [bstStepClosed, Bool.and_eq_true] at hcl
      rcases hcl with ⟨⟨⟨⟨⟨⟨c0, c1⟩, c2⟩, c3⟩, c4⟩, hclL⟩, hclR⟩
      simp only [bstLookup] at hlk
      split at hlk
      · exact ihL.2 root hclL k tier w hlk
      · split at hlk
        · exact ihR.2 root hclR k tier w hlk
        · have hk : k = key := by omega
          injection hlk with hp
          have ht : ntier = tier := congrArg Prod.fst hp
          subst hk ht
          refine ⟨?_, ?_⟩
          · intro a
            cases a with
            | swap =>
              cases hs : bstLookup root (stepSymp16 (.aut .swap) k) with
              | none => rw [hs] at c0; contradiction
              | some p => rcases p with ⟨t', w'⟩; rw [hs, beq_iff_eq] at c0; subst c0; exact ⟨w', rfl⟩
            | cxswap =>
              cases hs : bstLookup root (stepSymp16 (.aut .cxswap) k) with
              | none => rw [hs] at c1; contradiction
              | some p => rcases p with ⟨t', w'⟩; rw [hs, beq_iff_eq] at c1; subst c1; exact ⟨w', rfl⟩
            | hswap =>
              cases hs : bstLookup root (stepSymp16 (.aut .hswap) k) with
              | none => rw [hs] at c2; contradiction
              | some p => rcases p with ⟨t', w'⟩; rw [hs, beq_iff_eq] at c2; subst c2; exact ⟨w', rfl⟩
            | czZ1 =>
              cases hs : bstLookup root (stepSymp16 (.aut .czZ1) k) with
              | none => rw [hs] at c3; contradiction
              | some p => rcases p with ⟨t', w'⟩; rw [hs, beq_iff_eq] at c3; subst c3; exact ⟨w', rfl⟩
          · cases hs : bstLookup root (stepSymp16 .ssZZ k) with
            | none => rw [hs] at c4; contradiction
            | some p =>
              rcases p with ⟨t', w'⟩
              rw [hs, decide_eq_true_eq] at c4
              exact ⟨t', w', rfl, c4⟩

theorem optimal_ssCount_lower_bound (w : List NatGen) :
    ∃ (tier : Nat) (w0 : List NatGen),
      bstLookup sp720BST (sympRead (evalNat w)) = some (tier, w0) ∧ tier ≤ ssCount w := by
  have hcert := sp720BST_certificates
  have hstep := (bstLookup_self sp720BST 0 65536 hcert.2.1).2 sp720BST hcert.2.2.2.2.2.2.2.1
  rw [sympRead_evalNat]
  have aux : ∀ (l : List NatGen) (s tier : Nat) (w0 : List NatGen) (acc : Nat),
      bstLookup sp720BST s = some (tier, w0) →
      tier ≤ acc →
      ∃ (tF : Nat) (wF : List NatGen),
        bstLookup sp720BST (l.foldl (fun a g => stepSymp16 g a) s) = some (tF, wF) ∧
        tF ≤ l.foldl (fun a g => match g with | .ssZZ => a + 1 | .aut _ => a) acc := by
    intro l
    induction l with
    | nil => intro s tier w0 acc hlk hle; exact ⟨tier, w0, hlk, hle⟩
    | cons g rest ih =>
      intro s tier w0 acc hlk hle
      have hcl := hstep s tier w0 hlk
      cases g with
      | aut a =>
        rcases hcl.1 a with ⟨w', hw'⟩
        exact ih (stepSymp16 (.aut a) s) tier w' acc hw' hle
      | ssZZ =>
        rcases hcl.2 with ⟨t', w', hw', ht'⟩
        exact ih (stepSymp16 .ssZZ s) t' w' (acc + 1) hw' (by omega)
  have hid : bstLookup sp720BST (sympRead idCl2) = some (0, []) := by decide
  exact aux w (sympRead idCl2) 0 [] 0 hid (Nat.le_refl 0)

theorem exact_G_aut_characterization (c : Cl2) :
    (∃ wa : List AutGen, evalAut wa = c) ↔
    (ValidCl2 c = true ∧ ∃ w0 : List NatGen, bstLookup sp720BST (sympRead c) = some (0, w0)) := by
  constructor
  · rintro ⟨wa, rfl⟩
    have heq : evalAut wa = evalNat (autToNat wa) := by
      have aux : ∀ (l : List AutGen) (a : Cl2),
          l.foldl (fun acc g => compCl2 acc (autGenCl2 g)) a =
          (l.map NatGen.aut).foldl (fun acc g => compCl2 acc (natGenCl2 g)) a := by
        intro l; induction l with
        | nil => intro a; rfl
        | cons g rest ih => intro a; simp only [List.foldl_cons, List.map_cons, natGenCl2]; exact ih _
      exact aux wa idCl2
    rw [heq]
    refine ⟨evalNat_valid _, ?_⟩
    rcases optimal_ssCount_lower_bound (autToNat wa) with ⟨tier, w0, hlk, hle⟩
    rw [ssCount_autToNat] at hle
    have ht0 : tier = 0 := Nat.eq_zero_of_le_zero hle
    subst ht0
    exact ⟨w0, hlk⟩
  · rintro ⟨hv, w0, hlk⟩
    rcases validCl2_in_sp720BST c hv with ⟨tier, w, hlk2, hsymp, _, haut0, _⟩
    rw [hlk] at hlk2
    injection hlk2 with hp
    have ht0 : 0 = tier := congrArg Prod.fst hp
    rcases isAutOnly_eq_autToNat (haut0 ht0.symm) with ⟨wa, rfl⟩
    have heq : evalNat (autToNat wa) = evalAut wa := by
      have aux : ∀ (l : List AutGen) (a : Cl2),
          (l.map NatGen.aut).foldl (fun acc g => compCl2 acc (natGenCl2 g)) a =
          l.foldl (fun acc g => compCl2 acc (autGenCl2 g)) a := by
        intro l; induction l with
        | nil => intro a; rfl
        | cons g rest ih => intro a; simp only [List.foldl_cons, List.map_cons, natGenCl2]; exact ih _
      exact aux wa idCl2
    have hsw : sympRead (evalAut wa) = sympRead c := by
      rw [← heq, sympRead_evalNat, hsymp]
    have hvw : ValidCl2 (evalAut wa) = true := by
      rw [← heq]; exact evalNat_valid _
    rcases signDiff_pauli_left (evalAut wa) c hvw hv hsw with ⟨m, hm⟩
    exact ⟨pauliAutWord m ++ wa, (evalAut_pauli_prepend m wa).trans hm⟩

end C4HelixStudy

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms C4HelixStudy.compiled_action_chain
#print axioms C4HelixStudy.spanMap_injective
#print axioms C4HelixStudy.code_self_orthogonal
#print axioms C4HelixStudy.stab20_mul
#print axioms C4HelixStudy.all_gadgets_preserve_stab20
#print axioms C4HelixStudy.physCZ_typo3_breaks_stabilizer
#print axioms C4HelixStudy.physical_gadget_logical_actions
#print axioms C4HelixStudy.bridge_20q_to_2q
#print axioms C4HelixStudy.explicit_symplectic_collisions
#print axioms C4HelixStudy.no_unsigned_symplectic_decoder
#print axioms C4HelixStudy.attaining_4bit_pauli_frame_decoder
#print axioms C4HelixStudy.four_bits_strictly_necessary
#print axioms C4HelixStudy.all_16_paulis_in_G_aut
#print axioms C4HelixStudy.zero_residual_standard_clifford_table
#print axioms C4HelixStudy.sp720BST_certificates
#print axioms C4HelixStudy.full_signed_clifford_zero_residual_synthesis
#print axioms C4HelixStudy.optimal_ssCount_lower_bound
#print axioms C4HelixStudy.exact_G_aut_characterization
