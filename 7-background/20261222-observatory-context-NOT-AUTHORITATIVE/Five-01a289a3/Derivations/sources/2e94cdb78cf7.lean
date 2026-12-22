import Rigidity
set_option autoImplicit false
noncomputable section
namespace Otherness.Survival
open Otherness.Return Otherness.Rigidity
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {m : V → V → V} (a : B.IsAlt) (nd : B.Nondegenerate)
  (c : ∀ x y, m x y = m y x) (s : ∀ x y z, m (m x y) z = m x (m y z))
  (t : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y))

include nd in
theorem separates {x y : V} (h : x ≠ y) : ∃ q, B x q ≠ B y q := by
  by_contra! k
  apply h
  apply sum_zero.mp
  apply nd.1
  intro q
  rw [map_add,LinearMap.add_apply,k,double]

include a in
theorem shift {x d q : V} (p : B x q = 1) (u : B x d = 0) (v : B d q = 0) :
    turn B (q+d) (turn B q x) = x+d := by
  rw [hit p,hit (show B (x+q) (q+d) = 1 by
    rw [map_add B,LinearMap.add_apply,map_add,map_add,p,u,a.self_eq_zero,
      Otherness.Return.symm a q d,v,zero_add,add_zero,add_zero]),
    add_assoc,← add_assoc q,double,zero_add]

include a c t in
theorem equalBits {x y : V} (ne : x ≠ y) (quiet : B x y = 0)
    (q : V) (k : B x q = B y q) : B (m x y) q = 0 := by
  apply (fixed _ _).mp
  rcases binary (B y q) with b|b
  · rw [t,miss b,miss (k.trans b)]
  let d := x+y
  have dq : B d q = 0 := by rw [show d = x+y from rfl,map_add,LinearMap.add_apply,k,double]
  have xd : B x d = 0 := by simp [d,map_add,a.self_eq_zero,quiet]
  have yd : B y d = 0 := by simp [d,map_add,a.self_eq_zero,Otherness.Return.symm a y x,quiet]
  have sw : turn B (q+d) (turn B q (m x y)) = m x y := by
    rw [t,t,shift a (k.trans b) xd dq,shift a b yd dq,
      show x+d=y by unfold d; rw [← add_assoc,double,zero_add],
      show y+d=x by unfold d; rw [add_comm x y,← add_assoc,double,zero_add],c]
  rcases binary (B (m x y) q) with r|r
  · exact miss r
  have zd : B (m x y) d = 0 := (fixed _ _).mp (by rw [t,miss xd,miss yd])
  rw [shift a r zd dq] at sw
  exact (ne (sum_zero.mp (add_eq_left.mp sw))).elim

include a nd c t in
theorem silentProduct {x y : V} (ne : x ≠ y) (quiet : B x y = 0)
    (n : m x y ≠ 0) : m x y = x+y := by
  have someHit : ∃ r, B (m x y) r = 1 := by
    by_contra! k
    exact n (nd.1 _ fun r => (binary _).resolve_right (k r))
  obtain ⟨r,l⟩ := someHit
  have f (p : V) (k : B (m x y) p = 1) : B x p + B y p = 1 :=
    (binary _).resolve_left fun h => zero_ne_one ((equalBits a c t ne quiet p (sum_zero.mp h)).symm.trans k)
  apply (reading nd x y _).mp
  intro q
  rcases binary (B (m x y) q) with e|e
  · have u := f (q+r) (by rw [map_add,e,l,zero_add])
    rw [map_add,map_add,add_add_add_comm,f r l] at u
    exact e.trans (add_eq_right.mp u).symm
  exact e.trans (f q e).symm

include nd in
theorem dual {x y : V} (ne : x ≠ y) (ny : y ≠ 0) :
    ∃ q, B x q = 0 ∧ B y q = 1 := by
  obtain ⟨p,k⟩ := separates nd ne
  rcases binary (B x p) with l|l
  · exact ⟨p,l,(binary _).resolve_left fun h => k (l.trans h.symm)⟩
  have v := (binary (B y p)).resolve_right fun h => k (l.trans h.symm)
  obtain ⟨q,w⟩ := separates nd ny
  have r := (binary (B y q)).resolve_left (by simpa using w)
  rcases binary (B x q) with u|u
  · exact ⟨q,u,r⟩
  exact ⟨p+q,by rw [map_add,l,u,double],by rw [map_add,v,r,zero_add]⟩

include a nd c s t in
theorem anyPair {x y : V} (ne : x ≠ y) (n : m x y ≠ 0) :
    ∀ u v, m u v = u+v := by
  rcases boundary a nd c s t with z|law
  · rcases binary (B x y) with e|e
    · have nx : x ≠ 0 := by rintro rfl; exact n ((c _ _).trans (z y))
      have ny : y ≠ 0 := by rintro rfl; exact n (z x)
      have p := silentProduct a nd c t ne e n
      obtain ⟨q,u,v⟩ := dual nd ne ny
      have d := (Otherness.Return.symm a y x).trans e
      have k := t (q+x) (turn B q x) (turn B q y)
      rw [← t q x y,p,shift a v d u,shift a
        (show B (x+y) q = 1 by rw [map_add,LinearMap.add_apply,u,v,zero_add])
        (show B (x+y) x = 0 by rw [map_add,LinearMap.add_apply,a.self_eq_zero,d,zero_add]) u,
        miss u,miss (show B x (q+x) = 0 by rw [map_add,u,a.self_eq_zero,zero_add]),
        add_comm y x,add_comm (x+y) x,← add_assoc,double,zero_add,← p,← s] at k
      rcases dichotomy a nd (fun i => m i i) (fun q i => t q i i) with h|h
      · rw [h x,c,z] at k
        exact (ny k).elim
      rw [h x,p] at k
      exact (nx (add_eq_right.mp k.symm)).elim
    exact oneEdge a nd c s t e n
  exact law
end Otherness.Survival

namespace Otherness.Survival
open Otherness.Return Otherness.Rigidity
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
structure Rules (B : LinearMap.BilinForm F V) (m : V → V → V) : Prop where
  c : ∀ x y, m x y = m y x
  s : ∀ x y z, m (m x y) z = m x (m y z)
  t : ∀ q x y, turn B q (m x y) = m (turn B q x) (turn B q y)

def Blind (m : V → V → V) : Prop :=
  ∀ p : Equiv.Perm V, p 0 = 0 → ∀ x y, p (m x y) = m (p x) (p y)

def Survives (B : LinearMap.BilinForm F V) (m : V → V → V) :=
  ∃ x y, B x y = 1 ∧ m x y ≠ 0

theorem three (a : B.IsAlt) (nd : B.Nondegenerate) (m : V → V → V) :
    Rules B m ↔ m = (· + ·) ∨ m = (fun _ _ => 0) ∨ m = meet := by
  constructor
  · intro h
    by_cases k : ∃ x y, x ≠ y ∧ m x y ≠ 0
    · obtain ⟨x,y,e,n⟩ := k
      exact Or.inl (funext fun u => funext fun v => anyPair a nd h.c h.s h.t e n u v)
    push Not at k
    right
    rcases dichotomy a nd (fun i => m i i) (fun q i => h.t q i i) with z|z
    · left; funext x y
      by_cases e : x = y
      · subst y; exact z x
      exact k x y e
    right; funext x y
    by_cases e : x = y
    · subst y; rw [z,(meetLaws a).2.2.1]
    simp [meet,e,k x y e]
  · rintro (rfl|rfl|rfl)
    · exact ⟨add_comm,add_assoc,(existsLaw B).equiv⟩
    · exact ⟨fun _ _ => rfl, fun _ _ _ => rfl, fun q _ _ => Otherness.Return.zero B q⟩
    exact ⟨(meetLaws a).2.1,(meetLaws a).2.2.2.1,(meetLaws a).2.2.2.2⟩

omit [Module F V] in
theorem meetBlind : Blind (meet : V → V → V) := by
  classical
  intro p h x y
  simp only [meet,apply_ite p,p.injective.eq_iff,h]

theorem counter (a : B.IsAlt) (nd : B.Nondegenerate) :
    Rules B meet ∧ (∀ x : V, meet x x = x) ∧ ¬ Survives B meet := by
  refine ⟨(three a nd _).mpr (.inr (.inr rfl)),(meetLaws a).2.2.1,?_⟩
  rintro ⟨x,y,e,n⟩
  exact n (by simp [meet,(edge_nonzero a e).2.2])

theorem survivesIff (a : B.IsAlt) (nd : B.Nondegenerate) {m : V → V → V}
    (h : Rules B m) {x y : V} (e : B x y = 1) :
    Survives B m ↔ m = (· + ·) := by
  constructor
  · rintro ⟨u,v,k,n⟩
    exact funext fun i => funext fun j => oneEdge a nd h.c h.s h.t k n i j
  rintro rfl
  exact ⟨x,y,e,fun l => (edge_nonzero a e).2.2 (sum_zero.mp l)⟩

theorem labelTest (a : B.IsAlt) (nd : B.Nondegenerate) {m : V → V → V}
    (h : Rules B m) {x y w : V} (e : B x y = 1)
    (w0 : w ≠ 0) (wx : w ≠ x) (wy : w ≠ y) (ws : w ≠ x+y) :
    Survives B m ↔ ¬ Blind m := by
  classical
  rw [survivesIff a nd h e]
  constructor
  · rintro rfl k
    obtain ⟨u,v,d⟩ := edge_nonzero a e
    have nz : 0 ≠ x+y := fun l => d (sum_zero.mp l.symm)
    have dx : x ≠ x+y := fun l => v (add_eq_left.mp l.symm)
    have dy : y ≠ x+y := fun l => u (add_eq_right.mp l.symm)
    have l := k (Equiv.swap (x+y) w) (Equiv.swap_apply_of_ne_of_ne nz w0.symm) x y
    rw [Equiv.swap_apply_left,Equiv.swap_apply_of_ne_of_ne dx wx.symm,
      Equiv.swap_apply_of_ne_of_ne dy wy.symm] at l
    exact ws l
  intro k
  rcases (three a nd _).mp h with r|r|r
  · exact r
  · subst m; exact (k (fun _ hp _ _ => hp)).elim
  subst m; exact (k meetBlind).elim

abbrev Recovers {Y : Type} (R : Bool → Y) :=
  ∃ d : {y // ∃ b, R b = y} → Bool, ∀ b, d ⟨R b,b,rfl⟩ = b

abbrev Candidate (B : LinearMap.BilinForm F V) := {m // Rules B m}
def target (B : LinearMap.BilinForm F V) (i : Candidate B) := Survives B i.val
abbrev Reads {Y : Type} (B : LinearMap.BilinForm F V) (R : Candidate B → Y) :=
  ∃ d : {y // ∃ i, R i = y} → Prop, ∀ i, d ⟨R i,i,rfl⟩ = target B i

theorem baseCollision (a : B.IsAlt) (nd : B.Nondegenerate) {x y : V} (e : B x y = 1)
    {Y : Type} (base : Y) : ¬ Reads B (fun _ => base) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have h := (three a nd (· + ·)).mpr (.inl rfl)
  have p := (survivesIff a nd h e).mpr rfl
  have f := k ⟨_,h⟩ ⟨_,(counter a nd).1⟩ rfl
  exact (counter a nd).2.2 (f.mp p)

theorem repair {Y Z : Type} (base : Y) (r : Candidate B → Z) :
    Reads B (fun i => (base,r i)) ↔
    ∀ i j, target B i ≠ target B j → r i ≠ r j := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j n e
    exact n (h i j (Prod.ext rfl e))
  intro h i j e
  by_contra n
  exact h i j n (congrArg Prod.snd e)

theorem bit (a : B.IsAlt) (nd : B.Nondegenerate) {x y : V} (e : B x y = 1) :
    Reads B (fun i => B x (i.val x y)) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have k (i : Candidate B) : target B i ↔ B x (i.val x y) = 1 := by
    constructor
    · intro p
      rw [(survivesIff a nd i.property e).mp p,map_add,a.self_eq_zero,zero_add,e]
    intro p
    exact ⟨x,y,e,fun z => zero_ne_one (by rw [z,map_zero] at p; exact p)⟩
  intro i j eq
  exact propext ((k i).trans (eq ▸ (k j).symm : B x (i.val x y) = 1 ↔ target B j))
end Otherness.Survival

namespace Otherness.Survival
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- A relational formula, without a composition symbol or charge addition. -/
def Third (B : LinearMap.BilinForm F V) (x y z : V) : Prop :=
  B z x = 1 ∧ B z y = 1 ∧ ∀ q, B x q = 0 → B y q = 0 → B z q = 0

theorem thirdIff (a : B.IsAlt) (nd : B.Nondegenerate) {x y : V} (e : B x y = 1)
    (z : V) : Third B x y z ↔ z = x+y := by
  have d := (Otherness.Return.symm a y x).trans e
  constructor
  · rintro ⟨u,v,k⟩
    apply (reading nd x y _).mp
    intro q
    let r := q + B y q • x + B x q • y
    have rx : B x r = 0 := by simp [r,map_add,map_smul,a.self_eq_zero,e,double]
    have ry : B y r = 0 := by simp [r,map_add,map_smul,a.self_eq_zero,d,double]
    have w := k r rx ry
    simp only [r,map_add,map_smul,smul_eq_mul,u,v,mul_one,add_assoc,sum_zero] at w
    exact w.trans (add_comm _ _)
  rintro rfl
  refine ⟨?_,?_,?_⟩
  · rw [map_add,LinearMap.add_apply,a.self_eq_zero,d,zero_add]
  · rw [map_add,LinearMap.add_apply,a.self_eq_zero,e,add_zero]
  intro q u v
  rw [map_add,LinearMap.add_apply,u,v,zero_add]

theorem uniqueThird (a : B.IsAlt) (nd : B.Nondegenerate) {x y : V} (e : B x y = 1) :
    ∃! z, Third B x y z ∧ z ≠ 0 := by
  refine ⟨x+y,⟨(thirdIff a nd e _).mpr rfl,
    fun l => (edge_nonzero a e).2.2 (sum_zero.mp l)⟩,?_⟩
  exact fun z k => (thirdIff a nd e z).mp k.1
end Otherness.Survival
