namespace Panel
def two (g h : G) : ℤ :=
  16 * (if axis g && axis h then 16 else 0)
  - 4 * (if axis h then 64 else 0)
  - 4 * (if axis g && center h then 64 else 0)
  + (if center h then 256 else 0)
theorem productLaw : ∀ g h, two g h = if !axis g && tip h then -256 else 0 := by decide +kernel
theorem minimumEscape : (∀ g h, pair g h → two g h = 0) ∧ two 2 1 = -256 ∧
    (two 2 1 : ZMod 5) = 4 ∧ (two 2 1 : ZMod 3) = 2 := by decide +kernel
def pairs (f : G → G → Bool) :=
  ((List.finRange 8).map fun g => ((List.finRange 8).filter (f g)).length).sum
theorem counts : pairs pair = 40 ∧ pairs (fun g h => !axis g && tip h) = 8 := by decide +kernel
def success : ℚ := (8 : ℚ) * (-256 / (8192*16*4))^2
theorem joint : success = 1/2^19 ∧ success * BareContinuation.click false = 49521/2^48 ∧
    success * BareContinuation.click true = 49265/2^48 ∧
    success * (BareContinuation.click false - BareContinuation.click true) = 1/2^40 := by
  obtain ⟨a,b,_⟩ := BareContinuation.normalizedRates
  norm_num [success,a,b]
variable {T F : Type} [Field F]
def gate (u : T → F) (g h : G) (t : T) : F := (two g h : F) * u t
theorem reduce (u : T → F) (unit : (-256 : F) ≠ 0) :
    (∀ g h t, pair g h → gate u g h t = 0) ∧
    ((∀ g h t, gate u g h t = 0) ↔ (∀ t, u t = 0)) := by
  refine ⟨fun g h t p => by simp [gate,minimumEscape.1 g h p],?_,?_⟩
  · intro h t
    have e : (-256 : F) * u t = 0 := by
      simpa only [gate,minimumEscape.2.1,Int.cast_neg,Int.cast_ofNat] using h 2 1 t
    exact (mul_eq_zero.mp e).resolve_left unit
  · intro h g i t
    simp [gate,h]

-- Three single-return preparations at the very same cut (0,4,2).
abbrev Tri := Fin 3
def mark (g : G) : Tri := if center g then 0 else if tip g then 1 else 2
def brick (s : Tri) (g : G) : ℤ :=
  if s = 0 then (if center g then 64 else 0)
  else if s = 1 then 4*(if axis g then 16 else 0) - (if center g then 64 else 0)
  else 4*(if axis g then 1024 else 0) - 4096
theorem disjoint : ∀ s g, ((brick s g : ZMod 5) ≠ 0 ↔ mark g = s) ∧
    (brick s g ≠ 0 ↔ mark g = s) := by decide +kernel
local instance : Fact (Nat.Prime 5) := ⟨by decide +kernel⟩
def readout {n : ℕ} (s : Fin n → Tri) (g : Fin n → G) : ZMod 5 :=
  ∏ i, (brick (s i) (g i) : ZMod 5)
theorem cylinder {n : ℕ} (s : Fin n → Tri) (g : Fin n → G) :
    readout s g ≠ 0 ↔ (fun i => mark (g i)) = s := by
  rw [readout,Finset.prod_ne_zero_iff,funext_iff]
  simp only [Finset.mem_univ,true_implies,(disjoint _ _).1]
theorem exponential {n : ℕ} {J : Type} [Fintype J] (p : J → Fin n → G)
    (hits : ∀ s, ∃ j, readout s (p j) ≠ 0) : 3^n ≤ Fintype.card J := by
  have h : Function.Surjective (fun j i => mark (p j i)) := by
    intro s
    obtain ⟨j,hj⟩ := hits s
    exact ⟨j,(cylinder _ _).mp hj⟩
  simpa [Tri] using Fintype.card_le_of_surjective _ h
def rep (s : Tri) : G := ⟨s.val,by omega⟩
theorem optimal {n : ℕ} (s : Fin n → Tri) :
    readout s (fun i => rep (s i)) ≠ 0 := by
  rw [cylinder]
  exact funext (fun i => (show ∀ j, mark (rep j) = j by decide +kernel) (s i))
-- Mask convention: the least significant bit is +1.
def atlas : List Nat := [1,17,34,50,51,204,238,254,255]
theorem transversal : ∀ m ∈ atlas, ∃ j : Tri, m.testBit (rep j).val = true := by
  simp only [atlas,List.forall_mem_cons,List.not_mem_nil,IsEmpty.forall_iff,forall_const,and_true]
  decide +kernel
theorem upper {n : ℕ} (row : Fin n → G → ZMod 5)
    (ok : ∀ i, ∃ m ∈ atlas, ∀ g, (row i g ≠ 0 ↔ m.testBit g.val = true)) :
    ∃ s : Fin n → Tri, (∏ i, row i (rep (s i))) ≠ 0 := by
  have f (i : Fin n) : ∃ j, row i (rep j) ≠ 0 := by
    obtain ⟨m,hm,e⟩ := ok i
    obtain ⟨j,hj⟩ := transversal _ hm
    exact ⟨j,(e _).mpr hj⟩
  obtain ⟨s,hs⟩ := Classical.axiomOfChoice f
  exact ⟨s,Finset.prod_ne_zero_iff.mpr fun i _ => hs i⟩
end Panel
namespace Panel
theorem twoRepair : ∀ g h, (!axis g && tip h) = (!pair g h && tip h) := by decide +kernel
theorem sharpRecovery : ∃ decode : {y // ∃ t, success * BareContinuation.click t = y} → Bool,
    ∀ t, decode ⟨success * BareContinuation.click t, t, rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres (fun t => success * BareContinuation.click t) id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; norm_num [joint.2.1,joint.2.2.1] at h
end Panel
