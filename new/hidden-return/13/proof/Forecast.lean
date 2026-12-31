import Std
namespace Forecast
-- Any linear recurrence has this implication: two equal prefixes force equal next terms.
theorem continuation {α : Type} (s : Nat → α) (d : Nat)
    (step : ∀ i, (∀ j, j<d → s (i+j)=s j) → s (i+d)=s d)
    (q : Nat) (hq : ∀ j, j<d → s (q+j)=s j)
    (next : ∀ i k, (∀ j, j<d → s (i+j)=s (k+j)) → s (i+d)=s (k+d)) :
    ∀ m, s (q+m)=s m := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases c : m<d
    · exact hq m c
    by_cases e : m=d
    · subst m; exact step q hq
    have u := next (q+(m-d)) (m-d) (by
      intro j hj
      rw [Nat.add_assoc]
      exact ih _ (by omega))
    rw [Nat.add_assoc, Nat.sub_add_cancel (by omega : d ≤ m)] at u; exact u

-- In the lag output it suffices to check one recurrence block, including its predicted last value.
theorem lag {α : Type} (f : Nat → α) (d : Nat) (k : α)
    (forced : ∀ i, (∀ j, j<d → f (i+j)=k) → f (i+d)=k)
    (first : ∀ j, j<d → f j=k) : ∀ m, f m=k := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases c : m<d
    · exact first m c
    have e := forced (m-d) (by
      intro j hj
      exact ih _ (by omega))
    rw [Nat.sub_add_cancel (by omega : d ≤ m)] at e; exact e

-- Same current phase and same stored token must yield the same verdict.
theorem distinguish {α β : Type} (token : α → β) (judge : β → α → Bool)
    (i j : α) (hold : judge (token j) j=true) (move : judge (token i) j=false) :
    token i≠token j := by
  intro h
  rw [h,hold] at move
  contradiction

theorem tag_gap (h m a b : Int) (ha : 0≤a ∧ a<m) (hb : 0≤b ∧ b<m)
    (d : Int) (lo : m≤d) (hi : d≤h-m) :
    b≠a+d ∧ b≠a+d-h := by omega

theorem toggle (a c b : Int) : (-a)*c*(-b)=a*c*b := by grind
theorem lag_mix (a u b v : Int) :
    (a+u)*(b+v)-(a+u)*b-a*(b+v)+a*b=u*v := by grind
#print axioms continuation
#print axioms lag
#print axioms distinguish
#print axioms tag_gap
#print axioms toggle
#print axioms lag_mix
end Forecast
