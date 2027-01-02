import Std
namespace Pair
-- Every row or column needs a local win. If a row always wins, each
-- column is sensitive. One sensitive row then fixes all polarities.
theorem unary (f : Bool → Bool) (s : f false ≠ f true) (b : Bool) :
    f b = (b ^^ f false) := by
  cases b <;> cases h : f false <;> cases k : f true <;> simp_all

theorem agree (f g : Bool → Bool) (h : f false ≠ f true)
    (k : g false ≠ g true) (b : Bool) (e : f b = g b) : f false = g false := by
  rw [unary f h b, unary g k b] at e
  cases b <;> simp_all

theorem sensitive {I J : Type} (M : I → J → Bool)
    (F : I → Bool → Bool) (G : J → Bool → Bool)
    (eq : ∀ i j, F i (M i j) = G j (M i j))
    (win : ∀ i, ∃ j, F i (M i j) = true)
    (lose : ∀ j, ∃ i, G j (M i j) = false)
    (varies : ∀ i, ∃ j k, M i j ≠ M i k) (j0 : J) (i : I) :
    F i false ≠ F i true := by
  intro stuck
  obtain ⟨j, w⟩ := win i
  have always : ∀ b, F i b = true := by
    cases h : M i j <;> rw [h] at w <;> intro b <;> cases b <;> simp_all
  have gs : ∀ k, G k false ≠ G k true := by
    intro k hk
    obtain ⟨x,hx⟩ := lose k
    have z := (eq i k).symm.trans (always _)
    cases r : M i k <;> cases t : M x k <;> simp_all
  obtain ⟨x,hx⟩ := lose j0
  obtain ⟨k,hk⟩ := win x
  have fs : F x false ≠ F x true := by
    rw [← eq] at hx
    intro stuck'
    cases r : M x j0 <;> cases t : M x k <;> simp_all
  have fixed (l : J) : (M i l ^^ F x false) = true := by
    rw [agree _ _ fs (gs l) _ (eq x l), ← unary _ (gs l), ← eq, always]
  obtain ⟨l,m,ne⟩ := varies i
  have h := (fixed l).trans (fixed m).symm
  cases r : F x false <;> simp_all

-- Incoming edge from the x predecessor iff its output bit is true,
-- from the y predecessor iff false. Exactly one forces equal bits.
theorem incoming (x y : Bool) :
    x.toNat + (!y).toNat = 1 ↔ x = y := by cases x <;> cases y <;> decide

theorem diagonal {I J : Type} (M : I → J → Bool)
    (f : I → I) (g : J → J) (c : Bool)
    (law : ∀ i j, (M i (g j) ^^ c).toNat + (!(M (f i) j ^^ c)).toNat = 1)
    (i : I) (j : J) : M i (g j) = M (f i) j := by
  have h := (incoming _ _).mp (law i j)
  cases c <;> simp_all

-- The mixed difference of a bilinear contact is the actor pairing.
theorem rectangle (a b c e : Bool) :
  (((a ^^ (a ^^ b)) ^^ (a ^^ c)) ^^ (((a ^^ b) ^^ c) ^^ e)) = e := by
  cases a <;> cases b <;> cases c <;> cases e <;> decide

-- If two enacted displacements coincide, their rows match across
-- every state of the opposite party. Use the diagonal to descend.
theorem unique_step {I J A : Type} (M : I → J → Bool) (f : I → I) (g : J → J)
    (a : I → A) (pair : A → J → Bool)
    (step : ∀ i j, M (f i) j = (M i j ^^ pair (a i) j))
    (diag : ∀ i j, M i (g j) = M (f i) j)
    (separates : ∀ i k, (∀ j, M i j = M k j) → i = k)
    (trans : ∀ j k : J, ∃ n : Nat, Nat.rec (motive := fun _ => J) j (fun _ u => g u) n = k)
    (noComp : ∀ i k, (∀ j, M i j ≠ M k j) → False)
    (i k : I) (same : a i = a k) : i = k := by
  have prop (j : J) (n : Nat) :
      (M i (Nat.rec (motive := fun _ => J) j (fun _ u => g u) n) ^^ M k (Nat.rec (motive := fun _ => J) j (fun _ u => g u) n)) =
      (M i j ^^ M k j) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      simp only [Nat.rec,diag,step,same]
      rw [← ih]
      generalize M i _ = b
      generalize M k _ = c
      generalize pair _ _ = d
      cases b <;> cases c <;> cases d <;> decide
  by_cases h : ∃ j, M i j = M k j
  · obtain ⟨j,hj⟩ := h
    apply separates
    intro l
    obtain ⟨n,hn⟩ := trans j l
    have t := prop j n
    rw [hn,hj] at t
    simpa using t
  · exact False.elim (noComp i k (fun j e => h ⟨j,e⟩))

#print axioms sensitive
#print axioms agree
#print axioms diagonal
#print axioms rectangle
#print axioms unique_step
end Pair
