import Binding
import Routing
namespace Return18
variable {I : Type}

-- A rooted meter need not be a unique tag. Any singleton acceptance
-- relation with ordered off-diagonal edges suffices. Collisions are arbitrary.
theorem compose (xs : List I) (all : ∀ i, i ∈ xs) (nd : xs.Nodup)
    (r : I → Option I) (seen : I → Bool) (allowed : I → I → Bool)
    (rank : I → Nat) (diag : ∀ j, allowed j j = true)
    (order : ∀ i j, allowed i j = true → i ≠ j → rank i < rank j)
    (empty : ∀ j, (∀ i, r i ≠ some j) → seen j = false)
    (single : ∀ i j, r i = some j → (∀ k, r k = some j → k = i) →
              seen j = allowed i j) :
    (∀ j, seen j = true) ↔ ∀ i, r i = some i := by
  constructor
  · intro pass
    have ex (j : I) : ∃ i, r i = some j := by
      apply Classical.byContradiction
      intro ne
      have eq := empty j (fun k h => ne ⟨k,h⟩)
      simp [pass] at eq
    let p := fun j => Classical.choose (ex j)
    have hp (j : I) : r (p j) = some j := Classical.choose_spec (ex j)
    have inj (i j : I) (e : p i = p j) : i = j :=
      Option.some.inj ((hp i).symm.trans ((congrArg r e).trans (hp j)))
    have onto := Bind.onto xs all nd p inj
    have unique (j k : I) (h : r k = some j) : k = p j := by
      obtain ⟨i,hi⟩ := onto k
      subst k
      exact congrArg p (Option.some.inj ((hp i).symm.trans h))
    have good j := (single (p j) j (hp j) (unique j)).symm.trans (pass j)
    let send := fun i => (r i).getD i
    have ret j : send (p j) = j := by simp [send,hp]
    have sur : ∀ i, True → ∃ j, True ∧ send j = i :=
      fun i _ => ⟨p i,trivial,ret i⟩
    have ord : ∀ j, True → True → j ≠ send j → rank j < rank (send j) := by
      intro j _ _
      obtain ⟨i,eq⟩ := onto j
      subst j
      rw [ret]
      exact order _ _ (good i)
    intro i
    have fixed := Routing.fixed (fun _ => True) rank send sur ord (p i) trivial
    exact (congrArg r (fixed.symm.trans (ret i)).symm).trans (hp i)
  · intro h j
    exact (single j j (h j) (fun k hk => Option.some.inj ((h k).symm.trans hk))).trans (diag j)

theorem twoTests (h m : Bool) :
    (h && m = true) ↔ (h = true ∧ m = true) := by cases h <;> cases m <;> decide

theorem transient (p a b : Bool) :
    (((p ^^ (a && b)) ^^ (a && b))) = p := by cases p <;> cases a <;> cases b <;> rfl

theorem latch (p a b : Bool) :
    (((p ^^ a) ^^ b) ^^ b) ^^ a = p := by cases p <;> cases a <;> cases b <;> rfl

theorem prefixLoss (w c q : Nat) (hq : q*c = w)
    (n : Nat) (miss : n < q) : n*c+c ≤ w := by
  rw [← hq]
  simpa [Nat.add_mul] using Nat.mul_le_mul_right c (show n+1 ≤ q by omega)

-- Every budgeted issuance at a late level buys at most this much.
theorem rounding (labels required cap demand : Nat)
    (budget : demand ≤ labels*cap)
    (lower : required * cap < demand) : required < labels := by
  apply Nat.lt_of_not_ge
  intro h
  exact Nat.not_lt.mpr (Nat.le_trans budget (Nat.mul_le_mul_right cap h)) lower

theorem refusal (L : Nat) (pos : 1 ≤ L) :
    (2*L-1)+(L-1) = 3*L-2 := by omega

theorem stream (total final : Nat) (le : final ≤ total) :
    total+(total-final) = 2*total-final := by omega

theorem oneLarge (n : Nat) (lo : 11 ≤ n) (hi : n ≤ 12) :
    n*n+(20-n)*(20-n) ≤ 208 := by
  have h : n=11 ∨ n=12 := by omega
  rcases h with h|h <;> subst n <;> decide

theorem advance (k t : Nat) (h : t < k) :
    2^(k-t) > 2^(k-t-1) := by
  have eq : k-t = k-t-1+1 := by omega
  conv => lhs; rw [eq,Nat.pow_succ]
  have pos := Nat.pow_pos (n:=k-t-1) (show 0 < 2 by decide)
  omega

#print axioms compose
#print axioms twoTests
#print axioms transient
#print axioms latch
#print axioms prefixLoss
#print axioms rounding
#print axioms refusal
#print axioms stream
#print axioms oneLarge
#print axioms advance
end Return18
