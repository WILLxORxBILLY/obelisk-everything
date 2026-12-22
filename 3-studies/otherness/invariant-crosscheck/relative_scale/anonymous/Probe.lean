import Obelisk
import Ladder

namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap
noncomputable section
variable {V : Type} {G : Graph V} {x a b c d : V}

-- Only adjacency, equality and bijections of the given vertices.
def otherImage (G : Graph V) (b a c : V) :=
  c ≠ a ∧ ∃ f : V ≃ V, pinned G b f ∧ f a = c

def ambiguous (G : Graph V) (b : V) :=
  {a | uniquePath G b a ∧ ∃ c d, otherImage G b a c ∧ otherImage G b a d ∧ c ≠ d}

def graphStep (G : Graph V) (x a b c : V) :=
  G x a ∧ G x b ∧ uniquePath G b a ∧ otherImage G b a c

theorem available (r : View G) (k : uniquePath G b a) : otherImage G b a (spin r b a) :=
  ⟨fun t => k.1 (((mirror r b).2.2 a).mp t),spin r b,is_pin (mirror r b),rfl⟩

theorem forced_here (r : View G) (n : a ∉ ambiguous G b) :
    graphStep G x a b c ↔ stepTable r x a b c := by
  constructor
  · rintro ⟨u,v,p,e⟩
    exact (one_row r u v p).mpr (not_not.mp (fun ne => n ⟨p,_,_,available r p,e,ne⟩))
  rintro h
  obtain ⟨u,v,_,p,_⟩ := And.intro h.1 h.2
  exact ⟨u,v,p,((one_row r u v p).mp h) ▸ available r p⟩

theorem sparse (r : View G) (b : V) :
    Exact G ↔ (ambiguous G b).Finite := by
  constructor
  · intro good
    have k := (one_cell r.property b).mp good
    apply Set.finite_empty.subset
    rintro a ⟨_,c,d,⟨ca,u,pu,uc⟩,⟨da,v,pv,vd⟩,cd⟩
    have e := k u v pu pv (fun i => ca (uc.symm.trans (by rw [i]; rfl)))
      (fun i => da (vd.symm.trans (by rw [i]; rfl)))
    exact (cd (uc.symm.trans ((DFunLike.congr_fun e a).trans vd))).elim
  intro small
  apply (two_mirrors r.property b).mpr
  apply (bottleneck r b).mpr
  intro u v h k
  apply small.subset
  rintro a ⟨p,ne⟩
  exact ⟨p,_,_,⟨fun e => p.1 ((h.2.2 a).mp e),u,is_pin h,rfl⟩,
    ⟨fun e => p.1 ((k.2.2 a).mp e),v,is_pin k,rfl⟩,ne⟩

theorem graph_decoder (r : View G) (good : Exact G) : graphStep G = stepTable r := by
  funext x a b c
  apply propext
  apply forced_here r
  rintro ⟨_,i,j,⟨ia,u,pu,ui⟩,⟨ja,v,pv,vj⟩,ij⟩
  have e := (one_cell r.property b).mp good u v pu pv
    (fun f => ia (ui.symm.trans (by rw [f]; rfl)))
    (fun f => ja (vj.symm.trans (by rw [f]; rfl)))
  exact ij (ui.symm.trans ((DFunLike.congr_fun e a).trans vj))

abbrev AnswersOf (V : Type) := V → V → V → V → Prop
def record (G : Graph V) (_ : View G) := G

theorem scale_iff (r : View G) (b : V) :
    (∃ d : {g // ∃ w, record G w = g} → AnswersOf V,
      ∀ w, d ⟨record G w,w,rfl⟩ = stepTable w) ↔ (ambiguous G b).Finite := by
  rw [Obelisk.recovery_iff_constant_on_fibres (record G) stepTable,← sparse r b]
  exact ⟨fun h _ _ u v => congrArg Subtype.val (inject G (h ⟨_,u⟩ ⟨_,v⟩ rfl)),
    fun h u v _ => (graph_decoder u h).symm.trans (graph_decoder v h)⟩

theorem minimum {A : Type} (tag : View G → A) :
    (∃ d : {g // ∃ w, (record G w,tag w) = g} → AnswersOf V,
      ∀ w, d ⟨(record G w,tag w),w,rfl⟩ = stepTable w) ↔ Function.Injective tag := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (record G w,tag w)) stepTable]
  exact ⟨fun h _ _ t => inject G (h _ _ (Prod.ext rfl t)),
    fun h _ _ t => congrArg stepTable (h (Prod.mk.inj t).2)⟩

theorem finite_cost (r : View G) (b : V) :
    (∃ (A : Type) (_ : Finite A) (tag : View G → A),
      ∃ d : {g // ∃ w, (record G w,tag w) = g} → AnswersOf V,
      ∀ w, d ⟨(record G w,tag w),w,rfl⟩ = stepTable w) ↔ (ambiguous G b).Finite := by
  rw [← sparse r b,← Second.recovery r,one_or_infinite r]
  constructor
  · rintro ⟨A,f,t,h⟩
    let _ := f
    exact Finite.of_injective t ((minimum t).mp h)
  intro f
  exact ⟨View G,f,id,(minimum id).mpr Function.injective_id⟩

theorem attaining (G : Graph V) :
    ∃ d : {g // ∃ w : View G, (record G w,stepTable w) = g} → Graph V,
      ∀ w, d ⟨(record G w,stepTable w),w,rfl⟩ = w.val := by
  rw [Obelisk.recovery_iff_constant_on_fibres
    (fun w : View G => (record G w,stepTable w)) Subtype.val]
  exact fun _ _ t => congrArg Subtype.val (inject G (Prod.mk.inj t).2)

-- A side observation may be a relation or an arbitrary code.
theorem single_price (x a b c : V) :
    (∃ d : {g // ∃ w : View G, (record G w,decide (stepTable w x a b c)) = g} → Prop,
      ∀ w, d ⟨(record G w,decide (stepTable w x a b c)),w,rfl⟩ = stepTable w x a b c) ∧
    ((∃ d : {g // ∃ w, record G w = g} → Prop,
      ∀ w, d ⟨record G w,w,rfl⟩ = stepTable w x a b c) ↔
      ∀ r s : View G, stepTable r x a b c → stepTable s x a b c) := by
  constructor
  · rw [Obelisk.recovery_iff_constant_on_fibres
      (fun w : View G => (record G w,decide (stepTable w x a b c))) (fun w => stepTable w x a b c)]
    intro r s eq
    apply propext
    simpa only [decide_eq_decide] using (Prod.mk.inj eq).2
  rw [Obelisk.recovery_iff_constant_on_fibres (record G) (fun w => stepTable w x a b c)]
  exact ⟨fun h r s p => h r s rfl ▸ p,fun h r s _ => propext ⟨h r s,h s r⟩⟩
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.available
#print axioms AnonymousScale.forced_here
#print axioms AnonymousScale.sparse
#print axioms AnonymousScale.graph_decoder
#print axioms AnonymousScale.scale_iff
#print axioms AnonymousScale.minimum
#print axioms AnonymousScale.finite_cost
#print axioms AnonymousScale.attaining
#print axioms AnonymousScale.single_price
