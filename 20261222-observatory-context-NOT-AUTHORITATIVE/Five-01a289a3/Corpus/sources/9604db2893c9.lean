import JointBit

/-! A short list of local square tests. In a failed joint realization
we construct a return loop whose transport is the independent sign. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Joint
set_option maxHeartbeats 30000000
set_option maxRecDepth 8000
variable {t : Bool} {s : Send} {c : Kit}

def sq (t : Bool) (x : E) := prod t x x
def sample : List Path := [[0],[1],[2],[0,1],[0,2],[1,2]]
theorem sample_return : ∀ w ∈ sample, gmul (home w) (home w) = z := by
  simp only [sample,List.mem_cons,List.not_mem_nil,or_false]
  intro w h; rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem square_screen : ∀ t x y z,
    (sample.all (fun w => sq t (away t (triple x y z) w) == 2)) →
    number t (triple x y z) = 7 := by decide +kernel

theorem square_collision (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c) :
    ∃ u v, gmul (home u) (home u) = gmul (home v) (home v) ∧
      sq t (away t s u) ≠ sq t (away t s v) := by
  obtain ⟨_,w,_,e⟩ := (system ((sensitive p).mp a)).right 1
  have two : sq t (away t s w) = 2 := by
    rw [e]; exact (by decide : ∀ b, sq b 1 = 2) t
  rcases (by decide : ∀ g, gmul g g = 0 ∨ gmul g g = z) (home w) with h|h
  · exact ⟨w,[],h,by rw [two,away]; exact (by decide : ∀ b, (2:E) ≠ sq b 0) t⟩
  · apply Classical.byContradiction; intro no
    have all : sample.all (fun v => sq t (away t s v) == 2) := by
      apply List.all_eq_true.mpr
      intro v hv
      apply beq_iff_eq.mpr
      exact Classical.byContradiction fun d =>
        no ⟨v,w,(sample_return v hv).trans h.symm,fun r => d (r.trans two)⟩
    apply bad; apply (seven_iff p).mp
    rw [observed p]
    rw [tab s] at all ⊢
    exact square_screen _ _ _ _ all

def twice (w : Path) := w ++ w
def six (w : Path) := twice w ++ (twice w ++ twice w)
def loopWord (u v : Path) := six u ++ six v

theorem powers (t : Bool) (s : Send) (w : Path) :
    home (six w) = gmul (home w) (home w) ∧ away t s (six w) = sq t (away t s w) := by
  have hG : ∀ g, gmul (gmul g g) (gmul (gmul g g) (gmul g g)) = gmul g g := by decide
  have hE : ∀ t x, prod t (prod t x x) (prod t (prod t x x) (prod t x x)) = sq t x := by decide
  simp only [six,twice,(Joint.append t s _ _).1,(Joint.append t s _ _).2,hG,hE,and_self]

theorem loop_exists (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c) :
    ∃ u v, home (loopWord u v) = 0 ∧ away t s (loopWord u v) = 2 := by
  obtain ⟨u,v,r,d⟩ := square_collision p a bad
  refine ⟨u,v,?_⟩
  rw [loopWord,(Joint.append t s _ _).1,(Joint.append t s _ _).2,
    (powers t s u).1,(powers t s v).1,(powers t s u).2,(powers t s v).2,r]
  exact ⟨(by decide : ∀ g, gmul (gmul g g) (gmul g g) = 0) _,
    (by decide +kernel : ∀ b x y, sq b x ≠ sq b y → prod b (sq b x) (sq b y) = 2) _ _ _ d⟩

#print axioms square_screen
#print axioms square_collision
#print axioms powers
#print axioms loop_exists
end TwistStudy.Memory.Auxiliary
