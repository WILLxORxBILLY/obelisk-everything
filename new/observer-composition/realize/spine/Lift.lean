import Selector

/- Fixed executor. Unary events include continuations. The semantic
   carrier may be syntax itself. Current obligations can be partial. -/
namespace Lift
open Launch
set_option autoImplicit false
variable {X U B Q E O : Type}

structure Ops (U B S : Type) where
  step : U → S → S
  join : B → S → S → S

inductive Tree (X U B : Type) where
  | atom : X → Tree X U B
  | step : U → Tree X U B → Tree X U B
  | join : B → Tree X U B → Tree X U B → Tree X U B

def eval (A : Ops U B Q) (g : X → Q) : Tree X U B → Q
  | .atom x => g x
  | .step a t => A.step a (eval A g t)
  | .join a l r => A.join a (eval A g l) (eval A g r)

variable (A : Ops U B Q) (D : Ops U B E)
variable (g : X → Q) (read : X → Nat → Bool)
variable (allowed : X → E → Prop) (goal : Q → E → Prop)

def Operates : Prop :=
  ∃ t : Plan E, (∀ x, allowed x (run (read x) t)) ∧
    ∀ w, goal (eval A g w) (eval D (fun x => run (read x) t) w)

structure Stable (R : Q → E → Prop) : Prop where
  sound : ∀ q e, R q e → goal q e
  step : ∀ a q e, R q e → R (A.step a q) (D.step a e)
  join : ∀ a q r e f, R q e → R r f → R (A.join a q r) (D.join a e f)

def cell (R : Q → E → Prop) (x : X) (e : E) := allowed x e ∧ R (g x) e

theorem preserved {R : Q → E → Prop} (h : Stable A D goal R) (l : X → E)
    (i : ∀ x, R (g x) (l x)) (w : Tree X U B) : R (eval A g w) (eval D l w) := by
  induction w with
  | atom x => exact i x
  | step a w hw => exact h.step a _ _ hw
  | join a v w hv hw => exact h.join a _ _ _ _ hv hw

theorem realization :
    Operates A D g read allowed goal ↔
    ∃ R, Stable A D goal R ∧ ¬ Obstruction read (cell g allowed R) := by
  constructor
  · rintro ⟨t,permit,correct⟩
    let l := fun x => run (read x) t
    let R := fun q e => ∃ w, eval A g w = q ∧ eval D l w = e
    refine ⟨R,⟨?_,?_,?_⟩,(finite_selector ..).mp ?_⟩
    · rintro _ _ ⟨w,rfl,rfl⟩
      exact correct w
    · rintro a _ _ ⟨w,rfl,rfl⟩
      exact ⟨.step a w,rfl,rfl⟩
    · rintro a _ _ _ _ ⟨v,rfl,rfl⟩ ⟨w,rfl,rfl⟩
      exact ⟨.join a v w,rfl,rfl⟩
    · exact ⟨t,fun x _ => ⟨permit x,.atom x,rfl,rfl⟩⟩
  · rintro ⟨R,h,k⟩
    obtain ⟨t,b⟩ := (finite_selector ..).mpr k
    exact ⟨t,fun x => (b x trivial).1,fun w => h.sound _ _
      (preserved A D g goal h (fun x => run (read x) t) (fun x => (b x trivial).2) w)⟩

-- Exact observable case. Semantics separated by contexts.
inductive Hole (U B Q : Type) where
  | here : Hole U B Q
  | step : U → Hole U B Q → Hole U B Q
  | left : B → Hole U B Q → Q → Hole U B Q
  | right : B → Q → Hole U B Q → Hole U B Q

def plug (q : Q) : Hole U B Q → Q
  | .here => q
  | .step a k => A.step a (plug q k)
  | .left a k s => A.join a (plug q k) s
  | .right a s k => A.join a s (plug q k)

variable (v : Q → O) (emit : E → O)
def Complete (R : Q → E → Prop) := ∀ q, ∃ e, R q e
def Separated := ∀ q r, (∀ k, v (plug A q k) = v (plug A r k)) → q = r
def Unique (R : Q → E → Prop) := ∀ q r e, R q e → R r e → q = r

theorem single {R : Q → E → Prop}
    (h : Stable A D (fun q e => v q = emit e) R)
    (live : Complete R) (sep : Separated A v) : Unique R := by
  intro q r e p z
  apply sep
  intro k
  have common : ∃ f, R (plug A q k) f ∧ R (plug A r k) f := by
    induction k with
    | here => exact ⟨e,p,z⟩
    | step a k ih =>
      obtain ⟨f,i,j⟩ := ih
      exact ⟨D.step a f,h.step a _ _ i,h.step a _ _ j⟩
    | left a k s ih =>
      obtain ⟨u,t⟩ := live s
      obtain ⟨f,i,j⟩ := ih
      exact ⟨D.join a f u,h.join a _ _ _ _ i t,h.join a _ _ _ _ j t⟩
    | right a s k ih =>
      obtain ⟨u,t⟩ := live s
      obtain ⟨f,i,j⟩ := ih
      exact ⟨D.join a u f,h.join a _ _ _ _ t i,h.join a _ _ _ _ t j⟩
  obtain ⟨f,i,j⟩ := common
  exact (h.sound _ _ i).trans (h.sound _ _ j).symm

-- This graph represents a map from a closed part onto the quotient.
theorem division (live : ∀ q, ∃ w, eval A g w = q) (sep : Separated A v) :
    Operates A D g read allowed (fun q e => v q = emit e) ↔
    ∃ R, Stable A D (fun q e => v q = emit e) R ∧ Complete R ∧
      Unique R ∧ ¬ Obstruction read (cell g allowed R) := by
  rw [realization]
  constructor
  · rintro ⟨R,h,n⟩
    obtain ⟨t,b⟩ := (finite_selector ..).mpr n
    have all : Complete R := by
      intro q
      obtain ⟨w,rfl⟩ := live q
      exact ⟨_,preserved A D g _ h (fun x => run (read x) t)
        (fun x => (b x trivial).2) w⟩
    exact ⟨R,h,all,single A D v emit h all sep,n⟩
  · rintro ⟨R,h,_,_,n⟩
    exact ⟨R,h,n⟩
end Lift
#print axioms Lift.preserved
#print axioms Lift.realization
#print axioms Lift.single
#print axioms Lift.division
