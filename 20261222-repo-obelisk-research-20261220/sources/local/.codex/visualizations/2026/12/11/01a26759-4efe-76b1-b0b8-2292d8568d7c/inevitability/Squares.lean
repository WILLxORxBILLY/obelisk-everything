import Finite

/-!
# Independent generator squares in the same finite permutation group

The extra switch at position i changes the square of the ith move and leaves
every comparison between different moves unchanged. The construction works
for every n, hence also for n ≥ 4. It uses the same State, Moves and flip as
the finite separation proof.
-/
namespace ChargeWords
open Otherness

variable {n : ℕ}

/-- Lower bits always toggle. The own bit toggles exactly when the
corresponding square is prescribed to equal the charge. -/
def mask (s : Fin n → Bool) (i j : Fin n) : Bool :=
  if j = i then s i else decide (j < i)

def twist (s : Fin n → Bool) (i : Fin n) (x : State n) : State n :=
  (fun j => x.1 j ^^ mask s i j, x.2 ^^ x.1 i)

def untwist (s : Fin n → Bool) (i : Fin n) (x : State n) : State n :=
  (fun j => x.1 j ^^ mask s i j, x.2 ^^ (x.1 i ^^ s i))

def signedGenerator (s : Fin n → Bool) (i : Fin n) : Moves n where
  toFun := twist s i
  invFun := untwist s i
  left_inv := by
    intro x
    simp [untwist, twist, mask]
  right_inv := by
    intro x
    simp [untwist, twist, mask]

theorem prescribedSquare (s : Fin n → Bool) (i : Fin n) :
    signedGenerator s i * signedGenerator s i = if s i then flip n else 1 := by
  apply Equiv.Perm.ext
  intro x
  change twist s i (twist s i x) = (if s i then flip n else 1) x
  cases e : s i
  · simp [twist, mask, e]
  · change twist s i (twist s i x) = (x.1, !x.2)
    simp [twist, mask, e]

theorem unchangedExchange (s : Fin n → Bool) : Law (signedGenerator s) (flip n) := by
  constructor
  · intro i
    apply Equiv.Perm.ext
    intro x
    change twist s i (x.1, !x.2) = ((twist s i x).1, !(twist s i x).2)
    simp [twist]
  · intro i j ne
    apply Equiv.Perm.ext
    intro x
    change twist s i (twist s j x) = ((twist s j (twist s i x)).1, !(twist s j (twist s i x)).2)
    apply Prod.ext
    · funext k
      change ((x.1 k ^^ mask s j k) ^^ mask s i k) =
        ((x.1 k ^^ mask s i k) ^^ mask s j k)
      rw [Bool.xor_assoc, Bool.xor_assoc, Bool.xor_comm (mask s j k)]
    · change ((x.2 ^^ x.1 j) ^^ (x.1 i ^^ mask s j i)) =
        !((x.2 ^^ x.1 i) ^^ (x.1 j ^^ mask s i j))
      have t : mask s i j = !(mask s j i) := by
        by_cases ij : i < j
        · have h : ¬ j < i := by omega
          simp [mask, ne, Ne.symm ne, ij, h]
        · have h : j < i := by omega
          simp [mask, ne, Ne.symm ne, ij, h]
      rw [t]
      generalize x.2 = a
      generalize x.1 i = b
      generalize x.1 j = c
      generalize mask s j i = d
      cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem independentSquares (s : Fin n → Bool) :
    Finite (Moves n) ∧ flip n ≠ 1 ∧
      ∃ g : Fin n → Moves n, Function.Injective g ∧ Law g (flip n) ∧
        ∀ i, g i * g i = if s i then flip n else 1 := by
  refine ⟨inferInstance, visible n, signedGenerator s, ?_, unchangedExchange s, prescribedSquare s⟩
  intro i j he
  by_contra ne
  have w := (unchangedExchange s).exchange ne
  rw [he] at w
  exact visible n (mul_right_cancel (w.symm.trans (one_mul _).symm))

theorem oppositeSquares (n : ℕ) :
    Finite (Moves n) ∧ flip n ≠ 1 ∧
      ∃ f g : Fin n → Moves n, Function.Injective f ∧ Function.Injective g ∧
        Law f (flip n) ∧ Law g (flip n) ∧
        (∀ i, f i * f i = 1) ∧ (∀ i, g i * g i = flip n) := by
  obtain ⟨fin,vis,f,fi,fl,fs⟩ := independentSquares (fun _ : Fin n => false)
  obtain ⟨_,_,g,gi,gl,gs⟩ := independentSquares (fun _ : Fin n => true)
  exact ⟨fin,vis,f,g,fi,gi,fl,gl,fs,gs⟩

#print axioms independentSquares
#print axioms oppositeSquares
end ChargeWords
