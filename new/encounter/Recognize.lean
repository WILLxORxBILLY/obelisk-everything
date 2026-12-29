import FirstOutside
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity
namespace Encounter
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S K : P n → Prop} {x y a z : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)

-- Equal comparison data to some member of S, possibly a different profile.
def Fits (S : P n → Prop) (y : P n) := ∃ u, S u ∧ Agree D S u y

theorem member_fits (h : S a) : Fits D S a := ⟨a,h,fun _ _ => rfl⟩

theorem fits_pool (s : Pool D S) : Pool D (Fits D S) := by
  constructor
  · intro u h
    exact ⟨Z,zero_mem D s,fun r _ => by rw [zero_read,h]⟩
  · rintro a b ⟨u,p,e⟩ ⟨v,q,f⟩
    exact ⟨u +ₒ v,s.add _ _ p q,fun r m => by rw [Routing.addR,Routing.addR,e r m,f r m]⟩

include sym
-- Adapt Ledger.separate to every subspace of comparison rows.
theorem eliminate (s : Pool D S) (xs : List (P n)) (inside : ∀ w ∈ xs, S w)
    (miss : ¬ S a) : ∃ z, B a z = true ∧ ∀ w ∈ xs, B w z = false := by
  induction xs generalizing a with
  | nil =>
    have ne : ¬ ∀ z, B z a = false := fun h => miss (s.null a h)
    obtain ⟨z,e⟩ := Classical.not_forall.mp ne
    rw [pairD_symm D sym z a] at e
    exact ⟨z,by cases i : B a z <;> simp [i] at e ⊢,by simp⟩
  | cons w t ih =>
    have i := inside w List.mem_cons_self
    have j : ∀ y ∈ t, S y := fun _ l => inside _ (List.mem_cons_of_mem _ l)
    have m : ¬ S (w +ₒ a) := fun h => miss ((back D s i).mp h)
    obtain ⟨r,p,g⟩ := ih j miss
    obtain ⟨u,q,f⟩ := ih j m
    rw [Routing.add] at q
    cases l : B w r with
    | false => exact ⟨r,p,by simpa using And.intro l g⟩
    | true =>
      cases v : B w u with
      | false => exact ⟨u,by simpa [v] using q,by simpa using And.intro v f⟩
      | true =>
        have e : B a u = false := by simpa [v] using q
        refine ⟨r +ₒ u,by rw [Routing.addR,p,e];rfl,?_⟩
        intro b z
        rcases List.mem_cons.mp z with rfl|z
        · rw [Routing.addR,l,v];rfl
        · rw [Routing.addR,g _ z,f _ z];rfl

theorem separate (s : Pool D S) :
    ¬ S a ↔ ∃ z, QuietOn D S z ∧ B a z = true := by
  classical
  constructor
  · intro h
    obtain ⟨xs,all⟩ := all_profiles n
    obtain ⟨z,e,p⟩ := eliminate D sym s (xs.filter (fun v => decide (S v)))
      (fun _ m => of_decide_eq_true (List.mem_filter.mp m).2) h
    exact ⟨z,fun v m => p _ (List.mem_filter.mpr ⟨all v,decide_eq_true m⟩),e⟩
  · rintro ⟨z,m,h⟩ j
    rw [m _ j] at h
    contradiction

-- Recognition of novelty requires exactly a witness in the radical.
theorem recognized (s : Pool D S) :
    ¬ Fits D S y ↔ ∃ r, Rad D S r ∧ B r y = true := by
  constructor
  · intro h
    obtain ⟨r,m,b⟩ := (separate D sym (fits_pool D s)).mp h
    have v : S r := by
      apply Classical.byContradiction
      intro l
      obtain ⟨w,k,j⟩ := (separate D sym s).mp l
      have f : Fits D S w := ⟨Z,zero_mem D s,fun u t => by rw [zero_read,k u t]⟩
      rw [pairD_symm D sym r w,m w f] at j
      contradiction
    exact ⟨r,⟨v,fun u t => m u (member_fits D t)⟩,by rw [pairD_symm D sym r y,b]⟩
  · rintro ⟨r,⟨l,k⟩,j⟩ ⟨u,p,e⟩
    rw [← e r l,pairD_symm D sym r u,k u p] at j
    contradiction

include diag
-- If the new partner has an old comparison twin, their difference
-- is active in the ambient dictionary and silent even to the new partner.
theorem residual (s : Pool D S) (o : ¬ S y) (m : S a) (e : Agree D S a y) :
    ¬ S (a +ₒ y) ∧ Active D (a +ₒ y) ∧ QuietOn D S (a +ₒ y) ∧
    B y (a +ₒ y) = false ∧ Internal D S a y := by
  have g : ¬ S (a +ₒ y) := fun j => o ((back D s m).mp j)
  obtain ⟨z,_,p⟩ := (separate D sym s).mp g
  refine ⟨g,⟨z,p⟩,(difference D).mp e,?_,(internal_iff D sym diag).mpr e⟩
  rw [Routing.addR,pairD_symm D sym y a,← e a m,pairD_self D sym diag,pairD_self D sym diag]
  rfl

-- A successful contact and its retained product cannot distinguish
-- the two candidate partners even under arbitrary internal comparison terms.
theorem retained (h : S x) (e : Agree D S a y) :
    SelfView.SameView D Z S a (produceProfile D x a) y (produceProfile D x y) := by
  have u := (internal_iff D sym diag).mpr e
  exact SelfView.future D sym diag Z S u .first (.produce (.mark h) .first)

end Encounter
#print axioms Encounter.member_fits
#print axioms Encounter.fits_pool
#print axioms Encounter.eliminate
#print axioms Encounter.separate
#print axioms Encounter.recognized
#print axioms Encounter.residual
#print axioms Encounter.retained
