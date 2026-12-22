import Probe
import Concrete

namespace PortChoice
open Obelisk.One PortPairs Classical
noncomputable section
variable {P Q : Type} {H : Op P} {K : Op Q} {a b c : P}

def Single (f g : Act H) : Prop := B f g = true

def Relabel (e : P ≃ Q) (f : Act H) (u : Act K) : Prop :=
  ∀ x, e (f.val x) = u.val (e x)

theorem transported (e : P ≃ Q) {f g : Act H} {u v : Act K}
    (fu : Relabel e f u) (gv : Relabel e g v) :
    (Contact f g ↔ Contact u v) ∧ (Single f g ↔ Single u v) ∧
      (OrderFree f g ↔ OrderFree u v) := by
  have point (p : P) : f.val p = g.val p ↔ u.val (e p) = v.val (e p) := by
    rw [← fu,← gv,e.injective.eq_iff]
  have same : f = g ↔ u = v := by
    constructor
    · rintro rfl
      apply Subtype.ext
      funext y
      obtain ⟨x,rfl⟩ := e.surjective y
      exact (point x).mp rfl
    · rintro rfl
      exact Subtype.ext (funext fun p => (point p).mpr rfl)
  refine ⟨?_,?_,?_⟩
  · rw [Contact,Contact,ne_eq,ne_eq,same]
    refine and_congr_right fun _ => ⟨?_,?_⟩
    · rintro ⟨p,eq⟩
      exact ⟨e p,(point p).mp eq⟩
    · rintro ⟨y,eq⟩
      obtain ⟨x,rfl⟩ := e.surjective y
      exact ⟨x,(point x).mpr eq⟩
  · simp only [Single,B,decide_eq_true_eq]
    constructor
    · rintro ⟨p,k,uniq⟩
      refine ⟨e p,(point p).mp k,?_⟩
      intro y eq
      obtain ⟨x,rfl⟩ := e.surjective y
      exact congrArg e (uniq x ((point x).mpr eq))
    · rintro ⟨y,k,uniq⟩
      obtain ⟨x,rfl⟩ := e.surjective y
      exact ⟨x,(point x).mpr k,fun z h => e.injective (uniq _ ((point z).mp h))⟩
  · rw [OrderFree,OrderFree,ne_eq,ne_eq,same]
    have order (x : P) :
        f.val (g.val x) = g.val (f.val x) ↔ u.val (v.val (e x)) = v.val (u.val (e x)) := by
      rw [← e.injective.eq_iff (a := f.val (g.val x)) (b := g.val (f.val x)),fu,gv,gv,fu]
    refine and_congr_right fun _ => ⟨?_,fun k x => (order x).mpr (k _)⟩
    intro k y
    obtain ⟨x,rfl⟩ := e.surjective y
    exact (order x).mp (k _)

/-- Extra tests deliberately imposed on both rivals, never hypotheses on the port axiom.
    Even the full response tables may be used by R. -/
def Passes (R : Act H → Act H → Prop) : Prop :=
  (∀ f g, R f g ↔ R g f) ∧
  (∀ f, ¬ R f f) ∧
  (∃ f g, R f g) ∧
  (∃ f g, f ≠ g ∧ ¬ R f g) ∧
  (∀ (e : P ≃ P) f g u v, Relabel e f u → Relabel e g v → (R f g ↔ R u v)) ∧
  (∀ f g, R f g → Contact f g) ∧
  ∀ {p q r : P} (pq : p ≠ q) (pr : p ≠ r), q ≠ r → R (pair H pq) (pair H pr)

section
variable (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
include h ab ac bc

theorem split_contact : ∃ f g : Act H, Contact f g ∧ Via f g ∧ ¬ Single f g := by
  obtain ⟨f,g,n,fa,ga,_,_,k⟩ := double_contact h ab ac bc
  have agree := fa.trans ga.symm
  refine ⟨f,g,⟨n,a,agree⟩,(via_iff h (of_triple ab ac bc) f g).mpr
    ⟨a,agree,fun e => ab (e.symm.trans fa)⟩,?_⟩
  simp [Single,k]

theorem no_contact : ∃ f g : Act H, f ≠ g ∧ ¬ Contact f g ∧ ¬ Via f g := by
  have m := of_triple ab ac bc
  let f := pair H ab
  obtain ⟨g,k⟩ := commute_exists h m f
  refine ⟨f,g,k.1,?_,?_⟩
  · rintro ⟨_,p,eq⟩
    exact disjoint h m f g k p eq
  · intro bad
    obtain ⟨p,eq,_⟩ := (via_iff h m f g).mp bad
    exact disjoint h m f g k p eq

theorem two_readings :
    Passes (Single (H := H)) ∧ Passes (Contact (H := H)) ∧
    Single (H := H) ≠ Contact (H := H) := by
  have m := of_triple ab ac bc
  have sub (f g : Act H) (k : Single f g) : Contact f g :=
    ((elimination h m f g).mpr k).1
  obtain ⟨x,y,n,miss,_⟩ := no_contact h ab ac bc
  have pos : Single (pair H ab) (pair H ac) := corner h m ab ac bc
  constructor
  · refine ⟨fun f g => by rw [Single,Single,sym f g],fun f => by simp [Single,PortPairs.diag],
      ⟨_,_,pos⟩,⟨x,y,n,fun k => miss (sub x y k)⟩,
      fun e _ _ _ _ i j => (transported e i j).2.1,sub,?_⟩
    exact fun pq pr qr => corner h m pq pr qr
  constructor
  · have turn (f g : Act H) (k : Contact f g) : Contact g f := by
      obtain ⟨ne,p,t⟩ := k
      exact ⟨ne.symm,p,t.symm⟩
    refine ⟨fun f g => ⟨turn f g,turn g f⟩,fun _ k => k.1 rfl,⟨_,_,sub _ _ pos⟩,⟨x,y,n,miss⟩,
      fun e _ _ _ _ i j => (transported e i j).1,fun _ _ k => k,?_⟩
    exact fun pq pr qr => sub _ _ (corner h m pq pr qr)
  · obtain ⟨f,g,k,_,no⟩ := split_contact h ab ac bc
    intro e
    rw [e] at no
    exact no k

end

/-- Without any locality restriction, the optional contact and corner clauses leave
    exactly the double contacts undecided. -/
theorem frontier (h : Axiom H) (m : Room P) {R : Act H → Act H → Prop}
    (test : Passes R) (f g : Act H) :
    R f g ↔ Single f g ∨ (Contact f g ∧ Via f g ∧ R f g) := by
  constructor
  · intro k
    have t := test.2.2.2.2.2.1 f g k
    by_cases v : Via f g
    · exact .inr ⟨t,v,k⟩
    · exact .inl ((elimination h m f g).mp ⟨t,v⟩)
  · rintro (k|⟨_,_,k⟩)
    · obtain ⟨p,i,j,ne⟩ := stationary h f g k
      obtain ⟨q,pq,rfl⟩ := rebase h m f i
      obtain ⟨r,pr,rfl⟩ := rebase h m g j
      exact test.2.2.2.2.2.2 pq pr (by rintro rfl; exact ne rfl)
    · exact k


/-- Inclusion among the actual agreement sets of actions. -/
def Atom (f g : Act H) : Prop :=
  Contact f g ∧ ∀ u v : Act H, Contact u v →
    (∀ x, u.val x = v.val x → f.val x = g.val x) →
    ∀ x, f.val x = g.val x → u.val x = v.val x

theorem atomic (h : Axiom H) (m : Room P) (f g : Act H) :
    Atom f g ↔ Single f g := by
  constructor
  · rintro ⟨⟨ne,p,agree⟩,least⟩
    obtain ⟨a,b,ab,_⟩ := f.property
    obtain ⟨q,pq⟩ : ∃ q, p ≠ q := by
      by_cases pa : p = a
      · exact ⟨b,pa.symm ▸ ab⟩
      · exact ⟨a,pa⟩
    obtain ⟨r,pr,qr⟩ := m p q pq
    let u := pair H pq
    let v := pair H pr
    have k : B u v = true := corner h m pq pr qr
    have up : u.val p = v.val p :=
      ((fixed h m pq p).mpr (.inl rfl)).trans ((fixed h m pr p).mpr (.inl rfl)).symm
    obtain ⟨y,_,uniq⟩ := of_decide_eq_true k
    have only (x) (e : u.val x = v.val x) : x = p := (uniq x e).trans (uniq p up).symm
    have sub (x) (e : u.val x = v.val x) : f.val x = g.val x := by rw [only x e,agree]
    have back := least u v ((elimination h m u v).mpr k).1 sub
    exact decide_eq_true ⟨p,agree,fun x e => only x (back x e)⟩
  · intro k
    refine ⟨((elimination h m f g).mpr k).1,?_⟩
    rintro u v ⟨_,y,uv⟩ sub x fg
    obtain ⟨p,_,uniq⟩ := of_decide_eq_true (show B f g = true from k)
    have xy := (uniq x fg).trans (uniq y (sub y uv)).symm
    rw [xy,uv]

theorem rational_rivals :
    Axiom Line.table ∧ Passes (Single (H := Line.table)) ∧
    Passes (Contact (H := Line.table)) ∧ Single (H := Line.table) ≠ Contact (H := Line.table) :=
  ⟨Line.rational_model,two_readings Line.rational_model
    (a := none) (b := some 0) (c := some 1) (by decide) (by decide) (by decide)⟩
end
end PortChoice
-- PRINT
#print axioms PortChoice.transported
#print axioms PortChoice.split_contact
#print axioms PortChoice.no_contact
#print axioms PortChoice.two_readings
#print axioms PortChoice.frontier
#print axioms PortChoice.atomic
#print axioms PortChoice.rational_rivals
