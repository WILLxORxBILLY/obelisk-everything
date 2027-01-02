import Mathlib
/-! # One time for all. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 99.
A time is a sure corner w (run 98): a made thing, of square -1, silent to the ways x, y, z that are still open beside it. X: a mixture of these ways, X X = -r, r = x² + y² + z². B u v = 1: other, 0: silent. q: the charge; what is made is odd. -/
open Finset
set_option linter.unusedSectionVars false
namespace Shared
section numbers
variable {R : Type*} [Ring R] [Algebra ℝ R]
/-- **1. What two times would need.** Two made things that are other to each other (they change places with a minus), both silent to the open ways. Then both stand against space: -(t₁² + t₂² - r). So two times need two sure things that are other to each other. -/
theorem two_times_need (w₁ w₂ X : R) (r t₁ t₂ : ℝ) (h₁ : w₁ * w₁ = -1) (h₂ : w₂ * w₂ = -1) (o : w₂ * w₁ = -(w₁ * w₂)) (c₁ : X * w₁ = w₁ * X) (c₂ : X * w₂ = w₂ * X) (x : X * X = (-r) • (1 : R)) : (t₁ • w₁ + t₂ • w₂ + X) * (t₁ • w₁ + t₂ • w₂ - X) = (-(t₁ ^ 2 + t₂ ^ 2 - r)) • (1 : R) := by
  simp only [add_mul, mul_sub, mul_add, smul_mul_assoc, mul_smul_comm, h₁, h₂, o, c₁, c₂, x]; module
/-- **2. Two sure times are one.** w₁ and w₂ are sure together, so silent, so they change places freely. Then w₁ w₂ squares to 1, and being sure it has an answer on what the reader has before it, P: ε = 1 or ε = -1. Then w₂ does on P just what ε w₁ does. And of the two times only t₁ + ε t₂ counts: -((t₁ + ε t₂)² - r). -/
theorem two_are_one (w₁ w₂ X P : R) (r t₁ t₂ ε : ℝ) (h₁ : w₁ * w₁ = -1) (h₂ : w₂ * w₂ = -1) (s : w₂ * w₁ = w₁ * w₂) (c₁ : X * w₁ = w₁ * X) (c₂ : X * w₂ = w₂ * X) (x : X * X = (-r) • (1 : R)) (e : ε * ε = 1) (sure : w₁ * w₂ * P = (-ε) • P) : w₂ * P = ε • (w₁ * P) ∧ (t₁ • w₁ + t₂ • w₂ + X) * (t₁ • w₁ + t₂ • w₂ - X) * P = (-((t₁ + ε * t₂) ^ 2 - r)) • P := by
  constructor
  · have k : w₁ * (w₁ * w₂ * P) = -(w₂ * P) := by rw [← mul_assoc, ← mul_assoc, h₁]; noncomm_ring
    rw [sure, mul_smul_comm, neg_smul, neg_inj] at k; exact k.symm
  · have k : (t₁ • w₁ + t₂ • w₂ + X) * (t₁ • w₁ + t₂ • w₂ - X) = (r - t₁ ^ 2 - t₂ ^ 2) • (1 : R) + (2 * t₁ * t₂) • (w₁ * w₂) := by
      simp only [add_mul, mul_sub, mul_add, smul_mul_assoc, mul_smul_comm, h₁, h₂, s, c₁, c₂, x]; module
    rw [k, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, sure, smul_smul, ← add_smul]
    congr 1; linear_combination (t₂ ^ 2) * e
/-- **3. So with any number.** If each sure corner does on P what ± w₀ does, all their times add up to one. -/
theorem any_number_is_one {ι : Type*} [Fintype ι] (w : ι → R) (w₀ P : R) (ε t : ι → ℝ) (h : ∀ k, w k * P = ε k • (w₀ * P)) : (∑ k, t k • w k) * P = (∑ k, t k * ε k) • (w₀ * P) := by
  rw [sum_mul, sum_smul]; exact sum_congr rfl fun k _ => by rw [smul_mul_assoc, h, smul_smul]
end numbers
section register
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2)
/-- **4. One reader, one time.** S: all that a reader is sure of. Two sure corners are silent to each other, and together they are even and sure: they are in step. And no two sure things are other, so the reader never has what two times need. -/
theorem one_reader (pol : ∀ u v, q (u + v) = q u + q v + B u v) (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (w₁ w₂ : V) (s₁ : w₁ ∈ S) (s₂ : w₂ ∈ S) (o₁ : q w₁ = 1) (o₂ : q w₂ = 1) : B w₁ w₂ = 0 ∧ w₁ + w₂ ∈ S ∧ q (w₁ + w₂) = 0 :=
  ⟨iso _ s₁ _ s₂, S.add_mem s₁ s₂, by rw [pol, o₁, o₂, iso _ s₁ _ s₂, add_zero]; rfl⟩
/-- **5. Two readers can share a time just when what they keep is silent to each other.** To share: that both can be sure together. -/
theorem share_iff (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (J₁ J₂ : V) : (∃ S : Submodule (ZMod 2) V, (∀ u ∈ S, ∀ v ∈ S, B u v = 0) ∧ J₁ ∈ S ∧ J₂ ∈ S) ↔ B J₁ J₂ = 0 := by
  constructor
  · rintro ⟨S, iso, a, b⟩; exact iso _ a _ b
  · intro h
    refine ⟨Submodule.span (ZMod 2) {J₁, J₂}, fun u hu v hv => ?_, Submodule.subset_span (by simp), Submodule.subset_span (by simp)⟩
    obtain ⟨a, b, rfl⟩ := Submodule.mem_span_pair.1 hu
    obtain ⟨c, d, rfl⟩ := Submodule.mem_span_pair.1 hv
    simp [self, h, sym J₂ J₁]
/-- **6. One fact, and all who miss at least one copy of it have one time.** a i: the copies of a fact, made things, silent to each other. S: what is sure for the world: that all copies agree. c is other to each copy and holds them together (run 94). R x: all that reader x can ask. Each reader misses a copy, a (k x): they ask nothing that is other to it. Then that copy is an i for them, odd and silent to all they ask, and c is out of their reach. And the i's of any two readers are silent to each other, together even, and sure for the world: in step. -/
theorem all_who_miss_one (pol : ∀ u v, q (u + v) = q u + q v + B u v) {ι ρ : Type*} (a : ι → V) (c : V) (S : Submodule (ZMod 2) V) (odd : ∀ i, q (a i) = 1) (sil : ∀ i j, B (a i) (a j) = 0) (agree : ∀ i j, a i + a j ∈ S) (o : ∀ i, B c (a i) = 1) (R : ρ → Set V) (k : ρ → ι) (miss : ∀ x, ∀ v ∈ R x, B v (a (k x)) = 0) : (∀ x, q (a (k x)) = 1 ∧ (∀ v ∈ R x, B v (a (k x)) = 0) ∧ c ∉ R x) ∧ ∀ x y, B (a (k x)) (a (k y)) = 0 ∧ q (a (k x) + a (k y)) = 0 ∧ a (k x) + a (k y) ∈ S :=
  ⟨fun x => ⟨odd _, miss x, fun h => by have := miss x c h; rw [o] at this; exact one_ne_zero this⟩, fun x y => ⟨sil _ _, by rw [pol, odd, odd, sil, add_zero]; rfl, agree _ _⟩⟩
/-- **7. Who stands outside.** One who is sure of c can be sure of no copy, and shares a time with nobody who keeps one. -/
theorem who_stands_outside {ι : Type*} (a : ι → V) (c : V) (o : ∀ i, B c (a i) = 1) (i : ι) : ¬ ∃ S : Submodule (ZMod 2) V, (∀ u ∈ S, ∀ v ∈ S, B u v = 0) ∧ c ∈ S ∧ a i ∈ S := by
  rintro ⟨S, iso, hc, ha⟩; have := iso _ hc _ ha; rw [o] at this; exact one_ne_zero this
/-- **8. Who has read an answer.** h is the thing of one cell, and its answer is read, so h is sure. y is another way of this cell, other to h. z is a way of another cell, silent to h. Then neither y nor y + z is sure, now or by more that becomes sure beside h. So this reader can not know how y stands to z. -/
theorem ways_stay_apart (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (h y z : V) (hs : h ∈ S) (o : B h y = 1) (far : B h z = 0) : y ∉ S ∧ y + z ∉ S := by
  refine ⟨fun k => ?_, fun k => ?_⟩
  · have := iso _ hs _ k; rw [o] at this; exact one_ne_zero this
  · have := iso _ hs _ k; rw [map_add, o, far, add_zero] at this; exact one_ne_zero this
/-- **9. Who has read none can know how they stand.** x, y are two ways of one cell, other to each other, and x', y' two ways of another. The cells are silent to each other. Then x + x' and y + y' are silent to each other, and so is the third pair, (x + y) + (x' + y'). So all three relations can be sure together, while each of the ways is open: x + x' is silent to x, but y + y' is other to it. -/
theorem ways_can_be_joined (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (x y x' y' : V) (o : B x y = 1) (o' : B x' y' = 1) (f₂ : B x y' = 0) (f₃ : B y x' = 0) : B (x + x') (y + y') = 0 ∧ B (x + x') (x + y + (x' + y')) = 0 ∧ B (y + y') (x + y + (x' + y')) = 0 ∧ B (y + y') x = 1 ∧ B (x + x') y = 1 := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  have a : B (x + x') (y + y') = 0 := by simp only [map_add, LinearMap.add_apply, o, o', f₂, sym x' y, f₃]; decide
  have b : B (x + x') (x + x') = 0 := self _
  have c : B (y + y') (y + y') = 0 := self _
  have e : x + y + (x' + y') = (x + x') + (y + y') := by abel
  refine ⟨a, by rw [e, map_add, a, b, add_zero], by rw [e, map_add, c, sym, a, add_zero], ?_, ?_⟩
  · rw [map_add, LinearMap.add_apply, sym y x, o, sym y' x, f₂, add_zero]
  · rw [map_add, LinearMap.add_apply, o, sym x' y, f₃, add_zero]
/-- what an act of u does to x -/
def act (u x : V) : V := x + B u x • u
/-- **10. Two acts make the thing and its record change places.** h: the thing, r: its record, both made and silent to each other. v: any made thing that is other to both (an open way across). Then h + r + v is made as well. Let v act, and then h + r + v. The thing is where its record was, and the record where the thing was. And whatever is silent to v and to h + r stays as it is: the kept thing, "they agree", and all the rest of the world. In any world. (Asked by the Lincoln session.) -/
theorem change_places (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (pol : ∀ x y, q (x + y) = q x + q y + B x y) (h r v : V) (qh : q h = 1) (qr : q r = 1) (qv : q v = 1) (hr : B h r = 0) (vh : B v h = 1) (vr : B v r = 1) : q (h + r + v) = 1 ∧ act B (h + r + v) (act B v h) = r ∧ act B (h + r + v) (act B v r) = h ∧ ∀ x, B v x = 0 → B (h + r) x = 0 → act B (h + r + v) (act B v x) = x := by
  have tw : ∀ x : V, x + x = 0 := fun x => by
    have k : (2 : ZMod 2) • x = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
    rwa [two_smul] at k
  have hv : B h v = 1 := by rw [sym]; exact vh
  have rv : B r v = 1 := by rw [sym]; exact vr
  have rh : B r h = 0 := by rw [sym]; exact hr
  refine ⟨?_, ?_, ?_, fun x a b => ?_⟩
  · rw [pol, pol, qh, qr, qv, hr, map_add, LinearMap.add_apply, hv, rv]; decide
  · have e : B (h + r + v) (h + v) = 1 := by simp only [map_add, LinearMap.add_apply, self, hv, rv, rh, vh]; decide
    rw [act, act, vh, one_smul, e, one_smul, show h + v + (h + r + v) = (h + h) + (v + v) + r by abel, tw, tw, zero_add, zero_add]
  · have e : B (h + r + v) (r + v) = 1 := by simp only [map_add, LinearMap.add_apply, self, hv, rv, hr, vr]; decide
    rw [act, act, vr, one_smul, e, one_smul, show r + v + (h + r + v) = (r + r) + (v + v) + h by abel, tw, tw, zero_add, zero_add]
  · rw [act, act, a, zero_smul, add_zero, map_add, LinearMap.add_apply, b, a, add_zero, zero_smul, add_zero]
end register
end Shared
#print axioms Shared.two_times_need
#print axioms Shared.two_are_one
#print axioms Shared.any_number_is_one
#print axioms Shared.one_reader
#print axioms Shared.share_iff
#print axioms Shared.all_who_miss_one
#print axioms Shared.who_stands_outside
#print axioms Shared.ways_stay_apart
#print axioms Shared.ways_can_be_joined
#print axioms Shared.change_places
