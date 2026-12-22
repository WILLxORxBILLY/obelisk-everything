import RelativeLine

/-! Rational path sums on two coherently addressable return histories.
The extra operation applies the closed-line phase on coincident sites.
Its two allowed scalars there are +1 and -1. No branch label is read. -/
namespace Halfway
open Junction Cross
abbrev PairVec := I → I → Rat
abbrev Map2 := PairVec → PairVec
def shift (d e : I) (v : PairVec) : PairVec := fun x y => v (x+d) (y+e)
def screen (m : Fin 2 → Fin 2 → Rat) (v : PairVec) : PairVec :=
  fun x y => m (parity x) (parity y) * v x y
def fringe (p : Arrow) (v : PairVec) : PairVec := fun x y =>
  if parity x = parity y then (if p x y % 16 = 8 then - v x y else v x y) else 0
def coincide (v : PairVec) : PairVec := fun x y => if parity x = parity y then v x y else 0
def diag (v : PairVec) : PairVec := fun x y => if y = x then v x y else 0
def rel (i j : I) (v : PairVec) : PairVec := fun x y => if y = x+i then v x (x+j) else 0

inductive Build (p : Arrow) : Map2 → Prop
| move (d e) : Build p (shift d e)
| mask (m) : Build p (screen m)
| compare : Build p (fringe p)
| add {f g} : Build p f → Build p g → Build p (fun v x y => f v x y + g v x y)
| scale (c : Rat) {f} : Build p f → Build p (fun v x y => c * f v x y)
| chain {f g} : Build p f → Build p g → Build p (fun v => g (f v))

def allRelative (p : Arrow) := ∀ i j, Build p (rel i j)
variable {F : Obj} {p : Arrow}

theorem null (e : Hom F F p) (n : ¬ odd p) : fringe p = coincide := by
  funext v x y
  unfold fringe coincide
  by_cases h : parity x = parity y
  · have d : p x y % 16 ≠ 8 := fun z => n ((detects e x y).mp ⟨h,z⟩).1
    simp only [d,ite_false]
  · simp [h]

theorem coVisible (p : Arrow) : Build p coincide := by
  have u : screen (fun x y => if x = y then 1 else 0) = coincide := by
    funext v x y
    unfold screen coincide
    split <;> grind
  rw [← u]
  exact .mask _

theorem interfere (e : Hom F F p) (k : odd p) :
    (fun v x y => (1/2 : Rat) * (coincide v x y + fringe p v x y)) = diag := by
  funext v x y
  by_cases h : y = x
  · subst y
    have d : p x x % 16 ≠ 8 := by
      have a := equalSites e x x rfl
      simp at a
      omega
    simp only [coincide,fringe,diag,d,ite_true,ite_false]
    grind
  · by_cases l : parity x = parity y
    · have z := ((alternatives x y).mp l).resolve_left h
      have d := ((detects e x y).mpr ⟨k,z⟩).2
      simp only [coincide,fringe,diag,h,l,d,ite_true,ite_false]
      grind
    · simp only [coincide,fringe,diag,h,l,ite_false]
      grind

theorem construct (e : Hom F F p) (k : odd p) : allRelative p := by
  have b : Build p diag := by
    rw [← interfere e k]
    exact .scale _ (.add (coVisible p) .compare)
  intro i j
  have q : (fun v => shift 0 (0-i) (diag (shift 0 j v))) = rel i j := by
    funext v x y
    have w : ∀ x y i : I, y+(0-i)=x ↔ y=x+i := by decide
    simp only [shift,diag,rel,Fin.add_zero,w]
    by_cases h : y = x+i
    · have g := (w x y i).mpr h
      rw [g]
    · simp [h]
  rw [← q]
  exact .chain (.chain (.move _ _) b) (.move _ _)

theorem algebra (i j k l : I) (v : PairVec) :
    rel i j (rel k l v) = if j = k then rel i l v else fun _ _ => 0 := by
  funext x y
  have a : ∀ x j k : I, x+j=x+k ↔ j=k := by decide
  by_cases h : j = k <;> simp [rel,a,h]

theorem passes (p : Arrow) (e : Hom F F p) (d f : I)
    (u : d = 0 ∧ f = 2 ∧ ¬ odd p ∨ d = 2 ∧ f = 2) {g} (c : Build p g)
    (v : PairVec) : g (shift d f v) = shift d f (g v) := by
  have a : ∀ x y z : I, x+y+z=x+z+y := by decide
  have b : ∀ x : I, parity (x+2) = parity x := by unfold parity; decide
  induction c generalizing v with
  | move r s =>
    funext x y
    simp only [shift,a x r d,a y s f]
  | mask m =>
    funext x y
    rcases u with ⟨rfl,rfl,_⟩|⟨rfl,rfl⟩ <;> simp only [shift,screen,b,Fin.add_zero]
  | compare =>
    funext x y
    rcases u with ⟨rfl,rfl,n⟩|⟨rfl,rfl⟩
    · rw [null e n]
      simp only [coincide,shift,b,Fin.add_zero]
    · have w : p (x+2) (y+2) % 16 = p x y % 16 := by
        have z : (p (x+2) (y+2) - p x y) % 16 = 0 := e.2 x y
        omega
      simp only [shift,fringe,b,w]
  | add _ _ ih jh => funext x y; simp only [ih,jh]; rfl
  | scale _ _ ih => funext x y; simp only [ih]; rfl
  | chain _ _ ih jh => simp only [ih,jh]

theorem criterion (e : Hom F F p) : allRelative p ↔ odd p := by
  refine ⟨fun h => ?_,construct e⟩
  apply Classical.byContradiction
  intro n
  have w := passes p e 0 2 (.inl ⟨rfl,rfl,n⟩) (h 0 0) (fun _ _ => 1)
  exact (by decide : (1 : Rat) ≠ 0) (congrFun (congrFun w 0) 0)

theorem noAbsolute (e : Hom F F p) :
    ¬ Build p (fun v x y => if y = 0 then v x y else 0) := by
  intro h
  have w := passes p e 2 2 (.inr ⟨rfl,rfl⟩) h (fun _ _ => 1)
  exact (by decide : (1 : Rat) ≠ 0) (congrFun (congrFun w 0) 0)
end Halfway
#print axioms Halfway.null
#print axioms Halfway.coVisible
#print axioms Halfway.interfere
#print axioms Halfway.construct
#print axioms Halfway.algebra
#print axioms Halfway.passes
#print axioms Halfway.criterion
#print axioms Halfway.noAbsolute
