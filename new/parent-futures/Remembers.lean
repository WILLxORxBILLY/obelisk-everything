import PairFutures
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact Deriv
namespace Pairs
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

variable {u v : P n} {A G : P n → Prop}
local notation "R" => runMix D

-- An inverse in the comparison algebra, without an assumption that
-- these inverse moves are in the offered interface.
def undo : List (Label A G) → P n → P n
  | [], x => x
  | .turn a _ :: w, x => T a (undo w x)
  | .prod a _ :: w, x => T a (undo w x)

theorem cases_sum (d : x ≠ y) (s : x +ₒ y = u +ₒ v) :
    (x = u ∧ y = v) ∨ (x = v ∧ y = u) ∨ Apart x y u v := by
  have uv : u ≠ v := fun g => d ((vanishes x y).mp (s.trans ((vanishes u v).mpr g)))
  by_cases xu : x = u
  · left;rw [← xu] at s;exact ⟨xu,(cancel _ _ _).mp s⟩
  by_cases xv : x = v
  · right;left;rw [Activity.comm u v,← xv] at s;exact ⟨xv,(cancel _ _ _).mp s⟩
  right;right;refine ⟨d,xu,xv,?_,?_,uv⟩
  · intro yu;rw [Activity.comm x y,← yu] at s; exact xv ((cancel _ _ _).mp s)
  · intro yv;rw [Activity.comm x y,Activity.comm u v,← yv] at s
    exact xu ((cancel _ _ _).mp s)

include sym diag
theorem step_back (i : Label A G) (p : step D x i ≠ Z) :
    (match i with | .turn a _ => T a | .prod a _ => T a) (step D x i) = x := by
  have inv (t) : T t (T t x) = x := Consequences.cancellation D sym diag t x
  cases i with
  | turn a _ => exact inv a
  | prod a _ =>
    have eq : F a x = T a x := by
      cases k : B a x with
      | false => simp [step,produceProfile,k] at p
      | true => simp [produceProfile,turnProfile,k,Activity.comm a x]
    change T a (F a x) = x
    rw [eq,inv]

theorem reverse_word (w : List (Label A G)) (p : R x w ≠ Z) :
    undo D w (R x w) = x := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih =>
    have h : R (step D x i) w ≠ Z := p
    have t : step D x i ≠ Z := by
      intro f;rw [f,Visibility.zero] at h;contradiction
    have e := ih h
    have g := step_back D sym diag i t
    cases i <;> simp only [runMix,undo,e] <;> exact g

theorem conserved (w : List (Label A G)) (p : R x w ≠ Z) (q : R y w ≠ Z) :
    B (R x w) (R y w) = B x y := by
  induction w generalizing x y with
  | nil => rfl
  | cons i w ih =>
    have g := ih (x:=step D x i) (y:=step D y i) p q
    have ok {t : P n} (k : R t (i::w) ≠ Z) : step D t i ≠ Z := by
      intro h;rw [runMix,h,Visibility.zero] at k;contradiction
    have ex := step_back D sym diag i (ok p)
    have ey := step_back D sym diag i (ok q)
    refine g.trans ?_
    exact (show B (step D x i) (step D y i) =
      B ((match i with | .turn a _ => T a | .prod a _ => T a) (step D x i))
        ((match i with | .turn a _ => T a | .prod a _ => T a) (step D y i))
      from by cases i <;> exact (Turns.invariant D sym diag _ _ _).symm).trans
      (by rw [ex,ey])

-- If all available tests see the four entries together, a loss can only
-- send both parents to zero. That would extinguish the child.
theorem flat_run (e : Flat D A G x y u v) (w : List (Label A G))
    (a : x ≠ Z) (b : y ≠ Z) (d : R x w ≠ R y w) : R x w ≠ Z ∧ R y w ≠ Z := by
  induction w generalizing x y u v with
  | nil => exact ⟨a,b⟩
  | cons i w ih =>
    have nonzero (t r : P n) (k : r ≠ Z) : T t r ≠ Z := by
      intro f
      have inv : T t (T t r) = r := Consequences.cancellation D sym diag t r
      rw [f] at inv
      exact k (by simpa [turnProfile,zero_read] using inv.symm)
    cases i with
    | turn t g =>
      apply ih (x:=T t x) (y:=T t y) (u:=T t u) (v:=T t v) _
        (nonzero t x a) (nonzero t y b) d
      exact fun p k => (move_bits D sym diag t p x y u v).mp (e _ (.back k g))
    | prod t g =>
      have k := (e t (.start g)).1
      cases f : B t x with
      | false => simp [runMix,step,produceProfile,← k,f] at d
      | true =>
        have l : t +ₒ x ≠ Z := by
          intro h;rw [(vanishes _ _).mp h,pairD_self D sym diag] at f;contradiction
        have m : t +ₒ y ≠ Z := by
          intro h;rw [k,(vanishes _ _).mp h,pairD_self D sym diag] at f;contradiction
        simp only [runMix,step,produceProfile,← k,f,↓reduceIte] at d ⊢
        exact ih (shift_flat D e t) l m d

theorem preservation (a : x ≠ Z) (b : y ≠ Z) (d : x ≠ y)
    (w : List (Label A G)) (e : Future D A G x y (R x w) (R y w)) :
    undo D w (R x w) = x ∧ undo D w (R y w) = y ∧ B (R x w) (R y w) = B x y := by
  have s : x +ₒ y = R x w +ₒ R y w := e []
  have live : R x w ≠ Z ∧ R y w ≠ Z := by
    rcases cases_sum d s with k|k|k
    · rw [← k.1,← k.2];exact ⟨a,b⟩
    · rw [← k.1,← k.2];exact ⟨b,a⟩
    · exact flat_run D sym diag (necessary D sym diag k e) w a b k.2.2.2.2.2
  exact ⟨reverse_word D sym diag w live.1,reverse_word D sym diag w live.2,
    conserved D sym diag w live.1 live.2⟩

end Pairs
#print axioms Pairs.cases_sum
#print axioms Pairs.step_back
#print axioms Pairs.reverse_word
#print axioms Pairs.conserved
#print axioms Pairs.flat_run
#print axioms Pairs.preservation
