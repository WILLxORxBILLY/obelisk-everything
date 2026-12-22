import Obelisk
import Criterion3
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap Anonymous
noncomputable section
variable {V : Type} {G : Blind.Graph V} {x z v : V}

-- A graph condition. All permutation families are considered, without a
-- covariance law connecting the choices at different vertices.
def covered (G : Blind.Graph V) (x : V) :=
  ∀ z, G z x → ∃ v, tripling G x z v

theorem safe (r : View G) (t : tripling G x z v) : tripleRow x r z v := by
  have e := t.2.2 (spin r) (fun y => ⟨(cert r y).1,(cert r y).2.1⟩)
  rw [reads_turns r.property (cert r)] at e
  exact ⟨t.1,t.2.1,e⟩

variable {P : Type} {H : Op P} {a b : P} {X Z W Y : Act H}
    (h : Axiom H) (m : Room P)
include h m

theorem has_factor (e : OrderFree Z X) : ∃ y, factor h Z X y 1 3 := by
  obtain ⟨_,r,rfl,rfl⟩ := generated h m e (show 0 < 1*3 by decide)
  have g := r.pin h m (by decide : 0 < 1*1)
  exact ⟨_,e,g,(two_sides h m r (by decide) (by decide) g).mpr (.inl rfl)⟩

theorem forced_pair (ab : a ≠ b) (u : Equiv.Perm (Act H))
    (k : IsMirror OrderFree (pair H ab) u)
    (e : tripling OrderFree (pair H ab) Z Y) :
    u Y = turn h (pair H ab) Y := by
  let r := base h m ab
  have t := (actual_three h m ab _ _ _).mp (safe r e)
  have s := transported r u k.1 (safe (pull u k.1 r) e)
  rw [(k.2.2 _).mpr (.inl rfl),(k.2.2 Z).mpr (.inr ((PortChoice.reverse _ _).mp t.1))] at s
  rcases at_most h m t ((actual_three h m ab _ _ _).mp s) with f|f
  · rcases (k.2.2 _).mp f with p|p
    · exact (directionless h m t p.symm).elim
    exact (no_triangle h m t.1 ⟨_,p,t.2.1⟩).elim
  exact f

theorem edge_test (ab : a ≠ b) :
    covered OrderFree (pair H ab) ↔ Exact (OrderFree (H := H)) := by
  constructor
  · intro cov
    apply (stabilizes_iff h m ab).mpr
    intro u k z v f
    obtain ⟨y,e⟩ := cov z f.1
    have t := (actual_three h m ab _ _ _).mp (safe (base h m ab) e)
    have g := forced_pair h m ab u k e
    rcases at_most h m t f with eq|eq
    · rw [eq]
      have s := transported (base h m ab) u k.1 (safe (pull u k.1 (base h m ab)) e)
      rw [(k.2.2 _).mpr (.inl rfl),(k.2.2 z).mpr (.inr ((PortChoice.reverse _ _).mp t.1))] at s
      exact (actual_three h m ab _ _ _).mp s
    rw [eq,← g,k.2.1 y]
    exact t
  intro good z hz
  obtain ⟨y,f⟩ := has_factor h m hz
  refine ⟨y,?_⟩
  rw [read_three (base h m ab) good,actual_three h m ab]
  exact f

theorem disjoint_alternatives (ab : a ≠ b) (bad : ¬ Exact (OrderFree (H := H))) :
    ∃ (u : Equiv.Perm (Act H)) (k : IsMirror OrderFree (pair H ab) u)
        (z : Act H), OrderFree z (pair H ab) ∧
      (∀ y, tripleRow (pair H ab) (base h m ab) z y →
        ¬ tripleRow (pair H ab) (pull u k.1 (base h m ab)) z y) := by
  have b' := mt (stabilizes_iff h m ab).mpr bad
  push Not at b'
  obtain ⟨u,k,z,v,f,n⟩ := b'
  refine ⟨u,k,z,f.1,?_⟩
  intro y e l
  have t := (actual_three h m ab _ _ _).mp e
  have s := transported _ u k.1 l
  rw [(k.2.2 _).mpr (.inl rfl),(k.2.2 z).mpr (.inr ((PortChoice.reverse _ _).mp t.1))] at s
  have j := (actual_three h m ab _ _ _).mp s
  have g : u y = turn h (pair H ab) y := by
    rcases at_most h m t j with eq|eq
    · rcases (k.2.2 _).mp eq with p|p
      · exact (directionless h m t p.symm).elim
      exact (no_triangle h m t.1 ⟨_,p,t.2.1⟩).elim
    exact eq
  apply n
  rcases at_most h m t f with eq|eq
  · rw [eq]; exact j
  rw [eq,← g,k.2.1 y]
  exact t
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.safe
#print axioms AnonymousScale.has_factor
#print axioms AnonymousScale.forced_pair
#print axioms AnonymousScale.edge_test
#print axioms AnonymousScale.disjoint_alternatives
