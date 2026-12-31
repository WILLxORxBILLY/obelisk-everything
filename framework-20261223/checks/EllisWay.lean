import Mathlib
/-! # How does a new place go in where there are three directions? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Way
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- x turned by y (F18) -/
def turn (y x : V) : V := x + B x y • y
theorem two (z : V) : z + z = 0 := by rw [← two_smul (ZMod 2) z, show (2 : ZMod 2) = 0 by decide, zero_smul]
theorem bit : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
/-! ## One alone -/
/-- **1. One alone tears the ring.** Let s be next to c, and let r be next to both c and s. Then c turned by s is silent to r. -/
theorem ring_lost (c r s : V) (cs : B c s = 1) (cr : B c r = 1) (sr : B s r = 1) : B (turn B s c) r = 0 := by
  unfold turn; rw [cs, one_smul, map_add, LinearMap.add_apply, cr, sr]; decide
/-- **2. One alone has no way in,** if only near things take part. L is what can be made of the near places and the spare item s, and s is the only one in L that all far places are silent to. Choose new places p' i for the near places p i, with all reads at far places kept. Let the link of b and c be changed, and those of b and c with a third place r not. Then no new place s' of L is next to r. -/
theorem one_alone {ι : Type*} (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (p p' : ι → V) (s s' : V) (L : Submodule (ZMod 2) V) (far : Set V)
    (only : ∀ v ∈ L, (∀ f ∈ far, B v f = 0) → v = 0 ∨ v = s) (near : ∀ i, p' i - p i ∈ L) (keep : ∀ i, ∀ f ∈ far, B (p' i) f = B (p i) f)
    (hs' : s' ∈ L) (sf : ∀ f ∈ far, B s' f = 0) (b c r : ι) (bc : B (p' b) (p' c) = B (p b) (p c) + 1)
    (br : B (p' b) (p' r) = B (p b) (p r)) (cr : B (p' c) (p' r) = B (p c) (p r)) : B (p' r) s' = 0 := by
  have form : ∀ i, ∃ e : ZMod 2, p' i = p i + e • s := by
    intro i; rcases only _ (near i) (fun f hf => by rw [map_sub, LinearMap.sub_apply, keep i f hf, sub_self]) with h | h
    · exact ⟨0, by rw [zero_smul, add_zero]; exact sub_eq_zero.1 h⟩
    · exact ⟨1, by rw [one_smul, ← h]; abel⟩
  obtain ⟨eb, hb⟩ := form b; obtain ⟨ec, hc⟩ := form c; obtain ⟨er, hr⟩ := form r
  have key : B (p r) s = 0 := by
    rw [hb, hc] at bc; rw [hb, hr] at br; rw [hc, hr] at cr
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, alt, mul_zero, add_zero, sym s] at bc br cr
    generalize B (p b) (p c) = u at *; generalize B (p b) (p r) = v at *; generalize B (p c) (p r) = w at *
    generalize B (p b) s = nb at *; generalize B (p c) s = nc at *; generalize B (p r) s = nr at *
    clear hb hc hr form; revert u v w nb nc nr eb ec er; decide
  rcases only s' hs' sf with h | h
  · rw [h, map_zero]
  · rw [h, hr, map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, alt, smul_zero, add_zero, key]
/-! ## A linked pair -/
/-- **3. What sees both or none of a linked pair sees no change.** Let y be what the pair x, z makes. Whoever reads x and z alike reads c turned by y as it read c. -/
theorem no_change (c x z v : V) (xz : B x z = 1) (alike : B v x = B v z) : B v (turn B (turn B z x) c) = B v c := by
  unfold turn; rw [xz, one_smul]; simp only [map_add, map_smul, smul_eq_mul, alike]
  have : ∀ a k m : ZMod 2, a + k * (m + m) = a := by decide
  exact this _ _ _
/-- **4. A linked pair goes in by two acts,** whatever the ring is. Let b and c be linked. Let z be next to b, c and x, and x silent to b and c. Turn x by z, and c by that. Then the link b - c is gone, and there is the row b - z - x - c'. (By 3 the ring, that is next to both x and z, and all far places, that are silent to both, read c' as they read c.) -/
theorem pair_goes_in (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (b c x z : V) (bc : B b c = 1) (xz : B x z = 1) (bz : B b z = 1) (cz : B c z = 1) (bx : B b x = 0) (cx : B c x = 0) :
    let c' := turn B (turn B z x) c
    B b c' = 0 ∧ B x c' = 1 ∧ B z c' = 0 ∧ c = c' + x + z := by
  have h : turn B (turn B z x) c = c + (x + z) := by unfold turn; rw [xz, one_smul, map_add, cx, cz, zero_add, one_smul]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [h, map_add, map_add, bc, bx, bz]; decide
  · rw [h, map_add, map_add, sym x c, cx, alt, xz]; decide
  · rw [h, map_add, map_add, sym z c, cz, sym z x, xz, alt]; decide
  · rw [h]; have := two x; have := two z
    calc c = c + (x + x) + (z + z) := by rw [two, two, add_zero, add_zero]
      _ = c + (x + z) + x + z := by abel
/-! ## Old places are regions of new ones -/
/-- **5. Regions of a finer net read like places.** Let each new place i belong to one old place g i, and let the old place a be the sum of its new ones. Then two old places are next to each other just when an odd number of links goes from the one region to the other. -/
theorem regions {ι κ : Type*} [Fintype ι] [DecidableEq κ] (p : ι → V) (g : ι → κ) (next : ι → ι → Prop) [DecidableRel next] (table : ∀ i j, B (p i) (p j) = if next i j then 1 else 0) (a b : κ) :
    B (∑ i ∈ Finset.univ.filter (g · = a), p i) (∑ j ∈ Finset.univ.filter (g · = b), p j) =
      (((Finset.univ.filter (g · = a) ×ˢ Finset.univ.filter (g · = b)).filter fun ij => next ij.1 ij.2).card : ZMod 2) := by
  rw [Finset.card_filter]; push_cast; rw [Finset.sum_product]; simp only [map_sum, LinearMap.sum_apply, table]
  first | rfl | exact Finset.sum_comm
/-! ## Many together
The plain net of cubes cut into cells: u and v are next to each other when all steps from u to v are 0 or 1 (not all 0), or all 0 or -1. Let each old place be a block of new places, m along an axis. Then the links from block to block are counted axis by axis, and the count is the product. -/
/-- **6. Along an axis on which the two blocks stand side by side** (same stretch of m): the steps 0 and 1 have an odd number of ways, 2 m - 1. -/
theorem axis_same (n : ℕ) : ∑ u ∈ Finset.range (n + 1), ∑ v ∈ Finset.range (n + 1), (if v = u ∨ v = u + 1 then 1 else 0 : ℕ) = 2 * n + 1 := by
  have h : ∀ u ∈ Finset.range (n + 1), ∑ v ∈ Finset.range (n + 1), (if v = u ∨ v = u + 1 then 1 else 0 : ℕ) = 1 + if u < n then 1 else 0 := by
    intro u hu; have hu := Finset.mem_range.1 hu
    have e : ∀ v, (if v = u ∨ v = u + 1 then 1 else 0 : ℕ) = (if v = u then 1 else 0) + (if v = u + 1 then 1 else 0) := by intro v; split_ifs <;> omega
    simp only [e, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_range]; split_ifs <;> omega
  rw [Finset.sum_congr rfl h, Finset.sum_add_distrib, Finset.sum_range_succ (fun u => if u < n then 1 else 0)]
  rw [Finset.sum_congr rfl (fun u hu => if_pos (Finset.mem_range.1 hu))]; simp; omega
/-- **7. Along an axis on which the one block follows the other,** one step reaches over: just one way, from the last to the first. -/
theorem axis_next (n k : ℕ) : ∑ u ∈ Finset.range (n + 1), ∑ v ∈ Finset.range (k + 1), (if v + (n + 1) = u + 1 then 1 else 0 : ℕ) = 1 := by
  rw [Finset.sum_eq_single n]
  · rw [Finset.sum_eq_single 0] <;> simp
  · intro u hu hne; have := Finset.mem_range.1 hu; exact Finset.sum_eq_zero fun v _ => if_neg (by omega)
  · intro h; exact absurd (Finset.mem_range.2 (Nat.lt_succ_self n)) h
/-- **8. So the count from block to block is odd,** for blocks of any size, and also if the size is not the same everywhere along an axis. (a, b, c = the ways along the three axes.) -/
theorem blocks_odd (a b c : ℕ) (ha : a = 1 ∨ ∃ n, a = 2 * n + 1) (hb : b = 1 ∨ ∃ n, b = 2 * n + 1) (hc : c = 1 ∨ ∃ n, c = 2 * n + 1) : (a * b * c) % 2 = 1 := by
  have f : ∀ x, (x = 1 ∨ ∃ n, x = 2 * n + 1) → x % 2 = 1 := by rintro x (h | ⟨n, h⟩) <;> omega
  simp [Nat.mul_mod, f a ha, f b hb, f c hc]
end Way
#print axioms Way.ring_lost
#print axioms Way.one_alone
#print axioms Way.no_change
#print axioms Way.pair_goes_in
#print axioms Way.regions
#print axioms Way.axis_same
#print axioms Way.axis_next
#print axioms Way.blocks_odd
