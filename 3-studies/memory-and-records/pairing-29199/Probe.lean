import Obelisk
namespace Pairing
variable {X Y : Type}
-- Reachability in the strict improvement system, including zero steps.
inductive Path (s : X → X → Prop) : X → X → Prop where
| stay (a) : Path s a a
| step {a b c} : s a b → Path s b c → Path s a c

def EndAt (s : X → X → Prop) (a b : X) := Path s a b ∧ ∀ c, ¬s b c

theorem unique (s : X → X → Prop) (h : X → Nat)
    (down : ∀ a b, s a b → h b < h a)
    (join : ∀ a b c, s a b → s a c → ∃ d, Path s b d ∧ Path s c d)
    (finish : ∀ a, ∃ b, EndAt s a b)
    (a b c : X) (p : EndAt s a b) (q : EndAt s a c) : b = c := by
  induction a using (measure h).wf.induction generalizing b c with
  | h a ih =>
    obtain ⟨u,hb⟩ := p
    obtain ⟨v,hc⟩ := q
    cases u with
    | stay =>
      cases v with
      | stay => rfl
      | step e _ => exact (hb _ e).elim
    | @step _ x _ e f =>
      cases v with
      | stay => exact (hc _ e).elim
      | @step _ y _ g i =>
        obtain ⟨z,j,k⟩ := join _ _ _ e g
        obtain ⟨t,l,m⟩ := finish z
        have cat : ∀ {u v w}, Path s u v → Path s v w → Path s u w := by
          intro u v w uv vw
          induction uv with
          | stay => exact vw
          | step r _ hyp => exact .step r (hyp vw)
        exact (ih x (down _ _ e) b t ⟨f,hb⟩ ⟨cat j l,m⟩).trans
          (ih y (down _ _ g) t c ⟨cat k l,m⟩ ⟨i,hc⟩)

theorem recover (s : X → X → Prop) (read : X → Y) (nf : X → X)
    (endAt : ∀ a, EndAt s a (nf a))
    (un : ∀ a b c, EndAt s a b → EndAt s a c → b = c)
    (connected : ∀ f : X → X, (∀ a b, s a b → f a = f b) →
      ∀ a b, read a = read b → f a = f b) :
    ∃ d : {y // ∃ x, read x = y} → X, ∀ x, d ⟨read x,x,rfl⟩ = nf x := by
  apply (Obelisk.recovery_iff_constant_on_fibres read nf).mpr
  apply connected
  intro a b e
  exact un a _ _ (endAt a) ⟨.step e (endAt b).1,(endAt b).2⟩
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms unique
#print axioms recover
#print axioms Obelisk.fourBin_paired_pooled_witness
end Pairing
