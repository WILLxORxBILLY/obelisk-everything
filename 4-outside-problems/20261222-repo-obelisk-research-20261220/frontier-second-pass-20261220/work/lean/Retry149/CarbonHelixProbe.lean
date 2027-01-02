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

set_option maxHeartbeats 1600000 in
theorem appendixB_printed_87_typo_breaks_stabilizer :
    ¬ Stab60 (applyCircuit60 physSS60_typo87 ⟨chRawXMask 11, zeroMask 60, 0⟩) := by
  decide

theorem forall_fin29_of_flat (P : Fin 29 → Prop) [DecidablePred P]
    (h : flatFin29.all (fun k => decide (P k)) = true) : ∀ k : Fin 29, P k := by
  intro k; rw [List.all_eq_true] at h; exact of_decide_eq_true (h k (flatFin29_mem k))

set_option maxHeartbeats 3200000 in
theorem all_carbon_helix_gadgets_preserve_stab60 :
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physSWAP60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physCXSWAP60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physHSWAP60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physCZ60 w)) ∧
    (∀ w, Stab60 w → Stab60 (applyCircuit60 physSS60 w)) := by
  refine ⟨circuit_preserves_stab60 physSWAP60 (forall_fin29_of_flat _ (by decide)) (forall_fin29_of_flat _ (by decide)),
          circuit_preserves_stab60 physCXSWAP60 (forall_fin29_of_flat _ (by decide)) (forall_fin29_of_flat _ (by decide)),
          circuit_preserves_stab60 physHSWAP60 (forall_fin29_of_flat _ (by decide)) (forall_fin29_of_flat _ (by decide)),
          circuit_preserves_stab60 physCZ60 (forall_fin29_of_flat _ (by decide)) (forall_fin29_of_flat _ (by decide)),
          circuit_preserves_stab60 physSS60 (forall_fin29_of_flat _ (by decide)) (forall_fin29_of_flat _ (by decide))⟩

set_option maxHeartbeats 1600000 in
theorem carbon_helix_physical_gadget_logical_actions :
    (modStab60 (applyCircuit60 physSWAP60 logX0_60) logX1_60 ∧
     modStab60 (applyCircuit60 physSWAP60 logX1_60) logX0_60 ∧
     modStab60 (applyCircuit60 physSWAP60 logZ0_60) logZ1_60 ∧
     modStab60 (applyCircuit60 physSWAP60 logZ1_60) logZ0_60) ∧
    (modStab60 (applyCircuit60 physCXSWAP60 logX0_60) (Word.mul logX0_60 logX1_60) ∧
     modStab60 (applyCircuit60 physCXSWAP60 logX1_60) logX0_60 ∧
     modStab60 (applyCircuit60 physCXSWAP60 logZ0_60) logZ1_60 ∧
     modStab60 (applyCircuit60 physCXSWAP60 logZ1_60) (Word.mul logZ0_60 logZ1_60)) ∧
    (modStab60 (applyCircuit60 physHSWAP60 logX0_60) logZ1_60 ∧
     modStab60 (applyCircuit60 physHSWAP60 logX1_60) logZ0_60 ∧
     modStab60 (applyCircuit60 physHSWAP60 logZ0_60) logX1_60 ∧
     modStab60 (applyCircuit60 physHSWAP60 logZ1_60) logX0_60) ∧
    (modStab60 (applyCircuit60 physCZ60 logX0_60) (bump 2 (Word.mul logX0_60 logZ1_60)) ∧
     modStab60 (applyCircuit60 physCZ60 logX1_60) (bump 2 (Word.mul logX1_60 logZ0_60)) ∧
     modStab60 (applyCircuit60 physCZ60 logZ0_60) logZ0_60 ∧
     modStab60 (applyCircuit60 physCZ60 logZ1_60) logZ1_60) ∧
    (modStab60 (applyCircuit60 physSS60 logX0_60) (bump 1 (Word.mul logX0_60 logZ0_60)) ∧
     modStab60 (applyCircuit60 physSS60 logX1_60) (bump 1 (Word.mul logX1_60 logZ1_60)) ∧
     modStab60 (applyCircuit60 physSS60 logZ0_60) logZ0_60 ∧
     modStab60 (applyCircuit60 physSS60 logZ1_60) logZ1_60) := by
  decide

/-! ## Section 6. Induced 2-Qubit Signed Clifford Algebra & Symplectic Fibre Collision -/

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

def chSWAP   : Cl2 := ⟨w2X1, w2X0, w2Z1, w2Z0⟩
def chCXSWAP : Cl2 := ⟨Word.mul w2X0 w2X1, w2X0, w2Z1, Word.mul w2Z0 w2Z1⟩
def chHSWAP  : Cl2 := ⟨w2Z1, w2Z0, w2X1, w2X0⟩
def chCZ_ZZ  : Cl2 := ⟨bump 2 (Word.mul w2X0 w2Z1), bump 2 (Word.mul w2X1 w2Z0), w2Z0, w2Z1⟩
def chSS     : Cl2 := ⟨bump 1 (Word.mul w2X0 w2Z0), bump 1 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩

def idealCZ   : Cl2 := ⟨Word.mul w2X0 w2Z1, Word.mul w2X1 w2Z0, w2Z0, w2Z1⟩
def idealSS   : Cl2 := chSS
def idealCX01 : Cl2 := ⟨Word.mul w2X0 w2X1, w2X1, w2Z0, Word.mul w2Z0 w2Z1⟩
def idealCX10 : Cl2 := ⟨w2X0, Word.mul w2X0 w2X1, Word.mul w2Z0 w2Z1, w2Z1⟩
def idealH0   : Cl2 := ⟨w2Z0, w2X1, w2X0, w2Z1⟩
def idealH1   : Cl2 := ⟨w2X0, w2Z1, w2Z0, w2X1⟩
def idealH0H1 : Cl2 := ⟨w2Z0, w2Z1, w2X0, w2X1⟩
def idealS0   : Cl2 := ⟨bump 1 (Word.mul w2X0 w2Z0), w2X1, w2Z0, w2Z1⟩
def idealS1   : Cl2 := ⟨w2X0, bump 1 (Word.mul w2X1 w2Z1), w2Z0, w2Z1⟩

def embedLog60 (w : Word 2) : Word 60 :=
  let base : Word 60 := ⟨zeroMask 60, zeroMask 60, w.p⟩
  let a0 := if w.x 0 then Word.mul base logX0_60 else base
  let a1 := if w.x 1 then Word.mul a0 logX1_60 else a0
  let a2 := if w.z 0 then Word.mul a1 logZ0_60 else a1
  if w.z 1 then Word.mul a2 logZ1_60 else a2

set_option maxHeartbeats 1600000 in
theorem bridge_60q_to_2q :
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physSWAP60 (embedLog60 b)) (embedLog60 (evalCl2 chSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physCXSWAP60 (embedLog60 b)) (embedLog60 (evalCl2 chCXSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physHSWAP60 (embedLog60 b)) (embedLog60 (evalCl2 chHSWAP b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physCZ60 (embedLog60 b)) (embedLog60 (evalCl2 chCZ_ZZ b))) ∧
    (∀ b ∈ [w2X0, w2X1, w2Z0, w2Z1], modStab60 (applyCircuit60 physSS60 (embedLog60 b)) (embedLog60 (evalCl2 chSS b))) := by
  decide

def packBits4 (b0 b1 b2 b3 : Bool) : Fin 16 :=
  ⟨(if b0 then 1 else 0) + (if b1 then 2 else 0) + (if b2 then 4 else 0) + (if b3 then 8 else 0), by
    cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> decide⟩

def wordNibble (w : Word 2) : Nat :=
  (packBits4 (w.x 0) (w.x 1) (w.z 0) (w.z 1)).val

def sympRead (c : Cl2) : Nat :=
  wordNibble c.x0 + 16 * wordNibble c.x1 + 256 * wordNibble c.z0 + 4096 * wordNibble c.z1

def wordSignBit (w : Word 2) : Bool := decide (w.p.val ≥ 2)

def skew2 (u v : Word 2) : Bool := dot u.z v.x ^^ dot u.x v.z

def isHermNonId2 (w : Word 2) : Bool :=
  (decide (wordNibble w ≠ 0)) && decide (Word.mul w w = Iw 2)

def ValidCl2 (c : Cl2) : Bool :=
  isHermNonId2 c.x0 && isHermNonId2 c.x1 && isHermNonId2 c.z0 && isHermNonId2 c.z1 &&
  skew2 c.x0 c.z0 && skew2 c.x1 c.z1 &&
  !(skew2 c.x0 c.x1) && !(skew2 c.x0 c.z1) && !(skew2 c.x1 c.z0) && !(skew2 c.z0 c.z1)

def pauliCl2 (m : Fin 16) : Cl2 :=
  let b0 := decide ((m.val &&& 1) ≠ 0)
  let b1 := decide ((m.val &&& 2) ≠ 0)
  let a0 := decide ((m.val &&& 4) ≠ 0)
  let a1 := decide ((m.val &&& 8) ≠ 0)
  ⟨bump (phase b0) w2X0, bump (phase b1) w2X1, bump (phase a0) w2Z0, bump (phase a1) w2Z1⟩

theorem carbon_helix_cz_symplectic_collision :
    ValidCl2 idealCZ = true ∧ ValidCl2 chCZ_ZZ = true ∧
    sympRead idealCZ = sympRead chCZ_ZZ ∧ idealCZ ≠ chCZ_ZZ ∧
    compCl2 idealCZ (pauliCl2 3) = chCZ_ZZ := by
  decide

theorem carbon_helix_no_unsigned_symplectic_decoder :
    ¬ ∃ decode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, sympRead c.1 = y} → Cl2,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, decode ⟨sympRead c.1, c, rfl⟩ = c.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hc := carbon_helix_cz_symplectic_collision
  let h1 : {x : Cl2 // ValidCl2 x = true} := ⟨idealCZ, hc.1⟩
  let h2 : {x : Cl2 // ValidCl2 x = true} := ⟨chCZ_ZZ, hc.2.1⟩
  exact hc.2.2.2.1 (hconst h1 h2 hc.2.2.1)

def signRead (c : Cl2) : Fin 16 :=
  packBits4 (wordSignBit c.x0) (wordSignBit c.x1) (wordSignBit c.z0) (wordSignBit c.z1)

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

/-- **Obelisk 4-Bit Attaining Pauli-Frame Supplement Theorem**: Adjoining the 4-bit Pauli-frame
    reading `signRead : Cl2 → Fin 16` makes the target constant on reading fibres, attaining full
    signed Clifford recovery by `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_attaining_4bit_pauli_frame_decoder :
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
        exfalso; apply hpair; refine ⟨i, j, hij, ?_⟩
        have hval : (f' i).val = (f' j).val := congrArg Fin.val hf'
        dsimp only [f', compress] at hval
        split at hval <;> split at hval <;> (simp only at hval; apply Fin.ext; omega)

/-- **Obelisk 4-Bit Strict Minimality Theorem**: Any supplement `tag` of fewer than `16` states
    (`< 4` bits) fails fibre constancy on the 16-element Pauli fibre, so no signed Clifford
    decoder exists by `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_four_bits_strictly_necessary {k : Nat} (hk : k < 16)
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

/-! ## Section 7. Automorphism Subgroup Collapse (`|G_aut^CH| = 12` and `|<G_aut^CH, g_CZ>| = 36`) -/

inductive CHAutGen where
  | swap
  | cxswap
  | hswap
  deriving DecidableEq

inductive CHGen where
  | aut (g : CHAutGen)
  | cz
  | ss
  deriving DecidableEq

def chAutGenCl2 : CHAutGen → Cl2
  | .swap => chSWAP
  | .cxswap => chCXSWAP
  | .hswap => chHSWAP

def chGenCl2 : CHGen → Cl2
  | .aut g => chAutGenCl2 g
  | .cz => chCZ_ZZ
  | .ss => chSS

def chGenCost : CHGen → Nat
  | .aut _ => 0
  | .cz => 1
  | .ss => 1

def evalCHAut (w : List CHAutGen) : Cl2 :=
  w.foldl (fun acc g => compCl2 acc (chAutGenCl2 g)) idCl2

def evalCH (w : List CHGen) : Cl2 :=
  w.foldl (fun acc g => compCl2 acc (chGenCl2 g)) idCl2

def qecCostWord (w : List CHGen) : Nat :=
  w.foldl (fun acc g => acc + chGenCost g) 0

theorem qecCostWord_snoc (w : List CHGen) (g : CHGen) :
    qecCostWord (w ++ [g]) = qecCostWord w + chGenCost g := by
  unfold qecCostWord
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil]

theorem evalCH_snoc (w : List CHGen) (g : CHGen) :
    evalCH (w ++ [g]) = compCl2 (evalCH w) (chGenCl2 g) := by
  unfold evalCH
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil]

def aut12WitnessWords : List (List CHAutGen) :=
  [[],
   [.cxswap],
   [.hswap],
   [.swap],
   [.cxswap, .cxswap],
   [.cxswap, .swap],
   [.hswap, .cxswap],
   [.hswap, .swap],
   [.swap, .cxswap],
   [.hswap, .cxswap, .cxswap],
   [.hswap, .cxswap, .swap],
   [.hswap, .swap, .cxswap]]

def aut12Elements : List Cl2 := aut12WitnessWords.map evalCHAut

theorem carbon_helix_automorphism_group_exact_order_12 :
    -- 1. All 12 elements are pairwise distinct in Cl_2 / U(1) AND have 12 distinct symplectic projections!
    aut12Elements.length = 12 ∧
    aut12Elements.Nodup ∧
    (aut12Elements.map sympRead).Nodup ∧
    -- 2. Contains identity and is closed under all 3 free automorphism generators (hence exact subgroup G_aut^CH)!
    idCl2 ∈ aut12Elements ∧
    (∀ c ∈ aut12Elements, ∀ g : CHAutGen, compCl2 c (chAutGenCl2 g) ∈ aut12Elements) ∧
    -- 3. Trivial intersection with the 16-element logical Pauli group: ZERO non-identity logical Paulis at 0 QEC cost!
    (∀ m : Fin 16, pauliCl2 m ∈ aut12Elements ↔ m = 0) := by
  decide

theorem evalCHAut_always_in_aut12 (w : List CHAutGen) : evalCHAut w ∈ aut12Elements := by
  have hinfo := carbon_helix_automorphism_group_exact_order_12
  have aux : ∀ (l : List CHAutGen) (c : Cl2), c ∈ aut12Elements →
      l.foldl (fun acc g => compCl2 acc (chAutGenCl2 g)) c ∈ aut12Elements := by
    intro l; induction l with
    | nil => intro c hc; exact hc
    | cons g rest ih => intro c hc; exact ih _ (hinfo.2.2.2.2.1 c hc g)
  exact aux w idCl2 hinfo.2.2.2.1

def autCz36WitnessWords : List (List CHGen) :=
  [[],
   [.aut .cxswap],
   [.cz],
   [.aut .hswap],
   [.aut .swap],
   [.aut .cxswap, .aut .cxswap],
   [.aut .cxswap, .cz],
   [.aut .cxswap, .aut .swap],
   [.cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap],
   [.aut .hswap, .cz],
   [.aut .hswap, .aut .swap],
   [.aut .swap, .aut .cxswap],
   [.aut .swap, .cz],
   [.aut .cxswap, .aut .cxswap, .cz],
   [.aut .cxswap, .aut .swap, .cz],
   [.cz, .aut .hswap, .aut .cxswap],
   [.cz, .aut .hswap, .aut .swap],
   [.aut .hswap, .aut .cxswap, .aut .cxswap],
   [.aut .hswap, .aut .cxswap, .cz],
   [.aut .hswap, .aut .cxswap, .aut .swap],
   [.aut .hswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .swap, .aut .cxswap],
   [.aut .hswap, .aut .swap, .cz],
   [.aut .swap, .aut .cxswap, .cz],
   [.aut .cxswap, .aut .cxswap, .cz, .aut .hswap],
   [.cz, .aut .hswap, .aut .cxswap, .aut .swap],
   [.aut .hswap, .aut .cxswap, .aut .cxswap, .cz],
   [.aut .hswap, .aut .cxswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap, .aut .swap, .cz],
   [.aut .hswap, .aut .swap, .aut .cxswap, .cz],
   [.aut .hswap, .aut .swap, .cz, .aut .hswap],
   [.aut .swap, .aut .cxswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap, .aut .cxswap, .cz, .aut .hswap],
   [.aut .hswap, .aut .cxswap, .aut .swap, .cz, .aut .hswap],
   [.aut .hswap, .aut .swap, .aut .cxswap, .cz, .aut .hswap]]

def autCz36Elements : List Cl2 := autCz36WitnessWords.map evalCH

set_option maxHeartbeats 1600000 in
theorem carbon_helix_aut_plus_cz_split_order_36 :
    -- Even adjoining g_CZ = CZ_{0,1} * Z_0 Z_1 yields a SPLIT section of order 36 (zero non-identity Paulis)!
    autCz36Elements.length = 36 ∧
    autCz36Elements.Nodup ∧
    (autCz36Elements.map sympRead).Nodup ∧
    idCl2 ∈ autCz36Elements ∧
    (∀ c ∈ autCz36Elements, ∀ g ∈ [CHGen.aut .swap, CHGen.aut .cxswap, CHGen.aut .hswap, CHGen.cz],
      compCl2 c (chGenCl2 g) ∈ autCz36Elements) ∧
    (∀ m : Fin 16, pauliCl2 m ∈ autCz36Elements ↔ m = 0) := by
  decide


/-! ## Section 8. Full `11,520` Signed Clifford Completeness & Exact `{12, 96, 504, 2160, 5724, 2988, 36}` QEC Cost -/

structure P2Tok where
  x0 : Bool
  x1 : Bool
  z0 : Bool
  z1 : Bool
  sgn : Bool
  deriving DecidableEq

structure Tok4 where
  t0 : P2Tok
  t1 : P2Tok
  t2 : P2Tok
  t3 : P2Tok
  deriving DecidableEq

def wordToTok (w : Word 2) : P2Tok :=
  ⟨w.x 0, w.x 1, w.z 0, w.z 1, wordSignBit w⟩

def tokToWord (t : P2Tok) : Word 2 :=
  let yParity := (t.z0 && t.x0) ^^ (t.z1 && t.x1)
  let p : Fin 4 := (if t.sgn then 2 else 0) + (if yParity then 1 else 0)
  mkW2 t.x0 t.x1 t.z0 t.z1 p

theorem tokToWord_wordToTok (w : Word 2) (h : isHermNonId2 w = true) :
    tokToWord (wordToTok w) = w := by
  rw [word2_eta w] at h ⊢
  exact (by decide :
    ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
      isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true →
      tokToWord (wordToTok (mkW2 x0 x1 z0 z1 p)) = mkW2 x0 x1 z0 z1 p)
    (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p h

def cl2ToTok4 (c : Cl2) : Tok4 :=
  ⟨wordToTok c.x0, wordToTok c.x1, wordToTok c.z0, wordToTok c.z1⟩

def tok4ToCl2 (t : Tok4) : Cl2 :=
  ⟨tokToWord t.t0, tokToWord t.t1, tokToWord t.t2, tokToWord t.t3⟩

theorem tok4ToCl2_cl2ToTok4 (c : Cl2) (hv : ValidCl2 c = true) :
    tok4ToCl2 (cl2ToTok4 c) = c := by
  cases c with
  | mk x0 x1 z0 z1 =>
    simp only [ValidCl2, Bool.and_eq_true] at hv
    rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
    dsimp only [cl2ToTok4, tok4ToCl2]
    rw [tokToWord_wordToTok x0 hx0, tokToWord_wordToTok x1 hx1,
        tokToWord_wordToTok z0 hz0, tokToWord_wordToTok z1 hz1]

def tokNonZero (t : P2Tok) : Bool := t.x0 || t.x1 || t.z0 || t.z1

def tokSkew (a b : P2Tok) : Bool :=
  ((a.z0 && b.x0) ^^ (a.z1 && b.x1)) ^^ ((a.x0 && b.z0) ^^ (a.x1 && b.z1))

def ValidTok4 (t : Tok4) : Bool :=
  tokNonZero t.t0 && tokNonZero t.t1 && tokNonZero t.t2 && tokNonZero t.t3 &&
  tokSkew t.t0 t.t2 && tokSkew t.t1 t.t3 &&
  !(tokSkew t.t0 t.t1) && !(tokSkew t.t0 t.t3) && !(tokSkew t.t1 t.t2) && !(tokSkew t.t2 t.t3)

theorem validTok4_cl2ToTok4 (c : Cl2) (hv : ValidCl2 c = true) :
    ValidTok4 (cl2ToTok4 c) = true := by
  have hnz : ∀ w : Word 2, isHermNonId2 w = true → tokNonZero (wordToTok w) = true := by
    intro w hw; rw [word2_eta w] at hw ⊢
    exact (by decide : ∀ (x0 x1 z0 z1 : Bool) (p : Fin 4),
      isHermNonId2 (mkW2 x0 x1 z0 z1 p) = true → tokNonZero (wordToTok (mkW2 x0 x1 z0 z1 p)) = true)
      (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p hw
  have hsk : ∀ u v : Word 2, tokSkew (wordToTok u) (wordToTok v) = skew2 u v := by
    intro u v
    dsimp only [tokSkew, wordToTok, skew2, dot, crossing_eq_and]
    cases (u.x 0) <;> cases (u.x 1) <;> cases (u.z 0) <;> cases (u.z 1) <;>
    cases (v.x 0) <;> cases (v.x 1) <;> cases (v.z 0) <;> cases (v.z 1) <;> rfl
  simp only [ValidCl2, Bool.and_eq_true] at hv
  rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨hx0, hx1⟩, hz0⟩, hz1⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  simp only [ValidTok4, cl2ToTok4, hsk, hnz _ hx0, hnz _ hx1, hnz _ hz0, hnz _ hz1,
    s1, s2, s3, s4, s5, s6, Bool.and_self]

theorem validCl2_tok4ToCl2 (t : Tok4) (ht : ValidTok4 t = true) :
    ValidCl2 (tok4ToCl2 t) = true ∧ cl2ToTok4 (tok4ToCl2 t) = t := by
  have hherm : ∀ p : P2Tok, tokNonZero p = true →
      isHermNonId2 (tokToWord p) = true ∧ wordToTok (tokToWord p) = p := by
    intro ⟨x0, x1, z0, z1, sgn⟩
    revert x0 x1 z0 z1 sgn; decide
  have hsk : ∀ a b : P2Tok, skew2 (tokToWord a) (tokToWord b) = tokSkew a b := by
    intro ⟨ax0, ax1, az0, az1, as⟩ ⟨bx0, bx1, bz0, bz1, bs⟩
    dsimp only [tokToWord, mkW2, mask2, skew2, tokSkew, dot, crossing_eq_and]
    cases ax0 <;> cases ax1 <;> cases az0 <;> cases az1 <;>
    cases bx0 <;> cases bx1 <;> cases bz0 <;> cases bz1 <;> rfl
  rcases t with ⟨t0, t1, t2, t3⟩
  simp only [ValidTok4, Bool.and_eq_true] at ht
  rcases ht with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  refine ⟨?_, ?_⟩
  · simp only [ValidCl2, tok4ToCl2, hsk, (hherm t0 h0).1, (hherm t1 h1).1,
      (hherm t2 h2).1, (hherm t3 h3).1, s1, s2, s3, s4, s5, s6, Bool.and_self]
  · dsimp only [cl2ToTok4, tok4ToCl2]
    rw [(hherm t0 h0).2, (hherm t1 h1).2, (hherm t2 h2).2, (hherm t3 h3).2]

def stepTokB : CHGen → P2Tok → P2Tok
  | .aut .swap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .swap, ⟨true, false, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .swap, ⟨false, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .swap, ⟨true, true, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .swap, ⟨false, false, true, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .swap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .swap, ⟨false, true, true, false, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .swap, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .swap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .swap, ⟨true, false, false, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .swap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .swap, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .swap, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .swap, ⟨true, false, true, true, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .swap, ⟨false, true, true, true, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .swap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .cxswap, ⟨true, false, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .cxswap, ⟨false, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .cxswap, ⟨true, true, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .cxswap, ⟨false, false, true, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .cxswap, ⟨true, false, true, false, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .cxswap, ⟨false, true, true, false, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .cxswap, ⟨true, true, true, false, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .cxswap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .cxswap, ⟨true, false, false, true, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .cxswap, ⟨true, true, false, true, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .cxswap, ⟨false, false, true, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .cxswap, ⟨true, false, true, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .cxswap, ⟨false, true, true, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .cxswap, ⟨true, true, true, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .hswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, false, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .hswap, ⟨true, true, false, false, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .hswap, ⟨false, false, true, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, false, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .hswap, ⟨true, true, true, false, s⟩ => ⟨false, true, true, true, !s⟩
  | .aut .hswap, ⟨false, false, false, true, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, true, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .aut .hswap, ⟨true, true, false, true, s⟩ => ⟨true, false, true, true, !s⟩
  | .aut .hswap, ⟨false, false, true, true, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, true, s⟩ => ⟨true, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .aut .hswap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .cz, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .cz, ⟨true, false, false, false, s⟩ => ⟨true, false, false, true, !s⟩
  | .cz, ⟨false, true, false, false, s⟩ => ⟨false, true, true, false, !s⟩
  | .cz, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .cz, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .cz, ⟨true, false, true, false, s⟩ => ⟨true, false, true, true, !s⟩
  | .cz, ⟨false, true, true, false, s⟩ => ⟨false, true, false, false, !s⟩
  | .cz, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .cz, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .cz, ⟨true, false, false, true, s⟩ => ⟨true, false, false, false, !s⟩
  | .cz, ⟨false, true, false, true, s⟩ => ⟨false, true, true, true, !s⟩
  | .cz, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .cz, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .cz, ⟨true, false, true, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .cz, ⟨false, true, true, true, s⟩ => ⟨false, true, false, true, !s⟩
  | .cz, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩
  | .ss, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .ss, ⟨true, false, false, false, s⟩ => ⟨true, false, true, false, s⟩
  | .ss, ⟨false, true, false, false, s⟩ => ⟨false, true, false, true, s⟩
  | .ss, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .ss, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .ss, ⟨true, false, true, false, s⟩ => ⟨true, false, false, false, !s⟩
  | .ss, ⟨false, true, true, false, s⟩ => ⟨false, true, true, true, s⟩
  | .ss, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .ss, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .ss, ⟨true, false, false, true, s⟩ => ⟨true, false, true, true, s⟩
  | .ss, ⟨false, true, false, true, s⟩ => ⟨false, true, false, false, !s⟩
  | .ss, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .ss, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .ss, ⟨true, false, true, true, s⟩ => ⟨true, false, false, true, !s⟩
  | .ss, ⟨false, true, true, true, s⟩ => ⟨false, true, true, false, !s⟩
  | .ss, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩

def stepTokInvB : CHGen → P2Tok → P2Tok
  | .aut .swap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .swap, ⟨true, false, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .swap, ⟨false, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .swap, ⟨true, true, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .swap, ⟨false, false, true, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .swap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .swap, ⟨false, true, true, false, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .swap, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .swap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .swap, ⟨true, false, false, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .swap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .swap, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .swap, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .swap, ⟨true, false, true, true, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .swap, ⟨false, true, true, true, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .swap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .cxswap, ⟨true, false, false, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .cxswap, ⟨false, true, false, false, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .cxswap, ⟨true, true, false, false, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .cxswap, ⟨false, false, true, false, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .cxswap, ⟨true, false, true, false, s⟩ => ⟨false, true, true, true, s⟩
  | .aut .cxswap, ⟨false, true, true, false, s⟩ => ⟨true, true, true, true, s⟩
  | .aut .cxswap, ⟨true, true, true, false, s⟩ => ⟨true, false, true, true, s⟩
  | .aut .cxswap, ⟨false, false, false, true, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .cxswap, ⟨true, false, false, true, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .cxswap, ⟨false, true, false, true, s⟩ => ⟨true, true, true, false, s⟩
  | .aut .cxswap, ⟨true, true, false, true, s⟩ => ⟨true, false, true, false, s⟩
  | .aut .cxswap, ⟨false, false, true, true, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .cxswap, ⟨true, false, true, true, s⟩ => ⟨false, true, false, true, s⟩
  | .aut .cxswap, ⟨false, true, true, true, s⟩ => ⟨true, true, false, true, s⟩
  | .aut .cxswap, ⟨true, true, true, true, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .hswap, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, false, s⟩ => ⟨false, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, false, s⟩ => ⟨false, false, true, false, s⟩
  | .aut .hswap, ⟨true, true, false, false, s⟩ => ⟨false, false, true, true, s⟩
  | .aut .hswap, ⟨false, false, true, false, s⟩ => ⟨false, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, false, s⟩ => ⟨false, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, false, s⟩ => ⟨false, true, true, false, s⟩
  | .aut .hswap, ⟨true, true, true, false, s⟩ => ⟨false, true, true, true, !s⟩
  | .aut .hswap, ⟨false, false, false, true, s⟩ => ⟨true, false, false, false, s⟩
  | .aut .hswap, ⟨true, false, false, true, s⟩ => ⟨true, false, false, true, s⟩
  | .aut .hswap, ⟨false, true, false, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .aut .hswap, ⟨true, true, false, true, s⟩ => ⟨true, false, true, true, !s⟩
  | .aut .hswap, ⟨false, false, true, true, s⟩ => ⟨true, true, false, false, s⟩
  | .aut .hswap, ⟨true, false, true, true, s⟩ => ⟨true, true, false, true, !s⟩
  | .aut .hswap, ⟨false, true, true, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .aut .hswap, ⟨true, true, true, true, s⟩ => ⟨true, true, true, true, s⟩
  | .cz, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .cz, ⟨true, false, false, false, s⟩ => ⟨true, false, false, true, !s⟩
  | .cz, ⟨false, true, false, false, s⟩ => ⟨false, true, true, false, !s⟩
  | .cz, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .cz, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .cz, ⟨true, false, true, false, s⟩ => ⟨true, false, true, true, !s⟩
  | .cz, ⟨false, true, true, false, s⟩ => ⟨false, true, false, false, !s⟩
  | .cz, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .cz, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .cz, ⟨true, false, false, true, s⟩ => ⟨true, false, false, false, !s⟩
  | .cz, ⟨false, true, false, true, s⟩ => ⟨false, true, true, true, !s⟩
  | .cz, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .cz, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .cz, ⟨true, false, true, true, s⟩ => ⟨true, false, true, false, !s⟩
  | .cz, ⟨false, true, true, true, s⟩ => ⟨false, true, false, true, !s⟩
  | .cz, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩
  | .ss, ⟨false, false, false, false, s⟩ => ⟨false, false, false, false, s⟩
  | .ss, ⟨true, false, false, false, s⟩ => ⟨true, false, true, false, !s⟩
  | .ss, ⟨false, true, false, false, s⟩ => ⟨false, true, false, true, !s⟩
  | .ss, ⟨true, true, false, false, s⟩ => ⟨true, true, true, true, !s⟩
  | .ss, ⟨false, false, true, false, s⟩ => ⟨false, false, true, false, s⟩
  | .ss, ⟨true, false, true, false, s⟩ => ⟨true, false, false, false, s⟩
  | .ss, ⟨false, true, true, false, s⟩ => ⟨false, true, true, true, !s⟩
  | .ss, ⟨true, true, true, false, s⟩ => ⟨true, true, false, true, !s⟩
  | .ss, ⟨false, false, false, true, s⟩ => ⟨false, false, false, true, s⟩
  | .ss, ⟨true, false, false, true, s⟩ => ⟨true, false, true, true, !s⟩
  | .ss, ⟨false, true, false, true, s⟩ => ⟨false, true, false, false, s⟩
  | .ss, ⟨true, true, false, true, s⟩ => ⟨true, true, true, false, !s⟩
  | .ss, ⟨false, false, true, true, s⟩ => ⟨false, false, true, true, s⟩
  | .ss, ⟨true, false, true, true, s⟩ => ⟨true, false, false, true, s⟩
  | .ss, ⟨false, true, true, true, s⟩ => ⟨false, true, true, false, s⟩
  | .ss, ⟨true, true, true, true, s⟩ => ⟨true, true, false, false, !s⟩

theorem stepTokFast_correct :
    ∀ (g : CHGen) (t : P2Tok), tokNonZero t = true →
      stepTokB g t = wordToTok (evalCl2 (chGenCl2 g) (tokToWord t)) ∧
      stepTokInvB g (stepTokB g t) = t ∧
      stepTokB g (stepTokInvB g t) = t ∧
      tokNonZero (stepTokB g t) = true ∧
      tokNonZero (stepTokInvB g t) = true := by
  intro g ⟨x0, x1, z0, z1, s⟩
  cases g with
  | cz => revert x0 x1 z0 z1 s; decide
  | ss => revert x0 x1 z0 z1 s; decide
  | aut a => cases a <;> (revert x0 x1 z0 z1 s; decide)

def stepTok4 (g : CHGen) (t : Tok4) : Tok4 :=
  ⟨stepTokB g t.t0, stepTokB g t.t1, stepTokB g t.t2, stepTokB g t.t3⟩

def stepTok4Inv (g : CHGen) (t : Tok4) : Tok4 :=
  ⟨stepTokInvB g t.t0, stepTokInvB g t.t1, stepTokInvB g t.t2, stepTokInvB g t.t3⟩

theorem stepTok4_inv_cancel (g : CHGen) (t : Tok4) (hv : ValidTok4 t = true) :
    stepTok4 g (stepTok4Inv g t) = t ∧ stepTok4Inv g (stepTok4 g t) = t := by
  rcases t with ⟨t0, t1, t2, t3⟩
  have hnz : tokNonZero t0 = true ∧ tokNonZero t1 = true ∧ tokNonZero t2 = true ∧ tokNonZero t3 = true := by
    simp only [ValidTok4, Bool.and_eq_true] at hv
    rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
    exact ⟨h0, h1, h2, h3⟩
  refine ⟨?_, ?_⟩
  · dsimp only [stepTok4, stepTok4Inv]
    rw [(stepTokFast_correct g t0 hnz.1).2.2.1, (stepTokFast_correct g t1 hnz.2.1).2.2.1,
        (stepTokFast_correct g t2 hnz.2.2.1).2.2.1, (stepTokFast_correct g t3 hnz.2.2.2).2.2.1]
  · dsimp only [stepTok4, stepTok4Inv]
    rw [(stepTokFast_correct g t0 hnz.1).2.1, (stepTokFast_correct g t1 hnz.2.1).2.1,
        (stepTokFast_correct g t2 hnz.2.2.1).2.1, (stepTokFast_correct g t3 hnz.2.2.2).2.1]

theorem cl2ToTok4_comp_gen (c : Cl2) (g : CHGen) (hv : ValidCl2 c = true) :
    cl2ToTok4 (compCl2 c (chGenCl2 g)) = stepTok4 g (cl2ToTok4 c) := by
  cases c with
  | mk x0 x1 z0 z1 =>
    have h4 : isHermNonId2 x0 = true ∧ isHermNonId2 x1 = true ∧
              isHermNonId2 z0 = true ∧ isHermNonId2 z1 = true := by
      simp only [ValidCl2, Bool.and_eq_true] at hv
      rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
      exact ⟨h0, h1, h2, h3⟩
    have hnz (w : Word 2) (hw : isHermNonId2 w = true) : tokNonZero (wordToTok w) = true := by
      rw [word2_eta w] at hw ⊢
      exact (by decide : ∀ (a b c d : Bool) (p : Fin 4),
        isHermNonId2 (mkW2 a b c d p) = true → tokNonZero (wordToTok (mkW2 a b c d p)) = true)
        (w.x 0) (w.x 1) (w.z 0) (w.z 1) w.p hw
    dsimp only [cl2ToTok4, compCl2, stepTok4]
    rw [(stepTokFast_correct g _ (hnz x0 h4.1)).1,
        (stepTokFast_correct g _ (hnz x1 h4.2.1)).1,
        (stepTokFast_correct g _ (hnz z0 h4.2.2.1)).1,
        (stepTokFast_correct g _ (hnz z1 h4.2.2.2)).1,
        tokToWord_wordToTok x0 h4.1, tokToWord_wordToTok x1 h4.2.1,
        tokToWord_wordToTok z0 h4.2.2.1, tokToWord_wordToTok z1 h4.2.2.2]

theorem stepTok4_preserves_valid (g : CHGen) (t : Tok4) (ht : ValidTok4 t = true) :
    ValidTok4 (stepTok4 g t) = true ∧ ValidTok4 (stepTok4Inv g t) = true := by
  have hpres : ∀ (g' : CHGen) (a b : P2Tok), tokNonZero a = true → tokNonZero b = true →
      tokSkew (stepTokB g' a) (stepTokB g' b) = tokSkew a b ∧
      tokSkew (stepTokInvB g' a) (stepTokInvB g' b) = tokSkew a b := by
    intro g' ⟨ax0, ax1, az0, az1, as⟩ ⟨bx0, bx1, bz0, bz1, bs⟩
    cases g' with
    | cz => revert ax0 ax1 az0 az1 as bx0 bx1 bz0 bz1 bs; decide
    | ss => revert ax0 ax1 az0 az1 as bx0 bx1 bz0 bz1 bs; decide
    | aut ga => cases ga <;> (revert ax0 ax1 az0 az1 as bx0 bx1 bz0 bz1 bs; decide)
  rcases t with ⟨t0, t1, t2, t3⟩
  simp only [ValidTok4, Bool.and_eq_true] at ht ⊢
  rcases ht with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  refine ⟨?_, ?_⟩
  · dsimp only [stepTok4]
    rw [(hpres g t0 t2 h0 h2).1, (hpres g t1 t3 h1 h3).1, (hpres g t0 t1 h0 h1).1,
        (hpres g t0 t3 h0 h3).1, (hpres g t1 t2 h1 h2).1, (hpres g t2 t3 h2 h3).1]
    exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨(stepTokFast_correct g t0 h0).2.2.2.1,
                    (stepTokFast_correct g t1 h1).2.2.2.1⟩,
                   (stepTokFast_correct g t2 h2).2.2.2.1⟩,
                  (stepTokFast_correct g t3 h3).2.2.2.1⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩
  · dsimp only [stepTok4Inv]
    rw [(hpres g t0 t2 h0 h2).2, (hpres g t1 t3 h1 h3).2, (hpres g t0 t1 h0 h1).2,
        (hpres g t0 t3 h0 h3).2, (hpres g t1 t2 h1 h2).2, (hpres g t2 t3 h2 h3).2]
    exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨(stepTokFast_correct g t0 h0).2.2.2.2,
                    (stepTokFast_correct g t1 h1).2.2.2.2⟩,
                   (stepTokFast_correct g t2 h2).2.2.2.2⟩,
                  (stepTokFast_correct g t3 h3).2.2.2.2⟩, s1⟩, s2⟩, s3⟩, s4⟩, s5⟩, s6⟩

theorem compCl2_gen_valid (c : Cl2) (g : CHGen) (hv : ValidCl2 c = true) :
    ValidCl2 (compCl2 c (chGenCl2 g)) = true := by
  have ht := validTok4_cl2ToTok4 c hv
  have hstep_valid := (stepTok4_preserves_valid g (cl2ToTok4 c) ht).1
  have hrec : tok4ToCl2 (stepTok4 g (cl2ToTok4 c)) = compCl2 c (chGenCl2 g) := by
    rw [← cl2ToTok4_comp_gen c g hv]
    cases c with
    | mk x0 x1 z0 z1 =>
      have h4 : isHermNonId2 x0 = true ∧ isHermNonId2 x1 = true ∧
                isHermNonId2 z0 = true ∧ isHermNonId2 z1 = true := by
        simp only [ValidCl2, Bool.and_eq_true] at hv
        rcases hv with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, _⟩, _⟩, _⟩, _⟩, _⟩, _⟩
        exact ⟨h0, h1, h2, h3⟩
      have hh : ∀ (g' : CHGen) (w : Word 2), isHermNonId2 w = true →
          isHermNonId2 (evalCl2 (chGenCl2 g') w) = true := by
        intro g' w hw; rw [word2_eta w] at hw ⊢
        cases g' with
        | cz => revert hw; generalize w.x 0 = a; generalize w.x 1 = b; generalize w.z 0 = c0; generalize w.z 1 = d; generalize w.p = p; revert a b c0 d p; decide
        | ss => revert hw; generalize w.x 0 = a; generalize w.x 1 = b; generalize w.z 0 = c0; generalize w.z 1 = d; generalize w.p = p; revert a b c0 d p; decide
        | aut ga => cases ga <;> (revert hw; generalize w.x 0 = a; generalize w.x 1 = b; generalize w.z 0 = c0; generalize w.z 1 = d; generalize w.p = p; revert a b c0 d p; decide)
      dsimp only [cl2ToTok4, tok4ToCl2, compCl2]
      rw [tokToWord_wordToTok _ (hh g x0 h4.1), tokToWord_wordToTok _ (hh g x1 h4.2.1),
          tokToWord_wordToTok _ (hh g z0 h4.2.2.1), tokToWord_wordToTok _ (hh g z1 h4.2.2.2)]
  rw [← hrec]
  exact (validCl2_tok4ToCl2 _ hstep_valid).1

theorem evalCH_valid (w : List CHGen) : ValidCl2 (evalCH w) = true := by
  have h0 : ValidCl2 idCl2 = true := by decide
  have aux : ∀ (l : List CHGen) (c : Cl2), ValidCl2 c = true →
      ValidCl2 (l.foldl (fun acc g => compCl2 acc (chGenCl2 g)) c) = true := by
    intro l; induction l with
    | nil => intro c hc; exact hc
    | cons g rest ih => intro c hc; exact ih _ (compCl2_gen_valid c g hc)
  exact aux w idCl2 h0

/-! ### Unified Depth-20 Pure-Bool Radix Trie for All `11,520` Signed Cliffords -/

inductive Trie20 where
  | empty
  | leaf (tier depth : Nat)
  | branch (l r : Trie20)

def tok4Bits (t : Tok4) : List Bool :=
  [t.t0.x0, t.t0.x1, t.t0.z0, t.t0.z1,
   t.t1.x0, t.t1.x1, t.t1.z0, t.t1.z1,
   t.t2.x0, t.t2.x1, t.t2.z0, t.t2.z1,
   t.t3.x0, t.t3.x1, t.t3.z0, t.t3.z1,
   t.t0.sgn, t.t1.sgn, t.t2.sgn, t.t3.sgn]

def bits20ToTok4 : List Bool → Option Tok4
  | [x00, x01, z00, z01, x10, x11, z10, z11,
     x20, x21, z20, z21, x30, x31, z30, z31,
     s0, s1, s2, s3] =>
    some ⟨⟨x00, x01, z00, z01, s0⟩, ⟨x10, x11, z10, z11, s1⟩,
          ⟨x20, x21, z20, z21, s2⟩, ⟨x30, x31, z30, z31, s3⟩⟩
  | _ => none

theorem bits20ToTok4_tok4Bits (t : Tok4) : bits20ToTok4 (tok4Bits t) = some t := by
  rcases t with ⟨⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩, ⟨_, _, _, _, _⟩⟩
  rfl

def lookupTrie20 : Trie20 → List Bool → Option (Nat × Nat)
  | .empty, _ => none
  | .leaf tier depth, [] => some (tier, depth)
  | .leaf _ _, _ :: _ => none
  | .branch _ _, [] => none
  | .branch l _, false :: bs => lookupTrie20 l bs
  | .branch _ r, true :: bs => lookupTrie20 r bs

def lookupTok4 (root : Trie20) (t : Tok4) : Option (Nat × Nat) :=
  lookupTrie20 root (tok4Bits t)

def trieCountAll : Trie20 → Nat
  | .empty => 0
  | .leaf _ _ => 1
  | .branch l r => trieCountAll l + trieCountAll r

def trieCountTier (targetTier : Nat) : Trie20 → Nat
  | .empty => 0
  | .leaf tier _ => if tier == targetTier then 1 else 0
  | .branch l r => trieCountTier targetTier l + trieCountTier targetTier r

def trieMinTier : Trie20 → Nat
  | .empty => 999
  | .leaf tier _ => tier
  | .branch l r => Nat.min (trieMinTier l) (trieMinTier r)

def trieCountUnsignedTier (targetTier : Nat) : Trie20 → Nat → Nat
  | .empty, _ => 0
  | t, 16 => if trieMinTier t == targetTier then 1 else 0
  | .leaf _ _, _ => 0
  | .branch l r, d => trieCountUnsignedTier targetTier l (d + 1) + trieCountUnsignedTier targetTier r (d + 1)

def idTok4 : Tok4 := cl2ToTok4 idCl2
def allCHGens : List CHGen := [.aut .swap, .aut .cxswap, .aut .hswap, .cz, .ss]

def checkOneTok4 (root : Trie20) (t : Tok4) (tier depth : Nat) : Bool :=
  ValidTok4 t &&
  decide (depth ≤ 18) &&
  (if t == idTok4 then (tier == 0) && (depth == 0)
   else
     decide (depth > 0) &&
     allCHGens.any (fun g =>
       let prev := stepTok4Inv g t
       match lookupTok4 root prev with
       | none => false
       | some (pt, pd) => (pt + chGenCost g == tier) && (pd + 1 == depth))) &&
  allCHGens.all (fun g =>
    let nxt := stepTok4 g t
    match lookupTok4 root nxt with
    | none => false
    | some (nt, _) => decide (nt ≤ tier + chGenCost g))

def verifyTrie20 (root : Trie20) : Trie20 → List Bool → Bool
  | .empty, _ => true
  | .leaf tier depth, revBits =>
    match bits20ToTok4 revBits.reverse with
    | none => false
    | some t => checkOneTok4 root t tier depth
  | .branch l r, revBits =>
    verifyTrie20 root l (false :: revBits) &&
    verifyTrie20 root r (true :: revBits)

theorem verifyTrie20_sound (root : Trie20) :
    ∀ (node : Trie20) (revBits remBits : List Bool) (tier depth : Nat),
      verifyTrie20 root node revBits = true →
      lookupTrie20 node remBits = some (tier, depth) →
      match bits20ToTok4 (revBits.reverse ++ remBits) with
      | none => False
      | some t => checkOneTok4 root t tier depth = true
  | .empty, _, _, _, _, _, hlk => by simp [lookupTrie20] at hlk
  | .leaf vt vd, revBits, remBits, tier, depth, hv, hlk => by
    cases remBits with
    | cons _ _ => simp [lookupTrie20] at hlk
    | nil =>
      simp only [lookupTrie20, Option.some.injEq, Prod.mk.injEq] at hlk
      rcases hlk with ⟨rfl, rfl⟩
      simp only [List.append_nil]
      simp only [verifyTrie20] at hv
      cases hbt : bits20ToTok4 revBits.reverse with
      | none => rw [hbt] at hv; contradiction
      | some t => rw [hbt] at hv; exact hv
  | .branch l r, revBits, remBits, tier, depth, hv, hlk => by
    cases remBits with
    | nil => simp [lookupTrie20] at hlk
    | cons b bs =>
      simp only [verifyTrie20, Bool.and_eq_true] at hv
      cases b with
      | false =>
        simp only [lookupTrie20] at hlk
        have ih := verifyTrie20_sound root l (false :: revBits) bs tier depth hv.1 hlk
        simpa [List.reverse_cons, List.append_assoc] using ih
      | true =>
        simp only [lookupTrie20] at hlk
        have ih := verifyTrie20_sound root r (true :: revBits) bs tier depth hv.2 hlk
        simpa [List.reverse_cons, List.append_assoc] using ih

def chTrie20 : Trie20 :=
  (.branch
  (.branch
    (.branch
      (.branch
        .empty
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 1) (.leaf 2 6)) (.branch (.leaf 2 6) (.leaf 2 3))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 2 3) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 5)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 10)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 2 5))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 3 4) (.leaf 3 10)) (.branch (.leaf 3 12) (.leaf 3 6)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 1 2))) (.branch (.branch (.leaf 5 9) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 4))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 1 5) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 3 9))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 8)))))))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 1 5)) (.branch (.leaf 3 7) (.leaf 2 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 4 8))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 8))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 2 3))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 5)))))))
                            .empty)))))
                  .empty)
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 3) (.leaf 2 5)) (.branch (.leaf 2 6) (.leaf 2 5))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 8) (.leaf 4 7)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 5)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 12)))))))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 11)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 6)) (.branch (.leaf 3 7) (.leaf 2 5))) (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 3 12) (.leaf 3 8)))))))
                            .empty)))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 1 5)) (.branch (.leaf 3 7) (.leaf 2 5))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 3 10) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 7))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 7) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 7)))))
                                .empty))
                            .empty))
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 3 6) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 5 8) (.leaf 3 6))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 1 4) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 11)) (.branch (.leaf 3 6) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 8)))))
                                .empty))
                            .empty))))))))
            .empty)
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 15) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 6 15)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 16)))))
                                .empty))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 4 8))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 11)))))
                                .empty))
                            .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 6 14)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 15)))))))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 5 16)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 4 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 11)))))))
                            .empty)))
                      .empty)))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 6 14)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 15)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 14) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 10))) (.branch (.branch (.leaf 4 13) (.leaf 3 8)) (.branch (.leaf 4 14) (.leaf 3 8)))))))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 16))) (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 14)))))))
                            .empty)))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 15))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 15)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 14)))))
                                .empty))
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 15)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 13) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 4 14)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 14) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 9))) (.branch (.branch (.leaf 4 13) (.leaf 3 9)) (.branch (.leaf 4 14) (.leaf 3 7)))))
                                .empty))
                            .empty)))))))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 5 17))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 17)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 5 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 14)) (.branch (.leaf 3 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 13)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 12)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9))))))
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 4 10) (.leaf 5 12)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 9))))))
                              .empty)
                            .empty))))))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 14)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 15)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 4 10) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 4 9))))))
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 12))) (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 3 9) (.leaf 5 13)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            .empty)))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 5 17))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 12) (.leaf 5 15)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty)
                              .empty)
                            .empty))
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 3 12)) (.branch (.leaf 5 10) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 13)) (.branch (.leaf 3 9) (.leaf 5 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 5 13)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))))
            .empty)))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 7)) (.branch (.leaf 2 6) (.leaf 2 4))) (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 7)) (.branch (.leaf 4 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))))))
                              .empty))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 5 9) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 10) (.leaf 3 8))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 5)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 1 6) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 8))))))))
                          .empty))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 2 4))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 5) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 7))))))
                              .empty))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 1 5)) (.branch (.leaf 3 7) (.leaf 2 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 2 4))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 6))))))))
                          .empty)))
                    .empty)))
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 3) (.leaf 2 5)) (.branch (.leaf 2 5) (.leaf 2 5))) (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 7)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 2 5)) (.branch (.leaf 4 7) (.leaf 4 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 12))))))))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 7))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 1 4)) (.branch (.leaf 3 6) (.leaf 2 5))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 3 12) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 11) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 4 7)))))
                                .empty)))
                          .empty))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 2 5) (.leaf 4 7))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 4 12)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 6)) (.branch (.leaf 3 6) (.leaf 2 5))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 3 12) (.leaf 3 8))))))))
                          .empty)
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 1 4) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 3 6) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 3 12)) (.branch (.leaf 3 6) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 7))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 6) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 8) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 8) (.leaf 5 8)) (.branch (.leaf 5 8) (.leaf 3 6)))))
                                .empty)))
                          .empty)))))))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 6 14))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 16) (.leaf 5 17))))))
                              .empty))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 18)) (.branch (.leaf 5 12) (.leaf 5 16))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 11)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 5 10))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 15))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 14) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 6 14)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 15) (.leaf 5 15))))))))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 8) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 11) (.leaf 5 15)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 7))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 4 11) (.leaf 3 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11))))))))
                          .empty)
                        .empty))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 16))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 3 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 8) (.leaf 5 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 9))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 12)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 7))) (.branch (.branch (.leaf 4 10) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 9)))))
                                .empty)))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 4 10) (.leaf 5 12)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 9) (.leaf 4 8)))))
                                .empty)))
                          .empty))))))
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 6 14)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 14))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 3 8)) (.branch (.leaf 4 13) (.leaf 3 9))))))))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 17))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 15))))))))
                          .empty)))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 5 9) (.leaf 5 15))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 4 13))))))
                              .empty))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 16)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 13) (.leaf 4 15)) (.branch (.leaf 5 12) (.leaf 4 14)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 8) (.leaf 5 10))) (.branch (.branch (.leaf 4 12) (.leaf 3 10)) (.branch (.leaf 4 13) (.leaf 3 7))))))
                              .empty))
                          .empty)))))
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 14)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 15)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 10)))))
                                .empty)))
                          .empty))
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 3 9) (.leaf 5 13))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 4 8) (.leaf 3 7)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 8)))))
                                .empty)))
                          .empty)))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 5 16))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 12) (.leaf 5 16)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 4 9))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 13)) (.branch (.leaf 3 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 5 12)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)))))))
          .empty)
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 7)) (.branch (.leaf 2 4) (.leaf 2 4))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 6) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 6) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))))))
                              .empty)))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 1 6) (.leaf 2 4))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 12)) (.branch (.leaf 3 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 5)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 5 9) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 3 5)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 3 10) (.leaf 3 8))) (.branch (.branch (.leaf 3 7) (.leaf 5 7)) (.branch (.leaf 5 9) (.leaf 3 5))))))))))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 6)) (.branch (.leaf 4 9) (.leaf 2 4))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 6)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 1 3)) (.branch (.leaf 3 5) (.leaf 2 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 5)) (.branch (.leaf 3 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 3 5)) (.branch (.leaf 4 10) (.leaf 4 8)))))))))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 6)) (.branch (.leaf 2 4) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 6) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 6) (.leaf 4 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 5) (.leaf 2 6))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 5) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 7))))))
                              .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 3) (.leaf 2 6)) (.branch (.leaf 2 5) (.leaf 2 5))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 4 8)) (.branch (.leaf 4 7) (.leaf 4 7)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 12)))))
                                .empty))))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 7)) (.branch (.leaf 4 8) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 7))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 1 4)) (.branch (.leaf 3 6) (.leaf 2 5))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 3 12) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 11) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 4 7))))))))))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 1 5) (.leaf 2 5))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 3 12)) (.branch (.leaf 3 7) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 7))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 7) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 8) (.leaf 5 8)) (.branch (.leaf 5 9) (.leaf 3 6)))))))))
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 2 5) (.leaf 4 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 4 12)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 7)) (.branch (.leaf 3 6) (.leaf 2 6))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 3 9) (.leaf 4 8))) (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 3 10) (.leaf 3 8)))))
                                .empty)))))))
                  .empty)
                .empty))
            .empty)
          (.branch
            .empty
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 15))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 14) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 6 14)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 15) (.leaf 5 16)))))
                                .empty))))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 17)) (.branch (.leaf 5 13) (.leaf 5 15)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 5 12)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 6 13))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 5 17))))))
                              .empty)))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 18)) (.branch (.leaf 5 13) (.leaf 5 14))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 5 12))))))
                              .empty)))))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 5 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 3 8) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 7))))))))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 4 8) (.leaf 5 10)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 9)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 15))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 6) (.leaf 4 8))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 5 9)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 6) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 9))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 8) (.leaf 5 11)))))
                                .empty)
                              .empty)))))
                    .empty)))
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 5 15))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 12) (.leaf 5 16)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 9))) (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9)))))
                                .empty)
                              .empty)))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 13)) (.branch (.leaf 3 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 14) (.leaf 5 9)) (.branch (.leaf 4 15) (.leaf 5 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 11))) (.branch (.branch (.leaf 3 6) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 8))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 5 11)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 4 12) (.leaf 2 5)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 10))))))))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 5 10))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 3 9) (.leaf 5 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 3 5)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 7)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 8)))))))))
                        .empty))
                    .empty))
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 5 16))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 15)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 4 15))))))
                              .empty))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 14))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 16)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 5 10) (.leaf 4 13)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 3 8))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 15)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 4 13))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 3 9)))))
                                .empty)))))
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 17))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 4 15)))))
                                .empty))))
                        .empty))
                    .empty))))))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 6 14)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 18) (.leaf 5 15)))))
                                .empty))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 6 14)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 14)))))
                                .empty))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 17)) (.branch (.leaf 5 11) (.leaf 5 17)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 9) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 5 11)))))
                                .empty))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 9) (.leaf 5 15)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 3 8) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty)))))))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 14)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 13)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 6))) (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 4 14)))))
                                .empty)))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 15)) (.branch (.leaf 5 17) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 12)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 3 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 14)) (.branch (.leaf 5 11) (.leaf 5 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 8)) (.branch (.leaf 4 9) (.leaf 5 11)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 15)) (.branch (.leaf 3 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 5 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 5 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 10)))))
                                .empty)))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 5 9))) (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 3 6) (.leaf 4 14)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 13) (.leaf 4 15)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 6 16)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 5 14) (.leaf 4 14)) (.branch (.leaf 5 13) (.leaf 4 13)))))
                                .empty)
                              .empty)))))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 1) (.leaf 2 8)) (.branch (.leaf 2 7) (.leaf 2 5))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 8) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 3) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 6)))))
                                .empty))
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 6)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 2 7) (.leaf 1 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 3 9)))))
                                .empty)))))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 2 5)) (.branch (.leaf 3 9) (.leaf 1 6))) (.branch (.branch (.leaf 3 10) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 9)))))
                                .empty)))))
                      .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 18))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 5 15)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 5 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 13)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 9)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 6) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 5 10)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 8) (.leaf 4 7))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 4 7)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 12)))))
                                .empty)
                              .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 6)) (.branch (.leaf 2 6) (.leaf 2 6))) (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10)))))
                                .empty))))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 10)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 7)) (.branch (.leaf 4 7) (.leaf 3 10))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 3 7)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 6)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 3 7)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 10)))))
                                .empty))
                            .empty))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 5 11) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 7)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 2 5) (.leaf 1 5))) (.branch (.branch (.leaf 3 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 7) (.leaf 3 7)))))
                                .empty))
                            .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 15)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 4 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 13)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 9))) (.branch (.branch (.leaf 3 9) (.leaf 5 9)) (.branch (.leaf 3 6) (.leaf 5 12)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 8)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 16)) (.branch (.leaf 4 12) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 12) (.leaf 2 5)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 8)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))
                .empty))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 5 12)))))
                                .empty))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 16) (.leaf 5 12)))))))))))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))
                            .empty))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 9))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 2 7))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 9)))))))))
                        .empty)))
                  .empty)
                .empty))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 5 14)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 12)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 13) (.leaf 4 7)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))))))))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 11))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 5 13)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))))))
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 8) (.leaf 4 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12)))))))))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 8)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 8) (.leaf 5 12))) (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 4 8)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 5 13) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 13) (.leaf 5 12))))))
                              .empty)))
                        .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 3 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 7)) (.branch (.leaf 5 11) (.leaf 5 12)))))
                                .empty))
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 2 7) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 5 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 5))) (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 4 8))))))))))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 7)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 8)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 5 12))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 5 12)))))))))
                        .empty)
                      .empty)))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 3 12))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 3 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 3 9) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 3 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 4 13) (.leaf 5 11)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 4))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 6)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 7))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 2 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 8)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 12))) (.branch (.branch (.leaf 3 8) (.leaf 3 11)) (.branch (.leaf 2 8) (.leaf 4 10))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 2 7)) (.branch (.leaf 3 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 2 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 3 8) (.leaf 2 8)) (.branch (.leaf 3 10) (.leaf 4 10))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 7))))))
                              .empty)))
                        .empty))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 16) (.leaf 4 12))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 14)))))))))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 5 17)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 3 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 12)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 4 8))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 5 10))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 8)))))
                                .empty))
                            .empty))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 5 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 9) (.leaf 5 11)))))
                                .empty))
                            .empty))
                        .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 13)) (.branch (.leaf 3 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 3 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 2 7))) (.branch (.branch (.leaf 2 6) (.leaf 3 12)) (.branch (.leaf 4 8) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 2 8) (.leaf 3 13)) (.branch (.leaf 3 7) (.leaf 4 9))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 3 11) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 3 12) (.leaf 2 7)) (.branch (.leaf 3 6) (.leaf 4 10))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 9))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 15) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 4 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 16)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 9))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 6) (.leaf 3 6)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 9))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 3 8)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 6 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 5 18)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 12)))))))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 10))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 6 15) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 4 13)))))))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 17)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 4 13))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 7)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 8)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 3 9) (.leaf 3 6))))))))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 3 7) (.leaf 3 8))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 15)))))))
                            .empty)))))
                  .empty)
                .empty))
            (.branch
              (.branch
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 12))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 4 14) (.leaf 4 8))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 17) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 10))))))
                              .empty)))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 14)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 13) (.leaf 5 16)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 12)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 3 8))) (.branch (.branch (.leaf 3 8) (.leaf 3 5)) (.branch (.leaf 4 12) (.leaf 4 14)))))))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 5 15) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 5 10)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 13)) (.branch (.leaf 6 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 12)))))))))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 3 10))) (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 4 13) (.leaf 4 13))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10))))))
                              .empty)))
                        .empty))))
                .empty)
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 6)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 2 9)) (.branch (.leaf 4 10) (.leaf 4 11)))))))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 2 8) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 4)))))))
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 7)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 8) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 9))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 5 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 5) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 6))))))
                              .empty)))
                        .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 12) (.leaf 3 8))) (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 3 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 8) (.leaf 4 15)) (.branch (.leaf 5 12) (.leaf 3 8))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 2 10) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 4 10))))))
                              .empty)
                            .empty)))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 12)) (.branch (.leaf 4 9) (.leaf 3 13))) (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 4 10) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 2 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 12) (.leaf 3 5)) (.branch (.leaf 2 7) (.leaf 4 9)))))))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 3 10) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 5 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 12) (.leaf 4 13)))))))))
                        .empty)
                      .empty)))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 3 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 8)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 3 9)))))))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 12))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 2 5)) (.branch (.leaf 4 8) (.leaf 2 8))) (.branch (.branch (.leaf 4 8) (.leaf 3 12)) (.branch (.leaf 4 10) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 3 11) (.leaf 3 6))) (.branch (.branch (.leaf 2 9) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 4 9))))))))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 8))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 1 5) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 9)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 8))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 15))))))
                              .empty)
                            .empty))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 5 9)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 11) (.leaf 2 8)) (.branch (.leaf 4 11) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 2 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 10) (.leaf 3 7)) (.branch (.leaf 2 8) (.leaf 4 11))))))
                              .empty)
                            .empty))
                        .empty)))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 7) (.leaf 3 7)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 3 7) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 6))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 2 7)))))))
                            .empty))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 8)) (.branch (.leaf 5 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 5 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 8)) (.branch (.leaf 3 6) (.leaf 5 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 5 9) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 3 6)) (.branch (.leaf 4 8) (.leaf 4 8)))))))
                            .empty))
                        .empty)
                      .empty)))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 16) (.leaf 5 12))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 3 10))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 12)))))))
                            .empty)))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 15)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 8)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 4 15))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 9) (.leaf 5 12)))))
                                .empty))))))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty)
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 9))))))
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 2 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 9)))))))
                            .empty))
                        .empty)))
                  .empty)
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  .empty
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 12))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 6))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 6) (.leaf 4 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 3 11))) (.branch (.branch (.leaf 4 11) (.leaf 3 12)) (.branch (.leaf 4 11) (.leaf 5 13)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 6))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 8)) (.branch (.leaf 5 11) (.leaf 4 9)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 11) (.leaf 5 11)))))
                                .empty)))))
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 2 6))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 13)))))
                                .empty)
                              .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 9) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11)))))))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 4 15) (.leaf 3 10)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 2 6) (.leaf 2 8))) (.branch (.branch (.leaf 2 8) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 2 9) (.leaf 3 11)) (.branch (.leaf 3 7) (.leaf 4 10)))))))
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 5 10))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 12)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 4 6) (.leaf 3 8))) (.branch (.branch (.leaf 1 6) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 10)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 3 11) (.leaf 2 8)) (.branch (.leaf 4 7) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 2 6))) (.branch (.branch (.leaf 3 12) (.leaf 2 9)) (.branch (.leaf 3 6) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 3 11) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 4 14)))))
                                .empty)
                              .empty))))))))
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 4 12))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 13))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 4 14)))))
                                .empty))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 3))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))))))
                              .empty)
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 10))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 11) (.leaf 5 10)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 6)))))
                                .empty)))))
                      .empty)))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 5 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 5 14)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 9)) (.branch (.leaf 4 13) (.leaf 3 7))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 11)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 9) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 14) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 16) (.leaf 5 10))))))
                              .empty)
                            .empty))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 7) (.leaf 5 8))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 7))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 7))))))
                              .empty)
                            .empty))))))
                .empty)
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 3 10))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 3 7)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 3 11) (.leaf 5 13)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 8) (.leaf 3 11)) (.branch (.leaf 4 13) (.leaf 5 12)))))
                                .empty))
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 6) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 2 9)) (.branch (.leaf 3 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 7))) (.branch (.branch (.leaf 3 7) (.leaf 2 10)) (.branch (.leaf 3 10) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8)))))))
                            .empty))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 14) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 4 8))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 2 9) (.leaf 3 9))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 8)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 2 10) (.leaf 4 10)))))))
                            .empty)))
                      .empty)))
                .empty)))))))
  (.branch
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 6 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 17) (.leaf 5 15))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 6 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 9)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 16) (.leaf 5 15))))))
                              .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 10) (.leaf 5 16)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 3 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 10))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 10) (.leaf 5 15)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 3 9) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty)))))
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 0) (.leaf 2 7)) (.branch (.leaf 2 7) (.leaf 2 4))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 2) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 2 6) (.leaf 1 6))) (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 3 8))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 11))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 1 3))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 5) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 3 5))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 2 6)) (.branch (.leaf 3 8) (.leaf 1 6))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 3 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 3 8))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8))))))
                              .empty)))
                        .empty))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 18))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 16)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 5 9))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 8) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 11)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 5 10))) (.branch (.branch (.leaf 3 10) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 13)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 8) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 4 8))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 14)) (.branch (.leaf 4 13) (.leaf 5 11)))))
                                .empty)
                              .empty))))))))
              .empty))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 6 14)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 14)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 14)) (.branch (.leaf 3 7) (.leaf 4 15))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 15)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 11))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 14)) (.branch (.leaf 5 10) (.leaf 5 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty)
                              .empty))))))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 14)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 15)) (.branch (.leaf 5 12) (.leaf 5 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 5 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 11))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 4 14) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 8) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 4 14)) (.branch (.leaf 3 6) (.leaf 4 15))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 14) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 15)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 13)))))
                                .empty)
                              .empty))))))))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 6)) (.branch (.leaf 2 7) (.leaf 2 6))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 10))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 2 6)) (.branch (.leaf 3 7) (.leaf 1 6))) (.branch (.branch (.leaf 3 11) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 3 9) (.leaf 3 8))))))
                              .empty)
                            .empty)))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 4 6) (.leaf 3 10))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 3 7))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 2 5) (.leaf 1 5))) (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 4 7) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 7) (.leaf 3 7))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 1 5))) (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 7))))))
                              .empty)
                            .empty))))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 10))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 16))) (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 16)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 5 16)) (.branch (.leaf 4 11) (.leaf 5 10)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 8))))))
                              .empty)
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 12))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 3 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 3 5) (.leaf 5 12)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 5 11)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 5 8))))))
                              .empty)
                            .empty))
                        .empty)))))
              .empty)))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 6 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))))))))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 14) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 14)))))))))))
                    .empty)
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 14) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 6)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 3 7)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 7))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 3 7)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 17)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 14))))))))
                          .empty)))
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 3) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 1 1) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 5))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 2 8)) (.branch (.leaf 4 10) (.leaf 4 10))))))))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 3 4))) (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 9))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 6)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 7) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 2 8) (.leaf 4 10))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 6))) (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 5))))))))
                          .empty)))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 5 9))) (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 5)))))
                                .empty)))))
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 12) (.leaf 3 8))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 13) (.leaf 3 9)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 4 9) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 2 5)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 7)) (.branch (.leaf 2 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 11) (.leaf 3 6)) (.branch (.leaf 2 8) (.leaf 4 10))))))))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 12))) (.branch (.branch (.leaf 2 8) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 2 6)) (.branch (.leaf 4 9) (.leaf 2 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 2 10) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 10)))))
                                .empty)))
                          .empty)))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 4 7)) (.branch (.leaf 3 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 3 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 12)) (.branch (.leaf 5 14) (.leaf 3 9))) (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 5 12) (.leaf 4 14)))))))))
                        .empty)
                      .empty))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 8)) (.branch (.leaf 4 13) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 16) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                .empty))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 15)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 11))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 7))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 4 13) (.leaf 4 14))))))))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 15) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 5 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 14) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 6 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 5 14))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 13)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 8) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 7))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 4 13) (.leaf 4 14)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                .empty)))))
                      .empty)))
                .empty)
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 1 4) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 4 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 3 9)))))))))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 3 7))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 3 8))) (.branch (.branch (.leaf 4 8) (.leaf 3 11)) (.branch (.leaf 5 11) (.leaf 4 14)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 10) (.leaf 4 8))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 3 7) (.leaf 4 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 3 9)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 2 4)) (.branch (.leaf 4 8) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 2 10) (.leaf 3 7)) (.branch (.leaf 3 11) (.leaf 4 8)))))))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 4 11) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 9)) (.branch (.leaf 2 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 2 8) (.leaf 4 10)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 5 9)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 7)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 3 7))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 10)))))
                                .empty))))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 2 7))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 9))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 2 7) (.leaf 4 8)) (.branch (.leaf 3 7) (.leaf 4 9)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 4 10)) (.branch (.leaf 2 8) (.leaf 4 9))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 5 7)) (.branch (.leaf 4 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 3 5)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 8))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 5 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 8)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 3 8)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty))))))))
      (.branch
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 16)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 5 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 5 13))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 3 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 3 11))) (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 5 13) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 17) (.leaf 5 12)))))))))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 10) (.leaf 4 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 14) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 2 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 10))))))))))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 2 6) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 4 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 5 15))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 3 8))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 12))))))
                              .empty))
                          .empty)
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 7)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 9) (.leaf 5 11)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))))))))
                        .empty)
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 1) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 5))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 4 11) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 8) (.leaf 3 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 5))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 3 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 3 9) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 2 4))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 6)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 2 7) (.leaf 3 7))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 9)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 2 8) (.leaf 4 11)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 8) (.leaf 5 10))) (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 11)) (.branch (.leaf 3 10) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 3 11))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 7)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 3 8) (.leaf 2 9)) (.branch (.leaf 3 11) (.leaf 4 10)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 5))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8)))))
                                .empty)))))
                      .empty))))
              .empty))
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 13)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 11))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 3 12) (.leaf 5 12))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                .empty)))))))
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 13)))))))))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 12)) (.branch (.leaf 4 12) (.leaf 5 11)))))
                                .empty)))))
                      .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 14) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 13))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 14)))))))))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 5 12) (.leaf 5 9)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 4 7))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 8))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 5 9)))))))
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 17)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 4 13))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 4 12) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 6)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 6)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7))))))))))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 9) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 9)))))))
                            .empty)))
                      .empty)))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 10))) (.branch (.branch (.leaf 1 3) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 12)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9)))))
                                .empty))))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 4 14) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 4 15)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 3 12) (.leaf 2 7)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 6) (.leaf 2 7))) (.branch (.branch (.leaf 3 13) (.leaf 2 7)) (.branch (.leaf 3 7) (.leaf 4 9)))))))
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 15) (.leaf 4 14))) (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 16) (.leaf 3 8))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 2 6) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 5)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 2 7) (.leaf 3 12)) (.branch (.leaf 3 8) (.leaf 4 9)))))
                                .empty)))))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 12)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 2 6)) (.branch (.leaf 4 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 5 10)))))))
                            .empty))
                        .empty)
                      .empty)))))))
        (.branch
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 10)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 17) (.leaf 5 13)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 3 10))) (.branch (.branch (.leaf 4 13) (.leaf 4 14)) (.branch (.leaf 5 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 3 11))) (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 5 12) (.leaf 5 12))))))))
                          .empty)
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 14)))))
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 3 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 10) (.leaf 5 13))))))
                              .empty)))))
                    .empty)
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 11)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 2 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 10)))))
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 8) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 10))))))))
                          .empty))
                      .empty)
                    .empty)))
              .empty)
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 11)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 8) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 12)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 10))))))))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 12)) (.branch (.leaf 3 7) (.leaf 4 10))) (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 9)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 4 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 16) (.leaf 3 9))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 2 7) (.leaf 3 10)) (.branch (.leaf 4 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 2 9) (.leaf 3 11)) (.branch (.leaf 3 8) (.leaf 4 10))))))))
                          .empty))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 3 12) (.leaf 2 7)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 2 6) (.leaf 2 6))) (.branch (.branch (.leaf 3 13) (.leaf 2 8)) (.branch (.leaf 3 6) (.leaf 4 8)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 13)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 4 14)))))
                                .empty)
                              .empty)))))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 2 2) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 13))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 14)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 7)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 3 9))) (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 5 10))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 17)) (.branch (.leaf 5 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 12))) (.branch (.branch (.leaf 3 9) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 13))))))
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 4 12) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 5)))))
                                .empty)))
                          .empty))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 9))) (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 8) (.leaf 5 10)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 3 6) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 4 7))))))
                              .empty)))
                        .empty)))))))
          (.branch
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 4 12)) (.branch (.leaf 5 14) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 15) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 13)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 4 7) (.leaf 4 8)))))
                                .empty)
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 5 14) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 14)) (.branch (.leaf 5 13) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 12)) (.branch (.leaf 4 11) (.leaf 5 13))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 3 7))) (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 4 9))))))
                              .empty))))
                      .empty))
                  (.branch
                    .empty
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6))) (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 7))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 3 11) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 14))) (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 3 12) (.leaf 5 12))))))
                              .empty)))
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 9) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 2 6)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 12) (.leaf 5 14)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 16)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 5 14) (.leaf 4 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 12) (.leaf 4 13)))))
                                .empty)
                              .empty)))))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 6) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 11))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 5 11) (.leaf 5 10))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 14) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 4 14))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 9) (.leaf 5 10)))))
                                .empty))
                            .empty))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 5 14))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 3 7))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 10))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 2 5))) (.branch (.branch (.leaf 4 10) (.leaf 5 8)) (.branch (.leaf 4 10) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 6))) (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 7)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))
                                .empty))
                            .empty))))))
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 6) (.leaf 3 7)) (.branch (.leaf 4 11) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 3 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 7))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 3 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 14))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 5 12)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 2 8)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 8))) (.branch (.branch (.leaf 3 7) (.leaf 2 9)) (.branch (.leaf 3 11) (.leaf 4 10)))))
                                .empty))
                            .empty)))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 14) (.leaf 5 12))))))
                              .empty)
                            .empty)
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 5) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 3 11))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 2 9) (.leaf 3 9))) (.branch (.branch (.leaf 2 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 11))) (.branch (.branch (.leaf 3 9) (.leaf 3 9)) (.branch (.leaf 2 9) (.leaf 4 11))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8)))))
                                .empty))
                            .empty))
                        .empty)))))
              .empty)))))
    (.branch
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 6 13)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 5 13)))))))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 6 14)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 12) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 17) (.leaf 5 14))))))))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 15) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 15)) (.branch (.leaf 5 11) (.leaf 5 17)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 5 12) (.leaf 5 11)))))))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 10) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 15) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 11) (.leaf 5 16)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 3 10) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 12))))))))
                          .empty)
                        .empty))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 2) (.leaf 2 7)) (.branch (.leaf 2 6) (.leaf 2 6))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 7) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 11))))))))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 8)) (.branch (.leaf 2 6) (.leaf 1 6))) (.branch (.branch (.leaf 3 8) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 8)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 1 5))) (.branch (.branch (.leaf 5 10) (.leaf 3 7)) (.branch (.leaf 5 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 7) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 3 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 2 4)) (.branch (.leaf 3 8) (.leaf 1 5))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 9) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 6)) (.branch (.leaf 3 10) (.leaf 3 7)))))))))
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 10)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 1 5))) (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 8)) (.branch (.leaf 4 7) (.leaf 3 10))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 6))))))))
                          .empty)
                        .empty))))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 11)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 5 17))) (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 5 14)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 7)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 5 9)) (.branch (.leaf 4 12) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 2 5)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 5 11))) (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 5 8))))))))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 16)) (.branch (.leaf 4 12) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 4 11) (.leaf 4 6)) (.branch (.leaf 4 11) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 4 9))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 6))))))))))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 12))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 5 12)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 10)) (.branch (.leaf 4 13) (.leaf 5 8))) (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 3 6) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)))))))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 0 1) (.leaf 2 8)) (.branch (.leaf 2 5) (.leaf 2 5))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 8) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 12)))))))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 2 5)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 3 10) (.leaf 3 6)) (.branch (.leaf 3 10) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 8)) (.branch (.leaf 4 10) (.leaf 3 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 3 9) (.leaf 3 6))))))))))
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 2 5) (.leaf 1 7))) (.branch (.branch (.leaf 3 9) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))))))))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 5 10) (.leaf 3 6)) (.branch (.leaf 5 8) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 8)) (.branch (.leaf 3 9) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 5 8)) (.branch (.leaf 5 10) (.leaf 3 6))))))))))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 9)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 3 6)) (.branch (.leaf 3 9) (.leaf 1 4))) (.branch (.branch (.leaf 4 9) (.leaf 4 7)) (.branch (.leaf 3 6) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 4 8) (.leaf 3 9))) (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 6)))))))
                            .empty)))
                      .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 3 10) (.leaf 4 8)) (.branch (.leaf 4 13) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 5 18))) (.branch (.branch (.leaf 4 11) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 5 14)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 5 12)) (.branch (.leaf 4 12) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 5 9))) (.branch (.branch (.leaf 4 10) (.leaf 5 15)) (.branch (.leaf 4 13) (.leaf 5 12)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 11) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 8))) (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 7)))))))))
                        .empty)))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 8) (.leaf 4 13))) (.branch (.branch (.leaf 4 7) (.leaf 3 9)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 5 11)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 4 14) (.leaf 5 9)) (.branch (.leaf 4 13) (.leaf 5 9)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 6)) (.branch (.leaf 4 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 11) (.leaf 2 4)) (.branch (.leaf 4 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 6)) (.branch (.leaf 4 6) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 9)))))))))
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 10)) (.branch (.leaf 3 8) (.leaf 5 11))) (.branch (.branch (.leaf 3 7) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 12)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 3 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 5 8))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 3 7) (.leaf 5 11)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)))))
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 5 11))) (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 5 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 12))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 15)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 5 10)))))
                                .empty)
                              .empty)
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 5 13))) (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 4 13) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 6 16)) (.branch (.leaf 4 14) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 4 12)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 5 11)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 5 11))) (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 3 7) (.leaf 4 13)))))))
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 4 9) (.leaf 4 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 3 8) (.leaf 4 12)) (.branch (.leaf 3 8) (.leaf 4 13))))))))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 6 15)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 15)) (.branch (.leaf 3 8) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 15)) (.branch (.leaf 5 11) (.leaf 5 14))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 10) (.leaf 5 11)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 14) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 5 12))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 12)))))))
                            .empty))
                        .empty))
                    .empty))))))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 16)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 3 8) (.leaf 4 13))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 10) (.leaf 5 12)))))))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 4 15) (.leaf 3 9))) (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 15) (.leaf 5 11)))))
                                .empty)))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 5 11) (.leaf 5 12))) (.branch (.branch (.leaf 5 9) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 9) (.leaf 5 12)))))))
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 7) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 5 8) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 5 8) (.leaf 4 8))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 14) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 8)))))
                                .empty)))
                          .empty)))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 14) (.leaf 5 13)) (.branch (.leaf 5 14) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 4 11))) (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 11)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 10) (.leaf 5 9)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 7) (.leaf 5 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 5 10)))))
                                .empty))))
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 13)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 13))) (.branch (.branch (.leaf 3 11) (.leaf 5 13)) (.branch (.leaf 4 10) (.leaf 4 14)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 4 7) (.leaf 4 7)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 5 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 6)))))
                                .empty)))
                          .empty))))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 8)) (.branch (.leaf 3 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 13)) (.branch (.leaf 3 8) (.leaf 4 11))) (.branch (.branch (.leaf 2 4) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 8)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 8)) (.branch (.leaf 5 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 11))) (.branch (.branch (.leaf 2 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 3 9) (.leaf 4 8))) (.branch (.branch (.leaf 2 6) (.leaf 3 7)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 9)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 2 7)) (.branch (.leaf 4 9) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 14))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 9)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 15) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 4 15))) (.branch (.branch (.leaf 4 8) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 16)))))
                                .empty)
                              .empty)
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 3 10) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 2 7) (.leaf 2 8))) (.branch (.branch (.leaf 3 11) (.leaf 2 8)) (.branch (.leaf 3 8) (.leaf 4 10)))))
                                .empty)))))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 3 9)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 2 7))) (.branch (.branch (.leaf 2 7) (.leaf 3 12)) (.branch (.leaf 4 7) (.leaf 3 6)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 3 13) (.leaf 3 14))) (.branch (.branch (.leaf 2 8) (.leaf 3 13)) (.branch (.leaf 3 6) (.leaf 4 9))))))
                              .empty))
                          .empty)))))
                .empty)))
          (.branch
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 5 12)))))))
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 16) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 16) (.leaf 5 11)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 12)))))
                                .empty))))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 2 7))) (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 8)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 5))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 2 7) (.leaf 4 10))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 5 7)))))
                                .empty)))))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 16)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 3 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 5 10) (.leaf 5 11)))))))
                            .empty))
                        .empty)
                      .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 6))) (.branch (.branch (.leaf 3 4) (.leaf 3 9)) (.branch (.leaf 4 9) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 3 12))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 4 13) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 5 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 3 10) (.leaf 5 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 3 8) (.leaf 3 8))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 2 8) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 3 9) (.leaf 2 10)) (.branch (.leaf 3 9) (.leaf 4 11)))))
                                .empty)))))))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 2 8) (.leaf 3 8))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 12))) (.branch (.branch (.leaf 3 7) (.leaf 3 11)) (.branch (.leaf 2 9) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 5))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 9) (.leaf 4 7)))))
                                .empty))))
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 5 11))) (.branch (.branch (.leaf 5 13) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 3 11) (.leaf 5 14))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 12) (.leaf 5 13)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 3 7) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 6)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 10) (.leaf 3 8)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      .empty)))))
            (.branch
              .empty
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 4 13) (.leaf 5 14)) (.branch (.leaf 5 16) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 11)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 5))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 3 6) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 7)))))
                                .empty)
                              .empty)
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 9))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 3 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 13) (.leaf 5 12))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 5))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 10) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8)))))))
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 6))) (.branch (.branch (.leaf 4 13) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 2 5)))))
                                .empty)))
                          (.branch
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 5 9) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 12)))))
                                .empty)
                              .empty)
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 4))) (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 6))))))
                              .empty))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 4 9))) (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 10) (.leaf 5 13)))))))
                            .empty))
                        .empty))
                    .empty))
                .empty)))))
      (.branch
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 8) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 15) (.leaf 5 11))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 4 14) (.leaf 4 15)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 3 9) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 5 10)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 15)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 5 11))) (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 5 14) (.leaf 5 15)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 8)) (.branch (.leaf 3 8) (.leaf 4 14))) (.branch (.branch (.leaf 3 8) (.leaf 3 9)) (.branch (.leaf 5 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 4 15))) (.branch (.branch (.leaf 4 15) (.leaf 4 16)) (.branch (.leaf 5 10) (.leaf 5 11))))))))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 7)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty)
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 7)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 9) (.leaf 5 9)) (.branch (.leaf 5 11) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 10) (.leaf 5 9)) (.branch (.leaf 5 10) (.leaf 5 12))))))))
                          .empty)
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 9))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 2 6))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 5 8) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 6) (.leaf 4 8))) (.branch (.branch (.leaf 4 8) (.leaf 4 9)) (.branch (.leaf 5 9) (.leaf 4 8)))))
                                .empty))
                            .empty))))))))
            (.branch
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 11)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 5 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 12))))))))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 6))) (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 11) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 3 7))) (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 8))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 3 6))) (.branch (.branch (.leaf 4 10) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 2 6) (.leaf 4 9))) (.branch (.branch (.leaf 4 8) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 5 8))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 11)) (.branch (.leaf 5 15) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 9) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 5 16) (.leaf 5 11))))))
                              .empty)
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 9) (.leaf 3 8)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 3 9) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 10) (.leaf 5 11))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 5 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 5 16)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 5 12))) (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 5 12) (.leaf 5 15)))))))
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 7)) (.branch (.leaf 4 14) (.leaf 3 9))) (.branch (.branch (.leaf 4 15) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 5 8)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 8)) (.branch (.leaf 4 13) (.leaf 3 8))) (.branch (.branch (.leaf 3 8) (.leaf 3 6)) (.branch (.leaf 5 10) (.leaf 5 11))))))))
                          .empty)
                        .empty)
                      .empty)))
                .empty)
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 10) (.leaf 3 7))) (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 4 9) (.leaf 3 11)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 7) (.leaf 3 12))) (.branch (.branch (.leaf 2 5) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 3 7)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 5 13) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 13))) (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 3 11) (.leaf 5 13)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 9)) (.branch (.leaf 2 9) (.leaf 3 8))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 3 12))) (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 2 10) (.leaf 4 10)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 6))) (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 8) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 4 8))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 9)))))
                                .empty))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 2 9)) (.branch (.leaf 3 9) (.leaf 3 8))) (.branch (.branch (.leaf 3 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 2 7) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 2 9))) (.branch (.branch (.leaf 3 8) (.leaf 2 10)) (.branch (.leaf 3 9) (.leaf 4 11))))))
                              .empty)))))
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 5 12))) (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 12)) (.branch (.leaf 3 10) (.leaf 5 14))) (.branch (.branch (.leaf 4 10) (.leaf 3 11)) (.branch (.leaf 4 12) (.leaf 5 13)))))))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 4 9) (.leaf 3 6))) (.branch (.branch (.leaf 3 6) (.leaf 4 7)) (.branch (.leaf 3 6) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 3 12))) (.branch (.branch (.leaf 1 4) (.leaf 3 11)) (.branch (.leaf 3 11) (.leaf 3 8)))))
                                .empty)
                              .empty))
                          .empty)
                        .empty)
                      .empty))))))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 4 7) (.leaf 3 9))) (.branch (.branch (.leaf 1 5) (.leaf 3 9)) (.branch (.leaf 3 9) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 13)) (.branch (.leaf 3 9) (.leaf 4 10))) (.branch (.branch (.leaf 2 3) (.leaf 3 9)) (.branch (.leaf 4 10) (.leaf 4 7)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 3 9)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 11))) (.branch (.branch (.leaf 2 9) (.leaf 4 10)) (.branch (.leaf 4 11) (.leaf 4 11)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 3 8))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 14))) (.branch (.branch (.leaf 4 7) (.leaf 5 11)) (.branch (.leaf 3 10) (.leaf 4 15)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 12))) (.branch (.branch (.leaf 3 10) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 2 7) (.leaf 2 7))) (.branch (.branch (.leaf 3 11) (.leaf 2 9)) (.branch (.leaf 3 7) (.leaf 4 9))))))
                              .empty)))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 3 10)) (.branch (.leaf 3 8) (.leaf 4 8))) (.branch (.branch (.leaf 2 6) (.leaf 3 8)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 3 10)) (.branch (.leaf 4 8) (.leaf 3 8))) (.branch (.branch (.leaf 1 6) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 3 10)))))
                                .empty)
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 2 8)) (.branch (.leaf 4 10) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 14))) (.branch (.branch (.leaf 3 6) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 8))))))
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 3 9) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 3 10) (.leaf 3 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 3 10)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 2 5) (.leaf 2 6))) (.branch (.branch (.leaf 2 8) (.leaf 3 11)) (.branch (.leaf 4 8) (.leaf 3 7)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 3 12) (.leaf 3 13))) (.branch (.branch (.leaf 2 9) (.leaf 3 12)) (.branch (.leaf 3 6) (.leaf 4 8)))))
                                .empty))
                            .empty)))))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 7))) (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 5) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 2 3) (.leaf 4 10)) (.branch (.leaf 4 10) (.leaf 4 7)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 11)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 13) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 18) (.leaf 4 11))) (.branch (.branch (.leaf 3 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 13))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 5 12)) (.branch (.leaf 5 9) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 5 10) (.leaf 5 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 8))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 10)) (.branch (.leaf 3 11) (.leaf 4 10))) (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 3 9) (.leaf 5 11))))))
                              .empty))))
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 13) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 3 8))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 4 11) (.leaf 5 10))))))))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 3 7))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 12) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 12)) (.branch (.leaf 4 6) (.leaf 5 10))) (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 8))))))
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 11) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 16)) (.branch (.leaf 5 12) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 13))) (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 14)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 4 13) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 4 8)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 8) (.leaf 4 7))) (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 3 6))))))
                              .empty)
                            .empty))))))
                .empty))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 3 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 9) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 12)) (.branch (.leaf 5 11) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 13)) (.branch (.leaf 3 10) (.leaf 5 12))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 2 5))) (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 4 11) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 3 4) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 7)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 13)) (.branch (.leaf 4 9) (.leaf 4 13))) (.branch (.branch (.leaf 4 11) (.leaf 5 14)) (.branch (.leaf 5 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 5 15)) (.branch (.leaf 5 13) (.leaf 4 14))) (.branch (.branch (.leaf 5 10) (.leaf 5 12)) (.branch (.leaf 4 10) (.leaf 4 11)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 6) (.leaf 4 9)) (.branch (.leaf 4 9) (.leaf 3 7))) (.branch (.branch (.leaf 4 12) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 14) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 6) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 2 4))))))
                              .empty)
                            .empty))
                        .empty)))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 2 4) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 6))) (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 12))) (.branch (.branch (.leaf 3 5) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 8)))))
                                .empty)
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 5 13) (.leaf 4 12))) (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 17) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 12)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 5 10) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 11))))))
                              .empty)
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 3 6))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 10) (.leaf 5 11))) (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 11) (.leaf 4 7))))))))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 3 9)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 3 11))) (.branch (.branch (.leaf 4 10) (.leaf 3 10)) (.branch (.leaf 4 12) (.leaf 5 12)))))
                                .empty))
                            .empty))))
                    .empty)))
              .empty)))
        (.branch
          (.branch
            (.branch
              .empty
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 6 14) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 5 14))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 4 13))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 10) (.leaf 5 11)) (.branch (.leaf 4 10) (.leaf 4 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 11)) (.branch (.leaf 5 12) (.leaf 5 18)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 5 12)))))
                                .empty))
                            .empty)))
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 9) (.leaf 5 10)) (.branch (.leaf 4 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 13) (.leaf 5 17)))) (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 6 15) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 10) (.leaf 5 11)) (.branch (.leaf 4 14) (.leaf 4 12)))))
                                .empty)))
                          .empty)
                        .empty))
                    .empty)
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 11)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 14) (.leaf 4 15))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 7)) (.branch (.leaf 5 11) (.leaf 4 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 3 9) (.leaf 3 8)))))
                                .empty)))
                          .empty))
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 8)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 3 9)) (.branch (.leaf 3 10) (.leaf 4 12))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 3 9) (.leaf 3 8))))))
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 11)) (.branch (.leaf 4 15) (.leaf 3 10))) (.branch (.branch (.leaf 5 12) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 12)) (.branch (.leaf 5 12) (.leaf 4 10))) (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 4 15)))))
                                .empty))
                            .empty))
                        .empty))))))
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 10))) (.branch (.branch (.leaf 3 5) (.leaf 3 9)) (.branch (.leaf 3 13) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 7))) (.branch (.branch (.leaf 2 5) (.leaf 4 11)) (.branch (.leaf 3 7) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 5 12) (.leaf 3 11)) (.branch (.leaf 5 12) (.leaf 3 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 5 12) (.leaf 3 7)))))
                                .empty)))
                          .empty)
                        .empty))
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 3 11)) (.branch (.leaf 4 8) (.leaf 3 12))) (.branch (.branch (.leaf 4 11) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 2 7)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 2 7) (.leaf 3 7))) (.branch (.branch (.leaf 3 11) (.leaf 3 7)) (.branch (.leaf 2 6) (.leaf 4 11))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 13) (.leaf 4 12)) (.branch (.leaf 4 9) (.leaf 4 9))) (.branch (.branch (.leaf 4 12) (.leaf 4 8)) (.branch (.leaf 4 8) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 9))) (.branch (.branch (.leaf 3 7) (.leaf 5 12)) (.branch (.leaf 4 8) (.leaf 5 9)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 3 11)) (.branch (.leaf 5 13) (.leaf 3 8))) (.branch (.branch (.leaf 5 10) (.leaf 4 13)) (.branch (.leaf 5 12) (.leaf 4 14)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 14)) (.branch (.leaf 5 10) (.leaf 3 7))) (.branch (.branch (.leaf 4 8) (.leaf 3 10)) (.branch (.leaf 5 11) (.leaf 4 15))))))
                              .empty)
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 3 8)) (.branch (.leaf 3 11) (.leaf 4 9))) (.branch (.branch (.leaf 3 8) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 8)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 5) (.leaf 4 8))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 7) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 11) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 3 7) (.leaf 5 10))) (.branch (.branch (.leaf 2 6) (.leaf 4 11)) (.branch (.leaf 4 8) (.leaf 4 8)))))))
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 2 5)) (.branch (.leaf 4 9) (.leaf 2 8))) (.branch (.branch (.leaf 4 7) (.leaf 3 12)) (.branch (.leaf 4 9) (.leaf 3 13)))) (.branch (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 11) (.leaf 3 6))) (.branch (.branch (.leaf 2 9) (.leaf 3 7)) (.branch (.leaf 3 12) (.leaf 4 9)))))
                                .empty)))
                          .empty))
                      .empty))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 7))) (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 5 9) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 3 7) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 8)) (.branch (.leaf 3 7) (.leaf 3 7)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 10)) (.branch (.leaf 5 12) (.leaf 4 12))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 3 8) (.leaf 2 8)) (.branch (.leaf 4 9) (.leaf 4 10))))))
                              .empty))
                          .empty)
                        .empty))
                    (.branch
                      (.branch
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 5 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 8)) (.branch (.leaf 4 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 11)) (.branch (.leaf 5 9) (.leaf 4 9))) (.branch (.branch (.leaf 2 7) (.leaf 3 7)) (.branch (.leaf 4 9) (.leaf 4 8)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 3 7)) (.branch (.leaf 5 8) (.leaf 5 10)))) (.branch (.branch (.branch (.leaf 3 6) (.leaf 5 9)) (.branch (.leaf 3 6) (.leaf 5 10))) (.branch (.branch (.leaf 1 4) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          .empty
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 11)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 5 9) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 9)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 9)) (.branch (.leaf 4 10) (.leaf 2 7)))))
                                .empty))
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 11)) (.branch (.leaf 4 13) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 5 10)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 10)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 3 5) (.leaf 4 8)))))
                                .empty)
                              .empty)))))
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 11)) (.branch (.leaf 4 9) (.leaf 4 12))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 9) (.leaf 4 11))) (.branch (.branch (.leaf 3 6) (.leaf 4 9)) (.branch (.leaf 2 7) (.leaf 4 10)))))))
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 5 8)) (.branch (.leaf 4 9) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 8)) (.branch (.leaf 5 8) (.leaf 4 10))) (.branch (.branch (.leaf 2 6) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 3 6))))))
                              .empty))
                          .empty))
                      .empty)))
                .empty)))
          (.branch
            (.branch
              (.branch
                .empty
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 11)) (.branch (.leaf 5 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 7) (.leaf 3 9)) (.branch (.leaf 5 8) (.leaf 5 8)))) (.branch (.branch (.branch (.leaf 3 4) (.leaf 5 10)) (.branch (.leaf 3 6) (.leaf 5 8))) (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 3 6)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 11) (.leaf 4 11))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 13) (.leaf 4 9)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 9))) (.branch (.branch (.leaf 3 7) (.leaf 2 9)) (.branch (.leaf 4 10) (.leaf 4 10)))))
                                .empty))
                            .empty)))
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 12) (.leaf 4 8))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 5 10) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 5 9)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 4 11) (.leaf 2 6))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 4 10) (.leaf 5 11)) (.branch (.leaf 4 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 7) (.leaf 4 11))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 7)))))
                                .empty)
                              .empty))))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 4 10) (.leaf 5 10))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 4 8) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 12)) (.branch (.leaf 5 8) (.leaf 4 10))) (.branch (.branch (.leaf 2 8) (.leaf 3 6)) (.branch (.leaf 4 9) (.leaf 4 9))))))
                              .empty))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 10)) (.branch (.leaf 5 9) (.leaf 3 5))) (.branch (.branch (.leaf 3 8) (.leaf 3 8)) (.branch (.leaf 5 7) (.leaf 5 9)))) (.branch (.branch (.branch (.leaf 3 5) (.leaf 5 9)) (.branch (.leaf 3 5) (.leaf 5 9))) (.branch (.branch (.leaf 1 3) (.leaf 3 10)) (.branch (.leaf 3 7) (.leaf 3 7)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty)
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 10)) (.branch (.leaf 4 8) (.leaf 4 11))) (.branch (.branch (.leaf 4 11) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 5 12)))) (.branch (.branch (.branch (.leaf 4 8) (.leaf 4 12)) (.branch (.leaf 4 8) (.leaf 4 12))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 2 6) (.leaf 4 11)))))))
                            .empty)
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 11)) (.branch (.leaf 4 11) (.leaf 4 7))) (.branch (.branch (.leaf 4 10) (.leaf 5 9)) (.branch (.leaf 4 10) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 7)) (.branch (.leaf 5 8) (.leaf 4 9))) (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 4 7) (.leaf 3 6)))))
                                .empty))
                            .empty))
                        .empty)))))
              (.branch
                (.branch
                  (.branch
                    (.branch
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 7) (.leaf 4 10)) (.branch (.leaf 3 12) (.leaf 3 9))) (.branch (.branch (.leaf 3 4) (.leaf 3 9)) (.branch (.leaf 3 12) (.leaf 4 10)))) (.branch (.branch (.branch (.leaf 1 2) (.leaf 3 9)) (.branch (.leaf 3 6) (.leaf 3 6))) (.branch (.branch (.leaf 2 6) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 9)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 14)) (.branch (.leaf 5 11) (.leaf 4 13))) (.branch (.branch (.leaf 5 11) (.leaf 3 10)) (.branch (.leaf 5 12) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 4 14))) (.branch (.branch (.leaf 4 10) (.leaf 4 15)) (.branch (.leaf 5 11) (.leaf 3 8))))))
                              .empty)
                            .empty)))
                      .empty)
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 12)) (.branch (.leaf 5 13) (.leaf 3 9))) (.branch (.branch (.leaf 5 10) (.leaf 4 12)) (.branch (.leaf 5 13) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 5 11) (.leaf 3 6))) (.branch (.branch (.leaf 4 9) (.leaf 3 9)) (.branch (.leaf 5 10) (.leaf 4 15)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 6) (.leaf 3 8)) (.branch (.leaf 3 12) (.leaf 4 10))) (.branch (.branch (.leaf 3 7) (.leaf 4 8)) (.branch (.leaf 3 10) (.leaf 3 9)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 6) (.leaf 4 7))) (.branch (.branch (.leaf 1 4) (.leaf 3 9)) (.branch (.leaf 3 8) (.leaf 3 8)))))
                                .empty)
                              .empty)))
                        .empty)
                      .empty))
                  (.branch
                    (.branch
                      .empty
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 8) (.leaf 3 12)) (.branch (.leaf 4 8) (.leaf 3 13))) (.branch (.branch (.leaf 4 10) (.leaf 2 7)) (.branch (.leaf 4 10) (.leaf 2 6)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 8)) (.branch (.leaf 2 8) (.leaf 3 6))) (.branch (.branch (.leaf 3 12) (.leaf 3 7)) (.branch (.leaf 2 7) (.leaf 4 10)))))
                                .empty)))
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 4 12) (.leaf 4 13)) (.branch (.leaf 4 10) (.leaf 4 10))) (.branch (.branch (.leaf 4 12) (.leaf 4 7)) (.branch (.leaf 4 7) (.leaf 4 13)))) (.branch (.branch (.branch (.leaf 4 7) (.leaf 4 7)) (.branch (.leaf 2 5) (.leaf 4 10))) (.branch (.branch (.leaf 3 8) (.leaf 5 11)) (.branch (.leaf 4 7) (.leaf 5 10)))))
                                .empty)
                              .empty)))))
                    (.branch
                      .empty
                      (.branch
                        (.branch
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 9) (.leaf 4 13)) (.branch (.leaf 4 11) (.leaf 4 9))) (.branch (.branch (.leaf 4 10) (.leaf 4 10)) (.branch (.leaf 4 12) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 4 9) (.leaf 5 8)) (.branch (.leaf 3 6) (.leaf 5 11))) (.branch (.branch (.leaf 2 7) (.leaf 4 10)) (.branch (.leaf 4 9) (.leaf 4 9)))))))
                            .empty)
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 4 10) (.leaf 2 6)) (.branch (.leaf 4 10) (.leaf 2 9))) (.branch (.branch (.leaf 4 7) (.leaf 3 11)) (.branch (.leaf 4 10) (.leaf 3 12)))) (.branch (.branch (.branch (.leaf 2 5) (.leaf 4 10)) (.branch (.leaf 3 10) (.leaf 3 6))) (.branch (.branch (.leaf 2 8) (.leaf 3 8)) (.branch (.leaf 3 12) (.leaf 4 9))))))
                              .empty)
                            .empty))
                        .empty))))
                .empty))
            (.branch
              (.branch
                (.branch
                  (.branch
                    .empty
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 14) (.leaf 5 13))) (.branch (.branch (.leaf 4 13) (.leaf 4 13)) (.branch (.leaf 6 15) (.leaf 4 12)))) (.branch (.branch (.branch (.leaf 5 11) (.leaf 4 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 5 11) (.leaf 5 12)) (.branch (.leaf 4 13) (.leaf 4 11)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 8)) (.branch (.leaf 4 14) (.leaf 4 10))) (.branch (.branch (.leaf 5 10) (.leaf 5 10)) (.branch (.leaf 5 16) (.leaf 5 14)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 5 10)))))
                                .empty))
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 11))) (.branch (.branch (.leaf 5 13) (.leaf 5 15)) (.branch (.leaf 5 15) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 11) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 4 10))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 13) (.leaf 4 11))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 9) (.leaf 4 9)) (.branch (.leaf 5 11) (.leaf 4 8))) (.branch (.branch (.leaf 5 13) (.leaf 5 11)) (.branch (.leaf 5 11) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 4 11) (.leaf 4 13))))))
                              .empty)
                            .empty)))))
                  (.branch
                    (.branch
                      (.branch
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 11) (.leaf 3 9)) (.branch (.leaf 4 14) (.leaf 4 9))) (.branch (.branch (.leaf 5 11) (.leaf 5 11)) (.branch (.leaf 5 17) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 10) (.leaf 4 14)) (.branch (.leaf 4 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 9) (.leaf 4 10)) (.branch (.leaf 5 11) (.leaf 5 11))))))
                              .empty))
                          (.branch
                            (.branch
                              (.branch
                                .empty
                                (.branch (.branch (.branch (.branch (.leaf 5 13) (.leaf 5 12)) (.branch (.leaf 4 14) (.leaf 5 12))) (.branch (.branch (.leaf 4 12) (.leaf 4 12)) (.branch (.leaf 6 14) (.leaf 4 11)))) (.branch (.branch (.branch (.leaf 5 12) (.leaf 4 12)) (.branch (.leaf 4 13) (.leaf 5 13))) (.branch (.branch (.leaf 5 12) (.leaf 5 13)) (.branch (.leaf 4 13) (.leaf 4 12))))))
                              .empty)
                            .empty))
                        .empty)
                      (.branch
                        .empty
                        (.branch
                          (.branch
                            .empty
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 5 10) (.leaf 4 9)) (.branch (.leaf 5 10) (.leaf 4 8))) (.branch (.branch (.leaf 5 13) (.leaf 5 10)) (.branch (.leaf 5 12) (.leaf 5 11)))) (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 11)) (.branch (.leaf 4 10) (.leaf 3 10))) (.branch (.branch (.leaf 3 8) (.leaf 3 7)) (.branch (.leaf 4 12) (.leaf 4 12)))))
                                .empty)))
                          (.branch
                            (.branch
                              .empty
                              (.branch
                                (.branch (.branch (.branch (.branch (.leaf 3 11) (.leaf 4 14)) (.branch (.leaf 4 12) (.leaf 5 10))) (.branch (.branch (.leaf 5 13) (.leaf 5 16)) (.branch (.leaf 5 14) (.leaf 5 13)))) (.branch (.branch (.branch (.leaf 4 12) (.leaf 5 13)) (.branch (.leaf 5 13) (.leaf 4 11))) (.branch (.branch (.leaf 4 14) (.leaf 4 13)) (.branch (.leaf 4 12) (.leaf 4 12)))))
                                .empty))
                            .empty))))
                    .empty))
                .empty)
              .empty)))))))


def nonZeroUnsignedToks : List P2Tok :=
  [⟨true, false, false, false, false⟩, ⟨false, true, false, false, false⟩, ⟨true, true, false, false, false⟩,
   ⟨false, false, true, false, false⟩, ⟨true, false, true, false, false⟩, ⟨false, true, true, false, false⟩,
   ⟨true, true, true, false, false⟩, ⟨false, false, false, true, false⟩, ⟨true, false, false, true, false⟩,
   ⟨false, true, false, true, false⟩, ⟨true, true, false, true, false⟩, ⟨false, false, true, true, false⟩,
   ⟨true, false, true, true, false⟩, ⟨false, true, true, true, false⟩, ⟨true, true, true, true, false⟩]

def allValidSympInTrie (root : Trie20) : Bool :=
  nonZeroUnsignedToks.all (fun u0 =>
    nonZeroUnsignedToks.all (fun u1 =>
      if tokSkew u0 u1 then true else
      nonZeroUnsignedToks.all (fun u2 =>
        if !(tokSkew u0 u2) || tokSkew u1 u2 then true else
        nonZeroUnsignedToks.all (fun u3 =>
          if tokSkew u0 u3 || !(tokSkew u1 u3) || tokSkew u2 u3 then true else
          [false, true].all (fun s0 =>
            [false, true].all (fun s1 =>
              [false, true].all (fun s2 =>
                [false, true].all (fun s3 =>
                  (lookupTok4 root ⟨{u0 with sgn := s0}, {u1 with sgn := s1},
                                    {u2 with sgn := s2}, {u3 with sgn := s3}⟩).isSome))))))))

theorem mem_nonZeroUnsignedToks (t : P2Tok) (h : tokNonZero t = true) :
    {t with sgn := false} ∈ nonZeroUnsignedToks := by
  rcases t with ⟨x0, x1, z0, z1, s⟩
  revert x0 x1 z0 z1 s h; decide

set_option maxHeartbeats 6400000 in
theorem carbon_helix_exact_qec_histograms :
    allValidSympInTrie chTrie20 = true ∧
    trieCountAll chTrie20 = 11520 ∧
    -- Signed Cl_2 / U(1) QEC-cycle cost histogram (sum = 11,520, max = 6):
    trieCountTier 0 chTrie20 = 12 ∧
    trieCountTier 1 chTrie20 = 96 ∧
    trieCountTier 2 chTrie20 = 504 ∧
    trieCountTier 3 chTrie20 = 2160 ∧
    trieCountTier 4 chTrie20 = 5724 ∧
    trieCountTier 5 chTrie20 = 2988 ∧
    trieCountTier 6 chTrie20 = 36 ∧
    -- Unsigned Sp_4(F_2) QEC-cycle cost histogram (sum = 720, max = 4, matching Appendix B):
    trieCountUnsignedTier 0 chTrie20 0 = 12 ∧
    trieCountUnsignedTier 1 chTrie20 0 = 96 ∧
    trieCountUnsignedTier 2 chTrie20 0 = 252 ∧
    trieCountUnsignedTier 3 chTrie20 0 = 324 ∧
    trieCountUnsignedTier 4 chTrie20 0 = 36 := by
  decide

set_option maxHeartbeats 16000000 in
theorem chTrie20_dijkstra_verified :
    verifyTrie20 chTrie20 chTrie20 [] = true := by
  decide

theorem lookupTok4_complete (t : Tok4) (hv : ValidTok4 t = true) :
    ∃ tier depth : Nat, lookupTok4 chTrie20 t = some (tier, depth) := by
  have hall := carbon_helix_exact_qec_histograms.1
  rcases t with ⟨t0, t1, t2, t3⟩
  have hvt := hv
  simp only [ValidTok4, Bool.and_eq_true, Bool.not_eq_true'] at hvt
  rcases hvt with ⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, s02⟩, s13⟩, s01⟩, s03⟩, s12⟩, s23⟩
  unfold allValidSympInTrie at hall
  rw [List.all_eq_true] at hall
  have m0 := hall _ (mem_nonZeroUnsignedToks t0 h0)
  rw [List.all_eq_true] at m0
  have m1 := m0 _ (mem_nonZeroUnsignedToks t1 h1)
  have hsk01 : tokSkew {t0 with sgn := false} {t1 with sgn := false} = false := s01
  rw [hsk01] at m1; dsimp only [Bool.false_eq_true, ↓reduceIte] at m1
  rw [List.all_eq_true] at m1
  have m2 := m1 _ (mem_nonZeroUnsignedToks t2 h2)
  have hsk02 : tokSkew {t0 with sgn := false} {t2 with sgn := false} = true := s02
  have hsk12 : tokSkew {t1 with sgn := false} {t2 with sgn := false} = false := s12
  rw [hsk02, hsk12] at m2; dsimp only [Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte] at m2
  rw [List.all_eq_true] at m2
  have m3 := m2 _ (mem_nonZeroUnsignedToks t3 h3)
  have hsk03 : tokSkew {t0 with sgn := false} {t3 with sgn := false} = false := s03
  have hsk13 : tokSkew {t1 with sgn := false} {t3 with sgn := false} = true := s13
  have hsk23 : tokSkew {t2 with sgn := false} {t3 with sgn := false} = false := s23
  rw [hsk03, hsk13, hsk23] at m3
  dsimp only [Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte] at m3
  have hb (b : Bool) : b ∈ [false, true] := by cases b <;> simp
  rw [List.all_eq_true] at m3; have ms0 := m3 t0.sgn (hb t0.sgn)
  rw [List.all_eq_true] at ms0; have ms1 := ms0 t1.sgn (hb t1.sgn)
  rw [List.all_eq_true] at ms1; have ms2 := ms1 t2.sgn (hb t2.sgn)
  rw [List.all_eq_true] at ms2; have ms3 := ms2 t3.sgn (hb t3.sgn)
  have het (p : P2Tok) : { {p with sgn := false} with sgn := p.sgn } = p := by cases p; rfl
  rw [het t0, het t1, het t2, het t3] at ms3
  cases hlk : lookupTok4 chTrie20 ⟨t0, t1, t2, t3⟩ with
  | none => rw [hlk] at ms3; simp at ms3
  | some pair => exact ⟨pair.1, pair.2, rfl⟩

theorem lookupTok4_check (t : Tok4) (tier depth : Nat)
    (hlk : lookupTok4 chTrie20 t = some (tier, depth)) :
    checkOneTok4 chTrie20 t tier depth = true := by
  have hs := verifyTrie20_sound chTrie20 chTrie20 [] (tok4Bits t) tier depth chTrie20_dijkstra_verified hlk
  simpa [List.nil_append, bits20ToTok4_tok4Bits] using hs

/-- **Global Bellman Lower-Bound Theorem**: No sequence `w : List CHGen` of Carbon-Helix native
    Clifford gadgets can synthesize `evalCH w` using fewer QEC cycles than its exact `chTrie20` tier! -/
theorem carbon_helix_optimal_qec_lower_bound (w : List CHGen) :
    ∃ tier depth : Nat,
      lookupTok4 chTrie20 (cl2ToTok4 (evalCH w)) = some (tier, depth) ∧
      tier ≤ qecCostWord w := by
  -- Prove by list-reverse induction via foldl_append!
  have aux : ∀ (l : List CHGen),
      ∃ tier depth : Nat,
        lookupTok4 chTrie20 (cl2ToTok4 (evalCH l)) = some (tier, depth) ∧
        tier ≤ qecCostWord l := by
    intro l
    induction l using List.reverseRecOn with
    | nil =>
      have hid : lookupTok4 chTrie20 idTok4 = some (0, 0) := by decide
      exact ⟨0, 0, hid, Nat.zero_le _⟩
    | append_singleton pre g ih =>
      rcases ih with ⟨pt, pd, hlk_p, hle_p⟩
      have hchk := lookupTok4_check _ pt pd hlk_p
      simp only [checkOneTok4, Bool.and_eq_true] at hchk
      have hall := hchk.2
      rw [List.all_eq_true] at hall
      have hmem : g ∈ allCHGens := by
        cases g with
        | cz => simp [allCHGens]
        | ss => simp [allCHGens]
        | aut a => cases a <;> simp [allCHGens]
      have hg := hall g hmem
      have hstep : cl2ToTok4 (evalCH (pre ++ [g])) = stepTok4 g (cl2ToTok4 (evalCH pre)) := by
        rw [evalCH_snoc, cl2ToTok4_comp_gen _ g (evalCH_valid pre)]
      rw [hstep, qecCostWord_snoc]
      cases hlk_n : lookupTok4 chTrie20 (stepTok4 g (cl2ToTok4 (evalCH pre))) with
      | none => rw [hlk_n] at hg; simp at hg
      | some np =>
        rw [hlk_n] at hg
        simp only [decide_eq_true_eq] at hg
        exact ⟨np.1, np.2, rfl, by omega⟩
  exact aux w

/-- **Constructive Reachability & Full `11,520` Signed Clifford Completeness Theorem**:
    Every element `c` of the `11,520`-element signed two-qubit Pauli-Clifford quotient `Cl_2 / U(1)`
    is synthesized cleanly (`evalCH w = c`, zero residual logical Pauli) by an explicit Carbon-Helix
    gadget word `w` achieving its exact optimal QEC-cycle tier `qecCostWord w = tier` and word length
    `w.length = depth ≤ 18`. -/
theorem carbon_helix_generates_all_11520_with_exact_qec_cost (c : Cl2) (hv : ValidCl2 c = true) :
    ∃ (w : List CHGen) (tier depth : Nat),
      lookupTok4 chTrie20 (cl2ToTok4 c) = some (tier, depth) ∧
      evalCH w = c ∧
      qecCostWord w = tier ∧
      w.length = depth ∧
      depth ≤ 18 ∧
      (∀ w' : List CHGen, evalCH w' = c → tier ≤ qecCostWord w') := by
  have hvt := validTok4_cl2ToTok4 c hv
  rcases lookupTok4_complete (cl2ToTok4 c) hvt with ⟨tier, depth, hlk⟩
  -- Strong induction on `d` over all `t : Tok4` with `lookupTok4 chTrie20 t = some (tr, d)`!
  have hreach : ∀ (d : Nat) (t : Tok4) (tr : Nat),
      lookupTok4 chTrie20 t = some (tr, d) →
      ∃ w : List CHGen, cl2ToTok4 (evalCH w) = t ∧ qecCostWord w = tr ∧ w.length = d ∧ d ≤ 18 := by
    intro d
    induction d with
    | zero =>
      intro t tr hlk0
      have hchk := lookupTok4_check t tr 0 hlk0
      simp only [checkOneTok4, Bool.and_eq_true, decide_eq_true_eq] at hchk
      rcases hchk with ⟨⟨⟨_, _⟩, hbase⟩, _⟩
      by_cases hid : t = idTok4
      · subst hid
        simp only [beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, beq_iff_eq] at hbase
        rcases hbase with ⟨rfl, _⟩
        exact ⟨[], rfl, rfl, rfl, by omega⟩
      · have hne : (t == idTok4) = false := beq_false_of_ne hid
        rw [hne] at hbase
        simp at hbase
    | succ d' ih =>
      intro t tr hlkS
      have hchk := lookupTok4_check t tr (d' + 1) hlkS
      simp only [checkOneTok4, Bool.and_eq_true, decide_eq_true_eq] at hchk
      rcases hchk with ⟨⟨⟨hv_t, hd18⟩, hbase⟩, _⟩
      by_cases hid : t = idTok4
      · subst hid
        simp only [beq_self_eq_true, ↓reduceIte, Bool.and_eq_true, beq_iff_eq] at hbase
        omega
      · have hne : (t == idTok4) = false := beq_false_of_ne hid
        rw [hne] at hbase
        simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, List.any_eq_true] at hbase
        rcases hbase.2 with ⟨g, _, hg⟩
        cases hlk_p : lookupTok4 chTrie20 (stepTok4Inv g t) with
        | none => rw [hlk_p] at hg; simp at hg
        | some pp =>
          rw [hlk_p] at hg
          simp only [Bool.and_eq_true, beq_iff_eq] at hg
          have hpd : pp.2 = d' := by omega
          rw [hpd] at hlk_p
          rcases ih (stepTok4Inv g t) pp.1 hlk_p with ⟨w_prev, hev_p, hcost_p, hlen_p, _⟩
          refine ⟨w_prev ++ [g], ?_, ?_, ?_, hd18⟩
          · rw [evalCH_snoc, cl2ToTok4_comp_gen _ g (evalCH_valid w_prev), hev_p]
            exact (stepTok4_inv_cancel g t hv_t).1
          · rw [qecCostWord_snoc, hcost_p, hg.1]
          · simp [hlen_p]
  rcases hreach depth (cl2ToTok4 c) tier hlk with ⟨w, hev_tok, hcost, hlen, hd18⟩
  have hev_c : evalCH w = c := by
    rw [← tok4ToCl2_cl2ToTok4 (evalCH w) (evalCH_valid w), ← tok4ToCl2_cl2ToTok4 c hv, hev_tok]
  refine ⟨w, tier, depth, hlk, hev_c, hcost, hlen, hd18, ?_⟩
  intro w' hw'
  rcases carbon_helix_optimal_qec_lower_bound w' with ⟨t', d', hlk', hle'⟩
  rw [hw', hlk] at hlk'
  injection hlk' with hp
  have ht_eq : tier = t' := congrArg Prod.fst hp
  omega

def optQecCostCH (c : {x : Cl2 // ValidCl2 x = true}) : Nat :=
  match lookupTok4 chTrie20 (cl2ToTok4 c.1) with
  | some (tier, _) => tier
  | none => 0

/-- **Obelisk Fibre Non-Constancy of Carbon-Helix QEC-Cycle Cost**:
    Unlike `[[20, 2, 6]]` `C_4`-Helix (where optimal QEC-cycle cost was constant across every
    16-element symplectic fibre), on `[[60, 2, 12]]` Carbon-Helix even the optimal pure-gadget
    QEC-cycle cost function `optQecCostCH` fails to factor through the unsigned symplectic
    projection `sympRead` (`optQecCostCH chCZ_ZZ = 1 ≠ 3 = optQecCostCH idealCZ` on the same
    symplectic fibre), proved directly via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_carbon_helix_qec_cost_not_recoverable_from_symplectic :
    ¬ ∃ costDecode : {y // ∃ c : {x : Cl2 // ValidCl2 x = true}, sympRead c.1 = y} → Nat,
        ∀ c : {x : Cl2 // ValidCl2 x = true}, costDecode ⟨sympRead c.1, c, rfl⟩ = optQecCostCH c := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have hc := carbon_helix_cz_symplectic_collision
  let c1 : {x : Cl2 // ValidCl2 x = true} := ⟨idealCZ, hc.1⟩
  let c2 : {x : Cl2 // ValidCl2 x = true} := ⟨chCZ_ZZ, hc.2.1⟩
  have heq := hconst c1 c2 hc.2.2.1
  have h1 : optQecCostCH c1 = 3 := by decide
  have h2 : optQecCostCH c2 = 1 := by decide
  rw [h1, h2] at heq
  omega

end CarbonHelixStudy

#print axioms CarbonHelixStudy.compiled_action_chain60
#print axioms CarbonHelixStudy.carbon_helix_exact_distance_12
#print axioms CarbonHelixStudy.appendixB_printed_87_typo_breaks_stabilizer
#print axioms CarbonHelixStudy.all_carbon_helix_gadgets_preserve_stab60
#print axioms CarbonHelixStudy.carbon_helix_physical_gadget_logical_actions
#print axioms CarbonHelixStudy.bridge_60q_to_2q
#print axioms CarbonHelixStudy.carbon_helix_no_unsigned_symplectic_decoder
#print axioms CarbonHelixStudy.obelisk_attaining_4bit_pauli_frame_decoder
#print axioms CarbonHelixStudy.obelisk_four_bits_strictly_necessary
#print axioms CarbonHelixStudy.carbon_helix_automorphism_group_exact_order_12
#print axioms CarbonHelixStudy.carbon_helix_aut_plus_cz_split_order_36
#print axioms CarbonHelixStudy.carbon_helix_exact_qec_histograms
#print axioms CarbonHelixStudy.carbon_helix_optimal_qec_lower_bound
#print axioms CarbonHelixStudy.carbon_helix_generates_all_11520_with_exact_qec_cost
#print axioms CarbonHelixStudy.obelisk_carbon_helix_qec_cost_not_recoverable_from_symplectic
