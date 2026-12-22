import Obelisk
import PriorOrder
import Concrete

namespace Anonymous
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {V P : Type} {H : Op P} {a b c : P}

/- These definitions have no type of ports, operation or access to evaluations. -/
abbrev Graph (V : Type) := V → V → Prop
def marks (G : Graph V) (t x : V) := t ≠ x ∧ ∃ w, G t w ∧ G x w
def forces (G : Graph V) (x y z : V) := ∀ t, marks G t x → marks G t y → marks G t z
def triple (G : Graph V) (x y z : V) :=
  x ≠ y ∧ y ≠ z ∧ z ≠ x ∧ forces G x y z ∧ forces G y z x ∧ forces G z x y
def touch (G : Graph V) (x y : V) := ∃ z, triple G x y z
def meets (R : Graph V) (x y : V) := x = y ∨ R x y
def fan (R : Graph V) (x y w : V) :=
  meets R w x ∧ meets R w y ∧
    ∃ u, u ≠ x ∧ u ≠ y ∧ u ≠ w ∧ meets R u x ∧ meets R u y ∧ meets R u w
def Ports (R : Graph V) := {S : V → Prop // ∃ x y, R x y ∧ S = fan R x y}
def ordersOf (G R : Graph V) : Table (Ports R) := fun p q =>
  ∃ x y, p.val.1.val x ∧ p.val.2.val x ∧ q.val.1.val y ∧ q.val.2.val y ∧ G x y
def readOp (G R : Graph V) : Op (Ports R) := unpack (ordersOf G R)
def decode (G : Graph V) : Op (Ports (touch G)) := readOp G (touch G)

/- The hypotheses below are verification obligations, outside the decoder. -/
def agrees (H : Op P) : Graph (Act H) := fun x y => B x y = true
def Through (H : Op P) (p : P) (x : Act H) := x.val p = p

section
variable (h : Axiom H) (m : Room P)
include h m

theorem hits (w : Act H) (ab : a ≠ b) :
    meets (agrees H) w (pair H ab) ↔ w.val a = a ∨ w.val b = b := by
  have k := (fixes_both h m w ab).mpr
  have r := (fixes_both h m w ab).mp
  simp only [meets,agrees,shared h m,fixed h m ab]
  grind

theorem two_hits (w : Act H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    meets (agrees H) w (pair H ab) ∧ meets (agrees H) w (pair H ac) ↔
    w.val a = a ∨ w = pair H bc := by
  rw [hits h m,hits h m,← fixes_both h m w bc]
  tauto

theorem fan_is_port (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    fan (agrees H) (pair H ab) (pair H ac) = Through H a := by
  funext w
  apply propext
  constructor
  · rintro ⟨wx,wy,u,ux,uy,uw,i,j,k⟩
    rcases (two_hits h m w ab ac bc).mp ⟨wx,wy⟩ with wa|e
    · exact wa
    subst w
    have ua := ((two_hits h m u ab ac bc).mp ⟨i,j⟩).resolve_right uw
    rcases (hits h m u bc).mp k with ub|uc
    · exact (ux ((fixes_both h m u ab).mp ⟨ua,ub⟩)).elim
    · exact (uy ((fixes_both h m u ac).mp ⟨ua,uc⟩)).elim
  · intro wa
    obtain ⟨d,ad,rfl⟩ := rebase h m w wa
    have := h.infinite ab ac bc
    obtain ⟨t,ht⟩ := Infinite.exists_notMem_finset ({a,b,c,d} : Finset P)
    simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at ht
    have at' := Ne.symm ht.1
    have ta := ((fixes_both h m (pair H at') at').mpr rfl).1
    have different {e : P} (ae : a ≠ e) (te : t ≠ e) : pair H at' ≠ pair H ae := by
      intro eq
      have ft := ((fixes_both h m (pair H at') at').mpr rfl).2
      rw [eq,fixed h m ae] at ft
      exact te (ft.resolve_left ht.1)
    exact ⟨(hits h m _ ab).mpr (.inl wa),(hits h m _ ac).mpr (.inl wa),
      pair H at',different ab ht.2.1,different ac ht.2.2.1,different ad ht.2.2.2,
      (hits h m _ ab).mpr (.inl ta),(hits h m _ ac).mpr (.inl ta),
      (hits h m _ ad).mpr (.inl ta)⟩

theorem ports_exact [Nontrivial P] (S : Act H → Prop) :
    (∃ x y, agrees H x y ∧ S = fan (agrees H) x y) ↔ ∃ a, S = Through H a := by
  constructor
  · rintro ⟨x,y,e,rfl⟩
    obtain ⟨p,xp,yp,ne⟩ := stationary h x y e
    obtain ⟨q,pq,rfl⟩ := rebase h m x xp
    obtain ⟨r,pr,rfl⟩ := rebase h m y yp
    exact ⟨p,fan_is_port h m pq pr (by rintro rfl; exact ne rfl)⟩
  · rintro ⟨p,rfl⟩
    obtain ⟨q,qp⟩ := exists_ne p
    obtain ⟨r,pr,qr⟩ := m p q qp.symm
    exact ⟨_,_,corner h m qp.symm pr qr,(fan_is_port h m qp.symm pr qr).symm⟩

theorem separates (p q : P) (e : Through H p = Through H q) : p = q := by
  by_contra pq
  obtain ⟨r,pr,qr⟩ := m p q pq
  have k : Through H p (pair H pr) := (fixed h m pr _).mpr (.inl rfl)
  rw [e] at k
  exact qr (((fixed h m pr _).mp k).resolve_left (Ne.symm pq))

def identify [Nontrivial P] (h : Axiom H) (m : Room P) : P ≃ Ports (agrees H) :=
  Equiv.ofBijective (fun p => ⟨Through H p,(ports_exact h m _).mpr ⟨p,rfl⟩⟩)
    ⟨fun p q e => separates h m p q (congrArg Subtype.val e),by
      intro S
      obtain ⟨p,hp⟩ := (ports_exact h m S.val).mp S.property
      exact ⟨p,Subtype.ext hp.symm⟩⟩

end
end
end Anonymous

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms PortChoice.switch
#print axioms Anonymous.identify
-- AUDIT
#print axioms Anonymous.hits
#print axioms Anonymous.two_hits
#print axioms Anonymous.fan_is_port
#print axioms Anonymous.ports_exact
#print axioms Anonymous.separates
