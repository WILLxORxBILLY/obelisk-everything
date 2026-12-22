import Obelisk
namespace Closure
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

/- The language has a single symmetric, loop-free Boolean relation.
   A third is a witness to a row equation. No addition is included. -/
variable {X Y : Type}
abbrev Rel (X : Type) := X → X → Bool
def Third (B : Rel X) (x y z : X) := ∀ t, B t z = (B t x ^^ B t y)
structure Law (B : Rel X) : Prop where
  sym : ∀ x y, B x y = B y x
  ir : ∀ x, B x x = false
  existsThird : ∀ x y, B x y = true → ∃ z, Third B x y z

def hull (B : Rel X) (S : X → Prop) (z : X) :=
  S z ∨ ∃ x y, S x ∧ S y ∧ B x y = true ∧ Third B x y z
def Has (B : Rel X) (S : X → Prop) (u v : X) (a b : Bool) :=
  ∃ z, S z ∧ B u z = a ∧ B v z = b
def Cross (B : Rel X) (S : X → Prop) (u v : X) :=
  ∃ s t, S s ∧ S t ∧ B u s = true ∧ B v s = true ∧
    B u t = false ∧ B v t = true ∧ B s t = true
def Proper (B : Rel X) (S : X → Prop) (u v : X) :=
  Has B S u v true true ∧ Has B S u v false true ∧ ¬ Has B S u v true false

theorem one_iff (B : Rel X) (g : Law B) (S : X → Prop) (u v : X)
    (absent : ¬ Has B S u v true false) :
    Has B (hull B S) u v true false ↔ Cross B S u v := by
  constructor
  · rintro ⟨z,m,p,q⟩
    rcases m with k|⟨s,t,hs,ht,e,r⟩
    · exact (absent ⟨z,k,p,q⟩).elim
    rw [r u] at p
    rw [r v] at q
    have a (i : X) (h : S i) (b : B u i = true) : B v i = true := by
      cases w : B v i
      · exact (absent ⟨i,h,b,w⟩).elim
      · rfl
    cases k : B u s
    · rw [k] at p
      have b : B u t = true := by simpa using p
      have d := a t ht b
      have c : B v s = true := by
        cases l : B v s <;> simp [d,l] at q ⊢
      exact ⟨t,s,ht,hs,b,d,k,c,(g.sym t s).trans e⟩
    · rw [k] at p
      have b : B u t = false := by cases l : B u t <;> simp [l] at p ⊢
      have d := a s hs k
      have c : B v t = true := by
        cases l : B v t <;> simp [d,l] at q ⊢
      exact ⟨s,t,hs,ht,k,d,b,c,e⟩
  · rintro ⟨s,t,hs,ht,a,b,c,d,e⟩
    obtain ⟨z,h⟩ := g.existsThird s t e
    exact ⟨z,Or.inr ⟨s,t,hs,ht,e,h⟩,by rw [h u,a,c];rfl,by rw [h v,b,d];rfl⟩

theorem two (B : Rel X) (g : Law B) (S : X → Prop) {u v : X}
    (hv : S v) (h : Proper B S u v) :
    Has B (hull B (hull B S)) u v true false := by
  obtain ⟨⟨s,hs,a,b⟩,⟨t,ht,c,d⟩,none⟩ := h
  have uv : B u v = false := by
    cases e : B u v
    · rfl
    · exact (none ⟨v,hv,e,g.ir v⟩).elim
  cases e : B s t
  · obtain ⟨w,r⟩ := g.existsThird v t d
    have sw : B s w = true := by rw [r s,g.sym s v,b,e];rfl
    obtain ⟨z,l⟩ := g.existsThird s w sw
    exact ⟨z,Or.inr ⟨s,w,Or.inl hs,Or.inr ⟨v,t,hv,ht,d,r⟩,sw,l⟩,
      by rw [l u,a,r u,uv,c];rfl,by rw [l v,b,r v,g.ir v,d];rfl⟩
  · obtain ⟨z,l⟩ := g.existsThird s t e
    exact ⟨z,Or.inl (Or.inr ⟨s,t,hs,ht,e,l⟩),by rw [l u,a,c];rfl,by rw [l v,b,d];rfl⟩

theorem saturated (B : Rel X) (g : Law B) (u v : X) :
    ¬ Proper B (fun _ => True) u v := by
  intro h
  obtain ⟨z,_,a,b⟩ := two B g _ (u := u) (v := v) trivial h
  exact h.2.2 ⟨z,trivial,a,b⟩

theorem equal_stays_equal (B : Rel X) (S : X → Prop) (u v : X)
    (h : ∀ z, S z → B u z = B v z) : ∀ z, hull B S z → B u z = B v z := by
  rintro z (hs|⟨s,t,a,b,_,r⟩)
  · exact h z hs
  · rw [r u,r v,h s a,h t b]

/-- A static exchange supplied by relational saturation. -/
def Faithful (B : Rel X) := ∀ x y, (∀ t, B t x = B t y) → x = y
def Symmetry (B : Rel X) (f : X → X) :=
  (∀ x, f (f x) = x) ∧ ∀ x y, B (f x) (f y) = B x y
theorem exchange (B : Rel X) (g : Law B) (sep : Faithful B) (x y : X)
    (e : B x y = true) : ∃ f, Symmetry B f ∧ f x = y ∧ f y = x := by
  obtain ⟨z,h⟩ := g.existsThird x y e
  have ex (p : X) : ∃ q, ∀ t, B t q = (B t p ^^ (B p z && B t z)) := by
    cases w : B p z
    · exact ⟨p,fun t => by simp⟩
    · simpa [Third] using g.existsThird p z w
  let f := fun p => Classical.choose (ex p)
  have r (p t : X) : B t (f p) = (B t p ^^ (B p z && B t z)) :=
    Classical.choose_spec (ex p) t
  have fixed (p : X) : B (f p) z = B p z := by
    rw [g.sym (f p) z,r p z,g.ir z,g.sym z p]
    simp
  have inv (p : X) : f (f p) = p := by
    apply sep
    intro t
    rw [r (f p) t,fixed,r p t]
    cases B t p <;> cases B p z <;> cases B t z <;> rfl
  have iso (p q : X) : B (f p) (f q) = B p q := by
    rw [r q (f p),fixed,g.sym (f p) q,r p q,g.sym q p]
    cases B p q <;> cases B p z <;> cases B q z <;> rfl
  have move : f x = y := by
    apply sep
    intro t
    rw [r x t,h x,g.ir x,e,h t]
    cases B t x <;> cases B t y <;> rfl
  exact ⟨f,⟨inv,iso⟩,move,by rw [← move,inv]⟩

theorem invariant (B : Rel X) (g : Law B) (sep : Faithful B) (k : X → Y)
    (natural : ∀ f, Symmetry B f → ∀ x, k (f x) = k x)
    (x y : X) (e : B x y = true) : k x = k y := by
  obtain ⟨f,h,u,_⟩ := exchange B g sep x y e
  exact (natural f h x).symm.trans (congrArg k u)

theorem cannot_name (B : Rel X) (g : Law B) (sep : Faithful B)
    (x y : X) (e : B x y = true) : ¬ ∀ f, Symmetry B f → f x = x := by
  intro k
  obtain ⟨f,h,u,_⟩ := exchange B g sep x y e
  have eq := (k f h).symm.trans u
  rw [eq,g.ir] at e
  contradiction

abbrev W := Fin 16
def link (x y : W) (i j : Nat) :=
  (x.val.testBit i && y.val.testBit j) ^^ (x.val.testBit j && y.val.testBit i)
def path (x y : W) := link x y 0 1 ^^ link x y 1 2 ^^ link x y 2 3
def add (x y : W) : W := ⟨(x.val ^^^ y.val) % 16,Nat.mod_lt _ (by decide)⟩
def base (x : W) := x = 1 ∨ x = 2 ∨ x = 4 ∨ x = 8
instance (x : W) : Decidable (base x) := by unfold base;infer_instance
theorem path_law : Law path := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  have h : ∀ x y t, path t (add x y) = (path t x ^^ path t y) := by decide +kernel
  exact fun x y _ => ⟨_,h x y⟩
theorem path_sep : Faithful path := by unfold Faithful;decide +kernel
theorem proper_path : Proper path base 1 4 := by
  have none : ∀ x, base x → path 1 x = true → path 4 x = false → False := by decide +kernel
  exact ⟨⟨2,by decide,by decide,by decide⟩,⟨8,by decide,by decide,by decide⟩,
    fun ⟨x,h,a,b⟩ => none x h a b⟩
theorem sharp :
    ¬ Has path (hull path base) 1 4 true false ∧
    Has path (hull path (hull path base)) 1 4 true false := by
  refine ⟨?_,two path path_law base (by decide) proper_path⟩
  rw [one_iff path path_law base 1 4 proper_path.2.2]
  unfold Cross
  decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms one_iff
#print axioms two
#print axioms saturated
#print axioms equal_stays_equal
#print axioms exchange
#print axioms invariant
#print axioms cannot_name
#print axioms path_law
#print axioms path_sep
#print axioms proper_path
#print axioms sharp
end Closure
