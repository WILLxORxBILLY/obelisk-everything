import Calculus

/-! Duality for finite formulas over countably many questions.
No machine model or complexity lower bound is assumed. -/
namespace Asymptotic
open Perp LogicOfSigns
variable {X : Type} {S : Set (Question X)}

theorem diagonal (single : ∀ a : X, ∃ q ∈ S, ∀ x, q x = true ↔ x = a) :
    hidden S = {d | d.1 = d.2} := by
  ext d
  constructor
  · intro h
    obtain ⟨q,hq,p⟩ := single d.1
    exact ((p d.2).mp ((h q hq).symm.trans ((p d.1).mpr rfl))).symm
  · exact fun h q _ => congrArg q (show d.1 = d.2 from h)

def orth (b : Question X) (d : ℕ → X × X) : Prop :=
  ∃ N, ∀ n ≥ N, b (d n).1 = b (d n).2

def annihilator (S : Set (Question X)) : Set (ℕ → X × X) :=
  {d | ∀ q ∈ S, orth q d}

def double (S : Set (Question X)) : Set (Question X) :=
  {b | ∀ d ∈ annihilator S, orth b d}

theorem finite_sound {b : Question X} (h : Derives S b) : b ∈ double S := by
  obtain ⟨L,k⟩ := (finite_support b).mp h
  intro d hd
  have uniform (l : List S) :
      ∃ N, ∀ n ≥ N, ∀ q ∈ l, q.val (d n).1 = q.val (d n).2 := by
    induction l with
    | nil => exact ⟨0,by simp⟩
    | cons a l ih =>
      obtain ⟨N,hN⟩ := ih
      obtain ⟨M,hM⟩ := hd a.val a.property
      refine ⟨max N M,?_⟩
      intro n hn q hq
      rcases List.mem_cons.mp hq with rfl|e
      · exact hM n (by omega)
      · exact hN n (by omega) q e
  obtain ⟨N,hN⟩ := uniform L
  exact ⟨N,fun n hn => k _ _ (hN n hn)⟩

/-- A schedule lists finite panels, eventually including each given question forever. -/
def Exhausts (panel : ℕ → List S) :=
  ∀ q : S, ∃ N, ∀ n ≥ N, q ∈ panel n

theorem prefix_panel (e : ℕ → S) (he : Function.Surjective e) :
    Exhausts (fun n => (List.range n).map e) := by
  intro q
  obtain ⟨i,rfl⟩ := he q
  exact ⟨i+1, fun n hn => List.mem_map.mpr ⟨i,List.mem_range.mpr (by omega),rfl⟩⟩

theorem escape {panel : ℕ → List S} (he : Exhausts panel) (b : Question X) :
    ¬Derives S b ↔ ∃ d ∈ annihilator S, ∀ n, b (d n).1 ≠ b (d n).2 := by
  classical
  constructor
  · intro h
    have bad (n : ℕ) : ∃ p : X × X,
        (∀ q ∈ panel n, q.val p.1 = q.val p.2) ∧ b p.1 ≠ b p.2 := by
      have no : ¬Determines (panel n) b := fun k => h ((finite_support b).mpr ⟨_,k⟩)
      unfold Determines at no
      push Not at no
      obtain ⟨x,y,a,c⟩ := no
      exact ⟨(x,y),a,c⟩
    choose d hd using bad
    refine ⟨d,?_,fun n => (hd n).2⟩
    intro q hq
    obtain ⟨N,hN⟩ := he ⟨q,hq⟩
    exact ⟨N,fun n hn => (hd n).1 ⟨q,hq⟩ (hN n hn)⟩
  · rintro ⟨d,hd,c⟩ h
    obtain ⟨N,hN⟩ := finite_sound h d hd
    exact c N (hN N le_rfl)

theorem closure {panel : ℕ → List S} (he : Exhausts panel) (b : Question X) :
    b ∈ double S ↔ Derives S b := by
  classical
  refine ⟨?_,finite_sound⟩
  intro h
  by_contra bad
  obtain ⟨d,hd,k⟩ := (escape he b).mp bad
  obtain ⟨N,hN⟩ := h d hd
  exact k N (hN N le_rfl)

theorem classes {T : Set (Question X)} (sub : S ⊆ T)
    (closed : ∀ b, Derives S b → b ∈ S)
    {panel : ℕ → List S} (he : Exhausts panel) :
    S = T ↔ annihilator S = annihilator T := by
  constructor
  · rintro rfl
    rfl
  · intro h
    refine Set.Subset.antisymm sub ?_
    intro b hb
    apply closed b
    apply (closure he b).mp
    intro d hd
    rw [h] at hd
    exact hd b hb
end Asymptotic
#print axioms Asymptotic.diagonal
#print axioms Asymptotic.finite_sound
#print axioms Asymptotic.prefix_panel
#print axioms Asymptotic.escape
#print axioms Asymptotic.closure
#print axioms Asymptotic.classes
