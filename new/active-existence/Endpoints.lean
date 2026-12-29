import Activity
open ObeliskDictionary ObeliskBridge Preservation
namespace Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile

theorem unchanged_if_quiet (r : P n) (w : List (P n))
    (silent : ∀ a ∈ w, B a r = false) : run D r w = r := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [run,turnProfile,ite_eq_right (by simp [silent a List.mem_cons_self])]
    exact ih fun b m => silent b (List.mem_cons_of_mem _ m)

theorem departure (r : P n) (w : List (P n)) (changed : Q D r w ≠ Q D r []) :
    ∃ u a v, w = u ++ a::v ∧ run D r u = r ∧ B a r = true := by
  suffices k : run D r w ≠ r by
    clear changed
    induction w with
    | nil => exact (k rfl).elim
    | cons a w ih =>
      cases e : B a r with
      | true => exact ⟨[],a,w,rfl,rfl,e⟩
      | false =>
        have t : T a r = r := by simp [turnProfile,e]
        rw [run,t] at k
        obtain ⟨u,b,v,l,s,q⟩ := ih k
        exact ⟨a::u,b,v,by rw [l];rfl,by rw [run,t,s],q⟩
  intro e
  apply changed
  funext t
  rw [Q,Q,append,e,List.nil_append]

include sym diag
theorem moved {a x : P n} (h : B a x = true) :
    Active D (T a x) ∧ B a (T a x) = true ∧ T a (T a x) = x := by
  have hit : B a (T a x) = true := by rw [shift,pairD_self D sym diag,h];rfl
  refine ⟨⟨a,(pairD_symm D sym _ _).trans hit⟩,hit,?_⟩
  rw [turnProfile,ite_eq_left hit,turnProfile,ite_eq_left h,comm (x +ₒ a) a,comm x a,cancel]

theorem first {r p : P n} (hp : Active D p) (a : P n) :
    (∃ t, Positive D r (a::t) ∧ run D r (a::t) = p) ↔ B a r = true := by
  constructor
  · exact fun ⟨_,l,_⟩ => l.1
  · intro h
    obtain ⟨w,_,l,e⟩ := prepare D sym diag (moved D sym diag h).1 hp
    exact ⟨w,⟨h,l⟩,e⟩

theorem last {r p : P n} (hr : Active D r) (a : P n) :
    (∃ t, Positive D r (t ++ [a]) ∧ run D r (t ++ [a]) = p) ↔ B a p = true := by
  constructor
  · rintro ⟨t,l,rfl⟩
    rw [positive_append] at l
    rw [append]
    exact (moved D sym diag (x:=run D r t) (a:=a) l.2.1).2.1
  · intro h
    obtain ⟨hy,l,e⟩ := moved D sym diag h
    obtain ⟨w,_,g,k⟩ := prepare D sym diag hr hy
    exact ⟨w,(positive_append D _ _ _).mpr ⟨g,by rw [k];exact ⟨l,trivial⟩⟩,by rw [append,k];exact e⟩
end Activity
#print axioms Activity.unchanged_if_quiet
#print axioms Activity.departure
#print axioms Activity.moved
#print axioms Activity.first
#print axioms Activity.last
