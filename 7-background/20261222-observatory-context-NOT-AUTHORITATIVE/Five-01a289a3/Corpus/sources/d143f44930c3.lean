import RefResult

/-! Only the final answer to one question is observed. The seven two-write words omit the identity on both quaternion transports. Their responses suffice whenever the question separates a single sign pair. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}

def trial (i : Fin 7) : Path :=
  ([[0,0],[0,1],[1,0],[1,2],[2,1],[2,0],[0,2]] : List Path)[i.val]!

theorem trials : (∀ i, (trial i).length = 2) ∧
    (∀ k (p : E), p ≠ 0 → ∃ i, output k (trial i) = p) ∧
    (∀ k i, output k (trial i) ≠ 0) ∧
    ∀ k i j, output k (trial i) = output k (trial j) → i = j := by decide +kernel

theorem multiply (k : Bool) (u v : Path) :
    output k (u++v) = H (output k u) (output k v) := by
  unfold output
  rw [(Joint.append true (wired false) _ _).1,section_law.2.2.2.2.2]

def rep (a : E) := spell (Joint.sec a)

theorem represented (k : Bool) (a : E) : output k (rep a) = a := by
  unfold output rep; rw [reach,section_law.2.1]

def seesSign {B : Type} (b : E → B) := ∃ a, b a ≠ b (flip true a)

/-- If two columns agree away from the identity, the missing comparison follows
by walking backwards round the two- or four-cycle. -/
theorem fill {B : Type} {b : E → B} {x y : E}
    (h : ∀ p, p ≠ 0 → b (H p x) = b (H p y)) : b x = b y := by
  by_cases eq : x = y
  · rw [eq]
  let d := H y (inv true x)
  have link : ∀ x y : E, x ≠ y → let p := H y (inv true x)
      p ≠ 0 ∧ H p x = y ∧ (H p y = x ∨
       (H p p ≠ 0 ∧ inv true p ≠ 0 ∧ H (H p p) x = H p y ∧
       H (inv true p) x = H (H p p) y ∧ H (inv true p) y = x)) := by decide +kernel
  obtain ⟨n,m,t⟩ := link x y eq
  have e := h d n
  rw [m] at e
  rcases t with a | ⟨n',n'',i,j,l⟩
  · rw [a] at e; exact e.symm
  · have g := h (H d d) n'
    have s := h (inv true d) n''
    rw [i] at g; rw [j,l] at s
    exact (e.trans (g.trans s)).symm

theorem separate {B : Type} {b : E → B} {x y : E} (z : seesSign b)
    (h : ∀ p, p ≠ 0 → b (H p x) = b (H p y)) : x = y := by
  have all (p : E) : b (H p x) = b (H p y) := by
    by_cases e : p = 0
    · rw [e]; unfold H; rw [(unitE true _).1,(unitE true _).1]; exact fill h
    exact h p e
  obtain ⟨a,ne⟩ := z
  apply Classical.byContradiction
  intro n
  have link : ∀ x y a : E, x ≠ y → let p := H a (inv true x)
      H p x = a ∧ (H p y = flip true a ∨
      (let q := H (H p y) (inv true x)
       H q x = H p y ∧ H q y = flip true a)) := by decide +kernel
  obtain ⟨i,j⟩ := link x y a n
  have e := all (H a (inv true x))
  rw [i] at e
  apply ne
  rcases j with d | ⟨l,r⟩
  · rwa [d] at e
  · have p := all (H (H (H a (inv true x)) y) (inv true x))
    rw [l,r] at p; exact e.trans p

def profile {B : Type} (k : Bool) (b : E → B) (w : Path) :=
  fun i => b (output k (trial i ++ w))

theorem profile_iff {B : Type} {b : E → B} (z : seesSign b) :
    profile k b u = profile k b v ↔ output k u = output k v := by
  constructor
  · intro e
    apply separate z
    intro p n
    obtain ⟨i,rfl⟩ := trials.2.1 k p n
    simpa only [profile,multiply] using congrFun e i
  · intro e
    funext i; unfold profile; rw [multiply,multiply,e]

theorem sign_iff {B : Type} (k : Bool) (b : E → B) :
    Recovers (profile k b) (output k) ↔ seesSign b := by
  refine ⟨fun h => ?_,fun t => criterion.mpr fun _ _ e => (profile_iff t).mp e⟩
  apply Classical.byContradiction
  intro n
  have e : profile k b (rep 0) = profile k b (rep 2) := by
    funext i
    unfold profile; rw [multiply,multiply,represented,represented]
    rw [show ∀ p : E, H p 2 = flip true (H p 0) by decide]
    exact Classical.byContradiction (fun ne => n ⟨_,ne⟩)
  have eq := criterion.mp h _ _ e
  rw [represented,represented] at eq
  contradiction

#print axioms trials
#print axioms multiply
#print axioms represented
#print axioms fill
#print axioms separate
#print axioms profile_iff
#print axioms sign_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
