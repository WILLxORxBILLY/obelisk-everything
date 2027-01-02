import CoreFour

/-! A connected reversible double cover for every nonempty set of
marked directed edges away from the three initial edges. -/
namespace Physical
open ChangeQuestion Return
set_option autoImplicit false

abbrev Edge := Q × Q
abbrev Mask := Edge → Bool
abbrev D := P × Bool
def root : D := (none,false)
def mark (m : Mask) : P → Q → Bool
  | none, _ => false
  | some i, j => m (i,j)

def double (m : Mask) : Machine Q D where
  answer i p := N.answer i p.1
  step i p := (N.step i p.1, xor p.2 (mark m p.1 i))

variable (m : Mask)
theorem path (p : D) (u : Word) : (go (double m) p u).1 = go N p.1 u := by
  induction u generalizing p with
  | nil => rfl
  | cons i w ih => exact ih _

theorem identical : Exact (double m) root := by
  intro u i
  exact congrArg (N.answer i) (path m root u)

theorem inverse (i : Q) : Function.Injective ((double m).step i) := by
  rintro ⟨p,b⟩ ⟨q,c⟩ e
  have f : N.step i p = N.step i q := congrArg Prod.fst e
  have g := congrArg (N.step i) f
  rw [back,back] at g
  subst q
  simp [double] at e
  simp [e]

theorem fourth (i : Q) (s : D) : go (double m) s [i,i,i,i] = s := by
  rcases s with ⟨p,b⟩
  simp only [go, double, back, Prod.mk.injEq, true_and]
  cases b <;> cases mark m p i <;> cases mark m (N.step i p) i <;> rfl

theorem simple (p : P) (b : Bool) : go (double m) (none,b) (rep p) = (p,b) := by
  cases p <;> cases b <;> rfl

def nonzero := ∃ e, m e = true

theorem flipped (h : nonzero m) : ∃ w, go (double m) root w = (none,true) := by
  obtain ⟨⟨i,j⟩,a⟩ := h
  let p := state [i,j]
  have x : go (double m) root [i,j] = (p,true) := by
    change (p,xor false (m (i,j))) = _
    rw [a]; rfl
  have y : go (double m) root (rep p) = (p,false) := simple m p false
  have z : ∀ r : P, ∃ w, go N r w = none := by
    rintro (_|k)
    · exact ⟨[],rfl⟩
    · exact ⟨[k],back k none⟩
  obtain ⟨w,e⟩ := z p
  have inj := word_injective (double m) (inverse m) w
  have f := (path m (p,true) w).trans e
  have g := (path m (p,false) w).trans e
  by_cases u : go (double m) (p,true) w = (none,true)
  · exact ⟨[i,j] ++ w,by rw [Return.append,x,u]⟩
  refine ⟨rep p ++ w,?_⟩
  rw [Return.append,y]
  have ne : go (double m) (p,true) w ≠ go (double m) (p,false) w :=
    fun eq => Bool.noConfusion (congrArg Prod.snd (inj eq))
  generalize go (double m) (p,true) w = l at *
  generalize go (double m) (p,false) w = r at *
  rcases l with ⟨_,_|_⟩ <;> rcases r with ⟨_,_|_⟩ <;> simp_all

theorem reachable (h : nonzero m) : live (double m) root := by
  obtain ⟨w,e⟩ := flipped m h
  rintro ⟨p,_|_⟩
  · exact ⟨rep p,simple m p false⟩
  · exact ⟨w ++ rep p,by rw [Return.append,e,simple]⟩

theorem larger (h : nonzero m) : ¬ small (double m) root := by
  obtain ⟨w,e⟩ := flipped m h
  intro a
  obtain ⟨p,f⟩ := a w
  rw [e,← init,show root = (none,false) from rfl,simple] at f
  exact Bool.noConfusion (congrArg Prod.snd f)

def sign (u : Word) := (go (double m) root u).2
def parity (t : Probe) := xor (sign m t.1) (sign m t.2)
def plus (a b : Mask) : Mask := fun e => xor (a e) (b e)

theorem linear (a b : Mask) (u : Word) : sign (plus a b) u = xor (sign a u) (sign b u) := by
  have aux (p : P) (x y : Bool) (v : Word) :
      (go (double (plus a b)) (p,xor x y) v).2 =
        xor (go (double a) (p,x) v).2 (go (double b) (p,y) v).2 := by
    induction v generalizing p x y with
    | nil => rfl
    | cons i w ih =>
      have g : mark (plus a b) p i = xor (mark a p i) (mark b p i) := by cases p <;> rfl
      have f : ∀ s t r k : Bool, xor (xor s t) (xor r k) = xor (xor s r) (xor t k) := by decide
      simp only [go,double,g,f x y]
      exact ih _ _ _
  exact aux none false false u

theorem collision (a b : Mask) (t : Probe) (eq : parity a t = parity b t) :
    Match (double (plus a b)) root t := by
  have g : sign (plus a b) t.1 = sign (plus a b) t.2 := by
    rw [linear,linear]
    exact (show ∀ w x y z : Bool, xor w x = xor y z → xor w y = xor x z by decide)
      _ _ _ _ eq
  constructor
  · intro e
    exact (path _ _ _).symm.trans ((congrArg Prod.fst e).trans (path _ _ _))
  · intro e
    exact Prod.ext ((path _ _ _).trans (e.trans (path (plus a b) root t.2).symm)) g

end Physical
#print axioms Physical.identical
#print axioms Physical.inverse
#print axioms Physical.fourth
#print axioms Physical.flipped
#print axioms Physical.reachable
#print axioms Physical.larger
#print axioms Physical.linear
#print axioms Physical.collision
