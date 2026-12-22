import Three

/-! Two first preparations that merge as futures force two extra raw states.
No restriction on all the other histories, no return or symmetry premise. -/
namespace ChangeQuestion.Price
open Return Record Layer
set_option autoImplicit false
abbrev Q := Fin 3
abbrev Six := Option (Option (Option Q))

variable {S : Type} {M : Machine Q S} {s : S} {i j k : Q}

theorem split {p t : S} (eq : Same M p t) (q : Q) (ne : M.answer q p ≠ M.answer q t) :
    M.step q p ≠ M.step q t := by
  intro e
  have f : diff M p q q = diff M t q q := eq [q,q] [] q q [] rfl
  rw [diff,diff,e] at f
  exact ne (Bool.xor_left_inj.mp f)

variable (d : Data M s) (a : i ≠ j) (b : j ≠ k) (c : i ≠ k)
    (eq : Same M (one M s i) (one M s j))
include d a b c eq

theorem new_cross : Fresh M s (two M s i k) := by
  rcases alternative d c b.symm a with f|e
  · exact f
  have h : diff M (one M s i) k i = diff M (one M s j) k i := eq [k,i] [] k i [] rfl
  rw [(d.cycle j k i b c.symm a.symm).2.1] at h
  have left := (trace d c b.symm a).1
  have right := (trace d c b.symm a).2.1
  change xor (M.answer k (one M s i)) (M.answer i (two M s i k)) = true at h
  rw [left,e,(trace d a.symm c b).1] at h
  rw [e,self_answer d] at right
  rw [right,Bool.xor_self] at h
  contradiction

theorem only_k {p : S} (same : Same M p (two M s j i)) :
    Fresh M s p ∨ p = one M s k := by
  by_cases ke : p = one M s k
  · exact Or.inr ke
  have cover : ∀ i j k : Q, i ≠ j → j ≠ k → i ≠ k → ∀ r, r=i ∨ r=j ∨ r=k := by decide
  left
  rintro (_|r) he
  · change p = s at he; exact Three.second d a.symm (he ▸ same)
  change p = one M s r at he
  have f : Same M (one M s r) (two M s j i) := he ▸ same
  rcases cover i j k a b c r with h|h|h
  · exact Three.apart d a.symm (h ▸ f)
  · exact Three.apart d a.symm (same_trans M eq (h ▸ f))
  · exact ke (h ▸ he)

def Extra (M : Machine Q S) (s : S) :=
  ∃ p t, Fresh M s p ∧ Fresh M s t ∧ p ≠ t ∧
     (∃ i j, p = two M s i j) ∧ (∃ i j, t = two M s i j)

theorem two_new : Extra M s := by
  have f := new_cross d a b c eq
  by_cases e : M.answer i s = M.answer j s
  · have ne : two M s i i ≠ two M s j i := by
      apply split eq
      rw [self_answer d,e,(trace d a.symm c b).1]
      cases M.answer j s <;> decide
    have g : Same M (two M s i i) (two M s j i) := stable M eq [i]
    have h := Three.apart d c
    rcases only_k d a b c eq g with u|u
    · rcases only_k d a b c eq (same_refl M _) with v|v
      · exact ⟨_,_,u,v,ne,⟨i,i,rfl⟩,⟨j,i,rfl⟩⟩
      · refine ⟨_,_,f,u,?_,⟨i,k,rfl⟩,⟨i,i,rfl⟩⟩
        intro t
        rw [← t,v] at g
        exact h (same_symm M g)
    · have v : Fresh M s (two M s j i) :=
        (only_k d a b c eq (same_refl M _)).resolve_right (fun z => ne (u.trans z.symm))
      refine ⟨_,_,f,v,?_,⟨i,k,rfl⟩,⟨j,i,rfl⟩⟩
      intro t
      rw [u,← t] at g
      exact h g
  · have v := new_cross d a.symm c b (same_symm M eq)
    refine ⟨_,_,f,v,?_,⟨i,k,rfl⟩,⟨j,k,rfl⟩⟩
    apply split eq
    rw [(trace d c b.symm a).1,(trace d b c.symm a.symm).1]
    simp [e]

omit a b c eq in
theorem six (ex : Extra M s) : ∃ f : Six → S, Fifth.Fits M s f := by
  obtain ⟨p,t,h,g,ne,⟨l,r,pe⟩,⟨u,v,te⟩⟩ := ex
  let f : Six → S := fun a => a.elim p (fun b => b.elim t (start M s))
  refine ⟨f,?_,?_⟩
  · rintro (_|(_|x)) (_|(_|y)) e
    · rfl
    · exact (ne e).elim
    · exact (h y e).elim
    · exact (ne e.symm).elim
    · rfl
    · exact (g y e).elim
    · exact (h x e.symm).elim
    · exact (g x e.symm).elim
    · exact congrArg some (congrArg some ((Fifth.at_least_four d).1 e))
  · rintro (_|(_|x))
    · exact ⟨[l,r],pe.symm⟩
    · exact ⟨[u,v],te.symm⟩
    · exact (Fifth.at_least_four d).2 x

omit a b c eq in
theorem price (h : Three.AtMost M s) : ∃ f : Six → S, Fifth.Fits M s f := by
  obtain ⟨_,_,_,x,y,z,e⟩ := Three.ordered_collision d h
  exact six d (two_new d x y z e)

end ChangeQuestion.Price
#print axioms ChangeQuestion.Price.split
#print axioms ChangeQuestion.Price.new_cross
#print axioms ChangeQuestion.Price.only_k
#print axioms ChangeQuestion.Price.two_new
#print axioms ChangeQuestion.Price.six
#print axioms ChangeQuestion.Price.price
