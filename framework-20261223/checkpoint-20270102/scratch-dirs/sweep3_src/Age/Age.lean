import Loops
open Module
open scoped InnerProductSpace
noncomputable section
namespace Age
variable {X Z : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
variable {N t : ℕ}
-- An autonomy hypothesis. The same unitary is applied at each step.
def vec (U : X ≃ₗᵢ[ℂ] X) (x : X) (i : ℕ) := (⇑U)^[i] x
lemma succ (U : X ≃ₗᵢ[ℂ] X) (x : X) (i : ℕ) :
    vec U x (i+1) = U (vec U x i) := Function.iterate_succ_apply' _ _ _
lemma shift (U : X ≃ₗᵢ[ℂ] X) (x : X) (i j k : ℕ) :
    ⟪vec U x (k+i),vec U x (k+j)⟫_ℂ = ⟪vec U x i,vec U x j⟫_ℂ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_add,Nat.succ_add,succ,succ,U.inner_map_map,ih]
structure Mark (N t : ℕ) (U : X ≃ₗᵢ[ℂ] X) (x : X) (D : Bool → X →ₗ[ℂ] Z) : Prop where
  pos : 0 < t
  seen : t ≤ N
  unit : ‖x‖ = 1
  read : ∀ p q, ⟪D false p,D false q⟫_ℂ + ⟪D true p,D true q⟫_ℂ = ⟪p,q⟫_ℂ
  before : ∀ i, i < t → D true (vec U x i) = 0
  after : ∀ j, t ≤ j → j ≤ N → D false (vec U x j) = 0
variable {U : X ≃ₗᵢ[ℂ] X} {x : X} {D : Bool → X →ₗ[ℂ] Z}
lemma across (m : Mark N t U x D) (i j : ℕ) (a : i < t) (b : t ≤ j) (c : j ≤ N) :
    ⟪vec U x i,vec U x j⟫_ℂ = 0 := by
  rw [← m.read,m.before i a,m.after j b c];simp
theorem lag (m : Mark N t U x D) {k : ℕ} (p : 0 < k) (r : k ≤ N) :
    ⟪vec U x 0,vec U x k⟫_ℂ = 0 := by
  have a := m.pos
  have b := m.seen
  rw [← shift U x 0 k (t-k)]
  exact across m _ _ (by omega) (by omega) (by omega)
lemma later (m : Mark N t U x D) {i j : ℕ} (e : i < j) (c : j ≤ N) :
    ⟪vec U x i,vec U x j⟫_ℂ = 0 := by
  simpa only [Nat.add_zero,Nat.add_sub_of_le e.le] using
    (shift U x 0 (j-i) i).trans (lag m (by omega) (by omega))
theorem ages (m : Mark N t U x D) :
    Pairwise fun i j : Fin (N+1) => ⟪vec U x i.val,vec U x j.val⟫_ℂ = 0 := by
  intro i j ne
  rcases lt_or_gt_of_ne ne with l|g
  · exact later m l (by omega)
  · exact inner_eq_zero_symm.mp (later m g (by omega))
lemma norm (U : X ≃ₗᵢ[ℂ] X) (x : X) (i : ℕ) : ‖vec U x i‖ = ‖x‖ := by
  induction i with
  | zero => rfl
  | succ i ih => rw [succ,U.norm_map,ih]
theorem lower [FiniteDimensional ℂ X] (m : Mark N t U x D) :
    N+1 ≤ finrank ℂ X := by
  have nz (i : Fin (N+1)) : vec U x i.val ≠ 0 := by
    intro e
    have k := (norm U x i.val).trans m.unit
    simp [e] at k
  have l := (linearIndependent_of_ne_zero_of_inner_eq_zero nz (ages m)).fintype_card_le_finrank
  simpa only [Fintype.card_fin] using l
abbrev H (N : ℕ) := EuclideanSpace ℂ (Fin (N+1))
def rot (N : ℕ) : H N ≃ₗᵢ[ℂ] H N :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℂ ℂ (Equiv.addRight 1)
def start (N : ℕ) : H N := EuclideanSpace.single 0 1
lemma tick (i : ℕ) (hi : i ≤ N) :
    vec (rot N) (start N) i = EuclideanSpace.single (⟨i,by omega⟩ : Fin (N+1)) 1 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [succ,ih (by omega)]
    unfold rot
    rw [EuclideanSpace.piLpCongrLeft_single]
    congr 1
    apply Fin.ext
    change ((⟨i,by omega⟩ : Fin (N+1)) + 1).val = _
    rw [Fin.val_add_one]
    simp [Fin.ext_iff,show i ≠ N by omega]
def test (N t : ℕ) : Bool → H N →ₗ[ℂ] H N :=
  Seven.mask (fun i (_ : Unit) => decide (t ≤ i.val)) ()
lemma right (i : ℕ) (hi : i ≤ N) (b : Bool) (wrong : decide (t ≤ i) ≠ b) :
    test N t b (vec (rot N) (start N) i) = 0 := by
  rw [tick i hi]
  ext j
  by_cases e : j = (⟨i,by omega⟩ : Fin (N+1))
  · subst j;simp [test,Seven.mask,wrong]
  · simp [test,Seven.mask,e]
theorem upper (p : 0 < t) (b : t ≤ N) :
    Mark N t (rot N) (start N) (test N t) ∧ finrank ℂ (H N) = N+1 := by
  refine ⟨⟨p,b,by simp [start],?_,?_,?_⟩,by simp [H]⟩
  · exact (Seven.attains (fun i : Fin (N+1) => fun _ : Unit => decide (t ≤ i.val))).iso ()
  · intro i hi;exact right i (by omega) true (by simp [hi])
  · intro i hi h;exact right i h false (by simp [hi])
theorem impossible [FiniteDimensional ℂ X] (e : 0 < t) :
    ¬∀ n, t ≤ n → Mark n t U x D := by
  intro h
  have k := lower (h (t + finrank ℂ X) (by omega))
  omega
-- audit lines
#print axioms succ
#print axioms shift
#print axioms across
#print axioms lag
#print axioms later
#print axioms ages
#print axioms norm
#print axioms lower
#print axioms tick
#print axioms right
#print axioms upper
#print axioms impossible
