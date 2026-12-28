import Triple
import Unbounded

/-! Four registers, four exchanges. No reference port in the rule.
Every slot is updated from a target and two different other slots. -/
namespace Obelisk.Reversibility.Four
open Obelisk.One Function
noncomputable section

variable {P : Type} {H : Op P} {u v e : P}
abbrev State (P : Type) := P × P × P × P

def round (H : Op P) : State P → State P
  | (a,b,c,d) => (s H b c a, s H a c b, s H a d c, s H a c d)

def Active : State P → State P → Prop
  | (a,b,c,d),(l,m,n,r) =>
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
    a ≠ l ∧ b ≠ m ∧ c ≠ n ∧ d ≠ r

def finish (H : Op P) (u : P) : P × P × P → State P
  | (a,b,c) => (a,b,c,s H a c u)

def family (H : Op P) (u v w : P) : State P :=
  finish H u (Triple.together H (u,v,w))

variable (h : Axiom H)
include h

theorem core {a b c : P} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let x := s H b c a
    let y := s H a c b
    let d := s H a c x
    round H (a,b,c,d) = (x,y,y,x) ∧ Active (a,b,c,d) (x,y,y,x) := by
  have k := (axiom_iff H).mp h
  have room := of_triple ab ac bc
  obtain ⟨xb,xc,xa,_,_,back,_⟩ := h.fourth b c a bc ab.symm ac.symm
  obtain ⟨_,yc,yb,_⟩ := h.fourth a c b ac ab bc.symm
  obtain ⟨da,dc,dx,_⟩ := h.fourth a c (s H b c a) ac xa.symm xc.symm
  have third : s H a (s H a c (s H b c a)) c = s H a c b := by
    have fix : s H a c c = c := (k.fixed room a c ac c).mpr (.inr rfl)
    have carry := k.carry a c a (s H b c a) c
    rw [k.anchor room a c ac,fix,back] at carry
    exact carry.symm
  have db : s H a c (s H b c a) ≠ b := by
    intro eq
    have hit : s H a b c = s H a c b := by rw [eq] at third; exact third
    exact (h.fourth a b c ab ac bc).2.2.2.2.2.2 hit
  refine ⟨?_,ab,ac,da.symm,bc,db.symm,dc.symm,xa.symm,yb.symm,yc.symm,dx⟩
  exact Prod.ext rfl (Prod.ext rfl (Prod.ext third (k.twice _ _ _)))

theorem third (room : Room P) (a b c : P) :
    s H (s H b c a) (s H a c b) c = s H a b c := by
  have old : s H (s H b c a) (s H a c b) (s H a b c) = c :=
    congrArg (fun p => p.2.2) (Triple.undo h room (a,b,c))
  exact (congrArg (s H (s H b c a) (s H a c b)) old).symm.trans
    (((axiom_iff H).mp h).twice _ _ _)

theorem recover_three (room : Room P) (a b c : P) :
    let x := s H b c a
    let y := s H a c b
    Triple.together H (x,y,s H x y c) = (a,b,c) := by
  dsimp
  rw [third h room]
  exact Triple.undo h room (a,b,c)

def restore (H : Op P) (out : State P) (c : P) : State P :=
  let x := out.1
  let y := out.2.1
  let r := Triple.together H (x,y,s H x y c)
  (r.1,r.2.1,c,s H r.1 c out.2.2.2)

theorem restore_all (room : Room P) (z : State P) :
    restore H (round H z) z.2.2.1 = z := by
  obtain ⟨a,b,c,d⟩ := z
  have recov := recover_three h room a b c
  dsimp only at recov
  simp only [restore,round,recov,((axiom_iff H).mp h).twice]

theorem hit (uv : u ≠ v) {w : P} (uw : u ≠ w) (vw : v ≠ w) :
    round H (family H u v w) = (u,v,v,u) ∧ Active (family H u v w) (u,v,v,u) := by
  obtain ⟨ab,ac,bc⟩ := Triple.distinct h uv uw vw
  have undo := Triple.undo h (of_triple uv uw vw) (u,v,w)
  generalize Triple.together H (u,v,w) = r at ab ac bc undo
  obtain ⟨a,b,c⟩ := r
  have x : s H b c a = u := congrArg Prod.fst undo
  have y : s H a c b = v := congrArg (fun p => p.2.1) undo
  have k := core h (a:=a) (b:=b) (c:=c) ab ac bc
  dsimp only at k
  rw [x,y] at k
  unfold family
  rw [show Triple.together H (u,v,w) = (a,b,c) from
    (Triple.undo h (of_triple uv uw vw) (a,b,c)).symm.trans (by rw [undo]) |>.symm]
  exact k

theorem parameter (u v : P) : Injective (family H u v) := by
  intro w z eq
  have same : s H u v w = s H u v z := congrArg (fun p => p.2.2.1) eq
  exact (show Involutive (s H u v) from ((axiom_iff H).mp h).twice _ _).injective same

variable (uv : u ≠ v) (ue : u ≠ e) (ve : v ≠ e)
include uv ue ve

theorem infinite_fiber :
    {z : State P | round H z = (u,v,v,u) ∧ Active z (u,v,v,u)}.Infinite := by
  have inf := h.infinite uv ue ve
  have big := Set.infinite_univ.sdiff ((Set.finite_singleton v).insert u)
  apply (big.image (Set.injOn_of_injective (parameter h u v))).mono
  rintro _ ⟨w,hw,rfl⟩
  exact hit h uv (fun eq => hw.2 (.inl eq.symm)) (fun eq => hw.2 (.inr eq.symm))

theorem not_injective : ¬Injective (round H) := by
  obtain ⟨du,dv,de,_⟩ := h.fourth u v e uv ue ve
  exact fun inj => de (parameter h u v (inj ((hit h uv du.symm dv.symm).1.trans
    (hit h uv ue ve).1.symm)))

end
end Obelisk.Reversibility.Four
#print axioms Obelisk.Reversibility.Four.core
#print axioms Obelisk.Reversibility.Four.restore_all
#print axioms Obelisk.Reversibility.Four.infinite_fiber
#print axioms Obelisk.Reversibility.Four.not_injective
