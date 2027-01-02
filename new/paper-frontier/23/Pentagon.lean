import Std

namespace Pentagon
-- The relation is commutation on nonscalar 2 by 2 blocks.
theorem impossible {A : Type} (R : A → A → Prop)
    (step : ∀ x y z, R x y → R y z → R x z)
    (a b c d e : A) (ab : R a b) (bc : R b c) (cd : R c d)
    (de : R d e) (ea : ¬ R a e) : False :=
  ea (step a d e (step a c d (step a b c ab bc) cd) de)
#print axioms impossible
end Pentagon
