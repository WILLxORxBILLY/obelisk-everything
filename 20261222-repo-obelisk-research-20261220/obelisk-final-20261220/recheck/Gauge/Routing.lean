import Gauge
import Mathlib.Combinatorics.Hall.Finite
import Mathlib.Logic.Equiv.Fintype

/-! Sparse routing on the very same recursive cubes used for static fixing. -/
noncomputable section
namespace B03a.Gauge
open Module Finset
open scoped Classical

variable {X Y : Type}

/-- A finite cover for a support, counting distinct sites after cancellation. -/
def Few (n : ℕ) (P : X → Prop) : Prop := ∃ s : Finset X, s.card ≤ n ∧ ∀ x, P x → x ∈ s

namespace Few
variable {n m : ℕ} {P Q : X → Prop}
theorem mono (h : Few n P) (f : ∀ x, Q x → P x) : Few n Q := by
  obtain ⟨s,hs,h⟩ := h
  exact ⟨s,hs,fun x hx => h x (f x hx)⟩

theorem weaken (h : Few n P) (hle : n ≤ m) : Few m P := by
  obtain ⟨s,hs,h⟩ := h
  exact ⟨s,hs.trans hle,h⟩

theorem none (h : ∀ x, ¬P x) : Few n P := ⟨∅,by simp,fun x hx => (h x hx).elim⟩

theorem single (x : X) : Few 1 (fun y => y = x) :=
  ⟨{x},by simp,fun _ hx => mem_singleton.mpr hx⟩

theorem union (h : Few n P) (g : Few m Q) : Few (n+m) (fun x => P x ∨ Q x) := by
  obtain ⟨s,hs,h⟩ := h
  obtain ⟨t,ht,g⟩ := g
  exact ⟨s ∪ t,(card_union_le ..).trans (Nat.add_le_add hs ht),
    fun x hx => mem_union.mpr (hx.imp (h x) (g x))⟩

theorem image (h : Few n P) (f : X → Y) : Few n (fun y => ∃ x, P x ∧ f x = y) := by
  obtain ⟨s,hs,h⟩ := h
  refine ⟨s.image f,card_image_le.trans hs,?_⟩
  rintro _ ⟨x,hx,rfl⟩
  exact mem_image_of_mem f (h x hx)

theorem preimage (h : Few n P) (f : Y → X) (hf : Function.Injective f) :
    Few n (fun y => P (f y)) := by
  obtain ⟨s,hs,h⟩ := h
  refine ⟨s.preimage f hf.injOn, (card_le_card_of_injOn f (fun _ hx => mem_preimage.mp hx) hf.injOn).trans hs,?_⟩
  exact fun y hy => mem_preimage.mpr (h _ hy)

theorem bind (h : Few n P) (R : X → Y → Prop) (g : ∀ x, Few m (R x)) :
    Few (n*m) (fun y => ∃ x, P x ∧ R x y) := by
  obtain ⟨s,hs,h⟩ := h
  unfold Few at g
  choose t ht ht' using g
  refine ⟨s.biUnion t, ?_, ?_⟩
  · exact card_biUnion_le.trans ((Finset.sum_le_sum (fun x _ => ht x)).trans
      (by simpa using Nat.mul_le_mul_right m hs))
  · rintro _ ⟨x,hx,hy⟩
    exact mem_biUnion.mpr ⟨x,h x hx,ht' x _ hy⟩

theorem all [Fintype X] : Few (Fintype.card X) (fun _ : X => True) :=
  ⟨univ,by simp,fun x _ => mem_univ x⟩
end Few

/-- Choose a packet in every input pair with distinct output pairs. The
remaining packets also have distinct output pairs. -/
theorem separate [Fintype X] (σ : Equiv.Perm (Bool × X)) :
    ∃ (color : Bool × X → Bool) (π : Bool → Equiv.Perm X),
      (∀ u, π (color u) u.2 = (σ u).2) ∧ Function.Injective (fun u => (color u,u.2)) := by
  let t (x : X) := univ.image (fun b => (σ (b,x)).2)
  have hall (s : Finset X) : s.card ≤ (s.biUnion t).card := by
    have h : ((univ : Finset Bool) ×ˢ s).card ≤
        ((univ : Finset Bool) ×ˢ (s.biUnion t)).card := by
      apply card_le_card_of_injOn σ _ σ.injective.injOn
      rintro ⟨b,x⟩ hx
      refine mem_product.mpr ⟨mem_univ _,mem_biUnion.mpr ⟨x,(mem_product.mp hx).2,?_⟩⟩
      exact mem_image_of_mem (fun b => (σ (b,x)).2) (mem_univ b)
    simp only [card_product,card_univ,Fintype.card_bool] at h
    omega
  obtain ⟨f,hf,hf'⟩ := (all_card_le_biUnion_card_iff_existsInjective' t).mp hall
  have pick (x : X) : ∃ b, (σ (b,x)).2 = f x := by
    obtain ⟨b,_,h⟩ := mem_image.mp (hf' x)
    exact ⟨b,h⟩
  choose a ha using pick
  let g (x : X) := (σ (!a x,x)).2
  have opposite (x z : X) (h : f z = g x) : (σ (!a x,x)).1 ≠ (σ (a z,z)).1 := by
    intro he
    have hu := σ.injective (Prod.ext he (h.symm.trans (ha z).symm))
    have hx : x = z := congrArg Prod.snd hu
    subst z
    simp at hu
  have hg : Function.Injective g := by
    intro x y h
    obtain ⟨z,hz⟩ := Finite.surjective_of_injective hf (g x)
    have hx := Bool.eq_not_iff.mpr (opposite x z hz)
    have hy := Bool.eq_not_iff.mpr (opposite y z (hz.trans h))
    exact congrArg Prod.snd (σ.injective (Prod.ext (hx.trans hy.symm) h))
  let perm (b : Bool) : Equiv.Perm X :=
    if b then Equiv.ofBijective g ⟨hg,Finite.surjective_of_injective hg⟩
    else Equiv.ofBijective f ⟨hf,Finite.surjective_of_injective hf⟩
  refine ⟨fun u => decide (u.1 ≠ a u.2),perm,?_,?_⟩
  · rintro ⟨b,x⟩
    by_cases h : b = a x
    · subst b
      simp [perm]
      exact (ha x).symm
    · simp [perm,g,Bool.eq_not_iff.mpr h]
      rfl
  · rintro ⟨b,x⟩ ⟨c,y⟩ he
    have h : x = y := congrArg Prod.snd he
    subst y
    have hh : decide (b ≠ a x) = decide (c ≠ a x) := congrArg Prod.fst he
    cases b <;> cases c <;> cases hx : a x <;> simp [hx] at hh ⊢

/-- Indexed vertices, their primal and dual coordinate vectors, and all
one-edge vectors. Vertex and edge spaces are those of Gauge.cube. -/
structure Chart (C : Cube Bit) where
  X : Type
  [fin : Fintype X]
  point : X → C.V
  atV : X → Dual Bit C.V
  eval : ∀ i j, i ≠ j → atV i (point j) = 0
  units : Set C.E

attribute [instance] Chart.fin
variable {C : Cube Bit}
def side {A : Type} (b : Bool) (x : A × A) := if b then x.2 else x.1
def sideL (A : Type) [AddCommGroup A] [Module Bit A] (b : Bool) : A × A →ₗ[Bit] A :=
  if b then LinearMap.snd Bit A A else LinearMap.fst Bit A A
def put {A : Type} [Zero A] (b : Bool) (x : A) : A × A := if b then (0,x) else (x,0)
def hor (C : Cube Bit) (b : Bool) (x : C.E) : C.double.E := (put b x,0)
def vert (G : Chart C) (x : G.X) : C.double.E := ((0,0),G.point x)

def Chart.double (G : Chart C) : Chart C.double where
  X := Bool × G.X
  point := fun x => put x.1 (G.point x.2)
  atV := fun x => (sideL C.V x.1).dualMap (G.atV x.2)
  eval := by
    rintro ⟨b,i⟩ ⟨d,j⟩ h
    cases b <;> cases d <;> simp [sideL,put] at h ⊢ <;> first | exact G.eval i j h | exact map_zero (G.atV i)
  units := (hor C false '' G.units ∪ hor C true '' G.units) ∪ Set.range (vert G)

def Chart.start : Chart B03a.Gauge.point where
  X := Unit
  point := fun _ => (1:Bit)
  atV := fun _ => (LinearMap.id : Bit →ₗ[Bit] Bit)
  eval := fun i j h => (h (Subsingleton.elim i j)).elim
  units := ∅

def chart : (r : ℕ) → Chart (cube r)
  | 0 => Chart.start
  | r+1 => (chart r).double

def Sparse {A : Type} [AddCommGroup A] [Module Bit A] (U : Set A) (p : Dual Bit A) (n : ℕ) :=
  Few n (fun e => e ∈ U ∧ p e ≠ 0)

def Routed (G : Chart C) (n : ℕ) : Prop :=
  ∀ σ : Equiv.Perm G.X, ∃ p : G.X → Dual Bit C.E,
    (∀ x a, p x (C.cut a) = G.atV x a - G.atV (σ x) a) ∧
    (∀ x, Sparse G.units (p x) n) ∧
    ∀ e ∈ G.units, Few 4 (fun x => p x e ≠ 0)

def liftH (C : Cube Bit) (b : Bool) (p : Dual Bit C.E) : Dual Bit C.double.E :=
  ((sideL C.E b).dualMap p).coprod 0
def liftV (G : Chart C) (x : G.X) (b d : Bool) : Dual Bit C.double.E :=
  (0 : Dual Bit (C.E × C.E)).coprod (if b = d then 0 else G.atV x)

theorem eval_hor (b d : Bool) (p : Dual Bit C.E) (e : C.E) :
    liftH C b p (hor C d e) = if b = d then p e else 0 := by
  change p (sideL C.E b (put d e)) + 0 = _
  cases b <;> cases d <;> simp [sideL,put]

theorem eval_hv (G : Chart C) (b : Bool) (p : Dual Bit C.E) (i : G.X) :
    liftH C b p (vert G i) = 0 := by
  change p (sideL C.E b 0) + 0 = _
  simp

theorem eval_vh (G : Chart C) (b d k : Bool) (i : G.X) (e : C.E) :
    liftV G i b d (hor C k e) = 0 := by
  change 0 + (if b = d then 0 else G.atV i) 0 = _
  simp

theorem eval_vert (G : Chart C) (b d : Bool) (i j : G.X) (h : i ≠ j) :
    liftV G i b d (vert G j) = 0 := by
  change 0 + (if b = d then 0 else G.atV i) (G.point j) = _
  split <;> simp [G.eval i j h]

theorem eval_hcut (G : Chart C) (b : Bool) (p : Dual Bit C.E) (x y : G.X)
    (h : ∀ a, p (C.cut a) = G.atV x a - G.atV y a) (a : C.double.V) :
    liftH C b p (C.double.cut a) = G.double.atV (b,x) a - G.double.atV (b,y) a := by
  change (p (sideL C.E b (C.cut a.1,C.cut a.2)) + 0) =
    G.atV x (sideL C.V b a) - G.atV y (sideL C.V b a)
  cases b <;> simp [sideL,h]

theorem eval_vcut (G : Chart C) (b d : Bool) (x : G.X) (a : C.double.V) :
    liftV G x b d (C.double.cut a) = G.double.atV (b,x) a - G.double.atV (d,x) a := by
  change 0 + (if b = d then 0 else G.atV x) (a.1 - a.2) =
    G.atV x (sideL C.V b a) - G.atV x (sideL C.V d a)
  cases b <;> cases d <;> simp [sideL]
  rw [CharTwo.sub_eq_add,CharTwo.sub_eq_add,add_comm]

theorem sparse_h (G : Chart C) (b : Bool) {p : Dual Bit C.E} {n : ℕ}
    (h : Sparse G.units p n) : Sparse G.double.units (liftH C b p) n := by
  apply (Few.image h (hor C b)).mono
  rintro _ ⟨((⟨e,he,rfl⟩|⟨e,he,rfl⟩)|⟨i,rfl⟩),hn⟩
  · rw [eval_hor] at hn
    split at hn
    · subst b; exact ⟨e,⟨he,hn⟩,rfl⟩
    · contradiction
  · rw [eval_hor] at hn
    split at hn
    · subst b; exact ⟨e,⟨he,hn⟩,rfl⟩
    · contradiction
  · exact (hn (eval_hv ..)).elim

theorem sparse_v (G : Chart C) (b d : Bool) (i : G.X) :
    Sparse G.double.units (liftV G i b d) 1 := by
  apply (Few.single (vert G i)).mono
  rintro _ ⟨((⟨e,_,rfl⟩|⟨e,_,rfl⟩)|⟨j,rfl⟩),hn⟩
  · exact (hn (eval_vh ..)).elim
  · exact (hn (eval_vh ..)).elim
  · by_cases h : i = j
    · rw [h]
    · exact (hn (eval_vert G b d i j h)).elim

theorem sparse_add {A : Type} [AddCommGroup A] [Module Bit A]
    {U : Set A} {p q : Dual Bit A} {n m : ℕ}
    (h : Sparse U p n) (g : Sparse U q m) : Sparse U (p+q) (n+m) := by
  apply (Few.union h g).mono
  rintro e ⟨he,hn⟩
  by_cases hp : p e = 0
  · exact Or.inr ⟨he,by simpa [hp] using hn⟩
  · exact Or.inl ⟨he,hp⟩

theorem Routed.double {G : Chart C} {n : ℕ} (ih : Routed G n) :
    Routed G.double (n+2) := by
  intro σ
  change Equiv.Perm (Bool × G.X) at σ
  obtain ⟨color,π,hπ,hcol⟩ := separate σ
  choose path boundary cost load using fun b => ih (π b)
  let p (u : Bool × G.X) := liftH C (color u) (path (color u) u.2) +
    liftV G u.2 u.1 (color u) + liftV G (σ u).2 (color u) (σ u).1
  refine ⟨p,?_,?_,?_⟩
  · intro u a
    change Bool × G.X at u
    change p u (C.double.cut a) = G.double.atV u a - G.double.atV (σ u) a
    simp only [p,LinearMap.add_apply,eval_vcut,eval_hcut G _ _ _ _ (boundary _ _),hπ u,Prod.mk.eta]
    abel
  · intro u
    exact sparse_add (n:=n+1) (m:=1) (sparse_add (sparse_h G _ (cost _ _)) (sparse_v G _ _ _))
      (sparse_v G _ _ _)
  · have horizontal (b : Bool) (e : C.E) (he : e ∈ G.units) :
        Few 4 (fun u => p u (hor C b e) ≠ 0) := by
      apply (((load b e he).image (fun x => (b,x))).preimage _ hcol).mono
      intro u hu
      simp only [p,LinearMap.add_apply,eval_hor,eval_vh,add_zero] at hu
      by_cases h : color u = b
      · rw [h] at hu ⊢
        exact ⟨u.2,by simpa using hu,rfl⟩
      · simp [h] at hu
    rintro _ ((⟨e,he,rfl⟩|⟨e,he,rfl⟩)|⟨i,rfl⟩)
    · exact horizontal _ _ he
    · exact horizontal _ _ he
    · have atMostTwo : Few 2 (fun u : Bool × G.X => u.2 = i) := by
        apply (Few.all.image (fun b : Bool => (b,i))).mono
        rintro ⟨b,x⟩ h
        exact ⟨b,trivial,Prod.ext rfl h.symm⟩
      apply (atMostTwo.union (atMostTwo.preimage σ σ.injective)).mono
      intro u hu
      by_cases h : u.2 = i
      · exact Or.inl h
      by_cases g : (σ u).2 = i
      · exact Or.inr g
      exfalso
      apply hu
      simp only [p,LinearMap.add_apply,eval_hv,eval_vert G _ _ _ _ h,
        eval_vert G _ _ _ _ g,zero_add]

theorem cube_routing (r : ℕ) : Routed (chart r) (2*r) := by
  induction r with
  | zero =>
    intro σ
    refine ⟨fun _ => 0,?_,?_,?_⟩
    · intro x a
      have h : σ x = x := Subsingleton.elim (α := Unit) _ _
      rw [h,sub_self]
      rfl
    · exact fun _ => Few.none (fun _ h => h.2 rfl)
    · exact fun _ _ => Few.none (fun _ h => h rfl)
  | succ r ih =>
    rw [Nat.mul_succ]
    exact ih.double

variable {I J : Type}

/-- Convert a support cover into a cardinality bound. -/
theorem Few.card {n : ℕ} {P : I → Prop} [Fintype (Subtype P)] (h : Few n P) :
    Fintype.card (Subtype P) ≤ n := by
  obtain ⟨s,hs,h⟩ := h
  let f (x : Subtype P) : s := ⟨x.val,h x.val x.property⟩
  have hf : Function.Injective f := fun _ _ he => Subtype.ext (congrArg (fun x : s => x.val) he)
  exact (Fintype.card_le_of_injective f hf).trans ((Fintype.card_coe _).le.trans hs)

theorem Few.of_card {n : ℕ} {P : I → Prop} [Fintype (Subtype P)]
    (h : Fintype.card (Subtype P) ≤ n) : Few n P := by
  apply ((Few.all.weaken h).image Subtype.val).mono
  exact fun i hi => ⟨⟨i,hi⟩,trivial,rfl⟩

theorem Few.pull [Fintype I] [Fintype X] {n : ℕ} {P : X → Prop} {Q : I → Prop}
    (h : Few n P) (f : I → X) (hf : ∀ i, Q i → P (f i))
    (hinj : ∀ i j, Q i → Q j → f i = f j → i = j) : Few n Q := by
  let g (i : Subtype Q) : Subtype P := ⟨f i.val,hf i.val i.property⟩
  have hg : Function.Injective g := by
    intro i j he
    exact Subtype.ext (hinj _ _ i.property j.property (congrArg Subtype.val he))
  exact Few.of_card ((Fintype.card_le_of_injective g hg).trans h.card)

theorem fiber_label [Fintype I] {d : ℕ} (f : I → X)
    (h : ∀ x, Few d (fun i => f i = x)) :
    ∃ a : I → Fin d, Function.Injective (fun i => (a i,f i)) := by
  have he (x : X) : Nonempty ({i // f i = x} ↪ Fin d) :=
    Function.Embedding.nonempty_of_card_le (by rw [Fintype.card_fin]; exact (h x).card)
  let e (x : X) := (he x).some
  refine ⟨fun i => e (f i) ⟨i,rfl⟩,?_⟩
  intro i j hij
  have h' : f i = f j := congrArg Prod.snd hij
  have hi : e (f i) ⟨i,rfl⟩ = e (f j) ⟨j,rfl⟩ := congrArg Prod.fst hij
  have hs : e (f i) ⟨i,rfl⟩ = e (f j) ⟨i,h'⟩ := by
    generalize f j = y at h' ⊢
    subst y; rfl
  exact congrArg Subtype.val ((e _).injective (hs.symm.trans hi))

/-- Label both endpoints independently. This yields d² partial permutations
for directed packets with multiplicity ≤ d at either end. -/
theorem Routed.packets {G : Chart C} {n d : ℕ} (h : Routed G n)
    [Fintype I] (s t : I → G.X)
    (hs : ∀ x, Few d (fun i => s i = x)) (ht : ∀ x, Few d (fun i => t i = x)) :
    ∃ p : I → Dual Bit C.E,
      (∀ i a, p i (C.cut a) = G.atV (s i) a - G.atV (t i) a) ∧
      (∀ i, Sparse G.units (p i) n) ∧
      ∀ e ∈ G.units, Few (d*d*4) (fun i => p i e ≠ 0) := by
  obtain ⟨a,ha⟩ := fiber_label s hs
  obtain ⟨b,hb⟩ := fiber_label t ht
  let color (i : I) := (a i,b i)
  have left {i j} (hij : color i = color j) (h : s i = s j) : i = j :=
    ha (Prod.ext (congrArg (fun c : Fin d × Fin d => c.1) hij) h)
  have right {i j} (hij : color i = color j) (h : t i = t j) : i = j :=
    hb (Prod.ext (congrArg Prod.snd hij) h)
  have ext (c : Fin d × Fin d) :
      ∃ σ : Equiv.Perm G.X, ∀ i, color i = c → σ (s i) = t i := by
    obtain ⟨σ,hσ⟩ := Equiv.Perm.exists_extending_pair (fun i : {i // color i = c} => s i.val)
      (fun i => t i.val)
      (fun i j he => Subtype.ext (left (i.property.trans j.property.symm) he))
      (fun i j he => Subtype.ext (right (i.property.trans j.property.symm) he))
    exact ⟨σ,fun i hi => hσ ⟨i,hi⟩⟩
  choose σ hσ using ext
  choose p hp weight load using fun c => h (σ c)
  refine ⟨fun i => p (color i) (s i),?_,fun _ => weight _ _,?_⟩
  · intro i x; rw [hp,hσ _ _ rfl]
  intro e he
  have hi : Function.Injective (fun i => (color i,s i)) :=
    fun _ _ h => left (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hall : Few (d*d) (fun _ : Fin d × Fin d => True) := by
    simpa using (Few.all (X:=Fin d × Fin d))
  have hh := hall.bind (fun c (u : (Fin d × Fin d) × G.X) => u.1 = c ∧ p c u.2 e ≠ 0)
    (fun c => ((load c e he).image (fun x => (c,x))).mono
      (fun u hu => ⟨u.2,hu.2,Prod.ext hu.1.symm rfl⟩))
  exact (hh.preimage _ hi).mono (fun i h => ⟨color i,trivial,rfl,h⟩)

structure Coordinates (G : Chart C) : Prop where
  full : ∀ i, G.atV i C.one = 1
  diag : ∀ i, G.atV i (G.point i) = 1
  span : Submodule.span Bit (Set.range G.point) = ⊤

theorem chart_sites (r : ℕ) : Set.range (chart r).point = sites r := by
  induction r with
  | zero =>
    change Set.range (fun _ : Unit => (1:Bit)) = {(1:Bit)}
    simp
  | succ r ih =>
    change Set.range (fun x : Bool × (chart r).X => put x.1 ((chart r).point x.2)) =
      (LinearMap.inl Bit (cube r).V (cube r).V) '' sites r ∪
        (LinearMap.inr Bit (cube r).V (cube r).V) '' sites r
    rw [← ih]
    apply Set.Subset.antisymm
    · rintro _ ⟨⟨b,x⟩,rfl⟩
      cases b
      · exact Or.inl ⟨_,⟨x,rfl⟩,rfl⟩
      · exact Or.inr ⟨_,⟨x,rfl⟩,rfl⟩
    · rintro _ (⟨_,⟨x,rfl⟩,rfl⟩|⟨_,⟨x,rfl⟩,rfl⟩)
      · exact ⟨(false,x),rfl⟩
      · exact ⟨(true,x),rfl⟩

theorem coordinates (r : ℕ) : Coordinates (chart r) := by
  induction r with
  | zero =>
    exact ⟨fun _ => rfl,fun _ => rfl,by rw [chart_sites,span_sites]⟩
  | succ r ih =>
    constructor
    · rintro ⟨b,i⟩
      cases b <;> exact ih.full i
    · rintro ⟨b,i⟩
      cases b <;> exact ih.diag i
    · rw [chart_sites,span_sites]

abbrev Selected (G : Chart C) (z : Dual Bit C.V) := {i // z (G.point i) ≠ 0}

theorem Coordinates.expand {G : Chart C} (h : Coordinates G) (z : Dual Bit C.V) (a : C.V) :
    ∑ i : Selected G z, G.atV i.val a = z a := by
  rw [← LinearMap.sum_apply]
  suffices he : ∑ i : Selected G z, G.atV i.val = z by rw [he]
  apply LinearMap.ext_on h.span
  rintro _ ⟨i,rfl⟩
  rw [LinearMap.sum_apply]
  by_cases hi : z (G.point i) = 0
  · rw [hi]
    apply sum_eq_zero
    intro j _
    exact G.eval _ _ (fun he => j.property (by rw [he,hi]))
  · rw [sum_eq_single (⟨i,hi⟩ : Selected G z),h.diag]
    · exact ((bit_cases _).resolve_left hi).symm
    · intro j _ hj
      exact G.eval _ _ (fun he => hj (Subtype.ext he))
    · simp

theorem Coordinates.pair {G : Chart C} (h : Coordinates G) (z : Dual Bit C.V)
    (hz : z C.one = 0) :
    ∃ k : ℕ, Nonempty ((Fin k × Bool) ≃ Selected G z) := by
  have he := h.expand z C.one
  simp only [h.full,sum_const,card_univ,nsmul_eq_mul,mul_one,hz] at he
  obtain ⟨k,hk⟩ := (ZMod.natCast_eq_zero_iff _ 2).mp he
  exact ⟨k, Fintype.card_eq.mp (by rw [Fintype.card_prod,Fintype.card_bool,
    Fintype.card_fin,hk,mul_comm])⟩

theorem Routed.extend {G : Chart C} {n d w : ℕ} (h : Routed G n) (coord : Coordinates G)
    [Fintype J] (z : J → Dual Bit C.V) (hz : ∀ j, z j C.one = 0)
    (hw : ∀ j, Few w (fun x => z j (G.point x) ≠ 0))
    (hd : ∀ x, Few d (fun j => z j (G.point x) ≠ 0)) :
    ∃ p : J → Dual Bit C.E, (∀ j a, p j (C.cut a) = z j a) ∧
      (∀ j, Sparse G.units (p j) ((w/2)*n)) ∧
      ∀ e ∈ G.units, Few (d*d*4) (fun j => p j e ≠ 0) := by
  choose k hpair using fun j => coord.pair (z j) (hz j)
  let f (j : J) := (hpair j).some
  let u (b : Bool) (i : Σ j, Fin (k j)) := (f i.1 (i.2,b)).val
  have fiber (b : Bool) (x : G.X) : Few d (fun i => u b i = x) := by
    apply (hd x).pull Sigma.fst
    · intro i hi
      rw [← hi]
      exact (f i.1 (i.2,b)).property
    · rintro ⟨i,a⟩ ⟨j,t⟩ ha ht hij
      change i = j at hij
      subst j
      have hh : (a,b) = (t,b) := (f i).injective (Subtype.ext (ha.trans ht.symm))
      rw [show a = t from congrArg Prod.fst hh]
  obtain ⟨q,hq,hwq,hdq⟩ := h.packets _ _ (fiber true) (fiber false)
  refine ⟨fun j => ∑ i : Fin (k j), q ⟨j,i⟩, ?_,?_,?_⟩
  · intro j a
    rw [← coord.expand (z j), ← Equiv.sum_comp (f j),Fintype.sum_prod_type,LinearMap.sum_apply]
    apply sum_congr rfl
    intro i _
    rw [hq,CharTwo.sub_eq_add,Fintype.sum_bool]
  · intro j
    have hk := Fintype.card_congr (f j)
    rw [Fintype.card_prod,Fintype.card_fin,Fintype.card_bool] at hk
    have hb : Fintype.card (Selected G (z j)) ≤ w := (hw j).card
    have hl : Few (w/2) (fun _ : Fin (k j) => True) :=
      Few.all.weaken (by rw [Fintype.card_fin]; omega)
    apply (hl.bind (fun i e => e ∈ G.units ∧ q ⟨j,i⟩ e ≠ 0) (fun _ => hwq _)).mono
    rintro e ⟨he,hn⟩
    rw [LinearMap.sum_apply] at hn
    obtain ⟨i,_,hi⟩ := exists_ne_zero_of_sum_ne_zero hn
    exact ⟨i,trivial,he,hi⟩
  · intro e he
    apply ((hdq e he).image Sigma.fst).mono
    intro j hj
    rw [LinearMap.sum_apply] at hj
    obtain ⟨i,_,hi⟩ := exists_ne_zero_of_sum_ne_zero hj
    exact ⟨⟨j,i⟩,hi,rfl⟩
