import Obelisk.Recovery

namespace Boundary
def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

-- An experiment holds the port values, replacing their equations.
-- Every port value already has one feasible passive completion.
variable {X P : Type}
theorem control (port : X → P) (passive kept : X → Prop)
    (sub : ∀ x, passive x → kept x)
    (onto : ∀ p, ∃ x, passive x ∧ port x = p)
    (obs : Recovers (fun x : {x // passive x} => port x.val) Subtype.val) :
    Recovers (fun x : {x // kept x} => port x.val) Subtype.val ↔
      ∀ x, kept x → passive x := by
  unfold Recovers at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at obs ⊢
  constructor
  · intro h x hx
    obtain ⟨y,hy,eq⟩ := onto (port x)
    have e : y = x := h ⟨y,sub y hy⟩ ⟨x,hx⟩ eq
    exact e ▸ hy
  · intro all a b eq
    exact obs ⟨a.val, all _ a.property⟩ ⟨b.val,all _ b.property⟩ eq

-- A,B,D are the ports. C,E remain under their equations.
abbrev State := Bool × Bool × Bool × Bool × Bool
def read (x : State) := (x.1,x.2.1,x.2.2.2.1)
def kept (right : Bool) (x : State) :=
  let (a,b,c,d,e) := x
  c = (if right then d != e else a != b) ∧ e = (c != d)
def passive (right : Bool) (x : State) :=
  let (a,b,c,d,e) := x
  kept right x ∧ a = (b != c) ∧ b = (a != c) ∧ d = (c != e)

theorem same : passive false = passive true := by
  funext x
  apply propext
  obtain ⟨a,b,c,d,e⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> unfold passive kept <;> decide

theorem controlsLeft :
    Recovers (fun x : {x // kept false x} => read x.val) Subtype.val := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨a,b,c,d,e⟩,h⟩ ⟨⟨u,v,w,y,z⟩,k⟩ eq
  unfold kept at h k
  simp [read] at *
  grind

theorem observes (side : Bool) :
    Recovers (fun x : {x // passive side x} => read x.val) Subtype.val := by
  have h : passive side = passive false := by cases side <;> first | rfl | exact same.symm
  rw [h]
  have l := (Obelisk.recovery_iff_constant_on_fibres _ _).mp controlsLeft
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y eq
  exact l ⟨x.val,x.property.1⟩ ⟨y.val,y.property.1⟩ eq

theorem rightFails :
    ¬ Recovers (fun x : {x // kept true x} => read x.val) Subtype.val := by
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
    ⟨(false,false,false,false,false),by unfold kept; decide⟩
    ⟨(false,false,true,false,true),by unfold kept; decide⟩ rfl
  contradiction

theorem oneBit :
    Recovers (fun x : {x // kept true x} => (read x.val,x.val.2.2.1)) Subtype.val := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨a,b,c,d,e⟩,h⟩ ⟨⟨u,v,w,y,z⟩,k⟩ eq
  unfold kept at h k
  simp [read] at *
  grind
end Boundary
