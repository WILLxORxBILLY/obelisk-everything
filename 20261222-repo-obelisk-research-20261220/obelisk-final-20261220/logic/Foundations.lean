import Mathlib.Data.Fintype.Card
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.Group.Action.Defs

/-! Fixed deterministic response obligations, exact memory, and paid observation. -/
namespace FixedFuture
noncomputable section
open Function
variable {H T U Y L M A R : Type}

/-- A row may itself be the entire function T → Y. All results count attained labels. -/
abbrev States (q : H → Y) := ↥(Set.range q)
def state (q : H → Y) := Set.rangeFactorization q
def Exact (q : H → Y) (e : H → L) := ∀ h k, e h = e k → q h = q k
def labels (q : H → Y) := Nat.card (States q)

theorem onto (q : H → Y) : Surjective (state q) := Set.rangeFactorization_surjective

instance finiteStates [Finite H] (q : H → Y) : Finite (States q) :=
  Finite.of_surjective _ (onto q)

theorem same (q : H → Y) (h k : H) : state q h = state q k ↔ q h = q k :=
  ⟨congrArg Subtype.val,fun he => Subtype.ext he⟩

theorem coarsest (q : H → Y) : Exact q (state q) := fun h k => (same q h k).mp

theorem trans {q : H → Y} {e : H → L} {f : H → M}
    (a : Exact q e) (b : Exact e f) : Exact q f := fun h k he => a h k (b h k he)

def factor {q : H → Y} {e : H → L} (_ : Exact q e) (l : States e) : States q :=
  state q (Classical.choose (onto e l))

theorem factor_state {q : H → Y} {e : H → L} (a : Exact q e) (h : H) :
    factor a (state e h) = state q h := by
  apply (same q _ _).mpr
  exact a _ _ ((same e _ _).mp (Classical.choose_spec (onto e (state e h))))

theorem factor_onto {q : H → Y} {e : H → L} (a : Exact q e) : Surjective (factor a) := by
  intro s
  obtain ⟨h,rfl⟩ := onto q s
  exact ⟨_,factor_state a h⟩

theorem universal (q : H → Y) (e : H → L) : Exact q e ↔
    ∃! d : States e → States q, ∀ h, d (state e h) = state q h := by
  constructor
  · intro a
    refine ⟨factor a,factor_state a,?_⟩
    intro d hd
    funext s
    obtain ⟨h,rfl⟩ := onto e s
    exact (hd h).trans (factor_state a h).symm
  · rintro ⟨d,hd,_⟩ h k he
    exact (same q h k).mp ((hd h).symm.trans
      ((congrArg d ((same e h k).mpr he)).trans (hd k)))

theorem factor_comp {q : H → Y} {e : H → L} {f : H → M}
    (a : Exact q e) (b : Exact e f) : factor (trans a b) = factor a ∘ factor b := by
  funext s
  obtain ⟨h,rfl⟩ := onto f s
  simp only [comp_apply,factor_state]

theorem lower [Finite H] {q : H → Y} {e : H → L} (a : Exact q e) :
    labels q ≤ labels e := Nat.card_le_card_of_surjective _ (factor_onto a)

theorem optimum_iff [Finite H] {q : H → Y} {e : H → L} (a : Exact q e) :
    labels e = labels q ↔ Exact e q := by
  constructor
  · intro hc h k he
    have hi := ((Nat.bijective_iff_surjective_and_card (factor a)).mpr
      ⟨factor_onto a,hc⟩).1
    apply (same e _ _).mp
    apply hi
    rw [factor_state,factor_state,same]
    exact he
  · intro b
    exact Nat.le_antisymm (lower b) (lower a)

theorem capacity [Finite H] (q : H → Y) (m : ℕ) :
    (∃ e : H → Fin m, Exact q e) ↔ labels q ≤ m := by
  constructor
  · rintro ⟨e,he⟩
    have hc := Nat.card_le_card_of_injective (Subtype.val : States e → Fin m) Subtype.val_injective
    rw [Nat.card_eq_fintype_card (α := Fin m),Fintype.card_fin] at hc
    exact (lower he).trans hc
  · intro h
    let _ := Fintype.ofFinite (States q)
    have h' : Fintype.card (States q) ≤ Fintype.card (Fin m) := by
      rw [Fintype.card_fin,← Nat.card_eq_fintype_card]
      exact h
    obtain ⟨i⟩ := Function.Embedding.nonempty_of_card_le h'
    exact ⟨i ∘ state q,fun u v huv => coarsest q u v (i.injective huv)⟩

/-- Observing two families on the same history is a common refinement. -/
def join (q : H → Y) (r : H → R) (h : H) := (q h,r h)
def columns (q : H → T → Y) (r : H → U → Y) (h : H) : T ⊕ U → Y :=
  Sum.elim (q h) (r h)

theorem join_iff (q : H → Y) (r : H → R) (e : H → L) :
    Exact (join q r) e ↔ Exact q e ∧ Exact r e :=
  ⟨fun a => ⟨fun h k he => congrArg Prod.fst (a h k he),
    fun h k he => congrArg Prod.snd (a h k he)⟩,
    fun a h k he => Prod.ext (a.1 h k he) (a.2 h k he)⟩

theorem columns_iff (q : H → T → Y) (r : H → U → Y) (e : H → L) :
    Exact (columns q r) e ↔ Exact (join q r) e := by
  rw [join_iff]
  constructor
  · intro a
    exact ⟨fun h k he => funext fun t => congrFun (a h k he) (.inl t),
      fun h k he => funext fun t => congrFun (a h k he) (.inr t)⟩
  · intro a h k he
    funext i
    cases i with
    | inl t => exact congrFun (a.1 h k he) t
    | inr u => exact congrFun (a.2 h k he) u

theorem refinement [Finite H] (q : H → T → Y) (r : H → U → Y) :
    labels q ≤ labels (columns q r) ∧
      (labels (columns q r) = labels q ↔ Exact r q) := by
  have hi : Exact (columns q r) (columns q r) := fun _ _ => id
  have hl := ((join_iff _ _ _).mp ((columns_iff _ _ _).mp hi)).1
  rw [optimum_iff hl,columns_iff,join_iff]
  exact ⟨lower hl,⟨And.right, fun h => ⟨fun _ _ => id,h⟩⟩⟩

/-- Independent histories realize the entire Cartesian product. -/
def product (q : H → Y) (r : M → R) (p : H × M) := (q p.1,r p.2)

theorem product_count (q : H → Y) (r : M → R) :
    labels (product q r) = labels q * labels r := by
  let f : States q × States r → States (product q r) := fun ⟨a,b⟩ =>
    ⟨(a.val,b.val), by
      obtain ⟨h,hh⟩ := a.property
      obtain ⟨m,hm⟩ := b.property
      exact ⟨(h,m),Prod.ext hh hm⟩⟩
  have hb : Bijective f := by
    constructor
    · intro a b he
      have h := congrArg Subtype.val he
      exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
    · intro x
      obtain ⟨⟨h,m⟩,rfl⟩ := onto (product q r) x
      exact ⟨(state q h,state r m),rfl⟩
  unfold labels
  rw [← Nat.card_prod]
  exact Nat.card_congr (Equiv.ofBijective f hb).symm

theorem join_bound [Finite H] (q : H → Y) (r : H → R) :
    labels (join q r) ≤ labels q * labels r := by
  let i : States (join q r) → States (product q r) := fun z => ⟨z.val,by
    obtain ⟨h,hh⟩ := z.property
    exact ⟨(h,h),hh⟩⟩
  rw [← product_count]
  exact Nat.card_le_card_of_injective i (fun _ _ h => Subtype.ext (congrArg (fun x : States (product q r) => x.val) h))

/-- A process between two contracts descends exactly when its output obligation
    cannot tell apart two histories identified by the input contract. -/
def Respects (q : H → Y) (r : M → R) (u : H → M) := Exact (r ∘ u) q

def descend {q : H → Y} {r : M → R} {u : H → M} (_ : Respects q r u)
    (s : States q) : States r := state r (u (Classical.choose (onto q s)))

theorem descend_state {q : H → Y} {r : M → R} {u : H → M}
    (a : Respects q r u) (h : H) : descend a (state q h) = state r (u h) :=
  (same r _ _).mpr (a _ _ ((same q _ _).mp (Classical.choose_spec (onto q (state q h)))))

theorem descends_iff (q : H → Y) (r : M → R) (u : H → M) :
    Respects q r u ↔ ∃! d : States q → States r, ∀ h, d (state q h) = state r (u h) := by
  constructor
  · intro a
    refine ⟨descend a,descend_state a,?_⟩
    intro d hd
    funext s
    obtain ⟨h,rfl⟩ := onto q s
    exact (hd h).trans (descend_state a h).symm
  · rintro ⟨d,hd,_⟩ h k he
    exact (same r _ _).mp ((hd h).symm.trans
      ((congrArg d ((same q h k).mpr he)).trans (hd k)))

theorem descend_comp {q : H → Y} {r : M → R} {s : A → L} {u : H → M} {v : M → A}
    (a : Respects q r u) (b : Respects r s v) :
    ∃ c : Respects q s (v ∘ u), descend c = descend b ∘ descend a := by
  have c : Respects q s (v ∘ u) := fun h k he => b _ _ (a h k he)
  refine ⟨c, ?_⟩
  funext x
  obtain ⟨h,rfl⟩ := onto q x
  simp only [comp_apply,descend_state]

/-- The prefix law can relate different horizons T and U. -/
theorem prefix_step (q : H → T → Y) (r : M → U → Y)
    (u : H → M) (prepend : U → T) (law : ∀ h t, r (u h) t = q h (prepend t)) :
    ∃! d : States q → States r, ∀ h, d (state q h) = state r (u h) := by
  apply (descends_iff q r u).mp
  intro h k he
  funext t
  exact (law h t).trans ((congrFun he _).trans (law k t).symm)

section Symmetry
variable {G : Type} [Group G] [MulAction G H]
variable {q : H → Y}

@[instance_reducible] def quotientAction (a : ∀ g : G, Respects q q (fun h => g • h)) :
    MulAction G (States q) where
  smul g := descend (a g)
  one_smul := by
    intro s
    obtain ⟨h,rfl⟩ := onto q s
    change descend (a 1) _ = _
    rw [descend_state,one_smul]
  mul_smul := by
    intro g k s
    obtain ⟨h,rfl⟩ := onto q s
    change descend (a (g*k)) _ = descend (a g) (descend (a k) _)
    rw [descend_state,descend_state,descend_state,mul_smul]

theorem equivariant (a : ∀ g : G, Respects q q (fun h => g • h)) (g : G) (h : H) :
    letI := quotientAction a
    g • state q h = state q (g • h) := descend_state (a g) h

theorem equivariant_factor {e : H → L} (b : Exact q e)
    (a : ∀ g : G, Respects q q (fun h => g • h))
    (c : ∀ g : G, Respects e e (fun h => g • h)) (g : G) (s : States e) :
    factor b (descend (c g) s) = descend (a g) (factor b s) := by
  obtain ⟨h,rfl⟩ := onto e s
  rw [descend_state,factor_state,factor_state,descend_state]

theorem response_symmetry [MulAction G T] [MulAction G Y]
    (m : H → T → Y) (law : ∀ (g : G) h t, m (g • h) (g • t) = g • m h t) (g : G) :
    Respects m m (fun h => g • h) := by
  intro h k he
  funext t
  have hl := law g h (g⁻¹ • t)
  have hr := law g k (g⁻¹ • t)
  rw [smul_inv_smul,he] at hl
  rw [smul_inv_smul] at hr
  exact hl.trans hr.symm
end Symmetry

/-- The exact extra alphabet needed after seeing a prior record. Codes can reuse
    a label on different prior fibres because the decoder also sees that prior. -/
abbrev Block (v : H → L) (l : States v) := {h // v h = l.val}

theorem conditional_capacity [Finite H] (q : H → Y) (v : H → L) (m : ℕ) :
    (∃ r : H → Fin m, Exact q (join v r)) ↔
      ∀ l : States v, labels (fun h : Block v l => q h.val) ≤ m := by
  constructor
  · rintro ⟨r,hr⟩ l
    apply (capacity _ _).mp
    refine ⟨fun h => r h.val,?_⟩
    intro h k he
    exact hr _ _ (Prod.ext (h.property.trans k.property.symm) he)
  · intro hm
    choose f hf using fun l => (capacity _ _).mpr (hm l)
    let g (h : H) := f (state v h) ⟨h,rfl⟩
    refine ⟨g,?_⟩
    have hg (l : States v) (h : H) (a : v h = l.val) : g h = f l ⟨h,a⟩ := by
      have hh : state v h = l := Subtype.ext a
      subst l
      rfl
    intro h k he
    have hv : v k = v h := (congrArg Prod.fst he).symm
    have hr : g h = g k := congrArg Prod.snd he
    rw [hg (state v h) h rfl,hg (state v h) k hv] at hr
    exact hf (state v h) ⟨h,rfl⟩ ⟨k,hv⟩ hr

/-- One non-mutating reading. The chooser knows only the prior view, and
    a single decoder must work on all histories. -/
def Paid (q : H → Y) (v : H → L) (legal : H → A → Prop)
    (cost : A → ℕ) (read : A → H → R) (budget : ℕ) : Prop :=
  ∃ choose : States v → A,
    (∀ h, legal h (choose (state v h)) ∧ cost (choose (state v h)) ≤ budget) ∧
    Exact q (join v (fun h => read (choose (state v h)) h))

theorem paid_iff (q : H → Y) (v : H → L) (legal : H → A → Prop)
    (cost : A → ℕ) (read : A → H → R) (budget : ℕ) :
    Paid q v legal cost read budget ↔ ∀ l : States v, ∃ a,
      (∀ h : Block v l, legal h.val a ∧ cost a ≤ budget) ∧
      Exact (fun h : Block v l => q h.val) (fun h => read a h.val) := by
  constructor
  · rintro ⟨f,hl,he⟩ l
    refine ⟨f l,?_,?_⟩
    · intro h
      have eq : state v h.val = l := Subtype.ext h.property
      simpa only [eq] using hl h.val
    · intro h k hh
      apply he h.val k.val
      refine Prod.ext (h.property.trans k.property.symm) ?_
      change read (f (state v h.val)) h.val = read (f (state v k.val)) k.val
      rw [show state v h.val = l from Subtype.ext h.property,
          show state v k.val = l from Subtype.ext k.property]
      exact hh
  · intro h
    choose f hl he using h
    refine ⟨f,fun x => hl (state v x) ⟨x,rfl⟩,?_⟩
    intro x y hxy
    have hv : v y = v x := (congrArg Prod.fst hxy).symm
    have hr : read (f (state v x)) x = read (f (state v y)) y := congrArg Prod.snd hxy
    rw [(same v y x).mpr hv] at hr
    exact he (state v x) ⟨x,rfl⟩ ⟨y,hv⟩ hr

theorem paid_bound [Finite H] [Finite R] {q : H → Y} {v : H → L}
    {legal : H → A → Prop} {cost : A → ℕ} {read : A → H → R} {budget : ℕ}
    (h : Paid q v legal cost read budget) (l : States v) :
    labels (fun x : Block v l => q x.val) ≤ Nat.card R := by
  obtain ⟨a,_,he⟩ := (paid_iff _ _ _ _ _ _).mp h l
  exact le_trans (lower he) (Nat.card_le_card_of_injective Subtype.val Subtype.val_injective)

namespace Selector
abbrev Bits := Bool × Bool × Bool
def prior (h : Bits) := h.1
def sensor (a : Bool) (h : Bits) := if a then h.2.2 else h.2.1
def goal (h : Bits) := sensor (prior h) h
def legal (_ : Bits) (_ : Bool) := True
def cost (_ : Bool) := 1

theorem price (b : ℕ) : Paid goal prior legal cost sensor b ↔ 1 ≤ b := by
  constructor
  · rintro ⟨_,h,_⟩
    exact (h (false,false,false)).2
  · intro hb
    refine ⟨Subtype.val,fun _ => ⟨trivial,hb⟩,?_⟩
    intro x y he
    exact congrArg Prod.snd he

theorem no_fixed (a : Bool) : ¬ Exact goal (join prior (sensor a)) := by
  intro h
  cases a
  · exact Bool.false_ne_true (h (true,false,false) (true,false,true) rfl)
  · exact Bool.false_ne_true (h (false,false,false) (false,true,false) rfl)

theorem forced {f : States prior → Bool}
    (h : Exact goal (join prior (fun x => sensor (f (state prior x)) x))) :
    f = Subtype.val := by
  funext s
  obtain ⟨⟨b,x,y⟩,rfl⟩ := onto prior s
  cases b
  · change f (state prior (false,x,y)) = false
    cases he : f (state prior (false,x,y)) with
    | false => rfl
    | true =>
      exfalso
      apply Bool.false_ne_true
      apply h (false,false,y) (false,true,y)
      change (false,sensor (f (state prior (false,x,y))) (false,false,y)) =
        (false,sensor (f (state prior (false,x,y))) (false,true,y))
      rw [he]
      rfl
  · change f (state prior (true,x,y)) = true
    cases he : f (state prior (true,x,y)) with
    | true => rfl
    | false =>
      exfalso
      apply Bool.false_ne_true
      apply h (true,x,false) (true,x,true)
      change (true,sensor (f (state prior (true,x,y))) (true,x,false)) =
        (true,sensor (f (state prior (true,x,y))) (true,x,true))
      rw [he]
      rfl
end Selector

/-- Erase a slot on a region known from the retained view. The mask cannot
    smuggle an extra fact across the interface because it factors through v. -/
def guarded (v : H → L) (r : H → R) (live : L → Bool) (h : H) :=
  (v h, if live (v h) then some (r h) else none)

theorem dead_slot (q : H → Y) (v : H → L) (r : H → R) (live : L → Bool)
    (ok : Exact q (join v r)) :
    Exact q (guarded v r live) ↔
      ∀ h k, v h = v k → live (v h) = false → q h = q k := by
  constructor
  · intro a h k he hd
    apply a
    simp [guarded,← he,hd]
  · intro a h k he
    have hv : v h = v k := congrArg Prod.fst he
    cases hl : live (v h) with
    | false => exact a h k hv hl
    | true =>
      have hr : r h = r k := by
        simpa [guarded,← hv,hl] using he
      exact ok h k (Prod.ext hv hr)

theorem no_free_repair (q : H → Y) (v : H → L) (r : H → R)
    (computed : Exact r v) : Exact q (join v r) ↔ Exact q v :=
  ⟨fun h => trans h ((join_iff _ _ _).mpr ⟨fun _ _ => id,computed⟩),
   fun h => trans h (fun _ _ he => congrArg Prod.fst he)⟩

theorem new_column_splits [Finite H] (q : H → T → Y) (r : H → U → Y) :
    labels q < labels (columns q r) ↔ ∃ h k u, q h = q k ∧ r h u ≠ r k u := by
  have h := refinement q r
  constructor
  · intro hlt
    by_contra hn
    have he : Exact r q := by
      intro x y hxy
      funext u
      by_contra hu
      exact hn ⟨x,y,u,hxy,hu⟩
    exact hlt.ne (h.2.mpr he).symm
  · rintro ⟨x,y,u,hxy,hu⟩
    exact lt_of_le_of_ne h.1 (fun hc => hu (congrFun (h.2.mp hc.symm x y hxy) u))

/-- A supplied menu may be symmetric without admitting an equivariant choice. -/
theorem fixed_required {G : Type} [Group G] [MulAction G L] [MulAction G A]
    (choose : L → A) (eqv : ∀ (g : G) l, choose (g • l) = g • choose l)
    (g : G) (l : L) (fixed : g • l = l) : g • choose l = choose l :=
  (eqv g l).symm.trans (congrArg choose fixed)

namespace Selector
theorem needs_observation : ¬ Exact goal prior := by
  intro h
  exact Bool.false_ne_true (h (false,false,false) (false,true,false) rfl)

/-- Occurrence is independent even when an exact and forced policy exists. -/
def Run (trace : List Bool) (x : Bits) : Prop := trace = [] ∨ trace = [prior x]

theorem optional_trace (x : Bits) :
    Paid goal prior legal cost sensor 1 ∧
    Run [] x ∧ Run [prior x] x ∧ ([] : List Bool) ≠ [prior x] :=
  ⟨(price 1).mpr le_rfl,Or.inl rfl,Or.inr rfl,by simp⟩
end Selector

namespace Conjunction

abbrev Bits := Bool × Bool
def first (x : Bits) := x.1
def second (x : Bits) := x.2
def claim (x : Bits) := x.1 && x.2
def demand := join first claim
def partialRecord := guarded first second id

theorem retained : Exact demand partialRecord := by
  apply (dead_slot demand first second id ?_).mpr
  · intro x y he hx
    change x.1 = false at hx
    change x.1 = y.1 at he
    simp [demand,join,first,claim,← he,hx]
  · intro x y he
    exact congrArg demand (show x = y from he)

def three (x : Bits) : Fin 3 := if x.1 then (if x.2 then 2 else 1) else 0

theorem three_exact : Exact demand three ∧ Exact three demand ∧ Surjective three := by
  refine ⟨?_,?_,?_⟩
  · exact (show ∀ x y : Bits, three x = three y → demand x = demand y by decide)
  · exact (show ∀ x y : Bits, demand x = demand y → three x = three y by decide)
  · exact (show ∀ i : Fin 3, ∃ x : Bits, three x = i by decide)

theorem three_labels : labels demand = 3 ∧ labels partialRecord = 3 := by
  have hc : labels three = 3 := by
    let i : States three → Fin 3 := Subtype.val
    have hi : Bijective i := ⟨Subtype.val_injective,fun a => ⟨⟨a,three_exact.2.2 a⟩,rfl⟩⟩
    exact (Nat.card_congr (Equiv.ofBijective i hi)).trans (by simp)
  have he : labels demand = 3 := ((optimum_iff three_exact.1).mpr three_exact.2.1).symm.trans hc
  have hr : Exact partialRecord demand := by
    rintro ⟨a,b⟩ ⟨c,d⟩ h
    cases a <;> cases c <;> simp [partialRecord,guarded,demand,join,claim,first,second] at h ⊢
    exact h
  exact ⟨he,((optimum_iff retained).mpr hr).trans he⟩

theorem delayed_column :
    Exact second (join first second) ∧ ¬ Exact second partialRecord := by
  refine ⟨fun _ _ h => congrArg Prod.snd h,?_⟩
  intro h
  exact Bool.false_ne_true (h (false,false) (false,true) rfl)

end Conjunction

end
end FixedFuture
