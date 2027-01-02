import Cohen
import Lift
import Quantum

/-!
# The two separations and the complete record

A context about Z is another use of the same signed exchange as the context
about X. Availability of both contexts and a fixed calibration are explicit.
The final interpretation uses the four-endpoint complex matrix model of v6.
-/

namespace Forcing
open ObeliskV6.Bridges.RefinementTable

/-- Rename X and Z, accounting for the order sign on XZ. -/
def swapXZ (u : Signed) : Signed := (u.1 ^^ (u.2.1 && u.2.2), u.2.2, u.2.1)

theorem swap_mul : Preserves swapXZ := by
  rintro ⟨s,z,x⟩ ⟨t,w,y⟩
  cases s <;> cases z <;> cases x <;> cases t <;> cases w <;> cases y <;> rfl

theorem swap_swap (u : Signed) : swapXZ (swapXZ u) = u := by
  obtain ⟨s,z,x⟩ := u
  cases s <;> cases z <;> cases x <;> rfl

def AroundX (F : Signed → Signed) := Preserves F ∧ F X = X ∧ (F Z).2 ≠ gZ
def AroundZ (H : Signed → Signed) := Preserves H ∧ H Z = Z ∧ (H X).2 ≠ gX

def turnZ (b : Bool) (u : Signed) := swapXZ (turn b (swapXZ u))

theorem classifyZ (H : Signed → Signed) :
    AroundZ H ↔ H = turnZ false ∨ H = turnZ true := by
  constructor
  · rintro ⟨hm, hz, hx⟩
    let F := fun u => swapXZ (H (swapXZ u))
    have hp : Preserves F := by
      intro a b
      unfold F
      rw [swap_mul, hm, swap_mul]
    have hfix : F X = X := by
      change swapXZ (H Z) = X
      rw [hz]
      rfl
    have moves : (F Z).2 ≠ gZ := by
      change (swapXZ (H X)).2 ≠ gZ
      generalize H X = v at hx ⊢
      obtain ⟨s,z,x⟩ := v
      cases s <;> cases z <;> cases x <;> first | decide | exact (hx rfl).elim
    have back (b) (e : F = turn b) : H = turnZ b := by
      funext u
      unfold turnZ
      rw [← e]
      unfold F
      rw [swap_swap,swap_swap]
    exact ((classify F).mp ⟨hp,hfix,moves⟩).imp (back false) (back true)
  · have hp (b) : Preserves (turnZ b) := by
      intro a c
      unfold turnZ
      rw [swap_mul, turn_mul, swap_mul]
    rintro (rfl|rfl)
    · exact ⟨hp _,rfl,by decide⟩
    · exact ⟨hp _,rfl,by decide⟩

/-- Whatever the two orientations are, all the non-neutral charges are exposed. -/
theorem coverage {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H) :
    (F Z).2 = gXZ ∧ (H (F Z)).2 = gX ∧ F (F Z) = neg Z := by
  rcases (classify F).mp hf with rfl | rfl <;>
    rcases (classifyZ H).mp hh with rfl | rfl <;> exact ⟨rfl,rfl,rfl⟩

namespace Quantum
open Matrix
noncomputable section

def record (a : M) : M × M × M := (charge a, cross a, probe a)
def firstTwo (a : M) : M × M := (charge a, cross a)

theorem cross_cohen : Function.Surjective (differs (r := charge) cross) :=
  split_of_witness separation

theorem probe_cohen : Function.Surjective (differs (r := firstTwo) probe) := by
  obtain ⟨a,b,h,k,d⟩ := two_insufficient
  exact split_of_witness ⟨a,b,Prod.ext h k,d⟩

theorem all_targets {A : Type} (t : M → A) : Recovers record t := by
  apply (Obelisk.recovery_iff_constant_on_fibres record t).mpr
  intro a b e
  exact congrArg t ((full_iff a b).mp (by simpa [record] using e))

theorem no_residual {A : Type} (t : M → A) (w : Twin record) :
    differs t w = false := (all_agree record t).mp (all_targets t) w

/-- Name the actual two witness states while leaving their common reading fixed. -/
def branch : Bool → M
  | false => rhoPlus
  | true => rhoMinus

theorem fixed_record (b : Bool) : charge (branch b) = ((1 : ℂ) / 2) • (1 : M) := by
  cases b
  · exact witness.1
  · exact witness.2.1

theorem branch_result (b : Bool) :
    cross (branch b) = if b then ((1:ℂ)/2) • (1 - Z) else ((1:ℂ)/2) • (1 + Z) := by
  cases b
  · exact witness.2.2.2.2.1
  · exact witness.2.2.2.2.2

theorem branch_injective : Function.Injective (cross ∘ branch) := by
  intro b c h
  have h00 := congrArg (fun t : M => t 0 0) h
  simp only [Function.comp_apply, branch_result] at h00
  cases b <;> cases c <;> first | rfl | norm_num [Z] at h00

/-- On this pair, otherness between the two crossed answers is exactly the
relative choice of coherence. No label for a single branch is required. -/
theorem relative (b c : Bool) :
    (cross (branch b) ≠ cross (branch c)) ↔ b ≠ c :=
  ⟨fun h e => h (congrArg (cross ∘ branch) e), fun h e => h (branch_injective e)⟩

theorem relative_only {I : Type} (u v : I → Bool) :
    (∀ i j, (cross (branch (u i)) ≠ cross (branch (u j))) ↔
      (cross (branch (v i)) ≠ cross (branch (v j)))) ↔
    u = v ∨ u = (fun i => !(v i)) := by
  simp only [relative]
  constructor
  · intro h
    by_cases same : u = v
    · exact .inl same
    right
    obtain ⟨i,hi⟩ := Function.ne_iff.mp same
    funext j
    have e := h i j
    cases hu : u i <;> cases hv : v i <;> cases a : u j <;> cases b : v j <;>
      simp_all
  · rintro (rfl | rfl)
    · exact fun i j => Iff.rfl
    · intro i j
      simp

/-- Both opposite assignments can be generic for the same listed dense demands.
    Every un-crossed reading and every relative crossed reading agrees. -/
theorem opposite_generics (p : Cond Bool) (D : ℕ → Order.Cofinal (Cond Bool))
    (old : ℕ → ℕ → Bool) :
    ∃ g h : ℕ → Bool, p.Fits g ∧ (∀ n, Cond.Meets g (D n)) ∧
      (∀ n, Cond.Meets h (D n)) ∧ (∀ n, g ≠ old n) ∧ (∀ n, h ≠ old n) ∧
      (∀ i, charge (branch (g i)) = charge (branch (h i))) ∧
      (∀ i, cross (branch (g i)) ≠ cross (branch (h i))) ∧
      (∀ i j, (cross (branch (g i)) ≠ cross (branch (g j))) ↔
        (cross (branch (h i)) ≠ cross (branch (h j)))) := by
  have surj : Function.Surjective Bool.not := fun b => ⟨!b, by cases b <;> rfl⟩
  let E : ℕ → Order.Cofinal (Cond Bool) := fun n => Cond.pull Bool.not surj (D n)
  let F : ℕ ⊕ ℕ ⊕ ℕ ⊕ ℕ → Order.Cofinal (Cond Bool) :=
    Sum.elim D (Sum.elim E (Sum.elim (fun i => Cond.avoid (old i))
      (fun i => Cond.pull Bool.not surj (Cond.avoid (old i)))))
  obtain ⟨g,hg,meets⟩ := Cond.generic p F
  refine ⟨g, Bool.not ∘ g, hg, fun n => meets (.inl n),
    fun n => Cond.projects (hf := surj) (meets (.inr (.inl n))),
    fun n => Cond.avoids (meets (.inr (.inr (.inl n)))),
    fun n => Cond.avoids (Cond.projects (hf := surj) (meets (.inr (.inr (.inr n))))),
    fun i => (fixed_record _).trans (fixed_record _).symm, ?_, ?_⟩
  · intro i
    rw [relative]
    simp
  · exact (relative_only _ _).mpr (.inr (by funext i; simp))

end
end Quantum
end Forcing
#print axioms Forcing.coverage
#print axioms Forcing.Quantum.relative_only
#print axioms Forcing.Quantum.cross_cohen
#print axioms Forcing.Quantum.probe_cohen
#print axioms Forcing.Quantum.all_targets
#print axioms Forcing.Quantum.no_residual
#print axioms Forcing.Quantum.opposite_generics

