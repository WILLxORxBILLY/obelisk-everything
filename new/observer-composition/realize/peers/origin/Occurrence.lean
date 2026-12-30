import Motion
open Origin
namespace Occurrence

variable {V : Type} (M : Rows V)

-- Every listed action moves its current target.
def Runs (x : V) : List V → Prop
  | [] => True
  | a :: t => M.B x a = true ∧ Runs (turn M a x) t

def Possible (l : List V) := ∃ x, Runs M x l

theorem return_test (a b : V) (ha : a ≠ M.z) (hb : b ≠ M.z) :
    Possible M [a,b,a] ↔ M.B a b = false := by
  constructor
  · rintro ⟨x,h⟩
    simp only [Runs] at h
    obtain ⟨xa,xb,xc,_⟩ := h
    have moved (u v : V) (g : M.B v u = true) : turn M u v = M.add v u := by simp [turn,g]
    rw [moved b (turn M a x) xb] at xc
    rw [M.lin, M.sym b a] at xc
    have g : M.B (turn M a x) a = true := by simp [turn, xa, M.lin, M.alt]
    rw [g] at xc
    simpa using xc
  · intro e
    obtain ⟨u,hu⟩ := Motion.hit M a ha
    obtain ⟨v,hv⟩ := Motion.hit M b hb
    have both : ∃ x, M.B x a = true ∧ M.B x b = true := by
      cases f : M.B u b with
      | true => exact ⟨u,hu,f⟩
      | false =>
        cases g : M.B v a with
        | true => exact ⟨v,g,hv⟩
        | false => exact ⟨M.add u v,by simp [M.lin,hu,g],by simp [M.lin,f,hv]⟩
    obtain ⟨x,xa,xb⟩ := both
    exact ⟨x, by simp [Runs,turn,xa,xb,M.lin,M.alt,e,M.sym b a]⟩

def pairTest (a b : V) := ¬ Possible M [a,b,a]

theorem otherness (a b : V) (ha : a ≠ M.z) (hb : b ≠ M.z) :
    pairTest M a b ↔ M.B a b = true := by
  simp [pairTest,return_test M a b ha hb]

-- A positive appearance can be erased from the F22 state of the target.
theorem double_turn (x a : V) : turn M a (turn M a x) = x := by
  apply M.sep
  intro z
  cases h : M.B x a <;> simp [turn,M.alt,M.lin,h]

def run (x : V) : List V → V
  | [] => x
  | a::t => run (turn M a x) t

theorem no_current_witness (x a : V) (h : M.B x a = true) :
    Runs M x [a,a] ∧ (∀ t, run M x ([a,a] ++ t) = run M x t) ∧
    (∀ t, Runs M x ([a,a] ++ t) ↔ Runs M x t) := by
  have e : M.B (turn M a x) a = true := by simp [turn,M.lin,M.alt,h]
  simp [Runs,run,h,e,double_turn]

-- If two readings on the old target are desired, transport the second probe.
theorem two_readings (x a b : V) :
    Runs M x [a, turn M a b] ↔ M.B x a = true ∧ M.B x b = true := by
  simp [Runs, preserves]

-- A weaker condition than equivariance suffices. A selected actor must be
-- fixed by every turn preserving the set of possible targets.
def Stable (S : V → Prop) (a : V) :=
  ∀ u, (∀ x, S x → S (turn M u x)) → turn M u a = a

def After (S : V → Prop) (a : V) (y : V) :=
  ∃ x, S x ∧ M.B x a = true ∧ turn M a x = y

-- Binary affine closure of a nonempty fibre.
def Flat (S : V → Prop) :=
  ∀ x y z, S x → S y → S z → S (M.add x (M.add y z))

theorem same_answer (S : V → Prop) (hf : Flat M S) (a : V) (hs : Stable M S a)
    (x y : V) (sx : S x) (sy : S y) : M.B x a = M.B y a := by
  have f := hs (M.add x y) (by
    intro z sz
    unfold turn
    split
    · exact hf z x y sz sx sy
    · exact sz)
  have g := (Motion.fixed M _ _).mp f
  rw [M.sym, M.lin] at g
  revert g
  cases M.B x a <;> cases M.B y a <;> decide

-- A turn by an enabled stable choice must preserve the whole state.
-- The outside-mark alternative is explicitly separated.
theorem no_escape (S : V → Prop) (hf : Flat M S) (a : V) (hs : Stable M S a)
    (enabled : ∃ x, S x ∧ M.B x a = true)
    (dual : (∀ x, S x → S (M.add x a)) ∨ S a ∨
      ∃ u, (∀ x, S x → M.B x u = false) ∧ M.B a u = true) :
    (∀ x, S x → M.B x a = true) ∧ After M S a = S := by
  obtain ⟨x,sx,hx⟩ := enabled
  have hit (y) (sy : S y) := (same_answer M S hf a hs y x sy sx).trans hx
  refine ⟨hit,?_⟩
  rcases dual with closed|inside|⟨u,quiet,hu⟩
  · have stays (y) (sy : S y) : S (turn M a y) := by
      simpa [turn,hit y sy] using closed y sy
    funext y
    apply propext
    constructor
    · rintro ⟨z,sz,_,rfl⟩
      exact stays z sz
    · intro sy
      exact ⟨turn M a y,stays y sy,hit _ (stays y sy),double_turn M y a⟩
  · exact False.elim (by simpa [M.alt] using hit a inside)
  · have f := hs u (by
      intro y sy
      rw [(Motion.fixed M _ _).mpr (quiet y sy)]
      exact sy)
    have g := (Motion.fixed M _ _).mp f
    simp [hu] at g

#print axioms return_test
#print axioms otherness
#print axioms no_current_witness
#print axioms two_readings
#print axioms same_answer
#print axioms no_escape
end Occurrence
