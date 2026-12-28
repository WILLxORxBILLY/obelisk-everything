import Reach
import Future

/-! Exact profile trichotomy for every view of every minimum table.
    No order distinction is required once the bit law is supplied. -/
namespace Depth
open Future Turns Reach
set_option autoImplicit false
set_option maxHeartbeats 2000000

variable {O : Type} {c : Table} {v : X → O} {x y : X}

def Blind (v : X → O) := ∀ z, v z = v (flip z)
def Constant (v : X → O) := ∀ z t, v z = v t
def One (c : Table) (v : X → O) (x y : X) :=
  v x = v y ∧ ∀ a, v (R c a x) = v (R c a y)
def Two (c : Table) (v : X → O) (x y : X) :=
  One c v x y ∧ ∀ a, One c v (R c a x) (R c a y)

theorem one_symm (h : One c v x y) : One c v y x :=
  ⟨h.1.symm,fun a => (h.2 a).symm⟩

theorem two_symm (h : Two c v x y) : Two c v y x :=
  ⟨one_symm h.1,fun a => one_symm (h.2 a)⟩

theorem either (eq : x.2 = y.2) : y = x ∨ y = flip x := by
  rcases (show ∀ a b : Bool, b = a ∨ b = !a by decide) x.1 y.1 with e|e
  · exact .inl (Prod.ext e eq.symm)
  · exact .inr (Prod.ext e eq.symm)

theorem sign_at (h : v x = v (flip x)) (eq : x.2 = y.2) : v y = v (flip y) := by
  rcases either eq with rfl|rfl
  · exact h
  · simpa [Turns.flip] using h.symm

theorem near (h : Two c v x y) {a : G} {z : X} (e : Side x.2 y.2 z.2 a) :
    v z = v (flip z) := by
  let u : X := (false,a)
  have n : ¬ Active y u := by simp [Active,u,e.2.1]
  have m : ¬ Active y (flip u) := n
  have p := h.2 u
  have q := h.2 (flip u)
  rw [(fixed c u y).mpr n] at p
  rw [(fixed c (flip u) y).mpr m,actor_flip c u x e.1] at q
  rcases e.2.2 with eq|adj
  · exact sign_at (p.1.trans q.1.symm) eq
  obtain ⟨b,r⟩ := onto_neighbor c (R c u x) z adj
  have t := (p.2 b).trans (q.2 b).symm
  rwa [flipped,r] at t

theorem erased (h : Two c v x y) (ne : x ≠ y) : Blind v := by
  intro z
  by_cases eq : x.2 = y.2
  · rcases either eq with e|e
    · exact (ne e.symm).elim
    subst y
    obtain ⟨a,b,r⟩ := two_steps c x z
    have p := (h.2 a).2 b
    rwa [flipped,flipped,r] at p
  obtain ⟨a,e⟩ := separate_near x.2 y.2 z.2 eq
  rcases e with f|f
  · exact near h f
  · exact near (two_symm h) f

theorem blind_eq (h : Blind v) (eq : x.2 = y.2) : v x = v y := by
  rcases either eq with rfl|rfl
  · rfl
  · exact h _

theorem at_cluster (h : One c v x y) (u : Blind v) (z : X) (e : Cluster x.2 y.2 z.2) :
    v z = v x := by
  rcases e with left|right|⟨adj,fix⟩|⟨adj,fix⟩
  · exact blind_eq u left
  · exact (blind_eq u right).trans h.1.symm
  · let a : X := (false,plus x.2 z.2)
    have p := h.2 a
    have n : ¬ Active y a := by simp [Active,a,fix]
    rw [(fixed c a y).mpr n] at p
    exact ((blind_eq u (x := z) (y := R c a x) (join _ _ adj).2.1.symm).trans p).trans h.1.symm
  · let a : X := (false,plus y.2 z.2)
    have p := h.2 a
    have n : ¬ Active x a := by simp [Active,a,fix]
    rw [(fixed c a x).mpr n] at p
    exact (blind_eq u (x := z) (y := R c a y) (join _ _ adj).2.1.symm).trans p.symm

theorem collapse (h : Two c v x y) (ne : x.2 ≠ y.2) : Constant v := by
  have u := erased h (fun e => ne (congrArg Prod.snd e))
  have eq (z : X) : v z = v x := by
    obtain ⟨a,t,b,p,q⟩ := bridge x.2 y.2 z.2 ne
    have pair := h.2 (false,a)
    exact (at_cluster pair u z t).trans
      ((at_cluster pair u (false,b) q).symm.trans (at_cluster h.1 u (false,b) p))
  exact fun z t => (eq z).trans (eq t).symm

theorem form (h : Two c v x y) :
    x = y ∨ (x.2 = y.2 ∧ Blind v) ∨ Constant v := by
  by_cases e : x = y
  · exact .inl e
  by_cases f : x.2 = y.2
  · exact .inr (.inl ⟨f,erased h e⟩)
  exact .inr (.inr (collapse h f))

theorem proj_word (c : Table) (u : List X) (eq : x.2 = y.2) :
    (run (R c) u x).2 = (run (R c) u y).2 := by
  induction u generalizing x y with
  | nil => exact eq
  | cons a p ih =>
    exact ih (x := R c a x) (y := R c a y) (by rw [projection,projection,eq])

theorem full (c : Table) (h : x = y ∨ (x.2 = y.2 ∧ Blind v) ∨ Constant v) :
    Same (R c) v x y := by
  rcases h with e|⟨e,u⟩|k
  · subst y; intro w; rfl
  · exact fun w => blind_eq u (proj_word c w e)
  · exact fun _ => k _ _

theorem restrict_two (h : Same (R c) v x y) : Two c v x y :=
  ⟨⟨h [],fun a => h [a]⟩,fun a => ⟨h [a],fun b => h [a,b]⟩⟩

theorem two_iff : Two c v x y ↔ Same (R c) v x y :=
  ⟨fun h => full _ (form h),restrict_two⟩

theorem trichotomy : Same (R c) v x y ↔
    x = y ∨ (x.2 = y.2 ∧ Blind v) ∨ Constant v :=
  ⟨fun h => form (restrict_two h),full c⟩

theorem independent (c d : Table) (v : X → O) (x y : X) :
    Same (R c) v x y ↔ Same (R d) v x y := trichotomy.trans trichotomy.symm

/-- Reading different bits on both signs over every gap saves one step. -/
theorem one_iff (strong : ∀ z, v z ≠ v (flip z)) : One c v x y ↔ x = y := by
  constructor
  · intro e
    by_cases eq : x.2 = y.2
    · rcases either eq with same|opp
      · exact same.symm
      · exact (strong x (e.1.trans (congrArg v opp))).elim
    obtain ⟨a,onA,offA⟩ := separate x.2 y.2 eq
    let u : X := (false,a)
    have n : ¬ Active y u := by simp [Active,u,offA]
    have p := e.2 u
    have q := e.2 (flip u)
    rw [(fixed c u y).mpr n] at p
    rw [(fixed c (flip u) y).mpr n,actor_flip c u x onA] at q
    exact (strong _ (p.trans q.symm)).elim
  · rintro rfl; exact ⟨rfl,fun _ => rfl⟩

/-- A singleton observation over +IZ. Neither lift of +ZI can reach
    that gap in one step. The bound two is attained for every table. -/
def singleton (u : X) := decide (u = (false,0))
theorem sharp (c : Table) :
    One c singleton (false,1) (true,1) ∧ ¬Same (R c) singleton (false,1) (true,1) := by
  constructor
  · refine ⟨rfl,fun a => ?_⟩
    have off : T a.2 1 ≠ 0 := (show ∀ g, T g 1 ≠ 0 by decide +kernel) a.2
    simp [singleton,R,off]
  intro e
  have same := erased (restrict_two e) (by decide)
  exact Bool.noConfusion (show true = false from same (false,0))

#print axioms erased
#print axioms at_cluster
#print axioms collapse
#print axioms form
#print axioms full
#print axioms restrict_two
#print axioms two_iff
#print axioms trichotomy
#print axioms independent
#print axioms one_iff
#print axioms sharp
end Depth
