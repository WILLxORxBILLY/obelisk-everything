import Selection
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Consequences
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {U : P n → P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "d" => delta U

include sym diag
-- Self-inverse is strictly more restrictive than reversible.
theorem involutive (k : Keeps D U) (step : PositiveChange D U)
    (inv : ∀ x, Row D (U (U x)) x) {x} (hit : B x (U x) = true) :
    Same D U (T (d x)) := by
  have a : B (d x) x = true := (hit_delta D sym diag x).trans hit
  have fixed : Row D (U (d x)) (d x) := by
    intro r
    unfold delta
    rw [linear D sym k,Routing.addR,inv,Routing.addR,Bool.xor_comm]
  have given : Row D (U x) (x +ₒ d x) := by rw [delta,Activity.cancel];intro; rfl
  exact Extension.one_event D sym diag k step a fixed given

-- For a fixed actor, even a target-dependent yes/no decision has to
-- be unanimous on the entire positive side if the geometry survives.
theorem unanimous (a : P n) (k : Keeps D U)
    (locality : ∀ x, Row D (U x) x ∨ Row D (U x) (T a x))
    (hit : ∃ b, B a b = true ∧ Row D (U b) (b +ₒ a)) : Same D U (T a) := by
  obtain ⟨b,e,m⟩ := hit
  have step : PositiveChange D U := by
    intro x h
    rcases locality x with r|r
    · exact r
    cases g : B a x with
    | false => simpa [turnProfile,g] using r
    | true =>
      have z := ((Selection.active_step D sym diag x (U x) a).mp ⟨g,r⟩).1
      exact Bool.noConfusion (h.symm.trans z)
  have fixed : Row D (U a) a := by
    rcases locality a with r|r
    · exact r
    · simpa [turnProfile,pairD_self D sym diag] using r
  exact Extension.one_event D sym diag k step e fixed m

-- Every nontrivial direction on the positive plane moves in the cycle,
-- while everything orthogonal to both generators stays fixed.
theorem plane (a b : P n) (h : B a b = true) :
    let C := fun z => T b (T a z)
    C a = a +ₒ b ∧ C (a +ₒ b) = b ∧ C b = a ∧
    (∀ z, B z (C z) = (B a z || B b z)) ∧
    (∀ z, B a z = false → B b z = false → C z = z) := by
  have g := (pairD_symm D sym b a).trans h
  have l : B a (a +ₒ b) = true := by rw [Routing.addR,pairD_self D sym diag,h];rfl
  have rev : (a +ₒ b) +ₒ a = b := by rw [Activity.comm _ a,Activity.cancel]
  have rev' : (b +ₒ a) +ₒ b = a := by rw [Activity.comm _ b,Activity.cancel]
  refine ⟨by simp [turnProfile,pairD_self D sym diag,g],?_,?_,?_,?_⟩
  · simp [turnProfile,l,rev,pairD_self D sym diag]
  · simp [turnProfile,h,g,Routing.addR,pairD_self D sym diag,rev']
  · intro z
    cases i : B a z <;> cases j : B b z <;>
      simp [turnProfile,i,j,Routing.addR,pairD_self D sym diag,g,
        pairD_symm D sym z a,pairD_symm D sym z b]
  · intro z i j; simp [turnProfile,i,j]

-- Under the hypothetical requirement to move every active target
-- positively, the comparison space has only one plane.
theorem all_active (k : Keeps D U) (active : ∃ a, Activity.Active D a)
    (every : ∀ x, Activity.Active D x → B x (U x) = true) :
    ∃ a b, B a b = true ∧ Same D U (fun z => T b (T a z)) ∧
      ∀ z, B a z = false → B b z = false → ¬ Activity.Active D z := by
  have step : PositiveChange D U := by
    intro x s
    have no : ¬ Activity.Active D x := fun v => Bool.noConfusion (s.symm.trans (every x v))
    intro r
    obtain ⟨y,e⟩ := onto D k r
    have zero (w) : B w x = false := Bool.eq_false_iff.mpr
      (fun p => no ⟨w,(pairD_symm D sym _ _).trans p⟩)
    rw [side D sym e,k,zero,zero]
  rcases Classification.classify D sym diag k step with g|⟨a,l,g⟩|⟨a,b,h,g⟩
  · obtain ⟨a,l⟩ := active
    have f := every a l
    rw [g a] at f
    simp [pairD_self D sym diag] at f
  · have f := every a l
    rw [g a] at f
    simp [turnProfile,pairD_self D sym diag] at f
  · refine ⟨a,b,h,g,fun z p q v => ?_⟩
    have e := every z v
    rw [g z] at e
    simp [turnProfile,p,q,pairD_self D sym diag] at e

-- Each supplied word preserves the full comparison table. The empty
-- word and a nonempty positive round trip can have identical endpoints.
theorem every_word (w : List (P n)) : Keeps D (fun x => run D x w) := by
  induction w with
  | nil => intro x y; rfl
  | cons a t ih =>
    intro x y
    change B (run D (T a x) t) (run D (T a y) t) = B x y
    exact (ih _ _).trans (Turns.invariant D sym diag a x y)

theorem cancellation (a x : P n) : run D x [a,a] = run D x [] := by
  have u : ∀ y, (y +ₒ a) +ₒ a = y :=
    fun y => by rw [Activity.comm _ a,Activity.comm y a,Activity.cancel]
  cases e : B a x <;> simp [run,turnProfile,e,Routing.addR,pairD_self D sym diag,u]

theorem alternatives (a b : P n) (hit : B a b = true) :
    Keeps D (T a) ∧ Keeps D (T b) ∧ T a b = T b a ∧
    ¬ Same D (T a) (T b) ∧
    (∀ x y, B (T a x) (T a y) = B (T b x) (T b y)) := by
  have ha := Turns.invariant D sym diag a
  have hb := Turns.invariant D sym diag b
  have rev := (pairD_symm D sym b a).trans hit
  refine ⟨ha,hb,by simp [turnProfile,hit,rev,Activity.comm b a],?_,
    fun x y => (ha x y).trans (hb x y).symm⟩
  intro eq
  have bad := eq a a
  simp [turnProfile,rev,pairD_self D sym diag,Routing.addR,hit] at bad

end Consequences
#print axioms Consequences.involutive
#print axioms Consequences.unanimous
#print axioms Consequences.plane
#print axioms Consequences.all_active
#print axioms Consequences.every_word
#print axioms Consequences.cancellation
#print axioms Consequences.alternatives
