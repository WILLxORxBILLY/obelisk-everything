import Main
import Product.RowSpan
import Mathlib.Analysis.Complex.Basic

/-! Normalized complex amplitudes on computational basis strings. Positivity fixes
    the relative phases of all logical basis states. Physical coordinates act by
    reindexing, with the bit pullback convention of Product.Tensor. -/
namespace Phantom.Product.Physical
open Matrix Finset Classical
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 700000
variable {Q M S R T : Type} {k : ℕ}

abbrev State (Q M S R : Type) := Word Q M S R → ℂ

def wires (σ : Equiv.Perm Q) (ρ : Equiv.Perm M) : Equiv.Perm (Sites Q M S R) :=
  Equiv.sumCongr (σ.prodCongr (Equiv.refl S)) (ρ.prodCongr (Equiv.refl R))

def strings (σ : Equiv.Perm Q) (ρ : Equiv.Perm M) : Equiv.Perm (Word Q M S R) where
  toFun := permute σ ρ
  invFun := permute σ.symm ρ.symm
  left_inv p := by simp [permute,Function.comp_def]
  right_inv p := by simp [permute,Function.comp_def]

theorem strings_coordinates (σ : Equiv.Perm Q) (ρ : Equiv.Perm M) (p : Word Q M S R) :
    pack (strings σ ρ p) = pack p ∘ wires σ ρ := by
  funext i
  cases i <;> rfl

def gate (σ : Equiv.Perm Q) (ρ : Equiv.Perm M) : State Q M S R ≃ₗ[ℂ] State Q M S R where
  toFun ψ := ψ ∘ (strings σ ρ).symm
  invFun ψ := ψ ∘ strings σ ρ
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv ψ := by funext p; simp
  right_inv ψ := by funext p; simp

theorem gate_apply (σ : Equiv.Perm Q) (ρ : Equiv.Perm M) (ψ : State Q M S R)
    (p : Word Q M S R) : gate σ ρ ψ (strings σ ρ p) = ψ p :=
  congrArg ψ ((strings σ ρ).symm_apply_apply p)

variable [Fintype Q] [Fintype M] [Fintype S] [Fintype R]

def inner (ψ φ : State Q M S R) : ℂ := ∑ p, conj (ψ p) * φ p

theorem unitary (σ : Equiv.Perm Q) (ρ : Equiv.Perm M) (ψ φ : State Q M S R) :
    inner (gate σ ρ ψ) (gate σ ρ φ) = inner ψ φ :=
  Equiv.sum_comp (strings σ ρ).symm (fun p => conj (ψ p) * φ p)

variable (C : Base S R T) (B : Matrix M Q F) (P : Set Q)
variable (e : FrameCode.V k ≃ₗ[F] Homology C B)

def label (x : FrameCode.V k) := (quotientEquiv C B (e x)).val

def Fiber (x : FrameCode.V k) (p : Word Q M S R) : Prop :=
  d₂ C B p = 0 ∧ project C p = label C B e x

def rep (x : FrameCode.V k) : Word Q M S R := lift C (label C B e x)

omit [Fintype M] in
theorem rep_mem (x : FrameCode.V k) : Fiber C B e x (rep C B e x) :=
  ⟨lift_cycle C B (quotientEquiv C B (e x)).property, project_lift C _⟩

omit [Fintype M] in
theorem fiber_unique {x y : FrameCode.V k} {p : Word Q M S R}
    (hx : Fiber C B e x p) (hy : Fiber C B e y p) : x = y :=
  e.injective ((quotientEquiv C B).injective (Subtype.ext (hx.2.symm.trans hy.2)))

omit [Fintype M] in
theorem fiber_mk (x : FrameCode.V k) (p : LinearMap.ker (d₂Lin C B)) :
    Fiber C B e x p.val ↔ Submodule.Quotient.mk p = e x := by
  constructor
  · intro h
    apply (quotientEquiv C B).injective
    apply Subtype.ext
    rw [quotientEquiv_mk]
    exact h.2
  · intro h
    exact ⟨p.property, by rw [← quotientEquiv_mk, h]; rfl⟩

omit [Fintype M] in
theorem fiber_exists {p : Word Q M S R} (hp : d₂ C B p = 0) :
    ∃ x, Fiber C B e x p := by
  let z : LinearMap.ker (d₂Lin C B) := ⟨p,hp⟩
  exact ⟨_, (fiber_mk C B e _ z).mpr (e.apply_symm_apply _).symm⟩

omit [Fintype M] in
theorem fiber_coset (x : FrameCode.V k) (p : Word Q M S R) :
    Fiber C B e x p ↔ ∃ t, p = rep C B e x + d₃ C B t := by
  have hr := rep_mem C B e x
  constructor
  · intro h
    exact (same_class C B h.1 hr.1).mp (h.2.trans hr.2.symm)
  · rintro ⟨t,rfl⟩
    exact ⟨by rw [d₂_add,hr.1,chain,add_zero], by rw [project_add,project_d₃,add_zero,hr.2]⟩

omit [Fintype M] in
theorem fiber_shift (x : FrameCode.V k) (p : Word Q M S R) (t : Q → Vec R) :
    Fiber C B e x (p + d₃ C B t) ↔ Fiber C B e x p := by
  simp only [Fiber,d₂_add,chain,project_add,project_d₃,add_zero]

theorem fiber_count (x : FrameCode.V k) :
    (univ.filter (Fiber C B e x)).card = Fintype.card (Q → Vec R) := by
  rw [← Finset.card_univ]
  symm
  apply Finset.card_bij (fun t _ => rep C B e x + d₃ C B t)
  · intro t _
    exact mem_filter.mpr ⟨mem_univ _, (fiber_shift C B e x _ t).mpr (rep_mem C B e x)⟩
  · intro t _ r _ h
    have he := add_left_cancel h
    funext q
    exact C.inj (congrFun (congrArg Prod.fst he) q)
  · intro p hp
    obtain ⟨t,ht⟩ := (fiber_coset C B e x p).mp (mem_filter.mp hp).2
    exact ⟨t,mem_univ _,ht.symm⟩

def coeff (Q R : Type) [Fintype Q] [Fintype R] : ℝ :=
  (Real.sqrt (Fintype.card (Q → Vec R)))⁻¹

theorem coeff_pos : 0 < coeff Q R := by
  have h : 0 < Fintype.card (Q → Vec R) := Fintype.card_pos
  unfold coeff
  positivity

def ket (x : FrameCode.V k) : State Q M S R :=
  fun p => if Fiber C B e x p then (coeff Q R : ℂ) else 0

theorem orthonormal (x y : FrameCode.V k) :
    inner (ket C B e x) (ket C B e y) = if x = y then 1 else 0 := by
  unfold inner
  by_cases h : x = y
  · subst y
    have he (p : Word Q M S R) :
        conj (ket C B e x p) * ket C B e x p =
          if Fiber C B e x p then (coeff Q R : ℂ)^2 else 0 := by
      by_cases hp : Fiber C B e x p <;> simp [ket,hp,sq]
    simp_rw [he]
    rw [← Finset.sum_filter,Finset.sum_const,fiber_count,nsmul_eq_mul]
    have hp : 0 < Fintype.card (Q → Vec R) := Fintype.card_pos
    have hs : (coeff Q R)^2 = (Fintype.card (Q → Vec R) : ℝ)⁻¹ := by
      rw [coeff,inv_pow,Real.sq_sqrt (by positivity)]
    rw [← Complex.ofReal_pow,hs,Complex.ofReal_inv,Complex.ofReal_natCast,
      mul_inv_cancel₀ (by exact_mod_cast hp.ne')]
    simp
  · rw [ite_eq_right h]
    apply Finset.sum_eq_zero
    intro p _
    by_cases hx : Fiber C B e x p
    · have hy : ¬ Fiber C B e y p := fun hy => h (fiber_unique C B e hx hy)
      simp [ket,hy]
    · simp [ket,hx]

/-- The X operator translates basis strings. The Z operator uses the binary parity. -/
def flip (v : Word Q M S R) (ψ : State Q M S R) : State Q M S R :=
  fun p => ψ (p + v)

def phase (w : Vec (Sites Q M S R)) (ψ : State Q M S R) : State Q M S R :=
  fun p => (if w ⬝ᵥ pack p = 0 then (1 : ℂ) else -1) * ψ p

def singleX (i : Q × R) : Word Q M S R :=
  d₃ C B (fun q r => (Pi.single i 1 : Vec (Q × R)) (q,r))

omit [Fintype M] in
theorem singleX_pack (i : Q × R) : pack (singleX C B i) = xrow C B i := by
  funext j
  rw [singleX, ← xrow_boundary]
  simp [Pi.single_apply]

def Stabilized (ψ : State Q M S R) : Prop :=
  (∀ i, flip (singleX C B i) ψ = ψ) ∧ (∀ j, phase (zrow C B P j) ψ = ψ)

theorem ket_stabilized (x : FrameCode.V k) : Stabilized C B P (ket C B e x) := by
  constructor
  · intro i
    funext p
    simp [flip,singleX,ket,fiber_shift]
  · intro j
    funext p
    by_cases h : Fiber C B e x p
    · have hz : zrow C B P j ⬝ᵥ pack p = 0 := by
        rw [zrow_syndrome, h.1, show masked P (0 : Word Q M T S) = 0 from
          (maskedLin P).map_zero,pack_zero]
        rfl
      simp [phase,hz]
    · simp [phase,ket,h]

theorem stabilized_shift {ψ : State Q M S R} (h : Stabilized C B P ψ)
    (p : Word Q M S R) (t : Q → Vec R) : ψ (p + d₃ C B t) = ψ p := by
  let y : Q × R → Word Q M S R := fun i => t i.1 i.2 • singleX C B i
  have hd : d₃ C B t = ∑ i, y i := by
    apply pack_inj
    funext j
    rw [← xrow_boundary]
    rcases j with ⟨q,s⟩|⟨b,r⟩
    · change _ = (∑ i, y i).1 q s
      rw [Prod.fst_sum,Finset.sum_apply,Finset.sum_apply]
      apply Finset.sum_congr rfl
      intro i _
      rw [← singleX_pack,mul_comm]
      rfl
    · change _ = (∑ i, y i).2 b r
      rw [Prod.snd_sum,Finset.sum_apply,Finset.sum_apply]
      apply Finset.sum_congr rfl
      intro i _
      rw [← singleX_pack,mul_comm]
      rfl
  have hs (a : Finset (Q × R)) : ψ (p + ∑ i ∈ a, y i) = ψ p := by
    induction a using Finset.induction_on with
    | empty => simp
    | @insert i a hi ih =>
      rw [Finset.sum_insert hi, add_comm (y i),← add_assoc]
      have hv : t i.1 i.2 = 0 ∨ t i.1 i.2 = 1 :=
        (show ∀ b : ZMod 2, b = 0 ∨ b = 1 by decide) _
      rcases hv with h0|h1
      · simpa [y,h0] using ih
      · rw [show y i = singleX C B i by simp [y,h1]]
        exact (congrFun (h.1 i) _).trans ih
  rw [hd]
  exact hs _

theorem stabilized_support
    (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    {ψ : State Q M S R} (h : Stabilized C B P ψ) {p : Word Q M S R} (hp : ψ p ≠ 0) :
    d₂ C B p = 0 := by
  apply (zrow_cycles C B P hd p).mp
  intro i
  by_contra hi
  have hh := congrFun (h.2 i) p
  change (if _ then (1:ℂ) else -1) * ψ p = ψ p at hh
  rw [ite_eq_right hi] at hh
  have hm : (-1 : ℂ) = 1 := mul_right_cancel₀ hp (hh.trans (one_mul _).symm)
  norm_num at hm

theorem spanning
    (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    {ψ : State Q M S R} (h : Stabilized C B P ψ) :
    ∃ a : FrameCode.V k → ℂ, ψ = ∑ x, a x • ket C B e x := by
  refine ⟨fun x => ψ (rep C B e x) / coeff Q R, ?_⟩
  funext p
  rw [Finset.sum_apply]
  by_cases hp : d₂ C B p = 0
  · obtain ⟨x,hx⟩ := fiber_exists C B e hp
    rw [Finset.sum_eq_single x]
    · simp only [Pi.smul_apply, smul_eq_mul,ket,ite_eq_left hx]
      rw [div_mul_cancel₀ _ (by exact_mod_cast (coeff_pos (Q:=Q) (R:=R)).ne')]
      obtain ⟨t,ht⟩ := (fiber_coset C B e x p).mp hx
      rw [ht]
      exact stabilized_shift C B P h _ t
    · intro y _ hy
      have hn : ¬ Fiber C B e y p := fun ha => hy (fiber_unique C B e ha hx)
      simp [ket,hn]
    · simp
  · have hz : ψ p = 0 := by
      by_contra hn
      exact hp (stabilized_support C B P hd h hn)
    rw [hz]
    symm
    apply Finset.sum_eq_zero
    intro y _
    have hn : ¬ Fiber C B e y p := fun ha => hp ha.1
    simp [ket,hn]

omit [Fintype M] in
/-- Relabeling equality holds on the entire Hilbert space of code amplitudes,
    including complex superpositions, with precisely the same coefficients. -/
theorem superpose {σ : Equiv.Perm Q} {ρ : Equiv.Perm M} {τ : FrameCode.G k}
    (h : ∀ x, gate σ ρ (ket C B e x) = ket C B e (τ x)) (a : FrameCode.V k → ℂ) :
    gate σ ρ (∑ x, a x • ket C B e x) = ∑ x, a x • ket C B e (τ x) := by
  simp only [map_sum,map_smul,h]

/-- Full logical action in a single positive, orthonormal computational coset basis. -/
theorem no_phase (hfull : Full C B P k) :
    ∃ e : FrameCode.V k ≃ₗ[F] Homology C B,
      (∀ x, Stabilized C B P (ket C B e x)) ∧
      (∀ x y, inner (ket C B e x) (ket C B e y) = if x = y then 1 else 0) ∧
      ∀ τ : FrameCode.G k, ∃ (σ : Equiv.Perm Q) (ρ : Equiv.Perm M),
        (∀ j q, B (ρ j) (σ q) = B j q) ∧ (∀ q, σ q ∈ P ↔ q ∈ P) ∧
        ∀ x, gate σ ρ (ket C B e x) = ket C B e (τ x) := by
  obtain ⟨e,he⟩ := hfull
  refine ⟨e,ket_stabilized C B P e,orthonormal C B e,?_⟩
  intro τ
  obtain ⟨σ,ρ,hB,hP,h⟩ := he τ
  refine ⟨σ,ρ,hB,hP,?_⟩
  have forward (x : FrameCode.V k) (p : Word Q M S R) (hp : Fiber C B e x p) :
      Fiber C B e (τ x) (strings σ ρ p) := by
    let pc : LinearMap.ker (d₂Lin C B) := ⟨p,hp.1⟩
    obtain ⟨p',hp',hm⟩ := h x pc ((fiber_mk C B e x pc).mp hp)
    change Fiber C B e (τ x) (permute σ ρ pc.val)
    rw [← hp']
    exact (fiber_mk C B e (τ x) p').mpr hm
  intro x
  funext r
  obtain ⟨p,rfl⟩ := (strings σ ρ).surjective r
  have iff_mem : Fiber C B e x p ↔ Fiber C B e (τ x) (strings σ ρ p) := by
    refine ⟨forward x p,?_⟩
    intro hy
    have hc : d₂ C B (permute σ ρ p) = 0 := hy.1
    rw [d₂_permute C B σ ρ hB] at hc
    have hp : d₂ C B p = 0 := (strings σ ρ).injective hc
    obtain ⟨y,hyp⟩ := fiber_exists C B e hp
    have hxy := τ.injective (fiber_unique C B e hy (forward y p hyp))
    rw [hxy]
    exact hyp
  rw [gate_apply]
  simp only [ket,iff_mem]

theorem certified_states [Fintype T] {d : ℕ} (hc : Certified C B P k d) :
    ∃ ψ : FrameCode.V k → State Q M S R,
      (∀ x, Stabilized C B P (ψ x)) ∧
      (∀ x y, inner (ψ x) (ψ y) = if x = y then 1 else 0) ∧
      (∀ φ, Stabilized C B P φ → ∃ a : FrameCode.V k → ℂ, φ = ∑ x, a x • ψ x) ∧
      ∀ τ : FrameCode.G k, ∃ (σ : Equiv.Perm Q) (ρ : Equiv.Perm M),
        ∀ a : FrameCode.V k → ℂ, gate σ ρ (∑ x, a x • ψ x) = ∑ x, a x • ψ (τ x) := by
  obtain ⟨e,hs,ho,hg⟩ := no_phase C B P hc.full_action
  refine ⟨ket C B e,hs,ho,fun _ h => spanning C B P e hc.detect h,?_⟩
  intro τ
  obtain ⟨σ,ρ,_,_,h⟩ := hg τ
  exact ⟨σ,ρ,superpose C B e h⟩

theorem stable_iff_expansion (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    (ψ : State Q M S R) :
    Stabilized C B P ψ ↔ ∃ a : FrameCode.V k → ℂ, ψ = ∑ x, a x • ket C B e x := by
  refine ⟨spanning C B P e hd, ?_⟩
  rintro ⟨a,rfl⟩
  constructor
  · intro i
    funext p
    simp only [flip,Finset.sum_apply,Pi.smul_apply]
    apply Finset.sum_congr rfl
    intro x _
    exact congrArg (fun z : ℂ => a x • z) (congrFun ((ket_stabilized C B P e x).1 i) p)
  · intro j
    funext p
    simp only [phase,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x _
    rw [mul_left_comm]
    exact congrArg (fun z : ℂ => a x * z) (congrFun ((ket_stabilized C B P e x).2 j) p)

theorem physical_cnot [Fintype T] {d : ℕ} (hc : Certified C B P k d) :
    ∃ e : FrameCode.V k ≃ₗ[F] Homology C B,
      ∀ i j : Fin k, i ≠ j → ∃ (σ : Equiv.Perm Q) (ρ : Equiv.Perm M),
        ∀ a : FrameCode.V k → ℂ,
          gate σ ρ (∑ x, a x • ket C B e x) =
            ∑ x, a x • ket C B e (fun t => if t = j then x t + x i else x t) := by
  obtain ⟨e,_,_,hg⟩ := no_phase C B P hc.full_action
  refine ⟨e,?_⟩
  intro i j hij
  obtain ⟨σ,ρ,_,_,h⟩ := hg (FrameCode.cnot i j hij)
  refine ⟨σ,ρ,?_⟩
  have hv (x : FrameCode.V k) : FrameCode.cnot i j hij x =
      fun t => if t = j then x t + x i else x t := funext (FrameCode.cnot_apply i j hij x)
  have ha := superpose C B e h
  simp_rw [hv] at ha
  exact ha

end
end Phantom.Product.Physical
