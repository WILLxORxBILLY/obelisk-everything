namespace OneBit
open RationalPorts Obelisk.One Capacity
noncomputable section

def left (i : ℕ) : Edge Pt := ⟨none,some (2*i),by simp⟩
def right (j : ℕ) : Edge Pt := ⟨some (-1),some (4*j+1),by
  intro e;have l := Option.some.inj e
  have g : (0:ℚ) ≤ j := by exact_mod_cast Nat.zero_le j
  linarith⟩
theorem allowed (i j : ℕ) : apart (left i) (right j) := by
  simp [apart,ends,left,right]
  have g : (0:ℚ) ≤ i := by exact_mod_cast Nat.zero_le i
  constructor
  · linarith
  · intro e
    have v : 4*j+1=2*i := by exact_mod_cast e
    omega
def query (i j : ℕ) := input (allowed i j)
theorem identifies (i j : ℕ) : bit op (query i j) ↔ i=j := by
  change s op none (some (2*i)) (some (-1)) = some (4*(j:ℚ)+1) ↔ i=j
  rw [affine,Option.some.injEq]
  constructor
  · intro k
    have e : (i:ℚ)=j := by linarith
    exact_mod_cast e
  · rintro rfl;ring
def read {I Y Z : Type} (r : I → Y) (s : I → Z) (x : I × I) := (r x.1,s x.2)
def target {I : Type} (f : I → ℕ) (x : I × I) := bit op (query (f x.1) (f x.2))
theorem price {I Y Z : Type} {f : I → ℕ} (j : Function.Injective f)
    (r : I → Y) (s : I → Z) :
    Return.solve (read r s) (target f) ↔ Function.Injective r ∧ Function.Injective s := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro v
    constructor
    · intro a b e
      have t : bit op (query (f a) (f b)) = bit op (query (f b) (f b)) := v (a,b) (b,b) (Prod.ext e rfl)
      exact j ((identifies _ _).mp (Eq.mp t.symm ((identifies _ _).mpr rfl)))
    · intro a b e
      have t : bit op (query (f a) (f b)) = bit op (query (f a) (f a)) := v (a,b) (a,a) (Prod.ext rfl e.symm)
      exact j ((identifies _ _).mp (Eq.mp t.symm ((identifies _ _).mpr rfl)))
  · rintro ⟨a,b⟩ x y e
    exact congrArg _ (Prod.ext (a (Prod.mk.inj e).1) (b (Prod.mk.inj e).2))
theorem minimum {n : ℕ} {Y Z : Type} [Fintype Y] [Fintype Z] (r : Fin n → Y) (t : Fin n → Z)
    (h : Return.solve (read r t) (target Fin.val)) : n ≤ Fintype.card Y ∧ n ≤ Fintype.card Z := by
  obtain ⟨u,v⟩ := (price Fin.val_injective r t).mp h
  simpa using And.intro (Fintype.card_le_of_injective r u) (Fintype.card_le_of_injective t v)
theorem attained (n : ℕ) :
    Return.solve (read (id : Fin n → Fin n) id) (target Fin.val) :=
  (price Fin.val_injective _ _).mpr ⟨Function.injective_id,Function.injective_id⟩
end
end OneBit
