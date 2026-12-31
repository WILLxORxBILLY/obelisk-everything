import Live
namespace Live
open OnlyThoseTwo
variable {V W : Type} (F : Frame V) (G : Frame W)
-- Use F on the span of the presented data, and G on its image.
structure Projection where
  f : V → W
  add : ∀ a b, f (F.add a b) = G.add (f a) (f b)
  read : ∀ a b, F.B a b = G.B (f a) (f b)
namespace Projection
variable (P : Projection F G)
def project (s : Port V) : Port W := ⟨P.f s.x,P.f s.y,P.f s.p,P.f s.q⟩
theorem transport (a b : V) :
    P.f (turn F a b) = turn G (P.f a) (P.f b) := by
  unfold turn
  rw [P.read]
  split
  · exact P.add _ _
  · rfl
theorem one (s : Port V) :
    project F G P (next F s) = next G (project F G P s) := by
  simp only [project,next,P.read]
  split <;> simp only [transport]
theorem always (s : Port V) (n : Nat) :
    project F G P (go F s n) = go G (project F G P s) n := by
  induction n with
  | zero => rfl
  | succ n ih => exact (one F G P _).trans (congrArg (next G) ih)
theorem readAll (s : Port V) (n : Nat) (u v : V) :
    F.B u v = G.B (P.f u) (P.f v) ∧
    F.B (go F s n).x (go F s n).q =
    G.B (go G (project F G P s) n).x (go G (project F G P s) n).q := by
  rw [← always]
  exact ⟨P.read _ _,P.read _ _⟩
end Projection

-- Adding the hidden displacement to either or both arguments cannot
-- alter a reading against a local argument. No random law is used.
def move (h u : V) (k : Bool) := if k then F.add u h else u
theorem hidden (h u v : V) (a : F.B h u = false) (b : F.B h v = false)
    (i j : Bool) : F.B (move F h u i) (move F h v j) = F.B u v := by
  have c := (F.symm u h).trans a
  cases i <;> cases j <;>
    simp [move, B_add', F.B_add, F.self, b, c]
#print axioms Projection.always
#print axioms Projection.readAll
#print axioms hidden
end Live
