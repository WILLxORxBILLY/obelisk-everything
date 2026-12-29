import Classification
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Extension
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {U : P n → P n} {a b : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D

-- If every old probe stays frozen, exactly the same row is required.
theorem frozen (U : P n → P n) :
    (∀ r x, B r (U x) = B r x) ↔ Same D U id :=
  ⟨fun h x r => h r x,fun h r x => h x r⟩

-- The positive side alone determines every row: a silent probe is the
-- sum of any positive probe and another positive probe.
theorem enough (hit : B a b = true) (x y)
    (e : ∀ z, B a z = true → B z x = B z y) : Row D x y := by
  intro z
  cases g : B a z with
  | true => exact e z g
  | false =>
    have t := e (b +ₒ z) (by rw [Routing.addR,hit,g];rfl)
    rw [Routing.add,Routing.add,e b hit] at t
    cases i : B b y <;> cases j : B z x <;> cases k : B z y <;> simp [i,j,k] at t ⊢

include sym diag
-- No assumption of locality and no constraint on comparisons *between*
-- two silent inputs. Keeping comparisons against the positive side suffices.
theorem completion (hit : B a b = true)
    (given : ∀ y, B a y = true → Row D (U y) (F a y))
    (cross : ∀ y, B a y = true → ∀ x, B (U y) (U x) = B y x) :
    Same D U (T a) := by
  have agrees (y) (h : B a y = true) : Row D (U y) (T a y) := by
    have k := given y h
    rw [turnProfile,ite_eq_left h]
    rw [produceProfile,ite_eq_left h,Activity.comm a y] at k
    exact k
  intro x
  apply enough D hit
  intro z t
  let y := z +ₒ a
  have s : B a y = true := by rw [Routing.addR,t,pairD_self D sym diag]; rfl
  have u : T a y = z := by
    rw [turnProfile,ite_eq_left s,Activity.comm y a]
    unfold y
    rw [Activity.comm z a,Activity.cancel]
  have r := cross y s x
  rw [side D sym (agrees y s)] at r
  exact u ▸ r.trans (Turns.invariant D sym diag a y x).symm

-- More general still: a set of probes determines the whole isometry iff
-- no active direction is silent against that entire set.
def determines (R : P n → Prop) :=
  ∀ c, Activity.Active D c → ∃ y, R y ∧ B c y = true

theorem test_iff (R : P n → Prop) (a : P n) :
    determines D R ↔
      ∀ V, Keeps D V → (∀ y, R y → Row D (V y) (T a y)) → Same D V (T a) := by
  constructor
  · intro good V k agree x
    apply Classical.byContradiction
    intro bad
    have visible := Distance.activeDelta D sym bad
    have t : Activity.Active D (T a (V x +ₒ T a x)) := by
      obtain ⟨z,p⟩ := visible
      exact ⟨T a z,(Turns.invariant D sym diag a _ _).trans p⟩
    obtain ⟨y,i,h⟩ := good _ t
    have step (u v) : B (T a u) v = B u (T a v) := by
      rw [pairD_symm D sym (T a u) v,shift,shift,pairD_symm D sym v u,
        pairD_symm D sym v a,pairD_symm D sym u a]
      cases B a u <;> cases B a v <;> rfl
    rw [step,Routing.add,Turns.invariant D sym diag,← agree y i,k,Bool.xor_self] at h
    contradiction
  · intro h c live
    apply Classical.byContradiction
    intro no
    have q (y) (e : R y) : B c y = false := Bool.eq_false_iff.mpr (fun k => no ⟨y,e,k⟩)
    have k : Keeps D (fun x => T a (T c x)) := by
      intro x y
      rw [Turns.invariant D sym diag,Turns.invariant D sym diag]
    have g := h _ k (fun y e r => by simp only [turnProfile,q y e,Bool.false_eq_true,↓reduceIte])
    obtain ⟨z,u⟩ := live
    have eq := reflects D (show Keeps D (T a) from Turns.invariant D sym diag a)
      (show Row D (T a (T c z)) (T a z) from g z)
    have w := eq z
    rw [turnProfile,ite_eq_left u,Routing.addR,pairD_self D sym diag,pairD_symm D sym z c,u] at w
    contradiction

-- A single witnessed hit suffices if the actor keeps its row and every
-- changed target has a positive comparison with its new value.
theorem one_event (k : Keeps D U) (h : PositiveChange D U)
    (hit : B a b = true) (fixed : Row D (U a) a) (event : Row D (U b) (b +ₒ a)) :
    Same D U (T a) := by
  have ex : B b (U b) = true := by
    rw [event,Routing.addR,pairD_self D sym diag,pairD_symm D sym b a,hit];rfl
  have dir : Row D (delta U b) a := by
    intro r
    rw [delta,Routing.addR,event,Routing.addR]
    cases B r b <;> cases B r a <;> rfl
  have only (y) : B (delta U b) (delta U y) = false := by
    rw [side D sym dir,← side D sym fixed,← transport D k,delta,Routing.add,side D sym fixed,Bool.xor_self]
  have t := Classification.one_direction D sym diag k h ex (fun y _ => only y)
  intro z r
  rw [t,turnProfile,turnProfile,side D sym dir]
  split
  · rw [Routing.addR,Routing.addR,dir]
  · rfl

end Extension
#print axioms Extension.frozen
#print axioms Extension.enough
#print axioms Extension.completion
#print axioms Extension.test_iff
#print axioms Extension.one_event
