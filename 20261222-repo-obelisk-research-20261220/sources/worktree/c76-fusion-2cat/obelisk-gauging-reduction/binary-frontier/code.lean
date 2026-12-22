namespace ExactCode
def decode : Array ℕ := #[0, 9, 10, 0, 12, 0, 0, 0, 0, 9, 10, 3, 12, 0, 6, 15, 0, 9, 10, 0, 12, 5, 6, 31, 0, 9, 10, 3, 12, 5, 0, 47]
def sub : Array ℕ := #[0, 130, 136, 10, 160, 34, 40, 170, 204, 78, 68, 198, 108, 238, 228, 102, 240, 114, 120, 250, 80, 210, 216, 90, 60, 190, 180, 54, 156, 30, 20, 150]
def base : Array ℕ := #[0, 3, 9, 3, 33, 3, 9, 15, 90, 0, 6, 0, 0, 3, 0, 0, 102, 0, 0, 3, 18, 0, 0, 0, 90, 3, 0, 0, 0, 0, 6, 0]
def exampleOf : Array ℕ := #[0, 6, 18, 24, 66, 72, 96, 102, 90, 105]
def b (x i : ℕ) := (x.testBit i).toNat
def valid (x : ℕ) : Prop :=
  x < 256 ∧ b x 0+b x 2+b x 4+b x 6 = b x 1+b x 3+b x 5+b x 7
instance (x : ℕ) : Decidable (valid x) := by unfold valid; infer_instance
def diff (x j k : ℕ) := (x.testBit j ^^ x.testBit k).toNat
def parity (x : ℕ) := diff x 0 1 + 2*diff x 2 3 + 4*diff x 4 5
def five (x : ℕ) := parity x + 8*diff x 0 2 + 16*diff x 0 4
def response (x : ℕ) := parity x + 8*diff x 6 7 +
   (if x = 90 ∨ x = 165 then 16 else 0) + (if x = 105 ∨ x = 150 then 32 else 0)
theorem table : ∀ x : Fin 256, valid x → five x < 32 ∧ decode[five x]! = response x := by
  decide +kernel
abbrev Word8 := {x : ℕ // valid x}
theorem recover :
    ∃ d : {r // ∃ x : Word8, five x = r} → ℕ, ∀ x : Word8, d ⟨five x,x,rfl⟩ = response x := by
  refine ⟨fun k => decode[k.val]!, fun x => ?_⟩
  exact (table ⟨x,x.property.1⟩ x.property).2

theorem table10 : ∀ i j : Fin 10, valid exampleOf[i.val]! ∧
    (response exampleOf[i.val]! = response exampleOf[j.val]! → i = j) := by decide +kernel
theorem collisions : ∀ k : Fin 32, k.val ≠ 0 →
    let a := base[k.val]!
    let z := a ^^^ sub[k.val]!
    valid a ∧ valid z ∧ response a ≠ response z := by decide +kernel
theorem linearset : ∀ i j : Fin 32, i ≠ j →
    let k := i.val ^^^ j.val
    k < 32 ∧ k ≠ 0 ∧ sub[i.val]! ^^^ sub[j.val]! = sub[k]! := by decide +kernel

def distinguishes {C : Type} (r : ℕ → C) : Prop :=
  ∀ x y, valid x → valid y → r x = r y → response x = response y
theorem unrestricted {C : Type} [Fintype C] (r : ℕ → C) (h : distinguishes r) :
    10 ≤ Fintype.card C := by
  have inj : Function.Injective (fun i : Fin 10 => r exampleOf[i.val]!) := by
    intro i j eq
    exact (table10 i j).2 (h _ _ (table10 i j).1 (table10 j i).1 eq)
  simpa using Fintype.card_le_of_injective _ inj

theorem exponential {C : Type} [Fintype C] (r : ℕ → C) (h : distinguishes r)
    (lin : ∀ x y z, r x = r y → r z = r (z ^^^ (x ^^^ y))) :
    2^5 ≤ Fintype.card C := by
  have inj : Function.Injective (fun i : Fin 32 => r sub[i.val]!) := by
    intro i j eq
    by_contra ne
    obtain ⟨lt,nz,he⟩ := linearset i j ne
    obtain ⟨ha,hz,hd⟩ := collisions ⟨_,lt⟩ nz
    apply hd
    apply h _ _ ha hz
    change r base[i.val ^^^ j.val]! = r (base[i.val ^^^ j.val]! ^^^ sub[i.val ^^^ j.val]!)
    rw [←he]
    exact lin _ _ _ eq
  simpa using Fintype.card_le_of_injective _ inj

theorem xor_rule {k : ℕ} (r : ℕ → Fin k → Bool)
    (lin : ∀ a b j, r (a ^^^ b) j = (r a j ^^ r b j)) (h : distinguishes r) : 5 ≤ k := by
  have n := exponential r h (by
    intro a b z he
    funext j
    rw [lin,lin,he]
    simp)
  rw [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at n
  exact (Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)).mp n

open CriticalCover
-- Saturation on all required differences follows from the shared Obelisk lemma.
theorem alphabet {W : Type} [Fintype W] {U : (W → Bool) → Prop}
    (cl : Closed U) (lo : Lower U (Fintype.card (Fin 5)))
    {m : Fin 5 → W → Bool} (hm : Valid U m) (hc : Covers m) :
    (reports m).card + 1 = 32 := by
  simpa using CriticalCover.exact_minimum cl lo hm hc
end ExactCode
