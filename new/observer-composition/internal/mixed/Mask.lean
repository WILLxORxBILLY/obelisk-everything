import Price
namespace JointPrice
set_option autoImplicit false
variable {A : Type}

-- A single outstanding mask can be read only by a role question.
def allowed (f : A → Bool) (free : Bool) (a : A) (b : Bool) : Prop :=
  free = true ∨ f a = b

def Valid (pol role : (A → Bool) → Prop) : Plan (A × Bool) → (A → Bool → Prop) → Prop
 | .done, S => ∀ x i y j, S x i → S y j → x = y ∧ i = j
 | .ask p g l r, S =>
    (∃ f : A → Bool, ∃ m : Bool,
       (if p then pol f ∧ m = false else role f) ∧
       ∀ x i, g (x,i) = (f x ^^ (m && i))) ∧
    Valid pol role l (fun a i => S a i ∧ g (a,i) = false) ∧
    Valid pol role r (fun a i => S a i ∧ g (a,i) = true)

theorem mask_price {pol role : (A → Bool) → Prop}
    {P : Bool → (A → Bool) → Prop} {w : List A → Nat}
    (hw : Lower P w)
    (base : ∀ p f, (if p = true then pol f else role f) → P p f)
    (pair : ∀ f g, role f → role g → P false (fun x => f x ^^ g x))
    {T : Plan (A × Bool)} {S : A → Bool → Prop}
    (legal : Valid pol role T S)
    {x : List A} (ne : x ≠ []) (nd : x.Nodup)
    (f : A → Bool) (rf : role f) (free : Bool)
    (live : ∀ a ∈ x, ∀ b, allowed f free a b → S a b) :
    ∃ a ∈ x, ∃ b, allowed f free a b ∧ w x + free.toNat ≤ pays T (a,b) := by
  induction T generalizing S x f free with
  | done =>
    cases x with
    | nil => contradiction
    | cons a xs =>
      have h := live a (by simp) (f a) (.inr rfl)
      have k : free = false := by
        cases free with
        | false => rfl
        | true =>
          have bad := (legal a true a false (live a (by simp) true (.inl rfl))
                          (live a (by simp) false (.inl rfl))).2
          contradiction
      cases xs with
      | nil => exact ⟨a, by simp, f a, .inr rfl, by simp [hw.terminal [a] (by simp), k]⟩
      | cons y ys =>
        have eq := (legal a (f a) y (f y) h (live y (by simp) (f y) (.inr rfl))).1
        exact False.elim ((List.nodup_cons.mp nd).1 (by simp [eq]))
  | ask p g l r il ir =>
    obtain ⟨⟨u,m,ok,val⟩,hl,hr⟩ := legal
    by_cases reveal : m = true ∧ free = true
    · obtain ⟨rfl,rfl⟩ := reveal
      have hp : p = false := by cases p <;> simp_all
      subst p
      have ru : role u := ok
      have lcov : ∀ a ∈ x, ∀ b, allowed u false a b → S a b ∧ g (a,b) = false := by
        intro a ha b hb
        have eq : u a = b := by simpa [allowed] using hb
        exact ⟨live a ha b (.inl rfl),by simp [val,eq]⟩
      obtain ⟨a,ha,b,hb,h⟩ := il hl ne nd u ru false lcov
      exact ⟨a,ha,b,.inl rfl,by simpa [pays,(lcov a ha b hb).2] using h⟩
    let v := fun a => u a ^^ (m && f a)
    have pt : P p v := by
      cases m with
      | false =>
        have eq : v = u := by funext a; simp [v]
        rw [eq]
        apply base
        cases p <;> simp_all
      | true =>
        cases p with
        | true => simp at ok
        | false =>
          have eq : v = fun x => u x ^^ f x := by funext a; simp [v]
          rw [eq]
          exact pair u f ok rf
    have agree : ∀ a b, allowed f free a b → g (a,b) = v a := by
      intro a b h
      rcases h with h|h
      · have e : m = false := by cases m <;> simp_all
        simp [val,v,e]
      · simp [val,v,h]
    rcases hw.bellman x p v pt with ⟨nl,c⟩|⟨nr,c⟩
    · have cov : ∀ a ∈ x.filter (fun y => !(v y)), ∀ b, allowed f free a b →
                     S a b ∧ g (a,b) = false := by
        intro a ha b h
        obtain ⟨mem,t⟩ := List.mem_filter.mp ha
        exact ⟨live a mem b h,by rw [agree a b h];simpa using t⟩
      obtain ⟨a,ha,b,hb,ans⟩ := il hl nl (nd.filter _) f rf free cov
      exact ⟨a,(List.mem_filter.mp ha).1,b,hb,by simp [pays,(cov a ha b hb).2];omega⟩
    · have cov : ∀ a ∈ x.filter v, ∀ b, allowed f free a b →
                     S a b ∧ g (a,b) = true := by
        intro a ha b h
        obtain ⟨mem,t⟩ := List.mem_filter.mp ha
        exact ⟨live a mem b h,by rw [agree a b h];exact t⟩
      obtain ⟨a,ha,b,hb,ans⟩ := ir hr nr (nd.filter _) f rf free cov
      exact ⟨a,(List.mem_filter.mp ha).1,b,hb,by simp [pays,(cov a ha b hb).2];omega⟩

#print axioms mask_price
end JointPrice
