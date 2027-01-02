import Std
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace Residual
abbrev S := Fin 6
abbrev Alphabet := Fin 4
abbrev Act := Fin 3
def act (a : Act) (s : S) : S :=
 if a = 0 then ⟨(s.val+3)%6,by omega⟩ else if a = 1 then ⟨s.val%3,by omega⟩
 else if s.val < 3 then 1 else 4
def answer (s : S) := decide (s.val = 1 ∨ s.val = 5)
def run : List Act → S → S
 | [],s => s
 | a::w,s => run w (act a s)
def ok (l : Alphabet) (w : List Act) := ∀ a ∈ w, a.val < l.val
def same (l : Alphabet) (s t : S) := ∀ w, ok l w → answer (run w s) = answer (run w t)
def codes : List (List Nat) := [[0, 1, 0, 0, 0, 1], [0, 1, 2, 0, 2, 1], [0, 1, 2, 0, 3, 4], [0, 1, 2, 3, 4, 5]]
def code (l : Alphabet) (s : S) := (codes.getD l.val []).getD s.val 99
theorem current : ∀ l s t, code l s = code l t → answer s = answer t := by decide +kernel
theorem step : ∀ l s t (a : Act), a.val < l.val → code l s = code l t →
    code l (act a s) = code l (act a t) := by decide +kernel
def short (l : Alphabet) (s t : S) :=
 answer s = answer t ∧
 (0 < l.val → answer (act 0 s) = answer (act 0 t)) ∧
 (1 < l.val → answer (act 1 s) = answer (act 1 t)) ∧
 (2 < l.val → answer (act 2 s) = answer (act 2 t))
theorem separate : ∀ l s t, short l s t → code l s = code l t := by
  unfold short
  decide +kernel

theorem characterization (l : Alphabet) (s t : S) : same l s t ↔ code l s = code l t := by
  constructor
  · intro h
    apply separate
    have one (a : Act) (ha : a.val < l.val) : answer (act a s) = answer (act a t) := by
      apply h [a]
      simpa [ok] using ha
    exact ⟨h [] (by simp [ok]),one 0,one 1,one 2⟩
  · intro e w hw
    induction w generalizing s t with
    | nil => exact current l s t e
    | cons a w ih =>
      apply ih (act a s) (act a t) (step l s t a (hw a (by simp)) e)
      exact fun b h => hw b (by simp [h])
def count (l : Alphabet) := [2,3,5,6].getD l.val 0
theorem range : ∀ l, (∀ s, code l s < count l) ∧
    (∀ i : S, i.val < count l → ∃ s, code l s = i.val) := by decide +kernel
theorem least {R : Type} (l : Alphabet) (record : S → R)
    (valid : ∀ s t, record s = record t → same l s t) :
    ∃ f : Fin (count l) → R, ∀ i j, f i = f j → i = j := by
  have bd : ∀ l, count l ≤ 6 := by decide +kernel
  have hit (i : Fin (count l)) : ∃ s, code l s = i.val :=
    (range l).2 ⟨i.val,Nat.lt_of_lt_of_le i.isLt (bd l)⟩ i.isLt
  let rep := fun i => Classical.choose (hit i)
  refine ⟨fun i => record (rep i), ?_⟩
  intro i j e
  apply Fin.ext
  exact (Classical.choose_spec (hit i)).symm.trans
    (((characterization l _ _).mp (valid (rep i) (rep j) e)).trans (Classical.choose_spec (hit j)))
#print axioms characterization
#print axioms range
#print axioms least
end Residual

namespace Residual
-- Affine reads are built from the three supplied flags and the unit by XOR.
def u (i : S) := decide (i.val % 3 = 1)
def v (i : S) := decide (i.val % 3 = 2)
def s (i : S) := decide (3 ≤ i.val)
inductive Free : (S → Bool) → Prop where
  | one : Free (fun _ => true)
  | left : Free u
  | right : Free v
  | setting : Free s
  | other {f g : S → Bool} : Free f → Free g → Free (fun i => xor (f i) (g i))
def repair (i : S) := s i && xor (u i) (v i)
theorem shared : ∀ i, answer i = xor (u i) (repair i) := by decide +kernel
theorem rectangle {f : S → Bool} (h : Free f) :
    xor (f 0) (f 3) = xor (f 1) (f 4) := by
  induction h with
  | one | left | right | setting => decide +kernel
  | other a b ha hb =>
    have swap : ∀ a b c d : Bool, xor (xor a b) (xor c d) =
      xor (xor a c) (xor b d) := by decide +kernel
    dsimp only
    rw [swap,ha,hb]
    exact (swap _ _ _ _).symm
theorem price {I : Type} (F : I → S → Bool) (h : ∀ k, Free (F k))
    (l : Alphabet) (hl : l.val < 3)
    (correct : ∀ a b, (∀ k, F k a = F k b) ↔ code l a = code l b) : False := by
  have agree : ∀ x : Alphabet, x.val < 3 → code x 0 = code x 3 ∧ code x 1 ≠ code x 4 := by
    decide +kernel
  obtain ⟨h03,h14⟩ := agree l hl
  apply h14
  apply (correct 1 4).mp
  intro i
  have hr := rectangle (h i)
  rw [(correct 0 3).mpr h03 i] at hr
  simpa using hr.symm

def panel (i : S) := (xor (u i) (v i),xor (u i) (s i))
theorem panelLaw : (∀ i : S, answer i = ((panel i).1 && (panel i).2)) ∧
    (∀ i j, panel i = panel j → code 1 i = code 1 j) ∧
    panel 0 ≠ panel 3 ∧ code 1 0 = code 1 3 := by decide +kernel
#print axioms shared
#print axioms rectangle
#print axioms price
#print axioms panelLaw
end Residual
