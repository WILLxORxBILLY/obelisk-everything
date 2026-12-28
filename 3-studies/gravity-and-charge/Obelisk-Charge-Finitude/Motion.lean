import Transvection

open Otherness.Return
noncomputable section
namespace Separation
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

def slide (B : LinearMap.BilinForm F V) (a b c x : V) :=
  turn B a (turn B b (turn B c x))

theorem shift (alt : B.IsAlt) {a b c : V}
    (ab : B a b = 1) (bc : B b c = 1) (ac : B a c = 0) :
    slide B a b c a = b ∧ slide B a b c b = c := by
  have ba := (Otherness.Return.symm alt b a).trans ab
  have cb := (Otherness.Return.symm alt c b).trans bc
  have ca := (Otherness.Return.symm alt c a).trans ac
  constructor
  · unfold slide
    rw [miss ac,hit ab,hit (show B (a+b) a = 1 by
      rw [map_add,LinearMap.add_apply,alt.self_eq_zero,ba,zero_add]),
      add_comm a b,add_assoc,double,add_zero]
  · unfold slide
    rw [hit bc,hit (show B (b+c) b = 1 by
      rw [map_add,LinearMap.add_apply,alt.self_eq_zero,cb,zero_add]),
      add_comm b c,add_assoc,double,add_zero,miss ca]

def relay (B : LinearMap.BilinForm F V) (a b c d e x : V) :=
  slide B c d e (slide B b c d (slide B a b c x))

theorem five (alt : B.IsAlt) {a b c d e : V}
    (ab : B a b = 1) (bc : B b c = 1) (cd : B c d = 1) (de : B d e = 1)
    (ac : B a c = 0) (ad : B a d = 0) (ae : B a e = 0)
    (bd : B b d = 0) (be : B b e = 0) (ce : B c e = 0) :
    relay B a b c d e a = d ∧ relay B a b c d e b = e ∧
    B a d = 0 ∧ B a e = 0 ∧ B b d = 0 ∧ B b e = 0 := by
  have h := shift alt ab bc ac
  have k := shift alt bc cd bd
  have j := shift alt cd de ce
  unfold relay
  rw [h.1,h.2,k.1,k.2,j.1,j.2]
  exact ⟨rfl,rfl,ad,ae,bd,be⟩

theorem spectator {a b c d e z : V}
    (sa : B z a = 0) (sb : B z b = 0) (sc : B z c = 0)
    (sd : B z d = 0) (se : B z e = 0) :
    relay B a b c d e z = z := by
  unfold relay slide
  rw [miss sc,miss sb,miss sa,miss sd,miss sc,miss sb,miss se,miss sd,miss sc]

/-- No isometry can send a question out of contact with another one
that it affects, while holding the latter fixed. -/
theorem binding {a b : V} {f : V → V} (pres : ∀ u v, B (f u) (f v) = B u v)
    (fixedB : f b = b) (ab : B a b = 1) : B (f a) b = 1 := by
  have e := pres a b
  rw [fixedB,ab] at e
  exact e

#print axioms shift
#print axioms five
#print axioms spectator
#print axioms binding
end Separation
