import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
An alternative to complete flags for the classical factor.
At frame g and vector x, all slots carry the value L(g x).
The equality cycle leaves one external incidence free at each slot.
-/
noncomputable section
open Classical Finset Module
open scoped Matrix
namespace FrameCode

abbrev F := ZMod 2
abbrev V (k : ℕ) := Fin k → F
abbrev G (k : ℕ) := V k ≃ₗ[F] V k
abbrev Pad (k : ℕ) := Fin k × Fin k → F
variable {k : ℕ}

instance instFrames (k : ℕ) : Fintype (G k) :=
  letI : Finite (V k →ₗ[F] V k) := Module.finite_of_finite F
  letI : Fintype (V k →ₗ[F] V k) := Fintype.ofFinite _
  Fintype.ofInjective (fun g : G k => g.toLinearMap) LinearEquiv.toLinearMap_injective

abbrev Slot (k : ℕ) := G k ⊕ G k ⊕ V k ⊕ V k ⊕ V k ⊕ Pad k
abbrev Site (k : ℕ) := G k × V k × Slot k
abbrev Row (k : ℕ) := G k × V k × (Slot k ⊕ G k ⊕ V k)

def a (h : G k) : Slot k := .inl h
def b (h : G k) : Slot k := .inr (.inl h)
def c (x : V k) : Slot k := .inr (.inr (.inl x))
def d (x : V k) : Slot k := .inr (.inr (.inr (.inl x)))
def e (x : V k) : Slot k := .inr (.inr (.inr (.inr (.inl x))))

def rot (α : Type) [Fintype α] : Equiv.Perm α :=
  (Fintype.equivFin α).symm.permCongr (finRotate _)

theorem rot_const {α : Type} [Fintype α] (f : α → F) (h : ∀ i, f i = f (rot α i))
    (i j : α) : f i = f j := by
  have aux : ∀ (n : ℕ) (u : Fin n → F), (∀ x, u x = u (finRotate n x)) →
      ∀ x y, u x = u y := by
    intro n u hu x y
    cases n with
    | zero => exact Fin.elim0 x
    | succ n =>
      have w (z : Fin (n+1)) : u 0 = u z := by
        induction z using Fin.induction with
        | zero => rfl
        | succ z ih =>
          simpa only [finRotate_apply, Fin.coeSucc_eq_succ] using ih.trans (hu z.castSucc)
      exact (w x).symm.trans (w y)
  let t := Fintype.equivFin α
  have H := aux _ (fun x => f (t.symm x)) (by
    intro x
    simpa [rot, Equiv.permCongr_apply, t] using h (t.symm x)) (t i) (t j)
  simpa using H

def unitRow (q : Site k) : Site k → F := fun s => if q = s then 1 else 0

def check : Matrix (Row k) (Site k) F := Matrix.of fun
  | (g,x,.inl i) => unitRow (g,x,i) + unitRow (g,x,rot _ i)
  | (g,x,.inr (.inl h)) => unitRow (g,h x,a h) + unitRow (g*h,x,b h)
  | (g,x,.inr (.inr y)) => unitRow (g,x,c y) + unitRow (g,y,d x) + unitRow (g,x+y,e x)

theorem dot_unit (q : Site k) (w : Site k → F) : unitRow q ⬝ᵥ w = w q := by
  simp [dotProduct, unitRow, Finset.sum_ite_eq]

theorem ker_iff (w : Site k → F) : check *ᵥ w = 0 ↔
    (∀ g x i, w (g,x,i) = w (g,x,rot _ i)) ∧
    (∀ g x (h : G k), w (g,h x,a h) = w (g*h,x,b h)) ∧
    (∀ g x y, w (g,x,c y) + w (g,y,d x) = w (g,x+y,e x)) := by
  have aux (x y : F) : x + y = 0 ↔ x = y := by
    rw [← eq_neg_iff_add_eq_zero, ZMod.neg_eq_self_mod_two]
  rw [funext_iff]
  simp only [Prod.forall, Sum.forall, Pi.zero_apply, Matrix.mulVec, check, Matrix.of_apply,
    add_dotProduct, dot_unit, aux, forall_and]

def mark (k : ℕ) : Slot k := .inr (.inr (.inr (.inr (.inr 0))))

def encode : Dual F (V k) →ₗ[F] (Site k → F) where
  toFun L q := L (q.1 q.2.1)
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem encode_apply (L : Dual F (V k)) (g : G k) (x : V k) (i : Slot k) :
    encode L (g,x,i) = L (g x) := rfl

theorem encode_injective : Function.Injective (encode (k:=k)) := by
  intro L N h
  apply LinearMap.ext; intro x
  exact congrFun h (1,x,mark k)

theorem kernel : LinearMap.ker (check (k:=k)).mulVecLin = LinearMap.range (encode (k:=k)) := by
  ext w
  change check *ᵥ w = 0 ↔ ∃ L, encode L = w
  rw [ker_iff]
  constructor
  · rintro ⟨hc, ht, hp⟩
    have same (g : G k) (x : V k) (i j : Slot k) : w (g,x,i) = w (g,x,j) :=
      rot_const (fun t => w (g,x,t)) (hc g x) i j
    let f := fun x : V k => w (1,x,mark k)
    have hf (x y : V k) : f (x+y) = f x + f y := by
      unfold f
      rw [same 1 (x+y) (mark k) (e x), ← hp, same 1 x (c y) (mark k),
        same 1 y (d x) (mark k)]
    let L : V k →+ F := {
      toFun := f
      map_add' := hf
      map_zero' := by simpa only [zero_add, CharTwo.add_self_eq_zero] using hf 0 0 }
    refine ⟨L.toZModLinearMap 2, ?_⟩
    funext ⟨g,x,i⟩
    change w (1,g x,mark k) = w (g,x,i)
    rw [same 1 (g x) (mark k) (a g), ht, one_mul, same g x (b g) i]
  · rintro ⟨L,rfl⟩
    exact ⟨fun _ _ _ => rfl, fun _ _ _ => rfl, by
      intro g x y
      simp only [encode_apply, map_add]⟩

theorem dimension : finrank F (LinearMap.ker (check (k:=k)).mulVecLin) = k := by
  rw [kernel, LinearMap.finrank_range_of_inj encode_injective]
  change finrank F (V k →ₗ[F] F) = k
  rw [Module.finrank_linearMap, finrank_self, mul_one, finrank_pi, Fintype.card_fin]

/-- Left action on the frame, leaving vector coordinates and row labels fixed. -/
def shift (p : G k) (α : Type) : Equiv.Perm (G k × V k × α) :=
  (Equiv.mulLeft p).prodCongr (Equiv.refl _)

@[simp] theorem shift_apply {α : Type} (p : G k) (g : G k) (x : V k) (i : α) :
    shift p α (g,x,i) = (p*g,x,i) := rfl

theorem unit_shift (p : G k) (q s : Site k) :
    unitRow (shift p _ q) (shift p _ s) = unitRow q s := by
  simp [unitRow]

theorem check_shift (p : G k) (r : Row k) (s : Site k) :
    check (shift p _ r) (shift p _ s) = check r s := by
  rcases r with ⟨g,x,i|h|y⟩
  · exact congrArg₂ (· + ·) (unit_shift p (g,x,i) s) (unit_shift p (g,x,rot _ i) s)
  · have H := congrArg₂ (· + ·) (unit_shift p (g,h x,a h) s) (unit_shift p (g*h,x,b h) s)
    simp only [shift_apply, ← mul_assoc] at H
    exact H
  · exact congrArg₂ (· + ·) (congrArg₂ (· + ·) (unit_shift p (g,x,c y) s)
        (unit_shift p (g,y,d x) s)) (unit_shift p (g,x+y,e x) s)

/-- The same left action works on sites and indexed checks. -/
theorem shift_one (k : ℕ) (α : Type) : shift (1 : G k) α = 1 := by
  apply Equiv.ext
  rintro ⟨g,x,i⟩
  rw [shift_apply, one_mul]
  rfl

theorem shift_mul (g h : G k) (α : Type) :
    shift (g*h) α = shift g α * shift h α := by
  apply Equiv.ext
  rintro ⟨p,x,i⟩
  rw [Equiv.Perm.mul_apply, shift_apply, shift_apply, shift_apply, mul_assoc]

theorem shift_free {α : Type} (g : G k) (z : G k × V k × α) (hz : shift g α z = z) :
    g = 1 := by
  have h : g*z.1 = z.1 := congrArg Prod.fst hz
  exact mul_right_cancel (h.trans (one_mul _).symm)

theorem shift_action (g : G k) (L : Dual F (V k)) (q : Site k) :
    encode L (shift g _ q) = encode (g.dualMap L) q := rfl

theorem full_dual (τ : Dual F (V k) ≃ₗ[F] Dual F (V k)) :
    ∃ g : G k, g.dualMap = τ := by
  let T := Module.evalEquiv F (V k)
  refine ⟨(T.trans τ.dualMap).trans T.symm, ?_⟩
  apply LinearEquiv.ext
  intro L
  apply LinearMap.ext
  intro v
  change T (T.symm (τ.dualMap (T v))) L = _
  rw [T.apply_symm_apply]
  rfl

def marks (k : ℕ) : Set (Site k) := {q | q.2.2 = mark k}

theorem mark_test (w : Site k → F) (hw : check *ᵥ w = 0)
    (hz : ∀ q ∈ marks k, w q = 0) : w = 0 := by
  funext ⟨g,x,i⟩
  exact (rot_const (fun j => w (g,x,j)) ((ker_iff w).mp hw |>.1 g x) i (mark k)).trans
    (hz (g,x,mark k) rfl)

theorem symmetry_marks (τ : Dual F (V k) ≃ₗ[F] Dual F (V k)) :
    ∃ (σ : Equiv.Perm (Site k)) (ρ : Equiv.Perm (Row k)),
      (∀ r q, check (ρ r) (σ q) = check r q) ∧
      (∀ L q, encode L (σ q) = encode (τ L) q) ∧
      (∀ q, σ q ∈ marks k ↔ q ∈ marks k) := by
  obtain ⟨g,rfl⟩ := full_dual τ
  exact ⟨shift g _, shift g _, check_shift g, shift_action g, fun _ => Iff.rfl⟩

theorem symmetry (τ : Dual F (V k) ≃ₗ[F] Dual F (V k)) :
    ∃ (σ : Equiv.Perm (Site k)) (ρ : Equiv.Perm (Row k)),
      (∀ r q, check (ρ r) (σ q) = check r q) ∧
      (∀ L q, encode L (σ q) = encode (τ L) q) := by
  obtain ⟨σ,ρ,h,h',_⟩ := symmetry_marks τ
  exact ⟨σ,ρ,h,h'⟩

/-- Support bounds use only incidence, so they also apply if terms cancel. -/
theorem incidences (r : Row k) (s : Site k) (h : check r s ≠ 0) :
    match r with
    | (g,x,.inl i) => s = (g,x,i) ∨ s = (g,x,rot _ i)
    | (g,x,.inr (.inl t)) => s = (g,t x,a t) ∨ s = (g*t,x,b t)
    | (g,x,.inr (.inr y)) => s = (g,x,c y) ∨ s = (g,y,d x) ∨ s = (g,x+y,e x) := by
  rcases r with ⟨g,x,i|t|y⟩ <;>
    simp only [check, Matrix.of_apply, Pi.add_apply, unitRow] at h <;>
    split_ifs at h <;> solve_by_elim [Or.inl, Or.inr, Eq.symm]

theorem row_degree (r : Row k) :
    (univ.filter fun s => check r s ≠ 0).card ≤ 3 := by
  rcases r with ⟨g,x,i|t|y⟩
  · apply le_trans _ (show ({(g,x,i),(g,x,rot _ i)} : Finset (Site k)).card ≤ 3 from
      le_trans card_le_two (by decide))
    apply card_le_card
    intro s hs
    simpa only [mem_insert, mem_singleton] using incidences _ s (mem_filter.mp hs).2
  · apply le_trans _ (show ({(g,t x,a t),(g*t,x,b t)} : Finset (Site k)).card ≤ 3 from
      le_trans card_le_two (by decide))
    apply card_le_card
    intro s hs
    simpa only [mem_insert, mem_singleton] using incidences _ s (mem_filter.mp hs).2
  · apply le_trans _ (show ({(g,x,c y),(g,y,d x),(g,x+y,e x)} : Finset (Site k)).card ≤ 3
      from card_le_three)
    apply card_le_card
    intro s hs
    simpa only [mem_insert, mem_singleton] using incidences _ s (mem_filter.mp hs).2

def external : Site k → Row k
  | (g,z,.inl t) => (g,t.symm z,.inr (.inl t))
  | (g,z,.inr (.inl t)) => (g*t⁻¹,z,.inr (.inl t))
  | (g,z,.inr (.inr (.inl y))) => (g,z,.inr (.inr y))
  | (g,z,.inr (.inr (.inr (.inl x)))) => (g,x,.inr (.inr z))
  | (g,z,.inr (.inr (.inr (.inr (.inl x))))) => (g,x,.inr (.inr (z-x)))
  | (g,z,.inr (.inr (.inr (.inr (.inr p))))) => (g,z,.inl (.inr (.inr (.inr (.inr (.inr p))))))

theorem col_incidence (r : Row k) (s : Site k) (h : check r s ≠ 0) :
    r = (s.1,s.2.1,.inl s.2.2) ∨ r = (s.1,s.2.1,.inl ((rot _).symm s.2.2)) ∨
    r = external s := by
  have H := incidences r s h
  rcases r with ⟨g,x,i|t|y⟩
  · rcases H with rfl|rfl
    · exact .inl rfl
    · exact .inr (.inl (by rw [Equiv.symm_apply_apply]))
  · rcases H with rfl|rfl <;> right <;> right <;> simp [external, a, b]
  · rcases H with rfl|rfl|rfl <;> right <;> right <;> simp [external, c, d, e]

theorem col_degree (s : Site k) :
    (univ.filter fun r => check r s ≠ 0).card ≤ 3 := by
  apply le_trans _ (show ({(s.1,s.2.1,.inl s.2.2),
      (s.1,s.2.1,.inl ((rot _).symm s.2.2)),external s} : Finset (Row k)).card ≤ 3
      from card_le_three)
  apply card_le_card
  intro r hr
  simpa only [mem_insert, mem_singleton] using col_incidence r s (mem_filter.mp hr).2

theorem mark_degree (g : G k) (x : V k) :
    (univ.filter fun r => check r (g,x,mark k) ≠ 0).card ≤ 2 := by
  apply le_trans _ (show ({(g,x,.inl (mark k)),
      (g,x,.inl ((rot _).symm (mark k)))} : Finset (Row k)).card ≤ 2 from card_le_two)
  apply card_le_card
  intro r hr
  simp only [mem_insert, mem_singleton]
  rcases col_incidence _ _ (mem_filter.mp hr).2 with h|h|h
  · exact Or.inl h
  · exact Or.inr h
  · exact Or.inl h

theorem marks_degree (q : Site k) (hq : q ∈ marks k) :
    (univ.filter fun r => check r q ≠ 0).card ≤ 2 := by
  rcases q with ⟨g,x,i⟩
  change i = mark k at hq
  subst i
  exact mark_degree g x

/-- Translation of labels by v, separately in each frame. -/
def translate (v : V k) : Equiv.Perm (Site k) where
  toFun q := (q.1, q.2.1 + q.1.symm v, q.2.2)
  invFun q := (q.1, q.2.1 - q.1.symm v, q.2.2)
  left_inv := by rintro ⟨g,x,i⟩; simp
  right_inv := by rintro ⟨g,x,i⟩; simp

theorem distance (L : Dual F (V k)) (hL : L ≠ 0) :
    2 * (univ.filter fun q => encode L q ≠ 0).card = Fintype.card (Site k) := by
  obtain ⟨v,hv⟩ : ∃ v, L v ≠ 0 := by
    by_contra! h
    apply hL
    exact LinearMap.ext h
  have binary : ∀ a b : F, b ≠ 0 → (a ≠ 0 ↔ a+b = 0) := by decide
  have paired : (univ.filter fun q => encode L q ≠ 0).card =
      (univ.filter fun q => encode L q = 0).card := by
    apply card_equiv (translate v)
    rintro ⟨g,x,i⟩
    simp only [mem_filter, mem_univ, true_and, translate, Equiv.coe_fn_mk,
      encode_apply, map_add, LinearEquiv.apply_symm_apply]
    exact binary _ _ hv
  have H := card_filter_add_card_filter_not (s := univ) (fun q => encode L q = 0)
  rw [two_mul, paired]
  rw [card_univ, paired] at H
  exact H

theorem card_V : Fintype.card (V k) = 2^k := by
  simp [V, F, ZMod.card]

theorem card_pad : Fintype.card (Pad k) = 2^(k^2) := by
  simp [Pad, F, ZMod.card, sq]

theorem card_G : Fintype.card (G k) ≤ 2^(k^2) := by
  let : Finite (V k →ₗ[F] V k) := Module.finite_of_finite F
  let : Fintype (V k →ₗ[F] V k) := Fintype.ofFinite _
  apply le_trans (Fintype.card_le_of_injective (fun g : G k => g.toLinearMap)
    LinearEquiv.toLinearMap_injective)
  rw [Module.card_eq_pow_finrank (K:=F), Module.finrank_linearMap, finrank_pi,
    Fintype.card_fin, ZMod.card, sq]

theorem slots :
    Fintype.card (Slot k) = 2 * Fintype.card (G k) + 3 * 2^k + 2^(k^2) := by
  simp only [Slot, Fintype.card_sum, card_V, card_pad]
  omega

theorem count_sites :
    Fintype.card (Site k) = Fintype.card (G k) * 2^k * Fintype.card (Slot k) := by
  simp only [Site, Fintype.card_prod, card_V, mul_assoc]

theorem count_rows :
    Fintype.card (Row k) = Fintype.card (G k) * 2^k *
      (Fintype.card (Slot k) + (Fintype.card (G k) + 2^k)) := by
  simp only [Row, Fintype.card_prod, Fintype.card_sum, card_V, mul_assoc]

theorem rows_le : Fintype.card (Row k) ≤ 2 * Fintype.card (Site k) := by
  rw [count_rows, count_sites, mul_left_comm 2]
  apply Nat.mul_le_mul_left
  rw [slots]
  rw [two_mul (2 * _ + _ + _)]
  apply Nat.add_le_add_left
  exact le_trans (Nat.add_le_add (Nat.le_mul_of_pos_left _ (by decide : 0 < 2))
    (Nat.le_mul_of_pos_left _ (by decide : 0 < 3))) (Nat.le_add_right _ _)

theorem lower_size : 2^(k^2) ≤ Fintype.card (Site k) := by
  rw [count_sites, slots]
  exact le_trans (Nat.le_add_left _ _) (Nat.le_mul_of_pos_left _ (by positivity))

theorem upper_size (hk : 1 ≤ k) :
    Fintype.card (Site k) + Fintype.card (Row k) ≤ 2^(7*k^2) := by
  have h : 2^k ≤ (2:ℕ)^(k^2) := by
    apply Nat.pow_le_pow_right (by decide)
    nlinarith
  have hg := card_G (k:=k)
  have hs : Fintype.card (Slot k) + (Fintype.card (Slot k) + (Fintype.card (G k) + 2^k)) ≤
      2^4 * 2^(k^2) := by
    rw [slots]
    omega
  rw [count_sites, count_rows, ← mul_add]
  apply le_trans (Nat.mul_le_mul (Nat.mul_le_mul hg h) hs)
  rw [← pow_add, ← pow_add, ← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  nlinarith


/-- The common logical coordinates are the coefficients in the standard dual basis. -/
def coords (k : ℕ) : Dual F (V k) ≃ₗ[F] V k :=
  (Pi.basisFun F (Fin k)).dualBasis.equivFun

theorem coords_apply (L : Dual F (V k)) (i : Fin k) :
    coords k L i = L (Pi.single i 1) := by
  rw [coords, Basis.equivFun_apply, Basis.dualBasis_repr, Pi.basisFun_apply]

def bits (k : ℕ) : V k ≃ₗ[F] LinearMap.ker (check (k:=k)).mulVecLin :=
  (coords k).symm.trans ((LinearEquiv.ofInjective encode encode_injective).trans
    (LinearEquiv.ofEq _ _ kernel.symm))

theorem bits_apply (x : V k) (q : Site k) :
    (bits k x).val q = encode ((coords k).symm x) q := rfl

theorem all_actions (τ : G k) :
    ∃ (σ : Equiv.Perm (Site k)) (ρ : Equiv.Perm (Row k)),
      (∀ r q, check (ρ r) (σ q) = check r q) ∧
      (∀ x q, (bits k x).val (σ q) = (bits k (τ x)).val q) ∧
      (∀ q, σ q ∈ marks k ↔ q ∈ marks k) := by
  obtain ⟨σ,ρ,hB,hE,hM⟩ := symmetry_marks (((coords k).trans τ).trans (coords k).symm)
  refine ⟨σ,ρ,hB,?_,hM⟩
  intro x q
  rw [bits_apply, bits_apply, hE, LinearEquiv.trans_apply, LinearEquiv.trans_apply,
    LinearEquiv.apply_symm_apply]

def addBit (i j : Fin k) : V k →ₗ[F] V k where
  toFun x t := if t = j then x t + x i else x t
  map_add' x y := by
    funext t
    simp only [Pi.add_apply]
    split
    · exact add_add_add_comm _ _ _ _
    · rfl
  map_smul' a x := by
    funext t
    simp only [Pi.smul_apply, RingHom.id_apply]
    split
    · exact (smul_add _ _ _).symm
    · rfl

def cnot (i j : Fin k) (h : i ≠ j) : G k :=
  LinearEquiv.ofInvolutive (addBit i j) (by
    intro x
    funext t
    by_cases ht : t = j <;> simp [addBit, ht, h, add_assoc, CharTwo.add_self_eq_zero])

theorem cnot_apply (i j : Fin k) (h : i ≠ j) (x : V k) (t : Fin k) :
    cnot i j h x t = if t = j then x t + x i else x t := rfl

/-- Every ordered control i, target j in the same coordinates, acting by pullback. -/
theorem cnot_action (i j : Fin k) (h : i ≠ j) :
    ∃ (σ : Equiv.Perm (Site k)) (ρ : Equiv.Perm (Row k)),
      (∀ r q, check (ρ r) (σ q) = check r q) ∧
      (∀ x q, (bits k x).val (σ q) =
        (bits k (fun t => if t = j then x t + x i else x t)).val q) ∧
      (∀ q, σ q ∈ marks k ↔ q ∈ marks k) :=
  all_actions (cnot i j h)


end FrameCode
