import FaceCapacity

/-! Local substitution means equal depth experiments may replace one
another next to one letter. No inversion, order symmetry, common
product, cardinality, sign convention or depth decoder is assumed. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}

def Substitute (f : Depth) := ∀ u v, f u = f v → ∀ i : Key,
  f (i::u) = f (i::v) ∧ f (u ++ [i]) = f (v ++ [i])
def ExactArm (c : Kit) (f : Depth) := ∀ u v, f u = f v ↔ Equivalent c u v

theorem glue (g : Substitute f) {a b : Path} (k : f u = f v) (l : f a = f b) :
    f (u++a) = f (v++b) := by
  have suffix (w : Path) : ∀ i j, f i = f j → f (i++w) = f (j++w) := by
    induction w with
    | nil => simp
    | cons i w ih =>
      intro j z eq
      simpa using ih _ _ (g j z eq i).2
  have pre (w : Path) : f (w++a) = f (w++b) := by
    induction w with
    | nil => exact l
    | cons i w ih => exact (g _ _ ih i).1
  exact (suffix a _ _ k).trans (pre v)

theorem exact_sub (p : Models c t s) (a : ExactArm c f) : Substitute f := by
  intro u v e i
  have l := (p u v).mp ((a _ _).mp e)
  constructor
  · rw [a,p,away,away,l]
  · rw [a,p,(Joint.append t s u [i]).2,(Joint.append t s v [i]).2,l]

def Ties (f : Depth) (t : Bool) (s : Send) (i j : E) :=
  ∃ u v, f u = f v ∧ away t s u = i ∧ away t s v = j

theorem concat {a b k l : E} (g : Substitute f)
    (h : Ties f t s a b) (z : Ties f t s k l) :
    Ties f t s (prod t a k) (prod t b l) := by
  obtain ⟨u,v,e,rfl,rfl⟩ := h
  obtain ⟨i,j,d,rfl,rfl⟩ := z
  exact ⟨_,_,glue g e d,(Joint.append t s u i).2,(Joint.append t s v j).2⟩

theorem separates (p : Models c t s) (q : FromKit c f) (g : Substitute f)
    (o : OrderTest f) : ExactArm c f := by
  obtain ⟨u,v,n⟩ := o
  have ne : away t s (u++v) ≠ away t s (v++u) :=
    fun e => n (q _ _ ((p _ _).mpr e))
  have act : Active t s := ⟨u,v,ne⟩
  have diag (i : E) : Ties f t s i i := by
    obtain ⟨w,l⟩ := onto8 act i
    exact ⟨w,w,rfl,l,l⟩
  have collapse (r : E) (k : r ≠ 0) (h : Ties f t s 0 r) : Ties f t s 0 2 := by
    rcases (by decide +kernel : ∀ t r, r ≠ 0 → r = 2 ∨ prod t r r = 2 ∨
        ∃ j, prod t (prod t r j) (prod t r (inv t j)) = 2) t r k with rfl|l|⟨j,l⟩
    · exact h
    · have z := concat g h h
      rwa [(unitE t _).1,l] at z
    · have z := concat g (concat g h (diag j)) (concat g h (diag (inv t j)))
      rwa [(unitE t _).1,(unitE t _).1,l,
        (by decide : ∀ t j, prod t j (inv t j) = 0) t j] at z
  intro i j
  refine ⟨fun d => (p i j).mpr ?_,q i j⟩
  apply Classical.byContradiction
  intro bad
  have z := concat g (diag (inv t (away t s i))) (show Ties f t s _ _ from ⟨i,j,d,rfl,rfl⟩)
  rw [((unitE t _).2.2.2.2 _).mpr rfl] at z
  have k := collapse _ (fun l => bad (((unitE t _).2.2.2.2 _).mp l)) z
  have sw : prod t 2 (away t s (u++v)) = away t s (v++u) := by
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at ne ⊢
    exact (by decide +kernel : ∀ t a b, prod t a b ≠ prod t b a →
      prod t 2 (prod t a b) = prod t b a) _ _ _ ne
  have w := concat g k (diag (away t s (u++v)))
  rw [(unitE t _).1,sw] at w
  obtain ⟨a,b,e,r,l⟩ := w
  exact n ((q _ _ ((p _ _).mpr r.symm)).trans (e.trans (q _ _ ((p _ _).mpr l))))

theorem full_arm (p : Models c t s) (a : ExactArm c f) (o : OrderTest f) :
    Wide f 8 := by
  obtain ⟨u,v,n⟩ := o
  have h : Active t s := ⟨u,v,fun e => n ((a _ _).mpr ((p _ _).mpr e))⟩
  let F (i) := Classical.choose (onto8 h i)
  have l (i) : away t s (F i) = i := Classical.choose_spec (onto8 h i)
  exact ⟨F,fun i j e => (l i).symm.trans (((p _ _).mp ((a _ _).mp e)).trans (l j))⟩

theorem fewer {B : Type} {F : Path → B} {k n : Nat} (a : Wide F k) (h : n ≤ k) :
    Wide F n := by
  obtain ⟨r,e⟩ := a
  exact ⟨fun i => r (Fin.castLE h i),fun i j l => Fin.ext (congrArg (Fin.val (n := k)) (e _ _ l))⟩

#print axioms glue
#print axioms exact_sub
#print axioms concat
#print axioms separates
#print axioms full_arm
#print axioms fewer
end TwistStudy.Memory.React.Formation.Handoff.Meridian
