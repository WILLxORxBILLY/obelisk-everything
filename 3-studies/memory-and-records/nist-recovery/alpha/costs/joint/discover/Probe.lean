import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch

theorem forcedTests {I : Type} (a b : I → Prop) :
    SameFuture (fun i p : I => p = i) a b ↔ ∀ i, a i ↔ b i := by
  have h : Irredundant (fun i p : I => p = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h a b

theorem exactAppend {X T R : Type} (rec : X → R) (loss : X → T → Nat) :
    (∃ d : {y // ∃ x, rec x = y} → (T → Nat), ∀ x, d ⟨rec x,x,rfl⟩ = loss x) ↔
    ∀ x y, rec x = rec y → ∀ i, loss x i = loss y i := by
  rw [Obelisk.recovery_iff_constant_on_fibres rec loss]
  exact ⟨fun h x y e i => congrFun (h x y e) i, fun h x y e => funext (h x y e)⟩

theorem forcedLoss {X I : Type} (cost : X → I → Nat → Nat) (sig : X → I → Nat)
    (weight : X → Nat)
    (force : ∀ x i n, weight x < n → cost x i n = sig x i)
    (x y : X) (same : ∀ i n, cost x i n = cost y i n) : sig x = sig y := by
  funext i
  let n := Nat.succ (max (weight x) (weight y))
  have hx : weight x < n := Nat.lt_succ_of_le (Nat.le_max_left _ _)
  have hy : weight y < n := Nat.lt_succ_of_le (Nat.le_max_right _ _)
  exact (force x i n hx).symm.trans ((same i n).trans (force y i n hy))

theorem singletonSplit {X R : Type} (d : X → X → Nat) (diag : ∀ x, d x x = 0)
    (rec : X → R) (decode : R → X → Nat) (ok : ∀ x y, decode (rec x) y = d x y)
    {x y : X} (diff : d x y ≠ 0) : rec x ≠ rec y := by
  intro h
  apply diff
  rw [← ok x y, h, ok y y, diag y]

#print axioms forcedTests
#print axioms exactAppend
#print axioms forcedLoss
#print axioms singletonSplit
