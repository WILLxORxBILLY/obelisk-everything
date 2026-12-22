import SharedReference
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms RationalPorts.sentence
#print axioms Orbit.maximal
#print axioms Orbit.price

namespace Tandem
open RefFrame Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}
abbrev Pair (H : Op P) := Aut H × Aut H
def diag (H : Op P) (v : Pair H) := v.1 = v.2
def change (a b : Aut H) (v : Pair H) : Pair H := (join a v.1,join b v.2)
def rel (v : Pair H) := Gauge.rel v.1 v.2
def closed (a b : Aut H) (R : Pair H → Prop) := ∀ v, R v → R (change a b v)
def covers (R : Pair H → Prop) := ∀ e, R (e,e)
def invol (a : Aut H) := ∀ x, a.val (a.val x) = x
theorem swap (q : Axiom H) (a b : P) : invol (exchange q a b) :=
  ((axiom_iff H).mp q).twice a b
theorem cancel (e : Aut H) {a b : Aut H} : join a e = join b e ↔ a=b :=
  ⟨fun d => RefFrame.ext fun x => e.val.injective (congrArg (fun g : Aut H => g.val x) d),
   fun d => by rw [d]⟩
theorem undo {a : Aut H} (u : invol a) (e : Aut H) : join a (join a e) = e :=
  RefFrame.ext fun x => congrArg e.val (u x)
theorem twice {a b : Aut H} (u : invol a) (v : invol b) :
    Function.Involutive (change a b) :=
  fun p => Prod.ext (undo u p.1) (undo v p.2)
theorem stable (a b : Aut H) : closed a b (diag H) ↔ a=b := by
  constructor
  · intro d
    exact (cancel _).mp (d (identity H,identity H) rfl)
  · rintro rfl ⟨e,f⟩ (t : e=f)
    exact (cancel e).mpr rfl |>.trans (congrArg (join a) t)
theorem rigidPair (q : Axiom H) (m : Room P) {a b c d : P} (ab : a ≠ b) (cd : c ≠ d) :
    exchange q a b = exchange q c d ↔ (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have law := (axiom_iff H).mp q
  constructor
  · intro k
    have p (x : P) (u : x=a ∨ x=b) : x=c ∨ x=d := by
      apply (law.fixed m c d cd x).mp
      change (exchange q c d).val x=x
      rw [← k]
      exact (law.fixed m a b ab x).mpr u
    rcases p a (.inl rfl) with ac|ad <;> rcases p b (.inr rfl) with bc|bd
    · exact (ab (ac.trans bc.symm)).elim
    · exact .inl ⟨ac,bd⟩
    · exact .inr ⟨ad,bc⟩
    · exact (ab (ad.trans bd.symm)).elim
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · rfl
    · exact RefFrame.ext (law.sym _ _)
theorem twoPort (q : Axiom H) {a b c d : P} (ab : a ≠ b) (ac : a ≠ c)
    (bc : b ≠ c) (cd : c ≠ d) :
    exchange q a b ≠ exchange q c d := by
  have m := of_triple ab ac bc
  intro h
  exact ((rigidPair q m ab cd).mp h).elim (fun r => ac r.1) (fun r => bc r.2)

-- No common axis or special choice of initial relative placement is needed.
theorem intrinsic (q : Axiom H) {a b c d : P} (e f : Aut H)
    (ab : a ≠ b) (cd : c ≠ d) (ac : e.val a ≠ f.val c) (bc : e.val b ≠ f.val c) :
    rel (change (exchange q a b) (exchange q c d) (e,f)) ≠ rel (e,f) := by
  intro eq
  obtain ⟨g,u,v⟩ := (Gauge.complete e f _ _).mp eq.symm
  have left (x : P) : g.val (e.val x)=e.val (s H a b x) :=
    congrArg (fun r : Aut H => r.val x) u
  have right (x : P) : g.val (f.val x)=f.val (s H c d x) :=
    congrArg (fun r : Aut H => r.val x) v
  have m := of_triple (e.val.injective.ne ab) ac bc
  have w : s H (e.val a) (e.val b) (f.val c) = f.val c := by
    have z := left (e.val.symm (f.val c))
    rw [e.property,Equiv.apply_symm_apply,right,
      (((axiom_iff H).mp q).fixed m c d cd c).mpr (.inl rfl)] at z
    exact z.symm
  exact (q.fourth _ _ _ (e.val.injective.ne ab) ac bc).2.2.1 w

variable {a b : Aut H} {R : Pair H → Prop}
def patch (a b : Aut H) (v : Pair H) := diag H v ∨ ∃ e, v=change a b (e,e)
theorem least (u : invol a) (v : invol b) :
    covers (patch a b) ∧ closed a b (patch a b) ∧
    ∀ S : Pair H → Prop, covers S → closed a b S → ∀ z, patch a b z → S z := by
  refine ⟨fun _ => .inl rfl,?_,?_⟩
  · rintro ⟨e,f⟩ (d|⟨g,k⟩)
    · change e=f at d
      subst f; exact .inr ⟨e,rfl⟩
    · rw [k,twice u v];exact .inl rfl
  · rintro S c t ⟨e,f⟩ (d|⟨g,k⟩)
    · change e=f at d
      subst f;exact c _
    · rw [k];exact t _ (c _)

def delta (a b : Aut H) := Gauge.rel a b
theorem delta_eq (a b : Aut H) : delta a b=identity H ↔ a=b := by
  constructor
  · intro d;apply RefFrame.ext;intro x
    have k := Gauge.coord a b x
    rw [show Gauge.rel a b = identity H from d] at k
    exact k
  · rintro rfl;exact RefFrame.ext fun _ => a.val.symm_apply_apply _
theorem alternatives (a b : Aut H) (e f : Aut H) :
    patch a b (e,f) ↔ f=e ∨ f=join (delta a b) e := by
  constructor
  · rintro (t|⟨g,d⟩)
    · exact Or.inl (Eq.symm t)
    · obtain ⟨w,z⟩ := Prod.mk.inj d
      change e = join a g at w
      change f = join b g at z
      rw [w,z]
      exact Or.inr (RefFrame.ext fun x => congrArg g.val (Gauge.coord a b x).symm)
  · rintro (rfl|rfl)
    · exact Or.inl rfl
    · refine Or.inr ⟨join (inverse a) e,Prod.ext ?_ rfl⟩
      exact RefFrame.ext fun x => congrArg e.val (a.val.symm_apply_apply x).symm

def first (z : {v // R v}) := z.val.1
def second (z : {v // R v}) := z.val.2
def aligned (z : {v // R v}) := diag H z.val
def phase (z : {v // R v}) : Bool := by classical exact decide (aligned z)
theorem collision (c : covers R) (k : closed a b R) (d : a ≠ b) :
    ¬Return.solve (@first P H R) aligned ∧ ¬Return.solve (@second P H R) aligned := by
  let x := identity H
  let w : {v // R v} := ⟨change a b (x,x),k _ (c _)⟩
  have fail : ¬aligned w := fun t => d ((cancel x).mp t)
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun t => fail ((t w ⟨(_, _),c _⟩ rfl).mpr rfl),
    fun t => fail ((t w ⟨(_, _),c _⟩ rfl).mpr rfl)⟩

theorem bitRepairs (a b : Aut H) :
    Return.solve (fun z : {v // patch a b v} => (first z,phase z)) id := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨e,f⟩,p⟩ ⟨⟨g,h⟩,q⟩ eq
  obtain ⟨s,t⟩ := Prod.mk.inj eq
  change e=g at s
  subst g
  have w : e=f ↔ e=h := by
    by_cases u : e=f <;> by_cases v : e=h <;> simp [phase,aligned,diag,u,v] at t ⊢ <;> assumption
  apply Subtype.ext;refine Prod.ext rfl ?_
  change f=h
  rcases (alternatives _ _ _ _).mp p with rfl|rfl <;>
    rcases (alternatives _ _ _ _).mp q with t|t
  · exact t.symm
  · exact w.mp rfl
  · exact (w.mpr t.symm).symm.trans t.symm
  · exact t.symm
end
end Tandem
