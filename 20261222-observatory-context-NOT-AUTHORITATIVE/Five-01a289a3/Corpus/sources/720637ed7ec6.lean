import Contact

/-! On an asymmetric reusable machine, any target is reachable without
ever crossing between two distinct active values. The bound is uniform
over the preparation, the orientations and the hidden coordinates. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def sq (m : Machine) (i : Key) (x : X) := step m i (step m i x)

theorem no_alias (r : Reuse m x) (h : ∀ a b y, sq m a y = sq m b y)
    (p : perm i j k) : step m i x ≠ step m j (step m k x) := by
  intro e
  let A := step m j
  let B := step m k
  let C := step m i
  have c (y) : C y = A (B y) := unif r [i] [j,k] x e y
  have eq (y) : A (A y) = B (B y) := h j k y
  have aba (y) : A (B (A y)) = B y := by
    obtain ⟨z,rfl⟩ := letterOn m k y
    have t : C (C z) = B (B z) := h i k z
    rw [c,c] at t
    exact t
  have commute (y) : A (A (B y)) = B (A (A y)) := by rw [eq,eq y]
  have twice (y) : A (A (A (A y))) = y := by
    apply inj m k
    change B _ = B _
    rw [← commute]
    exact (congrArg A (aba (A y))).trans (aba y)
  apply triangle m (show perm k j i from ⟨p.2.2.symm,p.2.1.symm,p.1.symm⟩) x
  change B (A (C x)) = x
  rw [c,commute,← eq,twice]

theorem different_squares (r : Reuse m x) (bad : ¬m.Regular) (y : X) :
    ∃ a b, sq m a y ≠ sq m b y := by
  apply Classical.byContradiction
  intro no
  have h (a b z) : sq m a z = sq m b z := unif r [a,a] [b,b] y
    (Classical.byContradiction fun n => no ⟨a,b,n⟩) z
  have pass (a b c : Key) (p : perm a b c) : Pass m x a b c :=
    (decode _ _ _ _).mpr ⟨no_alias r h p,no_alias r h p.swap.turn⟩
  exact bad ((classification r).2.1.mp ⟨pass _ _ _ (by unfold perm; decide),
    pass _ _ _ (by unfold perm; decide),pass _ _ _ (by unfold perm; decide)⟩)

theorem zero_routes (r : Reuse m x) (bad : ¬m.Regular) (p : y.1 = 0) (q : z.1 = 0) :
    Route m y z 4 := by
  obtain ⟨a,b,ne⟩ := different_squares r bad y
  let t := sq m a y
  let s := sq m b y
  have l : Route m y t 2 := repeat_route m a p
  have k : Route m y s 2 := repeat_route m b p
  have near (v : X) (e : v = y ∨ v = t ∨ v = s) : Route m y v 2 := by
    rcases e with rfl|rfl|rfl
    · exact still _ _ _
    · exact l
    · exact k
  by_cases reach : z = y ∨ z = t ∨ z = s
  · exact (near _ reach).chain (still _ _ 2)
  obtain ⟨u,rfl⟩ := letterOn m a z
  obtain ⟨v,rfl⟩ := letterOn m a u
  have f : v.1 = 0 := (closedSq m a v).symm.trans q
  apply Route.chain _ (repeat_route m a f)
  apply near
  have et : t.1 = 0 := (closedSq m a y).trans p
  have es : s.1 = 0 := (closedSq m b y).trans p
  have nt : t ≠ y := square m a y
  have ns : s ≠ y := square m b y
  have nv := square m a v
  change t ≠ s at ne
  simp only [ne_eq,Prod.ext_iff,p,q,f,et,es,true_and] at nt ns nv ne reach ⊢
  exact (by decide +kernel : ∀ y t s z v : V, t ≠ y → s ≠ y → z ≠ v → t ≠ s →
    ¬ (z = y ∨ z = t ∨ z = s) → v = y ∨ v = t ∨ v = s) _ _ _ _ _ nt ns nv ne reach

theorem bypass (r : Reuse m x) (bad : ¬m.Regular) (y z : X) : Route m y z 6 := by
  obtain ⟨a,p,u⟩ := (hubs m y).1
  obtain ⟨b,q,v⟩ := (hubs m z).2
  exact (u.chain (zero_routes r bad p q)).chain v

#print axioms no_alias
#print axioms different_squares
#print axioms zero_routes
#print axioms bypass
end TwistStudy.Memory.React.Formation
