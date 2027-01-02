import FaceResult

/-! A finite certificate on each identified graph. The original port
has exactly three possible assignments up to equality of its own eight
classes. One can certify an arbitrary assignment on short words. -/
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
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

def accepts (i : Fin 4) (g : G) : Bool := yes (pulse i g)
def assign (i : Fin 4) (a : E) (j : Key) : E := if accepts i (mark j) then 0 else a
def portMatches (i : Fin 4) (d : Wiring) (n : Nat) :=
  ∀ w : Path, w.length ≤ n → yes (away false (labels d) w) = accepts i (home w)
def limit (i : Fin 4) := if i = 0 then 2 else 4
def choices (i : Fin 4) (d : Wiring) := ∃ a : E,
    (a = 2 ∨ a = 4 ∨ a = 6) ∧ labels d = assign i a

variable {d : Wiring}

theorem test_key (i : Fin 4) : ∃ j, accepts i (mark j) = false := by revert i; decide
theorem no_mark (i : Fin 4) (j : Key) (a : accepts i (mark j) = true) : limit i = 4 := by
  revert a j i; decide

theorem allowed_assignment (h : portMatches i d (limit i)) : choices i d := by
  obtain ⟨j,g⟩ := test_key i
  have two : 2 ≤ limit i := by unfold limit; split <;> decide
  have k1 (l : Key) : yes (labels d l) = accepts i (mark l) := by
    simpa only [away,(unitE _ _).2.1,home,(unitG _).2.1] using h [l] (Nat.le_trans (by decide : 1 ≤ 2) two)
  have k2 (l : Key) : yes (D (labels d j) (labels d l)) = !(accepts i (mark l)) := by
    have t := h [j,l] two
    simp only [away,(unitE _ _).2.1,home,(unitG _).2.1] at t
    exact t.trans ((by decide +kernel : ∀ i j l, accepts i (mark j) = false →
      accepts i (gmul (mark j) (mark l)) = !(accepts i (mark l))) i j l g)
  have r : labels d j = 2 ∨ labels d j = 4 ∨ labels d j = 6 := by
    have e := k2 j
    rw [g] at e
    exact (by decide : ∀ a, yes a = false → yes (D a a) = true →
      a = 2 ∨ a = 4 ∨ a = 6) _ ((k1 j).trans g) e
  refine ⟨_,r,funext (fun l => ?_)⟩
  have q := k2 l
  have y := k1 l
  unfold assign
  cases k : accepts i (mark l) with
  | false =>
    have t : yes (D (labels d l) (labels d l)) = true := by
      have e := h [l,l] two
      simp only [away,(unitE _ _).2.1,home,(unitG _).2.1] at e
      exact e.trans ((by decide : ∀ i j, accepts i (gmul (mark j) (mark j)) = true) _ _)
    rw [k] at q y
    exact (by decide : ∀ a b, (a = 2 ∨ a = 4 ∨ a = 6) → yes b = false →
      yes (D b b) = true → yes (D a b) = true → b = a) _ _ r y t q
  | true =>
    have h4 := h [j,l,j,l] (Nat.le_of_eq (no_mark i l k).symm)
    simp only [away,(unitE _ _).2.1,home,(unitG _).2.1] at h4
    have t := h4.trans ((by decide +kernel : ∀ i j l, accepts i
      (gmul (mark j) (gmul (mark l) (gmul (mark j) (mark l)))) = true) i j l)
    rw [k] at q y
    exact (by decide : ∀ a b, (a = 2 ∨ a = 4 ∨ a = 6) → yes b = true →
      yes (D a b) = false → yes (D a (D b (D a b))) = true → b = 0) _ _ r y q t

theorem via_assignment (a : E) (l : a = 2 ∨ a = 4 ∨ a = 6) (w : Path) (i : Fin 4) :
    away false (assign i a) w = if accepts i (home w) then 0 else a := by
  induction w with
  | nil => exact (by decide : ∀ i a, (0 : E) = if accepts i 0 then 0 else a) i a
  | cons j w h =>
    rw [away,h,home]
    exact (by decide +kernel : ∀ i j g a, (a = 2 ∨ a = 4 ∨ a = 6) →
      D (assign i a j) (if accepts i g then 0 else a) =
      if accepts i (gmul (mark j) g) then 0 else a) _ _ _ _ l

theorem at_word (g : Shape P i) (d : Wiring) (w : Path) :
    (EqualFeet P w ↔ Shut (expand d w)) ↔
    yes (away false (labels d) w) = accepts i (home w) := by
  rw [together,g,Memory.closure,compiled]
  exact (by unfold Graph; decide +kernel : ∀ i g a,
    (Graph i g ↔ yes a = true) ↔ yes a = accepts i g) _ _ _

theorem classified (g : Shape P i) (d : Wiring) :
    (SameSeam P d ↔ choices i d) ∧ (SameSeam P d ↔ portMatches i d (limit i)) := by
  have short (h : SameSeam P d) : portMatches i d (limit i) :=
    fun w _ => (at_word g d w).mp (h w)
  have full (a : choices i d) : SameSeam P d := by
    obtain ⟨j,l,e⟩ := a
    intro w
    rw [at_word g,e,via_assignment j l]
    exact (by decide : ∀ a (b : Bool), (a = 2 ∨ a = 4 ∨ a = 6) →
      yes (if b then 0 else a) = b) _ _ l
  exact ⟨⟨fun h => allowed_assignment (short h),full⟩,⟨short,fun h => full (allowed_assignment h)⟩⟩

#print axioms test_key
#print axioms no_mark
#print axioms allowed_assignment
#print axioms via_assignment
#print axioms at_word
#print axioms classified
end TwistStudy.Memory.React.Formation.Handoff.Meridian
