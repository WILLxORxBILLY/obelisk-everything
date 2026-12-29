import Answers
open ObeliskDictionary ObeliskBridge ObeliskUnified Preservation
namespace Distance
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "O" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

-- The same word of total native productions is applied to either candidate.
-- The probe p stays fixed. No scheduling or permission claim is made.
def gates (x : P n) : List (P n) → P n
  | [] => x
  | a::w => gates (F a x) w

def obs (p x : P n) (w : List (P n)) := B p (gates D x w)
def Row (x y : P n) := ∀ r, B r x = B r y
def Minimum (p x y : P n) (m : Nat) :=
  (∃ w, w.length = m ∧ obs D p x w ≠ obs D p y w) ∧
  ∀ w, w.length < m → obs D p x w = obs D p y w

theorem empty (p x y : P n) : Minimum D p x y 0 ↔ B p x ≠ B p y := by
  simp [Minimum,obs,gates]

theorem same {x y : P n} (e : Row D x y) (p : P n) (w : List (P n)) :
    obs D p x w = obs D p y w := by
  induction w generalizing x y with
  | nil => exact e p
  | cons a w ih =>
    apply ih (x:=F a x) (y:=F a y)
    intro r
    simp only [produceProfile,e a]
    split
    · rw [Routing.addR,Routing.addR,e r]
    · rfl

-- A silent gate maps its target to zero. Every later gate then stays there.
theorem absorbing (w : List (P n)) : gates D O w = O := by
  induction w with
  | nil => rfl
  | cons a w ih => simpa [gates,produceProfile,zero_read] using ih

-- If both candidates survive the entire word, each hit toggles the two
-- readings by the same bit. Any actual separation must have lost one.
theorem lost (p x y : P n) (w : List (P n)) (e : B p x = B p y)
    (sep : obs D p x w ≠ obs D p y w) :
    gates D x w = O ∨ gates D y w = O := by
  induction w generalizing x y with
  | nil => exact (sep e).elim
  | cons a w ih =>
    cases left : B a x with
    | false => exact .inl (by simp [gates,produceProfile,left,absorbing])
    | true =>
      cases right : B a y with
      | false => exact .inr (by simp [gates,produceProfile,right,absorbing])
      | true =>
        exact ih (F a x) (F a y)
          (by simp [produceProfile,left,right,Routing.addR,e]) sep

theorem one (p x y r : P n) (e : B p x = B p y) :
    obs D p x [r] ≠ obs D p y [r] ↔
      B r (x +ₒ y) = true ∧ B p r ≠ B p x := by
  simp only [obs,gates,Routing.addR,produceProfile,e]
  cases a : B r x <;> cases b : B r y <;>
    simp only [Bool.false_eq_true,↓reduceIte,zero_read,Routing.addR,e] <;>
    cases B p y <;> cases B p r <;> decide

include sym in
theorem activeDelta {x y : P n} (d : ¬ Row D x y) :
    Activity.Active D (x +ₒ y) := by
  apply Classical.byContradiction
  intro quiet
  apply d
  intro r
  have diff := fun h => quiet ⟨r,h⟩
  rw [pairD_symm D sym,Routing.addR] at diff
  cases a : B r x <;> cases b : B r y <;> grind

-- Distinct rows and equal current readings. The only obstruction among
-- all single productions is a positive tie with difference row p.
include sym in
theorem tied {p x y : P n} (active : Activity.Active D p)
    (d : ¬ Row D x y) (e : B p x = B p y) :
    (∀ r, obs D p x [r] = obs D p y [r]) ↔ B p x = true ∧ Row D (x +ₒ y) p := by
  constructor
  · intro agree
    have delta := activeDelta D sym d
    have must : ∀ r, B (x +ₒ y) r = true → B p r = B p x := by
      intro r hit
      exact Classical.byContradiction (fun ne => (one D p x y r e).mpr
        ⟨(pairD_symm D sym r _).trans hit,ne⟩ (agree r))
    obtain ⟨r,a,b⟩ := Activity.common D active delta
    have high := (must r b).symm.trans a
    refine ⟨high,?_⟩
    by_cases h : ∀ z, B p z = B (x +ₒ y) z
    · intro z
      rw [pairD_symm D sym z _,pairD_symm D sym z p,h]
    obtain ⟨z,c,k⟩ := Routing.hidden D p (x +ₒ y) delta h
    exact Bool.noConfusion (c.symm.trans ((must z k).trans high))
  · rintro ⟨high,row⟩ r
    apply Classical.byContradiction
    intro ne
    obtain ⟨hit,bad⟩ := (one D p x y r e).mp ne
    exact bad (by rw [pairD_symm D sym p r,← row,hit,high])

include sym diag
theorem twice (x r : P n) :
    gates D x [r,r] = if B r x then x else O := by
  cases hit : B r x with
  | false => simp [gates,produceProfile,hit,zero_read]
  | true =>
    have h : B r (r +ₒ x) = true := by rw [Routing.addR,pairD_self D sym diag,hit]; rfl
    simp [gates,produceProfile,hit,h,Activity.cancel]

theorem two (p x y r : P n) (e : B p x = B p y) :
    obs D p x [r,r] ≠ obs D p y [r,r] ↔
      B r (x +ₒ y) = true ∧ B p x = true := by
  simp only [obs,twice D sym diag,Routing.addR]
  cases a : B r x <;> cases b : B r y <;>
    simp only [Bool.false_eq_true,↓reduceIte,zero_read,e] <;>
    cases B p y <;> decide

omit diag in
theorem distanceOne {p x y : P n} (active : Activity.Active D p)
    (d : ¬ Row D x y) (e : B p x = B p y) :
    Minimum D p x y 1 ↔ ¬ (B p x = true ∧ Row D (x +ₒ y) p) := by
  rw [← tied D sym active d e]
  constructor
  · rintro ⟨⟨w,s,ne⟩,_⟩ agree
    obtain ⟨r,rfl⟩ := List.length_eq_one_iff.mp s
    exact ne (agree r)
  · intro ne
    refine ⟨?_,fun w short => ?_⟩
    · apply Classical.byContradiction
      intro bad
      exact ne (fun r => Classical.byContradiction (fun diff => bad ⟨[r],rfl,diff⟩))
    · have nil := List.length_eq_zero_iff.mp (show w.length = 0 by omega)
      rw [nil]; exact e

theorem distanceTwo {p x y : P n} (active : Activity.Active D p)
    (d : ¬ Row D x y) (e : B p x = B p y) :
    Minimum D p x y 2 ↔ B p x = true ∧ Row D (x +ₒ y) p := by
  constructor
  · intro m
    exact (tied D sym active d e).mp (fun r => m.2 [r] (by simp))
  · intro hyp
    obtain ⟨r,hit⟩ := active
    refine ⟨⟨[r,r],rfl,(two D sym diag p x y r e).mpr
      ⟨by rw [hyp.2,pairD_symm D sym r p,hit],hyp.1⟩⟩,?_⟩
    intro w short
    cases w with
    | nil => exact e
    | cons a t =>
      have l : t = [] := List.length_eq_zero_iff.mp (by simp at short;omega)
      rw [l]
      exact (tied D sym ⟨r,hit⟩ d e).mpr hyp a

theorem parents {x y : P n} (hit : B x y = true) :
    Minimum D (x +ₒ y) x y 2 ∧
    (∀ r, obs D (x +ₒ y) x [r,r] ≠ obs D (x +ₒ y) y [r,r] ↔ B r (x +ₒ y) = true) := by
  obtain ⟨a,b⟩ := Answers.endpoints D sym diag x y
  have high := a.trans hit
  have d : ¬ Row D x y := by
    intro e
    have bad := e x
    rw [pairD_self D sym diag,hit] at bad
    contradiction
  refine ⟨(distanceTwo D sym diag ⟨x,high⟩ d (a.trans b.symm)).mpr ⟨high,fun _ => rfl⟩,?_⟩
  intro r
  rw [two D sym diag _ _ _ _ (a.trans b.symm),high,eq_self,and_true]

theorem future {p : P n} (active : Activity.Active D p) (x y : P n) :
    (∀ w, obs D p x w = obs D p y w) ↔ Row D x y := by
  refine ⟨fun f => ?_,fun e w => same D e p w⟩
  have e : B p x = B p y := f []
  apply Classical.byContradiction
  intro d
  obtain ⟨⟨w,_,ne⟩,_⟩ := (distanceTwo D sym diag active d e).mpr
    ((tied D sym active d e).mp (fun r => f [r]))
  exact ne (f w)

end Distance
#print axioms Distance.empty
#print axioms Distance.same
#print axioms Distance.absorbing
#print axioms Distance.lost
#print axioms Distance.one
#print axioms Distance.activeDelta
#print axioms Distance.tied
#print axioms Distance.twice
#print axioms Distance.two
#print axioms Distance.distanceOne
#print axioms Distance.distanceTwo
#print axioms Distance.parents
#print axioms Distance.future
