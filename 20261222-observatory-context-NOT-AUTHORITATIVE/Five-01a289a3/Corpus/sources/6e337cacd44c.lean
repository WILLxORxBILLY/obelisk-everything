import JointSize

/-! Execute arbitrary finite common instruction strings. The three
transport letters have no prescribed labels and may even coincide. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return
set_option maxHeartbeats 14000000
set_option maxRecDepth 8000
abbrev Key := Fin 3
abbrev Path := List Key
abbrev Send := Key → E
def mark (i : Key) : G := if i = 0 then a else if i = 1 then b else c
def home : Path → G
  | [] => 0
  | i::w => gmul (mark i) (home w)
def actual (m : Machine) (x : X) : Path → X
  | [] => x
  | i::w => (if i = 0 then m.P else if i = 1 then m.Q else m.R) (actual m x w)
def away (t : Bool) (send : Send) : Path → E
  | [] => 0
  | i::w => prod t (send i) (away t send w)

theorem run (m : Machine) (ok : m.Test) (x : X) (w : Path) :
    actual m x w = m.orbit x (home w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [actual,ih,home,mark]
    split
    · exact (m.action ok x _).1
    · split
      · exact (m.action ok x _).2.1
      · exact (m.action ok x _).2.2

theorem same (m : Machine) (ok : m.Test) (x : X) (u v : Path) :
    actual m x u = actual m x v ↔ home u = home v := by
  rw [run m ok,run m ok]
  exact ⟨Machine.faithful16 _ (m.onto ok x) _ _,congrArg _⟩

def spell (g : G) : Path :=
  [[],[1,2],[0,0,0,2],[0,1],[0,0],[0,0,1,2],[0,2],[0,0,0,1],
   [1,0,2],[0],[1],[2],[0,1,2],[0,0,0],[0,0,1],[0,0,2]][g.val]!
theorem reach : ∀ g, home (spell g) = g := by decide +kernel

variable {t : Bool} {send : Send}
def paired (t : Bool) (send : Send) : Rel := fun g x =>
  ∃ w, home w = g ∧ away t send w = x
def Active (t : Bool) (send : Send) := ∃ u v,
  away t send (u++v) ≠ away t send (v++u)

theorem append (t : Bool) (send : Send) (u v : Path) :
    home (u++v) = gmul (home u) (home v) ∧
    away t send (u++v) = prod t (away t send u) (away t send v) := by
  induction u with
  | nil => exact ⟨(unitG _).1.symm,(unitE t _).1.symm⟩
  | cons i w ih => simp only [List.cons_append,home,away,ih.1,ih.2,gmul_assoc,assoc,and_self]

-- Two noncommuting elements already realize all eight classes.
theorem span (t : Bool) (P : E → Prop) (zero : P 0)
    (cl : ∀ x y, P x → P y → P (prod t x y)) {x y : E} (px : P x) (py : P y)
    (ne : prod t x y ≠ prod t y x) : ∀ k, P k := by
  have comm : ∀ t x y, prod t x y ≠ prod t y x →
      prod t (inv t (prod t x y)) (prod t y x) = 2 := by decide +kernel
  have p := cl x y px py
  have q : P 2 := (comm t x y ne) ▸ cl _ _ (cl _ _ (cl _ _ p p) p) (cl _ _ py px)
  have all : ∀ t x y, prod t x y ≠ prod t y x → ∀ k : E,
      k = 0 ∨ k = x ∨ k = y ∨ k = prod t x y ∨ k = 2 ∨
      k = flip t x ∨ k = flip t y ∨ k = flip t (prod t x y) := by decide +kernel
  intro k
  rcases all t x y ne k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact zero
  · exact px
  · exact py
  · exact p
  · exact q
  · exact cl _ _ q px
  · exact cl _ _ q py
  · exact cl _ _ q p

theorem system (act : Active t send) : System t (paired t send) := by
  refine ⟨fun g => ⟨_,spell g,reach _,rfl⟩,?_,?_⟩
  · obtain ⟨u,v,h⟩ := act
    rw [(append _ _ _ _).2,(append _ _ _ _).2] at h
    have cl : ∀ x y, (∃ w, away t send w = x) → (∃ w, away t send w = y) →
        ∃ w, away t send w = prod t x y := by
      rintro _ _ ⟨a,rfl⟩ ⟨b,rfl⟩; exact ⟨_,(append _ _ a b).2⟩
    intro x
    obtain ⟨w,rfl⟩ := span t _ ⟨[],rfl⟩ cl ⟨u,rfl⟩ ⟨v,rfl⟩ h x
    exact ⟨_,w,rfl,rfl⟩
  · rintro _ _ _ _ ⟨u,rfl,rfl⟩ ⟨v,rfl,rfl⟩
    exact ⟨u++v,append _ _ _ _⟩

-- One bit produced by transport, readable on the two-record state.
def Signal (m : Machine) (x : X) (t : Bool) (send : Send) :=
  ∃ test : E → Bool, Reads (actual m x) (fun w => test (away t send w)) ∧
    ∃ u v, test (away t send (u++v)) ≠ test (away t send (v++u))

theorem signal_iff (m : Machine) (ok : m.Test) (x : X) :
    Signal m x t send ↔ Active t send ∧ Shared t (paired t send) := by
  constructor
  · rintro ⟨test,p,u,v,d⟩
    have act : Active t send := ⟨u,v,fun h => d (congrArg test h)⟩
    have h := system act
    refine ⟨act,(observable_iff h).mp ⟨fun g => test (away t send (spell g)),test,?_,?_⟩⟩
    · rintro _ _ ⟨w,rfl,rfl⟩
      exact (fibres _ _).mp p _ _ ((same m ok x _ _).mpr (reach _))
    · have neq : home (v++u) ≠ home (u++v) := fun e =>
        d ((fibres _ _).mp p _ _ ((same m ok x _ _).mpr e.symm))
      have sw : ∀ g k, gmul k g ≠ gmul g k → neg (gmul g k) = gmul k g := by decide +kernel
      have e : neg (home (u++v)) = home (v++u) := by
        rw [(append t send _ _).1,(append t send _ _).1] at neq ⊢
        exact sw _ _ neq
      have sameBit (w) : test (away t send (spell (home w))) = test (away t send w) :=
        (fibres _ _).mp p _ _ ((same m ok x _ _).mpr (reach _))
      exact ⟨home (u++v),by simp only [e,sameBit]; exact Ne.symm d⟩
  · rintro ⟨act,shared⟩
    have h := system act
    have s := (shared_iff h).mp shared
    have p : Reads (actual m x) (away t send) := (fibres _ _).mpr fun w r k =>
      s _ _ _ ⟨w,rfl,rfl⟩ ⟨r,(same m ok x w r).mp k |>.symm,rfl⟩
    obtain ⟨l,r,ne⟩ := act
    refine ⟨fun z => z == away t send (l++r), (fibres _ _).mpr ?_, l,r,?_⟩
    · exact fun a b k => congrArg (fun z => z == away t send (l++r)) ((fibres _ _).mp p _ _ k)
    · simp [Ne.symm ne]

#print axioms run
#print axioms same
#print axioms reach
#print axioms span
#print axioms system
#print axioms signal_iff
end TwistStudy.Memory.Joint
