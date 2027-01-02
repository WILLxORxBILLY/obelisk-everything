import Profiles
import Colors

/-!
The three-block test on either side of a comparison. All transports
are one-way into one reference. The destination sees only the labels
of the three components. A label operation is a conclusion.
-/
namespace Obelisk.Grouping.Replies
variable {X D E : Type*} [Group X] {K : X → X → D} {z : D} {r : X}

/-- Move a silent triple in the second argument to the first argument
at the reference. No swap rule is imposed on individual replies. -/
def Across (K : X → X → D) (z : D) (r : X) :=
  ∀ a b c p u v w, K p a = K u r → K p b = K v r → K p c = K w r →
    K p ((a*b)*c) = z → K ((u*v)*w) r = z

/-- Necessity holds for every code, including codes with redundant states. -/
theorem necessary (e : D → E) (ref : ∀ x, e x = e z ↔ x = z)
    {f : E → E → E} (L : Joins (fun x y => e (K x y)) f)
    (R : Other (fun x y => e (K x y)) f) : Transfers K z r ∧ Across K z r := by
  have l (a b p) : e (K (a*b) p) = f (e (K a p)) (e (K b p)) := L a b p
  have s (a b p) : e (K p (a*b)) = f (e (K p a)) (e (K p b)) := R a b p
  constructor
  · intro a b c p u v w i j k h
    apply (ref _).mp
    have t := (ref _).mpr h
    rw [l,l,i,j,k] at t
    rwa [l,l]
  · intro a b c p u v w i j k h
    apply (ref _).mp
    have t := (ref _).mpr h
    rw [s,s,i,j,k] at t
    rwa [l,l]

section
variable (left : ∀ p, K 1 p = z) (right : ∀ p, K p 1 = z)
    (onto : Function.Surjective (fun a => K a r))
    (tri : Transfers K z r) (cross : Across K z r)
include left right onto tri cross

theorem other_lift {a b p u v : X} (e : K p a = K u r) (h : K p b = K v r) :
    recode K z r p (a*b) = recode K z r (u*v) r := by
  let c := (a*b)⁻¹
  have zero : K p ((a*b)*c) = z := by simp [c,right]
  obtain ⟨w,hw⟩ := onto (K p c)
  obtain ⟨d,hd⟩ := onto (K p (a*b))
  have pair := cross (a*b) 1 c p d 1 w hd.symm ((right p).trans (left r).symm)
    hw.symm (by simpa using zero)
  rw [mul_one] at pair
  have cancel (y : X) (f : K (y*w) r = z) : recode K z r y r = recode K z r w⁻¹ r :=
    (same left tri _ _).mpr (by simpa using f)
  exact (congrArg (encode K z r) hd.symm).trans
    ((cancel d pair).trans (cancel (u*v) (cross a b c p u v w e h hw.symm zero)).symm)

theorem two_sides {f} (ok : Joins (recode K z r) f) : Other (recode K z r) f := by
  intro a b p
  obtain ⟨u,hu⟩ := onto (K p a)
  obtain ⟨v,hv⟩ := onto (K p b)
  rw [other_lift left right onto tri cross hu.symm hv.symm,ok]
  simp only [recode,hu,hv]

theorem recover (self : ∀ a, K a a = z) :
    ∃! f, Joins (recode K z r) f ∧ Other (recode K z r) f ∧
      ∃ g : CommGroup (Code K z r), g.mul = f ∧ g.one = encode K z r z := by
  have full : Function.Surjective (fun a => recode K z r a r) := by
    rintro ⟨_,x,rfl⟩
    obtain ⟨a,ha⟩ := onto x
    exact ⟨a,congrArg (encode K z r) ha⟩
  have good := sufficient left tri onto
  obtain ⟨f,l,_⟩ := (unique (pack full)).mp good
  have s := two_sides left right onto tri cross l
  have nl (a : X) : recode K z r a a = recode K z r 1 a :=
    congrArg (encode K z r) ((self a).trans (left a).symm)
  have nr (a : X) : recode K z r a a = recode K z r a 1 :=
    congrArg (encode K z r) ((self a).trans (right a).symm)
  have tests : Tests (recode K z r) (encode K z r z) := by
    constructor
    · exact fun a => congrArg (encode K z r) (self a)
    · intro a b
      rw [l,nl,← l,one_mul]
    · intro a b
      rw [l,nl,← l,mul_one]
    · intro a b
      rw [s,nr,← s,one_mul]
    · intro a b
      rw [s,nr,← s,mul_one]
    · intro a b c p
      rw [mul_assoc]
  exact (criterion (pack full) tests).mp good

end

theorem threshold (left : ∀ p, K 1 p = z) (right : ∀ p, K p 1 = z)
    (self : ∀ a, K a a = z) (onto : Function.Surjective (fun a => K a r)) :
    (Transfers K z r ∧ Across K z r) ↔
      ((∀ x, encode K z r x = encode K z r z ↔ x = z) ∧
        ∃! f, Joins (recode K z r) f ∧ Other (recode K z r) f ∧
          ∃ g : CommGroup (Code K z r), g.mul = f ∧ g.one = encode K z r z) := by
  constructor
  · rintro ⟨t,c⟩
    exact ⟨reflects left t onto,recover left right onto t c self⟩
  · rintro ⟨ref,_,⟨l,s,_⟩,_⟩
    exact necessary (encode K z r) ref l s

/-- Even allowing recoding and arbitrary output operations cannot
repair the color example while preserving and reflecting silence. -/
theorem sharp (e : Fin 8 → E) (ref : ∀ x, e x = e 0 ↔ x = 0)
    (f : E → E → E) (l : Joins (fun x y => e (Colors.K x y)) f)
    (s : Other (fun x y => e (Colors.K x y)) f) : False := by
  apply Colors.fails_triple
  intro a b c p u v w q
  exact (necessary (r := q) e ref l s).1 a b c p u v w

end Obelisk.Grouping.Replies
#print axioms Obelisk.Grouping.Replies.necessary
#print axioms Obelisk.Grouping.Replies.recover
#print axioms Obelisk.Grouping.Replies.threshold
#print axioms Obelisk.Grouping.Replies.sharp
