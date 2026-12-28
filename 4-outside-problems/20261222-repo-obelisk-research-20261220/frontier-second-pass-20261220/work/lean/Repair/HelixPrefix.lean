import Obelisk

set_option autoImplicit false
set_option maxRecDepth 16384

/-!
# Exact Signed-Pauli & QEC-Cycle Analysis of the `[[60, 2, 12]]` Carbon-Helix Code

Standalone Lean 4.36.0 formalization connected to `Obelisk.BinarySign` (`Word`, `Word.mul`,
`compiled_action`, `grouping`), `Obelisk.recovery_iff_constant_on_fibres`, and
`ObeliskSearch` (`memory_iff`, `independent_lower_bound`).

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

theorem forall_fin29_of_flat (P : Fin 29 → Prop) [DecidablePred P]
    (h : flatFin29.all (fun k => decide (P k)) = true) : ∀ k : Fin 29, P k := by
  intro k; rw [List.all_eq_true] at h; exact of_decide_eq_true (h k (flatFin29_mem k))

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

def modStab60Fast (u v : Word 60) : Bool :=
  inCodeX (BinarySign.xor u.x v.x) &&
  inCodeZ (BinarySign.xor u.z v.z) &&
  ((u.p + (-v.p - phase (dotList flatFin60 v.z v.x)) + phase (dotList flatFin60 u.z v.x)) == 0)

theorem modStab60_iff_fast (u v : Word 60) : modStab60 u v ↔ modStab60Fast u v = true := by
  unfold modStab60 Stab60 Word.mul wordInv modStab60Fast
  simp only [Bool.and_eq_true, beq_iff_eq, ← dot60_eq_flat, and_assoc]

instance (u v : Word 60) : Decidable (modStab60 u v) :=
  decidable_of_iff (modStab60Fast u v = true) (modStab60_iff_fast u v).symm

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

theorem xor4_solve_last (a b c d : Bool) (h : (a ^^ (b ^^ (c ^^ d))) = false) :
    d = (a ^^ b ^^ c) := by revert a b c d h; decide

theorem xor4_solve_3rd (a b c d : Bool) (h : (a ^^ (b ^^ (c ^^ d))) = false) :
    c = (a ^^ b ^^ d) := by revert a b c d h; decide

theorem xor6_solve_mid (a b c d e f : Bool) (h : (a ^^ (b ^^ (c ^^ (d ^^ (e ^^ f))))) = false) :
    d = (a ^^ b ^^ c ^^ e ^^ f) := by revert a b c d e f h; decide

theorem xor_cancel_mid3 (a b c d : Bool) : (c ^^ ((a ^^ b ^^ c) ^^ d)) = (a ^^ (b ^^ d)) := by
  revert a b c d; decide

theorem xor_cancel_mid3' (a b c d : Bool) : (b ^^ ((a ^^ b ^^ c) ^^ d)) = (a ^^ (c ^^ d)) := by
  revert a b c d; decide

theorem xor_cancel_head_assoc (a b c d : Bool) : (a ^^ ((a ^^ b ^^ c) ^^ d)) = (b ^^ (c ^^ d)) := by
  revert a b c d; decide

theorem xor_cancel_head3 (a b c : Bool) : (a ^^ (a ^^ b ^^ c)) = (b ^^ c) := by
  revert a b c; decide

theorem xor_cancel_tail3 (a b c : Bool) : (c ^^ (a ^^ b ^^ c)) = (a ^^ b) := by
  revert a b c; decide

theorem xor_cancel_mid_tail3 (a b c : Bool) : (b ^^ (a ^^ b ^^ c)) = (a ^^ c) := by
  revert a b c; decide

theorem dot12_z0 (m : Mask 12) (h : dot (c12ZCheck 0) m = false) :
    m 3 = (m 0 ^^ m 1 ^^ m 2) := by
  unfold c12ZCheck at h
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 1 ^^ (m 2 ^^ (m 3 ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ false)))))))))))) = false at h
  simp only [Bool.xor_false] at h
  exact xor4_solve_last (m 0) (m 1) (m 2) (m 3) h

theorem dot12_z1 (m : Mask 12) (h : dot (c12ZCheck 1) m = false) :
    m 7 = (m 4 ^^ m 5 ^^ m 6) := by
  unfold c12ZCheck at h
  rw [dot12_eq_flat] at h
  change (false ^^ (false ^^ (false ^^ (false ^^ (m 4 ^^ (m 5 ^^ (m 6 ^^ (m 7 ^^ (false ^^ (false ^^ (false ^^ (false ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 4) (m 5) (m 6) (m 7) h

theorem dot12_z2 (m : Mask 12) (h : dot (c12ZCheck 2) m = false) :
    m 11 = (m 8 ^^ m 9 ^^ m 10) := by
  unfold c12ZCheck at h
  rw [dot12_eq_flat] at h
  change (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (m 8 ^^ (m 9 ^^ (m 10 ^^ (m 11 ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 8) (m 9) (m 10) (m 11) h

theorem dot12_z3 (m : Mask 12) (h : dot (c12ZCheck 3) m = false)
    (hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 5 = (m 0 ^^ m 2 ^^ m 4 ^^ m 9 ^^ m 10) := by
  unfold c12ZCheck at h; rw [dot12_eq_flat] at h
  change (m 0 ^^ (false ^^ (m 2 ^^ (false ^^ (false ^^ (false ^^ (m 6 ^^ (m 7 ^^ (m 8 ^^ (false ^^ (false ^^ (m 11 ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  rw [hb7, hb11, xor_cancel_mid3 (m 4) (m 5) (m 6), xor_cancel_head3 (m 8) (m 9) (m 10)] at h
  exact xor6_solve_mid (m 0) (m 2) (m 4) (m 5) (m 9) (m 10) h

theorem dot12_z4 (m : Mask 12) (h : dot (c12ZCheck 4) m = false)
    (hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 6 = (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 9) := by
  unfold c12ZCheck at h; rw [dot12_eq_flat] at h
  change (m 0 ^^ (false ^^ (false ^^ (m 3 ^^ (m 4 ^^ (false ^^ (m 6 ^^ (false ^^ (false ^^ (false ^^ (m 10 ^^ (m 11 ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  rw [hb3, hb11, xor_cancel_head_assoc (m 0) (m 1) (m 2), xor_cancel_tail3 (m 8) (m 9) (m 10)] at h
  exact xor6_solve_mid (m 1) (m 2) (m 4) (m 6) (m 8) (m 9) h

theorem dot12_x3 (m : Mask 12) (h : dot (c12XCheck 3) m = false)
    (hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 6 = (m 0 ^^ m 1 ^^ m 4 ^^ m 9 ^^ m 10) := by
  unfold c12XCheck at h; rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 1 ^^ (false ^^ (false ^^ (false ^^ (m 5 ^^ (false ^^ (m 7 ^^ (m 8 ^^ (false ^^ (false ^^ (m 11 ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  rw [hb7, hb11, xor_cancel_mid3' (m 4) (m 5) (m 6), xor_cancel_head3 (m 8) (m 9) (m 10)] at h
  exact xor6_solve_mid (m 0) (m 1) (m 4) (m 6) (m 9) (m 10) h

theorem dot12_x4 (m : Mask 12) (h : dot (c12XCheck 4) m = false)
    (hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2)) (hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10)) :
    m 5 = (m 1 ^^ m 2 ^^ m 4 ^^ m 8 ^^ m 10) := by
  unfold c12XCheck at h; rw [dot12_eq_flat] at h
  change (m 0 ^^ (false ^^ (false ^^ (m 3 ^^ (m 4 ^^ (m 5 ^^ (false ^^ (false ^^ (false ^^ (m 9 ^^ (false ^^ (m 11 ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  rw [hb3, hb11, xor_cancel_head_assoc (m 0) (m 1) (m 2), xor_cancel_mid_tail3 (m 8) (m 9) (m 10)] at h
  exact xor6_solve_mid (m 1) (m 2) (m 4) (m 5) (m 8) (m 10) h

theorem dot12_x0 (m : Mask 12) (h : dot (c12XCheck 0) m = false) :
    m 3 = (m 0 ^^ m 1 ^^ m 2) := by
  unfold c12XCheck at h
  rw [dot12_eq_flat] at h
  change (m 0 ^^ (m 1 ^^ (m 2 ^^ (m 3 ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ false)))))))))))) = false at h
  simp only [Bool.xor_false] at h
  exact xor4_solve_last (m 0) (m 1) (m 2) (m 3) h

theorem dot12_x1 (m : Mask 12) (h : dot (c12XCheck 1) m = false) :
    m 7 = (m 4 ^^ m 5 ^^ m 6) := by
  unfold c12XCheck at h
  rw [dot12_eq_flat] at h
  change (false ^^ (false ^^ (false ^^ (false ^^ (m 4 ^^ (m 5 ^^ (m 6 ^^ (m 7 ^^ (false ^^ (false ^^ (false ^^ (false ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 4) (m 5) (m 6) (m 7) h

theorem dot12_x2 (m : Mask 12) (h : dot (c12XCheck 2) m = false) :
    m 11 = (m 8 ^^ m 9 ^^ m 10) := by
  unfold c12XCheck at h
  rw [dot12_eq_flat] at h
  change (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (false ^^ (m 8 ^^ (m 9 ^^ (m 10 ^^ (m 11 ^^ false)))))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 8) (m 9) (m 10) (m 11) h

theorem dot10_t10z0 (m : Mask 10) (h : dot (t10ZCheck 0) m = false) :
    m 8 = (m 1 ^^ m 2 ^^ m 5) := by
  unfold t10ZCheck at h
  rw [dot10_eq_flat] at h
  change (false ^^ (m 1 ^^ (m 2 ^^ (false ^^ (false ^^ (m 5 ^^ (false ^^ (false ^^ (m 8 ^^ (false ^^ false)))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 1) (m 2) (m 5) (m 8) h

theorem dot10_t10z1 (m : Mask 10) (h : dot (t10ZCheck 1) m = false) :
    m 9 = (m 2 ^^ m 3 ^^ m 6) := by
  unfold t10ZCheck at h
  rw [dot10_eq_flat] at h
  change (false ^^ (false ^^ (m 2 ^^ (m 3 ^^ (false ^^ (false ^^ (m 6 ^^ (false ^^ (false ^^ (m 9 ^^ false)))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 2) (m 3) (m 6) (m 9) h

theorem dot10_t10z2 (m : Mask 10) (h : dot (t10ZCheck 2) m = false) :
    m 7 = (m 3 ^^ m 4 ^^ m 5) := by
  unfold t10ZCheck at h
  rw [dot10_eq_flat] at h
  change (false ^^ (false ^^ (false ^^ (m 3 ^^ (m 4 ^^ (m 5 ^^ (false ^^ (m 7 ^^ (false ^^ (false ^^ false)))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 3) (m 4) (m 5) (m 7) h

theorem dot10_t10x0 (m : Mask 10) (h : dot (t10XCheck 0) m = false) :
    m 6 = (m 0 ^^ m 3 ^^ m 7) := by
  unfold t10XCheck at h
  rw [dot10_eq_flat] at h
  change (m 0 ^^ (false ^^ (false ^^ (m 3 ^^ (false ^^ (false ^^ (m 6 ^^ (m 7 ^^ (false ^^ (false ^^ false)))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_3rd (m 0) (m 3) (m 6) (m 7) h

theorem dot10_t10x1 (m : Mask 10) (h : dot (t10XCheck 1) m = false) :
    m 8 = (m 1 ^^ m 4 ^^ m 7) := by
  unfold t10XCheck at h
  rw [dot10_eq_flat] at h
  change (false ^^ (m 1 ^^ (false ^^ (false ^^ (m 4 ^^ (false ^^ (false ^^ (m 7 ^^ (m 8 ^^ (false ^^ false)))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 1) (m 4) (m 7) (m 8) h

theorem dot10_t10x3 (m : Mask 10) (h : dot (t10XCheck 3) m = false) :
    m 9 = (m 1 ^^ m 3 ^^ m 5) := by
  unfold t10XCheck at h
  rw [dot10_eq_flat] at h
  change (false ^^ (m 1 ^^ (false ^^ (m 3 ^^ (false ^^ (m 5 ^^ (false ^^ (false ^^ (false ^^ (m 9 ^^ false)))))))))) = false at h
  simp only [Bool.false_xor, Bool.xor_false] at h
  exact xor4_solve_last (m 1) (m 3) (m 5) (m 9) h


set_option maxHeartbeats 1600000 in
theorem c12_x_centralizer_dichotomy (m : Mask 12)
    (hcomm : ∀ j : Fin 5, dot (c12ZCheck j) m = false) :
    let l0 := dot c12LogZ0 m
    let l1 := dot c12LogZ1 m
    let residual := BinarySign.xor m (BinarySign.xor (condMask l0 c12LogX0) (condMask l1 c12LogX1))
    inC12X residual = true ∧ ((l0 || l1) = true → weight12 m ≥ 4) := by
  have hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2) := dot12_z0 m (hcomm 0)
  have hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6) := dot12_z1 m (hcomm 1)
  have hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10) := dot12_z2 m (hcomm 2)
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
  have hb3 : m 3 = (m 0 ^^ m 1 ^^ m 2) := dot12_x0 m (hcomm 0)
  have hb7 : m 7 = (m 4 ^^ m 5 ^^ m 6) := dot12_x1 m (hcomm 1)
  have hb11 : m 11 = (m 8 ^^ m 9 ^^ m 10) := dot12_x2 m (hcomm 2)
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

set_option maxHeartbeats 1600000 in
theorem t10_x_centralizer_dichotomy (ox : Mask 10)
    (hcomm : ∀ j : Fin 5, dot (t10ZCheck j) ox = false) :
    inT10X ox = true ∨ activeBlocks10 ox ≥ 3 := by
  have hb8 : ox 8 = (ox 1 ^^ ox 2 ^^ ox 5) := dot10_t10z0 ox (hcomm 0)
  have hb9 : ox 9 = (ox 2 ^^ ox 3 ^^ ox 6) := dot10_t10z1 ox (hcomm 1)
  have hb7 : ox 7 = (ox 3 ^^ ox 4 ^^ ox 5) := dot10_t10z2 ox (hcomm 2)
  have hc3 := hcomm 3
  simp only [dot10_eq_flat] at hc3
  have hm : ox = mkMask10 (ox 0) (ox 1) (ox 2) (ox 3) (ox 4) (ox 5) (ox 6)
                          (ox 3 ^^ ox 4 ^^ ox 5) (ox 1 ^^ ox 2 ^^ ox 5) (ox 2 ^^ ox 3 ^^ ox 6) := by
    have h0 := mask10_eta ox
    rw [hb7, hb8, hb9] at h0
    exact h0
  rw [hm] at hc3 ⊢
  revert hc3
  generalize ox 0 = b0; generalize ox 1 = b1; generalize ox 2 = b2; generalize ox 3 = b3
  generalize ox 4 = b4; generalize ox 5 = b5; generalize ox 6 = b6
  revert b0 b1 b2 b3 b4 b5 b6
  decide

set_option maxHeartbeats 1600000 in
theorem t10_z_centralizer_dichotomy (oz : Mask 10)
    (hcomm : ∀ j : Fin 5, dot (t10XCheck j) oz = false) :
    inT10Z oz = true ∨ activeBlocks10 oz ≥ 3 := by
  have hb6 : oz 6 = (oz 0 ^^ oz 3 ^^ oz 7) := dot10_t10x0 oz (hcomm 0)
  have hb8 : oz 8 = (oz 1 ^^ oz 4 ^^ oz 7) := dot10_t10x1 oz (hcomm 1)
  have hb9 : oz 9 = (oz 1 ^^ oz 3 ^^ oz 5) := dot10_t10x3 oz (hcomm 3)
  have hc2 := hcomm 2
  simp only [dot10_eq_flat] at hc2
  have hm : oz = mkMask10 (oz 0) (oz 1) (oz 2) (oz 3) (oz 4) (oz 5)
                          (oz 0 ^^ oz 3 ^^ oz 7) (oz 7) (oz 1 ^^ oz 4 ^^ oz 7) (oz 1 ^^ oz 3 ^^ oz 5) := by
    have h0 := mask10_eta oz
    rw [hb6, hb8, hb9] at h0
    exact h0
  rw [hm] at hc2 ⊢
  revert hc2
  generalize oz 0 = b0; generalize oz 1 = b1; generalize oz 2 = b2; generalize oz 3 = b3
  generalize oz 4 = b4; generalize oz 5 = b5; generalize oz 7 = b7
  revert b0 b1 b2 b3 b4 b5 b7
  decide

def slice12 (m : Mask 60) (b : Fin 5) : Mask 12 :=
  fun q => m ⟨12 * b.val + q.val, by omega⟩

def embed12 (b : Fin 5) (m12 : Mask 12) : Mask 60 :=
  fun i => if (i.val / 12 == b.val) then m12 ⟨i.val % 12, Nat.mod_lt _ (by decide)⟩ else false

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
    · have hbeq : (i.val / 12 == b.val) = true := beq_iff_eq.mpr hdiv
      simp only [embed12, hbeq]
      let qi : Fin 12 := ⟨i.val % 12, Nat.mod_lt _ (by decide)⟩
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
      simp only [List.mem_finRange, ↓reduceIte]
      rfl
    · have hbeq : (i.val / 12 == b.val) = false := beq_false_of_ne hdiv
      simp only [embed12, hbeq]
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
  change m i =
    ((if (i.val / 12 == 0) then m ⟨12 * 0 + i.val % 12, _⟩ else false) ^^
    ((if (i.val / 12 == 1) then m ⟨12 * 1 + i.val % 12, _⟩ else false) ^^
    ((if (i.val / 12 == 2) then m ⟨12 * 2 + i.val % 12, _⟩ else false) ^^
    ((if (i.val / 12 == 3) then m ⟨12 * 3 + i.val % 12, _⟩ else false) ^^
     (if (i.val / 12 == 4) then m ⟨12 * 4 + i.val % 12, _⟩ else false)))))
  rcases hdiv with h0 | h1 | h2 | h3 | h4
  · rw [h0]; change m i = (m ⟨12 * 0 + i.val % 12, _⟩ ^^ false); simp only [Bool.xor_false]; congr 1; apply Fin.ext; dsimp; omega
  · rw [h1]; change m i = (false ^^ (m ⟨12 * 1 + i.val % 12, _⟩ ^^ false)); simp only [Bool.false_xor, Bool.xor_false]; congr 1; apply Fin.ext; dsimp; omega
  · rw [h2]; change m i = (false ^^ (false ^^ (m ⟨12 * 2 + i.val % 12, _⟩ ^^ false))); simp only [Bool.false_xor, Bool.xor_false]; congr 1; apply Fin.ext; dsimp; omega
  · rw [h3]; change m i = (false ^^ (false ^^ (false ^^ (m ⟨12 * 3 + i.val % 12, _⟩ ^^ false)))); simp only [Bool.false_xor, Bool.xor_false]; congr 1; apply Fin.ext; dsimp; omega
  · rw [h4]; change m i = (false ^^ (false ^^ (false ^^ (false ^^ m ⟨12 * 4 + i.val % 12, _⟩)))); simp only [Bool.false_xor]; congr 1; apply Fin.ext; dsimp; omega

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
  match q.val with
  | 0 => embed12 0 c12LogX0 | 1 => embed12 1 c12LogX0 | 2 => embed12 2 c12LogX0
  | 3 => embed12 3 c12LogX0 | 4 => embed12 4 c12LogX0
  | 5 => embed12 0 c12LogX1 | 6 => embed12 1 c12LogX1 | 7 => embed12 2 c12LogX1
  | 8 => embed12 3 c12LogX1 | _ => embed12 4 c12LogX1

def outerBasisZ (q : Fin 10) : Mask 60 :=
  match q.val with
  | 0 => embed12 0 c12LogZ0 | 1 => embed12 1 c12LogZ0 | 2 => embed12 2 c12LogZ0
  | 3 => embed12 3 c12LogZ0 | 4 => embed12 4 c12LogZ0
  | 5 => embed12 0 c12LogZ1 | 6 => embed12 1 c12LogZ1 | 7 => embed12 2 c12LogZ1
  | 8 => embed12 3 c12LogZ1 | _ => embed12 4 c12LogZ1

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
  mkMask10
    (dot c12LogZ0 (slice12 m 0)) (dot c12LogZ0 (slice12 m 1)) (dot c12LogZ0 (slice12 m 2))
    (dot c12LogZ0 (slice12 m 3)) (dot c12LogZ0 (slice12 m 4))
    (dot c12LogZ1 (slice12 m 0)) (dot c12LogZ1 (slice12 m 1)) (dot c12LogZ1 (slice12 m 2))
    (dot c12LogZ1 (slice12 m 3)) (dot c12LogZ1 (slice12 m 4))

def extractOuterZ (m : Mask 60) : Mask 10 :=
  mkMask10
    (dot c12LogX0 (slice12 m 0)) (dot c12LogX0 (slice12 m 1)) (dot c12LogX0 (slice12 m 2))
    (dot c12LogX0 (slice12 m 3)) (dot c12LogX0 (slice12 m 4))
    (dot c12LogX1 (slice12 m 0)) (dot c12LogX1 (slice12 m 1)) (dot c12LogX1 (slice12 m 2))
    (dot c12LogX1 (slice12 m 3)) (dot c12LogX1 (slice12 m 4))

theorem liftOuterZMask_expand (oz : Mask 10) :
    liftOuterZMask oz =
      BinarySign.xor (condMask (oz 0) (embed12 0 c12LogZ0))
      (BinarySign.xor (condMask (oz 5) (embed12 0 c12LogZ1))
      (BinarySign.xor (condMask (oz 1) (embed12 1 c12LogZ0))
      (BinarySign.xor (condMask (oz 6) (embed12 1 c12LogZ1))
      (BinarySign.xor (condMask (oz 2) (embed12 2 c12LogZ0))
      (BinarySign.xor (condMask (oz 7) (embed12 2 c12LogZ1))
      (BinarySign.xor (condMask (oz 3) (embed12 3 c12LogZ0))
      (BinarySign.xor (condMask (oz 8) (embed12 3 c12LogZ1))
      (BinarySign.xor (condMask (oz 4) (embed12 4 c12LogZ0))
      (BinarySign.xor (condMask (oz 9) (embed12 4 c12LogZ1)) (zeroMask 60)))))))))) := rfl

theorem liftOuterXMask_expand (ox : Mask 10) :
    liftOuterXMask ox =
      BinarySign.xor (condMask (ox 0) (embed12 0 c12LogX0))
      (BinarySign.xor (condMask (ox 5) (embed12 0 c12LogX1))
      (BinarySign.xor (condMask (ox 1) (embed12 1 c12LogX0))
      (BinarySign.xor (condMask (ox 6) (embed12 1 c12LogX1))
      (BinarySign.xor (condMask (ox 2) (embed12 2 c12LogX0))
      (BinarySign.xor (condMask (ox 7) (embed12 2 c12LogX1))
      (BinarySign.xor (condMask (ox 3) (embed12 3 c12LogX0))
      (BinarySign.xor (condMask (ox 8) (embed12 3 c12LogX1))
      (BinarySign.xor (condMask (ox 4) (embed12 4 c12LogX0))
      (BinarySign.xor (condMask (ox 9) (embed12 4 c12LogX1)) (zeroMask 60)))))))))) := rfl

theorem liftOuterZ_extractOuterZ_expand (m : Mask 60) :
    liftOuterZMask (extractOuterZ m) =
      BinarySign.xor (condMask (dot c12LogX0 (slice12 m 0)) (embed12 0 c12LogZ0))
      (BinarySign.xor (condMask (dot c12LogX1 (slice12 m 0)) (embed12 0 c12LogZ1))
      (BinarySign.xor (condMask (dot c12LogX0 (slice12 m 1)) (embed12 1 c12LogZ0))
      (BinarySign.xor (condMask (dot c12LogX1 (slice12 m 1)) (embed12 1 c12LogZ1))
      (BinarySign.xor (condMask (dot c12LogX0 (slice12 m 2)) (embed12 2 c12LogZ0))
      (BinarySign.xor (condMask (dot c12LogX1 (slice12 m 2)) (embed12 2 c12LogZ1))
      (BinarySign.xor (condMask (dot c12LogX0 (slice12 m 3)) (embed12 3 c12LogZ0))
      (BinarySign.xor (condMask (dot c12LogX1 (slice12 m 3)) (embed12 3 c12LogZ1))
      (BinarySign.xor (condMask (dot c12LogX0 (slice12 m 4)) (embed12 4 c12LogZ0))
      (BinarySign.xor (condMask (dot c12LogX1 (slice12 m 4)) (embed12 4 c12LogZ1)) (zeroMask 60)))))))))) := by
  rw [liftOuterZMask_expand]; unfold extractOuterZ
  generalize dot c12LogX0 (slice12 m 0) = b0; generalize dot c12LogX0 (slice12 m 1) = b1
  generalize dot c12LogX0 (slice12 m 2) = b2; generalize dot c12LogX0 (slice12 m 3) = b3
  generalize dot c12LogX0 (slice12 m 4) = b4; generalize dot c12LogX1 (slice12 m 0) = b5
  generalize dot c12LogX1 (slice12 m 1) = b6; generalize dot c12LogX1 (slice12 m 2) = b7
  generalize dot c12LogX1 (slice12 m 3) = b8; generalize dot c12LogX1 (slice12 m 4) = b9
  rfl

theorem liftOuterX_extractOuterX_expand (m : Mask 60) :
    liftOuterXMask (extractOuterX m) =
      BinarySign.xor (condMask (dot c12LogZ0 (slice12 m 0)) (embed12 0 c12LogX0))
      (BinarySign.xor (condMask (dot c12LogZ1 (slice12 m 0)) (embed12 0 c12LogX1))
      (BinarySign.xor (condMask (dot c12LogZ0 (slice12 m 1)) (embed12 1 c12LogX0))
      (BinarySign.xor (condMask (dot c12LogZ1 (slice12 m 1)) (embed12 1 c12LogX1))
      (BinarySign.xor (condMask (dot c12LogZ0 (slice12 m 2)) (embed12 2 c12LogX0))
      (BinarySign.xor (condMask (dot c12LogZ1 (slice12 m 2)) (embed12 2 c12LogX1))
      (BinarySign.xor (condMask (dot c12LogZ0 (slice12 m 3)) (embed12 3 c12LogX0))
      (BinarySign.xor (condMask (dot c12LogZ1 (slice12 m 3)) (embed12 3 c12LogX1))
      (BinarySign.xor (condMask (dot c12LogZ0 (slice12 m 4)) (embed12 4 c12LogX0))
      (BinarySign.xor (condMask (dot c12LogZ1 (slice12 m 4)) (embed12 4 c12LogX1)) (zeroMask 60)))))))))) := by
  rw [liftOuterXMask_expand]; unfold extractOuterX
  generalize dot c12LogZ0 (slice12 m 0) = b0; generalize dot c12LogZ0 (slice12 m 1) = b1
  generalize dot c12LogZ0 (slice12 m 2) = b2; generalize dot c12LogZ0 (slice12 m 3) = b3
  generalize dot c12LogZ0 (slice12 m 4) = b4; generalize dot c12LogZ1 (slice12 m 0) = b5
  generalize dot c12LogZ1 (slice12 m 1) = b6; generalize dot c12LogZ1 (slice12 m 2) = b7
  generalize dot c12LogZ1 (slice12 m 3) = b8; generalize dot c12LogZ1 (slice12 m 4) = b9
  rfl

theorem dot10_mkMask10_right (u : Mask 10) (b0 b1 b2 b3 b4 b5 b6 b7 b8 b9 : Bool) :
    dot u (mkMask10 b0 b1 b2 b3 b4 b5 b6 b7 b8 b9) =
      ((u 0 && b0) ^^ ((u 1 && b1) ^^ ((u 2 && b2) ^^ ((u 3 && b3) ^^ ((u 4 && b4) ^^
      ((u 5 && b5) ^^ ((u 6 && b6) ^^ ((u 7 && b7) ^^ ((u 8 && b8) ^^ (u 9 && b9)))))))))) := by
  rw [dot10_eq_flat]
  change ((u 0 && b0) ^^ ((u 1 && b1) ^^ ((u 2 && b2) ^^ ((u 3 && b3) ^^ ((u 4 && b4) ^^
          ((u 5 && b5) ^^ ((u 6 && b6) ^^ ((u 7 && b7) ^^ ((u 8 && b8) ^^ ((u 9 && b9) ^^ false)))))))))) = _
  simp only [Bool.xor_false]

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
      have ha := hpq a
      cases hp : p a <;> cases hq : q a <;> simp_all <;> omega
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
      have ha := hpq a
      cases hp : p a <;> cases hq : q a <;> simp_all <;> omega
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
    simp only [List.map_append, List.map_map]
    rfl
  have hcp : ∀ (α : Type) (f : α → Bool) (l : List α), l.countP f = (l.map f).countP id := by
    intro α f l; induction l with
    | nil => rfl
    | cons a rest ih => simp only [List.map_cons, List.countP_cons, ih, id]
  dsimp only [sympWeight60, blockSympWeight12, slice12]
  change (List.finRange 60).countP p = _
  rw [hcp _ p, hsplit]
  rw [List.countP_append, List.countP_append, List.countP_append, List.countP_append,
      ← hcp, ← hcp, ← hcp, ← hcp, ← hcp]
  rfl

theorem sum5_ge_12_of_count3 (w0 w1 w2 w3 w4 : Nat) (a0 a1 a2 a3 a4 : Bool)
    (h0 : a0 = true → w0 ≥ 4) (h1 : a1 = true → w1 ≥ 4) (h2 : a2 = true → w2 ≥ 4)
    (h3 : a3 = true → w3 ≥ 4) (h4 : a4 = true → w4 ≥ 4)
    (hcnt : ([a0, a1, a2, a3, a4].countP id) ≥ 3) :
    w0 + w1 + w2 + w3 + w4 ≥ 12 := by
  cases a0 <;> cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;>
    (dsimp [List.countP, List.countP.go] at hcnt;
     (try have hw0 := h0 rfl); (try have hw1 := h1 rfl); (try have hw2 := h2 rfl);
     (try have hw3 := h3 rfl); (try have hw4 := h4 rfl); omega)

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

theorem inner_z_check_eq_raw : ∀ (b : Fin 5) (j : Fin 5),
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

theorem inner_x_check_eq_raw : ∀ (b : Fin 5) (j : Fin 5),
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

theorem outer_z_check_eq_lift : ∀ j : Fin 5,
    chRawZMask ⟨25 + j.val, by omega⟩ = liftOuterZMask (t10ZCheck j) := by
  have hb : flatFin5.all (fun j => flatFin60.all (fun i =>
      chRawZMask ⟨25 + j.val, by omega⟩ i == liftOuterZMask (t10ZCheck j) i)) = true := by decide
  intro j; funext i
  rw [flatFin5_eq, List.all_eq_true] at hb
  have h1 := hb j (List.mem_finRange j)
  rw [flatFin60_eq, List.all_eq_true] at h1
  exact beq_iff_eq.mp (h1 i (List.mem_finRange i))

theorem outer_x_check_eq_lift : ∀ j : Fin 5,
    chRawXMask ⟨25 + j.val, by omega⟩ = liftOuterXMask (t10XCheck j) := by
  have hb : flatFin5.all (fun j => flatFin60.all (fun i =>
      chRawXMask ⟨25 + j.val, by omega⟩ i == liftOuterXMask (t10XCheck j) i)) = true := by decide
  intro j; funext i
  rw [flatFin5_eq, List.all_eq_true] at hb
  have h1 := hb j (List.mem_finRange j)
  rw [flatFin60_eq, List.all_eq_true] at h1
  exact beq_iff_eq.mp (h1 i (List.mem_finRange i))

theorem xor_perm10 (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 : Bool) :
    (a0 ^^ (a5 ^^ (a1 ^^ (a6 ^^ (a2 ^^ (a7 ^^ (a3 ^^ (a8 ^^ (a4 ^^ a9))))))))) =
    (a0 ^^ (a1 ^^ (a2 ^^ (a3 ^^ (a4 ^^ (a5 ^^ (a6 ^^ (a7 ^^ (a8 ^^ a9))))))))) := by
  revert a0 a1 a2 a3 a4 a5 a6 a7 a8 a9; decide

theorem xor_cancel5 (s0 s1 s2 s3 s4 u0 u1 u2 u3 u4 : Bool) :
    (s0 ^^ (s1 ^^ (s2 ^^ (s3 ^^ s4)))) =
    (((s0 ^^ u0) ^^ ((s1 ^^ u1) ^^ ((s2 ^^ u2) ^^ ((s3 ^^ u3) ^^ (s4 ^^ u4))))) ^^
     (u0 ^^ (u1 ^^ (u2 ^^ (u3 ^^ u4))))) := by
  revert s0 s1 s2 s3 s4 u0 u1 u2 u3 u4; decide

theorem xor_assoc3 (a b c : Bool) : (a ^^ (b ^^ c)) = ((a ^^ b) ^^ c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem dot_liftOuterZ (oz : Mask 10) (m : Mask 60) :
    dot (liftOuterZMask oz) m = dot oz (extractOuterX m) := by
  rw [liftOuterZMask_expand]
  simp only [dot_left, dot_condMask_left, dot_embed12_slice12, dot_zero_left, Bool.xor_false]
  unfold extractOuterX
  rw [dot10_mkMask10_right]
  exact xor_perm10 _ _ _ _ _ _ _ _ _ _

theorem dot_liftOuterX (ox : Mask 10) (m : Mask 60) :
    dot (liftOuterXMask ox) m = dot ox (extractOuterZ m) := by
  rw [liftOuterXMask_expand]
  simp only [dot_left, dot_condMask_left, dot_embed12_slice12, dot_zero_left, Bool.xor_false]
  unfold extractOuterZ
  rw [dot10_mkMask10_right]
  exact xor_perm10 _ _ _ _ _ _ _ _ _ _

set_option maxHeartbeats 3200000 in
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
  have hcomm_bx : ∀ (b : Fin 5) (j : Fin 5), dot (c12ZCheck j) (slice12 w.x b) = false := by
    intro b j; rw [← dot_embed12_slice12, inner_z_check_eq_raw]; exact hraw.2 _
  have hcomm_bz : ∀ (b : Fin 5) (j : Fin 5), dot (c12XCheck j) (slice12 w.z b) = false := by
    intro b j; rw [← dot_embed12_slice12, inner_x_check_eq_raw]; exact hraw.1 _
  have hcomm_ox : ∀ j : Fin 5, dot (t10ZCheck j) (extractOuterX w.x) = false := by
    intro j; rw [← dot_liftOuterZ, ← outer_z_check_eq_lift]; exact hraw.2 _
  have hcomm_oz : ∀ j : Fin 5, dot (t10XCheck j) (extractOuterZ w.z) = false := by
    intro j; rw [← dot_liftOuterX, ← outer_x_check_eq_lift]; exact hraw.1 _
  by_cases hwx : inCodeX w.x = true
  · have hwz : inCodeZ w.z = false := by
      cases h : inCodeZ w.z
      · rfl
      · exfalso; exact hnotstab ⟨hwx, h⟩
    rcases t10_z_centralizer_dichotomy (extractOuterZ w.z) hcomm_oz with hinZ | hactZ
    · exfalso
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
        rw [liftOuterZ_extractOuterZ_expand]
        conv => lhs; rw [mask60_eq_sum_blocks w.z]
        funext i
        simp only [embed12_xor, embed12_condMask, BinarySign.xor, zeroMask, Bool.xor_false]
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
        rw [xor_assoc3 p0 q0, xor_assoc3 p1 q1, xor_assoc3 p2 q2, xor_assoc3 p3 q3]
        exact xor_cancel5 s0 s1 s2 s3 s4 (p0 ^^ q0) (p1 ^^ q1) (p2 ^^ q2) (p3 ^^ q3) (p4 ^^ q4)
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
          have hbv := b.isLt
          rcases b with ⟨bv, _⟩
          match bv with
          | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl | 4 => rfl
          | n + 5 => omega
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
        rw [liftOuterX_extractOuterX_expand]
        conv => lhs; rw [mask60_eq_sum_blocks w.x]
        funext i
        simp only [embed12_xor, embed12_condMask, BinarySign.xor, zeroMask, Bool.xor_false]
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
        rw [xor_assoc3 p0 q0, xor_assoc3 p1 q1, xor_assoc3 p2 q2, xor_assoc3 p3 q3]
        exact xor_cancel5 s0 s1 s2 s3 s4 (p0 ^^ q0) (p1 ^^ q1) (p2 ^^ q2) (p3 ^^ q3) (p4 ^^ q4)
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
          have hbv := b.isLt
          rcases b with ⟨bv, _⟩
          match bv with
          | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl | 4 => rfl
          | n + 5 => omega
        rw [heq_act] at hact
        have := hw4 hact
        have := blockSympWeight_ge_x w b
        omega
      exact sum5_ge_12_of_count3 _ _ _ _ _ _ _ _ _ _ (hb 0) (hb 1) (hb 2) (hb 3) (hb 4) hactX


/-! ## Section 5. Appendix B `(8,7)/(7,8)` Erratum & Physical 60-Qubit Gadget Verification -/

inductive BTree where
  | bfalse
  | btrue
  | bnode (l r : BTree)

def mkBLeaf : Bool → BTree
  | false => .bfalse
  | true  => .btrue

def evalBLeaf : BTree → Bool
  | .btrue => true
  | _      => false

theorem evalBLeaf_mkBLeaf (b : Bool) : evalBLeaf (mkBLeaf b) = b := by
  cases b <;> rfl

def leftB : BTree → BTree
  | .bnode l _ => l
  | _          => .bfalse

def rightB : BTree → BTree
  | .bnode _ r => r
  | _          => .bfalse

def pow2B : Nat → Nat
  | 0     => 1
  | k + 1 => pow2B k + pow2B k

def getBTree : Nat → BTree → Nat → Bool
  | 0, tr, _ => evalBLeaf tr
  | k + 1, tr, idx =>
    let half := pow2B k
    if idx < half then getBTree k (leftB tr) idx else getBTree k (rightB tr) (idx - half)

def setBTree : Nat → BTree → Nat → Bool → BTree
  | 0, _, _, val => mkBLeaf val
  | k + 1, tr, idx, val =>
    let half := pow2B k
    if idx < half then .bnode (setBTree k (leftB tr) idx val) (rightB tr)
    else .bnode (leftB tr) (setBTree k (rightB tr) (idx - half) val)

def strictBTree {α : Type} : BTree → (BTree → α) → α
  | .bfalse, k    => k .bfalse
  | .btrue,  k    => k .btrue
  | .bnode l r, k => strictBTree l (fun l' => strictBTree r (fun r' => k (.bnode l' r')))

theorem strictBTree_eq {α : Type} (tr : BTree) (k : BTree → α) :
    strictBTree tr k = k tr := by
  induction tr generalizing α with
  | bfalse => rfl
  | btrue => rfl
  | bnode l r ihl ihr =>
    dsimp only [strictBTree]
    rw [ihl]
    exact ihr _

def withForcedFin4 {α : Type} (p : Fin 4) (k : Fin 4 → α) : α :=
  if p.val == 0 then k 0
  else if p.val == 1 then k 1
  else if p.val == 2 then k 2
  else k 3

theorem withForcedFin4_eq {α : Type} (p : Fin 4) (k : Fin 4 → α) :
    withForcedFin4 p k = k p := by
  rcases p with ⟨v, hv⟩
  match v with
  | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl
  | n + 4 => omega

def xorBLeaf : BTree → BTree → BTree
  | .btrue, .btrue => .bfalse
  | .btrue, _      => .btrue
  | _, .btrue      => .btrue
  | _, _           => .bfalse

theorem evalBLeaf_xorBLeaf (a b : BTree) :
    evalBLeaf (xorBLeaf a b) = (evalBLeaf a ^^ evalBLeaf b) := by
  cases a <;> cases b <;> rfl

def xorBTree : Nat → BTree → BTree → BTree
  | 0, a, b     => xorBLeaf a b
  | d + 1, a, b => .bnode (xorBTree d (leftB a) (leftB b)) (xorBTree d (rightB a) (rightB b))

def eqBTree : Nat → BTree → BTree → Bool
  | 0, a, b     => evalBLeaf a == evalBLeaf b
  | d + 1, a, b => eqBTree d (leftB a) (leftB b) && eqBTree d (rightB a) (rightB b)

theorem getBTree_bfalse : ∀ (d idx : Nat), getBTree d .bfalse idx = false
  | 0, _ => rfl
  | d + 1, idx => by
    dsimp only [getBTree, leftB, rightB]
    split <;> exact getBTree_bfalse d _

theorem getBTree_xorBTree : ∀ (d : Nat) (a b : BTree) (idx : Nat),
    getBTree d (xorBTree d a b) idx = (getBTree d a idx ^^ getBTree d b idx)
  | 0, a, b, _ => evalBLeaf_xorBLeaf a b
  | d + 1, a, b, idx => by
    dsimp only [getBTree, xorBTree, leftB, rightB]
    split <;> exact getBTree_xorBTree d _ _ _

theorem eqBTree_imp_get : ∀ (d : Nat) (a b : BTree),
    eqBTree d a b = true → ∀ idx : Nat, idx < pow2B d → getBTree d a idx = getBTree d b idx
  | 0, a, b, h, _, _ => beq_iff_eq.mp h
  | d + 1, a, b, h, idx, hlt => by
    simp only [eqBTree, Bool.and_eq_true] at h
    dsimp only [getBTree]
    by_cases h1 : idx < pow2B d
    · simp only [h1, ↓reduceIte]
      exact eqBTree_imp_get d (leftB a) (leftB b) h.1 idx h1
    · simp only [h1, ↓reduceIte]
      have h2 : idx - pow2B d < pow2B d := by dsimp only [pow2B] at hlt; omega
      exact eqBTree_imp_get d (rightB a) (rightB b) h.2 (idx - pow2B d) h2

theorem getBTree_setBTree : ∀ (d : Nat) (tr : BTree) (idx j : Nat) (val : Bool),
    idx < pow2B d → j < pow2B d →
    getBTree d (setBTree d tr idx val) j = (if j == idx then val else getBTree d tr j)
  | 0, tr, idx, j, val, hi, hj => by
    have hi0 : idx = 0 := by dsimp [pow2B] at hi; omega
    have hj0 : j = 0 := by dsimp [pow2B] at hj; omega
    subst hi0 hj0
    simp [getBTree, setBTree, evalBLeaf_mkBLeaf]
  | d + 1, tr, idx, j, val, hi, hj => by
    dsimp only [getBTree, setBTree]
    by_cases h1 : idx < pow2B d
    · by_cases h2 : j < pow2B d
      · have hl : leftB (.bnode (setBTree d (leftB tr) idx val) (rightB tr)) = setBTree d (leftB tr) idx val := rfl
        simp only [h1, h2, ↓reduceIte, hl]
        exact getBTree_setBTree d (leftB tr) idx j val h1 h2
      · have hne : (j == idx) = false := beq_false_of_ne (by omega)
        have hr : rightB (.bnode (setBTree d (leftB tr) idx val) (rightB tr)) = rightB tr := rfl
        simp only [h1, h2, hne, Bool.false_eq_true, ↓reduceIte, hr]
    · have hi2 : idx - pow2B d < pow2B d := by dsimp [pow2B] at hi; omega
      by_cases h2 : j < pow2B d
      · have hne : (j == idx) = false := beq_false_of_ne (by omega)
        have hl : leftB (.bnode (leftB tr) (setBTree d (rightB tr) (idx - pow2B d) val)) = leftB tr := rfl
        simp only [h1, h2, hne, Bool.false_eq_true, ↓reduceIte, hl]
      · have hj2 : j - pow2B d < pow2B d := by dsimp [pow2B] at hj; omega
        have hbeq : ((j - pow2B d) == (idx - pow2B d)) = (j == idx) := by
          by_cases heq : j = idx
          · subst heq; simp
          · rw [beq_false_of_ne (by omega), beq_false_of_ne heq]
        have hr : rightB (.bnode (leftB tr) (setBTree d (rightB tr) (idx - pow2B d) val)) =
            setBTree d (rightB tr) (idx - pow2B d) val := rfl
        simp only [h1, h2, ↓reduceIte, hr]
        rw [getBTree_setBTree d (rightB tr) (idx - pow2B d) (j - pow2B d) val hi2 hj2, hbeq]

def buildBTreeAux : Nat → Nat → (Nat → Bool) → BTree
  | 0, lo, f     => mkBLeaf (f lo)
  | d + 1, lo, f =>
    let half := pow2B d
    .bnode (buildBTreeAux d lo f) (buildBTreeAux d (lo + half) f)

theorem getBTree_buildBTreeAux : ∀ (d lo idx : Nat) (f : Nat → Bool),
    idx < pow2B d → getBTree d (buildBTreeAux d lo f) idx = f (lo + idx)
  | 0, lo, idx, f, hlt => by
    have h0 : idx = 0 := by dsimp [pow2B] at hlt; omega
    subst h0; simp [getBTree, buildBTreeAux, evalBLeaf_mkBLeaf]
  | d + 1, lo, idx, f, hlt => by
    dsimp only [getBTree, buildBTreeAux, leftB, rightB]
    by_cases h : idx < pow2B d
    · simp only [h, ↓reduceIte, getBTree_buildBTreeAux d lo idx f h]
    · simp only [h, ↓reduceIte]
      have h2 : idx - pow2B d < pow2B d := by dsimp [pow2B] at hlt; omega
      rw [getBTree_buildBTreeAux d (lo + pow2B d) (idx - pow2B d) f h2]
      congr 1; omega

structure BState60 where
  tx : BTree
  tz : BTree
  p  : Fin 4

def strictBState {α : Type} (s : BState60) (k : BState60 → α) : α :=
  withForcedFin4 s.p (fun p' =>
    strictBTree s.tx (fun tx' =>
      strictBTree s.tz (fun tz' => k ⟨tx', tz', p'⟩)))

theorem strictBState_eq {α : Type} (s : BState60) (k : BState60 → α) :
    strictBState s k = k s := by
  rcases s with ⟨tx, tz, p⟩
  unfold strictBState
  simp only [withForcedFin4_eq, strictBTree_eq]

def bstateToWord60 (s : BState60) : Word 60 :=
  ⟨fun i => getBTree 6 s.tx i.val, fun i => getBTree 6 s.tz i.val, s.p⟩

def wordToBState60 (w : Word 60) : BState60 :=
  ⟨buildBTreeAux 6 0 (fun i => if h : i < 60 then w.x ⟨i, h⟩ else false),
   buildBTreeAux 6 0 (fun i => if h : i < 60 then w.z ⟨i, h⟩ else false),
   w.p⟩

theorem pow2B_6 : pow2B 6 = 64 := rfl

theorem bstateToWord60_wordToBState60 (w : Word 60) :
    bstateToWord60 (wordToBState60 w) = w := by
  apply extWord
  · funext i
    have hi64 : i.val < pow2B 6 := by rw [pow2B_6]; have := i.isLt; omega
    dsimp only [bstateToWord60, wordToBState60]
    rw [getBTree_buildBTreeAux 6 0 i.val _ hi64]
    simp [i.isLt]
  · funext i
    have hi64 : i.val < pow2B 6 := by rw [pow2B_6]; have := i.isLt; omega
    dsimp only [bstateToWord60, wordToBState60]
    rw [getBTree_buildBTreeAux 6 0 i.val _ hi64]
    simp [i.isLt]
  · rfl

def stepElemBState (g : ElemGate60) (s : BState60) : BState60 :=
  match g with
  | .swap a b =>
    let xa := getBTree 6 s.tx a.val; let xb := getBTree 6 s.tx b.val
    let za := getBTree 6 s.tz a.val; let zb := getBTree 6 s.tz b.val
    ⟨setBTree 6 (setBTree 6 s.tx b.val xa) a.val xb,
     setBTree 6 (setBTree 6 s.tz b.val za) a.val zb, s.p⟩
  | .h a =>
    let xa := getBTree 6 s.tx a.val; let za := getBTree 6 s.tz a.val
    ⟨setBTree 6 s.tx a.val za, setBTree 6 s.tz a.val xa, s.p + phase (xa && za)⟩
  | .s a =>
    let xa := getBTree 6 s.tx a.val; let za := getBTree 6 s.tz a.val
    ⟨s.tx, setBTree 6 s.tz a.val (za ^^ xa), s.p + (if xa then 1 else 0)⟩
  | .cz a b =>
    let xa := getBTree 6 s.tx a.val; let xb := getBTree 6 s.tx b.val
    let tz1 := setBTree 6 s.tz a.val (getBTree 6 s.tz a.val ^^ xb)
    let tz2 := setBTree 6 tz1 b.val (getBTree 6 tz1 b.val ^^ xa)
    ⟨s.tx, tz2, s.p + phase (xa && xb)⟩

theorem fin60_lt_pow2B6 (i : Fin 60) : i.val < pow2B 6 := by
  rw [pow2B_6]; have := i.isLt; omega

theorem bstateToWord60_stepElem (g : ElemGate60) (s : BState60) :
    bstateToWord60 (stepElemBState g s) = applyElem60 g (bstateToWord60 s) := by
  cases g with
  | swap a b =>
    apply extWord
    · funext i
      dsimp only [bstateToWord60, stepElemBState, applyElem60, wordSwap, swapMask]
      rw [getBTree_setBTree 6 _ a.val i.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 i),
          getBTree_setBTree 6 _ b.val i.val _ (fin60_lt_pow2B6 b) (fin60_lt_pow2B6 i)]
    · funext i
      dsimp only [bstateToWord60, stepElemBState, applyElem60, wordSwap, swapMask]
      rw [getBTree_setBTree 6 _ a.val i.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 i),
          getBTree_setBTree 6 _ b.val i.val _ (fin60_lt_pow2B6 b) (fin60_lt_pow2B6 i)]
    · rfl
  | h a =>
    apply extWord
    · funext i
      dsimp only [bstateToWord60, stepElemBState, applyElem60, wordH]
      rw [getBTree_setBTree 6 _ a.val i.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 i)]
    · funext i
      dsimp only [bstateToWord60, stepElemBState, applyElem60, wordH]
      rw [getBTree_setBTree 6 _ a.val i.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 i)]
    · rfl
  | s a =>
    apply extWord
    · rfl
    · funext i
      dsimp only [bstateToWord60, stepElemBState, applyElem60, wordS, wordPhase1]
      rw [getBTree_setBTree 6 _ a.val i.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 i)]
    · rfl
  | cz a b =>
    apply extWord
    · rfl
    · funext i
      dsimp only [bstateToWord60, stepElemBState, applyElem60, wordCZ]
      rw [getBTree_setBTree 6 _ b.val i.val _ (fin60_lt_pow2B6 b) (fin60_lt_pow2B6 i),
          getBTree_setBTree 6 _ a.val b.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 b),
          getBTree_setBTree 6 _ a.val i.val _ (fin60_lt_pow2B6 a) (fin60_lt_pow2B6 i)]
      cases hib : (i.val == b.val)
      · cases hia : (i.val == a.val)
        · simp only [Bool.false_eq_true, ↓reduceIte, Bool.xor_false]
        · have hia_eq : i = a := Fin.ext (beq_iff_eq.mp hia)
          subst hia_eq
          simp only [hib, beq_self_eq_true, Bool.false_eq_true, ↓reduceIte, Bool.xor_false]
      · have hib_eq : i = b := Fin.ext (beq_iff_eq.mp hib)
        subst hib_eq
        cases hba : (i.val == a.val)
        · simp only [beq_self_eq_true, hba, Bool.false_eq_true, ↓reduceIte, Bool.xor_false]
        · have hba_eq : i = a := Fin.ext (beq_iff_eq.mp hba)
          subst hba_eq
          simp only [beq_self_eq_true, ↓reduceIte]
    · rfl

def runCircuitFold : Nat → List ElemGate60 → BState60 → BState60
  | _, [], s        => s
  | 0, g :: rest, s => strictBState (stepElemBState g s) (fun s' => runCircuitFold 15 rest s')
  | c + 1, g :: rest, s => runCircuitFold c rest (stepElemBState g s)

theorem runCircuitFold_eq (circ : List ElemGate60) :
    ∀ (c : Nat) (s : BState60), bstateToWord60 (runCircuitFold c circ s) = applyCircuit60 circ (bstateToWord60 s) := by
  induction circ with
  | nil => intro _ _; rfl
  | cons g rest ih =>
    intro c s
    cases c <;>
      simp only [runCircuitFold, strictBState_eq, ih, bstateToWord60_stepElem, applyCircuit60, List.foldl_cons]

def applyCircuitCPS60 (circ : List ElemGate60) (w : Word 60) : Word 60 :=
  strictBState (wordToBState60 w) (fun s0 =>
    strictBState (runCircuitFold 15 circ s0) bstateToWord60)

theorem applyCircuitCPS60_eq (circ : List ElemGate60) (w : Word 60) :
    applyCircuitCPS60 circ w = applyCircuit60 circ w := by
  unfold applyCircuitCPS60
  rw [strictBState_eq, strictBState_eq, runCircuitFold_eq, bstateToWord60_wordToBState60]

def rrefXBTree (k : Fin 29) : BTree := match k.val with
  | 0 => (.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 1 => (.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 2 => (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 3 => (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 4 => (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 5 => (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 6 => (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse)) .bfalse) .bfalse)
  | 7 => (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 8 => (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 9 => (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 10 => (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 11 => (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 12 => (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 13 => (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))) .bfalse)) .bfalse)
  | 14 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) .bfalse) .bfalse))
  | 15 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) .bfalse) .bfalse))
  | 16 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) .bfalse) .bfalse))
  | 17 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))))) .bfalse)
  | 18 => (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse) .bfalse) .bfalse))
  | 19 => (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) .bfalse))
  | 20 => (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode .bfalse (.bnode .btrue .btrue)))) .bfalse))
  | 21 => (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) .bfalse))
  | 22 => (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse)) .bfalse))
  | 23 => (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)))) .bfalse))
  | 24 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 25 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 26 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 27 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))) .bfalse)))
  | 28 => (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse))))
  | _ => .bfalse

def rrefZBTree (k : Fin 29) : BTree := match k.val with
  | 0 => (.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 1 => (.bnode (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 2 => (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 3 => (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 4 => (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 5 => (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse)) (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 6 => (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse)) .bfalse) .bfalse)
  | 7 => (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 8 => (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 9 => (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 10 => (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 11 => (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 12 => (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode .bfalse (.bnode .btrue .btrue)))) (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 13 => (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))) .bfalse)) .bfalse)
  | 14 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))))) (.bnode (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse) .bfalse) .bfalse))
  | 15 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse) .bfalse) .bfalse))
  | 16 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))))) (.bnode (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse) .bfalse) .bfalse))
  | 17 => (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))))) .bfalse)
  | 18 => (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse) .bfalse) .bfalse))
  | 19 => (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue)))) .bfalse))
  | 20 => (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)))) .bfalse))
  | 21 => (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)))) .bfalse))
  | 22 => (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse)) .bfalse))
  | 23 => (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)))) .bfalse))
  | 24 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .btrue .bfalse) (.bnode .bfalse .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue))) (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) .bfalse))))
  | 25 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) (.bnode .bfalse (.bnode .btrue .btrue))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse)) .bfalse))))
  | 26 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .bfalse (.bnode .btrue .btrue)) (.bnode (.bnode .bfalse .btrue) (.bnode .btrue .bfalse))) (.bnode (.bnode (.bnode .bfalse .btrue) (.bnode .bfalse .btrue)) .bfalse))))
  | 27 => (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode .bfalse (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue))) .bfalse)))
  | 28 => (.bnode .bfalse (.bnode .bfalse (.bnode .bfalse (.bnode (.bnode (.bnode .btrue .btrue) (.bnode .btrue .btrue)) .bfalse))))
  | _ => .bfalse

set_option maxHeartbeats 800000 in
theorem rrefXBTree_eq : ∀ (k : Fin 29) (i : Fin 60),
    getBTree 6 (rrefXBTree k) i.val = rrefXMask k i := by
  have h : flatFin29.all (fun k => flatFin60.all (fun i =>
      getBTree 6 (rrefXBTree k) i.val == rrefXMask k i)) = true := by decide
  intro k i
  rw [List.all_eq_true] at h
  have hk := h k (flatFin29_mem k)
  rw [flatFin60_eq, List.all_eq_true] at hk
  exact beq_iff_eq.mp (hk i (List.mem_finRange i))

set_option maxHeartbeats 800000 in
theorem rrefZBTree_eq : ∀ (k : Fin 29) (i : Fin 60),
    getBTree 6 (rrefZBTree k) i.val = rrefZMask k i := by
  have h : flatFin29.all (fun k => flatFin60.all (fun i =>
      getBTree 6 (rrefZBTree k) i.val == rrefZMask k i)) = true := by decide
  intro k i
  rw [List.all_eq_true] at h
  have hk := h k (flatFin29_mem k)
  rw [flatFin60_eq, List.all_eq_true] at hk
  exact beq_iff_eq.mp (hk i (List.mem_finRange i))

theorem bstate_xStabBasis60 (k : Fin 29) :
    bstateToWord60 ⟨rrefXBTree k, .bfalse, 0⟩ = xStabBasis60 k := by
  apply extWord
  · funext i; exact rrefXBTree_eq k i
  · funext i; exact getBTree_bfalse 6 i.val
  · rfl

theorem bstate_zStabBasis60 (k : Fin 29) :
    bstateToWord60 ⟨.bfalse, rrefZBTree k, 0⟩ = zStabBasis60 k := by
  apply extWord
  · funext i; exact getBTree_bfalse 6 i.val
  · funext i; exact rrefZBTree_eq k i
  · rfl

def inCodeXBTree (tr : BTree) : Bool :=
  let span := rrefList29.foldr (fun k acc =>
    if getBTree 6 tr (rrefXPivot k).val then xorBTree 6 (rrefXBTree k) acc else acc) .bfalse
  eqBTree 6 tr span

def inCodeZBTree (tr : BTree) : Bool :=
  let span := rrefList29.foldr (fun k acc =>
    if getBTree 6 tr (rrefZPivot k).val then xorBTree 6 (rrefZBTree k) acc else acc) .bfalse
  eqBTree 6 tr span

theorem inCodeXBTree_imp_inCodeX (tr : BTree) (h : inCodeXBTree tr = true) :
    inCodeX (fun i : Fin 60 => getBTree 6 tr i.val) = true := by
  rw [inCodeX_iff]
  unfold inCodeXBTree at h
  have hspan : ∀ (l : List (Fin 29)) (i : Fin 60),
      getBTree 6 (l.foldr (fun k acc =>
        if getBTree 6 tr (rrefXPivot k).val then xorBTree 6 (rrefXBTree k) acc else acc) .bfalse) i.val =
      spanFoldG rrefXMask l (projCoeffsX (fun j => getBTree 6 tr j.val)) i := by
    intro l i
    induction l with
    | nil => exact getBTree_bfalse 6 i.val
    | cons k rest ih =>
      dsimp only [List.foldr, spanFoldG, projCoeffsX]
      cases hc : getBTree 6 tr (rrefXPivot k).val
      · simp only [hc, Bool.false_eq_true, ↓reduceIte, condMask, BinarySign.xor, zeroMask, Bool.false_xor, ih] <;> rfl
      · simp only [hc, ↓reduceIte, condMask, BinarySign.xor, getBTree_xorBTree, rrefXBTree_eq, ih] <;> rfl
  funext i
  rw [eqBTree_imp_get 6 tr _ h i.val (fin60_lt_pow2B6 i), hspan rrefList29 i]
  rfl

theorem inCodeZBTree_imp_inCodeZ (tr : BTree) (h : inCodeZBTree tr = true) :
    inCodeZ (fun i : Fin 60 => getBTree 6 tr i.val) = true := by
  rw [inCodeZ_iff]
  unfold inCodeZBTree at h
  have hspan : ∀ (l : List (Fin 29)) (i : Fin 60),
      getBTree 6 (l.foldr (fun k acc =>
        if getBTree 6 tr (rrefZPivot k).val then xorBTree 6 (rrefZBTree k) acc else acc) .bfalse) i.val =
      spanFoldG rrefZMask l (projCoeffsZ (fun j => getBTree 6 tr j.val)) i := by
    intro l i
    induction l with
    | nil => exact getBTree_bfalse 6 i.val
    | cons k rest ih =>
      dsimp only [List.foldr, spanFoldG, projCoeffsZ]
      cases hc : getBTree 6 tr (rrefZPivot k).val
      · simp only [hc, Bool.false_eq_true, ↓reduceIte, condMask, BinarySign.xor, zeroMask, Bool.false_xor, ih] <;> rfl
      · simp only [hc, ↓reduceIte, condMask, BinarySign.xor, getBTree_xorBTree, rrefZBTree_eq, ih] <;> rfl
  funext i
  rw [eqBTree_imp_get 6 tr _ h i.val (fin60_lt_pow2B6 i), hspan rrefList29 i]
  rfl


end CarbonHelixStudy
