import FaceClosure

/-! A criterion using only the image of the two setpoint projections.
If the sixteen endpoints are all told apart, missing even one cross
pair of attained depths forces both alphabets past four values. -/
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

def Rectangle (P : Chart) :=
  ∀ u v, ∃ w, left P w = left P u ∧ right P w = right P v

def Small (f : Depth) := ∃ d : Path → Fin 4, ∀ u v, d u = d v → f u = f v

theorem small_or_wide (f : Depth) : Small f ∨ Wide f 5 := by
  by_cases a : Wide f 5
  · exact .inr a
  left
  have extend {n : Nat} (b : Wide f n) (q : ¬Wide f (n+1)) : Small f ∨ 4 < n := by
    by_cases d : n ≤ 4
    · left
      obtain ⟨l,k⟩ := b
      have all (w : Path) : ∃ i, f (l i) = f w := by
        apply Classical.byContradiction; intro miss
        apply q
        let L (i : Fin (n+1)) := if h : i.val < n then l ⟨i.val,h⟩ else w
        refine ⟨L,fun i j h => ?_⟩
        unfold L at h
        split at h <;> split at h
        · have z := k _ _ h; exact Fin.ext (congrArg (Fin.val (n := n)) z)
        · exact False.elim (miss ⟨_,h⟩)
        · exact False.elim (miss ⟨_,h.symm⟩)
        · omega
      refine ⟨fun w => Fin.castLE d (Classical.choose (all w)),fun u v h => ?_⟩
      have e : Classical.choose (all u) = Classical.choose (all v) := Fin.ext
        (congrArg (Fin.val (n := 4)) h)
      exact (Classical.choose_spec (all u)).symm.trans
        ((congrArg (fun i => f (l i)) e).trans (Classical.choose_spec (all v)))
    · exact .inr (by omega)
  by_cases b : Wide f 4
  · exact (extend b a).resolve_right (by decide)
  by_cases c : Wide f 3
  · exact (extend c b).resolve_right (by decide)
  by_cases d : Wide f 2
  · exact (extend d c).resolve_right (by decide)
  exact (extend (n := 1) ⟨fun _ => [],fun i j _ => Subsingleton.elim _ _⟩
    d).resolve_right (by decide)

def packDepth (i j : Fin 4) : Fin 16 := ⟨4*i.val+j.val,by omega⟩

theorem full_rectangle (h : Wide P 16) (l : Small (left P)) (k : Small (right P)) :
    Rectangle P := by
  obtain ⟨L,a⟩ := h
  obtain ⟨d,g⟩ := l
  obtain ⟨b,f⟩ := k
  have inj : ∀ i j x y, packDepth i j = packDepth x y → i = x ∧ j = y := by decide +kernel
  have e := onto_fin (fun i => packDepth (d (L i)) (b (L i))) (fun i j p =>
    a _ _ ((ext _ _ _).mpr ⟨g _ _ (inj _ _ _ _ p).1,f _ _ (inj _ _ _ _ p).2⟩))
  intro u v
  obtain ⟨i,q⟩ := e (packDepth (d u) (b v))
  exact ⟨L i,g _ _ (inj _ _ _ _ q).1,f _ _ (inj _ _ _ _ q).2⟩

theorem gap (h : Wide P 16) (d : Feet P) (n : ¬Rectangle P) :
    Wide (left P) 5 ∧ Wide (right P) 5 := by
  have p := (feet_iff _).mp d
  rcases small_or_wide (left P) with b|l
  · rcases small_or_wide (right P) with c|r
    · exact False.elim (n (full_rectangle h b c))
    · refine ⟨projected r (fun u => ?_),r⟩
      obtain ⟨v,k,g⟩ := (p u).2; exact ⟨v,g,k⟩
  · exact ⟨l,projected l (fun u => (p u).1)⟩

theorem gap_options (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (h : Wide P 16) (d : Feet P) (n : ¬Rectangle P) : Options m x A :=
  nine r J tab (gap h d n).1 (gap h d n).2 (fewer h (by decide))

#print axioms small_or_wide
#print axioms full_rectangle
#print axioms gap
#print axioms gap_options
end TwistStudy.Memory.React.Formation.Handoff.Meridian
