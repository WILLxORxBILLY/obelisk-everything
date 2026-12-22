import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Abel

/-! Shared Boolean encoder, unrestricted truth-table decoder. -/
namespace Width
noncomputable section
open Function Module
open scoped Classical
abbrev K := ZMod 2
variable {V : Type} [AddCommGroup V] [Module K V]

@[simp] theorem dbl (a : K) : a+a=0 := CharTwo.add_self_eq_zero _
theorem twice (x : V) : x+x=0 := by
  have e : (1:K)+1=0 := dbl _
  simpa only [add_smul, one_smul, zero_smul] using congrArg (fun a : K => a • x) e

def Aff (a : V → K) : Prop := ∃ l : V →+ K, ∃ c, ∀ x, a x = l x + c
abbrev Pool (V : Type) := (V → K) → Prop
def extend (S : Pool V) (a b : V → K) : Pool V :=
  fun t => ∃ u, S u ∧ ∃ c : K, ∀ x, t x = u x + c * (a x * b x)

inductive Gates : ℕ → Pool V → Prop where
  | start : Gates 0 Aff
  | step {s S a b} : Gates s S → S a → S b → Gates (s+1) (extend S a b)

omit [AddCommGroup V] [Module K V] in
theorem retain {S : Pool V} {f : V → K} (hf : S f) (a b : V → K) :
    extend S a b f := ⟨f,hf,0,by simp⟩

omit [Module K V] in
theorem Gates.free {s : ℕ} {S : Pool V} (hs : Gates s S) {f : V → K} (hf : Aff f) :
    S f := by
  induction hs with
  | start => exact hf
  | step _ _ _ ih => exact retain ih _ _

def Panel (f : V → K) (s w : ℕ) : Prop :=
  ∃ S, Gates s S ∧ ∃ I : Type, ∃ _ : Fintype I, Fintype.card I ≤ w ∧
    ∃ Q : V → I → K, (∀ i, S (fun x => Q x i)) ∧
      ∃ h : (I → K) → K, ∀ x, f x = h (Q x)

def Optimal (f : V → K) (w s : ℕ) : Prop :=
  Panel f s w ∧ ∀ t, Panel f t w → s ≤ t

omit [Module K V] in
/-- R collects just the raw input parts of the two operands per AND. -/
theorem raw {s : ℕ} {S : Pool V} (hs : Gates s S) :
    ∃ A : Type, ∃ _ : Fintype A, ∃ _ : AddCommGroup A, Fintype.card A = 2^(2*s) ∧
      ∃ R : V →+ A, ∀ t, S t → ∃ l : V →+ K,
        ∀ x u, R u = 0 → t (x+u) = t x + l u := by
  induction hs with
  | start =>
    refine ⟨Unit,inferInstance,inferInstance,by simp,0,?_⟩
    rintro t ⟨l,c,h⟩
    exact ⟨l, fun x u _ => by rw [h,h,map_add]; abel⟩
  | @step s S a b _ ha hb ih =>
    obtain ⟨A,fa,ga,ca,R,hR⟩ := ih
    obtain ⟨l,hl⟩ := hR _ ha
    obtain ⟨m,hm⟩ := hR _ hb
    refine ⟨A × K × K,inferInstance,inferInstance,?_,R.prod (l.prod m),?_⟩
    · rw [Fintype.card_prod,Fintype.card_prod,ca,ZMod.card,Nat.mul_succ 2 s,pow_add]
      rfl
    rintro t ⟨v,hv,c,h⟩
    obtain ⟨d,hd⟩ := hR _ hv
    refine ⟨d,?_⟩
    intro x u hu
    change (R u,l u,m u) = (0,0,0) at hu
    simp only [Prod.mk.injEq] at hu
    rw [h,h,hl x u hu.1,hm x u hu.1,hd x u hu.1,hu.2.1,hu.2.2]
    simp only [add_zero]
    abel

def B (f : V → K) (x y : V) := f (x+y) + f x + f y + f 0
def Quad (f : V → K) := ∀ x y z, B f (x+y) z = B f x z + B f y z
def Rank [Fintype V] (f : V → K) (d : ℕ) := Fintype.card (Set.range (B f)) = 2^d

omit [Module K V] in
theorem sym (f : V → K) (x y : V) : B f x y = B f y x := by
  unfold B
  rw [add_comm x y]
  abel
@[simp] theorem diag (f : V → K) (x : V) : B f x x = 0 := by
  unfold B
  rw [twice,add_assoc (f 0),dbl,add_zero,dbl]
omit [Module K V] in
@[simp] theorem atzero (f : V → K) (x : V) : B f 0 x = 0 := by
  simp only [B,zero_add,add_right_comm (f x) (f 0),dbl,zero_add]

theorem card_bits (I : Type) [Fintype I] :
    Fintype.card (I → K) = 2 ^ Fintype.card I := by
  rw [Fintype.card_fun,ZMod.card]

omit [AddCommGroup V] [Module K V] in
/-- Equality in a counting bound forces equality of the two partitions. -/
theorem saturated {A D : Type} [Fintype A] (p : V → A) (b : V → D)
    [Fintype (Set.range b)] (h : ∀ x y, p x = p y → b x = b y)
    (hc : Fintype.card A ≤ Fintype.card (Set.range b)) :
    Surjective p ∧ ∀ x y, b x = b y → p x = p y := by
  let r : Set.range b → V := surjInv Set.rangeFactorization_surjective
  have hr (x : Set.range b) : b (r x) = x.val :=
    congrArg Subtype.val (surjInv_eq Set.rangeFactorization_surjective x)
  have inj : Injective (fun t => p (r t)) := by
    intro i j e
    exact Subtype.ext ((hr i).symm.trans ((h _ _ e).trans (hr j)))
  have sur := ((Fintype.bijective_iff_injective_and_card _).mpr
    ⟨inj,le_antisymm (Fintype.card_le_of_injective _ inj) hc⟩).2
  constructor
  · intro a
    obtain ⟨t,ht⟩ := sur a
    exact ⟨r t,ht⟩
  intro x y eq
  obtain ⟨i,hi⟩ := sur (p x)
  obtain ⟨j,hj⟩ := sur (p y)
  have e : i=j := Subtype.ext ((hr i).symm.trans ((h _ _ hi).trans
    (eq.trans ((h _ _ hj).symm.trans (hr j)))))
  subst j
  exact hi.symm.trans hj

variable [Fintype V] {f : V → K} {s w k : ℕ}

omit [Module K V] in
theorem rowCount {A : Type} [Fintype A] (p : V → A)
    (h : ∀ x y, p x = p y → B f x = B f y) :
    Fintype.card (Set.range (B f)) ≤ Fintype.card A := by
  let r : Set.range (B f) → V := surjInv Set.rangeFactorization_surjective
  have hr (x : Set.range (B f)) : B f (r x) = x.val :=
    congrArg Subtype.val (surjInv_eq Set.rangeFactorization_surjective x)
  exact Fintype.card_le_of_injective (fun i => p (r i)) (fun i j e =>
    Subtype.ext ((hr i).symm.trans ((h _ _ e).trans (hr j))))

omit [Fintype V] [Module K V] in
theorem shiftRow (x y u : V)
    (he : f (x+u) = f (y+u)) (h0 : f x = f y) : B f x u = B f y u := by
  unfold B
  rw [he,h0]

omit [Fintype V] [Module K V] in
theorem rowDiff (x y u : V) (he : B f x u = B f y u) :
    f (x+u) + f x = f (y+u) + f y := by
  exact add_right_cancel (add_right_cancel he (b := f 0)) (b := f u)

theorem strict {A I : Type} [AddCommGroup A] [Fintype A] [Fintype I]
    (R : V →+ A) (L : V →+ (I → K)) (Q : V → I → K)
    (mv : ∀ x u, R u = 0 → Q (x+u) = Q x + L u)
    (h : (I → K) → K) (dec : ∀ x, f x = h (Q x)) (hf : Quad f)
    (small : Fintype.card (I → K) < Fintype.card (Set.range (B f))) :
    Fintype.card (Set.range (B f)) < Fintype.card (A × (I → K)) := by
  by_contra! le
  let P := R.prod L
  have same (x y : V) (e : P x = P y) : B f x = B f y := by
    have z : P (x+y) = 0 := by rw [map_add,e,← map_add,twice,map_zero]
    have r : R (x+y) = 0 := congrArg Prod.fst z
    have l : L (x+y) = 0 := congrArg Prod.snd z
    have eq (u : V) : f (u+(x+y)) = f u := by rw [dec,mv _ _ r,l,add_zero,← dec]
    funext u
    have t := eq (u+x)
    rw [add_assoc,← add_assoc x,twice,zero_add,add_comm u y,add_comm u x] at t
    have p := eq x
    rw [← add_assoc,twice,zero_add] at p
    exact shiftRow x y u t.symm p.symm
  obtain ⟨onto,back⟩ := saturated P (B f) same le
  have cover (z : I → K) : ∃ r, R r = 0 ∧ L r = z := by
    obtain ⟨r,hr⟩ := onto (0,z)
    exact ⟨r,congrArg Prod.fst hr,congrArg Prod.snd hr⟩
  have detect (x y : V) (eq : ∀ u, R u = 0 → B f x u = B f y u) : Q x = Q y := by
    obtain ⟨r,hr,lr⟩ := cover (Q y - Q x)
    have diff (v : V) : f (r+v) + f v = f x + f y := by
      obtain ⟨u,hu,lu⟩ := cover (Q v - Q x)
      have a : Q (x+u) = Q v := by rw [mv _ _ hu,lu,add_sub_cancel]
      have b : Q (y+u) = Q (r+v) := by
        rw [mv _ _ hu,lu,add_comm r,mv _ _ hr,lr]
        abel
      have e := rowDiff x y u (eq u hu)
      rw [dec (x+u),a,← dec,dec (y+u),b,← dec] at e
      calc
        _ = f (r+v) + f y + f v + f y := by rw [add_right_comm _ (f y),add_assoc,dbl,add_zero]
        _ = _ := by rw [← e,add_right_comm (f v),dbl,zero_add]
    have e : B f r = B f 0 := by
      funext v
      rw [atzero]
      have t := diff 0
      rw [add_zero] at t
      unfold B
      rw [add_right_comm _ (f r),diff,← t,add_assoc (f r),add_comm (f 0),← add_assoc,dbl,zero_add,dbl]
    have zero : L r = L 0 := congrArg Prod.snd (back r 0 e)
    rw [lr,map_zero] at zero
    exact (sub_eq_zero.mp zero).symm
  apply small.not_ge
  apply rowCount Q
  intro x y e
  have hu (u : V) (ru : R u = 0) : B f x u = B f y u :=
    shiftRow x y u (by rw [dec,dec,mv _ _ ru,mv _ _ ru,e]) (by rw [dec,dec,e])
  funext v
  have t := detect (x+v) (y+v) (fun u ru => by rw [hf,hf,hu u ru])
  exact shiftRow x y v (by rw [dec,dec,t]) (by rw [dec,dec,e])

theorem lower (hf : Quad f) (hr : Rank f (2*k)) (hw : w < 2*k)
    (hp : Panel f s w) : k - (w-1)/2 ≤ s := by
  obtain ⟨S,hs,I,fi,wi,Q,hQ,h,dec⟩ := hp
  obtain ⟨A,fa,ga,ca,R,H⟩ := raw hs
  choose l hl using fun i => H _ (hQ i)
  let L : V →+ (I → K) := {
    toFun := fun x i => l i x
    map_zero' := by ext i; exact map_zero (l i)
    map_add' := by intro x y; ext i; exact map_add (l i) x y }
  unfold Rank at hr
  have a := strict R L Q (fun x u r => funext fun i => hl i x u r) h dec hf
    (by rw [hr,card_bits]; exact Nat.pow_lt_pow_right (by decide) (lt_of_le_of_lt wi hw))
  rw [hr,Fintype.card_prod,ca,card_bits,← pow_add,Nat.pow_lt_pow_iff_right (by decide : 1 < 2)] at a
  omega

omit [Fintype V] [Module K V] in
theorem bp (a b : V →+ K) (x y : V) :
    B (fun t => f t + a t * b t) x y =
    B f x y + (a x * b y + b x * a y) := by
  simp only [B,map_add,map_zero,mul_zero,add_zero]
  rw [add_mul,mul_add,mul_add,mul_comm (a y) (b x)]
  calc
    _ = f (x+y) + f x + f y + f 0 + (a x * b y + b x * a y) +
        (a x * b x + a x * b x) + (a y * b y + a y * b y) := by abel
    _ = _ := by rw [dbl,dbl,add_zero,add_zero]

omit [Fintype V] [Module K V] in
def axis (hf : Quad f) (u : V) : V →+ K where
  toFun x := B f x u
  map_zero' := atzero _ _
  map_add' x y := hf x y u

/-- Each nonzero alternating pivot drops the polar rank by exactly two. -/
theorem splitPair (hf : Quad f) (hr : Rank f (2*(k+1))) :
    ∃ a b : V →+ K, ∃ g : V → K, Quad g ∧ Rank g (2*k) ∧
      ∀ x, f x = g x + a x * b x := by
  obtain ⟨u,v,uv⟩ : ∃ u v, B f u v = 1 := by
    by_contra! hn
    have sub : Fintype.card (Set.range (B f)) ≤ 1 := by
      apply Fintype.card_le_one_iff.mpr
      rintro ⟨_,x,rfl⟩ ⟨_,y,rfl⟩
      have bit : ∀ t : K, t ≠ 1 → t = 0 := by decide
      exact Subtype.ext (funext fun z => (bit _ (hn x z)).trans (bit _ (hn y z)).symm)
    unfold Rank at hr
    rw [hr] at sub
    exact (one_lt_pow₀ (by decide : 1 < (2:ℕ)) (by omega : 2*(k+1) ≠ 0)).not_ge sub
  let a := axis hf u
  let b := axis hf v
  let g (x : V) := f x + a x * b x
  have e (x y : V) : B g x y = B f x y + (a x * b y + b x * a y) := bp a b x y
  have hg : Quad g := by
    intro x y z
    rw [e,e,e,hf,map_add,map_add,add_mul,add_mul]
    abel
  refine ⟨a,b,g,hg,?_,fun x => ?_⟩
  · have au : a u = 0 := diag f u
    have bv : b v = 0 := diag f v
    have bu : b u = 1 := uv
    have av : a v = 1 := (sym f v u).trans uv
    have gu (x : V) : B g u x = 0 := by
      rw [e,au,bu,zero_mul,one_mul,zero_add,sym f u x]
      exact dbl _
    have gv (x : V) : B g v x = 0 := by
      rw [e,av,bv,zero_mul,one_mul,add_zero,sym f v x]
      exact dbl _
    let H := Set.rangeFactorization (B f)
    let r : Set.range (B f) → V := surjInv Set.rangeFactorization_surjective
    have er (x : Set.range (B f)) : B f (r x) = x.val :=
      congrArg Subtype.val (surjInv_eq Set.rangeFactorization_surjective x)
    let T (x : V) := (Set.rangeFactorization (B g) x,a x,b x)
    have agree (x y : V) (eq : B f x = B f y) : T x = T y := by
      have ea : a x = a y := congrFun eq u
      have eb : b x = b y := congrFun eq v
      have eg : B g x = B g y := funext fun z => by rw [e,e,eq,ea,eb]
      exact Prod.ext (Subtype.ext eg) (Prod.ext ea eb)
    have bij : Bijective (fun z => T (r z)) := by
      constructor
      · intro i j he
        have eg : B g (r i) = B g (r j) := congrArg (fun t => t.1.val) he
        have ea : a (r i) = a (r j) := congrArg (fun t => t.2.1) he
        have eb : b (r i) = b (r j) := congrArg (fun t => t.2.2) he
        apply Subtype.ext
        rw [← er,← er j]
        funext z
        have q := congrFun eg z
        rw [e,e,ea,eb] at q
        exact add_right_cancel q
      · rintro ⟨⟨_,x,rfl⟩,i,j⟩
        obtain ⟨y,ey,ay,by'⟩ : ∃ y, B g y = B g x ∧ a y = i ∧ b y = j := by
          have flip (t z : K) (ne : t ≠ z) : t+1=z := by
            revert t z
            decide
          by_cases ai : a x = i
          · by_cases bj : b x = j
            · exact ⟨x,rfl,ai,bj⟩
            · exact ⟨x+u,funext fun z => by rw [hg,gu,add_zero],
                by rw [map_add,au,add_zero,ai],by rw [map_add,bu,flip _ _ bj]⟩
          · by_cases bj : b x = j
            · exact ⟨x+v,funext fun z => by rw [hg,gv,add_zero],
                by rw [map_add,av,flip _ _ ai],by rw [map_add,bv,add_zero,bj]⟩
            · exact ⟨x+v+u,funext fun z => by rw [hg,hg,gv,gu,add_zero,add_zero],
                by rw [map_add,map_add,av,au,add_zero,flip _ _ ai],
                by rw [map_add,map_add,bv,bu,add_zero,flip _ _ bj]⟩
        exact ⟨H y,(agree _ y (er (H y))).trans (Prod.ext (Subtype.ext ey) (Prod.ext ay by'))⟩
    have ct := Fintype.card_of_bijective bij
    unfold Rank at *
    rw [hr,Fintype.card_prod,Fintype.card_prod,ZMod.card,Nat.mul_succ 2 k,pow_add] at ct
    exact Nat.mul_right_cancel (by decide : 0 < 2*2) ct.symm
  · unfold g
    rw [add_assoc,dbl,add_zero]

omit [Module K V] in
theorem zeroRank (hr : Rank f 0) : Aff f := by
  have e (x y : V) : B f x y = 0 := by
    have t := Fintype.card_le_one_iff.mp (show Fintype.card (Set.range (B f)) ≤ 1 by
      unfold Rank at hr; rw [hr,pow_zero]) (Set.rangeFactorization (B f) x)
        (Set.rangeFactorization (B f) 0)
    exact (congrFun (congrArg Subtype.val t) y).trans (atzero _ _)
  let l : V →+ K := {
    toFun := fun x => f x + f 0
    map_zero' := dbl _
    map_add' := by
      intro x y
      apply add_right_cancel (b := f x + f y)
      calc
        _ = B f x y := by unfold B; abel
        _ = 0 := e _ _
        _ = _ := by
          symm
          calc
            _ = f x + f x + (f y + f y) + (f 0 + f 0) := by abel
            _ = _ := by simp }
  exact ⟨l,f 0,fun x => by change f x = f x + f 0 + f 0; rw [add_assoc,dbl,add_zero]⟩

omit [Fintype V] [Module K V] in
theorem available {S : Pool V} (hs : Gates s S) (a : V →+ K) : S a :=
  hs.free ⟨a,0,fun _ => (add_zero _).symm⟩

theorem scalar (hf : Quad f) (hr : Rank f (2*k)) : ∃ S, Gates k S ∧ S f := by
  induction k generalizing f with
  | zero => exact ⟨_,Gates.start,zeroRank hr⟩
  | succ k ih =>
    obtain ⟨a,b,g,hg,rg,e⟩ := splitPair hf hr
    obtain ⟨S,hs,sg⟩ := ih hg rg
    exact ⟨_,Gates.step hs (available hs a) (available hs b),g,sg,1,
      fun x => by rw [e,one_mul]⟩

theorem upper (t : ℕ) (hf : Quad f) (hr : Rank f (2*(s+t))) (hw : 2*t+1 ≤ w) :
    Panel f s w := by
  induction t generalizing f w with
  | zero =>
    obtain ⟨S,hs,hf'⟩ := scalar hf (k:=s) hr
    exact ⟨S,hs,Unit,inferInstance,by simp; omega,fun x _ => f x,fun _ => hf',
      fun q => q (),fun _ => rfl⟩
  | succ t ih =>
    obtain ⟨a,b,g,hg,rg,e⟩ := splitPair (k:=s+t) hf hr
    obtain ⟨S,hs,I,fi,ci,Q,cq,h,ch⟩ := ih (w:=w-2) hg rg (by omega)
    let Q' (x : V) : Option (Option I) → K
      | none => a x
      | some none => b x
      | some (some i) => Q x i
    refine ⟨S,hs,Option (Option I),inferInstance,by rw [Fintype.card_option,Fintype.card_option]; omega,
      Q',?_,fun q => h (fun i => q (some (some i))) + q none * q (some none),?_⟩
    · rintro (_|(_|i))
      · exact available hs a
      · exact available hs b
      · exact cq i
    · intro x
      exact (e x).trans (by rw [ch])

theorem quadratic_width (hf : Quad f) (hr : Rank f (2*k)) (pos : 1 ≤ w) (hw : w < 2*k) :
    Optimal f w (k - (w-1)/2) := by
  refine ⟨upper ((w-1)/2) hf ?_ (by omega),fun _ => lower hf hr hw⟩
  rw [Nat.sub_add_cancel (show (w-1)/2 ≤ k by omega)]
  exact hr

/-- A type is the entire translation orbit of a restriction, with named directions. -/
def profile (f : V → K) (U : Submodule K V) (x : V) : Set (U → K) :=
  Set.range fun v : U => fun u : U => f (x + ↑(v+u))

def Aperiodic (f : V → K) := ∀ d, (∀ x, f (x+d) = f x) → d=0

theorem coset_bound {I : Type} [Fintype I] (wi : Fintype.card I ≤ w)
    (U : Submodule K V) (Q : V → I → K) (L : V →+ (I → K))
    (mv : ∀ x (u : U), Q (x+↑u) = Q x + L ↑u)
    (h : (I → K) → K) (dec : ∀ x, f x = h (Q x)) (aper : Aperiodic f) :
    Fintype.card (Set.range (profile f U)) ≤ 2^(w-finrank K U) := by
  classical
  let _ : Fintype U := Fintype.ofFinite U
  let T := Set.range (profile f U)
  let r : T → V := surjInv Set.rangeFactorization_surjective
  have er (t : T) : profile f U (r t) = t.val :=
    congrArg Subtype.val (surjInv_eq Set.rangeFactorization_surjective t)
  have translated (x y : V) (a b : U) (e : Q (x+↑a) = Q (y+↑b)) :
      profile f U x ⊆ profile f U y := by
    rintro _ ⟨u,rfl⟩
    refine ⟨b+(u-a),?_⟩
    funext z
    have i := congrArg h (show Q (x+↑a+↑(u-a+z)) = Q (y+↑b+↑(u-a+z)) by
      rw [mv,mv _ (u-a+z),e])
    rw [← dec,← dec] at i
    simp only [Submodule.coe_add,Submodule.coe_sub] at i ⊢
    convert i.symm using 2 <;> abel
  have inj : Injective (fun p : T × U => Q (r p.1 + ↑p.2)) := by
    rintro ⟨i,a⟩ ⟨j,b⟩ e
    change Q (r i + ↑a) = Q (r j + ↑b) at e
    have eq : i=j := Subtype.ext ((er i).symm.trans ((Set.Subset.antisymm
      (translated _ _ _ _ e) (translated _ _ _ _ e.symm)).trans (er j)))
    subst j
    rw [mv,mv] at e
    have z := add_left_cancel e
    have ab : (↑(a-b) : V) = 0 := by
      apply aper
      intro x
      rw [dec,dec,mv,Submodule.coe_sub,map_sub,z,sub_self,add_zero]
    exact Prod.ext rfl (sub_eq_zero.mp (Subtype.ext ab : a-b=0))
  have count := Fintype.card_le_of_injective _ inj
  rw [Fintype.card_prod,card_bits,Module.card_eq_pow_finrank (K:=K) (V:=U),ZMod.card] at count
  apply Nat.le_of_mul_le_mul_right _ (by exact pow_pos (by decide) _ : 0 < 2 ^ finrank K U)
  rw [← pow_add]
  exact count.trans (Nat.pow_le_pow_right (by decide) (by omega))

/-- The same R and linear output bypass work on every subspace of the operand kernel. -/
theorem operand_types (hp : Panel f s w) (aper : Aperiodic f) :
    ∃ A : Type, ∃ _ : Fintype A, ∃ _ : AddCommGroup A, Fintype.card A = 2^(2*s) ∧
      ∃ R : V →+ A, ∀ U : Submodule K V, (∀ u : U, R u = 0) →
        Fintype.card (Set.range (profile f U)) ≤ 2^(w-finrank K U) := by
  obtain ⟨S,hs,I,fi,wi,Q,hQ,h,dec⟩ := hp
  obtain ⟨A,fa,ga,ca,R,H⟩ := raw hs
  choose l hl using fun i => H _ (hQ i)
  let L : V →+ (I → K) := {
    toFun := fun x i => l i x
    map_zero' := by ext i; exact map_zero (l i)
    map_add' := by intro x y; ext i; exact map_add (l i) x y }
  exact ⟨A,fa,ga,ca,R,fun U hu => coset_bound wi U Q L
    (fun x u => funext fun i => hl i x u (hu u)) h dec aper⟩

/-- Polar linear map into the space of all Boolean functions, with pointwise addition. -/
def polarMap (hf : Quad f) : V →ₗ[K] (V → K) where
  toFun := B f
  map_add' x y := funext (hf x y)
  map_smul' c x := by
    change B f (c • x) = c • B f x
    have bit : ∀ t : K, t = 0 ∨ t = 1 := by decide
    rcases bit c with rfl | rfl
    · rw [zero_smul,zero_smul]
      exact funext (atzero f)
    · rw [one_smul,one_smul]

theorem quadratic_finrank (hf : Quad f)
    (hr : finrank K (LinearMap.range (polarMap hf)) = 2*k)
    (pos : 1 ≤ w) (hw : w < 2*k) :
    Optimal f w (k - (w-1)/2) := by
  apply quadratic_width hf _ pos hw
  unfold Rank
  rw [← Nat.card_eq_fintype_card]
  change Nat.card (LinearMap.range (polarMap hf)) = _
  rw [Module.natCard_eq_pow_finrank (K:=K),hr,Nat.card_eq_fintype_card,ZMod.card]

#print axioms raw
#print axioms strict
#print axioms splitPair
#print axioms lower
#print axioms upper
#print axioms quadratic_width
#print axioms quadratic_finrank
#print axioms coset_bound
#print axioms operand_types
end
end Width
