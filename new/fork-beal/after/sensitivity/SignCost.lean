import Fibre
import Bound

namespace Passage.Promise.Fibre
open Matrix ForkBeal
open scoped Classical
set_option autoImplicit false
variable {d w s : Nat}

def sumBits (x y : Word d) : Word d := fun i => x i ^^ y i

theorem sum_zero (x y : Word d) : sumBits x y = nilWord d ↔ x = y := by
  constructor
  · intro h
    funext i
    have q : (x i ^^ y i) = false := congrFun h i
    cases a : x i <;> cases b : y i <;> simp_all
  · rintro rfl
    funext i
    simp [sumBits,nilWord]

theorem delta_rank (f : Word d → K)
    (hf : ∀ a, f a = (if a = nilWord d then 1 else 0)) :
    (tr sumBits f).rank = 2^d := by
  have h : tr sumBits f = 1 := by
    ext x y
    simp only [tr,Matrix.of_apply,hf,sum_zero,Matrix.one_apply]
  rw [h,Matrix.rank_one]
  simp [Word]

/-- Any free decoder of a shared record computing the restricted
    acceptance bit, including a certificate held constant. -/
theorem budget {B : Bank (Word d)} {O : Fin w → Wire (Word d)}
    (raw : ∀ a, B a → affineAt sumBits (nilWord d) a)
    (prog : Can B s O) (readout : Word w → K)
    (spec : ∀ a, decode readout O a = (if a = nilWord d then 1 else 0)) :
    d ≤ w + s := by
  have h := translationBound readout raw prog
  rw [delta_rank _ spec, Fintype.card_fin] at h
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h

#print axioms sum_zero
#print axioms delta_rank
#print axioms budget
end Passage.Promise.Fibre
