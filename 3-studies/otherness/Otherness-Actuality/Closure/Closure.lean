import Survival
set_option autoImplicit false
noncomputable section
namespace Otherness.Closure
open Otherness.Return Otherness.Survival
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable {m : V → V → V} (a : B.IsAlt) (nd : B.Nondegenerate)
  (s : ∀ x y z, m (m x y) z = m x (m y z))
  (p : ∀ x y, B x y = 1 → m x y = x+y)

include nd in
theorem hitSome {x : V} (n : x ≠ 0) : ∃ q, B x q = 1 := by
  by_contra! h
  exact n (nd.1 _ fun q => (binary _).resolve_right (h q))

include nd in
theorem common {x y : V} (nx : x ≠ 0) (ny : y ≠ 0) :
    ∃ q, B x q = 1 ∧ B y q = 1 := by
  obtain ⟨r,k⟩ := hitSome nd nx
  obtain ⟨u,v⟩ := hitSome nd ny
  rcases binary (B y r) with l|l
  · rcases binary (B x u) with j|j
    · exact ⟨r+u,by rw [map_add,k,j,add_zero],by rw [map_add,l,v,zero_add]⟩
    exact ⟨u,j,v⟩
  exact ⟨r,k,l⟩

include a s p in
theorem edge {x y : V} (e : B x y = 1) :
    m x x = m y y ∧ m (m x x) y = y ∧ m y (m x x) = y := by
  have d := (Otherness.Return.symm a y x).trans e
  have r : m x (x+y) = y := by
    rw [p _ _ (by rw [map_add,a.self_eq_zero,e,zero_add]),← add_assoc,double,zero_add]
  have k : m (x+y) x = y := by
    rw [p _ _ (by rw [map_add,LinearMap.add_apply,a.self_eq_zero,d,zero_add]),
      add_comm (x+y),← add_assoc,double,zero_add]
  have u : m (x+y) y = x := by
    rw [p _ _ (by rw [map_add,LinearMap.add_apply,a.self_eq_zero,e,add_zero]),
      add_assoc,double,add_zero]
  refine ⟨?_,?_,?_⟩
  · have w := s x (x+y) y; rw [r,u] at w; exact w.symm
  · rw [s,p x y e,r]
  rw [← s,p y x d,add_comm y x,k]

include a nd s p in
theorem units : (∀ x, m x x = 0) ∧ (∀ x, m 0 x = x) ∧ (∀ x, m x 0 = x) := by
  have eq {x y : V} (nx : x ≠ 0) (ny : y ≠ 0) : m x x = m y y := by
    obtain ⟨q,h,k⟩ := common nd nx ny
    exact (edge a s p h).1.trans (edge a s p k).1.symm
  have sq (x : V) (nx : x ≠ 0) : m x x = 0 := by
    by_contra n
    obtain ⟨y,h⟩ := hitSome nd n
    have f := (edge a s p h).2.1
    rw [← eq nx n,p _ _ h] at f
    exact n (add_eq_right.mp f)
  have id (x : V) (nx : x ≠ 0) : m 0 x = x ∧ m x 0 = x := by
    obtain ⟨y,h⟩ := hitSome nd nx
    have f := (edge a s p ((Otherness.Return.symm a y x).trans h)).2
    rwa [sq y (edge_nonzero a h).2.1] at f
  have z : m 0 0 = 0 := by
    by_cases n : m 0 0 = 0
    · exact n
    have k := s 0 0 (m 0 0)
    rw [sq _ n,(id _ n).1,(id _ n).1] at k
    exact k.symm
  refine ⟨fun x => ?_,fun x => ?_,fun x => ?_⟩
  · by_cases n : x = 0
    · subst x; exact z
    exact sq x n
  · by_cases n : x = 0
    · subst x; exact z
    exact (id x n).1
  by_cases n : x = 0
  · subst x; exact z
  exact (id x n).2

/-- A candidate must be silent on common positives and common silences. -/
def Compatible (B : LinearMap.BilinForm F V) (x y z : V) :=
  ∀ q, B x q = B y q → B z q = 0

/-- Ordering by inclusion of positive comparison profiles. -/
def Completion (B : LinearMap.BilinForm F V) (x y z : V) :=
  Compatible B x y z ∧ ∀ w, Compatible B x y w → ∀ q, B w q = 1 → B z q = 1

include nd in
theorem pool (x y z : V) : Compatible B x y z ↔ z = 0 ∨ z = x+y := by
  constructor
  · intro k
    by_cases n : z = 0
    · exact Or.inl n
    obtain ⟨r,l⟩ := hitSome nd n
    have f (q : V) (h : B z q = 1) : B x q + B y q = 1 :=
      (binary _).resolve_left fun u => zero_ne_one ((k q (sum_zero.mp u)).symm.trans h)
    right
    apply (reading nd x y z).mp
    intro q
    rcases binary (B z q) with e|e
    · have u := f (q+r) (by rw [map_add,e,l,zero_add])
      rw [map_add,map_add,add_add_add_comm,f r l] at u
      exact e.trans (add_eq_right.mp u).symm
    exact e.trans (f q e).symm
  rintro (rfl|rfl) q h
  · simp
  rw [map_add,LinearMap.add_apply,h,double]

include nd in
theorem graph (x y z : V) : Completion B x y z ↔ z = x+y := by
  constructor
  · rintro ⟨k,g⟩
    rcases (pool nd x y z).mp k with rfl|l
    · by_contra n
      obtain ⟨q,h⟩ := hitSome nd (Ne.symm n)
      have u := g _ ((pool nd x y _).mpr (Or.inr rfl)) q h
      simp at u
    exact l
  rintro rfl
  refine ⟨(pool nd x y _).mpr (Or.inr rfl),?_⟩
  intro w k q h
  rcases (pool nd x y w).mp k with rfl|rfl
  · simp at h
  exact h

include a nd s p in
theorem finish (x y : V) : m x y = x+y := by
  obtain ⟨sq,left,right⟩ := units a nd s p
  by_cases nx : x = 0
  · rw [nx,left,zero_add]
  by_cases ny : y = 0
  · rw [ny,right,add_zero]
  by_cases ne : x = y
  · rw [ne,sq,double]
  rcases binary (B x y) with quiet|e
  · have cancel : m x (m x y) = y := by rw [← s,sq,left]
    have n : m x y ≠ 0 := by
      intro z
      rw [z,right] at cancel
      exact ne cancel
    have u : B x (m x y) = 0 := by
      apply (binary _).resolve_right
      intro e
      have f := (p _ _ e).symm.trans cancel
      have g := quiet
      rw [← f,map_add,a.self_eq_zero,e,zero_add] at g
      exact one_ne_zero g
    have silent (q : V) (i : B x q = 1) (j : B y q = 1) : B (m x y) q = 0 := by
      apply (binary _).resolve_right
      intro k
      have d := (Otherness.Return.symm a q x).trans i
      have l := (Otherness.Return.symm a q y).trans j
      have w : B (q+x) (m x y) = 1 := by
        rw [map_add,LinearMap.add_apply,u,add_zero,Otherness.Return.symm a q _,k]
      have f := s q x (m x y)
      rw [cancel,p _ _ d,p _ _ w,p _ _ l,add_assoc] at f
      have g := add_left_cancel f
      have v := g
      have b := congrArg (fun z => B z q) v
      change B (x + m x y) q = B y q at b
      rw [map_add,LinearMap.add_apply,i,k,j,double] at b
      exact zero_ne_one b
    have k : Compatible B x y (m x y) := by
      intro q h
      rcases binary (B y q) with f|f
      · obtain ⟨r,i,j⟩ := common nd nx ny
        have l := silent (q+r) (by rw [map_add,h,f,i,zero_add]) (by rw [map_add,f,j,zero_add])
        rwa [map_add,silent r i j,add_zero] at l
      exact silent q (h.trans f) f
    exact ((pool nd _ _ _).mp k).resolve_left n
  exact p _ _ e

def Extends (B : LinearMap.BilinForm F V) (f : V → V → V) :=
  (∀ x y z, f (f x y) z = f x (f y z)) ∧ (∀ x y, B x y = 1 → Third B x y (f x y))

include a nd in
theorem uniqueExtension : ∃! f, Extends B f := by
  refine ⟨(· + ·),⟨add_assoc,fun _ _ e => (thirdIff a nd e _).mpr rfl⟩,?_⟩
  intro f h
  funext x y
  exact finish a nd h.1 (fun i j e => (thirdIff a nd e _).mp (h.2 i j e)) x y
end Otherness.Closure

namespace Otherness.Closure
open Otherness.Return Otherness.Survival
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- Pure relation version. No arithmetic on the carrier. -/
def top (R : V → V → Prop) (x y z : V) : Prop :=
  let admissible := fun w => ∀ q, (R x q ↔ R y q) → ¬ R w q
  admissible z ∧ ∀ w, admissible w → ∀ q, R w q → R z q

theorem relational (nd : B.Nondegenerate) (x y z : V) :
    top (fun i j => B i j = 1) x y z ↔ z = x+y := by
  have eq : ∀ u v : F, (u = 1 ↔ v = 1) ↔ u = v := by decide +kernel
  have off : ∀ u : F, (¬ u = 1) ↔ u = 0 := by decide +kernel
  simp only [top,eq,off]
  exact graph nd x y z

def Agree (B : LinearMap.BilinForm F V) (i : V × V) (q : V) := B i.1 q = B i.2 q
def Hull (B : LinearMap.BilinForm F V) (i : V × V) (z : V) :=
  ∀ q, B i.1 q = 0 → B i.2 q = 0 → B z q = 0
abbrev Decodes {Y : Type} (R : V × V → Y) :=
  ∃ d : {y // ∃ i, R i = y} → V, ∀ i, d ⟨R i,i,rfl⟩ = i.1+i.2

theorem agreeExact (nd : B.Nondegenerate) (i j : V × V) :
    Agree B i = Agree B j ↔ i.1+i.2 = j.1+j.2 := by
  have k (v : V × V) (q : V) : Agree B v q ↔ B (v.1+v.2) q = 0 := by
    rw [map_add,LinearMap.add_apply,sum_zero]; rfl
  constructor
  · intro e
    apply sum_zero.mp
    apply nd.1
    intro q
    rw [map_add,LinearMap.add_apply,sum_zero]
    have f := (k i q).symm.trans ((iff_of_eq (congrFun e q)).trans (k j q))
    exact (by decide +kernel : ∀ u v : F, (u = 0 ↔ v = 0) → u = v) _ _ f
  intro e
  funext q
  apply propext
  rw [k,k,e]

theorem agreementRecovery (nd : B.Nondegenerate) : Decodes (Agree B) := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  exact fun i j => (agreeExact nd i j).mp

theorem hullSame (B : LinearMap.BilinForm F V) (x y : V) :
    Hull B (x,y) = Hull B (x,x+y) := by
  funext z
  apply propext
  change (∀ q, B x q = 0 → B y q = 0 → B z q = 0) ↔
    (∀ q, B x q = 0 → B (x+y) q = 0 → B z q = 0)
  constructor
  · intro h q u v
    rw [map_add,LinearMap.add_apply,u,zero_add] at v
    exact h q u v
  intro h q u v
  exact h q u (by rw [map_add,LinearMap.add_apply,u,v,zero_add])

theorem hullCollision (a : B.IsAlt) {x y : V} (e : B x y = 1) :
    ¬ Decodes (Hull B) := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have f : x+y = x+(x+y) := k _ _ (hullSame B x y)
  exact (edge_nonzero a e).1 (add_eq_right.mp (add_left_cancel f).symm)

theorem hullRepair {Y : Type} (B : LinearMap.BilinForm F V) (r : V × V → Y) :
    Decodes (fun i => (Hull B i,r i)) ↔
      ∀ i j, Hull B i = Hull B j → i.1+i.2 ≠ j.1+j.2 → r i ≠ r j := by
  rw [Decodes,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k i j h d e
    exact d (k i j (Prod.ext h e))
  intro k i j e
  exact of_not_not fun d => k i j (congrArg Prod.fst e) d (congrArg Prod.snd e)
end Otherness.Closure

namespace Otherness.Closure
open Otherness.Return Otherness.Survival
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
theorem total (nd : B.Nondegenerate) (x y : V) :
    ∃! z, top (fun i j => B i j = 1) x y z :=
  ⟨x+y,(relational nd _ _ _).mpr rfl,fun z => (relational nd x y z).mp⟩

theorem associative (nd : B.Nondegenerate) (x y z w : V) :
    let G := top (fun i j => B i j = 1)
    (∃ u, G x y u ∧ G u z w) ↔ (∃ v, G y z v ∧ G x v w) := by
  simp only [relational nd]
  simp [add_assoc]

theorem positive (a : B.IsAlt) (nd : B.Nondegenerate) {x y : V} (e : B x y = 1)
    (z : V) : top (fun i j => B i j = 1) x y z ↔ Third B x y z := by
  rw [relational nd,thirdIff a nd e]

def wedge (x y : V) : Fin 3 → V × V := ![(x,y),(x,x+y),(y,x+y)]
theorem triangleRepair (a : B.IsAlt) {x y : V} (e : B x y = 1)
    {Y : Type} (r : Fin 3 → Y) :
    let R := fun i => (Hull B (wedge x y i),r i)
    (∃ d : {v // ∃ i, R i = v} → V, ∀ i, d ⟨R i,i,rfl⟩ =
      (wedge x y i).1 + (wedge x y i).2) ↔ Function.Injective r := by
  dsimp only
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have eq (i : Fin 3) : Hull B (wedge x y i) = Hull B (x,y) := by
    fin_cases i
    · rfl
    · exact (hullSame B x y).symm
    change Hull B (y,x+y) = Hull B (x,y)
    rw [add_comm x y,← hullSame]
    funext z
    exact propext ⟨fun h q u v => h q v u,fun h q u v => h q v u⟩
  obtain ⟨u,v,n⟩ := edge_nonzero a e
  constructor
  · intro k i j h
    have p := k i j (Prod.ext ((eq i).trans (eq j).symm) h)
    have b : x+(x+y) = y := by rw [← add_assoc,double,zero_add]
    have d : y+(x+y) = x := by rw [add_comm x y,← add_assoc,double,zero_add]
    fin_cases i <;> fin_cases j <;> first | rfl | simp [wedge,b,d,u,v,n,Ne.symm n] at p
  intro k i j h
  rw [k (congrArg Prod.snd h)]
end Otherness.Closure
