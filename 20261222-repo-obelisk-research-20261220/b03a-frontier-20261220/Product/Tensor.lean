import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Two
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Finite binary tensor CSS transfer, following §1 of TRADEOFF.md.
    All index types are arbitrary, including redundant indexed rows of B. -/
namespace Phantom.Product

open Matrix Finset
open scoped BigOperators
noncomputable section
abbrev F := ZMod 2
abbrev Vec (S : Type) := S → F
abbrev Word (Q M S R : Type) := (Q → Vec S) × (M → Vec R)
variable {Q M S R T : Type}

def wt {I : Type} [Fintype I] (v : Vec I) : ℕ :=
  ∑ i, if v i = 0 then 0 else 1

def mix [Fintype Q] {I : Type} (B : Matrix M Q F) (x : Q → Vec I) (j : M) :=
  ∑ q, B j q • x q

theorem twice {I : Type} (v : Vec I) : v + v = 0 := by
  funext i
  exact CharTwo.add_self_eq_zero (v i)

theorem mix_add [Fintype Q] {I : Type} (B : Matrix M Q F) (x y : Q → Vec I) :
    mix B (x + y) = mix B x + mix B y := by
  funext j
  simp [mix, smul_add, Finset.sum_add_distrib]

theorem mix_pure [Fintype Q] {I : Type} (B : Matrix M Q F) (c : Vec Q) (v : Vec I) (j : M) :
    mix B (fun q => c q • v) j = (B *ᵥ c) j • v := by
  simp [mix, mulVec, dotProduct, Finset.sum_smul, mul_smul]

variable [Fintype Q] [Fintype S] [Fintype R]

/-- A generator and its dual, with the one-qubit hypothesis in elementary form. -/
structure Base (S R T : Type) [Fintype S] [Fintype R] where
  A : Matrix S R F
  E : Matrix T S F
  EA : ∀ t, E *ᵥ (A *ᵥ t) = 0
  inj : Function.Injective A.mulVec
  u : Vec S
  v : Vec S
  Eu : E *ᵥ u = 0
  vA : ∀ t, v ⬝ᵥ (A *ᵥ t) = 0
  vu : v ⬝ᵥ u = 1
  span : ∀ x, E *ᵥ x = 0 → ∃ (a : F) (t : Vec R), x = a • u + A *ᵥ t

variable (C : Base S R T) (B : Matrix M Q F)

def d₃ (t : Q → Vec R) : Word Q M S R :=
  (fun q => C.A *ᵥ t q, mix B t)

def d₂ (p : Word Q M S R) : (Q → Vec T) × (M → Vec S) :=
  (fun q => C.E *ᵥ p.1 q, fun j => mix B p.1 j + C.A *ᵥ p.2 j)

theorem chain (t : Q → Vec R) : d₂ C B (d₃ C B t) = 0 := by
  apply Prod.ext
  · funext q
    exact C.EA _
  · funext j
    change mix B (fun q => C.A *ᵥ t q) j + C.A *ᵥ mix B t j = 0
    simp only [mix, mulVec_sum, mulVec_smul, twice]

theorem d₂_add (p p' : Word Q M S R) : d₂ C B (p + p') = d₂ C B p + d₂ C B p' := by
  apply Prod.ext
  · funext q
    exact mulVec_add _ _ _
  · funext j
    simp [d₂, mix_add, mulVec_add, add_add_add_comm]

def project (p : Word Q M S R) : Vec Q := fun q => C.v ⬝ᵥ p.1 q

def lift (c : Vec Q) : Word Q M S R := (fun q => c q • C.u, 0)

omit [Fintype Q] in
theorem project_add (p p' : Word Q M S R) :
    project C (p + p') = project C p + project C p' := by
  funext q
  exact dotProduct_add _ _ _

theorem project_d₃ (t : Q → Vec R) : project C (d₃ C B t) = 0 := by
  funext q
  exact C.vA _

omit [Fintype Q] in
theorem project_lift (c : Vec Q) : project C (lift (M := M) C c) = c := by
  funext q
  simp [project, lift, dotProduct_smul, C.vu]

theorem lift_cycle {c : Vec Q} (h : B *ᵥ c = 0) : d₂ C B (lift C c) = 0 := by
  apply Prod.ext
  · funext q
    simp [d₂, lift, mulVec_smul, C.Eu]
  · funext j
    simp [d₂, lift, mix_pure, h]

theorem project_cycle {p : Word Q M S R} (h : d₂ C B p = 0) :
    B *ᵥ project C p = 0 := by
  funext j
  have hj : mix B p.1 j + C.A *ᵥ p.2 j = 0 := congrFun (congrArg Prod.snd h) j
  have hh := congrArg (fun x => C.v ⬝ᵥ x) hj
  simpa [mix, dotProduct_add, C.vA, dotProduct_sum, dotProduct_smul, project, mulVec,
    show ∀ f g : Vec Q, f ⬝ᵥ g = ∑ i, f i * g i from fun _ _ => rfl] using hh

theorem zero_class {p : Word Q M S R} (h : d₂ C B p = 0) (hz : project C p = 0) :
    ∃ t, p = d₃ C B t := by
  have hx : ∀ q, ∃ t, p.1 q = C.A *ᵥ t := by
    intro q
    obtain ⟨a, t, ht⟩ := C.span (p.1 q) (congrFun (congrArg Prod.fst h) q)
    have ha : C.v ⬝ᵥ p.1 q = 0 := congrFun hz q
    rw [ht, dotProduct_add, C.vA, dotProduct_smul, C.vu, smul_eq_mul, mul_one, add_zero] at ha
    exact ⟨t, by simpa [ha] using ht⟩
  choose t ht using hx
  refine ⟨t, Prod.ext (funext ht) ?_⟩
  funext j
  apply C.inj
  have hj : mix B p.1 j + C.A *ᵥ p.2 j = 0 := congrFun (congrArg Prod.snd h) j
  rw [funext ht] at hj
  simp only [mix, d₃, mulVec_sum, mulVec_smul] at hj ⊢
  exact add_left_cancel (hj.trans (twice _).symm)

theorem same_class {p p' : Word Q M S R} (h : d₂ C B p = 0) (h' : d₂ C B p' = 0) :
    project C p = project C p' ↔ ∃ t, p = p' + d₃ C B t := by
  constructor
  · intro he
    obtain ⟨t, ht⟩ := zero_class C B (p := p + p') (by rw [d₂_add, h, h', zero_add])
      (by rw [project_add, he, twice])
    refine ⟨t, ?_⟩
    rw [← ht, add_left_comm]
    have hh : p' + p' = 0 := by
      apply Prod.ext <;> funext i <;> exact twice _
    rw [hh, add_zero]
  · rintro ⟨t, rfl⟩
    rw [project_add, project_d₃, add_zero]

theorem normal_form {p : Word Q M S R} (h : d₂ C B p = 0) :
    ∃ t, p = lift C (project C p) + d₃ C B t :=
  (same_class C B h (lift_cycle C B (project_cycle C B h))).mp (project_lift _ _).symm

def XLogical (p : Word Q M S R) : Prop := d₂ C B p = 0 ∧ ¬ ∃ t, p = d₃ C B t

theorem logical_iff {p : Word Q M S R} :
    XLogical C B p ↔ d₂ C B p = 0 ∧ project C p ≠ 0 := by
  constructor
  · exact fun h => ⟨h.1, fun he => h.2 (zero_class C B h.1 he)⟩
  · rintro ⟨h, hn⟩
    refine ⟨h, ?_⟩
    rintro ⟨t, rfl⟩
    exact hn (project_d₃ C B t)

variable [Fintype M]

def weight (p : Word Q M S R) : ℕ :=
  (∑ q, wt (p.1 q)) + (∑ j, wt (p.2 j))

theorem x_lower {D a : ℕ}
    (hD : ∀ c, B *ᵥ c = 0 → c ≠ 0 → D ≤ wt c)
    (ha : ∀ x, C.E *ᵥ x = 0 → (¬ ∃ t, x = C.A *ᵥ t) → a ≤ wt x)
    {p : Word Q M S R} (hp : XLogical C B p) : D * a ≤ weight p := by
  obtain ⟨hc, hn⟩ := (logical_iff C B).mp hp
  calc
    _ ≤ wt (project C p) * a := Nat.mul_le_mul_right _ (hD _ (project_cycle C B hc) hn)
    _ ≤ ∑ q, wt (p.1 q) := by
      rw [wt, Finset.sum_mul]
      apply Finset.sum_le_sum
      intro q _
      split
      · simp
      · rename_i hq
        rw [one_mul]
        apply ha _ (congrFun (congrArg Prod.fst hc) q)
        rintro ⟨t, ht⟩
        exact hq (show C.v ⬝ᵥ p.1 q = 0 by rw [ht, C.vA])
    _ ≤ _ := Nat.le_add_right _ _

theorem lift_weight (c : Vec Q) : weight (lift (M := M) C c) = wt c * wt C.u := by
  have hz : wt (0 : Vec R) = 0 := by simp [wt]
  simp only [weight, lift, Pi.zero_apply, hz, sum_const_zero, add_zero]
  rw [wt, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro q _
  by_cases hq : c q = 0
  · simp [hq, wt]
  · have ho : c q = 1 := (show ∀ a : ZMod 2, a ≠ 0 → a = 1 by decide) _ hq
    simp [ho]

theorem x_upper {c : Vec Q} (hc : B *ᵥ c = 0) (hne : c ≠ 0) :
    ∃ p, XLogical C B p ∧ weight p = wt c * wt C.u :=
  ⟨lift C c, (logical_iff C B).mpr ⟨lift_cycle C B hc, by rw [project_lift]; exact hne⟩,
   lift_weight C c⟩

def pair (z p : Word Q M S R) : F :=
  (∑ q, z.1 q ⬝ᵥ p.1 q) + (∑ j, z.2 j ⬝ᵥ p.2 j)

theorem pair_add (z p p' : Word Q M S R) : pair z (p + p') = pair z p + pair z p' := by
  simp [pair, dotProduct_add, sum_add_distrib, add_add_add_comm]

/-- Orthogonality to boundaries and nonzero pairing on the cycle space. -/
def ZLogical (z : Word Q M S R) : Prop :=
  (∀ t, pair z (d₃ C B t) = 0) ∧ ∃ p, d₂ C B p = 0 ∧ pair z p ≠ 0

def contract (c : Vec Q) (x : Q → Vec S) : Vec S := ∑ q, c q • x q

theorem contract_pair (z : Word Q M S R) (c : Vec Q) (w : Vec S) :
    contract c z.1 ⬝ᵥ w = pair z (fun q => c q • w, 0) := by
  simp [contract, pair, sum_dotProduct, smul_dotProduct, dotProduct_smul]

theorem contract_check (z : Word Q M S R) (hz : ∀ t, pair z (d₃ C B t) = 0)
    {c : Vec Q} (hc : B *ᵥ c = 0) (t : Vec R) :
    contract c z.1 ⬝ᵥ (C.A *ᵥ t) = 0 := by
  have he : d₃ C B (fun q => c q • t) = (fun q => c q • (C.A *ᵥ t), 0) := by
    apply Prod.ext
    · funext q
      exact mulVec_smul _ _ _
    · funext j
      simp [d₃, mix_pure, hc]
  rw [contract_pair, ← he]
  exact hz _

omit [Fintype R] in
theorem contract_weight (c : Vec Q) (x : Q → Vec S) :
    wt (contract c x) ≤ ∑ q, wt (x q) := by
  unfold wt
  rw [Finset.sum_comm (s := (univ : Finset Q))]
  apply Finset.sum_le_sum
  intro i _
  split
  · exact Nat.zero_le _
  · rename_i hn
    have h : ∃ q, x q i ≠ 0 := by
      by_contra! he
      apply hn
      simp [contract, Finset.sum_apply, he]
    obtain ⟨q, hq⟩ := h
    have hs := Finset.single_le_sum (s := univ)
      (f := fun q => if x q i = 0 then (0 : ℕ) else 1)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ q)
    simpa [hq] using hs

theorem z_lower {b : ℕ}
    (hb : ∀ z, (∀ t, z ⬝ᵥ (C.A *ᵥ t) = 0) → z ⬝ᵥ C.u ≠ 0 → b ≤ wt z)
    {z : Word Q M S R} (hz : ZLogical C B z) : b ≤ weight z := by
  obtain ⟨hcheck, p, hp, hpair⟩ := hz
  obtain ⟨t, ht⟩ := normal_form C B hp
  rw [ht, pair_add, hcheck, add_zero] at hpair
  have hne : contract (project C p) z.1 ⬝ᵥ C.u ≠ 0 := by
    rw [contract_pair]
    exact hpair
  exact le_trans (hb _ (contract_check C B z hcheck (project_cycle C B hp)) hne)
    (le_trans (contract_weight _ _) (Nat.le_add_right _ _))

theorem z_upper {c : Vec Q} (hc : B *ᵥ c = 0) (hne : c ≠ 0) :
    ∃ z, ZLogical C B z ∧ weight z = wt C.v := by
  classical
  have he : ∃ i, c i ≠ 0 := by
    by_contra! hn
    exact hne (funext hn)
  obtain ⟨i, hi⟩ := he
  let z : Word Q M S R := (fun q => if q = i then C.v else 0, 0)
  have ite_dotProduct (q : Q) (x : Vec S) :
      (if q = i then C.v else 0) ⬝ᵥ x = (if q = i then C.v ⬝ᵥ x else 0) := by
    by_cases h : q = i <;> simp [h]
  refine ⟨z, ⟨?_, lift C c, lift_cycle C B hc, ?_⟩, ?_⟩
  · intro t
    simp [pair, z, d₃, ite_dotProduct, C.vA]
  · simp [pair, z, lift, ite_dotProduct, dotProduct_smul, C.vu, hi]
  · have hz : wt (0 : Vec R) = 0 := by simp [wt]
    have hz' : wt (0 : Vec S) = 0 := by simp [wt]
    simp [weight, z, apply_ite wt, hz, hz']

/-- Pullback convention for all coordinate permutations. -/
def permute (σ : Equiv.Perm Q) (τ : Equiv.Perm M) (p : Word Q M S R) :
    Word Q M S R := (p.1 ∘ σ, p.2 ∘ τ)

variable (σ : Equiv.Perm Q) (τ : Equiv.Perm M)

omit [Fintype Q] [Fintype M] in
theorem project_permute (p : Word Q M S R) :
    project C (permute σ τ p) = project C p ∘ σ := rfl

omit [Fintype Q] [Fintype M] in
theorem lift_permute (c : Vec Q) :
    lift C (c ∘ σ) = permute σ τ (lift C c) := rfl

omit [Fintype M] in
theorem mix_permute {I : Type} (hB : ∀ j q, B (τ j) (σ q) = B j q) (x : Q → Vec I) :
    mix B (x ∘ σ) = mix B x ∘ τ := by
  funext j
  simpa [mix, Function.comp, hB] using
    (Equiv.sum_comp σ (fun q => B (τ j) q • x q))

omit [Fintype M] in
theorem d₃_permute (hB : ∀ j q, B (τ j) (σ q) = B j q) (t : Q → Vec R) :
    d₃ C B (t ∘ σ) = permute σ τ (d₃ C B t) :=
  Prod.ext rfl (mix_permute B σ τ hB t)

omit [Fintype M] in
theorem d₂_permute (hB : ∀ j q, B (τ j) (σ q) = B j q) (p : Word Q M S R) :
    d₂ C B (permute σ τ p) = permute σ τ (d₂ C B p) := by
  refine Prod.ext rfl ?_
  funext j
  simp [permute, d₂, mix_permute B σ τ hB]

omit [Fintype M] in
theorem detect_cycle (marked : Set Q)
    (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ marked, c q = 0) → c = 0)
    (p : Word Q M S R) (hm : ∀ q ∈ marked, C.E *ᵥ p.1 q = 0)
    (hy : (d₂ C B p).2 = 0) : d₂ C B p = 0 := by
  refine Prod.ext ?_ hy
  funext q i
  let c : Vec Q := fun a => (C.E *ᵥ p.1 a) i
  have hc : B *ᵥ c = 0 := by
    funext j
    have hj : mix B p.1 j + C.A *ᵥ p.2 j = 0 := congrFun hy j
    have hs := congrArg C.E.mulVec hj
    rw [mulVec_add, C.EA, add_zero, mulVec_zero] at hs
    simp only [mix, mulVec_sum, mulVec_smul] at hs
    simpa [Finset.sum_apply, c, mulVec, dotProduct] using congrFun hs i
  have hzero := hd c hc (fun a ha => congrFun (hm a ha) i)
  exact congrFun hzero q

end
end Phantom.Product
