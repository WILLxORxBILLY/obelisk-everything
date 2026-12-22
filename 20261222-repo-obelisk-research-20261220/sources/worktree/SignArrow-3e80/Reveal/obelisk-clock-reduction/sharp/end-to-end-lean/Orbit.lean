import Directed
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def cycleOp (a : Bool) : Op H := M.T a * M.T a
def orbit (x : H) : Space H :=
  ⨅ S : Space H, ⨅ (_ : x ∈ S), ⨅ (_ : ∀ a, Keeps (M.cycleOp a) S), S
lemma seed (x) : x ∈ M.orbit x := by
  simp only [orbit,mem_iInf]
  exact fun _ h _ => h
lemma closeOrb {x S} (a : x ∈ S) (b : ∀ i, Keeps (M.cycleOp i) S) : M.orbit x ≤ S :=
  iInf_le_of_le S (iInf_le_of_le a (iInf_le _ b))
lemma turn (x a) : Keeps (M.cycleOp a) (M.orbit x) := by
  intro y hy
  simp only [orbit,mem_iInf] at hy ⊢
  exact fun S h t => t a y (hy S h t)
lemma twice {i x} (l : M.P i x = x) (a) : M.P i (M.cycleOp a x) = M.cycleOp a x := by
  have t := M.loc (M.loc l a) a
  rw [back] at t
  exact t
lemma localOrb {i x} (l : M.P i x = x) : M.orbit x ≤ range (M.P i) := by
  refine M.closeOrb (S := range (M.P i)) ⟨x,l⟩ ?_
  rintro a _ ⟨z,rfl⟩
  exact ⟨_,M.twice (by simp [M.orth] : M.P i (M.P i z) = _) a⟩

def screen (i : V) (S : Space H) : ℕ → Space H
| 0 => range (M.P i)
| n+1 => range (M.P i) ⊓ S ⊓ ⨅ a, (screen i S n).comap (M.cycleOp a)
lemma screenStep {i S n x} : x ∈ M.screen i S (n+1) ↔
    x ∈ range (M.P i) ∧ x ∈ S ∧ ∀ a, M.cycleOp a x ∈ M.screen i S n := by
  simp [screen, and_assoc]
lemma screenDown (i S n) : M.screen i S (n+1) ≤ M.screen i S n := by
  induction n with
  | zero => exact fun _ h => (M.screenStep.mp h).1
  | succ n ih =>
    intro x hx
    obtain ⟨l,s,t⟩ := M.screenStep.mp hx
    exact M.screenStep.mpr ⟨l,s,fun a => ih (t a)⟩
lemma screenStable (i S) : M.screen i S d ≤ M.screen i S (d+1) := by
  have drop (n) (h : ¬ M.screen i S n ≤ M.screen i S (n+1)) :
      finrank ℂ (M.screen i S n) + n ≤ d := by
    induction n with
    | zero => exact (M.size i).le
    | succ n ih =>
      have g : ¬ M.screen i S n ≤ M.screen i S (n+1) := by
        intro z
        apply h
        intro x hx
        obtain ⟨l,s,t⟩ := M.screenStep.mp hx
        exact M.screenStep.mpr ⟨l,s,fun a => z (t a)⟩
      have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (M.screenDown i S n) g)
      specialize ih g
      omega
  by_contra e
  have := drop d e
  have z : finrank ℂ (M.screen i S d) = 0 := by omega
  exact e ((Submodule.finrank_eq_zero.mp z).le.trans bot_le)
lemma screened {i S x} (h : x ∈ M.screen i S d) : M.orbit x ≤ S := by
  have t (a) : Keeps (M.cycleOp a) (M.screen i S d) := fun _ hx =>
    (M.screenStep.mp (M.screenStable i S hx)).2.2 a
  exact (M.closeOrb h t).trans fun _ hx => (M.screenStep.mp (M.screenStable i S hx)).2.1
