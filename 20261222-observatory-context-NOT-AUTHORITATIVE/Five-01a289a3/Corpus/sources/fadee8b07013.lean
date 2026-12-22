import Sixteen
import Linear
import Mathlib.Tactic.IntervalCases

noncomputable section
set_option autoImplicit false
namespace Otherness.Turns
open Function Finset Module Otherness.Invariant

variable {V : Type} [AddCommGroup V] [Module F V] [Fintype V] [DecidableEq V]
  (T : Module.End F V) (h : Irred T) (inj : Injective T)
include h

omit [DecidableEq V] [Fintype V] in
theorem common {x : V} (hx : x ≠ 0) (y : V) :
    IsPeriodicPt T (minimalPeriod T x) y := by
  let p := minimalPeriod T x
  let W := LinearMap.ker (T^p - 1 : Module.End F V)
  have iffW (z : V) : z ∈ W ↔ T^[p] z = z := by
    simp [W,pow_apply_eq_iterate,sub_eq_zero]
  have cl (z : V) (hz : z ∈ W) : T z ∈ W := by
    rw [iffW,← iterate_succ_apply,iterate_succ_apply',(iffW z).mp hz]
  have top : W = ⊤ := by
    by_contra ne
    exact hx ((Submodule.eq_bot_iff W).mp (h W ne cl) x
      ((iffW x).mpr (isPeriodicPt_minimalPeriod T x)))
  exact (iffW y).mp (by rw [top]; trivial)

omit [DecidableEq V] [Fintype V] in
theorem equalPeriod {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) :
    minimalPeriod T x = minimalPeriod T y := by
  apply Nat.dvd_antisymm
  · exact (common T h hy x).minimalPeriod_dvd
  · exact (common T h hx y).minimalPeriod_dvd

include inj
theorem divides {x : V} (hx : x ≠ 0) : minimalPeriod T x ∣ Fintype.card V - 1 := by
  have peel (s : Finset V) (nz : ∀ y ∈ s, y ≠ 0) (cl : ∀ y ∈ s, T y ∈ s) :
      minimalPeriod T x ∣ s.card := by
    induction s using Finset.strongInductionOn with
    | _ s ih =>
      rcases eq_empty_or_nonempty s with e|⟨y,hy⟩
      · simp [e]
      have sub : orb T y ⊆ s := by
        intro z hz
        obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
        clear hz hi
        induction i with
        | zero => exact hy
        | succ i hi => rw [iterate_succ_apply']; exact cl _ hi
      have inv := invariant inj (orb T y) (by
        intro z hz
        obtain ⟨i,_,rfl⟩ := mem_image.mp hz
        rw [← iterate_succ_apply' T i y]; exact member inj _ _)
      have a := ih _ (sdiff_ssubset sub ⟨y,member inj y 0⟩)
        (fun _ hz => nz _ (sdiff_subset hz)) (fun z hz =>
          mem_sdiff.mpr ⟨cl z (mem_sdiff.mp hz).1, mt (inv z).mp (mem_sdiff.mp hz).2⟩)
      rw [← card_sdiff_add_card_eq_card sub]
      exact dvd_add a (by rw [orbSize,equalPeriod T h hx (nz y hy)])
  have b := peel (univ.erase 0) (fun _ hy => (mem_erase.mp hy).1)
    (fun y hy => mem_erase.mpr ⟨fun e => (mem_erase.mp hy).1 (inj (e.trans (map_zero T).symm)),mem_univ _⟩)
  rwa [card_erase_of_mem (mem_univ _),card_univ] at b

variable [FiniteDimensional F V]
omit [DecidableEq V] in
theorem periodBound {x : V} (hx : x ≠ 0) :
    Fintype.card V ≤ 2 ^ minimalPeriod T x := by
  obtain ⟨f,nf,_⟩ := (⊥ : Submodule F V).exists_le_ker_of_lt_top (by
    apply lt_of_le_of_ne bot_le
    intro eq
    exact hx (show x ∈ (⊥ : Submodule F V) by rw [eq]; trivial))
  let p := minimalPeriod T x
  let code := fun z : V => fun i : Fin p => f (T^[i.val] z)
  have ci : Injective code := by
    intro a b e
    apply (fibres _ _).mp ((dynamic T).mp h f nf) a b
    funext i
    have read (z : V) : f ((T^i.val) z) =
        code z ⟨i.val % p, Nat.mod_lt _ (minimalPeriod_pos_of_mem_periodicPts (inj.mem_periodicPts x))⟩ := by
      unfold code
      rw [pow_apply_eq_iterate]
      by_cases hz : z = 0
      · subst z
        rw [show T^[i.val] 0 = 0 from IsFixedPt.iterate (map_zero T) _,
            show T^[i.val%p] 0 = 0 from IsFixedPt.iterate (map_zero T) _]
      change f (T^[i.val] z) = f (T^[i.val % minimalPeriod T x] z)
      rw [equalPeriod T h hx hz,iterate_mod_minimalPeriod_eq]
    unfold samples
    rw [read,read,e]
  have c := Fintype.card_le_of_injective code ci
  rwa [Fintype.card_fun,Fintype.card_fin,show Fintype.card F = 2 from ZMod.card 2] at c

theorem five {Y : Type} [AddCommGroup Y] (N : Fintype.card V = 16)
    (B : V → V → Y)
    (l : ∀ x y z, B (x+y) z = B x z + B y z)
    (r : ∀ x y z, B x (y+z) = B x y + B x z)
    (sep : ∀ x y, (∀ z, B x z = B y z) → x = y)
    (keep : ∀ x y, B (T x) (T y) = B x y)
    {x : V} (hx : x ≠ 0) : minimalPeriod T x = 5 := by
  have a := periodBound T h inj hx
  have d := divides T h inj hx
  rw [N] at a d
  have lim : ∀ n : ℕ, n ∣ 15 → 16 ≤ 2^n → n = 5 ∨ n = 15 := by
    intro n nd
    have u := Nat.le_of_dvd (by decide : 0 < 15) nd
    interval_cases n <;> revert nd <;> decide
  rcases lim _ d a with eq|eq
  · exact eq
  have vis : Visible 8 T := (classification N (by decide)).mpr
    ⟨inj,0,map_zero T,fun y hy => (equalPeriod T h hy hx).trans eq⟩
  have smallN := fourOnly N (by decide) vis ZModModule.add_self B l r sep keep
  omega
end Otherness.Turns

namespace Otherness.Turns
open Function Finset Module Otherness.Invariant
variable {V : Type} [AddCommGroup V] [Module F V] [Fintype V] [DecidableEq V]
  [FiniteDimensional F V] (T : Module.End F V) (h : Irred T)
include h

omit h [DecidableEq V] [Fintype V] [FiniteDimensional F V] in
theorem preservedInjection {Y : Type} (B : V → V → Y)
    (sep : ∀ x y, (∀ z, B x z = B y z) → x = y)
    (keep : ∀ x y, B (T x) (T y) = B x y) : Injective T := by
  intro x y e
  apply sep
  intro z
  rw [← keep,← keep y,e]

theorem three (inj : Injective T) (N : Fintype.card V = 4) : Visible 2 T := by
  apply (classification N (by decide)).mpr
  refine ⟨inj,0,map_zero T,?_⟩
  intro x hx
  have a := periodBound T h inj hx
  have d := divides T h inj hx
  rw [N] at a d
  have lim : ∀ n : ℕ, n ∣ 3 → 4 ≤ 2^n → n = 3 := by
    intro n nd
    have u := Nat.le_of_dvd (by decide : 0 < 3) nd
    interval_cases n <;> revert nd <;> decide
  exact lim _ d a

theorem fifthLaw {Y : Type} [AddCommGroup Y] (N : Fintype.card V = 16)
    (B : V → V → Y)
    (l : ∀ x y z, B (x+y) z = B x z + B y z)
    (r : ∀ x y z, B x (y+z) = B x y + B x z)
    (sep : ∀ x y, (∀ z, B x z = B y z) → x = y)
    (keep : ∀ x y, B (T x) (T y) = B x y)
    (x : V) : T^[4] x = x + T x + T^[2] x + T^[3] x := by
  have inj := preservedInjection T B sep keep
  have p := fun (y : V) (hy : y ≠ 0) => five T h inj N B l r sep keep hy
  have e : T^[5] x = x := by
    by_cases hx : x = 0
    · subst x; exact IsFixedPt.iterate (map_zero T) _
    rw [← p x hx]
    exact isPeriodicPt_minimalPeriod T x
  let u := x + T x + T^[2] x + T^[3] x
  have fix : T (u + T^[4] x) = u + T^[4] x := by
    change T (x + T x + T (T x) + T (T (T x)) + T (T (T (T x)))) =
      x + T x + T (T x) + T (T (T x)) + T (T (T (T x)))
    simp only [map_add]
    change _ + T^[5] x = _
    rw [e]
    abel
  have zero : u + T^[4] x = 0 := by
    by_contra ne
    have bound := p _ ne
    have shorter := IsPeriodicPt.minimalPeriod_le (by decide : 0 < 1)
      (show IsPeriodicPt T 1 (u + T^[4] x) from fix)
    omega
  exact add_left_cancel (zero.trans (ZModModule.add_self u).symm)
end Otherness.Turns
