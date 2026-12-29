import Std

/-! A pass sends a moving firing bit to the right through all
remaining entries. Its left-shifted neighbors keep their old bits.
Output lists parked bits in the order of parking. -/
set_option autoImplicit false
namespace ParticipationSweep

variable {V : Type} (B : V → V → Bool) (T : V → V → V)

def carry (x : V) (r : Bool) : List (V × Bool) → Bool
  | [] => r
  | (y,s)::w => carry x (r ^^ (B x y && s)) w

def triangular : List (V × Bool) → List Bool
  | [] => []
  | (x,r)::w => carry B x r w :: triangular w

theorem carry_iso (f : V → V) (hf : ∀ x y, B (f x) (f y) = B x y)
    (x : V) (r : Bool) (w : List (V × Bool)) :
    carry B (f x) r (w.map (Prod.map f id)) = carry B x r w := by
  induction w generalizing r with
  | nil => rfl
  | cons a w ih =>
    obtain ⟨y,s⟩ := a
    simp only [List.map_cons,Prod.map,id,carry,hf]
    exact ih _

theorem triangular_iso (f : V → V) (hf : ∀ x y, B (f x) (f y) = B x y)
    (w : List (V × Bool)) :
    triangular B (w.map (Prod.map f id)) = triangular B w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    obtain ⟨x,r⟩ := a
    simp only [List.map_cons,Prod.map,id,triangular]
    rw [ih,carry_iso B f hf]

def sweep : Nat → List (V × Bool) → List Bool
  | 0, _ => []
  | _+1, [] => []
  | k+1, (x,r)::w =>
    carry B x r w :: sweep k (w.map (Prod.map (T x) id))

theorem sweep_eq (iso : ∀ a x y, B (T a x) (T a y) = B x y)
    (k : Nat) (w : List (V × Bool)) (len : w.length = k) :
    sweep B T k w = triangular B w := by
  induction k generalizing w with
  | zero => cases w <;> simp_all [sweep,triangular]
  | succ k ih =>
    cases w with
    | nil => rfl
    | cons a w =>
      obtain ⟨x,r⟩ := a
      rw [sweep,triangular,ih _ (by simpa using len),triangular_iso B _ (iso x)]

#print axioms carry_iso
#print axioms triangular_iso
#print axioms sweep_eq

/-- Raw actor comparisons become the firing pattern by adding
the effects of exactly the suffix actors that fired. -/
def firing : List (V × Bool) → List (V × Bool)
  | [] => []
  | (x,r)::w => (x,carry B x r (firing w)) :: firing w

theorem mask (x : V) (r : Bool) (w : List (V × Bool)) :
    carry B x r w = (r ^^ carry B x false w) := by
  induction w generalizing r with
  | nil => cases r <;> rfl
  | cons a w ih =>
    obtain ⟨y,s⟩ := a
    rw [carry,carry,ih,ih (false ^^ (B x y && s))]
    cases r <;> cases B x y <;> cases s <;> cases carry B x false w <;> rfl

theorem unmask (w : List (V × Bool)) :
    triangular B (firing B w) = w.map Prod.snd := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    obtain ⟨x,r⟩ := a
    rw [firing,triangular,ih,mask,mask B x r]
    cases r <;> cases carry B x false (firing B w) <;> rfl

theorem readback (iso : ∀ a x y, B (T a x) (T a y) = B x y)
    (w : List (V × Bool)) :
    sweep B T w.length (firing B w) = w.map Prod.snd := by
  apply Eq.trans (sweep_eq B T iso _ _ ?_) (unmask B w)
  induction w with
  | nil => rfl
  | cons a w ih =>
    obtain ⟨x,r⟩ := a
    rw [firing,List.length_cons,List.length_cons,ih]

#print axioms mask
#print axioms unmask
#print axioms readback
end ParticipationSweep
