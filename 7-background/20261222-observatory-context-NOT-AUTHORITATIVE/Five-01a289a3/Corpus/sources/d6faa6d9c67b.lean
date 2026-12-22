import DepthMinimum

/-! Seam memory is measured by the continuation test itself. A code is sufficient exactly when it determines every future coincidence. The same capacity counts a fixed menu of repairs. -/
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


variable {n j : Nat} {B : Type}

def FitsIn (f : Path → B) (n : Nat) := ∃ d : Path → Fin n, Recovers d f

theorem sized {f : Path → B} (n : Nat) (a : ¬Wide f (n+1)) : FitsIn f n := by
  induction n with
  | zero =>
    exact False.elim (a ⟨fun _ => [],fun _ _ _ => by omega⟩)
  | succ n ih =>
    by_cases b : Wide f (n+1)
    · obtain ⟨l,k⟩ := b
      have all (w : Path) : ∃ i, f (l i) = f w := by
        apply Classical.byContradiction; intro miss
        apply a
        let L (i : Fin (n+1+1)) := if h : i.val < n+1 then l ⟨i.val,h⟩ else w
        refine ⟨L,fun i j h => ?_⟩
        unfold L at h
        split at h <;> split at h
        · exact Fin.ext (congrArg (Fin.val (n := n+1)) (k _ _ h))
        · exact False.elim (miss ⟨_,h⟩)
        · exact False.elim (miss ⟨_,h.symm⟩)
        · omega
      refine ⟨fun w => Classical.choose (all w),criterion.mpr (fun u v h => ?_)⟩
      exact (Classical.choose_spec (all u)).symm.trans
        ((congrArg (fun i => f (l i)) h).trans (Classical.choose_spec (all v)))
    · obtain ⟨d,e⟩ := ih b
      exact ⟨fun w => Fin.castSucc (d w),criterion.mpr fun u v h =>
        criterion.mp e _ _ (Fin.ext (congrArg (Fin.val (n := n+1)) h))⟩

theorem fits_bound {f : Path → B} (h : Wide f n) (a : FitsIn f j) : n ≤ j := by
  obtain ⟨d,g⟩ := a
  exact width h d (criterion.mp g)

def Repairs (P : Chart) (n : Nat) :=
  ∃ R : Fin n → Path, ∀ w, ∃ i, Diagonal P (R i ++ w)

theorem idle_of_feet (J : Join m x A P c e) (tab : Table A (prod t)) (d : Feet P)
    (cl : FlatProduct P) : Diagonal P [] := by
  obtain ⟨w,a,b⟩ := ((feet_iff _).mp d []).1
  have h : Diagonal P w := a.trans b.symm
  exact (strip J tab [] w).mp (cl (cube w) w (cl _ _ (cl _ _ h h) h) h)

theorem repair_iff (J : Join m x A P c e) (tab : Table A (prod t))
    (d : Feet P) (cl : FlatProduct P) (n : Nat) :
    Repairs P n ↔ FitsIn (completes P) n := by
  classical
  have idle := idle_of_feet J tab d cl
  constructor
  · rintro ⟨R,h⟩
    obtain ⟨_,p⟩ := (realizations tab).1 c J.first
    obtain ⟨_,q⟩ := (realizations tab).1 e J.second
    have a := acts J tab
    have hit w := (base_fixed J tab cl idle _).mp (Classical.choose_spec (h w))
    have val w : startAt P w = carry P (cube (R (Classical.choose (h w)))) (startAt P []) := by
      have l := hit w
      rw [a.2.1,stepAt,List.append_nil] at l
      rw [← l,← a.2.1,fourth_id a p q,a.1]
    refine ⟨fun w => Classical.choose (h w),criterion.mpr fun u v eq => ?_⟩
    have e : startAt P u = startAt P v := (val u).trans
      ((congrArg (fun i => carry P (cube (R i)) (startAt P [])) eq).trans (val v).symm)
    exact congrArg Subtype.val e
  · rintro ⟨d,g⟩
    let R (i : Fin n) := if l : ∃ w, d w = i then cube (Classical.choose l) else []
    refine ⟨R,fun w => ⟨d w,?_⟩⟩
    have b : ∃ v, d v = d w := ⟨_,rfl⟩
    have h := criterion.mp g _ _ (Classical.choose_spec b)
    rw [show R (d w) = cube (Classical.choose b) by simp only [R,dite_eq_left b]]
    exact Eq.mp (congrFun h _) ((strip J tab [] _).mpr idle)

#print axioms sized
#print axioms fits_bound
#print axioms idle_of_feet
#print axioms repair_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian
