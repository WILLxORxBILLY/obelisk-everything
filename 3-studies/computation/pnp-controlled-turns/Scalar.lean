import Descent
namespace RecCost
variable {X : Type} {V : Bank X} {k : Nat} {t : Bit X}
-- At fixed x, vary a control vector by d. The bit delta is uniform in the control.
def flat {Z : Type} [Add Z] (f : Bit (X × Z)) (d : Z) :=
  ∃ b : Bool, ∀ x z, f (x,z+d) = (f (x,z) ^^ b)
theorem flatFree {Z : Type} [Add Z] {d : Z} {W : Bank (X × Z)}
    (h : ∀ f ∈ W, flat f d) {a} (ha : Free W a) : flat a d := by
  induction ha with
  | raw p => exact h _ p
  | const b => exact ⟨false,by simp⟩
  | @plus a b _ _ i j =>
    obtain ⟨c,u⟩ := i
    obtain ⟨e,v⟩ := j
    refine ⟨c ^^ e, fun x z => ?_⟩
    simp only [add,u,v]
    generalize a (x,z) = aa
    generalize b (x,z) = bb
    cases aa <;> cases bb <;> cases c <;> cases e <;> decide
variable {Z : Type} [AddCommGroup Z] {W : Bank (X × Z)} {f : Bit (X × Z)}
def invariant (a : Bit (X × Z)) (d : Z) := ∀ x z, a (x,z+d) = a (x,z)
open Classical in
noncomputable def eraseAt (a : Bit (X × Z)) (d : Z) (p : X × Z) :=
  if a p then (p.1,p.2+d) else p
theorem eraseStep (a b : Bit (X × Z)) (ha : Free W a) (d : Z)
    (hw : ∀ g ∈ W, flat g d) (h : ¬invariant a d)
    (r : Build k (insert (cross a b) W) {f}) :
    Build k W {f ∘ eraseAt a d} := by
  obtain ⟨c,hc⟩ := flatFree hw ha
  cases c with
  | false => exact (h (by simpa [invariant] using hc)).elim
  | true =>
    apply pull _ r
    intro g hg
    rcases Set.mem_insert_iff.mp hg with rfl|u
    · have e : cross a b ∘ eraseAt a d = fun _ => false := by
        funext p
        rcases p with ⟨x,z⟩
        cases hy : a (x,z) <;> simp [eraseAt,hy,cross_eq,hc]
      rw [e]
      exact .const false
    · obtain ⟨v,hv⟩ := hw g u
      cases v
      · have e : g ∘ eraseAt a d = g := by
          funext p
          rcases p with ⟨x,z⟩
          cases hy : a (x,z) <;> simp [eraseAt,hy,hv]
        rw [e]
        exact .raw u
      · have e : g ∘ eraseAt a d = add g a := by
          funext p
          rcases p with ⟨x,z⟩
          cases hy : a (x,z) <;> simp [eraseAt,hy,hv,add]
        rw [e]
        exact .plus (.raw u) ha
def separates (f : Bit (X × Z)) (d : Z) :=
  ∀ c : Bool, ∃ x, ∀ z, f (x,z+d) ≠ (f (x,z) ^^ c)
theorem bound (x0 : X) (S : Finset Z)
    (hw : ∀ i ∈ S, ∀ j ∈ S, ∀ g ∈ W, flat g (i-j))
    (hf : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → separates f (i-j))
    (r : Build k W {f}) : S.card ≤ 2^k := by
  classical
  induction k generalizing W f S with
  | zero =>
    rw [pow_zero]
    apply Finset.card_le_one.mpr
    intro i hi j hj
    by_contra h
    obtain ⟨c,u⟩ := flatFree (hw i hi j hj) (r f rfl)
    obtain ⟨x,hx⟩ := hf i hi j hj h c
    exact hx 0 (u x 0)
  | succ k ih =>
    obtain ⟨a,b,ha,hb,rest⟩ := r
    have step (p q : Bit (X × Z)) (hp : Free W p)
        (rr : Build k (insert (cross p q) W) {f})
        (i : Z) (hi : i ∈ S) (j : Z) (hj : j ∈ S)
        (hn : ¬invariant p (i-j)) : S.card ≤ 2^(k+1) := by
      have small (T : Finset Z) (sub : T ⊆ S)
          (eq : ∀ u ∈ T, ∀ v ∈ T, p (x0,u) = p (x0,v)) : T.card ≤ 2^k := by
        apply ih T (fun u hu v hv => hw u (sub hu) v (sub hv)) _
          (eraseStep p q hp (i-j) (hw i hi j hj) hn rr)
        intro u hu v hv ne
        obtain ⟨c,hc⟩ := flatFree (hw u (sub hu) v (sub hv)) hp
        have hvv := hc x0 v
        rw [add_comm v,sub_add_cancel,eq u hu v hv] at hvv
        have ez : c = false := by cases c <;> simp_all only [Bool.xor_true, Bool.eq_not_self]
        subst c
        intro t
        obtain ⟨x,hx⟩ := hf u (sub hu) v (sub hv) ne t
        refine ⟨x,fun z => ?_⟩
        cases h : p (x,z)
        · simpa [eraseAt,hc,h] using hx z
        · simpa [eraseAt,hc,h,add_right_comm z (u-v) (i-j)] using hx (z+(i-j))
      let P : Z → Prop := fun u => p (x0,u) = true
      have h1 := small (S.filter P) (Finset.filter_subset _ _) (by simp [P]; grind)
      have h2 := small (S.filter (fun u => ¬P u)) (Finset.filter_subset _ _) (by simp [P]; grind)
      have h3 := Finset.card_filter_add_card_filter_not (s := S) P
      rw [pow_succ]
      omega
    by_cases h : ∀ i ∈ S, ∀ j ∈ S, invariant a (i-j) ∧ invariant b (i-j)
    · have new : ∀ i ∈ S, ∀ j ∈ S, ∀ g ∈ insert (cross a b) W, flat g (i-j) := by
        intro i hi j hj g hg
        rcases Set.mem_insert_iff.mp hg with rfl|u
        · obtain ⟨aa,bb⟩ := h i hi j hj
          exact ⟨false,fun x z => by simp [cross_eq,aa x z,bb x z]⟩
        · exact hw i hi j hj g u
      have old := ih S new hf rest
      rw [pow_succ]
      omega
    · push Not at h
      obtain ⟨i,hi,j,hj,n⟩ := h
      by_cases ha' : invariant a (i-j)
      · have e : cross a b = cross b a := by funext x; simp [cross_eq,Bool.and_comm]
        rw [e] at rest
        exact step b a hb rest i hi j hj (n ha')
      · exact step a b ha rest i hi j hj ha'
#print axioms bound
end RecCost
