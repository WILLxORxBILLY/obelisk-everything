import Tree
namespace Persistent
open LocalTree
variable {V W : Type} (F : V → V)
def run (x : V) : Nat → V
  | 0 => x
  | n+1 => F (run x n)
theorem split (x : V) (i j : Nat) :
    run F x (i+j) = run F (run F x i) j := by
  induction j with
  | zero => rfl
  | succ n ih => exact congrArg F ih
def OneToOne := ∀ a b, F a = F b → a = b
theorem cancel (inj : OneToOne F) (x y : V) (n : Nat) :
    run F x n = run F y n → x = y := by
  induction n with
  | zero => exact id
  | succ n ih => exact fun h => ih (inj _ _ h)

-- Every attained value is late again, including the value at preparation.
theorem late (inj : OneToOne F) (bank : List V) (finite : ∀ x, x ∈ bank)
    (x : V) (k : Nat) : ∃ n, k ≤ n ∧ run F x n = x := by
  obtain ⟨a,o⟩ := somewhere (run F x) bank 0 (fun _ _ => finite _)
  obtain ⟨i,_,e⟩ := o 0
  obtain ⟨j,h,d⟩ := o (k+i)
  refine ⟨j-i,by omega,cancel F inj _ _ i ?_⟩
  rw [← split, Nat.sub_add_cancel (by omega : i ≤ j),e,d]

theorem stable (inj : OneToOne F) (bank : List V) (finite : ∀ x, x ∈ bank)
    (x : V) (read : V → W) (out : W) (k : Nat)
    (steady : ∀ n, k ≤ n → read (run F x n) = out) :
    ∀ n, read (run F x n) = out := by
  intro n
  obtain ⟨m,g,h⟩ := late F inj bank finite (run F x n) k
  rw [← h,← split]
  exact steady _ (by omega)

-- Completion after L real moves must remain readable up to a horizon T.
def Right (read : V → Prop) (L T : Nat) (x : V) :=
    ∀ i, i ≤ T → (read (run F x i) ↔ L ≤ i)

-- Works even for two different phases of preparation.
theorem ages (inj : OneToOne F) (read : V → Prop) {L T i j : Nat}
    (pos : 0 < L) (ok : L ≤ T) (lt : i < j) (last : j ≤ T)
    {x y : V} (hx : Right F read L T x) (hy : Right F read L T y) :
    run F x i ≠ run F y j := by
  intro eq
  have start : x = run F y (j-i) := by
    apply cancel F inj _ _ i
    rw [← split,Nat.sub_add_cancel (by omega : i ≤ j),eq]
  let t := L - (j-i)
  have small : t < L := by unfold t; omega
  have big : L ≤ j-i+t := by unfold t; omega
  have endAt : j-i+t ≤ T := by unfold t; omega
  have paid := (hy _ endAt).mpr big
  rw [split,← start] at paid
  have := (hx t (by omega)).mp paid
  omega
#print axioms late
#print axioms stable
#print axioms ages
end Persistent
