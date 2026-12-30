import Bridge
/- This proof uses the actual profile definitions in ForceDictionary.
   The replay constructs its dependency from pinned text, see verify.sh. -/
set_option autoImplicit false
namespace Production
open ObeliskDictionary ObeliskBridge
abbrev Mask (n : Nat) := Fin n → Bool
variable {n : Nat} (D : Fin n → Fin n → Bool)

def run : List (Mask n) → Mask n → Mask n
  | [], x => x
  | a :: w, x => run w (produceProfile D a x)

def checks (l : List (Mask n)) (x : Mask n) :=
  l.all fun v => pairD D v x

theorem zeroRead (q : Mask n) : pairD D q (fun _ => false) = false := by
  have h := pairD_comb_right D q q q true
  simp at h
  exact h

theorem oneStep (a q x : Mask n) :
    pairD D q (produceProfile D a x) =
      (pairD D a x && xor (pairD D q a) (pairD D q x)) := by
  unfold produceProfile
  cases p : pairD D a x with
  | false => exact zeroRead D q
  | true =>
    have h := pairD_comb_right D q a x true
    simp at h
    exact h

theorem charges :
    DictWord.produce.intrinsicChangeCost = 0 ∧
    DictWord.change.intrinsicChangeCost = 1 ∧
    DictWord.turn.intrinsicChangeCost = 0 := by decide

variable (hs : ∀ i j, D i j = D j i)
include hs
theorem transpose (a q x : Mask n) :
    pairD D q (turnProfile D a x) = pairD D (turnProfile D a q) x := by
  rw [turn_eq, turn_eq, pairD_comb_left, pairD_comb_right, pairD_symm D hs q a]
  rw [Bool.and_comm]

theorem back (a b : Mask n) (w : List (Mask n)) (x : Mask n) :
    checks D (b :: w) (produceProfile D a x) =
    (pairD D a x && checks D ((b :: w).map (turnProfile D a)) x) := by
  cases p : pairD D a x with
  | false => simp [checks,oneStep,p]
  | true =>
    have h : produceProfile D a x = turnProfile D a x := by
      simp [produceProfile,turnProfile,p]
      funext i
      exact Bool.xor_comm _ _
    rw [h,Bool.true_and]
    simp only [checks,List.all_map,Function.comp_def,transpose D hs]

theorem unpack (w : List (Mask n)) (q : Mask n) :
    ∃ b l, l.length = w.length ∧
      ∀ x, pairD D q (run D w x) = checks D (b :: l) x := by
  induction w with
  | nil => exact ⟨q, [], rfl, by simp [checks,run]⟩
  | cons a w ih =>
    obtain ⟨b,l,k,h⟩ := ih
    refine ⟨a, (b::l).map (turnProfile D a), by simp [k], ?_⟩
    intro x
    rw [run,h,back D hs]
    simp [checks]

variable (hz : ∀ i, D i i = false)
include hz
theorem pack (k : Nat) (a : Mask n) (l : List (Mask n)) (len : l.length = k) :
    ∃ q w, w.length = k ∧ ∀ x, pairD D q (run D w x) = checks D (a :: l) x := by
  induction k generalizing a l with
  | zero =>
    have h : l = [] := List.length_eq_zero_iff.mp len
    exact ⟨a, [], rfl, by simp [checks,run,h]⟩
  | succ k ih =>
    cases l with
    | nil => contradiction
    | cons b l =>
      obtain ⟨q,w,hw,t⟩ := ih (turnProfile D a b) (l.map (turnProfile D a)) (by simpa using len)
      refine ⟨q,a::w,by simp [hw],?_⟩
      intro x
      rw [run,t,back D hs]
      simp [checks,List.map_map,Function.comp_def,turn_involution D hs hz]

theorem iff_checks (E : Mask n → Prop) (f : Mask n → Bool) (k : Nat) :
    (∃ q w, w.length = k ∧ ∀ x, E x → pairD D q (run D w x) = f x) ↔
    (∃ b l, l.length = k ∧ ∀ x, E x → checks D (b :: l) x = f x) := by
  constructor
  · rintro ⟨q,w,h,wf⟩
    obtain ⟨b,l,k,e⟩ := unpack D hs w q
    exact ⟨b,l,k.trans h,fun x t => (e x).symm.trans (wf x t)⟩
  · rintro ⟨b,l,h,lf⟩
    obtain ⟨q,w,k,e⟩ := pack D hs hz k b l h
    exact ⟨q,w,k,fun x t => (e x).trans (lf x t)⟩
end Production
#print axioms Production.oneStep
#print axioms Production.charges
#print axioms Production.transpose
#print axioms Production.back
#print axioms Production.unpack
#print axioms Production.pack
#print axioms Production.iff_checks
