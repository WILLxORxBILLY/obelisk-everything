import Obelisk
import Threefold
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap Anonymous
noncomputable section
variable {V : Type} {G : Blind.Graph V}

-- The output is one Boolean row per intermediate. Neither end is chosen.
def tripleRow (x : V) (r : View G) (z v : V) :=
  G z x ∧ G z v ∧ counting r.val (spin r) z x v 1 3

def tripling (G : Blind.Graph V) (x z v : V) :=
  G z x ∧ G z v ∧ ratioQuery G z x v 1 3

theorem read_three (r : View G) (k : Exact G) (x : V) :
    tripling G x = tripleRow x r := by
  funext z v
  rw [tripling,query r k]
  rfl

theorem count_pull (r : View G) (u : Equiv.Perm V) (g : Aut G u) (z y : V) (n : ℕ) :
    u (count (spin (pull u g r)) z y n) = count (spin r) (u z) (u y) n := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n hn hs =>
    simp only [count,spin_pull,u.apply_symm_apply,hs,hn]

theorem transported (r : View G) (u : Equiv.Perm V) (g : Aut G u)
    {x z v : V} (t : tripleRow x (pull u g r) z v) : tripleRow (u x) r (u z) (u v) := by
  obtain ⟨zx,zv,y,w,a,b,c,d,e⟩ := t
  have q := congrArg u e
  rw [count_pull,count_pull] at q
  exact ⟨(g _ _).mpr zx,(g _ _).mpr zv,u y,u w,a,b,c,d,q⟩

variable {P : Type} {H : Op P} {a b : P}
variable (h : Axiom H) (m : Room P) (ab : a ≠ b)
include h m ab

theorem actual_three (x z v : Act H) :
    tripleRow x (base h m ab) z v ↔ factor h z x v 1 3 := by
  rw [tripleRow,base_spin]
  rfl

theorem stabilizes_iff :
    Exact (OrderFree (H := H)) ↔
      ∀ u, IsMirror OrderFree (pair H ab) u →
        ∀ z v, factor h z (pair H ab) v 1 3 → factor h z (pair H ab) (u v) 1 3 := by
  let G := OrderFree (H := H)
  let r := base h m ab
  let x := pair H ab
  constructor
  · intro good u k z v t
    have e : r = pull u k.1 r := Subtype.ext (good _ _ r.property (pull u k.1 r).property)
    have s : tripleRow x r z v := (actual_three h m ab _ _ _).mpr t
    rw [e] at s
    have f := transported r u k.1 s
    rw [(k.2.2 x).mpr (.inl rfl),(k.2.2 z).mpr (.inr ((PortChoice.reverse _ _).mp t.1))] at f
    exact (actual_three h m ab _ _ _).mp f
  intro stable
  apply (four_iff h m ab).mpr
  intro u k d ad bd neq
  obtain ⟨z,f⟩ := triples_four h m ab ad bd neq
  have s := stable u k z _ f
  rcases at_most h m f s with e|e
  · have m' := (k.2.2 _).mp e
    rcases m' with eq|edge
    · exact (directionless h m f eq.symm).elim
    exact (no_triangle h m f.1 ⟨_,edge,f.2.1⟩).elim
  change turn h x (u (pair H neq)) = pair H neq
  rw [e]
  exact turn_twice h _ _

theorem one_factor :
    let G := OrderFree (H := H)
    let x := pair H ab
    (∃ d : {g // ∃ _w : View G, G = g} → Blind.Graph (Act H),
      ∀ w : View G, d ⟨G,w,rfl⟩ = tripleRow x w) ↔ Exact G := by
  intro G x
  rw [Obelisk.recovery_iff_constant_on_fibres (fun _ : View G => G) (tripleRow x)]
  constructor
  · intro same
    apply (stabilizes_iff h m ab).mpr
    intro u k z v t
    let r := base h m ab
    have s : tripleRow x r z v := (actual_three h m ab _ _ _).mpr t
    rw [same r (pull u k.1 r) rfl] at s
    have f := transported r u k.1 s
    rw [(k.2.2 x).mpr (.inl rfl),(k.2.2 z).mpr (.inr ((PortChoice.reverse _ _).mp t.1))] at f
    exact (actual_three h m ab _ _ _).mp f
  exact fun e r s _ => (read_three r e _).symm.trans (read_three s e _)

theorem actual_collision (bad : ¬ Exact (OrderFree (H := H))) :
    ∃ (u : Equiv.Perm (Act H)) (k : IsMirror OrderFree (pair H ab) u) (z v : Act H),
      tripleRow (pair H ab) (base h m ab) z v ∧
      ¬ tripleRow (pair H ab) (pull u k.1 (base h m ab)) z v := by
  have t := mt (stabilizes_iff h m ab).mpr bad
  push Not at t
  obtain ⟨u,k,z,v,f,n⟩ := t
  refine ⟨u,k,z,v,(actual_three h m ab _ _ _).mpr f,?_⟩
  intro alt
  have g := transported _ u k.1 alt
  rw [(k.2.2 _).mpr (.inl rfl),(k.2.2 z).mpr (.inr ((PortChoice.reverse _ _).mp f.1))] at g
  exact n ((actual_three h m ab _ _ _).mp g)
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.read_three
#print axioms AnonymousScale.count_pull
#print axioms AnonymousScale.transported
#print axioms AnonymousScale.actual_three
#print axioms AnonymousScale.stabilizes_iff
#print axioms AnonymousScale.one_factor
#print axioms AnonymousScale.actual_collision
