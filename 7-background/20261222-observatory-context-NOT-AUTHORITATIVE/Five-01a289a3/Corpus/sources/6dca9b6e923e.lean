import JointWords

/-! A synchronous control even for matching visible axes. The two choices
of parity give genuine residual freedom in the successful case. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return
set_option maxHeartbeats 8000000

def wired (k : Bool) : Send := fun i => project k (mark i)

theorem quaternion_words (k : Bool) (w : Path) :
    away true (wired k) w = project k (home w) := by
  induction w with
  | nil => exact (by decide : ∀ u, (0:E) = project u 0) k
  | cons i w ih => rw [away,home,ih,section_law.2.2.2.2.2]; rfl

theorem wired_active : ∀ t k, Active t (wired k) := by
  intro t k
  exact ⟨[0],[1],(by decide : ∀ t k, away t (wired k) ([0]++[1]) ≠
    away t (wired k) ([1]++[0])) t k⟩

theorem compact (k : Bool) : Fits (paired true (wired k)) 16 := by
  refine ⟨id,project k,?_⟩
  rintro _ _ ⟨w,rfl,rfl⟩
  exact ⟨_,rfl,(quaternion_words _ _).symm⟩

theorem wired_shared (k : Bool) : Shared true (paired true (wired k)) := by
  have h := system (wired_active true k)
  exact (shared_iff h).mpr ((fits_iff h).mp (compact k))

theorem aligned (t k : Bool) (w : Path) : Visible (home w) (away t (wired k) w) := by
  have h := visible_system t
  induction w with
  | nil => rfl
  | cons i w ih =>
    exact h.join ((by unfold Visible; decide : ∀ i k, Visible (mark i) (wired k i)) i k) ih

-- AABB is an invisible change of transport at the return origin.
theorem loop : home [0,0,1,1] = 0 ∧
    ∀ k, away false (wired k) [0,0,1,1] = 2 ∧ away true (wired k) [0,0,1,1] = 0 := by decide

theorem mismatch (k : Bool) : paired false (wired k) = Visible := by
  have h := system (wired_active false k)
  funext g x; apply propext
  constructor
  · rintro ⟨w,rfl,rfl⟩; exact aligned _ _ w
  · intro e
    obtain ⟨y,p⟩ := h.left g
    have q : Visible g y := by
      obtain ⟨w,rfl,rfl⟩ := p
      exact aligned _ _ w
    have bothSigns : paired false (wired k) 0 2 := ⟨_,loop.1,(loop.2 k).1⟩
    have r := h.join bothSigns p
    rw [(unitG _).1] at r
    rcases (Two.quotient.2.2.1 false x y).mp ((Eq.symm e).trans q) with rfl|rfl
    · exact p
    · exact r

theorem ambiguity :
    (∀ k, Shared true (paired true (wired k))) ∧
    (∀ x, project false (sec x) = project true (sec x)) ∧
    project false tt = 0 ∧ project true tt = 2 :=
  ⟨wired_shared,by decide,by decide,by decide⟩

-- Dropping order sensitivity leaves a composable two-record dihedral
-- example, with a nonconstant transport in the rotation subgroup.
def passive : Send := fun i => if i = 0 then 2 else 0
def collapsed (g : G) : E := if (aa g + (pq g).val/2%2)%2 = 1 then 2 else 0

theorem passive_words (w : Path) : away false passive w = collapsed (home w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [away,home,ih]
    exact (by decide +kernel : ∀ i g, D (passive i) (collapsed g) =
      collapsed (gmul (mark i) g)) i _

theorem inactive : Fits (paired false passive) 16 ∧
    away false passive [0] ≠ away false passive [] ∧ ¬ Active false passive := by
  refine ⟨⟨id,collapsed,?_⟩,by decide,?_⟩
  · rintro _ _ ⟨w,rfl,rfl⟩; exact ⟨_,rfl,(passive_words _).symm⟩
  · rintro ⟨u,v,ne⟩
    apply ne
    rw [passive_words,passive_words,(append false passive _ _).1,(append false passive _ _).1]
    exact (by decide +kernel : ∀ g h, collapsed (gmul g h) = collapsed (gmul h g)) _ _

#print axioms wired_shared
#print axioms aligned
#print axioms loop
#print axioms mismatch
#print axioms ambiguity
#print axioms inactive
end TwistStudy.Memory.Joint
