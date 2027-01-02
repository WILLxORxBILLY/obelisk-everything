import Obelisk.Readings.PortAxiom
import Obelisk.Recovery

namespace Consensus
open Obelisk.One
variable {P : Type} {H : Op P}
abbrev Quad (P : Type) := P × P × P × P
def same (v : P) : Quad P := (v,v,v,v)

-- The payload x occurs only in the last slot. u is its local reconstruction,
-- v a target generated from the same three remaining registers.
noncomputable def send (H : Op P) (u v y x : P) := s H y (s H u v y) x

theorem reaches (h : Axiom H) {u v y : P} (uv : u ≠ v) (uy : u ≠ y) (vy : v ≠ y) :
    send H u v y u = v := (h.fourth u v y uv uy vy).2.2.2.2.1

noncomputable def updateA (H : Op P) (b c d a : P) :=
  let u := s H c d b
  send H u (s H u c b) b a
noncomputable def updateB (H : Op P) (a c d b : P) :=
  let u := s H c d a
  send H u (s H a c u) a b
noncomputable def updateC (H : Op P) (a b d c : P) :=
  let u := s H a b d
  send H u (s H a u b) b c
noncomputable def updateD (H : Op P) (a b c d : P) :=
  let u := s H a b c
  send H u (s H a c b) b d

noncomputable def step (H : Op P) : Quad P → Quad P
  | (a,b,c,d) => (updateA H b c d a, updateB H a c d b,
                   updateC H a b d c, updateD H a b c d)

def Twice (f : P → P) := ∀ x, f (f x) = x

theorem own (h : Axiom H) (a b c d : P) :
    Twice (updateA H b c d) ∧ Twice (updateB H a c d) ∧
    Twice (updateC H a b d) ∧ Twice (updateD H a b c) := by
  simp only [Twice,updateA,updateB,updateC,updateD,send,((axiom_iff H).mp h).twice,
    implies_true,and_self]

theorem stationary (H : Op P) (a : P) : step H (same a) = same a := by
  simp [step,same,updateA,updateB,updateC,updateD,send]

theorem consensus (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let d := s H a b c
    let e := s H a c b
    d ≠ a ∧ d ≠ b ∧ d ≠ c ∧ e ≠ a ∧ e ≠ b ∧ e ≠ c ∧ e ≠ d ∧
    step H (a,b,c,d) = same e := by
  obtain ⟨da,db,dc,C,B,A,de⟩ := h.fourth a b c ab ac bc
  obtain ⟨ea,ec,eb,_⟩ := h.fourth a c b ac ab bc.symm
  refine ⟨da,db,dc,ea,eb,ec,de.symm,?_⟩
  simp only [step,updateA,updateB,updateC,updateD,A,B,C,same,
    reaches h ea.symm ab eb,reaches h eb.symm ab.symm ea,
    reaches h ec.symm bc.symm eb,reaches h de db eb]

-- The actual old comparison between cells A and C is a lost bit.
def apart (r : Quad P) := r.1 ≠ r.2.2.1
def Rec {X Y : Type} (read : X → Y) (target : X → Prop) :=
  ∃ f : {y // ∃ x, read x = y} → Prop, ∀ x, f ⟨read x,x,rfl⟩ = target x

theorem lost (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ¬ Rec (step H) apart := by
  intro ok
  have eq := (consensus h a b c ab ac bc).2.2.2.2.2.2.2
  have conflict := (Obelisk.recovery_iff_constant_on_fibres _ apart).mp ok
    (a,b,c,s H a b c) (same (s H a c b)) (eq.trans (stationary _ _).symm)
  exact (conflict.mp ac) rfl

open scoped Classical

theorem repair (H : Op P) :
    Rec (fun r => (step H r,if r.1 = r.2.2.1 then false else true)) apart := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ apart).mpr
  intro x y eq
  have e := congrArg Prod.snd eq
  simp only [apart]
  apply propext
  by_cases a : x.1 = x.2.2.1 <;> by_cases b : y.1 = y.2.2.1 <;> simp_all

-- With only two other cells, every internally generated anchor is one of them.
def Many (P : Type) := ∀ a b : P, a ≠ b → ∃ c, a ≠ c ∧ b ≠ c
inductive Built (H : Op P) (y z : P) : P → Prop where
  | left : Built H y z y
  | right : Built H y z z
  | gate {a b x} : Built H y z a → Built H y z b → Built H y z x → Built H y z (s H a b x)

theorem two (h : Axiom H) (m : Many P) (x y : P) : s H x y x = x ∧ s H x y y = y := by
  by_cases e : x = y
  · simp [e]
  have g := (axiom_iff H).mp h
  exact ⟨g.anchor m _ _ e, (g.fixed m _ _ e _).mpr (.inr rfl)⟩

theorem closed (h : Axiom H) (m : Many P) {y z x : P} (t : Built H y z x) :
    x = y ∨ x = z := by
  induction t with
  | left => exact .inl rfl
  | right => exact .inr rfl
  | gate _ _ _ i j k =>
    rcases i with ha | ha <;> rcases j with hb | hb <;> rcases k with hx | hx <;>
      simp [ha,hb,hx,(two h m y z).1,(two h m y z).2,(two h m z y).1,(two h m z y).2]

-- Arbitrarily long exchange words on the payload with controls built from peers.
inductive Live (H : Op P) (x y z : P) : P → Prop where
  | start : Live H x y z x
  | gate {a b u} : Built H y z a → Built H y z b → Live H x y z u → Live H x y z (s H a b u)

theorem orbit (h : Axiom H) (m : Many P) {x y z u : P} (t : Live H x y z u) :
    u = x ∨ u = s H y z x := by
  induction t with
  | start => exact .inl rfl
  | gate a b _ i =>
    have g := (axiom_iff H).mp h
    rcases closed h m a with ha | ha <;> rcases closed h m b with hb | hb <;>
      rcases i with k | k <;> simp [ha,hb,k,g.sym z y,g.twice]

theorem three (h : Axiom H) (m : Many P) {x y z u v : P} (xy : x ≠ y)
    (p : Live H x y z u) (q : Live H y x z v) : u ≠ v := by
  have a := orbit h m p
  have b := orbit h m q
  by_cases xz : x = z
  · subst z
    simp [(two h m y x).2] at a
    simp at b
    exact a ▸ b ▸ xy
  by_cases yz : y = z
  · subst z
    simp at a
    simp [(two h m x y).2] at b
    exact a ▸ b ▸ xy
  obtain ⟨_,dy,_,_,_,_,de⟩ := h.fourth z y x (Ne.symm yz) (Ne.symm xz) xy.symm
  obtain ⟨_,ex,_⟩ := h.fourth z x y (Ne.symm xz) (Ne.symm yz) xy
  have g := (axiom_iff H).mp h
  rw [g.sym y z] at a
  rw [g.sym x z] at b
  rcases a with rfl | rfl <;> rcases b with rfl | rfl
  · exact xy
  · exact ex.symm
  · exact dy
  · exact de

-- The same four gates, committing immediately. Undo in reverse order.
noncomputable def ga (H : Op P) : Quad P → Quad P
  | (a,b,c,d) => (updateA H b c d a,b,c,d)
noncomputable def gb (H : Op P) : Quad P → Quad P
  | (a,b,c,d) => (a,updateB H a c d b,c,d)
noncomputable def gc (H : Op P) : Quad P → Quad P
  | (a,b,c,d) => (a,b,updateC H a b d c,d)
noncomputable def gd (H : Op P) : Quad P → Quad P
  | (a,b,c,d) => (a,b,c,updateD H a b c d)
theorem sequential (h : Axiom H) (r : Quad P) :
    ga H (gb H (gc H (gd H (gd H (gc H (gb H (ga H r))))))) = r := by
  obtain ⟨a,b,c,d⟩ := r
  simp only [ga,gb,gc,gd,updateA,updateB,updateC,updateD,send,((axiom_iff H).mp h).twice]

-- In a two-value configuration even a sequence of gates on one's own payload
-- with arbitrarily synthesized controls from the whole configuration is inert.
theorem frozen (h : Axiom H) (m : Many P) {x y z u : P} (i : x = y ∨ x = z)
    (t : Live H x y z u) : u = x := by
  rcases orbit h m t with eq | eq
  · exact eq
  rcases i with rfl | rfl
  · exact eq.trans (two h m x z).1
  · exact eq.trans (two h m y x).2

-- Even the two internally generated peer repairs are fixed on both sides
-- of the collision, before the final exchange of each actual payload.
noncomputable def peers (H : Op P) : Quad P → Quad P
  | (a,b,c,d) => (s H c d b,s H c d a,s H a b d,s H a b c)
theorem repairs (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let r := (a,b,c,s H a b c)
    peers H r = r ∧ ∀ x, peers H (same x) = same x := by
  obtain ⟨_,_,_,C,B,A,_⟩ := h.fourth a b c ab ac bc
  simp [peers,same,A,B,C]

-- The very same peer repair and simultaneous write preserve distinct pairs.
theorem paired (h : Axiom H) (m : Many P) (x y : P) :
    peers H (x,x,y,y) = (x,x,y,y) ∧ step H (x,x,y,y) = (x,x,y,y) := by
  simp [peers,step,updateA,updateB,updateC,updateD,send,(two h m x y).1,(two h m y x).2]

-- One and the same old comparison (A versus C) survives on one
-- self-reconstructing input and vanishes on another under the identical law.
theorem coexist (h : Axiom H) (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let r := (a,b,c,s H a b c)
    let t := (a,a,c,c)
    let z := same (s H a c b)
    peers H r = r ∧ peers H t = t ∧ peers H z = z ∧
    r.1 ≠ r.2.2.1 ∧ t.1 ≠ t.2.2.1 ∧ z.1 = z.2.2.1 ∧
    step H r = z ∧ step H t = t ∧ step H z = z := by
  obtain ⟨u,v⟩ := paired h (of_triple ab ac bc) a c
  obtain ⟨p,q⟩ := repairs h a b c ab ac bc
  exact ⟨p,u,q _,ac,ac,rfl,(consensus h a b c ab ac bc).2.2.2.2.2.2.2,v,stationary _ _⟩

#print axioms paired
#print axioms coexist
#print axioms sequential
#print axioms frozen
#print axioms repairs
#print axioms own
#print axioms stationary
#print axioms consensus
#print axioms lost
#print axioms repair
#print axioms two
#print axioms closed
#print axioms orbit
#print axioms three
end Consensus
