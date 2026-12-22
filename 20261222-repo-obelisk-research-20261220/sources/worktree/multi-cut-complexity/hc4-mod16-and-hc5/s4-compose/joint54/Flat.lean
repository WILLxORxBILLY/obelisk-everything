import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags
namespace Flat54
open Obelisk
theorem flip {ι : Type} [Fintype ι] (v : ι → ℤ)
    (p : Equiv.Perm ι) (neg : ∀ i, v (p i) = -v i) : ∑ i, v i = 0 := by
  have h := Equiv.sum_comp p v
  simp only [neg, Finset.sum_neg_distrib] at h
  omega
#print axioms flip

theorem flat {ι : Type} [Fintype ι] (v : ι → ℤ)
    (mass : 32 ∣ (Fintype.card ι : ℤ))
    (char : (∃ a, ∀ i, v i = a) ∨ ∃ p : Equiv.Perm ι, ∀ i, v (p i) = -v i) :
    32 ∣ ∑ i, v i := by
  rcases char with ⟨a,h⟩|⟨p,h⟩
  · simp only [h, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    exact dvd_mul_of_dvd_left mass a
  · rw [flip v p h]
    exact dvd_zero _
#print axioms flat
theorem sample : ∃ v : Fin 32 → ℤ, (∃ a, ∀ i, v i = a) ∧ (∑ i, v i) = 32 :=
  ⟨fun _ => 1,⟨1,fun _ => rfl⟩,by simp⟩
#print axioms sample
theorem sampleNeg : ∃ v : Bool → ℤ, ∃ p : Equiv.Perm Bool, ∀ i, v (p i) = -v i := by
  refine ⟨fun i => if i then 1 else -1,⟨not,not,by decide,by decide⟩,?_⟩
  decide
#print axioms sampleNeg

abbrev K := ZMod 2
theorem lift {V : Type} [AddCommGroup V] [Module K V]
    (Y : Submodule K V) (m : V →ₗ[K] K) (kill : ∀ r ∈ Y, m r = 0)
    (q p : V) (diff : q - p ∈ Y) : m q = m p := by
  exact sub_eq_zero.mp ((map_sub m q p).symm.trans (kill _ diff))
#print axioms lift
theorem live : ∃ (Y : Submodule K K) (m : K →ₗ[K] K) (q p : K),
    (∀ r ∈ Y, m r = 0) ∧ q - p ∈ Y ∧ m q = 1 := by
  refine ⟨⊥,LinearMap.id,1,1,?_⟩
  simp
#print axioms live
theorem collision {X R : Type} (r : X → R) (readout : X → Bool)
    (x y : X) (h : r x = r y) (hx : readout x = true) (hy : readout y = false) :
    (¬ ∃ d : {z // ∃ a, r a = z} → Bool, ∀ a, d ⟨r a,a,rfl⟩ = readout a) ∧
    (∃ d : R × Bool → Bool, ∀ a, d (r a, readout a) = readout a) := by
  refine ⟨fun d => ?_,⟨Prod.snd,fun _ => rfl⟩⟩
  have e := (recovery_iff_constant_on_fibres r readout).mp d x y h
  rw [hx,hy] at e
  contradiction
#print axioms collision
theorem sampleRead : ∃ r : Bool → Unit, r true = r false ∧ (id true = true) ∧ (id false = false) :=
  ⟨fun _ => (), rfl,rfl,rfl⟩
#print axioms sampleRead
end Flat54
