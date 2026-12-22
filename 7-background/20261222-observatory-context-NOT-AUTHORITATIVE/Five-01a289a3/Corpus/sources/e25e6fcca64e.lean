import Obelisk.Recovery
import Std

namespace ReturnTest
open Obelisk
set_option autoImplicit false

def Recovers {A R T : Type} (r : A → R) (t : A → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x, x, rfl⟩ = t x

variable {X Q C M : Type}
def run (f : C → X → X) (x : X) (l : List C) := l.foldl (fun y c => f c y) x

theorem stable_iff (q : X → Q) (f : C → X → X) :
    (∀ c, Recovers q (fun x => q (f c x))) ↔
    Recovers q (fun x l => q (run f x l)) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    funext l
    induction l generalizing x y with
    | nil => exact e
    | cons c l ih =>
      exact ih (f c x) (f c y)
        ((recovery_iff_constant_on_fibres q (fun a => q (f c a))).mp (h c) x y e)
  · intro same c
    rw [Recovers, recovery_iff_constant_on_fibres]
    intro x y e
    exact congrFun (same x y e) [c]

-- Minimal refinement by agreement on all possible future observations.
theorem repair (q : X → Q) (f : C → X → X) (m : X → M) :
    Recovers (fun x => (q x,m x)) (fun x l => q (run f x l)) ↔
    ∀ x y, q x = q y → m x = m y → ∀ l, q (run f x l) = q (run f y l) := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e d
    exact congrFun (h x y (Prod.ext e d))
  · intro h x y e
    exact funext (h x y (Prod.mk.inj e).1 (Prod.mk.inj e).2)

-- Four explicit binary coordinates.
abbrev V := Bool × Bool × Bool × Bool
def zero : V := (false,false,false,false)
def add (v w : V) : V :=
  (v.1 ^^ w.1,v.2.1 ^^ w.2.1,v.2.2.1 ^^ w.2.2.1,v.2.2.2 ^^ w.2.2.2)
def dot (v w : V) : Bool :=
  (v.1 && w.1) ^^ (v.2.1 && w.2.1) ^^ (v.2.2.1 && w.2.2.1) ^^ (v.2.2.2 && w.2.2.2)
def J (v : V) : V := (v.2.1,v.1,v.2.2.2,v.2.2.1)

theorem unit (v : V) : add v zero = v ∧ add zero v = v := by simp [add,zero]
theorem cancel (v w : V) : add (add v w) w = v := by simp [add]
theorem sym (v w : V) : dot v w = dot w v := by simp only [dot, Bool.and_comm]
theorem distribute (v w z : V) : dot (add v w) z = (dot v z ^^ dot w z) := by
  simp only [add,dot]
  simp only [Bool.and_xor_distrib_right,Bool.xor_assoc,Bool.xor_left_comm]
theorem vanish (v : V) : dot (J v) v = false := by
  simp only [J,dot]
  simp only [Bool.and_comm,Bool.xor_self,Bool.false_xor]
theorem paired (v w : V) : dot (J v) w = dot (J w) v := by
  simp only [J,dot]
  simp only [Bool.and_comm,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]

abbrev State := Bool × V × V
def B (x y : State) : Bool := x.1 ^^ y.1 ^^ dot x.2.1 y.2.2 ^^ dot y.2.1 x.2.2
def q (x : State) := (x.1,x.2.1)
def F (w : V) (x : State) : State :=
  (!(x.1 ^^ dot x.2.1 w),x.2.1,add x.2.2 w)
def G (x : State) : State := (!x.1,add x.2.1 (J x.2.2),x.2.2)
def legal (f : State → State) :=
  (∀ x, f (f x) = x) ∧ (∀ x, B x (f x) = true) ∧ (∀ x y, B (f x) (f y) = B x y)

theorem F_legal (w : V) : legal (F w) := by
  refine ⟨?_,?_,?_⟩
  · intro x
    simp [F,cancel]
  · intro x
    simp only [B,F]
    rw [sym x.2.1 (add _ _), distribute, sym x.2.2 x.2.1, sym w x.2.1]
    generalize x.1 = b, dot x.2.1 w = p, dot x.2.1 x.2.2 = q
    cases b <;> cases p <;> cases q <;> rfl
  · intro x y
    simp only [B,F]
    rw [sym x.2.1 (add _ _), sym y.2.1 (add _ _), distribute,distribute,
        sym y.2.2 x.2.1, sym x.2.2 y.2.1, sym w x.2.1, sym w y.2.1]
    generalize x.1 = b, y.1 = c, dot x.2.1 w = p, dot y.2.1 w = q, dot x.2.1 y.2.2 = r, dot y.2.1 x.2.2 = s
    cases b <;> cases c <;> cases p <;> cases q <;> cases r <;> cases s <;> rfl

theorem G_legal : legal G := by
  refine ⟨?_,?_,?_⟩
  · intro x
    simp [G,cancel]
  · intro x
    simp only [B,G,distribute,vanish]
    simp
  · intro x y
    simp only [B,G,distribute]
    rw [paired x.2.2 y.2.2]
    generalize x.1 = b, y.1 = c, dot (J y.2.2) x.2.2 = p, dot x.2.1 y.2.2 = r, dot y.2.1 x.2.2 = s
    cases b <;> cases c <;> cases p <;> cases r <;> cases s <;> rfl

def origin : State := (false,zero,zero)
def backAt (v : V) := F zero (F v origin)
def transcript (v : V) := (q origin, q (F v origin), q (backAt v))
theorem returned (v : V) : backAt v = (false,zero,v) := by
  simp [backAt,origin,F,dot,zero,add]
theorem same (v : V) : transcript v = ((false,zero),(true,zero),(false,zero)) := by
  simp [transcript,returned,q,F,origin,zero,dot]
theorem reveal (v : V) : q (G (backAt v)) = (true,J v) := by
  rw [returned]
  exact Prod.ext rfl (unit _).2

theorem exact_cost (m : V → M) :
    Recovers (fun v => (transcript v,m v)) (fun v => q (G (backAt v))) ↔
    ∀ v w, m v = m w → v = w := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro h v w e
    have a := h v w (by simp [same,e])
    rw [reveal,reveal] at a
    exact congrArg J (Prod.mk.inj a).2
  · intro h v w e
    rw [h v w (Prod.mk.inj e).2]

theorem never (v w : V) (l : List V) :
    q (run F (backAt v) l) = q (run F (backAt w) l) := by
  have h : ∀ c, Recovers q (fun x => q (F c x)) := by
    intro c
    rw [Recovers, recovery_iff_constant_on_fibres]
    intro x y e
    obtain ⟨a,b⟩ := Prod.mk.inj e
    simp [q,F,a,b]
  exact congrFun ((recovery_iff_constant_on_fibres q (fun x l => q (run F x l))).mp
    ((stable_iff q F).mp h) (backAt v) (backAt w) (by rw [returned,returned]; rfl)) l


#print axioms stable_iff
#print axioms repair
#print axioms F_legal
#print axioms G_legal
#print axioms exact_cost
#print axioms never

theorem allPast (v : V) :
    (B origin (F v origin), B (F v origin) (backAt v), B origin (backAt v)) =
    (true,true,false) := by
  have e := (F_legal zero).2.1 (F v origin)
  exact Prod.ext ((F_legal v).2.1 origin)
    (Prod.ext e (by simp [returned,B,origin,dot,zero]))

theorem after_as_probe (x p : State) : B (G x) p = B x (G p) := by
  have h := G_legal.2.2 x (G p)
  rw [G_legal.1 p] at h
  exact h

theorem full_profiles (x y : State) (h : ∀ p, B x p = B y p) (p : State) :
    B (G x) p = B (G y) p := by
  rw [after_as_probe,after_as_probe,h]

end ReturnTest
#print axioms ReturnTest.same
#print axioms ReturnTest.allPast
#print axioms ReturnTest.reveal
#print axioms ReturnTest.full_profiles

namespace Twin
open Obelisk
set_option autoImplicit false

variable {X : Type}
noncomputable def flip (x y : X) (z : X) : X := by
  classical
  exact if z = x then y else if z = y then x else z

theorem row_fixed (B : X → X → Bool) (x y : X) (h : B x = B y) (z : X) :
    B (flip x y z) = B z := by
  unfold flip
  split
  · subst z; exact h.symm
  · split
    · subst z; exact h
    · rfl

theorem flip_symmetry (B : X → X → Bool) (sym : ∀ x y, B x y = B y x)
    (x y : X) (h : B x = B y) (z w : X) :
    B (flip x y z) (flip x y w) = B z w := by
  rw [row_fixed B x y h z, sym z _, row_fixed B x y h w, sym w z]

theorem no_split (B : X → X → Bool) (f : X → X)
    (natural : ∀ x y, B x = B y → ∀ z, f (flip x y z) = flip x y (f z)) :
    ∃ d : {r // ∃ x, B x = r} → (X → Bool), ∀ x, d ⟨B x,x,rfl⟩ = B (f x) := by
  apply (recovery_iff_constant_on_fibres B (fun x => B (f x))).mpr
  intro x y h
  have e := natural x y h x
  have a : flip x y x = y := by simp [flip]
  rw [a] at e
  rw [e,row_fixed B x y h]

-- Two equal rows A and A', two distinct rows C and D.
inductive Name where | a | twin | c | d deriving DecidableEq
open Name
def label : Name → Nat
  | a | twin => 0
  | c => 1
  | d => 2
def table (x y : Name) := label x != label y
def f : Name → Name
  | a => c
  | c => a
  | twin => d
  | d => twin
def g : Name → Name
  | a => d
  | d => a
  | twin => c
  | c => twin

theorem moves (x : Name) : f (f x) = x ∧ g (g x) = x ∧
    table x (f x) = true ∧ table x (g x) = true := by cases x <;> decide

theorem collision : table (f (f a)) = table (g (f a)) ∧
    table (f (f (f a))) c ≠ table (f (g (f a))) c := by
  exact ⟨rfl,by decide⟩

theorem one_bit (m : Bool → Bool) :
    ReturnTest.Recovers
      (fun t : Bool => (table (if t then twin else a), m t))
      (fun t => table (f (if t then twin else a)) c) ↔ m false ≠ m true := by
  rw [ReturnTest.Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro same e
    have bad := same false true (Prod.ext rfl e)
    exact Bool.false_ne_true bad
  · intro sep x y e
    have w : m x = m y := (Prod.mk.inj e).2
    cases x <;> cases y
    · rfl
    · exact False.elim (sep w)
    · exact False.elim (sep w.symm)
    · rfl
end Twin
#print axioms Twin.no_split
#print axioms Twin.flip_symmetry
#print axioms Twin.collision
#print axioms Twin.moves
#print axioms Twin.one_bit
