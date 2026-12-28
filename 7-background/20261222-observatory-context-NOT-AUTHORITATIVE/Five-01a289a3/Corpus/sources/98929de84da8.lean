import DepthCapacity

/-! Exact counting on states, without assuming either a choice of chart or a bulk class. There are as many states in each seam residual as there are distinct feet. -/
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


variable {n j : Nat}

def number {n j : Nat} (i : Fin n) (k : Fin j) : Fin (n*j) :=
  ⟨i.val*j+k.val, by
    have b := Nat.mul_le_mul_right j i.isLt
    rw [Nat.succ_mul] at b
    omega⟩

theorem number_inj (i l : Fin n) (k h : Fin j) (a : number i k = number l h) :
    i = l ∧ k = h := by
  have e : i.val*j + k.val = l.val*j + h.val := congrArg Fin.val a
  have y : i = l := by
    rcases Nat.lt_trichotomy i.val l.val with t|t|t
    · have b := Nat.mul_le_mul_right j t; rw [Nat.succ_mul] at b; omega
    · exact Fin.ext t
    · have b := Nat.mul_le_mul_right j t; rw [Nat.succ_mul] at b; omega
  subst l; exact ⟨rfl,by omega⟩

theorem repair_lower (r : Reuse m x) (p : FaithfulPoint m x P)
    (a : Repairs P n) (l : FitsIn (left P) j) : 16 ≤ n*j := by
  obtain ⟨R,h⟩ := a
  obtain ⟨g,s⟩ := l
  let i w := Classical.choose (h w)
  have d w : Diagonal P (R (i w) ++ w) := Classical.choose_spec (h w)
  apply width (wide_faithful r p) (fun w => number (i w) (g (R (i w) ++ w)))
  intro u v e
  obtain ⟨a,b⟩ := number_inj _ _ _ _ e
  have x := criterion.mp s _ _ b
  have y := (ext P _ _).mpr ⟨x,(Eq.symm (d u)).trans (x.trans (d v))⟩
  rw [a] at y
  exact (p _ _).mpr (prepend_injective _ _ _ _ _ ((p _ _).mp y))

theorem residual_upper (J : Join m x A P c e) (tab : Table A (prod t))
    (d : Feet P) (cl : FlatProduct P) (a : Wide (completes P) n)
    (l : Wide (left P) j) : n*j ≤ 16 := by
  by_cases zero : j = 0
  · simp [zero]
  have pos : 0 < j := by omega
  obtain ⟨R,h⟩ := a
  obtain ⟨L,s⟩ := l
  have ft k := ((feet_iff _).mp d (L k)).1
  let B k := Classical.choose (ft k)
  have data k : left P (B k) = left P (L k) ∧ right P (B k) = left P (L k) :=
    Classical.choose_spec (ft k)
  have same (i k) : completes P (R i ++ B k) = completes P (R i) := by
    have b : Diagonal P (B k) := (data k).1.trans (data k).2.symm
    have e := (base_fixed J tab cl (idle_of_feet J tab d cl) _).mp b
    rw [stepAt,List.append_nil] at e
    have y := congrArg (carry P (R i)) e
    rw [stepAt,stepAt,List.append_nil] at y
    exact congrArg Subtype.val y
  let i (u : Fin (n*j)) : Fin n := ⟨u.val/j,(Nat.div_lt_iff_lt_mul pos).mpr u.isLt⟩
  let k (u : Fin (n*j)) : Fin j := ⟨u.val%j,Nat.mod_lt _ pos⟩
  let W u := R (i u) ++ B (k u)
  have big : Wide (Joint.actual m x) (n*j) := by
    refine ⟨W,fun u v g => ?_⟩
    have t : completes P (W u) = completes P (W v) := by
      funext z
      have y : Joint.actual m x (z++W u) = Joint.actual m x (z++W v) := by
        rw [at_append m x z (W u),at_append m x z (W v),g]
      simp only [completes,Diagonal,left,right,J.state _ _ y]
    unfold W at t g
    rw [same,same] at t
    have eq := h _ _ t
    rw [eq] at g
    have a := J.state _ _ (prepend_injective _ _ _ _ _ g)
    have b := s _ _ ((data _).1.symm.trans (((ext _ _ _).mp a).1.trans (data _).1))
    have y : u.val/j = v.val/j := congrArg Fin.val eq
    have z : u.val%j = v.val%j := congrArg Fin.val b
    apply Fin.ext; rw [← Nat.mod_add_div u.val j,y,z,Nat.mod_add_div]
  exact width big (fun w => Handoff.index (Joint.actual m x w)) (fun _ _ e => inj_index _ _ e)

#print axioms number_inj
#print axioms repair_lower
#print axioms residual_upper
end TwistStudy.Memory.React.Formation.Handoff.Meridian
