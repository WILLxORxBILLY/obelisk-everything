namespace Active
abbrev G := Fin 8
abbrev H := Fin 64
abbrev C := Fin 14
def mask (i : C) := core.getD i.val 0
def rep (i : C) : H := ⟨picks.getD i.val 0 % 64, Nat.mod_lt _ (by decide +kernel)⟩
def onRow (i : C) (j : H) := (mask i).testBit j.val
theorem atRep : ∀ i, onRow i (rep i) = true := by decide +kernel
theorem pairwise : ∀ i k : C, i ≠ k → mask i &&& mask k = 0 := by decide +kernel
theorem disjoint {i k : C} {j : H} (a : onRow i j) (b : onRow k j) : i = k := by
  by_contra h
  have e := congrArg (fun m : ℕ => m.testBit j.val) (pairwise i k h)
  unfold onRow at a b
  simp [Nat.testBit_and,a,b] at e
-- Each classified pair of support masks contains one of the 14 cores.
def screened (x y : H → ℤ) : Prop :=
  ∃ i, ∀ j, onRow i j → x j % 5 ≠ 0 ∧ y j % 5 ≠ 0
theorem shared (x y : H → ℤ) (h : screened x y) :
    ∃ i, x (rep i) ≠ 0 ∧ y (rep i) ≠ 0 := by
  obtain ⟨i,hi⟩ := h
  have r := hi _ (atRep i)
  exact ⟨i, by omega⟩
def click (x : H → ℤ) : Prop := ∃ j, x j ≠ 0
theorem barrier (x y : H → ℤ) (wide : Bool)
    (fold : wide = true → screened x y)
    (thin : wide = false → x = y) : click x ↔ click y := by
  cases wide
  · rw [thin rfl]
  · obtain ⟨i,a,b⟩ := shared x y (fold rfl)
    exact iff_of_true ⟨_,a⟩ ⟨_,b⟩
theorem minimum {J : Type} [Fintype J] (p : J → H)
    (covers : ∀ i, ∃ j, onRow i (p j)) : 14 ≤ Fintype.card J := by
  obtain ⟨s,hs⟩ := Classical.axiomOfChoice covers
  have inj : Function.Injective s := by
    intro a b e
    apply disjoint (hs a)
    rw [e]
    exact hs b
  simpa [C] using Fintype.card_le_of_injective s inj
theorem serialMinimum {J : Type} [Fintype J] {n : ℕ} (p : J → Fin n → H)
    (covers : ∀ s : Fin n → C, ∃ j, ∀ k, onRow (s k) (p j k)) :
    14^n ≤ Fintype.card J := by
  obtain ⟨f,hf⟩ := Classical.axiomOfChoice covers
  have inj : Function.Injective f := by
    intro a b e
    funext k
    apply disjoint (hf a k)
    rw [e]
    exact hf b k
  simpa [C] using Fintype.card_le_of_injective f inj

def raw (t : Bool) (j : H) := (if t then second else first).getD j.val 0
def yBit (j : H) := decide (j.val / 8 % 4 ≥ 2)
def xBit (j : H) := decide (j.val % 2 = 1)
def keep (j : H) := yBit j && xBit j
def noncomm (j : H) := decide (j.val / 8 % 4 ≠ 0 ∧ j.val % 4 ≠ 0 ∧ j.val / 8 % 4 ≠ j.val % 4)
theorem exclusiveRows : ∀ j : H, (if keep j then
    raw false j = 2048 ∧ raw true j = 0 else raw false j = raw true j) ∧
    (raw false j ≠ 0 → keep j = noncomm j) ∨
    (keep j = true ∧ raw false j = 0 ∧ raw true j = 0) := by decide +kernel
def tag (j : H) := decide (j.val / 8 % 4 ≥ 2 ∧ j.val % 4 = 1)
theorem exactRows : ∀ j : H, (if tag j then
    raw false j = 2048 ∧ raw true j = 0 else raw false j = raw true j) ∧
    (raw false j ≠ 0 → tag j = noncomm j ∧ tag j = keep j) := by decide +kernel
def mass (t : Bool) (gate : H → Bool) :=
  ((List.finRange 64).map (fun j => if gate j then (raw t j)^2 else 0)).sum
theorem rates : mass false keep = 2^25 ∧ mass true keep = 0 ∧
    mass false (fun _ => true) = 86733 * 2^14 ∧
    mass true (fun _ => true) = 84685 * 2^14 ∧
    mass false noncomm = 2^25 ∧ mass true noncomm = 0 := by decide +kernel
theorem exactRecovery : ∃ d : {y // ∃ t, mass t keep = y} → Bool,
    ∀ t, d ⟨mass t keep,t,rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres (fun t => mass t keep) id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; norm_num [rates.1,rates.2.1] at h
-- The three common positive corners and one exclusive corner rule out a
-- single XOR of arbitrary local functions even with arbitrary decoding.
theorem noXor (f g : G → Bool) (d : Bool → Bool)
    (h : ∀ j : H, raw false j ≠ 0 →
      d (xor (f ⟨j.val/8,by omega⟩) (g ⟨j.val%8,by omega⟩)) = tag j) : False := by
  have h1 : d (xor (f 0) (g 1)) = false := h 1 (by decide +kernel)
  have h2 : d (xor (f 2) (g 4)) = false := h 20 (by decide +kernel)
  have h3 : d (xor (f 2) (g 1)) = true := h 17 (by decide +kernel)
  have h4 : d (xor (f 0) (g 4)) = false := h 4 (by decide +kernel)
  have block : ∀ a b c e : Bool, d (xor a c) = false → d (xor b e) = false →
      d (xor b c) = true → d (xor a e) = false → False := by
    intro a b c e
    cases a <;> cases b <;> cases c <;> cases e <;> simp <;> grind
  exact block _ _ _ _ h1 h2 h3 h4
end Active
