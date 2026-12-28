import Obelisk
import Frame
import Packing
namespace Terminal
open Monitor Duration CommonOnly FirstVisit
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2800000

def eligible (w : W) := (C w).val=0 ∨ (C w).val=2 ∨ (C w).val=7
def goal (w : W) : ℕ := if (C w).val=7 then 1 else 0
def aligned (w : W) := eligible w ∧ w.length/2=goal w
theorem reading (w : W) : Paired.record w=false ↔ aligned w := by
  constructor
  · intro h
    rw [Paired.mechanical] at h
    have t : ∀ i : I, Vacancy.lamp 1 i=false → i.val<8 ∧
        (rep i=[] ∨ rep i=B ∨ rep i=BA) := by decide +kernel
    obtain ⟨j,k⟩ := t (idx w) h
    rw [Vacancy.spelling w j]; change aligned (rep (idx w))
    rcases k with q|q|q <;> rw [q] <;> unfold aligned eligible <;> decide +kernel
  · have small : ∀ (u : W), u.length≤3 → aligned u → Paired.record u=false := by
      intro u l
      unfold aligned eligible
      match u with
      | [] => decide +kernel
      | [a] => revert l; cases a <;> decide +kernel
      | [a,b] => revert l; cases a <;> cases b <;> decide +kernel
      | [a,b,c] => revert l; cases a <;> cases b <;> cases c <;> decide +kernel
      | _::_::_::_::_ => simp at l; omega
    intro a
    have z := a.2
    unfold goal at z
    split at z <;> exact small _ (by omega) a

theorem parity (w : W) : phase w = decide (w.length%2=1) := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w b ih =>
    rw [Charge.pairEq,ih,List.length_append,List.length_singleton]
    apply Bool.eq_iff_iff.mpr
    simp
    omega

theorem periods (w : W) (h : w.length≤32512) :
    (w.length/2 % 16257=goal w % 16257 ↔ w.length/2=goal w) := by
  have a : goal w < 16257 := by unfold goal;split <;> decide
  rw [Nat.mod_eq_of_lt (show w.length/2<16257 by omega),Nat.mod_eq_of_lt a]

def suffix (q : Fin 8) : W := match q.val with
  | 0 => [] | 1 => [false] | 2 => [true] | 3 => [false,true]
  | 4 => [false,false] | 5 => [false,false,false] | 6 => [false,false,true] | _ => [true,false]
def testWord (q : Fin 8) (k : ℕ) := extend [] k ++ suffix q
theorem samples (q : Fin 8) (i : Fin 8128) :
    C (testWord q i.val)=q ∧ (testWord q i.val).length≤32512 := by
  have z : ∀ j : Fin 8, C (suffix j)=j ∧ (suffix j).length≤3 := by decide +kernel
  unfold testWord
  constructor
  · apply Eq.trans _ (z q).1
    apply (central _ _).mpr
    cases i.val with
    | zero => rfl
    | succ n =>
      rw [splits,returns,commute]
      exact (fixed _).mpr (getCore _)
  · rw [List.length_append,lengths,List.length_nil]
    have g := (z q).2
    omega

theorem initials (s : Native.Seed) (k : ℕ) :
    PairedDevice.observed s (extend [] (k+1))=true := by
  rw [(nativePulse s).2]
  rw [(PairedDevice.complete s).1]
  rfl

-- Gram invariance under the final suffix and common powers of the block.
-- The start is calibrated and the overlap with any marked return is small.
def overlap {d : ℕ} (a b : Op d) := mass (Matrix.conjTranspose a * b)
theorem capacity (dims : Fin 8 → ℕ) (R : (q : Fin 8) → ℕ → Op (dims q))
    (unit : ∀ q i, mass (R q i)=1)
    (purity : ∀ q i, overlap (R q i) (R q i) ≤ 1)
    (shift : ∀ q i j, overlap (R q (i+1)) (R q (j+1))=overlap (R q i) (R q j))
    (start : ∀ q k, k<8127 → overlap (R q 0) (R q (k+1)) ≤ 127/16384 ∧
      overlap (R q (k+1)) (R q 0) ≤ 127/16384) : 1024 ≤ ∑ q, dims q := by
  apply Window.eight dims (fun q i => R q i.val) (fun q i => unit q i.val)
  intro q i j
  have h (u v : ℕ) (l : u<8128) (m : v<8128) :
      overlap (R q u) (R q v) ≤ (if u=v then 1 else 127/16384) := by
    induction u generalizing v with
    | zero =>
      cases v with
      | zero => exact purity q 0
      | succ v => exact (start q v (by omega)).1
    | succ u ih =>
      cases v with
      | zero => exact (start q u (by omega)).2
      | succ v =>
        rw [shift]
        simpa using ih v (by omega) (by omega)
  simpa only [Fin.val_inj,overlap] using h i.val j.val i.isLt j.isLt
end
end Terminal
#print axioms Terminal.reading
#print axioms Terminal.parity
#print axioms Terminal.periods
#print axioms Terminal.samples
#print axioms Terminal.initials
#print axioms Terminal.capacity
