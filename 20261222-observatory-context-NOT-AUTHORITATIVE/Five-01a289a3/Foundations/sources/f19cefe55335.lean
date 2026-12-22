import FaceSharp

/-! A literal loop. Start after B, then write A B A B A C B.
Both endpoints and both gauge transports return even in arbitrary
word contexts, while the next answer to either fixed field changes. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}
open Return.Control
open Privilege.Rival (projectW)
local notation "rv" => Privilege.Rival.value
attribute [local instance] allW

def loopWord7 : Path := [1,2,0,1,0,1,0]
def looped : Hist 1 := ⟨1,loopWord7 ++ [1],
  (((((((Goes.beginAt (s := 1)).append 0 (by decide)).append 1 (by decide)).append 0
    (by decide)).append 1 (by decide)).append 0 (by decide)).append 2 (by decide)).append 1
      (by decide)⟩

theorem returns (x : Point) : ends rivalMoves x looped = ends rivalMoves x (initial 1) ∧
    live true (initial 1) = (0,2) ∧ live true looped = (2,0) ∧
    (∀ b d, reply (follow d) b looped ≠ reply (follow d) b (initial 1)) ∧
    parity loopWord7 = true ∧ rv loopWord7 = (0,0) := by
  refine ⟨?_,by decide,by decide,by decide,by decide,by decide⟩
  unfold ends rivalMoves
  rw [eval_same,eval_same,eval_same,eval_same]
  exact Prod.ext ((val_eq x _ _).mpr (by decide)) ((val_eq x _ _).mpr (by decide))

theorem literally_twin (x : Point) (b : Bool) :
    edgePlus rivalMoves x b looped = twin (origin rivalMoves x 1 b) := by
  have eq := congrArg Prod.snd (returns x).1
  exact Prod.ext (Prod.ext eq rfl) (by cases b <;> rfl)

theorem all_contexts (J : Join machine x A P c e) (j : Both machine c e) (u v : Path) :
    (∀ y, Joint.actual machine y ((u++loopWord7)++v) = Joint.actual machine y (u++v)) ∧
    P ((u++loopWord7)++v) = P (u++v) ∧
    Equivalent c ((u++loopWord7)++v) (u++v) ∧ Equivalent e ((u++loopWord7)++v) (u++v) := by
  have h (y) : Joint.actual machine y ((u++loopWord7)++v) = Joint.actual machine y (u++v) := by
    rw [val_eq,val_mul,val_mul,val_mul,show rv loopWord7 = WithoutRenaming.e from rfl,
      (WithoutRenaming.group.2 _).2.1]
  exact ⟨h,J.state _ _ (h x),(j x _ _).mp (h x)⟩

def runSides (u : Full) : List Bool → Full
  | [] => u
  | d::l => runSides (push rivalMoves d u) l

def avoids (z u : Full) : Nat → Bool
  | 0 => !(u == z)
  | n+1 => !(u == z) && avoids z (push rivalMoves false u) n &&
      avoids z (push rivalMoves true u) n

theorem safe {z u : Full} {n : Nat} (h : avoids z u n = true)
    (l : List Bool) (a : l.length ≤ n) : runSides u l ≠ z := by
  induction n generalizing l u with
  | zero =>
    have p : l = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst l; simpa [avoids,runSides] using h
  | succ n ih =>
    simp only [avoids,Bool.and_eq_true] at h
    cases l with
    | nil => simpa [runSides] using h.1.1
    | cons d l =>
      simp only [List.length_cons,Nat.succ_le_succ_iff] at a
      cases d
      · exact ih h.1.2 _ a
      · exact ih h.2 _ a

def originB := origin rivalMoves (0,0) 1 true
def requests : List Bool := [false,false,false,false,false,true,false]

theorem seven : runSides originB requests = twin originB ∧ requests.length = 7 ∧
    ∀ l, runSides originB l = twin originB → 7 ≤ l.length := by
  refine ⟨by decide +kernel,rfl,fun l a => ?_⟩
  have k : avoids (twin originB) originB 6 = true := by decide +kernel
  exact Nat.le_of_not_gt (fun e => safe k l (by omega) a)

#print axioms returns
#print axioms literally_twin
#print axioms all_contexts
#print axioms safe
#print axioms seven
end TwistStudy.Memory.React.Formation.Handoff.Meridian
