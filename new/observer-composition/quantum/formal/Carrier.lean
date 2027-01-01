import Std
set_option autoImplicit false
set_option maxHeartbeats 1200000

namespace Charge46

-- Gaussian integers, and the real part of x* m y.
abbrev G := Int × Int
def star (x : G) : G := (x.1, -x.2)
def term (x m y : G) : Int :=
  x.1*(m.1*y.1 - m.2*y.2) + x.2*(m.2*y.1 + m.1*y.2)

abbrev Mat (I : Type) := I → I → G
def herm {I : Type} (m : Mat I) := ∀ i j, m i j = star (m j i)
def total {I : Type} (xs : List I) (f : I → Int) :=
  (xs.map f).sum
def quad {I : Type} (xs : List I) (m : Mat I) (x : I → G) :=
  total xs fun i => total xs fun j => term (x i) (m i j) (x j)
def psd {I : Type} (xs : List I) (m : Mat I) :=
  herm m ∧ ∀ x, 0 ≤ quad xs m x

def tp (m : Mat Bool) : Mat Bool := fun i j => m j i
def aTp {I : Type} (m : Mat (I × Bool)) : Mat (I × Bool) :=
  fun i j => m (i.1,j.2) (j.1,i.2)
def pair := [false,true]
def basis {I : Type} (xs : List I) : List (I × Bool) :=
  xs.flatMap fun i => [(i,false),(i,true)]

theorem star_term (x m y : G) :
    term x (star m) y = term (star x) m (star y) := by
  simp only [term,star]
  grind

theorem tp_pos {m : Mat Bool} (h : psd pair m) : psd pair (tp m) := by
  constructor
  · intro i j
    exact h.1 j i
  · intro x
    have eq : quad pair (tp m) x = quad pair m (fun i => star (x i)) := by
      unfold quad
      congr 1
      funext i
      congr 1
      funext j
      change term _ (m j i) _ = _
      rw [h.1 j i,star_term]
    rw [eq]
    exact h.2 _

def mix {I : Type} (a b : Int) (m n : Mat I) : Mat I :=
  fun i j => (a*(m i j).1 + b*(n i j).1, a*(m i j).2 + b*(n i j).2)

theorem total_mix {I : Type} (a b : Int) (xs : List I) (f g : I → Int) :
    total xs (fun i => a*f i + b*g i) = a*total xs f + b*total xs g := by
  induction xs with
  | nil => simp [total]
  | cons i xs ih =>
    simp only [total,List.map_cons,List.sum_cons] at *
    rw [ih]
    grind

theorem term_mix (a b : Int) (x y m n : G) :
    term x (a*m.1+b*n.1, a*m.2+b*n.2) y =
      a*term x m y + b*term x n y := by
  simp only [term]
  grind

theorem quad_mix {I : Type} (a b : Int) (xs : List I) (m n : Mat I) (x : I → G) :
    quad xs (mix a b m n) x = a*quad xs m x + b*quad xs n x := by
  simp only [quad,mix,term_mix,total_mix]

theorem mix_pos {I : Type} {a b : Int} (ha : 0 ≤ a) (hb : 0 ≤ b)
    {xs : List I} {m n : Mat I} (hm : psd xs m) (hn : psd xs n) :
    psd xs (mix a b m n) := by
  constructor
  · intro i j
    unfold mix
    rw [hm.1 i j, hn.1 i j]
    simp only [star, Prod.mk.injEq]
    grind
  · intro x
    rw [quad_mix]
    exact Int.add_nonneg (Int.mul_nonneg ha (hm.2 x)) (Int.mul_nonneg hb (hn.2 x))

theorem ordinary {a b : Int} (ha : 0 ≤ a) (hb : 0 ≤ b) {m : Mat Bool}
    (hm : psd pair m) : psd pair (mix a b m (tp m)) :=
  mix_pos ha hb hm (tp_pos hm)

abbrev Q := Bool × Bool
def bell : Mat Q := fun i j =>
  if i.1 == i.2 && j.1 == j.2 then (1,0) else (0,0)
def anti : Q → G
| (false,true) => (1,0)
| (true,false) => (-1,0)
| _ => (0,0)

theorem sq (n : Int) : 0 ≤ n*n := by
  by_cases h : 0 ≤ n
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -n := by omega
    have h2 := Int.mul_nonneg hn hn
    rw [Int.neg_mul, Int.mul_neg, Int.neg_neg] at h2
    exact h2

theorem bell_pos : psd (basis pair) bell := by
  constructor
  · rintro ⟨a,b⟩ ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  · intro x
    let y := x (false,false)
    let z := x (true,true)
    have q : quad (basis pair) bell x =
        (y.1+z.1)*(y.1+z.1) + (y.2+z.2)*(y.2+z.2) := by
      simp [quad,basis,pair,total,term,bell,y,z]
      grind
    rw [q]
    exact Int.add_nonneg (sq _) (sq _)

theorem bell_test (a b : Int) :
    quad (basis pair) (mix a b bell (aTp bell)) anti = -2*b := by
  rw [quad_mix]
  have e : quad (basis pair) bell anti = 0 := by decide
  have f : quad (basis pair) (aTp bell) anti = -2 := by decide
  rw [e,f]
  grind

-- The lists cover arbitrary auxiliary index sets by arbitrary finite supports.
def allAmplifications (a b : Int) :=
  ∀ (I : Type) (xs : List I) (m : Mat (I × Bool)),
    psd (basis xs) m → psd (basis xs) (mix a b m (aTp m))

theorem cp_iff {a b : Int} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    allAmplifications a b ↔ b = 0 := by
  constructor
  · intro h
    have h' := (h Bool pair bell bell_pos).2 anti
    rw [bell_test] at h'
    omega
  · intro h
    subst b
    intro I xs m hm
    have eq : mix a 0 m (aTp m) = mix a 0 m m := by
      funext i j
      simp [mix]
    rw [eq]
    exact mix_pos ha (by decide) hm hm

end Charge46

#print axioms Charge46.star_term
#print axioms Charge46.tp_pos
#print axioms Charge46.total_mix
#print axioms Charge46.term_mix
#print axioms Charge46.quad_mix
#print axioms Charge46.mix_pos
#print axioms Charge46.ordinary
#print axioms Charge46.sq
#print axioms Charge46.bell_pos
#print axioms Charge46.bell_test
#print axioms Charge46.cp_iff
