import GroupCross
import Future

/-! For the same right lift, sign discrepancy survives every common suffix. -/
namespace GroupCross
open ObeliskDictionary SignedWord
set_option autoImplicit false
variable {n : Nat}

theorem turn_shift (a x : SignedWord n) (b : Bool) :
    R a (shift b x) = shift b (R a x) := by
  cases b
  · rfl
  have e : B (shift true x) a = B x a := rfl
  unfold R
  rw [e]
  split
  · exact (SignedWord.mk.injEq ..).mpr ⟨rfl,rfl,
      Fin.ext ((show ∀ p q : Fin 4, ∀ d : Bool,
        (((p.val + 2) % 4 + q.val + (if d then 2 else 0)) % 4) =
          ((p.val + q.val + (if d then 2 else 0)) % 4 + 2) % 4
        by decide) x.phase a.phase (dotBits x.z a.x))⟩
  · rfl

theorem run_shift (t : List (SignedWord n)) (x : SignedWord n) (b : Bool) :
    Future.run R t (shift b x) = shift b (Future.run R t x) := by
  induction t generalizing x with
  | nil => rfl
  | cons a t ih =>
    change Future.run R t (R a (shift b x)) = shift b (Future.run R t (R a x))
    rw [turn_shift,ih]

theorem after (a x y : SignedWord n) (t : List (SignedWord n)) :
    (Future.row R signBit (lhs a x y) t ^^ Future.row R signBit (rhs a x y) t) =
      defect a x y := by
  unfold Future.row
  rw [crossed,run_shift,shift_sign]
  exact (show ∀ p q : Bool, (p ^^ (p ^^ q)) = q by decide) _ _

theorem sign_iff (a x y : SignedWord n) :
    Future.Same R signBit (lhs a x y) (rhs a x y) ↔ defect a x y = false := by
  constructor
  · intro h
    rw [← after a x y [],h [],Bool.xor_self]
  · intro h
    rw [(agrees a x y).mpr h]
    exact fun _ => rfl

theorem all_sign_iff (a : SignedWord n) :
    (∀ x y, Future.Same R signBit (lhs a x y) (rhs a x y)) ↔
      (∀ x, mul x a = mul a x) ∨ mul a a = shift true (one n) := by
  rw [← criterion]
  simp only [Carries,agrees,sign_iff]

/-- Even on a restricted menu, only one positive input and its product
are needed for each nonsilent actor. The empty continuation suffices. -/
theorem bank (W : SignedWord n → Prop)
    (closed : ∀ x a, W x → W a → B x a = true → W (mul x a)) :
    (∀ a x y, W a → W x → W y →
      signBit (lhs a x y) = signBit (rhs a x y)) ↔
      ∀ a x, W a → W x → B x a = true → squareBit a = true := by
  constructor
  · intro tests a x ha hx active
    have h := readout a x (mul x a)
    rw [tests a x _ ha hx (closed x a hx ha active),Bool.xor_self,witness a x active] at h
    cases p : squareBit a <;> simp [p] at *
  · intro sq a x y ha hx _
    have h : defect a x y = false := by
      cases p : B x a with
      | false => simp [defect,p]
      | true => simp [defect,sq a x ha hx p]
    rw [(agrees _ _ _).mpr h]

theorem all_suffix_bank (W : SignedWord n → Prop)
    (closed : ∀ x a, W x → W a → B x a = true → W (mul x a)) :
    (∀ a x y, W a → W x → W y → Future.Same R signBit (lhs a x y) (rhs a x y)) ↔
      ∀ a x, W a → W x → B x a = true → squareBit a = true := by
  constructor
  · intro h
    exact (bank W closed).mp fun a x y ha hx hy => h a x y ha hx hy []
  · intro h a x y ha hx hy
    apply (sign_iff _ _ _).mpr
    rw [← readout,(bank W closed).mpr h a x y ha hx hy,Bool.xor_self]

#print axioms bank
#print axioms all_suffix_bank
#print axioms turn_shift
#print axioms run_shift
#print axioms after
#print axioms sign_iff
#print axioms all_sign_iff
end GroupCross
