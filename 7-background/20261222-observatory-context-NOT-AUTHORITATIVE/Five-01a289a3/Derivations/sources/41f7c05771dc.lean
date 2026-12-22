import Transvection
import Obelisk.Recovery
set_option autoImplicit false
noncomputable section
namespace Otherness.Rigidity
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
structure Law (B : LinearMap.BilinForm F V) (m : V → V → V) : Prop where
  unit : ∀ x, m x 0 = x
  comm : ∀ x y, m x y = m y x
  assoc : ∀ x y z, m (m x y) z = m x (m y z)
  equiv : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y)

variable {m : V → V → V} (a : B.IsAlt) (nd : B.Nondegenerate) (h : Law B m)
include a nd h
theorem triangle {x y : V} (e : B x y = 1) : m x (m y (x+y)) = 0 := by
  let z := m x (m y (x+y))
  have flip (u v : V) (k : B v u = 1) : B (m u (m v (u+v))) u = 0 := by
    apply (fixed _ _).mp
    have ez : B (u+v) u = 1 := by rw [map_add,LinearMap.add_apply,a.self_eq_zero,k,zero_add]
    rw [h.equiv,h.equiv,self a,hit k,hit ez,add_comm v u,add_comm (u+v) u,
      ← add_assoc,double,zero_add,h.comm (u+v)]
  have zx : B z x = 0 := flip x y ((Otherness.Return.symm a y x).trans e)
  have zy : B z y = 0 := by
    unfold z
    rw [← h.assoc,h.comm x y,h.assoc,add_comm x y]
    exact flip y x e
  have silent (r : V) (u : B x r = 0) (v : B y r = 0) : B z r = 0 := by
    apply (fixed _ _).mp
    unfold z
    rw [h.equiv,h.equiv,miss u,miss v,miss (show B (x+y) r = 0 by
      rw [map_add,LinearMap.add_apply,u,v,zero_add])]
  apply nd.1
  intro q
  let r := q + B y q • x + B x q • y
  have rx : B x r = 0 := by
    simp [r,map_add,map_smul,a.self_eq_zero,e,double]
  have ry : B y r = 0 := by
    simp [r,map_add,map_smul,a.self_eq_zero,Otherness.Return.symm a y x,e,double]
  simpa [r,map_add,map_smul,zx,zy] using silent r rx ry

omit a nd in
theorem uniqueInv {x u v : V} (s : m x u = 0) (t : m x v = 0) : u = v := by
  calc
    u = m u (m x v) := by rw [t,h.unit]
    _ = v := by rw [← h.assoc,h.comm u x,s,h.comm,h.unit]

omit a in
theorem inverse {x u : V} (s : m x u = 0) : x = u := by
  have k (q : V) (v w : V) (p : m v w = 0) (l : B v q = 0) : B w q = 0 := by
    apply (fixed _ _).mp
    have t := h.equiv q v w
    rw [p,Otherness.Return.zero,miss l] at t
    exact uniqueInv h t.symm p
  apply sum_zero.mp
  apply nd.1
  intro q
  rw [map_add,LinearMap.add_apply,sum_zero]
  rcases binary (B x q) with l|l
  · exact l.trans (k q x u s l).symm
  rcases binary (B u q) with r|r
  · exact k q u x ((h.comm _ _).trans s) r |>.trans r.symm
  exact l.trans r.symm

theorem square (x : V) : m x x = 0 := by
  by_cases z : x = 0
  · rw [z,h.unit]
  have ex : ∃ y, B x y ≠ 0 := by
    by_contra! k
    exact z (nd.1 _ k)
  obtain ⟨y,t⟩ := ex
  have p := triangle a nd h ((binary _).resolve_left t)
  exact (congrArg (m x) (inverse nd h p)).trans p

theorem cancel (x y : V) : m x (m x y) = y := by
  rw [← h.assoc,square a nd h,h.comm,h.unit]

theorem rigid (x y : V) : m x y = x+y := by
  by_cases eq : x = y
  · rw [eq,square a nd h,double]
  have diff (u v q : V) (s : B u q = 0) (t : B v q = 1) : B (m u v) q = 1 := by
    apply (binary _).resolve_left
    intro l
    have k := h.equiv q u v
    rw [miss l,miss s] at k
    have f := congrArg (m u) k
    rw [cancel a nd h,cancel a nd h] at f
    exact zero_ne_one (((fixed v q).mp f.symm).symm.trans t)
  have one (q : V) (k : B x q ≠ B y q) : B (m x y) q = 1 := by
    rcases binary (B x q) with l|l
    · exact diff x y q l ((binary _).resolve_left (fun t => k (l.trans t.symm)))
    rw [h.comm]
    exact diff y x q ((binary _).resolve_right (fun t => k (l.trans t.symm))) l
  apply (reading nd x y _).mp
  intro q
  by_cases t : B x q = B y q
  · rw [t,double]
    have ex : ∃ r, B x r ≠ B y r := by
      by_contra! k
      apply eq
      apply sum_zero.mp
      apply nd.1
      intro r
      rw [map_add,LinearMap.add_apply,k,double]
    obtain ⟨r,k⟩ := ex
    have l := one (q+r) (by rw [map_add,map_add,t]; exact fun e => k (add_left_cancel e))
    rw [map_add,one r k] at l
    exact add_eq_right.mp l
  rw [one q t]
  rcases binary (B x q) with l|l <;> rcases binary (B y q) with r|r <;>
    first | exact (t (l.trans r.symm)).elim | simp [l,r]

omit a nd h in
theorem existsLaw (B : LinearMap.BilinForm F V) : Law B (· + ·) := by
  refine ⟨add_zero,add_comm,add_assoc,?_⟩
  intro q x y
  simp only [turn,map_add,LinearMap.add_apply,add_smul]
  ac_rfl
end Otherness.Rigidity

namespace Otherness.Rigidity
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
def rival (x y : V) : V := by
  classical
  exact if x = 0 then y else if y = 0 ∨ x = y then x else 0

theorem rivalLaws (a : B.IsAlt) :
    (∀ x : V, rival x 0 = x) ∧ (∀ x y : V, rival x y = rival y x) ∧
    (∀ x : V, rival x x = x) ∧
    (∀ q x y, turn B q (rival x y) = rival (turn B q x) (turn B q y)) := by
  classical
  refine ⟨fun x => by simp [rival]; exact Eq.symm,?_,fun x => by simp [rival],?_⟩
  · intro x y
    by_cases u : x = 0
    · simp [rival,u]
    by_cases v : y = 0
    · simp [rival,v,u]
    by_cases e : x = y
    · simp [rival,e]
    simp [rival,u,v,e,Ne.symm e]
  · intro q x y
    have inj := (involutive a q).injective
    have z (u : V) : turn B q u = 0 ↔ u = 0 := by
      conv => lhs; rhs; rw [← Otherness.Return.zero B q]
      exact inj.eq_iff
    simp only [rival,z,inj.eq_iff,apply_ite (turn B q),Otherness.Return.zero]

theorem rivalFails (a : B.IsAlt) {x y : V} (e : B x y = 1) :
    rival (rival x x) y ≠ rival x (rival x y) := by
  obtain ⟨u,v,w⟩ := edge_nonzero a e
  simp [rival,u,v,w,Ne.symm u]

abbrev Recovers {Y : Type} (R : Bool → Y) :=
  ∃ d : {y // ∃ b, R b = y} → Bool, ∀ b, d ⟨R b,b,rfl⟩ = b

theorem profileRecovery (a : B.IsAlt) (nd : B.Nondegenerate)
    {m : V → V → V} (h : Law B m) (x : V) :
    Recovers (fun b => if b then B (m x x) else B x) ↔ x ≠ 0 := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres,square a nd h]
  constructor
  · intro k z
    subst x
    exact Bool.false_ne_true (k false true rfl)
  · intro n u v eq
    have d : B x ≠ B 0 := by
      intro e
      apply n
      apply nd.1
      intro q
      rw [e,map_zero,LinearMap.zero_apply]
    cases u <;> cases v <;> first | rfl | exact (d eq).elim | exact (d eq.symm).elim

theorem localRepair (a : B.IsAlt) (nd : B.Nondegenerate)
    {m : V → V → V} (h : Law B m) (x : V) {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (B x (if b then m x x else x),r b)) ↔ r false ≠ r true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres,square a nd h]
  constructor
  · intro k e
    exact Bool.false_ne_true (k false true (Prod.ext (by simp [a.self_eq_zero]) e))
  · intro n u v e
    have d : r u = r v := congrArg Prod.snd e
    cases u <;> cases v <;> first | rfl | exact (n d).elim | exact (n d.symm).elim
end Otherness.Rigidity

namespace Otherness.Rigidity
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
theorem unnamedUnit (a : B.IsAlt) (nd : B.Nondegenerate) {m : V → V → V}
    (c : ∀ x y, m x y = m y x)
    (t : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y))
    {e : V} (u : ∀ x, m x e = x) : e = 0 := by
  apply nd.1
  intro q
  apply (fixed _ _).mp
  have k := t q (turn B q e) e
  rw [u,involutive a q,c,u] at k
  exact k.symm

def meet (x y : V) : V := by
  classical
  exact if x = y then x else 0

theorem meetLaws (a : B.IsAlt) :
    (∀ x : V, meet x 0 = 0) ∧ (∀ x y : V, meet x y = meet y x) ∧
    (∀ x : V, meet x x = x) ∧ (∀ x y z : V, meet (meet x y) z = meet x (meet y z)) ∧
    (∀ q x y, turn B q (meet x y) = meet (turn B q x) (turn B q y)) := by
  classical
  have r (x : V) : meet x 0 = 0 := by simp [meet]
  have l (x : V) : meet 0 x = 0 := by simp [meet]
  refine ⟨r,?_,fun x => by simp [meet],?_,?_⟩
  · intro x y
    by_cases k : x = y
    · rw [k]
    simp [meet,k,Ne.symm k]
  · intro x y z
    by_cases h : x = y
    · subst y
      by_cases k : x = z
      · subst z; simp [meet]
      rw [show meet x x = x by simp [meet],show meet x z = 0 by simp [meet,k],r]
    rw [show meet x y = 0 by simp [meet,h],l]
    by_cases k : y = z
    · subst z; simp [meet,h]
    rw [show meet y z = 0 by simp [meet,k],r]
  · intro q x y
    simp only [meet,(involutive a q).injective.eq_iff,apply_ite (turn B q),Otherness.Return.zero]
end Otherness.Rigidity

namespace Otherness.Rigidity
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
theorem dichotomy (a : B.IsAlt) (nd : B.Nondegenerate) (f : V → V)
    (t : ∀ q x, turn B q (f x) = f (turn B q x)) :
    (∀ x, f x = 0) ∨ (∀ x, f x = x) := by
  have silent (x q : V) (u : B x q = 0) : B (f x) q = 0 := by
    apply (fixed _ _).mp
    rw [t,miss u]
  have probe (x : V) (n : x ≠ 0) : ∃ r, B x r = 1 := by
    by_contra! k
    exact n (nd.1 x fun r => (binary _).resolve_right (k r))
  by_cases all : ∀ x, f x = 0
  · exact Or.inl all
  right
  obtain ⟨x,n⟩ := not_forall.mp all
  obtain ⟨r,v⟩ := probe (f x) n
  have u := (binary (B x r)).resolve_left (fun k => zero_ne_one ((silent x r k).symm.trans v))
  have fx : f x = x := by
    apply sum_zero.mp
    apply nd.1
    intro q
    rw [map_add,LinearMap.add_apply,sum_zero]
    rcases binary (B x q) with k|k
    · exact (silent x q k).trans k.symm
    have w := silent x (q+r) (by rw [map_add,k,u,double])
    rw [map_add,v,sum_zero] at w
    exact w.trans k.symm
  have step (i j : V) (p : f i = i) (e : B i j = 1) : f j = j := by
    have l := t (i+j) i
    rw [p,hit (show B i (i+j) = 1 by rw [map_add,a.self_eq_zero,e,zero_add]),
        ← add_assoc,double,zero_add] at l
    exact l.symm
  intro y
  by_cases z : y = 0
  · subst y
    exact nd.1 _ fun q => silent 0 q (by simp)
  obtain ⟨s,w⟩ := probe y z
  have path (p : V) (i : B x p = 1) (j : B y p = 1) : f y = y :=
    step p y (step x p fx i) ((Otherness.Return.symm a p y).trans j)
  rcases binary (B y r) with b|b
  · rcases binary (B x s) with d|d
    · exact path (r+s) (by rw [map_add,u,d,add_zero]) (by rw [map_add,b,w,zero_add])
    exact path s d w
  exact path r u b

theorem boundary (a : B.IsAlt) (nd : B.Nondegenerate) {m : V → V → V}
    (c : ∀ x y, m x y = m y x) (s : ∀ x y z, m (m x y) z = m x (m y z))
    (t : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y)) :
    (∀ x, m x 0 = 0) ∨ (∀ x y, m x y = x+y) := by
  rcases dichotomy a nd (fun x => m x 0) (by
    intro q x; rw [t,Otherness.Return.zero]) with k|k
  · exact Or.inl k
  exact Or.inr (rigid a nd ⟨k,c,s,t⟩)
end Otherness.Rigidity

namespace Otherness.Rigidity
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
theorem positiveProduct (a : B.IsAlt) (nd : B.Nondegenerate) {m : V → V → V}
    (c : ∀ x y, m x y = m y x)
    (t : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y))
    {x y : V} (e : B x y = 1) (n : m x y ≠ 0) : m x y = x+y := by
  have d := (Otherness.Return.symm a y x).trans e
  have k := t (x+y) x y
  rw [hit (show B x (x+y) = 1 by rw [map_add,a.self_eq_zero,e,zero_add]),
      hit (show B y (x+y) = 1 by rw [map_add,d,a.self_eq_zero,add_zero]),
      ← add_assoc,double,zero_add,add_comm x y,← add_assoc,double,zero_add,c y x] at k
  have eq := (fixed _ _).mp k
  rw [map_add,sum_zero] at eq
  have f (q : V) : B (m x y) q = (B y q + B x q) * B (m x y) y := by
    let r := q + B y q • x + B x q • y
    have rx : B x r = 0 := by simp [r,map_add,map_smul,a.self_eq_zero,e,double]
    have ry : B y r = 0 := by simp [r,map_add,map_smul,a.self_eq_zero,d,double]
    have z : B (m x y) r = 0 := (fixed _ _).mp (by rw [t,miss rx,miss ry])
    simp only [r,map_add,map_smul,smul_eq_mul,eq,add_assoc,sum_zero] at z
    rw [add_mul,eq]
    exact z
  rcases binary (B (m x y) y) with l|l
  · exact (n (nd.1 _ (fun q => by rw [f q,l,mul_zero]))).elim
  apply (reading nd x y _).mp
  intro q
  rw [f q,l,mul_one,add_comm]

theorem oneEdge (a : B.IsAlt) (nd : B.Nondegenerate) {m : V → V → V}
    (c : ∀ x y, m x y = m y x) (s : ∀ x y z, m (m x y) z = m x (m y z))
    (t : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y))
    {x y : V} (e : B x y = 1) (n : m x y ≠ 0) : ∀ u v, m u v = u+v := by
  rcases boundary a nd c s t with absorb|law
  · have p := positiveProduct a nd c t e n
    have k := t x x y
    rw [p,self a,hit ((Otherness.Return.symm a y x).trans e),
      hit (show B (x+y) x = 1 by
        rw [map_add,LinearMap.add_apply,a.self_eq_zero,zero_add,Otherness.Return.symm a y x,e]),
      add_comm (x+y) x,← add_assoc,double,zero_add,add_comm y x,← p,← s] at k
    obtain ⟨nx,ny,_⟩ := edge_nonzero a e
    rcases dichotomy a nd (fun i => m i i) (fun q i => t q i i) with z|id
    · rw [z x,c,absorb] at k
      exact (ny k).elim
    rw [id x,p] at k
    exact (nx (add_eq_right.mp k.symm)).elim
  exact law
end Otherness.Rigidity
