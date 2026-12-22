import Coordinates
import Separation

namespace Anonymous
open PortPairs PortPairs.Line PortChoice Obelisk.One
noncomputable section

theorem missing (x : Pt) (xn : x ≠ some 0) (a b : ℚ) :
    ∃ r : ℚ, r ≠ 0 ∧ r ≠ a ∧ r ≠ b ∧
      (x = none ∨ x = some a ∨ x = some b ∨ x = some r) := by
  obtain ⟨u,n⟩ := Finset.exists_notMem ({0,a,b} : Finset ℚ)
  simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at n
  cases x with
  | none => exact ⟨u,n.1,n.2.1,n.2.2,.inl rfl⟩
  | some x =>
    by_cases e : x = a ∨ x = b
    · exact ⟨u,n.1,n.2.1,n.2.2,by grind⟩
    · exact ⟨x,fun h => xn (congrArg _ h),(not_or.mp e).1,(not_or.mp e).2,.inr (.inr (.inr rfl))⟩

theorem chart_test (x y z q : Pt) (ix : x ≠ none)
    (nx : x ≠ some 0) (ny : y ≠ some 0) (nz : z ≠ some 0) (nq : q ≠ some 0) :
    ∃ t s', t ≠ s' ∧ Cross t s' none x ∧ Cross t s' y z ∧ ¬ Cross t s' (some 0) q := by
  obtain ⟨a,rfl⟩ : ∃ a, x = some a := by cases x <;> simp_all
  have an : a ≠ 0 := fun e => nx (congrArg _ e)
  obtain ⟨b,bn,ba,_,yb⟩ := missing y ny a a
  obtain ⟨c,cn,ca,cb,zc⟩ := missing z nz a b
  obtain ⟨t,r,tr,g,bad⟩ := test_exists an bn cn ba.symm ca.symm cb.symm q nq
  have inf : NS (factor none t r) := ⟨1,one_ne_zero,by norm_num [factor,d]⟩
  have fa : NS (factor (some a) t r) := g a (.inl rfl)
  have fb : NS (factor (some b) t r) := g b (.inr (.inl rfl))
  have fc : NS (factor (some c) t r) := g c (.inr (.inr rfl))
  have fy : NS (factor y t r) := by rcases yb with rfl|rfl|rfl|rfl <;> assumption
  have fz : NS (factor z t r) := by rcases zc with rfl|rfl|rfl|rfl <;> assumption
  exact ⟨some t,some r,by simpa using tr,ns_mul inf fa,ns_mul fy fz,
    by simpa only [Cross,d,sub_zero,factor] using bad⟩

theorem rational_exposes : exposes table := by
  intro x y z _ _ _ p zp xp yp
  obtain ⟨a,b,ab,eq⟩ := x.property
  have hx : x = pair table ab := Subtype.ext eq
  subst x
  obtain ⟨c,d,cd,eq'⟩ := y.property
  have hy : y = pair table cd := Subtype.ext eq'
  subst y
  obtain ⟨q,pq,rfl⟩ := rebase rational_model space z zp
  rw [Ne,fixed rational_model space] at xp yp
  obtain ⟨f,h,fa,fp⟩ := coordinates (Ne.symm (not_or.mp xp).1)
  have zero {e : Pt} (ne : p ≠ e) : f e ≠ some 0 := fp ▸ f.injective.ne ne.symm
  have inf : f b ≠ none := fa ▸ f.injective.ne ab.symm
  obtain ⟨t,r,tr,i,j,k⟩ := chart_test (f b) (f c) (f d) (f q) inf
    (zero (not_or.mp xp).2) (zero (not_or.mp yp).1) (zero (not_or.mp yp).2) (zero pq)
  obtain ⟨u,rfl⟩ := f.surjective t
  obtain ⟨v,rfl⟩ := f.surjective r
  have uv : u ≠ v := fun e => tr (congrArg _ e)
  refine ⟨pair table uv,?_,?_,?_⟩
  · rw [square_test uv ab,← h.2,fa]; exact i
  · rw [square_test uv cd,← h.2]; exact j
  · rw [square_test uv pq,← h.2,fp]; exact k

theorem anonymous_line :
    touch (OrderFree (H := table)) = agrees table ∧
    ∃ i : Pt ≃ Ports (touch (OrderFree (H := table))),
      (∀ p x, (i p).val x ↔ x.val p = p) ∧
      ∀ a b c, decode OrderFree (i a) (i b) (i c) = i (s table a b c) :=
  full_reconstruction rational_model space rational_cycles rational_exposes
end
end Anonymous
-- AUDIT
#print axioms Anonymous.missing
#print axioms Anonymous.chart_test
#print axioms Anonymous.rational_exposes
#print axioms Anonymous.anonymous_line
