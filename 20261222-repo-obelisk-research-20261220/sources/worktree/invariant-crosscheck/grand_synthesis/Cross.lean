import Ladder

/- Two independent channels in the anonymous graph. A test reports ordinary
   commutation, so equal outputs count as commuting too. -/
namespace Cross
open Obelisk.One PortPairs PortChoice Blind Second AnonymousScale Classical
noncomputable section
variable {V : Type} {G : Blind.Graph V} {x p q : V}

def Pins (G : Blind.Graph V) (x p q : V) : Prop :=
  p ≠ q ∧ G x p ∧ G x q ∧ ∀ y, G y p → G y q → y = x

-- Witnesses exist in the graph even if it has several presentations.
theorem available (r : View G) (x : V) : ∃ p q, Pins G x p q := by
  have hit : ∃ y, r.val y x := by
    obtain ⟨_,H,h,m,_,e,_,i⟩ := r.property
    obtain ⟨a,b,ab,t⟩ := (e x).property
    obtain ⟨c,ac,bc⟩ := m a b ab
    obtain ⟨y,ey⟩ := e.surjective (pair H ac)
    refine ⟨y,(i y x).mpr ?_⟩
    rw [ey,show e x = pair H ab from Subtype.ext t]
    exact corner h m ac ab bc.symm
  obtain ⟨y,k⟩ := hit
  obtain ⟨p,q,_,_,f⟩ := fork_at r y x k
  exact ⟨p,q,f⟩

theorem identify (r : View G) (t : Pins G x p q) (z : V) :
    cell G z p ∧ cell G z q ↔ z = x := by
  obtain ⟨d,h,k,j⟩ := t
  constructor
  · rintro ⟨a,b⟩
    rcases a with rfl|a <;> rcases b with rfl|b
    · exact (d rfl).elim
    · exact (independent r h k b).elim
    · exact (independent r k h a).elim
    · exact j _ a b
  rintro rfl
  exact ⟨.inr h,.inr k⟩

theorem compare (r : View G) (t : Pins G x p q) (z : V)
    {v : Equiv.Perm V} (av : Aut G v) :
    cell G z (v p) ∧ cell G z (v q) ↔ z = v x := by
  obtain ⟨w,rfl⟩ := v.surjective z
  simp only [cell, v.injective.eq_iff, av w p, av w q]
  exact identify r t w

theorem common (r : View G) (u : V → V) {v : Equiv.Perm V} (av : Aut G v) :
    (∀ x y, G x y → cell G (u x) (v y)) ↔ u = ⇑v := by
  constructor
  · intro hp
    funext x
    obtain ⟨p,q,t⟩ := available r x
    exact (compare r t _ av).mp ⟨hp x p t.2.1,hp x q t.2.2.1⟩
  rintro rfl x y e
  exact .inr ((av x y).mpr e)

-- A contact promise is explicit. The basic two-test result above does not use it.
theorem shared_pole (r : View G) (edge : G x p) (z : V)
    {v : Equiv.Perm V} (av : Aut G v) (promise : z = v x ∨ r.val z (v x)) :
    cell G z (v p) ↔ z = v x := by
  have hit : G (v p) (v x) := (av p x).mpr (rev r edge)
  refine ⟨fun test => promise.resolve_right ?_,fun eq =>
    .inr (eq.symm ▸ (av x p).mpr edge)⟩
  intro positive
  have tx : cell G (v p) z := test.elim (fun e => .inl e.symm) (fun k => .inr (rev r k))
  obtain ⟨_,_,h,m,_,e,g,i⟩ := r.property
  apply Blind.disjoint_cell h m (e z) (e (v p)) _ (e (v x))
    (.inr ((g _ _).mp hit)) ((i _ _).mp positive)
  exact tx.elim (fun t => .inl (congrArg e t)) (fun t => .inr ((g _ _).mp t))

abbrev Channel (G : Blind.Graph V) := {u : Equiv.Perm V // Aut G u}
abbrev Trial (G : Blind.Graph V) := Channel G × Channel G
def test (x p : V) (a : Trial G) : Bool := decide (cell G (a.1.val x) (a.2.val p))
def same (x : V) (a : Trial G) : Bool := decide (a.1.val x = a.2.val x)
def reads (G : Blind.Graph V) (x p q : V) (a : Trial G) :=
  (test x p a, test x q a)

theorem both (r : View G) (t : Pins G x p q) (a : Trial G) :
    same x a = (test x p a && test x q a) := by
  apply Bool.eq_iff_iff.mpr
  simp only [same, test, Bool.and_eq_true, decide_eq_true_eq]
  exact (compare r t _ a.2.property).symm

theorem two_suffice (r : View G) (t : Pins G x p q) :
    ∃ d : {y // ∃ a, reads G x p q a = y} → Bool,
      ∀ a, d ⟨_,a,rfl⟩ = same x a := by
  rw [Obelisk.recovery_iff_constant_on_fibres (reads G x p q) (same x)]
  intro a b e
  exact (both r t a).trans ((congrArg (fun k : Bool × Bool => k.1 && k.2) e).trans
    (both r t b).symm)

-- One arbitrary known edge fails even with both channels automorphisms.
theorem one_fails (r : View G) (h : G x p) :
    ¬ ∃ d : {y // ∃ a : Trial G, test x p a = y} → Bool,
      ∀ a : Trial G, d ⟨_,a,rfl⟩ = same x a := by
  rw [Obelisk.recovery_iff_constant_on_fibres (test (G := G) x p) (same x)]
  intro constant
  obtain ⟨c,d,cd,pc,pd,_⟩ := available r p
  have alt : ∃ y, y ≠ x ∧ G y p := by
    by_cases k : c = x
    · exact ⟨d,by rw [← k]; exact cd.symm,rev r pd⟩
    exact ⟨c,k,rev r pc⟩
  obtain ⟨y,n,yp⟩ := alt
  obtain ⟨u,au,ux⟩ := Blind.transitive r.property x y
  let I : Channel G := ⟨Equiv.refl V,fun _ _ => Iff.rfl⟩
  let U : Channel G := ⟨u,au⟩
  have t := constant (I,I) (U,I) (by simp [test,I,U,cell,ux,h,yp])
  simp [same,I,U,ux,n] at t

end
end Cross
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cross.available
#print axioms Cross.identify
#print axioms Cross.compare
#print axioms Cross.common
#print axioms Cross.shared_pole
#print axioms Cross.both
#print axioms Cross.two_suffice
#print axioms Cross.one_fails
