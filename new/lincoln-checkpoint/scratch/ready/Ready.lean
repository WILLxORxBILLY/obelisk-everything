import Which
namespace Ready
open Which
open Finite (Item)
open Past (mean2 add2 oth)
/-- F22's demand, for acts that are ready in both worlds: the comparison has not been done yet (step 93: each comparison once). -/
def IsStateReady {R : Type} (r : List Item → R) : Prop := ∀ S S', World S → World S' → r S = r S' → ∀ u v, u ∈ S → v ∈ S → u ∈ S' → v ∈ S' → oth u v = true → Item.made u v ∉ S → Item.made u v ∉ S' → r (put S (.made u v)) = r (put S' (.made u v))
theorem count_put_new (S : List Item) (w : Item) (n : w ∉ S) (m : Bool × Bool) : count (put S w) m = count S m + (if (mean2 w == m) then 1 else 0) := by
  unfold put count; rw [if_neg n, List.countP_append]; simp [List.countP_cons]
/-- **With acts that are ready, the counts carry over.** So `count_no_state` rests on acts that repeat a comparison already done. -/
theorem count_is_state_ready : IsStateReady count := fun S S' _ _ h u v _ _ _ _ _ n n' => by
  funext m; rw [count_put_new _ _ n, count_put_new _ _ n', congrFun h m]
end Ready
#print axioms Ready.count_is_state_ready
