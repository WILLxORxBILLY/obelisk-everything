import DepthFibres

/-! If the two fusion readings jointly carry sixteen distinct points,
each surjective arm detects every central sign change. Find a word in
the other kernel and reduce it to the central element by squares or
conjugation. No agreement at the interface is used. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}
variable {k : Bool} {i : Fin 4}


def ByClass (t : Bool) (s : Send) (f : Depth) :=
  ∀ u v, away t s u = away t s v → f u = f v

theorem by_class (p : Models c t s) (a : FromKit c f) : ByClass t s f :=
  fun u v e => a u v ((p _ _).mpr e)

def KillsOther (t : Bool) (s s' : Send) (a : E) :=
  ∃ w, away t s w = a ∧ away t s' w = 0

theorem isolate (a : Active t s) (l : ∃ u v, away t s' u = away t s' v ∧
    away t s u ≠ away t s v) : KillsOther t s s' 2 := by
  obtain ⟨u,v,g,n⟩ := l
  have pow (s : Send) (w : Path) : away t s (cube w) = inv t (away t s w) := by
    rw [cube,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]; rfl
  have cl (i j) (hi : KillsOther t s s' i) (hj : KillsOther t s s' j) :
      KillsOther t s s' (prod t i j) := by
    obtain ⟨b,l,h⟩ := hi; obtain ⟨d,y,z⟩ := hj
    exact ⟨b++d,by rw [(Joint.append _ _ _ _).2,l,y],
      by rw [(Joint.append _ _ _ _).2,h,z,(unitE _ _).1]⟩
  let k := prod t (inv t (away t s u)) (away t s v)
  have hit : KillsOther t s s' k :=
    ⟨cube u ++ v,by rw [(Joint.append _ _ _ _).2,pow],
      by rw [(Joint.append _ _ _ _).2,pow]; exact ((unitE _ _).2.2.2.2 _).mpr g⟩
  have ne : k ≠ 0 := mt ((unitE _ _).2.2.2.2 _).mp n
  rcases (by decide +kernel : ∀ t k, k ≠ 0 → k = 2 ∨ prod t k k = 2 ∨
    ∃ j, prod t (prod t k j) (prod t k (inv t j)) = 2) t k ne with h|h|⟨j,h⟩
  · rwa [← h]
  · rw [← h]; exact cl k k hit hit
  · obtain ⟨w,e⟩ := onto8 a j
    obtain ⟨d,b,f⟩ := hit
    refine ⟨(d++w)++(d++cube w),?_,?_⟩
    · rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
        (Joint.append _ _ _ _).2,pow,b,e,h]
    · rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
        (Joint.append _ _ _ _).2,pow,f,(unitE _ _).1,(unitE _ _).1]
      exact (by decide : ∀ t a, prod t a (inv t a) = 0) _ _

theorem sign_seen (z : Wide P 16) (a : Active t s)
    (faith : ∀ u v, P u = P v → away t s u = away t s v) (b : ByClass t s f)
    (d : ByClass t s' h) (joint : ∀ u v, f u = f v → h u = h v → P u = P v)
    (u v : Path) (eq : away t s v = flip t (away t s u)) : f u ≠ f v := by
  have bad : ∃ u v, away t s' u = away t s' v ∧ away t s u ≠ away t s v := by
    apply Classical.byContradiction; intro no
    apply (by decide : ¬16 ≤ 8)
    apply width z (away t s')
    exact fun i j l => joint i j (b i j (Classical.byContradiction
      fun n => no ⟨i,j,l,n⟩)) (d _ _ l)
  obtain ⟨w,g,l⟩ := isolate a bad
  have collapse (x : Path) : P x ≠ P (w++x) := by
    intro e
    have t' := faith _ _ e
    rw [(Joint.append _ _ _ _).2,g] at t'
    exact (unitE _ _).2.2.1 t'.symm
  intro e
  apply collapse u
  exact joint _ _ (e.trans (b v _ (by rw [(Joint.append _ _ _ _).2,g,eq]; rfl)))
    (d _ _ (by rw [(Joint.append _ _ _ _).2,l,(unitE _ _).1]))

#print axioms by_class
#print axioms isolate
#print axioms sign_seen
end TwistStudy.Memory.React.Formation.Handoff.Meridian
