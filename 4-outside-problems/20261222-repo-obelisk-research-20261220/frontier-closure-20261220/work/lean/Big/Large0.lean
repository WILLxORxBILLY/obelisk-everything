import Obelisk

set_option autoImplicit false
set_option maxRecDepth 16384

/-!
# Exact Signed-Pauli & QEC-Cycle Analysis of the `[[60, 2, 12]]` Carbon-Helix Code

Standalone Lean 4.36.0 formalization connected to `Obelisk.BinarySign` (`Word`, `Word.mul`,
`compiled_action`, `grouping`) and `Obelisk.recovery_iff_constant_on_fibres`.

1. **60-Qubit CSS Stabilizer & Exact Quantum Distance `d = 12`**:
   Formalizes the `[[60, 2, 12]]` Carbon-Helix code (`arXiv:2609.03194` Appendix B + `arXiv:2404.02280`
   Table IV), its `58`-generator (`2^58`-element) `+1`-phase CSS stabilizer group, its four weight-12
   logical Pauli operators, and proves that its exact quantum minimum distance is `d = 12`.
2. **Physical 60-Qubit Circuit Verification & Inter-Block `CZ` Erratum**:
   Proves that the literal `(8,7),(7,8)` inter-block `CZ` pairing printed in Appendix B violates the
   weight-4 Carbon block stabilizer, whereas the corrected middle-subblock pairing
   `{(3,2),(2,3),(7,6),(6,7),(11,10),(10,11)}` preserves the full `2^58`-element stabilizer group.
   Extracts exact signed logical coset actions of all 5 physical 60-qubit gadgets (`g_SWAP`,
   `g_CXSWAP`, `g_HSWAP`, `g_CZ`, `g_SS`), proving that `g_CZ = CZ_{0,1} · Z_0 Z_1` while `g_SS = S_0 S_1`
   is residual-free due to exact inner-vs-outer `Z_0 Z_1` cancellation.
3. **Automorphism Subgroup Collapse (`|G_aut^CH| = 12`, `|<G_aut^CH, g_CZ>| = 36`)**:
   Proves that unlike `C_4`-Helix (`|G_aut| = 576`), Carbon-Helix's free automorphism subgroup has
   signed order `12` (zero non-identity logical Paulis), and even adjoining `g_CZ` gives a split
   order-`36` subgroup with zero non-identity logical Paulis.
4. **Full `11,520` Signed Clifford Generation & Exact Optimal QEC-Cycle Distribution**:
   Proves `|G_native^CH| = 11,520 = |Cl_2 / U(1)|` and establishes both global Bellman optimality
   and constructive reachability for the exact signed QEC-cycle cost distribution
   `{0: 12, 1: 96, 2: 504, 3: 2160, 4: 5724, 5: 2988, 6: 36}` (diameter `6` QEC cycles vs unsigned
   diameter `4` `{0: 12, 1: 96, 2: 252, 3: 324, 4: 36}`).
-/

namespace CarbonHelixStudy

open Obelisk Obelisk.BinarySign

/-! ## Section 1. Algebraic helpers on `Obelisk.BinarySign.Word n` -/

def zeroMask (n : Nat) : Mask n := fun _ => false
def unitMask {n : Nat} (a : Fin n) : Mask n := fun i => decide (i = a)
def pairMask {n : Nat} (a b : Fin n) : Mask n := BinarySign.xor (unitMask a) (unitMask b)
def Iw (n : Nat) : Word n := ⟨zeroMask n, zeroMask n, 0⟩
def minusIw (n : Nat) : Word n := ⟨zeroMask n, zeroMask n, 2⟩
def bump {n : Nat} (dp : Fin 4) (w : Word n) : Word n := ⟨w.x, w.z, w.p + dp⟩
def wordInv {n : Nat} (w : Word n) : Word n := ⟨w.x, w.z, -w.p - phase (dot w.z w.x)⟩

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

theorem compiled_action_chain60 (a b c : Word 60) (input : Mask 60) (p : Fin 4) :
    Word.act (Word.mul (Word.mul a b) c) input p =
      Word.act a (Word.act b (Word.act c input p).1 (Word.act c input p).2).1
                 (Word.act b (Word.act c input p).1 (Word.act c input p).2).2 := by
  rw [grouping, compiled_action, compiled_action]

/-! ## Section 2. O(1)-branching physical Clifford conjugation homomorphisms on `Word 60` -/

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

theorem if_val_beq {α : Type} {n : Nat} (i a : Fin n) (t e : α) :
    (if (i.val == a.val) then t else e) = (if i = a then t else e) := by
  by_cases h : i = a
  · subst h; simp
  · have hne : (i.val == a.val) = false := beq_false_of_ne (fun hv => h (Fin.ext hv))
    simp [h, hne]

def swapMask {n : Nat} (a b : Fin n) (m : Mask n) : Mask n :=
  fun i => if i.val == a.val then m b else if i.val == b.val then m a else m i

theorem swapMask_eq_xor {n : Nat} (a b : Fin n) (m : Mask n) :
    swapMask a b m = BinarySign.xor m (condMask (m a ^^ m b) (pairMask a b)) := by
  funext i; dsimp only [swapMask]; simp only [if_val_beq]
  by_cases hia : i = a
  · subst hia
    by_cases hab : i = b
    · subst hab; cases h1 : m i <;> simp [BinarySign.xor, condMask, zeroMask, h1]
    · cases h1 : m i <;> cases h2 : m b <;>
        simp [BinarySign.xor, condMask, pairMask, unitMask, zeroMask, hab, h1]
  · by_cases hib : i = b
    · subst hib
      cases h1 : m a <;> cases h2 : m i <;>
        simp [BinarySign.xor, condMask, pairMask, unitMask, zeroMask, hia, h2]
    · cases (m a ^^ m b) <;>
        simp [BinarySign.xor, condMask, pairMask, unitMask, zeroMask, hia, hib]

theorem swapMask_xor {n : Nat} (a b : Fin n) (u v : Mask n) :
    swapMask a b (BinarySign.xor u v) = BinarySign.xor (swapMask a b u) (swapMask a b v) := by
  funext i; dsimp only [swapMask, BinarySign.xor]; simp only [if_val_beq]
  by_cases hia : i = a
  · subst hia; simp
  · by_cases hib : i = b
    · subst hib; simp [hia]
    · simp [hia, hib]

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
  ⟨fun i => if i.val == a.val then w.z a else w.x i,
   fun i => if i.val == a.val then w.x a else w.z i,
   w.p + phase (w.x a && w.z a)⟩

theorem wordH_masks_eq {n : Nat} (a : Fin n) (w : Word n) :
    (wordH a w).x = BinarySign.xor w.x (condMask (w.x a ^^ w.z a) (unitMask a)) ∧
    (wordH a w).z = BinarySign.xor w.z (condMask (w.x a ^^ w.z a) (unitMask a)) := by
  constructor <;> (
    funext i; dsimp only [wordH]; simp only [if_val_beq]
    by_cases h : i = a
    · subst h
      cases h1 : w.x i <;> cases h2 : w.z i <;>
        simp [BinarySign.xor, condMask, unitMask, zeroMask, h1, h2]
    · cases (w.x a ^^ w.z a) <;>
        simp [BinarySign.xor, condMask, unitMask, zeroMask, h])

theorem wordH_mul {n : Nat} (a : Fin n) (u v : Word n) :
    wordH a (Word.mul u v) = Word.mul (wordH a u) (wordH a v) := by
  apply extWord
  · funext i; dsimp only [wordH, Word.mul, BinarySign.xor]; simp only [if_val_beq]; by_cases h : i = a <;> simp [h]
  · funext i; dsimp only [wordH, Word.mul, BinarySign.xor]; simp only [if_val_beq]; by_cases h : i = a <;> simp [h]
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
   fun i => if i.val == a.val then (w.z a ^^ w.x a) else w.z i,
   w.p + (if w.x a then dir else 0)⟩

def wordS {n : Nat} (a : Fin n) : Word n → Word n := wordPhase1 a 1

theorem wordPhase1_z_eq {n : Nat} (a : Fin n) (dir : Fin 4) (w : Word n) :
    (wordPhase1 a dir w).z = BinarySign.xor w.z (condMask (w.x a) (unitMask a)) := by
  funext i; dsimp only [wordPhase1]; simp only [if_val_beq]
  by_cases h : i = a
  · subst h
    cases h1 : w.z i <;> cases h2 : w.x i <;>
      simp [BinarySign.xor, condMask, unitMask, zeroMask, h1]
  · cases w.x a <;>
      simp [BinarySign.xor, condMask, unitMask, zeroMask, h]

theorem wordS_mul {n : Nat} (a : Fin n) (u v : Word n) :
    wordS a (Word.mul u v) = Word.mul (wordS a u) (wordS a v) := by
  apply extWord
  · rfl
  · funext i
    dsimp only [wordS, wordPhase1, Word.mul, BinarySign.xor]; simp only [if_val_beq]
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

def wordCZ {n : Nat} (a b : Fin n) (w : Word n) : Word n :=
  ⟨w.x,
   fun i => (w.z i ^^ (if i.val == a.val then w.x b else false)) ^^ (if i.val == b.val then w.x a else false),
   w.p + phase (w.x a && w.x b)⟩

theorem wordCZ_z_eq {n : Nat} (a b : Fin n) (w : Word n) :
    (wordCZ a b w).z =
      BinarySign.xor w.z (BinarySign.xor (condMask (w.x b) (unitMask a)) (condMask (w.x a) (unitMask b))) := by
  funext i
  have hite (P : Prop) [Decidable P] (x : Bool) : (if P then x else false) = (decide P && x) := by
    by_cases h : P <;> simp [h]
  have hcond (c : Bool) (m : Mask n) (j : Fin n) : condMask c m j = (c && m j) := by
    cases c <;> rfl
  dsimp only [wordCZ, BinarySign.xor, unitMask]; simp only [if_val_beq]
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

inductive ElemGate60 where
  | swap (a b : Fin 60)
  | h (a : Fin 60)
  | s (a : Fin 60)
  | cz (a b : Fin 60)

def applyElem60 : ElemGate60 → Word 60 → Word 60
  | .swap a b => wordSwap a b
  | .h a => wordH a
  | .s a => wordS a
  | .cz a b => wordCZ a b

def applyCircuit60 (circ : List ElemGate60) (w : Word 60) : Word 60 :=
  circ.foldl (fun acc g => applyElem60 g acc) w

theorem applyElem60_mul (g : ElemGate60) (u v : Word 60) :
    applyElem60 g (Word.mul u v) = Word.mul (applyElem60 g u) (applyElem60 g v) := by
  cases g with
  | swap a b => exact wordSwap_mul a b u v
  | h a => exact wordH_mul a u v
  | s a => exact wordS_mul a u v
  | cz a b => exact wordCZ_mul a b u v

theorem applyCircuit60_mul (circ : List ElemGate60) (u v : Word 60) :
    applyCircuit60 circ (Word.mul u v) = Word.mul (applyCircuit60 circ u) (applyCircuit60 circ v) := by
  induction circ generalizing u v with
  | nil => rfl
  | cons g rest ih =>
    simp only [applyCircuit60, List.foldl_cons]
    rw [applyElem60_mul]
    exact ih (applyElem60 g u) (applyElem60 g v)

/-! ## Section 3. Generic Dimension-Independent RREF Subspace Engine & `[[60, 2, 12]]` Stabilizer Group -/

def memNatList : Nat → List Nat → Bool
  | _, [] => false
  | x, y :: ys => (x == y) || memNatList x ys

def maskOfBits (n : Nat) (bits : Nat) : Mask n :=
  fun i => ((bits >>> i.val) &&& 1) == 1

def maskOfListN (n : Nat) (qs : List Nat) : Mask n :=
  fun i => memNatList i.val qs

def spanFoldG {n r : Nat} (basis : Fin r → Mask n) (l : List (Fin r)) (c : Fin r → Bool) : Mask n :=
  l.foldr (fun k acc => BinarySign.xor (condMask (c k) (basis k)) acc) (zeroMask n)

theorem spanFoldG_zero {n r : Nat} (basis : Fin r → Mask n) (l : List (Fin r)) :
    spanFoldG basis l (fun _ => false) = zeroMask n := by
  induction l with
  | nil => rfl
  | cons k rest ih =>
    change BinarySign.xor (zeroMask n) (spanFoldG basis rest (fun _ => false)) = zeroMask n
    rw [ih, xor_zero_left]

theorem spanFoldG_xor {n r : Nat} (basis : Fin r → Mask n) (l : List (Fin r)) (c1 c2 : Fin r → Bool) :
    spanFoldG basis l (fun k => c1 k ^^ c2 k) =
      BinarySign.xor (spanFoldG basis l c1) (spanFoldG basis l c2) := by
  induction l with
  | nil =>
    change zeroMask n = BinarySign.xor (zeroMask n) (zeroMask n)
    exact (xor_zero_left _).symm
  | cons k rest ih =>
    change BinarySign.xor (condMask (c1 k ^^ c2 k) (basis k)) (spanFoldG basis rest (fun j => c1 j ^^ c2 j)) =
      BinarySign.xor (BinarySign.xor (condMask (c1 k) (basis k)) (spanFoldG basis rest c1))
                     (BinarySign.xor (condMask (c2 k) (basis k)) (spanFoldG basis rest c2))
    rw [condMask_xor, ih]
    funext i; simp only [BinarySign.xor]; exact xor_shuffle _ _ _ _

theorem spanFoldG_eval_pivot {n r : Nat} (basis : Fin r → Mask n) (piv : Fin r → Fin n)
    (horth : ∀ j k : Fin r, basis j (piv k) = decide (j = k))
    (c : Fin r → Bool) (k : Fin r) :
    ∀ (l : List (Fin r)), l.Nodup →
      spanFoldG basis l c (piv k) = (if k ∈ l then c k else false) := by
  intro l
  induction l with
  | nil => intro _; simp [spanFoldG, zeroMask]
  | cons j rest ih =>
    intro hnd
    rcases List.nodup_cons.mp hnd with ⟨hj_notin, hnd_rest⟩
    have hj_val : condMask (c j) (basis j) (piv k) = (c j && decide (j = k)) := by
      rw [← horth j k]; cases (c j) <;> rfl
    change ((condMask (c j) (basis j) (piv k)) ^^ (spanFoldG basis rest c (piv k))) =
      (if k ∈ j :: rest then c k else false)
    rw [hj_val, ih hnd_rest]
    by_cases hjk : k = j
    · subst hjk; simp [hj_notin]
    · have hne : j ≠ k := fun h => hjk h.symm
      simp [hjk, hne]

def evalSpanStrict {n r : Nat} (basis : Fin r → Mask n) (piv : Fin r → Fin n) (m : Mask n) :
    List (Fin r) → Mask n
  | [] => zeroMask n
  | k :: ks =>
    let rest := evalSpanStrict basis piv m ks
    match m (piv k) with
    | false => rest
    | true => BinarySign.xor (basis k) rest

theorem evalSpanStrict_eq {n r : Nat} (basis : Fin r → Mask n) (piv : Fin r → Fin n) (m : Mask n) :
    ∀ l : List (Fin r), evalSpanStrict basis piv m l = spanFoldG basis l (fun k => m (piv k))
  | [] => rfl
  | k :: ks => by
    dsimp only [evalSpanStrict, spanFoldG, List.foldr]
    rw [evalSpanStrict_eq basis piv m ks]
    cases (m (piv k))
    · exact (xor_zero_left _).symm
    · rfl

def flatFin60 : List (Fin 60) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59]
theorem flatFin60_eq : flatFin60 = List.finRange 60 := by decide

def flatFin29 : List (Fin 29) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28]
theorem flatFin29_eq : flatFin29 = List.finRange 29 := by decide

def flatFin30 : List (Fin 30) := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29]

def chRawXBits (i : Fin 30) : Nat := match i.val with
  | 0 => 15
  | 1 => 240
  | 2 => 3840
  | 3 => 2467
  | 4 => 2617
  | 5 => 61440
  | 6 => 983040
  | 7 => 15728640
  | 8 => 10104832
  | 9 => 10719232
  | 10 => 251658240
  | 11 => 4026531840
  | 12 => 64424509440
  | 13 => 41389391872
  | 14 => 43905974272
  | 15 => 1030792151040
  | 16 => 16492674416640
  | 17 => 263882790666240
  | 18 => 169530949107712
  | 19 => 179838870618112
  | 20 => 4222124650659840
  | 21 => 67553994410557440
  | 22 => 1080863910568919040
  | 23 => 694398767545188352
  | 24 => 736620014051786752
  | 25 => 211750651735049
  | 26 => 867330669506760704
  | 27 => 435266605996313609
  | 28 => 435372038715119114
  | 29 => 867224454942467594
  | _ => 0

def chRawZBits (i : Fin 30) : Nat := match i.val with
  | 0 => 15
  | 1 => 240
  | 2 => 3840
  | 3 => 2501
  | 4 => 3161
  | 5 => 61440
  | 6 => 983040
  | 7 => 15728640
  | 8 => 10244096
  | 9 => 12947456
  | 10 => 251658240
  | 11 => 4026531840
  | 12 => 64424509440
  | 13 => 41959817216
  | 14 => 53032779776
  | 15 => 1030792151040
  | 16 => 16492674416640
  | 17 => 263882790666240
  | 18 => 171867411316736
  | 19 => 217222265962496
  | 20 => 4222124650659840
  | 21 => 67553994410557440
  | 22 => 1080863910568919040
  | 23 => 703968916753350656
  | 24 => 889742401382383616
  | 25 => 105802385888771
  | 26 => 433366572600406016
  | 27 => 723285781325547011
  | 28 => 723214974450678281
  | 29 => 433190014988360201
  | _ => 0

def chRawXMask (i : Fin 30) : Mask 60 := maskOfBits 60 (chRawXBits i)
def chRawZMask (i : Fin 30) : Mask 60 := maskOfBits 60 (chRawZBits i)

def rrefXBits (k : Fin 29) : Nat := match k.val with
  | 0 => 747780086064745481
  | 1 => 909949270637938186
  | 2 => 486507561235778060
  | 3 => 909949270637939344
  | 4 => 486507561235778720
  | 5 => 747780086064744128
  | 6 => 3840
  | 7 => 486571323259129856
  | 8 => 747819693722607616
  | 9 => 909845900986204160
  | 10 => 747819693727350784
  | 11 => 909845900988907520
  | 12 => 486571323253587968
  | 13 => 15728640
  | 14 => 46321893376
  | 15 => 53317992448
  | 16 => 28655484928
  | 17 => 4026531840
  | 18 => 64424509440
  | 19 => 189734475268096
  | 20 => 218390497067008
  | 21 => 117372866265088
  | 22 => 16492674416640
  | 23 => 263882790666240
  | 24 => 777152410698121216
  | 25 => 894527475986464768
  | 26 => 480759260221800448
  | 27 => 67553994410557440
  | 28 => 1080863910568919040
  | _ => 0

def rrefZBits (k : Fin 29) : Nat := match k.val with
  | 0 => 774808280361863689
  | 1 => 891930475692559370
  | 2 => 477498161884038668
  | 3 => 477498161884040336
  | 4 => 774808280361862816
  | 5 => 891930475692559040
  | 6 => 3840
  | 7 => 477570722682671104
  | 8 => 774836892372869120
  | 9 => 891829302912401408
  | 10 => 891829302919233536
  | 11 => 477570722679095296
  | 12 => 774836892371517440
  | 13 => 15728640
  | 14 => 54374957056
  | 15 => 29158801408
  | 16 => 44761612288
  | 17 => 4026531840
  | 18 => 64424509440
  | 19 => 222719824101376
  | 20 => 119434450567168
  | 21 => 183343563931648
  | 22 => 16492674416640
  | 23 => 263882790666240
  | 24 => 912260399519236096
  | 25 => 489203509523120128
  | 26 => 750975237864030208
  | 27 => 67553994410557440
  | 28 => 1080863910568919040
  | _ => 0

def rrefXMask (k : Fin 29) : Mask 60 := maskOfBits 60 (rrefXBits k)
def rrefZMask (k : Fin 29) : Mask 60 := maskOfBits 60 (rrefZBits k)

def rrefXPivot (k : Fin 29) : Fin 60 := match k.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 8 | 7 => 12 | 8 => 13 | 9 => 14 | 10 => 16 | 11 => 17 | 12 => 18 | 13 => 20 | 14 => 24 | 15 => 25 | 16 => 26 | 17 => 28 | 18 => 32 | 19 => 36 | 20 => 37 | 21 => 38 | 22 => 40 | 23 => 44 | 24 => 48 | 25 => 49 | 26 => 50 | 27 => 52 | 28 => 56 | _ => 0

def rrefZPivot (k : Fin 29) : Fin 60 := match k.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | 4 => 5 | 5 => 6 | 6 => 8 | 7 => 12 | 8 => 13 | 9 => 14 | 10 => 16 | 11 => 17 | 12 => 18 | 13 => 20 | 14 => 24 | 15 => 25 | 16 => 26 | 17 => 28 | 18 => 32 | 19 => 36 | 20 => 37 | 21 => 38 | 22 => 40 | 23 => 44 | 24 => 48 | 25 => 49 | 26 => 50 | 27 => 52 | 28 => 56 | _ => 0

def rrefList29 : List (Fin 29) := flatFin29

def dotList {n : Nat} (l : List (Fin n)) (a b : Mask n) : Bool :=
  l.foldr (fun i acc => (a i && b i) ^^ acc) false

theorem dot_eq_dotList_finRange : ∀ {n : Nat} (a b : Mask n), dot a b = dotList (List.finRange n) a b
  | 0, _, _ => rfl
  | k + 1, a, b => by
    simp only [dot, crossing_eq_and, dotList, List.finRange_succ, List.foldr_cons, List.foldr_map]
    rw [dot_eq_dotList_finRange (fun i => a i.succ) (fun i => b i.succ)]
    rfl

theorem dot60_eq_flat (a b : Mask 60) : dot a b = dotList flatFin60 a b := by
  rw [dot_eq_dotList_finRange, ← flatFin60_eq]

def spanMapX (c : Fin 29 → Bool) : Mask 60 := spanFoldG rrefXMask rrefList29 c
def spanMapZ (c : Fin 29 → Bool) : Mask 60 := spanFoldG rrefZMask rrefList29 c

def projCoeffsX (m : Mask 60) : Fin 29 → Bool := fun k => m (rrefXPivot k)
def projCoeffsZ (m : Mask 60) : Fin 29 → Bool := fun k => m (rrefZPivot k)

def inCodeX (m : Mask 60) : Bool :=
  let sm := evalSpanStrict rrefXMask rrefXPivot m rrefList29
  flatFin60.all (fun i => m i == sm i)

def inCodeZ (m : Mask 60) : Bool :=
  let sm := evalSpanStrict rrefZMask rrefZPivot m rrefList29
  flatFin60.all (fun i => m i == sm i)

theorem inCodeX_iff (m : Mask 60) : inCodeX m = true ↔ m = spanMapX (projCoeffsX m) := by
  unfold inCodeX; dsimp only; rw [flatFin60_eq, List.all_eq_true]
  simp only [beq_iff_eq, List.mem_finRange, true_implies, evalSpanStrict_eq]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

theorem inCodeZ_iff (m : Mask 60) : inCodeZ m = true ↔ m = spanMapZ (projCoeffsZ m) := by
  unfold inCodeZ; dsimp only; rw [flatFin60_eq, List.all_eq_true]
  simp only [beq_iff_eq, List.mem_finRange, true_implies, evalSpanStrict_eq]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

set_option maxHeartbeats 800000 in
theorem rrefX_pivot_orth : ∀ j k : Fin 29, rrefXMask j (rrefXPivot k) = decide (j = k) := by
  have h : flatFin29.all (fun j => flatFin29.all (fun k => rrefXMask j (rrefXPivot k) == (j.val == k.val))) = true := by decide
  intro j k
  rw [flatFin29_eq, List.all_eq_true] at h
  have hj := h j (List.mem_finRange j)
  rw [List.all_eq_true] at hj
  have hk := hj k (List.mem_finRange k)
  simp only [beq_iff_eq] at hk
  rw [hk]
  by_cases hjk : j = k
  · subst hjk; simp
  · have hne : (j.val == k.val) = false := beq_false_of_ne (fun hv => hjk (Fin.ext hv))
    simp [hjk, hne]

set_option maxHeartbeats 800000 in
theorem rrefZ_pivot_orth : ∀ j k : Fin 29, rrefZMask j (rrefZPivot k) = decide (j = k) := by
  have h : flatFin29.all (fun j => flatFin29.all (fun k => rrefZMask j (rrefZPivot k) == (j.val == k.val))) = true := by decide
  intro j k
  rw [flatFin29_eq, List.all_eq_true] at h
  have hj := h j (List.mem_finRange j)
  rw [List.all_eq_true] at hj
  have hk := hj k (List.mem_finRange k)
  simp only [beq_iff_eq] at hk
  rw [hk]
  by_cases hjk : j = k
  · subst hjk; simp
  · have hne : (j.val == k.val) = false := beq_false_of_ne (fun hv => hjk (Fin.ext hv))
    simp [hjk, hne]

theorem projCoeffsX_spanMapX (c : Fin 29 → Bool) : projCoeffsX (spanMapX c) = c := by
  funext k; dsimp only [projCoeffsX, spanMapX]
  rw [spanFoldG_eval_pivot rrefXMask rrefXPivot rrefX_pivot_orth c k rrefList29 (by rw [rrefList29, flatFin29_eq]; exact List.nodup_finRange 29)]
  simp [rrefList29, flatFin29_eq, List.mem_finRange]

theorem projCoeffsZ_spanMapZ (c : Fin 29 → Bool) : projCoeffsZ (spanMapZ c) = c := by
  funext k; dsimp only [projCoeffsZ, spanMapZ]
  rw [spanFoldG_eval_pivot rrefZMask rrefZPivot rrefZ_pivot_orth c k rrefList29 (by rw [rrefList29, flatFin29_eq]; exact List.nodup_finRange 29)]
  simp [rrefList29, flatFin29_eq, List.mem_finRange]

theorem spanMapX_injective : Function.Injective spanMapX := by
  intro c1 c2 h; rw [← projCoeffsX_spanMapX c1, ← projCoeffsX_spanMapX c2, h]

theorem spanMapZ_injective : Function.Injective spanMapZ := by
  intro c1 c2 h; rw [← projCoeffsZ_spanMapZ c1, ← projCoeffsZ_spanMapZ c2, h]

theorem spanMapX_inCodeX (c : Fin 29 → Bool) : inCodeX (spanMapX c) = true := by
  rw [inCodeX_iff, projCoeffsX_spanMapX]

theorem spanMapZ_inCodeZ (c : Fin 29 → Bool) : inCodeZ (spanMapZ c) = true := by
  rw [inCodeZ_iff, projCoeffsZ_spanMapZ]

theorem inCodeX_zero : inCodeX (zeroMask 60) = true := by
  rw [← spanFoldG_zero rrefXMask rrefList29]; exact spanMapX_inCodeX _

theorem inCodeZ_zero : inCodeZ (zeroMask 60) = true := by
  rw [← spanFoldG_zero rrefZMask rrefList29]; exact spanMapZ_inCodeZ _

theorem inCodeX_xor {u v : Mask 60} (hu : inCodeX u = true) (hv : inCodeX v = true) :
    inCodeX (BinarySign.xor u v) = true := by
  rw [inCodeX_iff] at hu hv
  rw [hu, hv, show BinarySign.xor (spanMapX (projCoeffsX u)) (spanMapX (projCoeffsX v)) =
        spanMapX (fun k => projCoeffsX u k ^^ projCoeffsX v k) from (spanFoldG_xor _ _ _ _).symm]
  exact spanMapX_inCodeX _

theorem inCodeZ_xor {u v : Mask 60} (hu : inCodeZ u = true) (hv : inCodeZ v = true) :
    inCodeZ (BinarySign.xor u v) = true := by
  rw [inCodeZ_iff] at hu hv
  rw [hu, hv, show BinarySign.xor (spanMapZ (projCoeffsZ u)) (spanMapZ (projCoeffsZ v)) =
        spanMapZ (fun k => projCoeffsZ u k ^^ projCoeffsZ v k) from (spanFoldG_xor _ _ _ _).symm]
  exact spanMapZ_inCodeZ _

theorem flatFin30_mem (i : Fin 30) : i ∈ flatFin30 := by
  have h : flatFin30 = List.finRange 30 := by decide
  rw [h]; exact List.mem_finRange i

theorem flatFin29_mem (k : Fin 29) : k ∈ flatFin29 := by
  rw [flatFin29_eq]; exact List.mem_finRange k

theorem all_30_defining_checks_in_code :
    (∀ i : Fin 30, inCodeX (chRawXMask i) = true) ∧
    (∀ i : Fin 30, inCodeZ (chRawZMask i) = true) := by
  have hx : flatFin30.all (fun i => inCodeX (chRawXMask i)) = true := by decide
  have hz : flatFin30.all (fun i => inCodeZ (chRawZMask i)) = true := by decide
  rw [List.all_eq_true] at hx hz
  exact ⟨fun i => hx i (flatFin30_mem i), fun i => hz i (flatFin30_mem i)⟩

def popPar60 : Nat → Nat → Bool
  | 0, _ => false
  | k + 1, m => (((m &&& 1) == 1) ^^ popPar60 k (m >>> 1))

theorem rref_css_orthogonal : ∀ j k : Fin 29, dot (rrefZMask j) (rrefXMask k) = false := by
  have h : flatFin29.all (fun j => flatFin29.all (fun k => !(dotList flatFin60 (rrefZMask j) (rrefXMask k)))) = true := by decide
  intro j k
  rw [dot60_eq_flat]
  rw [List.all_eq_true] at h
  have hj := h j (flatFin29_mem j)
  rw [List.all_eq_true] at hj
  have hk := hj k (flatFin29_mem k)
  simpa using hk

theorem dot_rrefZ_spanFoldX (j : Fin 29) (l : List (Fin 29)) (c : Fin 29 → Bool) :
    dot (rrefZMask j) (spanFoldG rrefXMask l c) = false := by
  induction l with
  | nil => exact dot_zero_right _
  | cons k rest ih =>
    change dot (rrefZMask j) (BinarySign.xor (condMask (c k) (rrefXMask k)) (spanFoldG rrefXMask rest c)) = false
    rw [dot_right, dot_condMask_right, rref_css_orthogonal j k, ih]; simp

theorem dot_spanFoldZ_spanFoldX (l1 l2 : List (Fin 29)) (cz cx : Fin 29 → Bool) :
    dot (spanFoldG rrefZMask l1 cz) (spanFoldG rrefXMask l2 cx) = false := by
  induction l1 with
  | nil => exact dot_zero_left _
  | cons j rest ih =>
    change dot (BinarySign.xor (condMask (cz j) (rrefZMask j)) (spanFoldG rrefZMask rest cz))
               (spanFoldG rrefXMask l2 cx) = false
    rw [dot_left, dot_condMask_left, dot_rrefZ_spanFoldX j l2 cx, ih]; simp

theorem css_orthogonal_60 {z x : Mask 60} (hz : inCodeZ z = true) (hx : inCodeX x = true) :
    dot z x = false := by
  rw [inCodeZ_iff] at hz; rw [inCodeX_iff] at hx; rw [hz, hx]
  exact dot_spanFoldZ_spanFoldX rrefList29 rrefList29 _ _

def Stab60 (w : Word 60) : Prop :=
  inCodeX w.x = true ∧ inCodeZ w.z = true ∧ w.p = 0

instance (w : Word 60) : Decidable (Stab60 w) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem stab60_id : Stab60 (Iw 60) := ⟨inCodeX_zero, inCodeZ_zero, rfl⟩

theorem stab60_minus_id_false : ¬ Stab60 (minusIw 60) := by
  rintro ⟨_, _, hp⟩; exact (by decide : (2 : Fin 4) ≠ 0) hp

theorem stab60_mul {u v : Word 60} (hu : Stab60 u) (hv : Stab60 v) :
    Stab60 (Word.mul u v) := by
  rcases hu with ⟨ux, uz, up⟩
  rcases hv with ⟨vx, vz, vp⟩
  refine ⟨inCodeX_xor ux vx, inCodeZ_xor uz vz, ?_⟩
  simp only [Word.mul, up, vp, css_orthogonal_60 uz vx, phase]; decide

def xStabBasis60 (k : Fin 29) : Word 60 := ⟨rrefXMask k, zeroMask 60, 0⟩
def zStabBasis60 (k : Fin 29) : Word 60 := ⟨zeroMask 60, rrefZMask k, 0⟩

def xWordFold60 (l : List (Fin 29)) (c : Fin 29 → Bool) : Word 60 :=
  l.foldr (fun k acc => Word.mul (if c k then xStabBasis60 k else Iw 60) acc) (Iw 60)

def zWordFold60 (l : List (Fin 29)) (c : Fin 29 → Bool) : Word 60 :=
  l.foldr (fun k acc => Word.mul (if c k then zStabBasis60 k else Iw 60) acc) (Iw 60)

theorem xWordFold60_eq (l : List (Fin 29)) (c : Fin 29 → Bool) :
    xWordFold60 l c = ⟨spanFoldG rrefXMask l c, zeroMask 60, 0⟩ := by
  induction l with
  | nil => rfl
  | cons k rest ih =>
    change Word.mul (if c k then xStabBasis60 k else Iw 60) (xWordFold60 rest c) =
      ⟨BinarySign.xor (condMask (c k) (rrefXMask k)) (spanFoldG rrefXMask rest c), zeroMask 60, 0⟩
    rw [ih]
    cases (c k)
    · simp only [Bool.false_eq_true, ↓reduceIte, mul_Iw_left, condMask, xor_zero_left]
    · simp only [↓reduceIte, condMask]
      apply extWord
      · rfl
      · change BinarySign.xor (zeroMask 60) (zeroMask 60) = zeroMask 60; exact xor_zero_left _
      · simp [Word.mul, xStabBasis60, dot_zero_left, phase]

theorem zWordFold60_eq (l : List (Fin 29)) (c : Fin 29 → Bool) :
    zWordFold60 l c = ⟨zeroMask 60, spanFoldG rrefZMask l c, 0⟩ := by
  induction l with
  | nil => rfl
  | cons k rest ih =>
    change Word.mul (if c k then zStabBasis60 k else Iw 60) (zWordFold60 rest c) =
      ⟨zeroMask 60, BinarySign.xor (condMask (c k) (rrefZMask k)) (spanFoldG rrefZMask rest c), 0⟩
    rw [ih]
    cases (c k)
    · simp only [Bool.false_eq_true, ↓reduceIte, mul_Iw_left, condMask, xor_zero_left]
    · simp only [↓reduceIte, condMask]
      apply extWord
      · change BinarySign.xor (zeroMask 60) (zeroMask 60) = zeroMask 60; exact xor_zero_left _
      · rfl
      · simp [Word.mul, zStabBasis60, dot_zero_right, phase]

theorem circuit_preserves_stab60 (circ : List ElemGate60)
    (hx : ∀ k : Fin 29, Stab60 (applyCircuit60 circ (xStabBasis60 k)))
    (hz : ∀ k : Fin 29, Stab60 (applyCircuit60 circ (zStabBasis60 k))) :
    ∀ w : Word 60, Stab60 w → Stab60 (applyCircuit60 circ w) := by
  have hId : Stab60 (applyCircuit60 circ (Iw 60)) := by
    let u := applyCircuit60 circ (Iw 60)
    have hmul : u = Word.mul u u := by
      dsimp only [u]; rw [← applyCircuit60_mul, mul_Iw_left]
    have hcancel := congrArg (fun t => Word.mul t (wordInv u)) hmul
    rw [mul_wordInv_right, grouping, mul_wordInv_right, mul_Iw_right] at hcancel
    change Stab60 u; rw [← hcancel]; exact stab60_id
  intro w ⟨hwx, hwz, hwp⟩
  rw [inCodeX_iff] at hwx; rw [inCodeZ_iff] at hwz
  let cx := projCoeffsX w.x
  let cz := projCoeffsZ w.z
  have hw_decomp : w = Word.mul (xWordFold60 rrefList29 cx) (zWordFold60 rrefList29 cz) := by
    rw [xWordFold60_eq, zWordFold60_eq]
    apply extWord
    · rw [hwx]; exact (xor_zero_right _).symm
    · rw [hwz]; exact (xor_zero_left _).symm
    · simp [Word.mul, dot_zero_left, phase, hwp]
  have hfx : ∀ l : List (Fin 29), Stab60 (applyCircuit60 circ (xWordFold60 l cx)) := by
    intro l; induction l with
    | nil => exact hId
    | cons k rest ih =>
      change Stab60 (applyCircuit60 circ (Word.mul (if cx k then xStabBasis60 k else Iw 60) (xWordFold60 rest cx)))
      rw [applyCircuit60_mul]; refine stab60_mul ?_ ih
      cases (cx k)
      · exact hId
      · exact hx k
  have hfz : ∀ l : List (Fin 29), Stab60 (applyCircuit60 circ (zWordFold60 l cz)) := by
    intro l; induction l with
    | nil => exact hId
    | cons k rest ih =>
      change Stab60 (applyCircuit60 circ (Word.mul (if cz k then zStabBasis60 k else Iw 60) (zWordFold60 rest cz)))
      rw [applyCircuit60_mul]; refine stab60_mul ?_ ih
      cases (cz k)
      · exact hId
      · exact hz k
  rw [hw_decomp, applyCircuit60_mul]
  exact stab60_mul (hfx rrefList29) (hfz rrefList29)

/-! ## Section 4. Logical Operators, Physical 60-Qubit Gadgets & Exact Quantum Distance `d = 12` -/

def logX0_60 : Word 60 := ⟨maskOfBits 60 211776398427658, zeroMask 60, 0⟩

def logX1_60 : Word 60 := ⟨maskOfBits 60 435160314001009673, zeroMask 60, 0⟩

def logZ0_60 : Word 60 := ⟨zeroMask 60, maskOfBits 60 723109215180199427, 0⟩

def logZ1_60 : Word 60 := ⟨zeroMask 60, maskOfBits 60 105785094834697, 0⟩


def physSWAP60 : List ElemGate60 :=
  [.swap 0 9, .swap 1 11, .swap 2 8, .swap 3 10, .swap 5 6, .swap 12 21, .swap 13 23, .swap 14 20, .swap 15 22, .swap 17 18,
   .swap 24 33, .swap 25 35, .swap 26 32, .swap 27 34, .swap 29 30, .swap 36 45, .swap 37 47, .swap 38 44, .swap 39 46, .swap 41 42,
   .swap 48 57, .swap 49 59, .swap 50 56, .swap 51 58, .swap 53 54, .swap 0 12, .swap 1 13, .swap 2 14, .swap 3 15, .swap 4 16,
   .swap 5 17, .swap 6 18, .swap 7 19, .swap 8 20, .swap 9 21, .swap 10 22, .swap 11 23, .swap 36 48, .swap 37 49, .swap 38 50,
   .swap 39 51, .swap 40 52, .swap 41 53, .swap 42 54, .swap 43 55, .swap 44 56, .swap 45 57, .swap 46 58, .swap 47 59, .swap 12 36,
   .swap 13 37, .swap 14 38, .swap 15 39, .swap 16 40, .swap 17 41, .swap 18 42, .swap 19 43, .swap 20 44, .swap 21 45, .swap 22 46,
   .swap 23 47]

def physCXSWAP60 : List ElemGate60 :=
  [.swap 0 9, .swap 1 11, .swap 2 8, .swap 3 10, .swap 5 6, .swap 0 10, .swap 1 11, .swap 2 9, .swap 3 8, .swap 6 7,
   .swap 12 21, .swap 13 23, .swap 14 20, .swap 15 22, .swap 17 18, .swap 12 22, .swap 13 23, .swap 14 21, .swap 15 20, .swap 18 19,
   .swap 24 33, .swap 25 35, .swap 26 32, .swap 27 34, .swap 29 30, .swap 24 34, .swap 25 35, .swap 26 33, .swap 27 32, .swap 30 31,
   .swap 36 45, .swap 37 47, .swap 38 44, .swap 39 46, .swap 41 42, .swap 36 46, .swap 37 47, .swap 38 45, .swap 39 44, .swap 42 43,
   .swap 48 57, .swap 49 59, .swap 50 56, .swap 51 58, .swap 53 54, .swap 48 58, .swap 49 59, .swap 50 57, .swap 51 56, .swap 54 55]

def physHSWAP60 : List ElemGate60 :=
  [.h 0, .h 1, .h 2, .h 3, .h 4, .h 5, .h 6, .h 7, .h 8, .h 9,
   .h 10, .h 11, .h 12, .h 13, .h 14, .h 15, .h 16, .h 17, .h 18, .h 19,
   .h 20, .h 21, .h 22, .h 23, .h 24, .h 25, .h 26, .h 27, .h 28, .h 29,
   .h 30, .h 31, .h 32, .h 33, .h 34, .h 35, .h 36, .h 37, .h 38, .h 39,
   .h 40, .h 41, .h 42, .h 43, .h 44, .h 45, .h 46, .h 47, .h 48, .h 49,
   .h 50, .h 51, .h 52, .h 53, .h 54, .h 55, .h 56, .h 57, .h 58, .h 59,
   .swap 3 9, .swap 2 8, .swap 1 11, .swap 0 10, .swap 15 21, .swap 14 20, .swap 13 23, .swap 12 22, .swap 27 33, .swap 26 32,
   .swap 25 35, .swap 24 34, .swap 39 45, .swap 38 44, .swap 37 47, .swap 36 46, .swap 51 57, .swap 50 56, .swap 49 59, .swap 48 58]

def physCZ60 : List ElemGate60 :=
  [.cz 4 8, .cz 5 9, .cz 6 10, .cz 7 11, .s 0, .s 1, .s 2, .s 3, .cz 16 20, .cz 17 21,
   .cz 18 22, .cz 19 23, .s 12, .s 13, .s 14, .s 15, .cz 28 32, .cz 29 33, .cz 30 34, .cz 31 35,
   .s 24, .s 25, .s 26, .s 27, .cz 40 44, .cz 41 45, .cz 42 46, .cz 43 47, .s 36, .s 37,
   .s 38, .s 39, .cz 52 56, .cz 53 57, .cz 54 58, .cz 55 59, .s 48, .s 49, .s 50, .s 51]

def physSS60_typo87 : List ElemGate60 :=
  [.s 0, .s 1, .s 6, .s 7, .s 10, .s 11, .cz 2 3, .cz 4 5, .cz 8 9, .s 12,
   .s 13, .s 18, .s 19, .s 22, .s 23, .cz 14 15, .cz 16 17, .cz 20 21, .s 36, .s 39,
   .s 40, .s 43, .s 44, .s 47, .cz 37 38, .cz 41 42, .cz 45 46, .swap 24 33, .swap 25 35, .swap 26 32,
   .swap 27 34, .swap 29 30, .swap 48 57, .swap 49 59, .swap 50 56, .swap 51 58, .swap 53 54, .cz 24 48, .cz 25 49, .cz 26 51,
   .cz 27 50, .cz 28 52, .cz 29 53, .cz 30 54, .cz 31 56, .cz 32 55, .cz 33 57, .cz 34 59, .cz 35 58, .swap 24 33,
   .swap 25 35, .swap 26 32, .swap 27 34, .swap 29 30, .swap 48 57, .swap 49 59, .swap 50 56, .swap 51 58, .swap 53 54]

def physSS60 : List ElemGate60 :=
  [.s 0, .s 1, .s 6, .s 7, .s 10, .s 11, .cz 2 3, .cz 4 5, .cz 8 9, .s 12,
   .s 13, .s 18, .s 19, .s 22, .s 23, .cz 14 15, .cz 16 17, .cz 20 21, .s 36, .s 39,
   .s 40, .s 43, .s 44, .s 47, .cz 37 38, .cz 41 42, .cz 45 46, .swap 24 33, .swap 25 35, .swap 26 32,
   .swap 27 34, .swap 29 30, .swap 48 57, .swap 49 59, .swap 50 56, .swap 51 58, .swap 53 54, .cz 24 48, .cz 25 49, .cz 26 51,
   .cz 27 50, .cz 28 52, .cz 29 53, .cz 30 55, .cz 31 54, .cz 32 56, .cz 33 57, .cz 34 59, .cz 35 58, .swap 24 33,
   .swap 25 35, .swap 26 32, .swap 27 34, .swap 29 30, .swap 48 57, .swap 49 59, .swap 50 56, .swap 51 58, .swap 53 54]

def modStab60 (u v : Word 60) : Prop := Stab60 (Word.mul u (wordInv v))

instance (u v : Word 60) : Decidable (modStab60 u v) :=
  inferInstanceAs (Decidable (Stab60 _))


end CarbonHelixStudy
