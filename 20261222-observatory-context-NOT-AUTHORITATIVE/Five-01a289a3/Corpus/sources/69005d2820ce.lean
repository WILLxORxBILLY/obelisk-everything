import CarryMaximum

/-! Seven partners are necessary in the worst case for a single terminal hit with no current observation. Allowing a record to block on some partners defeats the lower bound on retention. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}

variable {a : Path → Bool} {n : Nat}

def menu (t : Fin n → Path) (a : Path → Bool) (u : Path) :=
  fun i => a (t i ++ u)

/-- A graph arm has eight distinct levels. Each test of one specified level
can pick out just one transport value, for any partner of any length. -/
theorem seven_needed (one : ∀ u v, f u = f v ↔ output k u = output k v)
    (w : Path) (t : Fin n → Path)
    (d : Recovers (menu t (hit f w)) (output k)) : 7 ≤ n := by
  classical
  let row := menu t (hit f w)
  let enc := fun u => if h : ∃ i, row u i = true then (Classical.choose h).succ else (0 : Fin (n+1))
  suffices 8 ≤ n+1 by omega
  apply width (eight k) enc
  intro u v e
  by_cases p : ∃ i, row u i = true
  · by_cases q : ∃ i, row v i = true
    · simp only [enc,dite_eq_left p,dite_eq_left q,Fin.succ_inj] at e
      have l := Classical.choose_spec p
      rw [e] at l
      have r := Classical.choose_spec q
      have eq := (one _ _).mp ((of_decide_eq_true l).trans (of_decide_eq_true r).symm)
      rw [multiply,multiply] at eq
      exact (by decide +kernel : ∀ a b c, H a b = H a c → b = c) _ _ _ eq
    · simp [enc,p,q] at e; have h := congrArg Fin.val e; simp at h
  · by_cases q : ∃ i, row v i = true
    · simp [enc,p,q] at e; have h := congrArg Fin.val e; simp at h
    · apply criterion.mp d
      funext i
      exact Bool.eq_iff_iff.mpr
        (iff_of_false (fun e => p ⟨i,e⟩) (fun e => q ⟨i,e⟩))

theorem missing (i : Fin 7) (one : ∀ u v, f u = f v ↔ output k u = output k v)
    (w : Path) :
    ∃ u v, f u ≠ f v ∧ ∀ l, l ≠ i → panel (hit f w) u l = panel (hit f w) v l := by
  let x := output k (trial i)
  let z := output k w
  let y := H (inv true x) z
  have n : x ≠ 0 := trials.2.2.1 k i
  have ne : z ≠ y := (by decide +kernel : ∀ x z, x ≠ 0 → z ≠ H (inv true x) z) _ _ n
  refine ⟨rep z,rep y,fun e => ne (by
    have eq := (one _ _).mp e; rwa [represented,represented] at eq),?_⟩
  intro l d
  have other : output k (trial l) ≠ x := fun h => d (trials.2.2.2 k _ _ h)
  have fail : H (output k (trial l)) z ≠ z ∧ H (output k (trial l)) y ≠ z :=
    (by decide +kernel : ∀ p x z, p ≠ 0 → p ≠ x →
      H p z ≠ z ∧ H p (H (inv true x) z) ≠ z) _ _ _ (trials.2.2.1 k l) other
  unfold panel hit
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq,decide_eq_true_eq,one,one,multiply,multiply,represented,represented]
  exact iff_of_false fail.1 fail.2

/-- A preparation guesses the selected question. Every message works somewhere.
Postselecting on the correct guess gives the right relation but loses retention. -/
def guess (a : Path → Bool) (u : Path) (y : Fin 7 × Bool) := panel a u y.1 = y.2

theorem blocked (a : Path → Bool) (k : Bool) :
    total (guess a) ∧
    (∃ answer : Fin 7 × Bool → Fin 7 → Bool → Prop,
      (∀ y, ∃ i b, answer y i b) ∧
      ∀ u i b, (∃ y, guess a u y ∧ answer y i b) ↔ panel a u i = b) ∧
    ¬keeps (guess a) (output k) := by
  refine ⟨fun u => ⟨(0,panel a u 0),rfl⟩,
    ⟨fun y i b => y = (i,b),fun y => ⟨y.1,y.2,rfl⟩,?_⟩,?_⟩
  · intro u i b
    exact ⟨fun ⟨_,e,rfl⟩ => e,fun e => ⟨(i,b),e,rfl⟩⟩
  · intro good
    have inj (x y : E) (e : panel a (rep x) 0 = panel a (rep y) 0) : x = y := by
      have eq := decoder.mp good (rep x) (rep y) (0,panel a (rep y) 0) e rfl
      rwa [represented,represented] at eq
    have clash : ∀ x y z : Bool, x = y ∨ x = z ∨ y = z := by decide
    rcases clash (panel a (rep 0) 0) (panel a (rep 1) 0) (panel a (rep 2) 0) with p|p|p
    · exact (by decide : (0:E) ≠ 1) (inj _ _ p)
    · exact (by decide : (0:E) ≠ 2) (inj _ _ p)
    · exact (by decide : (1:E) ≠ 2) (inj _ _ p)

#print axioms seven_needed
#print axioms missing
#print axioms blocked
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
