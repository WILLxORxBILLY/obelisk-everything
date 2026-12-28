import Obelisk.Recovery
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases

/-!
# Cycle 8 Part I: Constructive Wiedemann Iterated Artin–Schreier Field Tower `WiedemannTower k`
# (`𝔽_{2^{2^k}}`) & Characteristic-2 Subspace Reciprocal Nonvanishing Theorem

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle8/`
Zero-search characteristic-2 finite field tower `WiedemannTower k` (`|WiedemannTower k| = 2^(2^k)`)
with sole global algebraic instance `wiedemannField (k : ℕ) : Field (WiedemannTower k)` (zero
`CommRing` instance diamonds on symbolic `k : ℕ`), coordinate `ZMod 2`-vector isomorphism
`wiedemannEquivVec`, exact cubing second-derivative law `Δ_W Δ_H (A^3) = H * W * (H + W)`, and
general characteristic-2 subspace reciprocal sum identity `∑_{w ∈ W} (z + w)⁻¹ = (ψ z)⁻¹ ≠ 0`.
-/

set_option autoImplicit false
set_option linter.style.haveILetI false

namespace ObeliskPvsNP.Cycle8

open Finset BigOperators

/-- Dedicated 2-component step carrier for `WiedemannTower (k + 1)` avoiding `Prod` instance diamonds. -/
@[ext]
structure WiedemannStep (R : Type) where
  lo : R
  hi : R
  deriving DecidableEq

/-- Explicit zero-search iterated Artin–Schreier characteristic-2 finite field tower
    `WiedemannTower k` of cardinality `2 ^ (2 ^ k)` (`k = 0 ⇒ 𝔽_2`, `k = 1 ⇒ 𝔽_4`,
    `k = 2 ⇒ 𝔽_{16}`, `k = 3 ⇒ 𝔽_{256}`, `k = 4 ⇒ 𝔽_{65536}`, ...). -/
def WiedemannTower : ℕ → Type
  | 0     => ZMod 2
  | k + 1 => WiedemannStep (WiedemannTower k)

/-- Typed pair constructor into `WiedemannTower (k + 1)` keeping the target type syntactic for typeclass search. -/
def wMk (k : ℕ) (lo hi : WiedemannTower k) : WiedemannTower (k + 1) := ⟨lo, hi⟩

def wZero : (k : ℕ) → WiedemannTower k
  | 0     => (0 : ZMod 2)
  | k + 1 => ⟨wZero k, wZero k⟩

/-- Artin–Schreier tower generator `π_k ∈ WiedemannTower k` defining `θ_k^2 + θ_k + π_k = 0`. -/
def wPi : (k : ℕ) → WiedemannTower k
  | 0     => (1 : ZMod 2)
  | k + 1 => ⟨wZero k, wPi k⟩

/-- Highest-coordinate tower trace `wTr k : WiedemannTower k → ZMod 2` separating `π_k` from `{x^2 + x}`. -/
def wTr : (k : ℕ) → WiedemannTower k → ZMod 2
  | 0     => fun x => x
  | k + 1 => fun x => wTr k x.hi

instance wiedemannDecidableEq : (k : ℕ) → DecidableEq (WiedemannTower k)
  | 0     => inferInstanceAs (DecidableEq (ZMod 2))
  | k + 1 =>
      letI : DecidableEq (WiedemannTower k) := wiedemannDecidableEq k
      inferInstanceAs (DecidableEq (WiedemannStep (WiedemannTower k)))

instance wiedemannFintype : (k : ℕ) → Fintype (WiedemannTower k)
  | 0     => inferInstanceAs (Fintype (ZMod 2))
  | k + 1 =>
      letI : Fintype (WiedemannTower k) := wiedemannFintype k
      Fintype.ofEquiv (WiedemannTower k × WiedemannTower k)
        { toFun := fun p => ⟨p.1, p.2⟩
          invFun := fun s => (s.lo, s.hi)
          left_inv := fun ⟨_, _⟩ => rfl
          right_inv := fun ⟨_, _⟩ => rfl }

/-- Step `CommRing` structure on `WiedemannStep R` for `R[θ] / (θ^2 + θ + pi)`. -/
@[instance_reducible]
private def stepCommRing {R : Type} [CommRing R] (pi : R) : CommRing (WiedemannStep R) where
  zero := ⟨0, 0⟩
  one  := ⟨1, 0⟩
  add  := fun x y => ⟨x.lo + y.lo, x.hi + y.hi⟩
  neg  := fun x => ⟨-x.lo, -x.hi⟩
  sub  := fun x y => ⟨x.lo - y.lo, x.hi - y.hi⟩
  mul  := fun x y =>
    ⟨x.lo * y.lo + x.hi * y.hi * pi,
     x.lo * y.hi + x.hi * y.lo + x.hi * y.hi⟩
  nsmul := fun n x => ⟨n • x.lo, n • x.hi⟩
  zsmul := fun n x => ⟨n • x.lo, n • x.hi⟩
  natCast := fun n => ⟨(n : R), 0⟩
  intCast := fun n => ⟨(n : R), 0⟩
  add_assoc := fun x y z => WiedemannStep.ext (add_assoc _ _ _) (add_assoc _ _ _)
  zero_add  := fun x => WiedemannStep.ext (zero_add _) (zero_add _)
  add_zero  := fun x => WiedemannStep.ext (add_zero _) (add_zero _)
  nsmul_zero := fun x => WiedemannStep.ext (zero_nsmul _) (zero_nsmul _)
  nsmul_succ := fun n x => WiedemannStep.ext (succ_nsmul _ _) (succ_nsmul _ _)
  add_comm  := fun x y => WiedemannStep.ext (add_comm _ _) (add_comm _ _)
  neg_add_cancel := fun x => WiedemannStep.ext (neg_add_cancel _) (neg_add_cancel _)
  sub_eq_add_neg := fun x y => WiedemannStep.ext (sub_eq_add_neg _ _) (sub_eq_add_neg _ _)
  zsmul_zero' := fun x => WiedemannStep.ext (SubNegMonoid.zsmul_zero' _) (SubNegMonoid.zsmul_zero' _)
  zsmul_succ' := fun n x => WiedemannStep.ext (SubNegMonoid.zsmul_succ' _ _) (SubNegMonoid.zsmul_succ' _ _)
  zsmul_neg'  := fun n x => WiedemannStep.ext (SubNegMonoid.zsmul_neg' _ _) (SubNegMonoid.zsmul_neg' _ _)
  natCast_zero := WiedemannStep.ext Nat.cast_zero rfl
  natCast_succ := fun n => WiedemannStep.ext (Nat.cast_succ n) (add_zero 0).symm
  intCast_ofNat := fun n => WiedemannStep.ext (Int.cast_natCast n) rfl
  intCast_negSucc := fun n => WiedemannStep.ext (Int.cast_negSucc n) neg_zero.symm
  left_distrib  := fun x y z => WiedemannStep.ext
    (by change x.lo * (y.lo + z.lo) + x.hi * (y.hi + z.hi) * pi =
          (x.lo * y.lo + x.hi * y.hi * pi) + (x.lo * z.lo + x.hi * z.hi * pi); ring)
    (by change x.lo * (y.hi + z.hi) + x.hi * (y.lo + z.lo) + x.hi * (y.hi + z.hi) =
          (x.lo * y.hi + x.hi * y.lo + x.hi * y.hi) + (x.lo * z.hi + x.hi * z.lo + x.hi * z.hi); ring)
  right_distrib := fun x y z => WiedemannStep.ext
    (by change (x.lo + y.lo) * z.lo + (x.hi + y.hi) * z.hi * pi =
          (x.lo * z.lo + x.hi * z.hi * pi) + (y.lo * z.lo + y.hi * z.hi * pi); ring)
    (by change (x.lo + y.lo) * z.hi + (x.hi + y.hi) * z.lo + (x.hi + y.hi) * z.hi =
          (x.lo * z.hi + x.hi * z.lo + x.hi * z.hi) + (y.lo * z.hi + y.hi * z.lo + y.hi * z.hi); ring)
  zero_mul := fun x => WiedemannStep.ext
    (by change 0 * x.lo + 0 * x.hi * pi = 0; ring)
    (by change 0 * x.hi + 0 * x.lo + 0 * x.hi = 0; ring)
  mul_zero := fun x => WiedemannStep.ext
    (by change x.lo * 0 + x.hi * 0 * pi = 0; ring)
    (by change x.lo * 0 + x.hi * 0 + x.hi * 0 = 0; ring)
  mul_assoc := fun x y z => WiedemannStep.ext
    (by change (x.lo * y.lo + x.hi * y.hi * pi) * z.lo +
          (x.lo * y.hi + x.hi * y.lo + x.hi * y.hi) * z.hi * pi =
          x.lo * (y.lo * z.lo + y.hi * z.hi * pi) +
          x.hi * (y.lo * z.hi + y.hi * z.lo + y.hi * z.hi) * pi; ring)
    (by change (x.lo * y.lo + x.hi * y.hi * pi) * z.hi +
          (x.lo * y.hi + x.hi * y.lo + x.hi * y.hi) * z.lo +
          (x.lo * y.hi + x.hi * y.lo + x.hi * y.hi) * z.hi =
          x.lo * (y.lo * z.hi + y.hi * z.lo + y.hi * z.hi) +
          x.hi * (y.lo * z.lo + y.hi * z.hi * pi) +
          x.hi * (y.lo * z.hi + y.hi * z.lo + y.hi * z.hi); ring)
  one_mul := fun x => WiedemannStep.ext
    (by change 1 * x.lo + 0 * x.hi * pi = x.lo; ring)
    (by change 1 * x.hi + 0 * x.lo + 0 * x.hi = x.hi; ring)
  mul_one := fun x => WiedemannStep.ext
    (by change x.lo * 1 + x.hi * 0 * pi = x.lo; ring)
    (by change x.lo * 0 + x.hi * 1 + x.hi * 0 = x.hi; ring)
  mul_comm := fun x y => WiedemannStep.ext
    (by change x.lo * y.lo + x.hi * y.hi * pi = y.lo * x.lo + y.hi * x.hi * pi; ring)
    (by change x.lo * y.hi + x.hi * y.lo + x.hi * y.hi = y.lo * x.hi + y.hi * x.lo + y.hi * x.hi; ring)

/-- Internal `CommRing` builder (deliberately a `private def`, not an `instance`, so `wiedemannField k`
    is the unique global algebraic instance on `WiedemannTower k` for symbolic `k : ℕ`). -/
@[instance_reducible]
private def mkWiedemannCommRing : (k : ℕ) → CommRing (WiedemannTower k)
  | 0     => inferInstanceAs (CommRing (ZMod 2))
  | k + 1 => @stepCommRing (WiedemannTower k) (mkWiedemannCommRing k) (wPi k)

private lemma mkWiedemann_char_two :
    ∀ (k : ℕ) (x : WiedemannTower k),
      @HAdd.hAdd _ _ _ (@instHAdd _ (mkWiedemannCommRing k).toAdd) x x =
        (mkWiedemannCommRing k).zero
  | 0,     (x : ZMod 2) => CharTwo.add_self_eq_zero x
  | k + 1, x => WiedemannStep.ext (mkWiedemann_char_two k x.lo) (mkWiedemann_char_two k x.hi)

private lemma wTr_zero_aux : ∀ k : ℕ, wTr k (mkWiedemannCommRing k).zero = 0
  | 0     => rfl
  | k + 1 => wTr_zero_aux k

private lemma wTr_add_aux :
    ∀ (k : ℕ) (x y : WiedemannTower k),
      wTr k (@HAdd.hAdd _ _ _ (@instHAdd _ (mkWiedemannCommRing k).toAdd) x y) =
        wTr k x + wTr k y
  | 0,     _, _ => rfl
  | k + 1, x, y => wTr_add_aux k x.hi y.hi

/-- Constructive recursive multiplicative inverse on `WiedemannTower k` (`0 ↦ 0`). -/
def wInv : (k : ℕ) → WiedemannTower k → WiedemannTower k
  | 0,     x => x
  | k + 1, x =>
      letI := wiedemannDecidableEq (k + 1)
      letI : CommRing (WiedemannTower k) := mkWiedemannCommRing k
      letI : CommRing (WiedemannTower (k + 1)) := mkWiedemannCommRing (k + 1)
      if x = 0 then 0
      else
        let nrm : WiedemannTower k := x.lo * (x.lo + x.hi) + x.hi * x.hi * wPi k
        ⟨(x.lo + x.hi) * wInv k nrm, x.hi * wInv k nrm⟩

private lemma wInv_zero : ∀ k : ℕ, wInv k (mkWiedemannCommRing k).zero = (mkWiedemannCommRing k).zero
  | 0     => rfl
  | k + 1 => by
      letI := wiedemannDecidableEq (k + 1)
      letI : CommRing (WiedemannTower k) := mkWiedemannCommRing k
      letI : CommRing (WiedemannTower (k + 1)) := mkWiedemannCommRing (k + 1)
      change (if (0 : WiedemannTower (k + 1)) = 0 then (0 : WiedemannTower (k + 1)) else _) = 0
      simp only [↓reduceIte]

private theorem wiedemann_tower_field_invariants :
    ∀ k : ℕ,
      letI : CommRing (WiedemannTower k) := mkWiedemannCommRing k
      (1 : WiedemannTower k) ≠ 0 ∧
      wTr k (wPi k) = 1 ∧
      (∀ x : WiedemannTower k, wTr k (x * x + x) = 0) ∧
      (∀ x : WiedemannTower k, x ≠ 0 → x * wInv k x = 1)
  | 0 => by
      letI : CommRing (WiedemannTower 0) := mkWiedemannCommRing 0
      refine ⟨by decide, rfl, ?_, ?_⟩
      · intro (x : ZMod 2); fin_cases x <;> rfl
      · intro (x : ZMod 2) hx; fin_cases x
        · exact False.elim (hx rfl)
        · rfl
  | k + 1 => by
      have ih := wiedemann_tower_field_invariants k
      letI : CommRing (WiedemannTower k) := mkWiedemannCommRing k
      letI : CommRing (WiedemannTower (k + 1)) := mkWiedemannCommRing (k + 1)
      obtain ⟨ih10, ihPi, ihAS, ihInv⟩ := ih
      have hCharK : ∀ u : WiedemannTower k, u + u = 0 := mkWiedemann_char_two k
      have h10 : (1 : WiedemannTower (k + 1)) ≠ 0 := fun h => ih10 (congrArg WiedemannStep.lo h)
      have hPi : wTr (k + 1) (wPi (k + 1)) = 1 := ihPi
      have hAS : ∀ x : WiedemannTower (k + 1), wTr (k + 1) (x * x + x) = 0 := by
        intro ⟨a, b⟩
        change wTr k ((a * b + b * a + b * b) + b) = 0
        have hMid : a * b + b * a = 0 := by
          rw [mul_comm b a]
          exact hCharK (a * b)
        rw [hMid, zero_add]
        exact ihAS b
      have hNoZeroDiv : ∀ u v : WiedemannTower k, u * v = 0 → u = 0 ∨ v = 0 := by
        intro u v huv
        by_cases hu : u = 0
        · exact Or.inl hu
        · refine Or.inr ?_
          have huInv := ihInv u hu
          calc v = 1 * v := (one_mul v).symm
            _ = (wInv k u * u) * v := by rw [mul_comm (wInv k u) u, huInv]
            _ = wInv k u * (u * v) := mul_assoc _ _ _
            _ = 0 := by rw [huv, mul_zero]
      refine ⟨h10, hPi, hAS, ?_⟩
      intro x hx
      dsimp only [wInv]
      simp only [hx, ↓reduceIte]
      rcases x with ⟨a, b⟩
      let nrm : WiedemannTower k := a * (a + b) + b * b * wPi k
      have hNrmNe : nrm ≠ 0 := by
        intro hN0
        by_cases hb : b = 0
        · subst hb
          dsimp [nrm] at hN0
          rw [add_zero, zero_mul, zero_mul, add_zero] at hN0
          rcases hNoZeroDiv a a hN0 with ha | ha <;> exact hx (WiedemannStep.ext ha rfl)
        · have hbInv : b * wInv k b = 1 := ihInv b hb
          let u : WiedemannTower k := a * wInv k b
          have hScaled : (u * u + u) + wPi k = 0 := by
            calc (u * u + u) + wPi k
                = nrm * (wInv k b * wInv k b) +
                    u * (1 - b * wInv k b) +
                    wPi k * (1 - (b * wInv k b) * (b * wInv k b)) := by
                      dsimp [u, nrm]; ring
              _ = 0 := by simp [hN0, hbInv]
          have hTr0 : wTr k ((u * u + u) + wPi k) = 0 := by
            rw [hScaled]
            exact wTr_zero_aux k
          rw [wTr_add_aux k (u * u + u) (wPi k), ihAS u, ihPi, zero_add] at hTr0
          exact one_ne_zero hTr0
      have hNrmInv : nrm * wInv k nrm = 1 := ihInv nrm hNrmNe
      apply WiedemannStep.ext
      · change a * ((a + b) * wInv k nrm) + b * (b * wInv k nrm) * wPi k = 1
        calc a * ((a + b) * wInv k nrm) + b * (b * wInv k nrm) * wPi k
            = nrm * wInv k nrm := by dsimp [nrm]; ring
          _ = 1 := hNrmInv
      · change a * (b * wInv k nrm) + b * ((a + b) * wInv k nrm) + b * (b * wInv k nrm) = 0
        calc a * (b * wInv k nrm) + b * ((a + b) * wInv k nrm) + b * (b * wInv k nrm)
            = ((a * b + a * b) + (b * b + b * b)) * wInv k nrm := by ring
          _ = 0 := by
              rw [hCharK (a * b), hCharK (b * b), add_zero, zero_mul]

/-- **Constructive `Field (WiedemannTower k)` Instance (Sole Algebraic Instance, Zero Search)**:
    Equips `WiedemannTower k` (`|WiedemannTower k| = 2 ^ (2 ^ k)`) with a verified `Field`
    structure for all `k : ℕ`. -/
instance wiedemannField (k : ℕ) : Field (WiedemannTower k) :=
  letI : CommRing (WiedemannTower k) := mkWiedemannCommRing k
  { mkWiedemannCommRing k with
    inv := wInv k
    exists_pair_ne := ⟨0, 1, Ne.symm (wiedemann_tower_field_invariants k).1⟩
    mul_inv_cancel := (wiedemann_tower_field_invariants k).2.2.2
    inv_zero := wInv_zero k
    nnqsmul := _
    qsmul := _ }

/-- Characteristic-2 identity `x + x = 0` on `WiedemannTower k` for all `k : ℕ`. -/
theorem wiedemann_char_two (k : ℕ) (x : WiedemannTower k) : x + x = 0 :=
  mkWiedemann_char_two k x

/-- Explicit `ZMod 2`-additive coordinate isomorphism `WiedemannTower k ≃+ (Fin (2 ^ k) → ZMod 2)`. -/
def wiedemannEquivVec : (k : ℕ) → WiedemannTower k ≃+ (Fin (2 ^ k) → ZMod 2)
  | 0 =>
      { toFun := fun x _ => x
        invFun := fun v => v ⟨0, by decide⟩
        left_inv := fun _ => rfl
        right_inv := fun v => funext fun i => by
          have hi : i = ⟨0, by decide⟩ := Fin.ext (by have := i.isLt; omega)
          rw [hi]
        map_add' := fun _ _ => rfl }
  | k + 1 =>
      let e := wiedemannEquivVec k
      { toFun := fun x i =>
          if h : i.val < 2 ^ k then e x.lo ⟨i.val, h⟩
          else e x.hi ⟨i.val - 2 ^ k, by
            have hi : i.val < 2 ^ (k + 1) := i.isLt
            have hp : 2 ^ (k + 1) = 2 ^ k * 2 := pow_succ 2 k
            omega⟩
        invFun := fun v =>
          ⟨e.symm (fun j => v ⟨j.val, by
             have hj : j.val < 2 ^ k := j.isLt
             have hp : 2 ^ (k + 1) = 2 ^ k * 2 := pow_succ 2 k
             omega⟩),
           e.symm (fun j => v ⟨2 ^ k + j.val, by
             have hj : j.val < 2 ^ k := j.isLt
             have hp : 2 ^ (k + 1) = 2 ^ k * 2 := pow_succ 2 k
             omega⟩)⟩
        left_inv := fun ⟨a, b⟩ => by
          apply WiedemannStep.ext
          · dsimp only
            have h1 : (fun j : Fin (2 ^ k) =>
                if h : j.val < 2 ^ k then e a ⟨j.val, h⟩
                else e b ⟨j.val - 2 ^ k, by have := j.isLt; omega⟩) = e a := by
              funext j; simp [j.isLt]
            rw [h1, AddEquiv.symm_apply_apply]
          · dsimp only
            have h2 : (fun j : Fin (2 ^ k) =>
                if h : 2 ^ k + j.val < 2 ^ k then e a ⟨2 ^ k + j.val, h⟩
                else e b ⟨(2 ^ k + j.val) - 2 ^ k, by omega⟩) = e b := by
              funext j
              have hNot : ¬ (2 ^ k + j.val < 2 ^ k) := by omega
              simp only [hNot, ↓reduceDIte]
              exact congrArg (e b) (Fin.ext (by dsimp; omega))
            rw [h2, AddEquiv.symm_apply_apply]
        right_inv := fun v => by
          funext i
          dsimp only
          by_cases hlt : i.val < 2 ^ k
          · simp only [hlt, ↓reduceDIte, AddEquiv.apply_symm_apply]
          · simp only [hlt, ↓reduceDIte, AddEquiv.apply_symm_apply]
            exact congrArg v (Fin.ext (by dsimp; omega))
        map_add' := fun x y => by
          funext i
          dsimp only [Pi.add_apply]
          have hLo : (x + y).lo = x.lo + y.lo := rfl
          have hHi : (x + y).hi = x.hi + y.hi := rfl
          by_cases hlt : i.val < 2 ^ k
          · simp only [hlt, ↓reduceDIte, hLo]
            exact congrFun (map_add e x.lo y.lo) ⟨i.val, hlt⟩
          · simp only [hlt, ↓reduceDIte, hHi]
            exact congrFun (map_add e x.hi y.hi) ⟨i.val - 2 ^ k, by
              have hi : i.val < 2 ^ (k + 1) := i.isLt
              have hp : 2 ^ (k + 1) = 2 ^ k * 2 := pow_succ 2 k
              omega⟩ }

/-- Explicit zero-search `2^k`-bit cubing map `x ↦ x^3` on `WiedemannTower k`. -/
def wiedemannCubeVec (k : ℕ) (z : Fin (2 ^ k) → ZMod 2) : Fin (2 ^ k) → ZMod 2 :=
  wiedemannEquivVec k (((wiedemannEquivVec k).symm z) ^ 3)

/-- Explicit zero-search `2^k`-bit field-inversion map `x ↦ x⁻¹` (`0 ↦ 0`) on `WiedemannTower k`. -/
def wiedemannInvVec (k : ℕ) (z : Fin (2 ^ k) → ZMod 2) : Fin (2 ^ k) → ZMod 2 :=
  wiedemannEquivVec k (((wiedemannEquivVec k).symm z)⁻¹)

/-- Exact characteristic-2 second directional derivative `Δ_W Δ_H (A^3) = H * W * (H + W)` on
    `WiedemannTower k`. -/
theorem wiedemann_cube_second_deriv (k : ℕ) (A H W : WiedemannTower k) :
    ((A + W + H) ^ 3 + (A + W) ^ 3) + ((A + H) ^ 3 + A ^ 3) = H * W * (H + W) := by
  have hOneOne : (1 : WiedemannTower k) + 1 = 0 := wiedemann_char_two k 1
  calc ((A + W + H) ^ 3 + (A + W) ^ 3) + ((A + H) ^ 3 + A ^ 3)
      = H * W * (H + W) +
          ((1 : WiedemannTower k) + 1) *
            (2 * A ^ 3 + 3 * A ^ 2 * H + 3 * A ^ 2 * W +
              3 * A * H ^ 2 + 3 * A * H * W + 3 * A * W ^ 2 +
              H ^ 3 + H ^ 2 * W + H * W ^ 2 + W ^ 3) := by ring
    _ = H * W * (H + W) := by rw [hOneOne, zero_mul, add_zero]

/-- Exact `k = 1` (`𝔽_4`) cubing formula `(wMk 0 a b)^3 = wMk 0 (a + b + a * b) 0`. -/
theorem wiedemann_cube_level_one (a b : ZMod 2) :
    (wMk 0 a b) ^ 3 = wMk 0 (a + b + a * b) 0 := by
  fin_cases a <;> fin_cases b <;> rfl

/-- **Characteristic-2 Subspace Reciprocal Sum Nonvanishing Theorem
    (`charTwo_subspace_inv_sum_ne_zero`)**:
    In **any** field `F` of characteristic `2` (`∀ x : F, x + x = 0`), for every finite `𝔽₂`-linear
    subspace `W : Finset F` (`0 ∈ W` and `∀ u ∈ W, ∀ v ∈ W, u + v ∈ W`), there exists an additive
    subspace polynomial `ψ : F → F` (`ψ 0 = 0`, `ψ (x + y) = ψ x + ψ y`, `ψ x = 0 ↔ x ∈ W`) such that
    for **every** outside point `z ∉ W`,
    **`(∑ w ∈ W, (z + w)⁻¹) = (ψ z)⁻¹ ≠ 0`**. -/
theorem charTwo_subspace_inv_sum_ne_zero {F : Type} [Field F] [DecidableEq F]
    (hChar2 : ∀ x : F, x + x = 0)
    (W : Finset F) (h0W : (0 : F) ∈ W) (hAddW : ∀ u ∈ W, ∀ v ∈ W, u + v ∈ W) :
    ∃ ψ : F → F,
      ψ 0 = 0 ∧
      (∀ x y : F, ψ (x + y) = ψ x + ψ y) ∧
      (∀ x : F, ψ x = 0 ↔ x ∈ W) ∧
      (∀ z : F, z ∉ W → (∑ w ∈ W, (z + w)⁻¹) = (ψ z)⁻¹ ∧ (∑ w ∈ W, (z + w)⁻¹) ≠ 0) := by
  have hSubSelf : ∀ a b : F, (a + b) + b = a := by
    intro a b
    calc (a + b) + b = a + (b + b) := by abel
      _ = a := by rw [hChar2 b, add_zero]
  have hGrow : ∀ (rem : ℕ) (S : Finset F),
      S ⊆ W → (0 : F) ∈ S → (∀ u ∈ S, ∀ v ∈ S, u + v ∈ S) → W.card - S.card ≤ rem →
      (∃ ψ : F → F,
        ψ 0 = 0 ∧
        (∀ x y : F, ψ (x + y) = ψ x + ψ y) ∧
        (∀ x : F, ψ x = 0 ↔ x ∈ S) ∧
        (∀ z : F, z ∉ S → (∑ w ∈ S, (z + w)⁻¹) = (ψ z)⁻¹)) →
      ∃ ψW : F → F,
        ψW 0 = 0 ∧
        (∀ x y : F, ψW (x + y) = ψW x + ψW y) ∧
        (∀ x : F, ψW x = 0 ↔ x ∈ W) ∧
        (∀ z : F, z ∉ W → (∑ w ∈ W, (z + w)⁻¹) = (ψW z)⁻¹) := by
    intro rem
    induction rem with
    | zero =>
        intro S hSW _ _ hRem0 hExS
        have hCardGe : W.card ≤ S.card := by omega
        have hEqSW : S = W := Finset.eq_of_subset_of_card_le hSW hCardGe
        rwa [← hEqSW]
    | succ rem ih =>
        intro S hSW h0S hAddS hRem hExS
        by_cases hWS : W ⊆ S
        · have hEqSW : S = W := Finset.Subset.antisymm hSW hWS
          rwa [← hEqSW]
        · obtain ⟨v, hvW, hvNotS⟩ := Finset.not_subset.mp hWS
          rcases hExS with ⟨ψ, hψ0, hψAdd, hψKer, hψSum⟩
          let vCos : Finset F := S.image (fun w => v + w)
          let S' : Finset F := S ∪ vCos
          have hDisj : Disjoint S vCos := by
            rw [Finset.disjoint_left]
            intro x hxS hxCos
            obtain ⟨w, hwS, rfl⟩ := Finset.mem_image.mp hxCos
            have hvInS : v ∈ S := by
              have h1 : (v + w) + w = v := hSubSelf v w
              rw [← h1]
              exact hAddS (v + w) hxS w hwS
            exact hvNotS hvInS
          have hS'SubW : S' ⊆ W := by
            intro x hx
            rcases Finset.mem_union.mp hx with hxS | hxCos
            · exact hSW hxS
            · obtain ⟨w, hwS, rfl⟩ := Finset.mem_image.mp hxCos
              exact hAddW v hvW w (hSW hwS)
          have h0S' : (0 : F) ∈ S' := Finset.mem_union_left _ h0S
          have hAddS' : ∀ x ∈ S', ∀ y ∈ S', x + y ∈ S' := by
            intro x hx y hy
            rcases Finset.mem_union.mp hx with hxS | hxCos <;>
              rcases Finset.mem_union.mp hy with hyS | hyCos
            · exact Finset.mem_union_left _ (hAddS x hxS y hyS)
            · obtain ⟨w, hwS, rfl⟩ := Finset.mem_image.mp hyCos
              refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨x + w, hAddS x hxS w hwS, ?_⟩)
              abel
            · obtain ⟨w, hwS, rfl⟩ := Finset.mem_image.mp hxCos
              refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨w + y, hAddS w hwS y hyS, ?_⟩)
              abel
            · obtain ⟨w₁, hw₁, rfl⟩ := Finset.mem_image.mp hxCos
              obtain ⟨w₂, hw₂, rfl⟩ := Finset.mem_image.mp hyCos
              have hvv : (v + w₁) + (v + w₂) = w₁ + w₂ := by
                calc (v + w₁) + (v + w₂) = (v + v) + (w₁ + w₂) := by abel
                  _ = w₁ + w₂ := by rw [hChar2 v, zero_add]
              rw [hvv]
              exact Finset.mem_union_left _ (hAddS w₁ hw₁ w₂ hw₂)
          have hvInS' : v ∈ S' :=
            Finset.mem_union_right _ (Finset.mem_image.mpr ⟨0, h0S, add_zero v⟩)
          have hCardLt : S.card < S'.card :=
            Finset.card_lt_card ⟨Finset.subset_union_left, fun hSub => hvNotS (hSub hvInS')⟩
          have hCardLeW : S'.card ≤ W.card := Finset.card_le_card hS'SubW
          have hRem' : W.card - S'.card ≤ rem := by omega
          have hψvNe : ψ v ≠ 0 := fun h0 => hvNotS ((hψKer v).mp h0)
          let ψ' (x : F) : F := (ψ v)⁻¹ * (ψ x) ^ 2 + ψ x
          have hψ'Fact : ∀ x : F, ψ' x = (ψ v)⁻¹ * ψ x * (ψ x + ψ v) := by
            intro x
            dsimp only [ψ']
            calc (ψ v)⁻¹ * (ψ x) ^ 2 + ψ x
                = (ψ v)⁻¹ * (ψ x) ^ 2 + ((ψ v)⁻¹ * ψ v) * ψ x := by
                    rw [inv_mul_cancel₀ hψvNe, one_mul]
              _ = (ψ v)⁻¹ * ψ x * (ψ x + ψ v) := by ring
          have hψ'0 : ψ' 0 = 0 := by simp [ψ', hψ0]
          have hψ'Add : ∀ x y : F, ψ' (x + y) = ψ' x + ψ' y := by
            intro x y
            dsimp only [ψ']
            rw [hψAdd x y]
            have hSqAdd : (ψ x + ψ y) ^ 2 = (ψ x) ^ 2 + (ψ y) ^ 2 := by
              calc (ψ x + ψ y) ^ 2 = (ψ x) ^ 2 + (ψ y) ^ 2 + (ψ x * ψ y + ψ x * ψ y) := by ring
                _ = (ψ x) ^ 2 + (ψ y) ^ 2 := by rw [hChar2 (ψ x * ψ y), add_zero]
            rw [hSqAdd]
            ring
          have hψ'Ker : ∀ x : F, ψ' x = 0 ↔ x ∈ S' := by
            intro x
            rw [hψ'Fact x, mul_eq_zero, mul_eq_zero]
            have hInvNe : (ψ v)⁻¹ ≠ 0 := inv_ne_zero hψvNe
            simp only [hInvNe, false_or, ← hψAdd x v, hψKer, S', vCos, Finset.mem_union,
              Finset.mem_image]
            refine or_congr Iff.rfl ?_
            constructor
            · intro hxvS
              refine ⟨x + v, hxvS, ?_⟩
              calc v + (x + v) = (v + v) + x := by abel
                _ = x := by rw [hChar2 v, zero_add]
            · rintro ⟨w, hwS, rfl⟩
              have hvw : (v + w) + v = w := by
                calc (v + w) + v = (v + v) + w := by abel
                  _ = w := by rw [hChar2 v, zero_add]
              rwa [hvw]
          have hψ'Sum : ∀ z : F, z ∉ S' → (∑ w ∈ S', (z + w)⁻¹) = (ψ' z)⁻¹ := by
            intro z hzNotS'
            have hzNotS : z ∉ S := fun hzS => hzNotS' (Finset.mem_union_left _ hzS)
            have hzvNotS : z + v ∉ S := by
              intro hzvS
              apply hzNotS'
              refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨z + v, hzvS, ?_⟩)
              calc v + (z + v) = (v + v) + z := by abel
                _ = z := by rw [hChar2 v, zero_add]
            rw [Finset.sum_union hDisj,
              Finset.sum_image (fun w₁ _ w₂ _ hEq => add_left_cancel hEq)]
            have hShiftCos : (∑ w ∈ S, (z + (v + w))⁻¹) = ∑ w ∈ S, ((z + v) + w)⁻¹ :=
              Finset.sum_congr rfl fun w _ => by rw [add_assoc]
            rw [hShiftCos, hψSum z hzNotS, hψSum (z + v) hzvNotS, hψAdd z v]
            let a := ψ z
            let b := ψ v
            have haNe : a ≠ 0 := fun h0 => hzNotS ((hψKer z).mp h0)
            have hcNe : a + b ≠ 0 := fun h0 => hzvNotS ((hψKer (z + v)).mp (by rwa [hψAdd]))
            have hψ'zEq : ψ' z = b⁻¹ * a * (a + b) := hψ'Fact z
            have hψ'zNe : ψ' z ≠ 0 := fun h0 => hzNotS' ((hψ'Ker z).mp h0)
            have hMulOne : (a⁻¹ + (a + b)⁻¹) * ψ' z = 1 := by
              rw [hψ'zEq]
              calc (a⁻¹ + (a + b)⁻¹) * (b⁻¹ * a * (a + b))
                  = (a⁻¹ * a) * (a + b) * b⁻¹ + ((a + b)⁻¹ * (a + b)) * a * b⁻¹ := by ring
                _ = 1 * (a + b) * b⁻¹ + 1 * a * b⁻¹ := by
                    rw [inv_mul_cancel₀ haNe, inv_mul_cancel₀ hcNe]
                _ = ((a + a) + b) * b⁻¹ := by ring
                _ = b * b⁻¹ := by rw [hChar2 a, zero_add]
                _ = 1 := mul_inv_cancel₀ hψvNe
            exact mul_right_cancel₀ hψ'zNe (hMulOne.trans (inv_mul_cancel₀ hψ'zNe).symm)
          exact ih S' hS'SubW h0S' hAddS' hRem' ⟨ψ', hψ'0, hψ'Add, hψ'Ker, hψ'Sum⟩
  have hBase0 : ∃ ψ₀ : F → F,
      ψ₀ 0 = 0 ∧
      (∀ x y : F, ψ₀ (x + y) = ψ₀ x + ψ₀ y) ∧
      (∀ x : F, ψ₀ x = 0 ↔ x ∈ ({0} : Finset F)) ∧
      (∀ z : F, z ∉ ({0} : Finset F) → (∑ w ∈ ({0} : Finset F), (z + w)⁻¹) = (ψ₀ z)⁻¹) := by
    refine ⟨id, rfl, fun _ _ => rfl, fun x => by simp, fun z hz => ?_⟩
    simp
  obtain ⟨ψW, h0, hAdd, hKer, hSum⟩ := hGrow W.card {0}
    (Finset.singleton_subset_iff.mpr h0W)
    (Finset.mem_singleton_self 0)
    (fun u hu v hv => by
      rw [Finset.mem_singleton.mp hu, Finset.mem_singleton.mp hv, add_zero]
      exact Finset.mem_singleton_self 0)
    (Nat.sub_le _ _) hBase0
  refine ⟨ψW, h0, hAdd, hKer, fun z hzNotW => ?_⟩
  have hEq := hSum z hzNotW
  have hψzNe : ψW z ≠ 0 := fun h0 => hzNotW ((hKer z).mp h0)
  exact ⟨hEq, by rw [hEq]; exact inv_ne_zero hψzNe⟩

end ObeliskPvsNP.Cycle8

#print axioms ObeliskPvsNP.Cycle8.wiedemann_char_two
#print axioms ObeliskPvsNP.Cycle8.wiedemann_cube_second_deriv
#print axioms ObeliskPvsNP.Cycle8.wiedemann_cube_level_one
#print axioms ObeliskPvsNP.Cycle8.charTwo_subspace_inv_sum_ne_zero
