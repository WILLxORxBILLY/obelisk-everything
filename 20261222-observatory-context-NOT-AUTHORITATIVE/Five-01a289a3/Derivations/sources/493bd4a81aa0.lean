import DepthCost

/-! The only possible cost pairs are four depths with four distinct seam residuals, and eight depths with two residuals. A three-state implementation cannot be minimal. -/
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


def Cost (P : Chart) (levels states : Nat) :=
  SizeOfImage (left P) levels ∧ SizeOfImage (right P) levels ∧
  SizeOfImage (completes P) states ∧ ∀ n, Repairs P n ↔ states ≤ n

theorem cost_cases (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    (Rectangle P ∧ Cost P 4 4) ∨ (¬Rectangle P ∧ Cost P 8 2) := by
  rcases depth_data r J tab p d cl with ⟨a,b,c⟩|⟨a,b,c⟩
  · exact .inl ⟨a,b,c,count_seam r J tab p d cl b (by decide) rfl⟩
  · exact .inr ⟨a,b,c,count_seam r J tab p d cl b (by decide) rfl⟩

theorem budget (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    (¬Rectangle P ↔ FitsIn (completes P) 3) ∧
    (¬Rectangle P ↔ Repairs P 2) ∧ ¬Repairs P 1 ∧ Repairs P 4 := by
  rcases cost_cases r J tab p d cl with ⟨a,_,_,z,b⟩|⟨a,_,_,z,b⟩ <;>
    simp only [size_iff z,b] <;> grind

def flag (P : Chart) (w : Path) := decide (left P w = right P w)

theorem flag_iff (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    ¬Rectangle P ↔ Recovers (flag P) (completes P) := by
  have b := budget r J tab p d cl
  constructor
  · intro n
    obtain ⟨R,h⟩ := b.2.1.mp n
    have idle := idle_of_feet J tab d cl
    obtain ⟨i,g⟩ := h []
    rw [List.append_nil] at g
    have hit (w) : ∃ j, completes P w = completes P (cube (R j)) := by
      obtain ⟨j,l⟩ := h w
      obtain ⟨_,y⟩ := (realizations tab).1 c J.first
      obtain ⟨_,k⟩ := (realizations tab).1 e J.second
      have l := (base_fixed J tab cl idle _).mp l
      have a := acts J tab
      rw [a.2.1,stepAt,List.append_nil] at l
      have f := congrArg (carry P (cube (R j))) l
      rw [← a.2.1,fourth_id a y k,a.1,stepAt,List.append_nil] at f
      exact ⟨j,congrArg Subtype.val f⟩
    have init w (a : Diagonal P w) : completes P w = completes P [] := by
      have l := (base_fixed J tab cl idle _).mp a
      rw [stepAt,List.append_nil] at l
      exact congrArg Subtype.val l
    have k : Diagonal P (cube (R i)) := cl _ _ (cl _ _ g g) g
    apply criterion.mpr; intro u v h
    have b : Diagonal P u ↔ Diagonal P v := by
      unfold flag at h; exact decide_eq_decide.mp h
    by_cases a : Diagonal P u
    · exact (init u a).trans (init v (b.mp a)).symm
    obtain ⟨j,l⟩ := hit u; obtain ⟨s,y⟩ := hit v
    have f : j ≠ i := fun e => a (Eq.mpr (congrFun l []) (e.symm ▸ k))
    have g : s ≠ i := fun e => a (b.mpr (Eq.mpr (congrFun y []) (e.symm ▸ k)))
    rw [l,y,show j = s by omega]
  · intro h
    apply b.1.mpr
    refine ⟨fun w => if flag P w then 1 else 0,criterion.mpr (fun u v e => criterion.mp h u v ?_)⟩
    split at e <;> split at e <;> grind

#print axioms cost_cases
#print axioms budget
#print axioms flag_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian
