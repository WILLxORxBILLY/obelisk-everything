import Insertion

/-! Recover an answer operation from equality alone. No laws on the
input constructor, no operations at all on the answer type. -/
namespace Obelisk.Grouping.Replies
open Obelisk.Grouping.Interchange
universe u v
variable {X : Type u} {D : Type v} [Mul X] {K : X → X → D} {z : D}

/-- Enough jointly reachable replies to test associativity. A single
reference realizing all replies is sufficient, but is not named. -/
def Packed (K : X → X → D) :=
  ∀ x y w : D, ∃ a b c p, K a p = x ∧ K b p = y ∧ K c p = w

omit [Mul X] in
theorem pack {p : X} (onto : Function.Surjective (fun a => K a p)) : Packed K := by
  intro x y w
  obtain ⟨a,ha⟩ := onto x
  obtain ⟨b,hb⟩ := onto y
  obtain ⟨c,hc⟩ := onto w
  exact ⟨a,b,c,p,ha,hb,hc⟩

/-- Two component replies determine the joint one, even across probes. -/
def Determines (K : X → X → D) :=
  ∀ a b p c d q, K a p = K c q → K b p = K d q → K (a*b) p = K (c*d) q

def Joins (K : X → X → D) (f : D → D → D) :=
  ∀ a b p, K (a*b) p = f (K a p) (K b p)

def Other (K : X → X → D) (f : D → D → D) :=
  ∀ a b p, K p (a*b) = f (K p a) (K p b)

/-- The joint protocol is equal whenever two observations agree. -/
theorem unique (cover : Packed K) :
    Determines K ↔ ∃! f, Joins K f := by
  constructor
  · intro good
    have find (x y : D) : ∃ w, ∀ a b p, K a p = x → K b p = y → K (a*b) p = w := by
      obtain ⟨c,d,_,q,hc,hd,_⟩ := cover x y y
      exact ⟨K (c*d) q,fun a b p ha hb => good a b p c d q (ha.trans hc.symm) (hb.trans hd.symm)⟩
    let f := fun x y => Classical.choose (find x y)
    have obey : Joins K f := fun a b p => Classical.choose_spec (find _ _) a b p rfl rfl
    refine ⟨f,obey,?_⟩
    intro g rule
    funext x y
    obtain ⟨a,b,_,p,rfl,rfl,_⟩ := cover x y y
    exact (rule a b p).symm.trans (obey a b p)
  · rintro ⟨f,rule,_⟩ a b p c d q ac bd
    rw [rule,rule c d q,ac,bd]

/-- Compare a block with itself. Inserting this silent block at either
end in the opposite argument is invisible. Only the first argument is
asked to forget parentheses. -/
structure Tests (K : X → X → D) (z : D) : Prop where
  diagonal : ∀ a, K a a = z
  front : ∀ a b, K (a*b) a = K b a
  back : ∀ a b, K (b*a) a = K b a
  front' : ∀ a b, K a (a*b) = K a b
  back' : ∀ a b, K a (b*a) = K a b
  grouping : ∀ a b c p, K ((a*b)*c) p = K (a*(b*c)) p

variable {f : D → D → D}

theorem assoc (cover : Packed K) (tests : Tests K z) (ok : Joins K f) (x y w : D) :
    f (f x y) w = f x (f y w) := by
  obtain ⟨a,b,c,p,rfl,rfl,rfl⟩ := cover x y w
  rw [← ok,← ok,← ok,← ok,tests.grouping]

theorem identity (cover : Packed K) (tests : Tests K z) (ok : Joins K f) (x : D) :
    f z x = x ∧ f x z = x := by
  obtain ⟨b,_,_,a,rfl,_,_⟩ := cover x x x
  rw [← tests.diagonal a,← ok,← ok,tests.front,tests.back]
  exact ⟨rfl,rfl⟩

@[instance_reducible] def derivedMonoid (cover : Packed K) (tests : Tests K z)
    (ok : Joins K f) : Monoid D where
  mul := f
  one := z
  mul_assoc := assoc cover tests ok
  one_mul x := (identity cover tests ok x).1
  mul_one x := (identity cover tests ok x).2

theorem splits (cover : Packed K) (tests : Tests K z) (ok : Joins K f) :
    letI := derivedMonoid cover tests ok
    Split K := by
  let _ := derivedMonoid cover tests ok
  exact insertion_iff.mpr ⟨tests.diagonal,ok,tests.front',tests.back'⟩

theorem inverse (cover : Packed K) (tests : Tests K z) (ok : Joins K f) (x : D) :
    ∃ y, f y x = z := by
  let _ := derivedMonoid cover tests ok
  obtain ⟨a,_,_,b,rfl,_,_⟩ := cover x x x
  exact ⟨K b a,(splits cover tests ok).reverse b a⟩

@[instance_reducible] noncomputable def derivedGroup (cover : Packed K) (tests : Tests K z)
    (ok : Joins K f) : CommGroup D where
  __ := derivedMonoid cover tests ok
  inv x := Classical.choose (inverse cover tests ok x)
  inv_mul_cancel x := Classical.choose_spec (inverse cover tests ok x)
  mul_comm x y := by
    let _ := derivedMonoid cover tests ok
    obtain ⟨a,b,_,p,rfl,rfl,_⟩ := cover x y y
    exact (splits cover tests ok).commute a p b p

theorem criterion (cover : Packed K) (tests : Tests K z) :
    Determines K ↔ ∃! f, Joins K f ∧ Other K f ∧
      ∃ g : CommGroup D, g.mul = f ∧ g.one = z := by
  constructor
  · intro good
    obtain ⟨op,ok,only⟩ := (unique cover).mp good
    let _ := derivedMonoid cover tests ok
    exact ⟨op,⟨ok,fun a b p => (splits cover tests ok).right p a b,
      derivedGroup cover tests ok,rfl,rfl⟩,fun _ g => only _ g.1⟩
  · rintro ⟨op,⟨ok,_⟩,_⟩ a b p c d q ac bd
    rw [ok,ok c d q,ac,bd]

end Obelisk.Grouping.Replies
#print axioms Obelisk.Grouping.Replies.unique
#print axioms Obelisk.Grouping.Replies.splits
#print axioms Obelisk.Grouping.Replies.derivedGroup
#print axioms Obelisk.Grouping.Replies.criterion
