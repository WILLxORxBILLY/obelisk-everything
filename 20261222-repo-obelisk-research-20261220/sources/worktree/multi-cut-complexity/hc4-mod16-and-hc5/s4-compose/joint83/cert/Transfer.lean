import Obelisk
open Obelisk
namespace Joint83Transfer
#print axioms Obelisk.recovery_iff_constant_on_fibres
set_option maxHeartbeats 5000000

-- For an entry of the cell moments the coefficient of a raw monomial indexed
-- by J at cell x is one exactly when x is a subset of J.
def cells (u : Nat → Bool) (x : Nat) : Bool :=
  ((List.range 16).map fun j => (x &&& j == x) && u j).foldl Bool.xor false

theorem tail (u : Nat → Bool)
    (low : ∀ i, i < 15 → i ≠ 7 → i ≠ 11 → i ≠ 13 → i ≠ 14 → u i = false)
    (x : Nat) (hx : x < 16) :
    cells u x = ((((((x &&& 7 == x) && u 7) ^^ ((x &&& 11 == x) && u 11))
        ^^ ((x &&& 13 == x) && u 13)) ^^ ((x &&& 14 == x) && u 14)) ^^ u 15) := by
  have ht : (x &&& 15 == x) = true := by
    have h : ∀ j : Fin 16, (j.val &&& 15 == j.val) = true := by decide
    exact h ⟨x,hx⟩
  have e : List.range 16 = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15] := by decide
  simp [cells,e,ht,low 0 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 1 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 2 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 3 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 4 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 5 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 6 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 8 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 9 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 10 (by decide) (by decide) (by decide) (by decide) (by decide),
    low 12 (by decide) (by decide) (by decide) (by decide) (by decide)]
#print axioms tail

theorem firstShift (u : Nat → Bool) (low : ∀ i, i < 15 → u i = false)
    (x : Nat) (hx : x < 16) : cells u x = u 15 := by
  rw [tail u (fun i h _ _ _ _ => low i h) x hx]
  simp [low 7 (by decide),low 11 (by decide),low 13 (by decide),low 14 (by decide)]
#print axioms firstShift

theorem literals : ∀ x : Fin 16,
    (x.val &&& 7 == x.val) = (!x.val.testBit 3) ∧
    (x.val &&& 11 == x.val) = (!x.val.testBit 2) ∧
    (x.val &&& 13 == x.val) = (!x.val.testBit 1) ∧
    (x.val &&& 14 == x.val) = (!x.val.testBit 0) := by decide
#print axioms literals

def first (p l m : Bool) := BinarySign.crossing p l ^^ m
def pair (p l r m n b c : Bool) :=
  (p && l && r) ^^ (l && n) ^^ (r && m) ^^ b ^^ (p && c)

theorem moveFirst (p l m t : Bool) :
    first p l (m ^^ t) = (first p l m ^^ t) := by
  simp only [first,BinarySign.crossing_eq_and]
  revert p l m t
  decide
#print axioms moveFirst

theorem movePair (p l r m n b c t u d : Bool) :
    pair p l r (m ^^ t) (n ^^ u) (b ^^ d ^^ (l && u) ^^ (r && t)) c =
      (pair p l r m n b c ^^ d) := by
  revert p l r m n b c t u d
  decide
#print axioms movePair

variable {X I : Type}
def Lift (W : (X → Bool) → Prop) (p : X → Bool)
    (S : I → X → Bool) (Q : I → I → X → Bool) : Prop :=
  ∃ (L M : I → X → Bool) (B C : I → I → X → Bool),
    (∀ i, W (L i)) ∧ (∀ i, W (M i)) ∧ (∀ i j, W (B i j)) ∧ (∀ i j, W (C i j)) ∧
    (∀ i x, S i x = first (p x) (L i x) (M i x)) ∧
    ∀ i j x, Q i j x = pair (p x) (L i x) (L j x) (M i x) (M j x) (B i j x) (C i j x)

theorem transfer {W : (X → Bool) → Prop}
    (const : ∀ t, W (fun _ => t))
    (add : ∀ {a b}, W a → W b → W (fun x => a x ^^ b x))
    {p : X → Bool} {S : I → X → Bool} {Q : I → I → X → Bool}
    (t : I → Bool) (D : I → I → X → Bool) (hd : ∀ i j, W (D i j))
    (old : Lift W p S Q) :
    Lift W p (fun i x => S i x ^^ t i) (fun i j x => Q i j x ^^ D i j x) := by
  obtain ⟨L,M,B,C,hl,hm,hb,hc,hs,hq⟩ := old
  have mul (i j : I) : W (fun x => L i x && t j) := by
    cases h : t j
    · simpa using const false
    · simpa using hl i
  refine ⟨L,fun i x => M i x ^^ t i,
    fun i j x => B i j x ^^ D i j x ^^ (L i x && t j) ^^ (L j x && t i),
    C,hl,fun i => add (hm i) (const _),
    fun i j => add (add (add (hb i j) (hd i j)) (mul i j)) (mul j i),hc,?_,?_⟩
  · intro i x
    dsimp only
    rw [hs,moveFirst]
  · intro i j x
    dsimp only
    rw [hq,movePair]
#print axioms transfer
end Joint83Transfer
