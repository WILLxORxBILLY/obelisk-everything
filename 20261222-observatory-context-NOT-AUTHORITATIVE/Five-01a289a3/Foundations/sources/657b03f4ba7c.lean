import JointTheorem

/-! Count distinct gauge classes among all ordered two-letter experiments.
The test uses no names for the classes and no identification of axes. -/
namespace TwistStudy.Memory.Joint
open Return
set_option maxHeartbeats 60000000
set_option maxRecDepth 16000
def nine : List Path := [[0,0],[0,1],[0,2],[1,0],[1,1],[1,2],[2,0],[2,1],[2,2]]
def countBy (eq : Path → Path → Bool) : List Path → Nat
  | [] => 0
  | w::ws => (if ws.any (eq w) then 0 else 1) + countBy eq ws

noncomputable def tally (c : Kit) : Nat := by
  classical
  exact countBy (fun u v => decide (Equivalent c u v)) nine

def number (t : Bool) (s : Send) :=
  countBy (fun u v => away t s u == away t s v) nine
variable {t : Bool} {send : Send} {c : Kit}

theorem observed (p : Models c t send) : tally c = number t send := by
  classical
  unfold tally number
  apply congrArg (fun r => countBy r nine)
  funext u v
  exact Bool.eq_iff_iff.mpr (by simp [p u v])

def triple (x y z : E) : Send := fun i => if i = 0 then x else if i = 1 then y else z
theorem tab (s : Send) : s = triple (s 0) (s 1) (s 2) := by
  funext i
  rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl <;> rfl

theorem only_seven : ∀ t x y z, number t (triple x y z) = 7 →
    t = true ∧ prod t x y ≠ prod t y x := by decide +kernel

open ObeliskV6.Bridges.QuaternionFourClass
def value (s : Send) (g : G) := away true s (spell g)
theorem steps : ∀ x y z, number true (triple x y z) = 7 →
    ∀ i g, value (triple x y z) (gmul (mark i) g) =
      H (triple x y z i) (value (triple x y z) g) := by decide +kernel

theorem all_words (s : Send) (e : number true s = 7) (w : Path) :
    away true s w = value s (home w) := by
  have step : ∀ i g, value s (gmul (mark i) g) = H (s i) (value s g) := by
    rw [tab s] at e ⊢; exact steps _ _ _ e
  induction w with
  | nil => rfl
  | cons i w ih => rw [away,home,ih,step]

theorem seven_iff (p : Models c t send) : tally c = 7 ↔ SameLaw c := by
  constructor
  · intro n
    rw [observed p] at n
    have e := only_seven t (send 0) (send 1) (send 2) (by rwa [← tab])
    obtain ⟨rfl,d⟩ := e
    have act : Active true send := by
      refine ⟨[0],[1],?_⟩
      simp only [List.cons_append,List.nil_append,away,(unitE _ _).2.1]
      exact d
    have h := system act
    apply (law_iff p ((sensitive p).mpr act)).mpr
    apply (shared_iff h).mpr
    rintro _ _ _ ⟨u,rfl,rfl⟩ ⟨v,r,rfl⟩
    rw [all_words _ n,all_words _ n,r]
  · rintro ⟨k,e⟩
    have eq : tally c = countBy (fun u v => project k (home u) == project k (home v)) nine := by
      classical
      unfold tally
      apply congrArg (fun r => countBy r nine)
      funext u v
      exact Bool.eq_iff_iff.mpr (by simp [e u v])
    rw [eq]
    exact (by decide +kernel : ∀ j, countBy (fun u v =>
      project j (home u) == project j (home v)) nine = 7) k

#print axioms observed
#print axioms only_seven
#print axioms steps
#print axioms all_words
#print axioms seven_iff
end TwistStudy.Memory.Joint
