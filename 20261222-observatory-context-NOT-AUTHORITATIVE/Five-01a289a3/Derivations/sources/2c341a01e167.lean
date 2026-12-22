import CommonMode

/-! Exact, unnormalised signed amplitudes. Identifying two vectors
requires equality as inputs to later sums, not just equal intensities. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
abbrev Amp := S → Rat
def evolve (w : List Op) (v : Amp) : Amp := fun s => v (wordRun s (undo w))
def atom (x : S) : Amp := fun s => if s = x then 1 else 0
def diff (v u : Amp) : Amp := fun s => v s - u s
def neg (v : Amp) : Amp := fun s => -v s
def ray (a b : V) (u : Bool × Bool) : Amp :=
  diff (atom (point a b u false)) (atom (point a b u true))
def avg (v u : Amp) : Amp := fun s => (v s + u s) * (1/2)
def project (a b : V) (v : Amp) := avg v (fun s => v (both a b s))

theorem inverse (s : S) (w : List Op) : wordRun (wordRun s (undo w)) w = s :=
  recoverState (undo w) _ _ (restore _ w)

theorem compose (w u : List Op) (v : Amp) :
    evolve (w ++ u) v = evolve u (evolve w v) := by
  funext s
  apply congrArg v
  apply recoverState (w ++ u)
  rw [inverse,append,inverse,inverse]

theorem basis (w : List Op) (x : S) : evolve w (atom x) = atom (wordRun x w) := by
  funext s
  have p : wordRun s (undo w) = x ↔ s = wordRun x w := by
    constructor
    · intro h
      rw [← h,inverse]
    · rintro rfl
      exact restore _ _
  simp only [atom,evolve,p]

variable {a b : V}
theorem phase (k : active a b) (u : Bool × Bool) :
    evolve pulse (ray a b u) = if parity u then neg (ray a b u) else ray a b u := by
  unfold ray
  change diff (evolve pulse (atom (point a b u false))) (evolve pulse (atom (point a b u true))) = _
  rw [basis,basis,moved k,moved k]
  cases parity u <;> funext s <;> simp [diff,neg] <;> grind

theorem idempotent (a b : V) (v : Amp) :
    project a b (project a b v) = project a b v := by
  funext s
  simp only [project,avg,mirror]
  grind

theorem compatible (k : active a b) (w : List Op) (v : Amp) :
    project a b (evolve w v) = evolve w (project a b v) := by
  funext s
  simp only [project,avg,evolve,natural k]

theorem mirroredRay (k : active a b) (u : Bool × Bool) :
    (fun s => ray a b u (both a b s)) = ray a b (change u) := by
  funext s
  have p (i : Bool) : both a b s = point a b u i ↔ s = point a b (change u) i := by
    rw [← simultaneous k]
    exact ⟨fun h => by rw [← h,mirror],fun h => by rw [h,mirror]⟩
  simp only [ray,diff,atom,p]

theorem projects (k : active a b) (u : Bool × Bool) :
    project a b (ray a b u) = avg (ray a b u) (ray a b (change u)) := by
  unfold project
  rw [mirroredRay k]

theorem survives (k : active a b) (u : Bool × Bool) :
    project a b (ray a b u) (point a b u false) = 1/2 := by
  have ne : u ≠ change u := by simp [change,Prod.ext_iff]
  have d : point a b u false ≠ point a b u true := fun h => by
    have := (distinct k h).2
    contradiction
  have e (i) : point a b u false ≠ point a b (change u) i := fun h => ne (distinct k h).1
  rw [projects k]
  simp [avg,ray,diff,atom,d,e]
  grind

def Follows {Z : Type} (C : Amp → Z) :=
  ∀ w x y, C x = C y → C (evolve w x) = C (evolve w y)

theorem cannotMerge (k : active a b) {Z : Type} (C : Amp → Z → Rat)
    (odd : ∀ v z, C (neg v) z = - C v z) (comp : Follows C)
    (u v : Bool × Bool) (same : C (ray a b u) = C (ray a b v))
    (different : parity u ≠ parity v) : ∀ z, C (ray a b u) z = 0 := by
  intro z
  have h := congrFun (comp pulse _ _ same) z
  rw [phase k,phase k] at h
  cases p : parity u <;> cases q : parity v <;> simp only [p,q,ite_true,ite_false,
    Bool.false_eq_true,odd,same] at h ⊢ <;> grind

theorem sharp (k : active a b) (u v : Bool × Bool) :
    project a b (ray a b u) = project a b (ray a b v) ↔ parity u = parity v := by
  constructor
  · intro h
    by_cases e : parity u = parity v
    · exact e
    have comp : Follows (project a b) := by
      intro w x y he
      rw [compatible k,compatible k,he]
    have zero := cannotMerge k (project a b) (by intros; unfold project avg neg; grind)
      comp u v h e (point a b u false)
    rw [survives k] at zero
    exact False.elim ((by grind : (1/2 : Rat) ≠ 0) zero)
  · intro he
    rcases (sameParity _ _).mp he with rfl | rfl
    · rfl
    rw [projects k,projects k,show change (change v) = v by simp [change]]
    funext s
    simp only [avg]
    grind
end Erasure
#print axioms Erasure.inverse
#print axioms Erasure.compose
#print axioms Erasure.basis
#print axioms Erasure.phase
#print axioms Erasure.idempotent
#print axioms Erasure.compatible
#print axioms Erasure.mirroredRay
#print axioms Erasure.projects
#print axioms Erasure.survives
#print axioms Erasure.cannotMerge
#print axioms Erasure.sharp
