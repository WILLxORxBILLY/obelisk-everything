import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#check ObeliskSearch.memory_iff
theorem continuationProbe {P I : Type} {E : I → P → Prop} (h : ObeliskSearch.Irredundant E)
    (s t : P → Prop) (a : ObeliskSearch.SameFuture E s t) (i : I) :
    ObeliskSearch.Hit (E i) s ↔ ObeliskSearch.Hit (E i) t :=
  (ObeliskSearch.memory_iff h s t).mp a i
#print axioms continuationProbe
#print axioms Seed.fixedExactly
