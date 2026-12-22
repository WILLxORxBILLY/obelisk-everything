import Model
import MutualRetention
import ObeliskV6.Analysis.Port.Derive

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.One.Law.free
#print axioms Interleave.rival
#print axioms Gate.consequence

namespace Native
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}

-- A comparison has no privileged names if simultaneous exchanges preserve it.
def blind {Y : Type} (H : Op P) (r : P → P → Y) :=
  ∀ u v a b, r (s H u v a) (s H u v b) = r a b

def support (H : Op P) (D : P → P → Prop) :=
  (∀ x, D x x) ∧ blind H D

theorem exchange (h : Axiom H) (m : Room P) {a b c : P} (ab : a ≠ b) (ac : a ≠ c) :
    ∃ t, s H a t a = a ∧ s H a t b = c := by
  let L := ((axiom_iff _).mp h).exchange m
  obtain ⟨t,⟨ne,k⟩,_⟩ := L.center (o:=a) (x:=b) (y:=c) ab.symm ac.symm
  exact ⟨t, (L.fixed _ _ ne.symm _).mpr (Or.inl rfl),k⟩

theorem transit (h : Axiom H) (m : Room P) (a b : P) : ∃ u v, s H u v a = b := by
  by_cases ab : a=b
  · exact ⟨a,a,by simp [ab]⟩
  obtain ⟨c,e,f⟩ := m a b ab
  obtain ⟨t,_,k⟩ := exchange h m e.symm f.symm
  exact ⟨c,t,k⟩

theorem diagonal {Y : Type} (h : Axiom H) (m : Room P)
    {r : P → P → Y} (e : blind H r) (a b c d : P) (k : a=b ↔ c=d) : r a b = r c d := by
  obtain ⟨u,v,f⟩ := transit h m a c
  rw [← e u v a b,f]
  by_cases t : a=b
  · rw [← t,f,← k.mp t]
  have j : c ≠ s H u v b := by
    rw [← f]
    exact (show Function.Involutive (s H u v) from ((axiom_iff _).mp h).twice u v).injective.ne t
  obtain ⟨w,l,g⟩ := exchange h m j (mt k.mpr t)
  rw [← e c w c (s H u v b),l,g]

theorem dichotomy (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D) :
    (∀ x y, D x y ↔ x=y) ∨ ∀ x y, D x y := by
  by_cases f : ∀ x y, D x y
  · exact Or.inr f
  push Not at f
  obtain ⟨a,b,k⟩ := f
  have ab : a ≠ b := fun z => k (z ▸ d.1 a)
  left;intro x y
  by_cases t : x=y
  · subst y;simp [d.1 x]
  rw [diagonal h m d.2 x y a b (iff_of_false t ab)]
  exact iff_of_false k t

def distinct (D : P → P → Prop) := ∃ x y, D x ≠ D y

theorem atom (h : Axiom H) (m : Room P) {D : P → P → Prop}
    (d : support H D) (a : distinct D) : ∀ x y, D x y ↔ x=y := by
  rcases dichotomy h m d with k|k
  · exact k
  obtain ⟨x,y,e⟩ := a
  apply False.elim;apply e;funext z
  exact propext (iff_of_true (k x z) (k y z))

def path (H : Op P) (D : P → P → Prop) :=
  ∀ x y, D x y → y=x ∨ ∃ a b, D x a ∧ D x b ∧ s H a b x = y
def exclusive (D : P → P → Prop) := ∀ x y, x ≠ y → ∀ z, D x z → ¬D y z

theorem reachable (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D) :
    path H D := by
  intro x y e
  rcases dichotomy h m d with a|a
  · exact Or.inl ((a x y).mp e).symm
  obtain ⟨u,v,k⟩ := transit h m x y
  exact Or.inr ⟨u,v,a x u,a x v,k⟩

theorem separate (h : Axiom H) (m : Room P) {D : P → P → Prop}
    (d : support H D) (a : distinct D) : exclusive D := by
  intro x y k z b c
  exact k (((atom h m d a x z).mp b).trans ((atom h m d a y z).mp c).symm)

theorem fullRival {H : Op P} {x y : P} (a : x ≠ y) :
    support H (fun _ _ => True) ∧ ¬exclusive (P:=P) (fun _ _ => True) :=
  ⟨⟨fun _ => trivial, fun _ _ _ _ => rfl⟩,fun g => g x y a x trivial trivial⟩
theorem minimalPort :
    Axiom (Seed.rule true) ∧ support (Seed.rule true) (fun _ _ => True) ∧
      ¬exclusive (P:=Bool) (fun _ _ => True) :=
  ⟨Seed.both true,fullRival (show false ≠ true by decide)⟩

-- A single lost distinction in an exchange-compatible code forces all of them to disappear.
def respects {Y : Type} (H : Op P) (r : P → Y) :=
  ∀ u v, Return.solve r (fun x => r (s H u v x))
theorem rigid {Y : Type} (h : Axiom H) (m : Room P) {r : P → Y} (e : respects H r) :
    Function.Injective r ∨ ∀ x y, r x = r y := by
  have d : support H (fun a b => r a = r b) := by
    refine ⟨fun _ => rfl,?_⟩
    intro u v a b;apply propext
    have k := e u v
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
    constructor
    · intro t
      have j := k _ _ t
      rwa [((axiom_iff _).mp h).twice,((axiom_iff _).mp h).twice] at j
    · exact k a b
  exact (dichotomy h m d).imp (fun k _ _ => (k _ _).mp) id

theorem fullMemory {H : Op P} : respects H id := by
  intro u v
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro a b e;exact congrArg (s H u v) e

theorem collisionMove {Y : Type} (h : Axiom H) (m : Room P)
    {r : P → Y} (e : ¬Function.Injective r) (d : ¬∀ x y, r x = r y) :
    ∃ u v x y, r x = r y ∧ r (s H u v x) ≠ r (s H u v y) := by
  by_contra! k
  have j : respects H r := by
    intro u v;rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    exact k u v
  exact (rigid h m j).elim e d

theorem cellBan (h : Axiom H) (m : Room P) {D : P → P → Prop} (d : support H D)
    {x y z : P} (a : x ≠ y) (i : D x y) (j : ¬D x z) : False :=
  (dichotomy h m d).elim (fun k => a ((k x y).mp i)) (fun k => j (k x z))

end
end Native
