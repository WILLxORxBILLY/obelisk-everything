import EndTable
import WithoutRenaming

/-! No action on axis names. Compare endpoints of prescribed finite
experiments. The target is the kind of experiment, not the hidden sign. -/
namespace TwistStudy.Memory.Return
open Circuit
set_option maxHeartbeats 6000000
def Reads {X Y Z : Type} (r : X → Y) (k : X → Z) :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x,x,rfl⟩ = k x
theorem fibres {X Y Z : Type} (r : X → Y) (k : X → Z) :
    Reads r k ↔ ∀ x y, r x = r y → k x = k y :=
  Obelisk.recovery_iff_constant_on_fibres r k

-- A tag sufficient alongside r must separate every collision across targets.
theorem repair {X Y Z U : Type} (r : X → Y) (k : X → Z) (tag : X → U) :
    Reads (fun x => (r x,tag x)) k ↔ ∀ x y, r x = r y → k x ≠ k y → tag x ≠ tag y := by
  rw [fibres]; simp only [Prod.mk.injEq]; grind

def odd (i : V) : E := ⟨4+i.val,by omega⟩
abbrev Trial := Bool × V
def after (t : Bool) (start : E) (w : Trial) :=
  if w.1 then prod t (odd w.2) (prod t (odd w.2) start) else start
def Round (t : Bool) := ∀ start, Reads (after t start) Prod.fst

theorem squares : ∀ i, D (odd i) (odd i) = 0 ∧ H (odd i) (odd i) = 2 := by decide
theorem collision : ∀ p i, after false p (true,i) = after false p (false,i) ∧
    after true p (true,i) = H 2 p ∧ H 2 p ≠ p := by decide +kernel

theorem round_iff (t : Bool) : Round t ↔ t = true := by
  constructor
  · intro h
    cases t
    · have bad := (fibres _ _).mp (h 0) (true,0) (false,0) (collision 0 0).1
      contradiction
    · rfl
  · rintro rfl p
    rw [fibres]
    rintro ⟨b,i⟩ ⟨c,j⟩
    exact (by decide +kernel : ∀ p b i c j, after true p (b,i) = after true p (c,j) → b = c) p b i c j

theorem least_bit (p : E) :
    Reads (fun w => (after false p w,w.1)) Prod.fst ∧
    ∀ (U : Type) (tag : Trial → U), Reads (fun w => (after false p w,tag w)) Prod.fst →
      ∀ i j, tag (false,i) ≠ tag (true,j) := by
  refine ⟨(repair _ _ _).mpr (fun _ _ _ ne => ne),?_⟩
  intro U tag h i j
  exact (repair _ _ _).mp h _ _ (collision p j).1.symm (by change false ≠ true; decide)

-- Slots 0,1 are ABC,BAC. Slots 2,3,4 are AA,BB,CC.
def tri (i : Fin 5) := decide (i.val < 2)
def panel {X : Type} (u v a b c : X) (i : Fin 5) :=
  match i with
  | 0 => u | 1 => v | 2 => a | 3 => b | 4 => c
def Apart {X : Type} (u v a b c : X) :=
  (a ≠ u ∧ a ≠ v) ∧ (b ≠ u ∧ b ≠ v) ∧ (c ≠ u ∧ c ≠ v)

theorem panel_iff {X : Type} (u v a b c : X) :
    Reads (panel u v a b c) tri ↔ Apart u v a b c := by
  rw [fibres]
  constructor
  · intro h
    exact ⟨⟨fun e => (by decide : tri 2 ≠ tri 0) (h 2 0 e),
      fun e => (by decide : tri 2 ≠ tri 1) (h 2 1 e)⟩,
      ⟨fun e => (by decide : tri 3 ≠ tri 0) (h 3 0 e),
      fun e => (by decide : tri 3 ≠ tri 1) (h 3 1 e)⟩,
      ⟨fun e => (by decide : tri 4 ≠ tri 0) (h 4 0 e),
      fun e => (by decide : tri 4 ≠ tri 1) (h 4 1 e)⟩⟩
  · intro h i j
    have cases5 : ∀ n : Fin 5, n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by decide
    have hi := cases5 i
    have hj := cases5 j
    unfold Apart at h
    rcases hi with rfl|rfl|rfl|rfl|rfl <;> rcases hj with rfl|rfl|rfl|rfl|rfl <;>
      simp [tri,panel] <;> grind

open WithoutRenaming in
theorem rival :
    let r := panel (mul (mul A WithoutRenaming.B) C) (mul (mul WithoutRenaming.B A) C) (mul A A) (mul WithoutRenaming.B WithoutRenaming.B) (mul C C)
    ¬ Reads r tri ∧ Reads (fun i => (r i,tri i)) tri ∧
    ∀ (U : Type) (tag : Fin 5 → U), Reads (fun i => (r i,tag i)) tri → tag 0 ≠ tag 3 := by
  intro r
  have bad : r 0 = r 3 := WithoutRenaming.collision.1
  exact ⟨fun h => (by decide : tri 0 ≠ tri 3) ((fibres _ _).mp h 0 3 bad),
    (repair _ _ _).mpr (fun _ _ _ ne => ne),
    fun _ _ h => (repair _ _ _).mp h 0 3 bad (by decide)⟩

#print axioms repair
#print axioms round_iff
#print axioms least_bit
#print axioms panel_iff
#print axioms rival
end TwistStudy.Memory.Return
