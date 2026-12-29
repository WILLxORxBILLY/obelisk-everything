import Local
import Universal

/-! Split exactly the two direct products in the fourteen-state reading.
All sixteen states are reached from the same two source leaves. -/
namespace Bonus
open TwoIsForced TwoIsForced.Reading RightTable Tag SeedActors
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 5000

inductive S where
  | ordinary (i : Tag)
  | xy
  | yx
  deriving DecidableEq
open S

def project : S → Tag
  | ordinary i => i
  | xy => t2
  | yx => t3

def make : Tag → Tag → S
  | t0,t1 => xy
  | t1,t0 => yx
  | i,j => ordinary (mul i j)

theorem projected (i j : Tag) : project (make i j) = mul i j := by
  unfold make
  split <;> rfl

def read : Reading where
  S := S
  m s := color (project s)
  op s t := make (project s) (project t)
  m_op s t _ := (congrArg color (projected (project s) (project t))).trans (unpack _ _ _).1
  X := ordinary t0
  Y := ordinary t1
  mX := rfl
  mY := rfl

theorem projection (w : Th) : project (read.say w) = tag w := by
  induction w with
  | x | y => rfl
  | made u v ih jh =>
    change project (make (project (read.say u)) (project (read.say v))) = mul (tag u) (tag v)
    rw [projected,ih,jh]

def rep : S → Th
  | xy => RightTable.rep t2
  | yx => RightTable.rep t3
  | ordinary t2 => .made .x (RightTable.rep t13)
  | ordinary t3 => .made .y (RightTable.rep t12)
  | ordinary i => RightTable.rep i

theorem legal (s : S) : Made (rep s) := by
  cases s with
  | xy => exact RightTable.legal t2
  | yx => exact RightTable.legal t3
  | ordinary i =>
    by_cases x : i = t2
    · subst i
      exact .fire _ _ .x (RightTable.legal t13) (by decide)
    by_cases y : i = t3
    · subst i
      exact .fire _ _ .y (RightTable.legal t12) (by decide)
    have e : rep (ordinary i) = RightTable.rep i := by
      cases i <;> first | rfl | contradiction
    rw [e]
    exact RightTable.legal i

theorem represented (s : S) : read.say (rep s) = s := by
  cases s with
  | xy | yx => rfl
  | ordinary i => cases i <;> rfl

theorem generated : BareReturn.Generated read := fun s => ⟨rep s,legal s,represented s⟩

def states : List S :=
  [xy,yx,ordinary t0,ordinary t1,ordinary t2,ordinary t3,ordinary t4,ordinary t5,
   ordinary t6,ordinary t7,ordinary t8,ordinary t9,ordinary t10,ordinary t11,
   ordinary t12,ordinary t13]

private theorem cover (s : S) : s ∈ states := by
  cases s with
  | xy | yx => decide
  | ordinary i => cases i <;> decide

theorem sixteen : states.length = 16 ∧ states.Nodup ∧ ∀ s : S, s ∈ states :=
  ⟨by decide,by decide,cover⟩

/-- Exhaust the two seeds against every ordered active pair of states. -/
theorem seeds : By read read.X ∧ By read read.Y := by
  let test (a s t : S) := read.m s ≠ read.m t → Origin.second read a s t
  letI : DecidableEq read.S := inferInstanceAs (DecidableEq S)
  have p : ∀ s ∈ states, ∀ t ∈ states, test read.X s t ∧ test read.Y s t := by
    unfold test Origin.second
    decide
  exact ⟨fun s t => (p s (cover s) t (cover t)).1,
    fun s t => (p s (cover s) t (cover t)).2⟩

private theorem leaves (w : Th) : (tag w = t0 ↔ w = .x) ∧ (tag w = t1 ↔ w = .y) := by
  cases w with
  | x | y => simp [tag,fourteen,say]
  | made a b =>
    have e (m : M) (p q : Bool) : pack m p q ≠ t0 ∧ pack m p q ≠ t1 := by
      cases m <;> cases p <;> cases q <;> decide
    change (mul (tag a) (tag b) = t0 ↔ _) ∧ (mul (tag a) (tag b) = t1 ↔ _)
    simp [mul,(e _ _ _).1,(e _ _ _).2]

private theorem direct (i j : Tag) :
    (make i j = xy ↔ i = t0 ∧ j = t1) ∧ (make i j = yx ↔ i = t1 ∧ j = t0) := by
  unfold make
  split
  · simp
  · simp
  · rename_i a b
    exact ⟨⟨fun h => by contradiction,fun p => (a p.1 p.2).elim⟩,
      ⟨fun h => by contradiction,fun p => (b p.1 p.2).elim⟩⟩

/-- The exceptional values are singletons even before restricting to legal trees. -/
theorem exceptional (w : Th) :
    (read.say w = xy ↔ w = .made .x .y) ∧
    (read.say w = yx ↔ w = .made .y .x) := by
  cases w with
  | x | y => simp [say,read]
  | made a b =>
    change (make (project (read.say a)) (project (read.say b)) = xy ↔ _) ∧
      (make (project (read.say a)) (project (read.say b)) = yx ↔ _)
    rw [projection,projection,(direct _ _).1,(direct _ _).2]
    simp only [(leaves a).1,(leaves b).1,(leaves a).2,(leaves b).2,Th.made.injEq,and_self]

#print axioms projected
#print axioms projection
#print axioms legal
#print axioms represented
#print axioms generated
#print axioms sixteen
#print axioms seeds
#print axioms exceptional
end Bonus
