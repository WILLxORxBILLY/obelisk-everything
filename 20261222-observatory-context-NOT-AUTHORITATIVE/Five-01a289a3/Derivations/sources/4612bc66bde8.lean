import FourReturns

/-! Operators restricted to the literal four-state orbit. Allow rational
sums, composition, translations by powers of the lap, and a specified
family of diagonal binary tests. No elementary matrix is supplied. -/
namespace Erasure.Access
abbrev I := Fin 4
abbrev Vec := I → Rat
abbrev Tests := (I → Bool) → Prop
def slide (d : I) (v : Vec) : Vec := fun i => v (i+d)
def maskAt (p : I → Bool) (v : Vec) : Vec := fun i => if p i then v i else 0
def unitAt (i j : I) (v : Vec) : Vec := fun x => if x = i then v j else 0
def mean (v : Vec) : Vec := fun _ => (v 0 + v 1 + v 2 + v 3) * (1/4)
inductive Can (A : Tests) : (Vec → Vec) → Prop
| move (d) : Can A (slide d)
| gate {p} : A p → Can A (maskAt p)
| add {f g} : Can A f → Can A g → Can A (fun v i => f v i + g v i)
| scale (r : Rat) {f} : Can A f → Can A (fun v i => r * f v i)
| chain {f g} : Can A f → Can A g → Can A (fun v => g (f v))

def breaks (A : Tests) := ∃ p, A p ∧ ∃ i, p i ≠ p (i+2)
def full (A : Tests) := ∀ i j, Can A (unitAt i j)
variable {A : Tests}

theorem central {f} (c : Can A f) (d : ¬ breaks A) (v : Vec) :
    f (slide 2 v) = slide 2 (f v) := by
  induction c generalizing v with
  | move e =>
    funext i
    rw [slide,slide,slide,slide,show i+e+2=i+2+e from
      (by decide : ∀ i e : I, i+e+2=i+2+e) i e]
  | @gate p h =>
    funext i
    have w : p i = p (i+2) := by
      by_cases u : p i = p (i+2)
      · exact u
      exact (d ⟨p,h,i,u⟩).elim
    simp only [slide,maskAt,w]
  | add _ _ ih jh => funext i; simp only [ih,jh]; rfl
  | scale _ _ ih => funext i; simp only [ih]; rfl
  | chain _ _ ih jh => simp only [ih,jh]

theorem necessary (c : full A) : breaks A := by
  apply Classical.byContradiction
  intro d
  have e := congrFun (central (c 0 0) d (fun _ => 1)) 0
  exact (by decide : (1 : Rat) ≠ 0) e

theorem testValue {p} (h : A p) (b : Bool) :
    Can A (fun v i => if p i = b then v i else 0) := by
  cases b
  · have e : (fun (v : Vec) i => if p i = false then v i else 0) =
        (fun v i => slide 0 v i + (-1) * maskAt p v i) := by
      funext v i
      simp only [slide,maskAt,Fin.add_zero]
      cases p i <;> simp <;> grind
    rw [e]
    exact .add (.move 0) (.scale _ (.gate h))
  · exact .gate h

theorem translated {p} (h : A p) (x d : I) :
    Can A (fun v i => if p (i+d) = p (x+d) then v i else 0) := by
  have c := Can.chain (Can.chain (Can.move (A:=A) (0-d))
    (testValue h (p (x+d)))) (Can.move d)
  have e : ∀ i d : I, i+d+(0-d) = i := by decide
  change Can A (fun v i => if p (i+d) = p (x+d) then v (i+d+(0-d)) else 0) at c
  simp only [e] at c
  exact c

theorem isolates {p} (h : A p) {j : I} (k : p j ≠ p (j+2)) (x : I) :
    Can A (unitAt x x) := by
  have t := translated h x
  have c := Can.chain (Can.chain (t 0) (t 1)) (Can.chain (t 2) (t 3))
  have q (i : I) (a : p (i+0) = p (x+0)) (b : p (i+1) = p (x+1))
      (r : p (i+2) = p (x+2)) (s : p (i+3) = p (x+3)) : i = x := by
    have all : ∀ d, p (i+d) = p (x+d) := by
      intro d
      rcases (by decide : ∀ d : I, d=0 ∨ d=1 ∨ d=2 ∨ d=3) d with z|z|z|z <;> subst d <;> assumption
    have ar : ∀ i x j : I, i ≠ x → i+(j-i)=j ∧
      (x+(j-i)=j+2 ∨ x+(x+(j-i)-i)=j+2) ∧ i+(x+(j-i)-i)=x+(j-i) := by decide
    by_cases e : i = x
    · exact e
    obtain ⟨l,m,n⟩ := ar i x j e
    have u := all (j-i)
    have v := all (x+(j-i)-i)
    rw [l] at u
    rw [n] at v
    grind
  have eq : (fun (v : Vec) i =>
      if p (i+3) = p (x+3) then
        if p (i+2) = p (x+2) then
          if p (i+1) = p (x+1) then
            if p (i+0) = p (x+0) then v i else 0
          else 0
        else 0
      else 0) = unitAt x x := by
    funext v i
    unfold unitAt
    have z := q i
    grind
  rw [← eq]
  exact c

theorem access : full A ↔ breaks A := by
  refine ⟨necessary,?_⟩
  rintro ⟨p,h,j,k⟩ x y
  have e : (fun v => unitAt x x (slide (y-x) v)) = unitAt x y := by
    funext v i
    simp only [unitAt,slide,show x+(y-x)=y from (by decide : ∀ x y : I, x+(y-x)=y) x y]
  rw [← e]
  exact .chain (.move _) (isolates h k x)

theorem averageAvailable (A : Tests) : Can A mean := by
  have c := Can.scale (1/4) (Can.add (Can.add (Can.add
    (Can.move (A:=A) 0) (Can.move 1)) (Can.move 2)) (Can.move 3))
  have e : (fun (v : Vec) i => (1/4) * (slide 0 v i + slide 1 v i +
      slide 2 v i + slide 3 v i)) = mean := by
    funext v i
    rcases (by decide : ∀ d : I, d=0 ∨ d=1 ∨ d=2 ∨ d=3) i with z|z|z|z <;>
      subst i <;> simp [mean,slide] <;> grind
  rw [← e]
  exact c
end Erasure.Access
#print axioms Erasure.Access.central
#print axioms Erasure.Access.necessary
#print axioms Erasure.Access.testValue
#print axioms Erasure.Access.translated
#print axioms Erasure.Access.isolates
#print axioms Erasure.Access.access
#print axioms Erasure.Access.averageAvailable
