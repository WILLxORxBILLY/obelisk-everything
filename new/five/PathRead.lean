import Necessity
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Five
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
-- Indexing positions in an already supplied finite record.
-- Values outside 0..k have no effect.
variable {X Y : Nat → P n} {k : Nat} {H : P n → Prop}
def step (X : Nat → P n) (i : Nat) := X i +ₒ X (i+1)
def Gram (H : P n → Prop) (k : Nat) (X Y : Nat → P n) :=
  (∀ i, i ≤ k → ∀ j, j ≤ k → B (X i) (X j) = B (Y i) (Y j)) ∧
  (∀ r, H r → ∀ i, i ≤ k → B r (X i) = B r (Y i))
def Increments (H : P n → Prop) (k : Nat) (X Y : Nat → P n) :=
  (∀ i, i < k → B (X 0) (step X i) = B (Y 0) (step Y i)) ∧
  (∀ i, i < k → ∀ j, j < k → B (step X i) (step X j) = B (step Y i) (step Y j)) ∧
  (∀ r, H r → B r (X 0) = B r (Y 0) ∧
    ∀ i, i < k → B r (step X i) = B r (step Y i))

theorem corners (X : Nat → P n) (i j : Nat) :
    B (step X i) (step X j) =
      ((B (X i) (X j) ^^ B (X i) (X (j+1))) ^^
       (B (X (i+1)) (X j) ^^ B (X (i+1)) (X (j+1)))) := by
  rw [step,step,Routing.add,Routing.addR,Routing.addR]

theorem differentiate (g : Gram D H k X Y) : Increments D H k X Y := by
  refine ⟨?_,?_,?_⟩
  · intro i hi
    rw [step,step,Routing.addR,Routing.addR,g.1 0 (Nat.zero_le _) i (Nat.le_of_lt hi),
      g.1 0 (Nat.zero_le _) (i+1) hi]
  · intro i hi j hj
    rw [corners,corners,g.1 i (Nat.le_of_lt hi) j (Nat.le_of_lt hj),g.1 i (Nat.le_of_lt hi) (j+1) hj,
      g.1 (i+1) hi j (Nat.le_of_lt hj),g.1 (i+1) hi (j+1) hj]
  · intro r h
    refine ⟨g.2 r h 0 (Nat.zero_le _),?_⟩
    intro i hi
    rw [step,step,Routing.addR,Routing.addR,g.2 r h i (Nat.le_of_lt hi),g.2 r h (i+1) hi]

theorem integrate (z : B x (X 0) = B y (Y 0))
    (d : ∀ i, i < k → B x (step X i) = B y (step Y i)) :
    ∀ i, i ≤ k → B x (X i) = B y (Y i) := by
  intro i
  induction i with
  | zero => exact fun _ => z
  | succ i ih =>
    intro h
    have b := d i h
    rw [step,step,Routing.addR,Routing.addR,ih (Nat.le_of_succ_le h)] at b
    exact Bool.xor_right_inj.mp b

include sym diag
theorem equivalence : Gram D H k X Y ↔ Increments D H k X Y := by
  refine ⟨differentiate D,fun h => ⟨?_,?_⟩⟩
  · have root := integrate D (x:=X 0) (y:=Y 0)
      ((pairD_self D sym diag (X 0)).trans (pairD_self D sym diag (Y 0)).symm) h.1
    intro i hi
    apply integrate D
    · rw [pairD_symm D sym _ (X 0),pairD_symm D sym _ (Y 0),root i hi]
    intro j hj
    rw [pairD_symm D sym _ (step X j),pairD_symm D sym _ (step Y j)]
    refine integrate D ?_ (h.2.1 j hj) i hi
    rw [pairD_symm D sym _ (X 0),pairD_symm D sym _ (Y 0),h.1 j hj]
  · intro r e
    exact integrate D (h.2.2 r e).1 (h.2.2 r e).2

-- Actual changed neighbors recover the responsible comparison row.
theorem step_row (i : Nat) :
    (B a (X i) = true ∧ Row D (X (i+1)) (T a (X i))) ↔
      (B (X i) (X (i+1)) = true ∧ Row D a (step X i)) :=
  Selection.active_step D sym diag _ _ _

omit sym diag in
theorem next_column (x a b : P n) (h : B a x = true) (g : B b x = true)
    (r : P n) : B r (T a x) = B r (T b x) ↔ B r a = B r b := by
  rw [turnProfile,ite_eq_left h,turnProfile,ite_eq_left g,Routing.addR,Routing.addR]
  exact Bool.xor_right_inj

end Five
#print axioms Five.corners
#print axioms Five.differentiate
#print axioms Five.integrate
#print axioms Five.equivalence
#print axioms Five.step_row
#print axioms Five.next_column
