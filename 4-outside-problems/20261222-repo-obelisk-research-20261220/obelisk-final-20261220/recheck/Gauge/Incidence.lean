import Routing

/-! Star and face incidence in the recursive routed cubes. -/
noncomputable section
namespace B03a.Gauge
open Module Finset
open scoped Classical
variable {C : Cube Bit}

structure Local (G : Chart C) (r : ℕ) : Prop where
  coords : Coordinates G
  vertex : C.vertex = Set.range G.atV
  edgeRow : ∀ p ∈ C.edge, Sparse G.units p 1
  edgeCol : ∀ e ∈ G.units, Few 1 (fun p => p ∈ C.edge ∧ p e ≠ 0)
  starRow : ∀ x, Few r (fun p => p ∈ C.edge ∧ p (C.cut (G.point x)) ≠ 0)
  starCol : ∀ p ∈ C.edge, Few 2 (fun x => p (C.cut (G.point x)) ≠ 0)
  faceRow : ∀ p ∈ C.faces, Sparse G.units p 4
  faceCol : ∀ e ∈ G.units, Few r (fun p => p ∈ C.faces ∧ p e ≠ 0)

def up (G : Chart C) (x : G.X) := liftV G x false true

theorem other_h (b : Bool) (p : Dual Bit C.E) :
    liftH C b p = (LinearMap.fst Bit (C.E × C.E) C.V).dualMap ((sideL C.E b).dualMap p) := by
  apply LinearMap.ext
  intro e
  change p (sideL C.E b e.1) + 0 = p (sideL C.E b e.1)
  rw [add_zero]

theorem other_v (G : Chart C) (x : G.X) :
    up G x = (LinearMap.snd Bit (C.E × C.E) C.V).dualMap (G.atV x) := by
  apply LinearMap.ext
  intro e
  change 0 + G.atV x e.2 = G.atV x e.2
  rw [zero_add]

theorem edge_cases {G : Chart C} {r : ℕ} (h : Local G r)
    {p : Dual Bit C.double.E} (hp : p ∈ C.double.edge) :
    (∃ b q, q ∈ C.edge ∧ liftH C b q = p) ∨ ∃ x, up G x = p := by
  rcases hp with ⟨_,(⟨q,hq,rfl⟩|⟨q,hq,rfl⟩),rfl⟩|⟨q,hq,rfl⟩
  · exact Or.inl ⟨false,q,hq,other_h false q⟩
  · exact Or.inl ⟨true,q,hq,other_h true q⟩
  · rw [h.vertex] at hq
    obtain ⟨x,rfl⟩ := hq
    exact Or.inr ⟨x,other_v G x⟩

theorem unit_cases {G : Chart C} {e : C.double.E} (he : e ∈ G.double.units) :
    (∃ b x, x ∈ G.units ∧ hor C b x = e) ∨ ∃ i, vert G i = e := by
  rcases he with (⟨x,hx,rfl⟩|⟨x,hx,rfl⟩)|hi
  · exact Or.inl ⟨false,x,hx,rfl⟩
  · exact Or.inl ⟨true,x,hx,rfl⟩
  · exact Or.inr hi

theorem eval_hstar (G : Chart C) (b d : Bool) (p : Dual Bit C.E) (i : G.X) :
    liftH C b p (C.double.cut (G.double.point (d,i))) =
      if b = d then p (C.cut (G.point i)) else 0 := by
  cases b <;> cases d
  · change p (C.cut (G.point i)) + 0 = _; simp
  · change p (C.cut 0) + 0 = _; simp
  · change p (C.cut 0) + 0 = _; simp
  · change p (C.cut (G.point i)) + 0 = _; simp

theorem eval_vstar (G : Chart C) (d : Bool) (i j : G.X) (h : i ≠ j) :
    up G i (C.double.cut (G.double.point (d,j))) = 0 := by
  cases d
  · change 0 + G.atV i (G.point j - 0) = 0; simp [G.eval i j h]
  · change 0 + G.atV i (0 - G.point j) = 0; simp [G.eval i j h]

theorem eval_sq_h (p : Dual Bit C.E) (b : Bool) (e : C.E) :
    square C.cut p (hor C b e) = p e := by
  cases b <;> simp [hor,put,square_apply,CharTwo.neg_eq]

theorem eval_sq_v (p : Dual Bit C.E) (G : Chart C) (i : G.X) :
    square C.cut p (vert G i) = p (C.cut (G.point i)) := by
  simp [vert,square_apply,CharTwo.neg_eq]

theorem lower_eq (p : Dual Bit C.E) : lower Bit C.E C.V p = liftH C false p := by
  rw [other_h]
  rfl

theorem Local.double {G : Chart C} {r : ℕ} (h : Local G r) (hc : Coordinates G.double) :
    Local G.double (r+1) where
  coords := hc
  vertex := by
    change both C.vertex C.vertex = _
    rw [h.vertex]
    apply Set.Subset.antisymm
    · rintro _ (⟨_,⟨x,rfl⟩,rfl⟩|⟨_,⟨x,rfl⟩,rfl⟩)
      · exact ⟨(false,x),rfl⟩
      · exact ⟨(true,x),rfl⟩
    · rintro _ ⟨⟨b,x⟩,rfl⟩
      cases b
      · exact Or.inl ⟨_,⟨x,rfl⟩,rfl⟩
      · exact Or.inr ⟨_,⟨x,rfl⟩,rfl⟩
  edgeRow := by
    intro p hp
    rcases edge_cases h hp with ⟨b,q,hq,rfl⟩|⟨x,rfl⟩
    · exact sparse_h G b (h.edgeRow q hq)
    · exact sparse_v G _ _ _
  edgeCol := by
    intro e he
    rcases unit_cases he with ⟨b,x,hx,rfl⟩|⟨i,rfl⟩
    · apply ((h.edgeCol x hx).image (liftH C b)).mono
      rintro p ⟨hp,hn⟩
      rcases edge_cases h hp with ⟨d,q,hq,rfl⟩|⟨i,rfl⟩
      · rw [eval_hor] at hn
        split at hn
        · subst d; exact ⟨q,⟨hq,hn⟩,rfl⟩
        · contradiction
      · exact (hn (eval_vh ..)).elim
    · apply (Few.single (up G i)).mono
      rintro p ⟨hp,hn⟩
      rcases edge_cases h hp with ⟨d,q,hq,rfl⟩|⟨j,rfl⟩
      · exact (hn (eval_hv ..)).elim
      · by_cases he : j = i
        · rw [he]
        · exact (hn (eval_vert G _ _ _ _ he)).elim
  starRow := by
    rintro ⟨b,i⟩
    apply (((h.starRow i).image (liftH C b)).union (Few.single (up G i))).mono
    rintro p ⟨hp,hn⟩
    rcases edge_cases h hp with ⟨d,q,hq,rfl⟩|⟨j,rfl⟩
    · rw [eval_hstar] at hn
      split at hn
      · subst d; exact Or.inl ⟨q,⟨hq,hn⟩,rfl⟩
      · contradiction
    · by_cases he : j = i
      · exact Or.inr (congrArg (up G) he)
      · exact (hn (eval_vstar G b j i he)).elim
  starCol := by
    intro p hp
    rcases edge_cases h hp with ⟨b,q,hq,rfl⟩|⟨i,rfl⟩
    · apply ((h.starCol q hq).image (fun x => (b,x))).mono
      rintro ⟨d,j⟩ hn
      rw [eval_hstar] at hn
      split at hn
      · subst d; exact ⟨j,hn,rfl⟩
      · contradiction
    · apply ((Few.all (X:=Bool)).image (fun b => (b,i))).mono
      rintro ⟨d,j⟩ hn
      by_cases he : i = j
      · exact ⟨d,trivial,Prod.ext rfl he⟩
      · exact (hn (eval_vstar G d i j he)).elim
  faceRow := by
    rintro _ (⟨p,hp,rfl⟩|⟨p,hp,rfl⟩)
    · rw [lower_eq]
      exact sparse_h G false (h.faceRow p hp)
    · have hh := ((Few.all (X:=Bool)).bind (fun b y => ∃ e, (e ∈ G.units ∧ p e ≠ 0)
          ∧ hor C b e = y) (fun b => Few.image (h.edgeRow p hp) (hor C b)))
      apply (hh.union ((h.starCol p hp).image (vert G))).mono
      rintro e ⟨he,hn⟩
      rcases unit_cases he with ⟨b,x,hx,rfl⟩|⟨i,rfl⟩
      · erw [eval_sq_h p b x] at hn
        exact Or.inl ⟨b,trivial,x,⟨hx,hn⟩,rfl⟩
      · erw [eval_sq_v p G i] at hn
        exact Or.inr ⟨i,hn,rfl⟩
  faceCol := by
    intro e he
    rcases unit_cases he with ⟨b,x,hx,rfl⟩|⟨i,rfl⟩
    · apply (((h.faceCol x hx).image (liftH C false)).union
        ((h.edgeCol x hx).image (square C.cut))).mono
      rintro _ ⟨(⟨p,hp,rfl⟩|⟨p,hp,rfl⟩),hn⟩
      · rw [lower_eq,eval_hor] at hn
        split at hn
        · exact Or.inl ⟨p,⟨hp,hn⟩,(lower_eq p).symm⟩
        · contradiction
      · erw [eval_sq_h p b x] at hn
        exact Or.inr ⟨p,⟨hp,hn⟩,rfl⟩
    · apply (((h.starRow i).image (square C.cut)).weaken (Nat.le_succ _)).mono
      rintro _ ⟨(⟨p,hp,rfl⟩|⟨p,hp,rfl⟩),hn⟩
      · rw [lower_eq,eval_hv] at hn
        contradiction
      · erw [eval_sq_v p G i] at hn
        exact ⟨p,⟨hp,hn⟩,rfl⟩

theorem cube_incidence (r : ℕ) : Local (chart r) r := by
  induction r with
  | zero =>
    refine ⟨coordinates _,?_,?_,?_,?_,?_,?_,?_⟩
    · change {(LinearMap.id : Bit →ₗ[Bit] Bit)} =
        Set.range (fun _ : Unit => (LinearMap.id : Bit →ₗ[Bit] Bit))
      simp
    · exact fun _ h => (Set.notMem_empty _ h).elim
    · exact fun _ h => (Set.notMem_empty _ h).elim
    · exact fun _ => Few.none (fun _ h => Set.notMem_empty _ h.1)
    · exact fun _ h => (Set.notMem_empty _ h).elim
    · exact fun _ h => (Set.notMem_empty _ h).elim
    · exact fun _ h => (Set.notMem_empty _ h).elim
  | succ r ih => exact ih.double (coordinates (r+1))

structure Rect {A B : Type} (S : Set A) (T : Set B) (R : A → B → Prop) (w d : ℕ) : Prop where
  row : ∀ a ∈ S, Few w (fun b => b ∈ T ∧ R a b)
  col : ∀ b ∈ T, Few d (fun a => a ∈ S ∧ R a b)

namespace Rect
variable {A B A' B' D E : Type} {S : Set A} {T : Set B} {R : A → B → Prop}
  {S' : Set A'} {T' : Set B'} {R' : A' → B' → Prop} {w d w' d' : ℕ}

theorem flip (h : Rect S T R w d) : Rect T S (fun b a => R a b) d w := ⟨h.col,h.row⟩

theorem diag (h : Rect S T R w d) (g : Rect S' T' R' w d)
    (f : A → D) (f' : A' → D) (j : B → E) (j' : B' → E) (U : D → E → Prop)
    (a : ∀ x y, U (f x) (j y) → R x y) (b : ∀ x y, ¬ U (f x) (j' y))
    (c : ∀ x y, ¬ U (f' x) (j y)) (e : ∀ x y, U (f' x) (j' y) → R' x y) :
    Rect (f '' S ∪ f' '' S') (j '' T ∪ j' '' T') U w d := by
  constructor
  · rintro _ (⟨x,hx,rfl⟩|⟨x,hx,rfl⟩)
    · apply ((h.row x hx).image j).mono
      rintro _ ⟨(⟨y,hy,rfl⟩|⟨y,hy,rfl⟩),hn⟩
      · exact ⟨y,⟨hy,a x y hn⟩,rfl⟩
      · exact (b _ _ hn).elim
    · apply ((g.row x hx).image j').mono
      rintro _ ⟨(⟨y,hy,rfl⟩|⟨y,hy,rfl⟩),hn⟩
      · exact (c _ _ hn).elim
      · exact ⟨y,⟨hy,e x y hn⟩,rfl⟩
  · rintro _ (⟨y,hy,rfl⟩|⟨y,hy,rfl⟩)
    · apply ((h.col y hy).image f).mono
      rintro _ ⟨(⟨x,hx,rfl⟩|⟨x,hx,rfl⟩),hn⟩
      · exact ⟨x,⟨hx,a x y hn⟩,rfl⟩
      · exact (c _ _ hn).elim
    · apply ((g.col y hy).image f').mono
      rintro _ ⟨(⟨x,hx,rfl⟩|⟨x,hx,rfl⟩),hn⟩
      · exact (b _ _ hn).elim
      · exact ⟨x,⟨hx,e x y hn⟩,rfl⟩

theorem shared (h : Rect S T R w d) {U : A' → B → Prop}
    (g : Rect S' T U w' d') (f : A → D) (f' : A' → D) (V : D → B → Prop)
    (a : ∀ x y, V (f x) y → R x y) (b : ∀ x y, V (f' x) y → U x y) :
    Rect (f '' S ∪ f' '' S') T V (max w w') (d+d') := by
  constructor
  · rintro _ (⟨x,hx,rfl⟩|⟨x,hx,rfl⟩)
    · exact ((h.row x hx).weaken (le_max_left ..)).mono (fun y hy => ⟨hy.1,a x y hy.2⟩)
    · exact ((g.row x hx).weaken (le_max_right ..)).mono (fun y hy => ⟨hy.1,b x y hy.2⟩)
  · intro y hy
    apply (((h.col y hy).image f).union ((g.col y hy).image f')).mono
    rintro _ ⟨(⟨x,hx,rfl⟩|⟨x,hx,rfl⟩),hn⟩
    · exact Or.inl ⟨x,⟨hx,a x y hn⟩,rfl⟩
    · exact Or.inr ⟨x,⟨hx,b x y hn⟩,rfl⟩

theorem weaken (h : Rect S T R w d) (a : w ≤ w') (b : d ≤ d') :
    Rect S T R w' d' := ⟨fun x hx => (h.row x hx).weaken a,fun y hy => (h.col y hy).weaken b⟩
end Rect

inductive Physical : {E : Type} → [AddCommGroup E] → [Module Bit E] →
    Set E → Set (Dual Bit E) → (E → ℕ) → Prop
  | empty : Physical (∅ : Set EmptySpace) ∅ (fun _ => 0)
  | cubeAx (r : ℕ) : Physical (chart r).units (cube r).edge (cube r).v
  | pair {D E : Type} [AddCommGroup D] [Module Bit D] [AddCommGroup E] [Module Bit E]
      {s : Set D} {t : Set E} {u : Set (Dual Bit D)} {v : Set (Dual Bit E)}
      {w : D → ℕ} {z : E → ℕ} (a : Physical s u w) (b : Physical t v z) :
      Physical (join_sites s t Bit) (both u v) (fun x => w x.1 + z x.2)

variable {I J : Type} [Fintype I]

structure SparseGauge (G : Gadget (I → Bit)) (S : Set (I → Bit))
    (z : J → Dual Bit (I → Bit)) (k r w d : ℕ) where
  cov : Set (Dual Bit G.E)
  vec : Set G.E
  path : J → Dual Bit G.E
  cert : Certificate G.T G.c G.X G.P S wt G.v
  physical : Physical vec cov G.v
  size : 2 * finrank Bit G.E = k * (r * 2^r)
  boundary : ∀ j a, path j (G.c a) = z j (G.T a)
  data : Rect G.X Set.univ (fun x i => G.T x i ≠ 0) 1 k
  star : Rect G.X cov (fun x p => p (G.c x) ≠ 0) r 2
  face : Rect G.P vec (fun p e => p e ≠ 0) 4 r
  lanes : Rect vec Set.univ (fun e j => path j e ≠ 0) (d*d*4) (k*((w/2)*(2*r)))

def Gadget.join (A B : Gadget (I → Bit)) : Gadget (I → Bit) where
  W := A.W × B.W
  E := A.E × B.E
  T := A.T.coprod B.T
  c := A.c.prodMap B.c
  X := join_sites A.X B.X Bit
  P := both A.P B.P
  v := fun e => A.v e.1 + B.v e.2

variable {A B : Gadget (I → Bit)} {k l r w d : ℕ} {S R : Set (I → Bit)}
    {z : J → Dual Bit (I → Bit)}

def SparseGauge.join (h : SparseGauge A S z k r w d) (g : SparseGauge B R z l r w d) :
    SparseGauge (A.join B) (S ∪ R) z (k+l) r w d where
  cov := both h.cov g.cov
  vec := join_sites h.vec g.vec Bit
  path := fun j => (h.path j).coprod (g.path j)
  cert := h.cert.join g.cert wt_add
  physical := h.physical.pair g.physical
  size := by
    change 2 * finrank Bit (A.E × B.E) = _
    rw [finrank_prod,mul_add,h.size,g.size,add_mul]
  boundary := by
    rintro j ⟨a,b⟩
    change h.path j (A.c a) + g.path j (B.c b) = z j (A.T a + B.T b)
    rw [h.boundary,g.boundary,map_add]
  data := by
    have h' := h.data.shared g.data (LinearMap.inl Bit A.W B.W) (LinearMap.inr Bit A.W B.W)
      (fun x i => (A.T.coprod B.T) x i ≠ 0)
      (by intro x i; simp [LinearMap.coprod_apply]) (by intro x i; simp [LinearMap.coprod_apply])
    rw [max_self] at h'
    exact h'
  star := by
    apply h.star.diag g.star (LinearMap.inl Bit A.W B.W) (LinearMap.inr Bit A.W B.W)
      (LinearMap.fst Bit A.E B.E).dualMap (LinearMap.snd Bit A.E B.E).dualMap
      (fun x p => p (A.c.prodMap B.c x) ≠ 0)
    · exact fun _ _ => id
    · intro x y; change ¬y (B.c 0) ≠ 0; simp
    · intro x y; change ¬y (A.c 0) ≠ 0; simp
    · exact fun _ _ => id
  face := by
    apply h.face.diag g.face (LinearMap.fst Bit A.E B.E).dualMap
      (LinearMap.snd Bit A.E B.E).dualMap (LinearMap.inl Bit A.E B.E)
      (LinearMap.inr Bit A.E B.E) (fun p e => p e ≠ 0)
    · exact fun _ _ => id
    · intro x y; exact fun hh => hh (map_zero x)
    · intro x y; exact fun hh => hh (map_zero x)
    · exact fun _ _ => id
  lanes := by
    have h' := h.lanes.shared g.lanes (LinearMap.inl Bit A.E B.E) (LinearMap.inr Bit A.E B.E)
      (fun e j => (h.path j).coprod (g.path j) e ≠ 0)
      (by intro x j; simp [LinearMap.coprod_apply]) (by intro x j; simp [LinearMap.coprod_apply])
    rw [max_self,← add_mul] at h'
    exact h'

def sparse_empty : SparseGauge (emptyGadget (I → Bit)) ∅ z 0 r w d where
  cov := ∅
  vec := ∅
  path := fun _ => 0
  cert := empty_certificate wt wt_zero
  physical := .empty
  size := by change 2 * finrank Bit (Fin 0 → Bit) = _; simp
  boundary := fun j _ => (map_zero (z j)).symm
  data := ⟨fun _ h => (Set.notMem_empty _ h).elim,
    fun _ _ => Few.none (fun _ h => Set.notMem_empty _ h.1)⟩
  star := ⟨fun _ h => (Set.notMem_empty _ h).elim,fun _ h => (Set.notMem_empty _ h).elim⟩
  face := ⟨fun _ h => (Set.notMem_empty _ h).elim,fun _ h => (Set.notMem_empty _ h).elim⟩
  lanes := ⟨fun _ h => (Set.notMem_empty _ h).elim,
    fun _ _ => Few.none (fun _ h => Set.notMem_empty _ h.1)⟩

theorem chart_card (r : ℕ) : Fintype.card (chart r).X = 2^r := by
  induction r with
  | zero => change Fintype.card Unit = _; simp
  | succ r ih =>
    change Fintype.card (Bool × (chart r).X) = _
    rw [Fintype.card_prod,Fintype.card_bool,ih,pow_succ,mul_comm]

variable [DecidableEq I]

def unitVec (i : I) : I → Bit := Pi.single i (1:Bit)

def attach (G : Chart C) (f : I ↪ G.X) (s : I → Bit) : C.V →ₗ[Bit] (I → Bit) :=
  LinearMap.pi (fun i => s i • G.atV (f i))

omit [Fintype I] [DecidableEq I] in
theorem attach_apply (G : Chart C) (f : I ↪ G.X) (s : I → Bit) (x : G.X) (i : I) :
    attach G f s (G.point x) i = s i * G.atV (f i) (G.point x) := rfl

omit [Fintype I] [DecidableEq I] in
theorem only_site (G : Chart C) (f : I ↪ G.X) (s : I → Bit) (x : G.X) (i : I)
    (h : attach G f s (G.point x) i ≠ 0) : f i = x := by
  by_contra he
  exact h (by rw [attach_apply,G.eval _ _ he,mul_zero])

theorem point_image (G : Chart C) (f : I ↪ G.X) (s : I → Bit) (x : G.X) :
    attach G f s (G.point x) = 0 ∨
      ∃ i, f i = x ∧ attach G f s (G.point x) = unitVec i := by
  by_cases hz : attach G f s (G.point x) = 0
  · exact Or.inl hz
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hz
  have h := only_site G f s x i hi
  refine Or.inr ⟨i,h,?_⟩
  funext j
  by_cases hj : j = i
  · subst j
    rw [unitVec,Pi.single_eq_same]
    exact (bit_cases _).resolve_left hi
  · rw [unitVec,Pi.single_eq_of_ne hj]
    exact by_contra fun hn => hj (f.injective ((only_site G f s x j hn).trans h.symm))

omit [Fintype I] [DecidableEq I] in
theorem attach_rect (G : Chart C) (f : I ↪ G.X) (s : I → Bit) :
    Rect (Set.range G.point) Set.univ (fun x i => attach G f s x i ≠ 0) 1 1 := by
  constructor
  · rintro _ ⟨x,rfl⟩
    apply ((Few.single x).preimage f f.injective).mono
    exact fun i h => only_site G f s x i h.2
  · intro i _
    apply (Few.single (G.point (f i))).mono
    rintro _ ⟨⟨x,rfl⟩,h⟩
    exact congrArg G.point (only_site G f s x i h).symm

theorem attach_weight (G : Chart C) (f : I ↪ G.X) (s : I → Bit) :
    ∀ x ∈ Set.range G.point, wt (attach G f s x) ≤ 1 := by
  rintro _ ⟨x,rfl⟩
  rcases point_image G f s x with he|⟨i,_,he⟩
  · rw [he,wt_zero]; omega
  · rw [he,wt,Finset.sum_eq_single i]
    · split <;> omega
    · intro j _ hj; simp [unitVec,Pi.single_eq_of_ne hj]
    · simp

omit [Fintype I] [DecidableEq I] in
theorem attach_full (G : Chart C) (h : Coordinates G) (f : I ↪ G.X) (s : I → Bit) :
    attach G f s C.one = s := by
  funext i
  change s i * G.atV (f i) C.one = _
  rw [h.full,mul_one]

variable [Fintype J]

def ZLight (z : J → Dual Bit (I → Bit)) (w d : ℕ) :=
  Rect Set.univ Set.univ (fun j i => z j (unitVec i) ≠ 0) w d

omit [Fintype J] in
theorem attach_light (G : Chart C) (f : I ↪ G.X) (s : I → Bit) (hz : ZLight z w d) :
    Rect Set.univ Set.univ (fun j x => z j (attach G f s (G.point x)) ≠ 0) w d := by
  constructor
  · intro j _
    apply (((show Rect _ _ _ _ _ from hz).row j trivial).image f).mono
    rintro x ⟨_,hn⟩
    rcases point_image G f s x with he|⟨i,hi,he⟩
    · rw [he,map_zero] at hn; contradiction
    · rw [he] at hn
      exact ⟨i,⟨trivial,hn⟩,hi⟩
  · intro x _
    rcases point_image G f s x with he|⟨i,_,he⟩
    · rw [he]
      exact Few.none (fun j h => h.2 (map_zero _))
    · rw [he]
      exact (show Rect _ _ _ _ _ from hz).col i trivial

theorem sparse_one (hm : Fintype.card I ≤ 2^r) (hz : ZLight z w d)
    (s : I → Bit) (hs : ∀ j, z j s = 0) :
    ∃ G : Gadget (I → Bit), Nonempty (SparseGauge G {s} z 1 r w d) := by
  let G := chart r
  let f : I ↪ G.X := (Function.Embedding.nonempty_of_card_le
    (show Fintype.card I ≤ Fintype.card (chart r).X by rw [chart_card]; exact hm)).some
  have hf := attach_full G (coordinates r) f s
  have h := attach_light G f s hz
  obtain ⟨p,hp,hw,hd⟩ := (cube_routing r).extend (coordinates r)
    (fun j => (z j).comp (attach G f s))
    (fun j => by rw [LinearMap.comp_apply,hf];exact hs j)
    (w:=w) (d:=d)
    (fun j => (h.row j trivial).mono (fun _ hx => ⟨trivial,hx⟩))
    (fun i => (h.col i trivial).mono (fun _ hx => ⟨trivial,hx⟩))
  let A : Gadget (I → Bit) := {
    W := (cube r).V
    E := (cube r).E
    T := attach G f s
    c := (cube r).cut
    X := Set.range G.point
    P := (cube r).faces
    v := (cube r).v }
  have hloc := cube_incidence r
  refine ⟨A,⟨{
    cov := (cube r).edge, vec := G.units, path := p,
    physical := .cubeAx r, size := ?_, boundary := hp, data := attach_rect G f s,
    star := ?_,face := ⟨hloc.faceRow,hloc.faceCol⟩,lanes := ?_,cert := ?_}⟩⟩
  · have hc := cube_certificate wt wt_zero wt_add r (attach G f s)
      (by rw [← chart_sites];exact attach_weight G f s)
    rw [hf,← chart_sites] at hc
    exact hc
  · exact (cube_edges r).trans (one_mul _).symm
  · constructor
    · rintro _ ⟨x,rfl⟩; exact hloc.starRow x
    · intro q hq
      apply ((hloc.starCol _ hq).image G.point).mono
      rintro _ ⟨⟨x,rfl⟩,hn⟩
      exact ⟨x,hn,rfl⟩
  · rw [one_mul]
    exact ⟨fun e he => (hd e he).mono (fun _ hj => hj.2),
      fun j _ => hw j⟩

theorem sparse_family (hm : Fintype.card I ≤ 2^r) (hz : ZLight z w d)
    (s : Fin k → I → Bit) (hs : ∀ i j, z j (s i) = 0) :
    ∃ G : Gadget (I → Bit), Nonempty (SparseGauge G (Set.range s) z k r w d) := by
  induction k with
  | zero =>
    rw [Set.range_eq_empty]
    exact ⟨_,⟨sparse_empty⟩⟩
  | succ k ih =>
    obtain ⟨A,⟨hA⟩⟩ := ih (s ∘ Fin.succ) (fun i => hs i.succ)
    obtain ⟨B,⟨hB⟩⟩ := sparse_one hm hz _ (hs 0)
    have he : Set.range s = Set.range (s ∘ Fin.succ) ∪ {s 0} := by
      apply Set.Subset.antisymm
      · rintro _ ⟨i,rfl⟩
        exact Fin.cases (Or.inr rfl) (fun j => Or.inl ⟨j,rfl⟩) i
      · rintro _ (⟨i,rfl⟩|rfl)
        · exact Set.mem_range_self i.succ
        · exact Set.mem_range_self 0
    rw [he]
    exact ⟨_,⟨hA.join hB⟩⟩

#print axioms B03a.Gauge.cube_routing
#print axioms B03a.Gauge.cube_incidence
#print axioms B03a.Gauge.Routed.extend
#print axioms B03a.Gauge.sparse_family
end B03a.Gauge
