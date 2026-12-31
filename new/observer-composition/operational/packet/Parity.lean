import Std
/- Elementary parity, independent of labels and cardinality. -/
namespace Packet
set_option autoImplicit false
variable {A : Type} [DecidableEq A]
def swap (a b x : A) := if x = a then b else if x = b then a else x

theorem twice (a b x : A) : swap a b (swap a b x) = x := by
  unfold swap
  grind

theorem sym (a b x : A) : swap a b x = swap b a x := by
  unfold swap
  grind

inductive Steps : Nat → (A → A) → Prop where
 | start : Steps 0 id
 | next {n : Nat} {f : A → A} (w : Steps n f) (a b : A) (ne : a ≠ b) :
    Steps (n+1) (swap a b ∘ f)

variable {n m : Nat} {f g : A → A}

theorem Steps.follow (u : Steps n f) (v : Steps m g) : Steps (n+m) (g ∘ f) := by
  induction v with
  | start => exact u
  | next _ a b ne ih => exact ih.next a b ne

theorem Steps.revert (u : Steps n f) : ∃ h, Steps n h ∧ h ∘ f = id := by
  induction u with
  | start => exact ⟨id,.start,rfl⟩
  | @next l F _ a b ne ih =>
    obtain ⟨g,v,k⟩ := ih
    refine ⟨g ∘ swap a b, ?_,?_⟩
    · rw [Nat.add_comm]
      exact Steps.follow (Steps.start.next a b ne) v
    · funext x
      simp only [Function.comp_apply,twice]
      exact congrFun k x

/-- Factor a word of swaps as a word fixing a point, then one optional swap. -/
theorem peel (a : A) (h : Steps n f) :
    ∃ (m : Nat) (g : A → A) (v : A), m ≤ n ∧
      (m + (if a = v then 0 else 1)) % 2 = n % 2 ∧
      Steps m g ∧ g a = a ∧ f = swap a v ∘ g := by
  induction h with
  | start =>
    refine ⟨0,id,a,Nat.le_refl 0,by simp,.start,rfl,?_⟩
    funext x
    simp only [Function.comp_apply,id_eq,swap]
    grind
  | @next n f _ p q ne ih =>
    obtain ⟨m,g,v,mn,e,k,b,rfl⟩ := ih
    by_cases fix : swap p q v = v
    · have diff : swap a v p ≠ swap a v q := by
        intro s
        have := congrArg (swap a v) s
        rw [twice,twice] at this
        exact ne this
      refine ⟨m+1,_,v,by omega,by omega,k.next _ _ diff,?_,?_⟩
      · simp only [Function.comp_apply,b,swap] at *
        grind
      · funext x
        simp only [Function.comp_apply,swap]
        grind
    · let u := swap p q v
      by_cases eq : a = v
      · have au : a ≠ u := by unfold u; grind
        refine ⟨m,g,u,by omega,?_,k,b,?_⟩
        · rw [ite_eq_right au]
          rw [ite_eq_left eq] at e
          omega
        · funext x
          unfold u
          simp only [Function.comp_apply,swap] at *
          grind
      by_cases au : a = u
      · refine ⟨m,g,a,by omega,?_,k,b,?_⟩
        · rw [ite_eq_right eq] at e
          simp
          omega
        · funext x
          unfold u at au
          simp only [Function.comp_apply,swap] at *
          grind
      · have vu : v ≠ u := Ne.symm fix
        refine ⟨m+1,_,u,by omega,?_,k.next v u vu,?_,?_⟩
        · rw [ite_eq_right eq] at e
          rw [ite_eq_right au]
          omega
        · simp only [Function.comp_apply,b,swap]
          grind
        · funext x
          unfold u at *
          simp only [Function.comp_apply,swap] at *
          grind

theorem identity_even (n : Nat) (w : Steps n (id : A → A)) : n % 2 = 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    generalize heq : (id : A → A) = f at w
    cases w with
    | start => rfl
    | @next l F h a b ne =>
      obtain ⟨m,g,v,le,par,k,fix,fac⟩ := peel a h
      have eq : swap a b ∘ (swap a v ∘ g) = id := by rw [←fac,←heq]
      have same := congrFun eq a
      simp only [Function.comp_apply,fix,swap,id_eq] at same
      have vb : v = b := by grind
      subst v
      have gid : g = id := by
        funext x
        have t := congrFun eq x
        simp only [Function.comp_apply,twice] at t
        exact t
      rw [gid] at k
      have z := ih m (by omega) k
      rw [ite_eq_right ne] at par
      omega

theorem consistent (h : Steps n f) (k : Steps m f) : n % 2 = m % 2 := by
  obtain ⟨g,j,e⟩ := k.revert
  have t := h.follow j
  rw [e] at t
  have := identity_even _ t
  omega

theorem odd_forbidden (h : Steps n f) (k : Steps m f) (odd : n % 2 = 1) (even : m % 2 = 0) :
    False := by
  have := consistent h k
  omega

theorem borrowed (z u v t : Bool) :
    let w := z ^^ u
    let r := t ^^ (w && v)
    let z' := w ^^ u
    (z',r ^^ (z' && v)) = (z,t ^^ (u && v)) := by
  cases z <;> cases u <;> cases v <;> cases t <;> rfl

end Packet
#print axioms Packet.twice
#print axioms Packet.sym
#print axioms Packet.Steps.follow
#print axioms Packet.Steps.revert
#print axioms Packet.peel
#print axioms Packet.identity_even
#print axioms Packet.consistent
#print axioms Packet.odd_forbidden
#print axioms Packet.borrowed
