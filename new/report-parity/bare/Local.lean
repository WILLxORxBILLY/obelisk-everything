import Exact

/-! From the two original actors to all actors, with the exact role of
recovering the second maker. Full active-pair tests at each seed. -/
namespace SeedActors
open TwoIsForced TwoIsForced.Reading BareReturn
set_option autoImplicit false
variable {R : Reading}

def By (R : Reading) (c : R.S) := ∀ u v, R.m u ≠ R.m v → Origin.second R c u v
def Onto (R : Reading) (c : R.S) := ∀ v, ∃ u, R.turn c u = v
def Good (R : Reading) (c : R.S) := By R c ∧ Onto R c

theorem active_iff (c u v : R.S) :
    R.m (R.turn c u) ≠ R.m (R.turn c v) ↔ R.m u ≠ R.m v := by
  refine ⟨fun n e => n ?_,turn_mean _⟩
  rw [(Origin.downstairs R c u).1,(Origin.downstairs R c v).1,e]

theorem commute {c : R.S} (h : By R c) (s u : R.S) :
    R.turn c (R.turn s u) = R.turn (R.turn c s) (R.turn c u) := by
  by_cases e : R.m u = R.m s
  · have same : R.m (R.turn c u) = R.m (R.turn c s) := by
      rw [(Origin.downstairs R c u).1,(Origin.downstairs R c s).1,e]
    rw [show R.turn s u = u from if_pos e]
    exact (if_pos same).symm
  · rw [show R.turn s u = R.op u s from if_neg e,
        show R.turn (R.turn c s) (R.turn c u) = R.op (R.turn c u) (R.turn c s)
          from if_neg (turn_mean c e)]
    exact h u s e

theorem step {s t : R.S} (a : Good R s) (b : Good R t) (o : R.m s ≠ R.m t) :
    Good R (R.op s t) := by
  rw [← show R.turn t s = R.op s t from if_neg o]
  constructor
  · intro u v
    obtain ⟨i,rfl⟩ := b.2 u
    obtain ⟨j,rfl⟩ := b.2 v
    rw [active_iff]
    intro d
    have x := a.1 i j d
    have y := b.1 i j d
    have z := b.1 _ _ (turn_mean s d)
    unfold Origin.second at *
    rw [← y,← commute b.1,← commute b.1,← commute b.1,x,z]
  · intro v
    obtain ⟨i,rfl⟩ := b.2 v
    obtain ⟨j,rfl⟩ := a.2 i
    exact ⟨R.turn t j,(commute b.1 s j).symm⟩

theorem propagate (g : Generated R) (a : Good R R.X) (b : Good R R.Y) (c : R.S) :
    Good R c := by
  obtain ⟨w,hw,rfl⟩ := g c
  induction hw with
  | x => exact a
  | y => exact b
  | fire s t hs ht o i j =>
    exact step i j (by rw [say_mean _ _ hs,say_mean _ _ ht]; exact o)

theorem onto_seeds {c : R.S} (g : Generated R) (h : By R c)
    (x : ∃ u, R.turn c u = R.X) (y : ∃ u, R.turn c u = R.Y) : Onto R c := by
  intro v
  obtain ⟨w,hw,rfl⟩ := g v
  induction hw with
  | x => exact x
  | y => exact y
  | fire s t hs ht o i j =>
    obtain ⟨u,eu⟩ := i
    obtain ⟨v,ev⟩ := j
    have d : R.m u ≠ R.m v := (active_iff c u v).mp (by
      rw [eu,ev,say_mean R s hs,say_mean R t ht]; exact o)
    exact ⟨R.op u v,(h u v d).trans (by rw [eu,ev]; rfl)⟩

theorem at_one {s t : R.S} (a : By R s) (o : R.m s ≠ R.m t) :
    R.op s (R.op t s) = R.op (R.op s t) s := by
  have e := a s t o
  have n : R.m (R.op s t) ≠ R.m s := by
    rw [R.m_op _ _ o]; exact (third_ne o).1
  unfold Origin.second turn at e
  rw [if_neg n,if_pos rfl,if_neg o.symm] at e
  exact e.symm

/-- Localize the source round argument (TwoIsForced.lean, lines 76–91).
Only the two actors in the given pair are used. -/
theorem seed_back (k : R.KeepsSecond) {s t : R.S}
    (a : By R s) (b : By R t) (o : R.m s ≠ R.m t) : R.op (R.op t s) t = s := by
  have u : R.m (R.op t s) ≠ R.m t := by rw [R.m_op _ _ o.symm]; exact (third_ne o.symm).1
  have v : R.m s ≠ R.m (R.op t s) := by rw [R.m_op _ _ o.symm]; exact (third_ne o.symm).2.2.1
  have w : R.m (R.op s (R.op t s)) = R.m t := by
    rw [R.m_op _ _ v,R.m_op _ _ o.symm,(third_ne o.symm).2.2.2.2.1]
  have e := b s (R.op t s) v
  unfold Origin.second turn at e
  rw [if_pos w,if_neg o,if_neg u,at_one a o] at e
  have n : R.m (R.op s t) ≠ R.m s := by rw [R.m_op _ _ o]; exact (third_ne o).1
  have m : R.m (R.op (R.op t s) t) = R.m s := by
    rw [← at_one b o.symm,R.m_op _ _ (Ne.symm (changes o)),R.m_op _ _ o,
      (third_ne o).2.2.2.2.1]
  exact k _ _ _ (by rw [m]; exact n) n e.symm

theorem seed_iff (g : Generated R) (k : R.KeepsSecond) :
    R.Carries ↔ By R R.X ∧ By R R.Y := by
  refine ⟨fun h => ⟨h _,h _⟩,?_⟩
  rintro ⟨a,b⟩
  have o : R.m R.X ≠ R.m R.Y := by rw [R.mX,R.mY]; decide
  have other {s t : R.S} (x : By R s) (y : By R t) (n : R.m s ≠ R.m t) :
      ∃ u, R.turn t u = s := by
    have d : R.m (R.op t s) ≠ R.m t := by rw [R.m_op _ _ n.symm]; exact (third_ne n.symm).1
    exact ⟨R.op t s,(show R.turn t (R.op t s) = _ from if_neg d).trans (seed_back k x y n)⟩
  have p := onto_seeds g a ⟨R.X,if_pos rfl⟩ (other b a o.symm)
  have q := onto_seeds g b (other a b o) ⟨R.Y,if_pos rfl⟩
  exact fun c => (propagate g ⟨a,p⟩ ⟨b,q⟩ c).1

#print axioms active_iff
#print axioms commute
#print axioms step
#print axioms propagate
#print axioms onto_seeds
#print axioms at_one
#print axioms seed_back
#print axioms seed_iff
end SeedActors
