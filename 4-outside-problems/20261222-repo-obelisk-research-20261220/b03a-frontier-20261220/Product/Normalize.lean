import Product.RowSpan
import Mathlib.LinearAlgebra.Matrix.Rank

/-! Removing degree-six X-only sites while preserving both distance guarantees. -/
namespace Phantom.Product
open Matrix Finset Classical
noncomputable section
variable {S R T U V : Type} [Fintype S] [Fintype R] [Fintype T] [Fintype U] [Fintype V]
variable (C : Base S R T)

def BaseDX (a : ℕ) : Prop :=
  ∀ x, C.E *ᵥ x = 0 → (¬ ∃ t, x = C.A *ᵥ t) → a ≤ wt x

def BaseDZ (b : ℕ) : Prop :=
  ∀ z, (∀ t, z ⬝ᵥ (C.A *ᵥ t) = 0) → z ⬝ᵥ C.u ≠ 0 → b ≤ wt z

theorem nn_pull (f : U → S) (hf : Function.Injective f) (x : Vec S) :
    nn (x ∘ f) ≤ nn x := by
  apply Finset.card_le_card_of_injOn f _ hf.injOn
  intro u hu
  simpa [Function.comp] using hu

theorem wt_pull (f : U → S) (hf : Function.Injective f) (x : Vec S) :
    wt (x ∘ f) ≤ wt x := by
  rw [← nn_eq, ← nn_eq]
  exact nn_pull f hf x

def pad (P : S → Prop) [DecidablePred P] (x : Vec (Subtype P)) : Vec S :=
  fun s => if h : P s then x ⟨s,h⟩ else 0

omit [Fintype S] in
theorem pad_restrict (P : S → Prop) [DecidablePred P] (x : Vec (Subtype P)) :
    pad P x ∘ Subtype.val = x := by
  funext s
  simp [pad, s.property]

theorem pad_wt (P : S → Prop) [DecidablePred P] (x : Vec (Subtype P)) :
    wt (pad P x) = wt x := by
  unfold wt
  rw [← Fintype.sum_subtype_add_sum_subtype P]
  have he : (∑ s : {s // ¬ P s}, if pad P x s.val = 0 then (0 : ℕ) else 1) = 0 := by
    apply Finset.sum_eq_zero
    intro s _
    simp [pad, s.property]
  rw [he, add_zero]
  apply Finset.sum_congr rfl
  intro s _
  rw [show pad P x s.val = x s from congrFun (pad_restrict P x) s]

theorem dot_restrict (P : S → Prop) [DecidablePred P] (x y : Vec S)
    (h : ∀ s, ¬ P s → x s = 0) :
    (x ∘ (Subtype.val : Subtype P → S)) ⬝ᵥ (y ∘ Subtype.val) = x ⬝ᵥ y := by
  unfold dotProduct
  rw [← Fintype.sum_subtype_add_sum_subtype P (fun s => x s * y s)]
  have he : (∑ s : {s // ¬ P s}, x s.val * y s.val) = 0 := by
    apply Finset.sum_eq_zero
    intro s _
    rw [h _ s.property, zero_mul]
  rw [he, add_zero]
  rfl

theorem dot_pad (P : S → Prop) [DecidablePred P] (x : Vec (Subtype P)) (y : Vec S) :
    pad P x ⬝ᵥ y = x ⬝ᵥ (y ∘ Subtype.val) := by
  have hh : ∀ s, ¬ P s → pad P x s = 0 := by
    intro s hs
    simp [pad, hs]
  rw [← dot_restrict P (pad P x) y hh, pad_restrict]

omit [Fintype T] in
theorem base_zero (x : Vec S) (he : C.E *ᵥ x = 0) (hv : C.v ⬝ᵥ x = 0) :
    ∃ t, x = C.A *ᵥ t := by
  obtain ⟨a,t,ht⟩ := C.span _ he
  rw [ht, dotProduct_add, C.vA, dotProduct_smul, C.vu, smul_eq_mul, mul_one, add_zero] at hv
  exact ⟨t, by simpa [hv] using ht⟩

omit [Fintype T] in
theorem no_single {a : ℕ} (ha2 : 2 ≤ a) (ha : BaseDX C a)
    (s : S) (h : ∀ t, C.E t s = 0) : C.v s = 0 := by
  let x : Vec S := Pi.single s 1
  have he : C.E *ᵥ x = 0 := by
    rw [show x = Pi.single s 1 from rfl, Matrix.mulVec_single_one]
    exact funext h
  have hx : wt x = 1 := by
    simp [wt, x, Pi.single_apply]
  have hb : ∃ t, x = C.A *ᵥ t := by
    by_contra! hn
    have h1 := ha x he (by simpa using hn)
    omega
  obtain ⟨t,ht⟩ := hb
  have hh : C.v ⬝ᵥ x = 0 := by rw [ht, C.vA]
  simpa [x] using hh

omit [Fintype S] in
theorem independent_cols (A : Matrix S R F) :
    ∃ (V : Type) (_ : Fintype V) (f : V → R), Function.Injective f ∧
      Function.Injective (A.submatrix id f).mulVec ∧
      LinearMap.range (A.submatrix id f).mulVecLin = LinearMap.range A.mulVecLin := by
  obtain ⟨V,f,hf,hs,hi⟩ := exists_linearIndependent' F A.col
  let _ := Fintype.ofInjective f hf
  refine ⟨V, inferInstance, f, hf, Matrix.mulVec_injective_iff.mpr hi, ?_⟩
  rw [Matrix.range_mulVecLin, Matrix.range_mulVecLin]
  exact hs

theorem normalize_exact {a b : ℕ} (ha2 : 2 ≤ a) (ha : BaseDX C a) (hb : BaseDZ C b)
    (hcol : ∀ r, nn (fun s => C.A s r) ≤ 5) (hrow : ∀ t, nn (C.E t) ≤ 5)
    (hdeg : ∀ s, nn (C.A s) + nn (fun t => C.E t s) ≤ 6) :
    ∃ (U V : Type) (_ : Fintype U) (_ : Fintype V) (D : Base U V T),
      Fintype.card U ≤ Fintype.card S ∧ Fintype.card V ≤ Fintype.card R ∧
      Light D ∧ BaseDX D a ∧ BaseDZ D b ∧ wt D.u ≤ wt C.u ∧ wt D.v ≤ wt C.v ∧
      (∀ d, BaseDX D d ↔ BaseDX C d) ∧ (∀ d, BaseDZ D d ↔ BaseDZ C d) := by
  let P : S → Prop := fun s => nn (C.A s) ≤ 5
  let U := Subtype P
  let i : U → S := Subtype.val
  have hi : Function.Injective i := Subtype.val_injective
  have hE : ∀ t s, ¬ P s → C.E t s = 0 := by
    intro t s hs
    have h := hdeg s
    unfold P at hs
    have he : nn (fun t => C.E t s) = 0 := by omega
    by_contra hn
    have hh : 0 < nn (fun t => C.E t s) :=
      Finset.card_pos.mpr ⟨t, Finset.mem_filter.mpr ⟨mem_univ _,hn⟩⟩
    omega
  have hv : ∀ s, ¬ P s → C.v s = 0 := fun s hs =>
    no_single C ha2 ha s (fun t => hE t s hs)
  let E := C.E.submatrix id i
  let A₀ := C.A.submatrix i id
  obtain ⟨V, hV, f, hf, hinj, hrange⟩ := independent_cols A₀
  let A := A₀.submatrix id f
  have heq : ∀ x : Vec S, E *ᵥ (x ∘ i) = C.E *ᵥ x := by
    intro x
    funext t
    exact dot_restrict P (C.E t) x (hE t)
  have hpad : ∀ x : Vec U, C.E *ᵥ pad P x = E *ᵥ x := by
    intro x
    rw [← heq]
    exact congrArg E.mulVec (pad_restrict P x)
  have hA : ∀ t : Vec V, ∃ r, A *ᵥ t = (C.A *ᵥ r) ∘ i := by
    intro t
    have h : A *ᵥ t ∈ LinearMap.range A₀.mulVecLin := by
      rw [← hrange]
      exact ⟨t, rfl⟩
    obtain ⟨r,hr⟩ := h
    exact ⟨r,hr.symm⟩
  have hA' : ∀ r : Vec R, ∃ t, (C.A *ᵥ r) ∘ i = A *ᵥ t := by
    intro r
    have h : A₀ *ᵥ r ∈ LinearMap.range A.mulVecLin := by
      rw [hrange]
      exact ⟨r,rfl⟩
    obtain ⟨t,ht⟩ := h
    exact ⟨t,ht.symm⟩
  let D : Base U V T := {
    A := A
    E := E
    EA := by
      intro t
      obtain ⟨r,hr⟩ := hA t
      rw [hr, heq, C.EA]
    inj := hinj
    u := C.u ∘ i
    v := C.v ∘ i
    Eu := (heq C.u).trans C.Eu
    vA := by
      intro t
      obtain ⟨r,hr⟩ := hA t
      rw [hr]
      exact (dot_restrict P C.v _ hv).trans (C.vA r)
    vu := (dot_restrict P C.v _ hv).trans C.vu
    span := by
      intro x hx
      obtain ⟨k,r,hr⟩ := C.span (pad P x) ((hpad x).trans hx)
      obtain ⟨t,ht⟩ := hA' r
      refine ⟨k,t,?_⟩
      rw [← ht]
      exact (pad_restrict P x).symm.trans (congrArg (fun w : Vec S => w ∘ i) hr)
  }
  have ex : ∀ d, BaseDX D d ↔ BaseDX C d := by
    intro d
    constructor
    · intro hd x hx hn
      apply le_trans _ (wt_pull i hi x)
      apply hd _ ((heq x).trans hx)
      rintro ⟨t,ht⟩
      apply hn
      apply base_zero C x hx
      rw [← dot_restrict P C.v x hv]
      exact (congrArg (fun w => D.v ⬝ᵥ w) ht).trans (D.vA t)
    intro hdx x hx hn
    rw [← pad_wt P x]
    apply hdx _ ((hpad x).trans hx)
    rintro ⟨r,hr⟩
    obtain ⟨t,ht⟩ := hA' r
    apply hn
    refine ⟨t, ?_⟩
    exact (pad_restrict P x).symm.trans ((congrArg (fun w : Vec S => w ∘ i) hr).trans ht)
  have ez : ∀ d, BaseDZ D d ↔ BaseDZ C d := by
    intro d
    constructor
    · intro hd z hz hn
      have hz0 : ∀ s, ¬ P s → z s = 0 := by
        intro s hs
        have hc : C.E *ᵥ Pi.single s 1 = 0 := by
          rw [Matrix.mulVec_single_one]
          exact funext (fun t => hE t s hs)
        have hvs : C.v ⬝ᵥ Pi.single s 1 = 0 := by simp [hv s hs]
        obtain ⟨r,hr⟩ := base_zero C _ hc hvs
        have hh : z ⬝ᵥ Pi.single s 1 = 0 := by rw [hr, hz]
        simpa using hh
      apply le_trans _ (wt_pull i hi z)
      apply hd
      · intro t
        obtain ⟨r,hr⟩ := hA t
        exact ((congrArg (fun w => (z ∘ i) ⬝ᵥ w) hr).trans
          ((dot_restrict P z _ hz0).trans (hz r)))
      · exact fun h => hn ((dot_restrict P z C.u hz0).symm.trans h)
    intro hdz z hz hn
    rw [← pad_wt P z]
    apply hdz
    · intro r
      obtain ⟨t,ht⟩ := hA' r
      rw [dot_pad]
      exact (congrArg (fun w => z ⬝ᵥ w) ht).trans (hz t)
    · rw [dot_pad]
      exact hn
  refine ⟨U,V,inferInstance,hV,D,Fintype.card_subtype_le P,Fintype.card_le_of_injective f hf,
    ?_, (ex a).mpr ha, (ez b).mpr hb, wt_pull i hi C.u, wt_pull i hi C.v, ex, ez⟩
  · constructor
    · intro r
      exact le_trans (nn_pull i hi (fun s => C.A s (f r))) (hcol (f r))
    · intro t
      exact le_trans (nn_pull i hi (C.E t)) (hrow t)
    · intro s
      exact le_trans (nn_pull f hf (C.A s.val)) s.property
    · intro s
      exact le_trans (Nat.add_le_add_right (nn_pull f hf (C.A s.val)) _) (hdeg s.val)

theorem normalize_input {a b : ℕ} (ha2 : 2 ≤ a) (ha : BaseDX C a) (hb : BaseDZ C b)
    (hcol : ∀ r, nn (fun s => C.A s r) ≤ 5) (hrow : ∀ t, nn (C.E t) ≤ 5)
    (hdeg : ∀ s, nn (C.A s) + nn (fun t => C.E t s) ≤ 6) :
    ∃ (U V : Type) (_ : Fintype U) (_ : Fintype V) (D : Base U V T),
      Fintype.card U ≤ Fintype.card S ∧ Fintype.card V ≤ Fintype.card R ∧
      Light D ∧ BaseDX D a ∧ BaseDZ D b ∧ wt D.u ≤ wt C.u ∧ wt D.v ≤ wt C.v := by
  obtain ⟨U,V,hU,hV,D,hu,hv,hl,hx,hz,hw,hw',_,_⟩ :=
    normalize_exact C ha2 ha hb hcol hrow hdeg
  exact ⟨U,V,hU,hV,D,hu,hv,hl,hx,hz,hw,hw'⟩

end
end Phantom.Product
