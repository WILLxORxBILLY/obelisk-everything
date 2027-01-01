import Protected

/- A normalized gate list. Marks compute a function of the answer by one
   product and an affine correction. Other gates can mix inputs arbitrarily. -/
namespace FullBank
open ForkBeal
set_option autoImplicit false
variable {X Y : Type}
abbrev Test (Y : Type) := Y → Bool
inductive Plan (q : X → Y) : Bank X → Nat → List (Test Y) → Prop where
| done {A} : Plan q A 0 []
| gate {A u v t fs} (a : Free A u) (b : Free A v)
    (next : Plan q (adjoin A (change u v)) t fs) : Plan q A (t+1) fs
| mark {A u v w t fs} (f : Test Y) (a : Free A u) (b : Free A v) (c : Free A w)
    (eq : ∀ x, ((u x && v x) ^^ w x) = f (q x))
    (next : Plan q (adjoin A (fun x => f (q x))) t fs) : Plan q A t (f::fs)

variable {A B : Bank X} {q : X → Y} {t : Nat}

def Sim (A B : Bank X) (p : X → Prop) :=
  ∀ u, A u → ∃ v, Free B v ∧ ∀ x, p x → u x = v x

theorem subst {p : X → Prop} (s : Sim A B p) {u} (a : Free A u) :
    ∃ v, Free B v ∧ ∀ x, p x → u x = v x := by
  induction a with
  | raw h => exact s _ h
  | bit b => exact ⟨_, .bit b, fun _ _ => rfl⟩
  | other _ _ a b =>
    obtain ⟨l,hl,e⟩ := a
    obtain ⟨r,hr,g⟩ := b
    exact ⟨_,hl.other hr,fun x h => by simp only [e x h,g x h]⟩

theorem cut (L : List Y) (f : Test Y) :
    (L.filter f).length + (L.filter (fun y => !(f y))).length = L.length := by
  induction L with
  | nil => rfl
  | cons a l ih =>
    cases h : f a <;> simp [h] <;> omega

theorem halve (L : List Y) (f : Test Y) (h : ¬ ∃ b, ∀ y ∈ L, f y = b) :
    ∃ b : Bool, let V := L.filter (fun y => f y == b)
                V ≠ [] ∧ 2*V.length ≤ L.length := by
  have s := cut L f
  have a : L.filter f ≠ [] := by
    intro e
    apply h
    refine ⟨false,fun y hy => ?_⟩
    cases d : f y with
    | false => rfl
    | true =>
      have e' : y ∈ L.filter f := List.mem_filter.mpr ⟨hy,d⟩
      simp [e] at e'
  have b : L.filter (fun y => !(f y)) ≠ [] := by
    intro e
    apply h
    refine ⟨true,fun y hy => ?_⟩
    cases d : f y with
    | true => rfl
    | false =>
      have e' : y ∈ L.filter (fun y => !(f y)) := List.mem_filter.mpr ⟨hy,by simp [d]⟩
      simp [e] at e'
  by_cases p : 2*(L.filter f).length ≤ L.length
  · exact ⟨true,by simpa using And.intro a p⟩
  · have l : 2*(L.filter (fun y => !(f y))).length ≤ L.length := by omega
    exact ⟨false,by simpa using And.intro b l⟩

def Sep (L : List Y) (fs : List (Test Y)) :=
  ∀ a ∈ L, ∀ b ∈ L, (∀ f ∈ fs, f a = f b) → a = b
variable [DecidableEq Y]
def one (q : X → Y) (y : Y) (_ : Unit) : Wire X := fun x => decide (q x = y)

theorem prune {fs} (prog : Plan q A t fs) (L : List Y) (ne : L ≠ [])
    (dist : Sep L fs) (r : Nat) (size : L.length ≤ 2^r)
    (s : Sim A B (fun x => q x ∈ L))
    (p : Wire X) (hp : Free B p) (eq : ∀ x, p x = true ↔ q x ∈ L)
    (first : Bool) (new : first = true → ∀ x, p x = true) :
    ∃ y ∈ L, ∃ k, Can B k (one q y) ∧
      k + (if first && decide (1 < L.length) then 1 else 0) ≤ t+2*r := by
  induction prog generalizing B L r p first with
  | done =>
    obtain ⟨y,hy⟩ := List.exists_mem_of_ne_nil _ ne
    have a : one q y () = p := by
      funext x
      apply Bool.eq_iff_iff.mpr
      simp only [one,decide_eq_true_eq,eq]
      exact ⟨fun h => h.symm ▸ hy,fun h => dist _ h _ hy (by simp)⟩
    refine ⟨y,hy,0,.done (by intro j; cases j; rw [a];exact hp),?_⟩
    cases r with
    | zero => simpa using (fun _ : first = true => show L.length ≤ 1 by simpa using size)
    | succ r => split <;> omega
  | gate a b _ ih =>
    obtain ⟨l,hl,e⟩ := subst s a
    obtain ⟨u,hu,g⟩ := subst s b
    obtain ⟨y,hy,k,c,hk⟩ := ih (B:=adjoin B (change l u)) L ne dist r size (by
      rintro v (hv|rfl)
      · obtain ⟨w,hw,d⟩ := s _ hv
        exact ⟨w,hw.extend,d⟩
      · exact ⟨_,.raw (.inr rfl),fun x h => by simp only [change,e x h,g x h]⟩)
      p hp.extend eq first new
    exact ⟨y,hy,k+1,.pay hl hu c,by omega⟩
  | @mark A u v w t fs f a b c e _ ih =>
    by_cases same : ∃ b, ∀ y ∈ L, f y = b
    · obtain ⟨i,hi⟩ := same
      apply ih L ne _ r size _ p hp eq first new
      · intro x hx y hy hxy
        apply dist x hx y hy
        intro g hg
        rcases List.mem_cons.mp hg with rfl|hg
        · exact (hi x hx).trans (hi y hy).symm
        · exact hxy _ hg
      · rintro v (hv|rfl)
        · exact s _ hv
        · exact ⟨_,.bit i,fun _ h => hi _ h⟩
    obtain ⟨i,hn,lim⟩ := halve L f same
    let U := L.filter fun y => f y == i
    change U ≠ [] at hn
    change 2*U.length ≤ L.length at lim
    have mem (x) : x ∈ U ↔ x ∈ L ∧ f x = i := by simp [U]
    have sep : Sep U fs := by
      intro x hx y hy he
      obtain ⟨jx,kx⟩ := (mem _).mp hx
      obtain ⟨jy,ky⟩ := (mem _).mp hy
      apply dist x jx y jy
      intro g hg
      rcases List.mem_cons.mp hg with rfl|hg
      · exact kx.trans ky.symm
      · exact he _ hg
    have pos : U.length > 0 := List.length_pos_iff.mpr hn
    cases r with
    | zero => simp at size; omega
    | succ r =>
      rw [Nat.pow_succ] at size
      have len : U.length ≤ 2^r := by omega
      obtain ⟨l,hl,el⟩ := subst s a
      obtain ⟨j,hj,ej⟩ := subst s b
      obtain ⟨d,hd,ed⟩ := subst s c
      let C := adjoin B (change l j)
      let z := fun x => ((l x && j x) ^^ d x) ^^ (!i)
      have hz : Free C z := (Free.other (.raw (.inr rfl)) hd.extend).other (.bit (!i))
      have ok (x) : (p x && z x) = true ↔ q x ∈ U := by
        rw [Bool.and_eq_true,eq,mem]
        apply and_congr_right
        intro h
        dsimp [z]
        rw [← el x h,← ej x h,← ed x h,e]
        cases f (q x) <;> cases i <;> decide
      have sim : Sim (adjoin A (fun x => f (q x))) C (fun x => q x ∈ U) := by
        rintro u (hu|rfl)
        · obtain ⟨v,hv,ev⟩ := s _ hu
          exact ⟨v,hv.extend,fun x h => ev x ((mem _).mp h).1⟩
        · exact ⟨_,.bit i,fun _ h => ((mem _).mp h).2⟩
      cases first with
      | true =>
        obtain ⟨y,hy,k,pf,hk⟩ := ih U hn sep r len sim z hz (fun x => by
          simpa [new rfl x] using ok x) false (by simp)
        exact ⟨y,((mem _).mp hy).1,k+1,.pay hl hj pf,by simp at hk; split <;> omega⟩
      | false =>
        obtain ⟨y,hy,k,pf,hk⟩ := ih (B:=adjoin C (change p z)) U hn sep r len (by
          intro u hu
          obtain ⟨v,hv,ev⟩ := sim _ hu
          exact ⟨v,hv.extend,ev⟩) _ (.raw (.inr rfl)) ok false (by simp)
        exact ⟨y,((mem _).mp hy).1,k+1+1,.pay hl hj (.pay hp.extend hz pf),by simp at hk ⊢; omega⟩

theorem priceFromCell {fs : List (Test Y)} {r p : Nat}
    (prog : Plan q A t fs) (L : List Y) (all : ∀ x, q x ∈ L)
    (big : 1 < L.length) (dist : Sep L fs) (size : L.length ≤ 2^r)
    (lower : ∀ y ∈ L, Lower A (one q y) (p+r-1)) :
    p + fs.length ≤ (t+fs.length) + r := by
  have ne : L ≠ [] := by rintro rfl; simp at big
  obtain ⟨y,hy,k,c,hk⟩ := prune (B:=A) prog L ne dist r size
    (fun u hu => ⟨u,.raw hu,fun _ _ => rfl⟩) _ (.bit true)
    (fun x => iff_of_true rfl (all x)) true (fun _ _ => rfl)
  have l := lower y hy k c
  simp [big] at hk
  omega

theorem usingProtected {Z : Type} {P : Pool Z} {A : Bank Unit} {p : Nat}
    {w : Wire (Unit × Z)} {u : Int}
    (h : 2^p * bias P (fun z => w ((),z)) = P.size * (2*u+1)) :
    Lower (Mix A P) (fun _ : Unit => w) p := by
  intro n c
  let F : Empty → Wire Unit := fun i => nomatch i
  have l : Lower A F 0 := fun _ _ => Nat.zero_le _
  have k : Can (Mix A P) n (pack F w) := by
    have v : pack F w = fun _ => w := by
      funext i
      cases i with
      | none => rfl
      | some a => cases a
    rw [v]
    exact c.sub id (fun _ => ()) (fun _ a => .raw a)
  simpa using protectedCost () l h k

#print axioms subst
#print axioms cut
#print axioms halve
#print axioms prune
#print axioms priceFromCell
#print axioms usingProtected
end FullBank
