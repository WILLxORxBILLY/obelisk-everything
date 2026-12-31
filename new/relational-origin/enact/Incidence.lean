import OnlyThoseTwo

/- D records ACTUAL directed encounters over a whole run. Repeated acts are
   collapsed here, and only here. Live is the union of the retained stock.
   The product is used only where D holds. -/
namespace Incidence
variable {V : Type}
structure Run (V : Type) where
  B : V → V → Bool
  diag : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  make : V → V → V
  live : V → Prop
  D : V → V → Prop
  sound : ∀ {x y}, D x y → B x y = true
  real : ∀ {x y}, D x y → live x ∧ live y ∧ live (make x y)
  add : ∀ {x y}, D x y → ∀ w, B w (make x y) = (B w x ^^ B w y)

namespace Run
variable (R : Run V)
def link (x y : V) := R.D x y ∨ R.D y x
inductive Path : V → V → Prop where
  | refl (x) : Path x x
  | step {x y z} : Path x y → R.link y z → Path x z

def Total := ∀ {x y}, R.live x → R.live y → R.B x y = true → R.D x y
def Joined := ∀ {x y}, R.live x → R.live y → R.B x y = true → R.Path x y

-- For an incidence to one input, oblige w as first maker with the
-- complementary endpoint. In the silent case it is the actual output.
def Mate (w other z : V) := if R.B w other then R.D w other else R.D w z
def Return := ∀ {x y}, R.D x y → ∀ w,
  (R.link w x → R.Mate w y (R.make x y)) ∧
  (R.link w y → R.Mate w x (R.make x y))

theorem positive {x y} (p : R.link x y) : R.B x y = true := by
  rcases p with h|h
  · exact R.sound h
  · rw [R.sym]; exact R.sound h

theorem starts {x y} (p : R.link x y) : R.live x := by
  rcases p with h|h
  · exact (R.real h).1
  · exact (R.real h).2.1

theorem needed (all : R.Total) : R.Return := by
  intro x y p w
  obtain ⟨hx,hy,hz⟩ := R.real p
  constructor
  · intro t
    unfold Mate
    split
    · exact all (R.starts t) hy (by assumption)
    · apply all (R.starts t) hz
      rw [R.add p,R.positive t]
      cases h : R.B w y <;> simp_all
  · intro t
    unfold Mate
    split
    · exact all (R.starts t) hx (by assumption)
    · apply all (R.starts t) hz
      rw [R.add p,R.positive t]
      cases h : R.B w x <;> simp_all

theorem both (ret : R.Return) {x y} (p : R.D x y) :
    R.D x (R.make x y) ∧ R.D y (R.make x y) := by
  have a := (ret p x).2 (.inl p)
  have b := (ret p y).1 (.inr p)
  simpa [Mate,R.diag] using And.intro a b

theorem reverse (ret : R.Return) {x y} (p : R.D x y) : R.D y x := by
  obtain ⟨a,b⟩ := R.both ret p
  have m := (ret a y).2 (.inl b)
  have e : R.B y x = true := R.positive (.inr p)
  simpa [Mate,e] using m

theorem oriented (ret : R.Return) {x y} (p : R.link x y) : R.D x y :=
  p.elim id (R.reverse ret)

-- Every nontrivial connected pair is at distance one or two.
theorem short (ret : R.Return) {x y} (q : R.Path x y) :
    x = y ∨ R.D x y ∨ ∃ t, R.D x t ∧ R.D t y := by
  induction q with
  | refl => exact .inl rfl
  | @step a b _ edge ih =>
    have ab := R.oriented ret edge
    rcases ih with rfl|xa|⟨t,xt,ta⟩
    · exact .inr (.inl ab)
    · exact .inr (.inr ⟨a,xa,ab⟩)
    · have m := (ret ta x).1 (.inl xt)
      have n := (ret ta b).2 (.inr ab)
      unfold Mate at m n
      split at m
      · exact .inr (.inr ⟨a,m,ab⟩)
      · split at n
        · exact .inr (.inr ⟨t,xt,R.reverse ret n⟩)
        · exact .inr (.inr ⟨_,m,R.reverse ret n⟩)

theorem within (ret : R.Return) {x y} (q : R.Path x y) (hit : R.B x y = true) :
    R.D x y := by
  rcases R.short ret q with h|h|⟨t,xt,ty⟩
  · rw [h,R.diag] at hit; contradiction
  · exact h
  · simpa [Mate,hit] using (ret ty x).1 (.inl xt)

theorem exactCriterion : R.Total ↔ R.Joined ∧ R.Return := by
  constructor
  · intro all
    exact ⟨fun hx hy h => .step (.refl _) (.inl (all hx hy h)), R.needed all⟩
  · rintro ⟨joined,ret⟩ x y hx hy h
    exact R.within ret (joined hx hy h) h

end Run

-- Actual Lincoln terms, on the unchanged upstream frame.
open OnlyThoseTwo Thing
def terms {M : Type} (F : Frame M) (L : Thing M → Prop) (A : Thing M → Thing M → Prop)
    (ok : ∀ {x y}, A x y → F.B (mean F x) (mean F y) = true)
    (born : ∀ {x y}, A x y → L x ∧ L y ∧ L (made x y)) : Run (Thing M) where
  B x y := F.B (mean F x) (mean F y)
  diag x := F.self _
  sym x y := F.symm _ _
  make := made
  live := L
  D := A
  sound := ok
  real := born
  add := by intro x y p w; exact F.B_add _ _ _

#print axioms Run.exactCriterion
#print axioms Run.short
#print axioms Run.reverse
#print axioms terms
end Incidence
