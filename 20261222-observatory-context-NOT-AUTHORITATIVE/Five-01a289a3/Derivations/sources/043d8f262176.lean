import SourcePhase

/-! For arbitrary implementations, repeating preparations along a surjection leaves every recovery decision unchanged. Closed copies also preserve every later output. The sharp cost on the strict cycles is four states to emit commands alone, sixteen for one transport and the commands. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {X Y Z : Type} {r : Rule} {s : Key}

theorem duplicate (p : X → Y) (onto : ∀ y, ∃ x, p x = y) (read : Y → Z)
    {T : Type} (target : Y → T) :
    Recovers (fun x => read (p x)) (fun x => target (p x)) ↔ Recovers read target := by
  rw [criterion,criterion]
  constructor
  · intro a u v e
    obtain ⟨i,rfl⟩ := onto u
    obtain ⟨j,rfl⟩ := onto v
    exact a i j e
  · exact fun a i j => a (p i) (p j)

def runClosed (f : X → X) (x : X) : Nat → X
  | 0 => x
  | n+1 => f (runClosed f x n)

/-- No external input or exchange between copies. Each copy can compute a
different output at each iteration, even for a state-dependent rule. -/
theorem synchronized (f : X → X) (l : X → Y) (v : X → Z) (x : X) (n : Nat) :
    let pairStep := fun w : X × X => (f w.1,f w.2)
    let w := runClosed pairStep (x,x) n
    (l w.1,v w.2) = (l (runClosed f x n),v (runClosed f x n)) := by
  have eq : runClosed (fun w : X × X => (f w.1,f w.2)) (x,x) n =
      (runClosed f x n,runClosed f x n) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [runClosed,ih]; rfl
  dsimp only
  rw [eq]

def Generates (y : Nat → Y) (out : Nat → Key) :=
  ∃ act : Y → Key × Y, ∀ n, act (y n) = (out n,y (n+1))

theorem generator (y : Nat → Y) (out : Nat → Key) :
    Generates y out ↔ ∀ i j, y i = y j → out i = out j ∧ y (i+1) = y (j+1) := by
  classical
  constructor
  · rintro ⟨a,h⟩ i j d
    have k := h i
    rw [d,h] at k
    exact ⟨congrArg Prod.fst k.symm,congrArg Prod.snd k.symm⟩
  · intro h
    let pick (v : Y) := if p : ∃ i, y i = v then Classical.choose p else 0
    refine ⟨fun v => (out (pick v),y (pick v+1)),fun n => ?_⟩
    have d : y (pick (y n)) = y n := by
      have p : ∃ i, y i = y n := ⟨n,rfl⟩
      simp only [pick,dite_eq_left p]
      exact Classical.choose_spec p
    exact Prod.ext (h _ _ d).1 (h _ _ d).2

theorem next_point (r : Rule) (s : Key) (n : Nat) :
    point r s (n+1) = gmul (mark (emits r s n)) (point r s n) := rfl

theorem four (c : Covers r s) (h : Local r s) :
    Generates (fun n => stage r (point r s n)) (emits r s) ∧
    ∀ m (y : Nat → Fin m), Generates y (emits r s) → 4 ≤ m := by
  constructor
  · apply (generator _ _).mpr
    intro i j e
    have q := (quotient c h i j).1.mp e
    exact ⟨congrFun q 0,(quotient c h _ _).1.mpr (funext fun t =>
      by simpa only [later,Nat.add_assoc] using congrFun q (1+t))⟩
  · intro m y a
    apply (minimum c h m).mp
    refine ⟨y,criterion.mpr ?_⟩
    intro i j e
    funext t
    have eq : y (i+t) = y (j+t) := by
      induction t with
      | zero => exact e
      | succ t ih => exact ((generator _ _).mp a _ _ ih).2
    exact ((generator _ _).mp a _ _ eq).1

theorem with_transport (c : Covers r s) (h : Local r s) (k : Bool)
    (y : Nat → Y) (reported : Recovers y (fun n => project k (point r s n))) :
    Generates y (emits r s) → Recovers y (point r s) := by
  intro a
  apply criterion.mpr
  intro i j e
  exact ((neither c h k).2 i j (criterion.mp reported i j e)).mp
    (((generator _ _).mp a i j e).1)

def privateState (k : Bool) (g : G) := (project k g,phase g)

theorem private_exact (k : Bool) (g t : G) : privateState k g = privateState k t ↔ g = t := by
  revert k g t
  decide +kernel

theorem local_copies (c : Covers r s) (h : Local r s) (k : Bool) :
    ¬Generates (fun n => project k (point r s n)) (emits r s) ∧
    Generates (fun n => privateState k (point r s n)) (emits r s) ∧
    ∀ m (y : Nat → Fin m), Recovers y (fun n => project k (point r s n)) →
      Generates y (emits r s) → 16 ≤ m := by
  refine ⟨fun a => (neither c h k).1
    (criterion.mpr fun i j e => ((generator _ _).mp a i j e).1),?_,?_⟩
  · apply (generator _ _).mpr
    intro i j e
    have f := (private_exact _ _ _).mp e
    have t := criterion.mp h i j f
    refine ⟨t,congrArg (privateState k) ?_⟩
    rw [next_point,next_point,t,f]
  · intro m y reported a
    exact (count (n := m) (t := point r s) (point r s) (fun _ _ => Iff.rfl) c).mp
      ⟨y,with_transport c h k y reported a⟩

#print axioms duplicate
#print axioms synchronized
#print axioms generator
#print axioms next_point
#print axioms four
#print axioms with_transport
#print axioms private_exact
#print axioms local_copies
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
