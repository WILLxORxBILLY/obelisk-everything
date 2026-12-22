import FirstContact
namespace Flow
open Dihedral Direction
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F)
    (free : ∀ b x, F b x ≠ x)
lemma express (b : Bool) : port F h b = rot F h ^ (if b then (1:ℤ) else 0) * port F h false := by
  cases b
  · simp
  · simp only [ite_true,zpow_one,rot,mul_assoc,invol,mul_one]
include free in
theorem noOddFixed (k : ℤ) (x : X) : odd F h k x ≠ x := by
  have par : ∃ (m : ℤ) (b : Bool), k = m+m+(if b then 1 else 0) := by
    by_cases e : k%2=0
    · exact ⟨k/2,false,by simp;omega⟩
    · exact ⟨k/2,true,by simp;omega⟩
  obtain ⟨m,b,e⟩ := par
  have eq : odd F h k * rot F h ^ m = rot F h ^ m * port F h b := by
    rw [odd,mul_assoc,reflection,← mul_assoc,← zpow_add,express F h b,← mul_assoc,← zpow_add,
      show k + -m = m + (if b then 1 else 0) by omega]
  intro bad
  obtain ⟨y,rfl⟩ := (rot F h ^ m).surjective x
  have a : odd F h k ((rot F h ^ m) y) = (rot F h ^ m) (F b y) := DFunLike.congr_fun eq y
  exact free b y ((rot F h ^ m).injective (a.symm.trans bad))
def track (z x : X) := ∃ k : ℤ, (rot F h ^ k) z = x
lemma shift (z x : X) (j : ℤ) : track F h z ((rot F h ^ j) x) ↔ track F h z x := by
  constructor
  · rintro ⟨k,e⟩
    refine ⟨-j+k,?_⟩
    rw [zpow_add,Equiv.Perm.mul_apply,e,← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero];rfl
  · rintro ⟨k,rfl⟩
    exact ⟨j+k,by rw [zpow_add];rfl⟩
lemma cross (z x : X) (b : Bool) : track F h z (F b x) ↔ track F h z (F false x) := by
  change track F h z (port F h b x) ↔ _
  rw [express F h b,Equiv.Perm.mul_apply,shift];rfl
include free in
lemma separate (z x : X) (s : track F h z x) : ¬track F h z (F false x) := by
  rintro ⟨k,e⟩
  obtain ⟨i,rfl⟩ := s
  apply noOddFixed F h free (-k + -i) z
  -- The opposite sheet would give a reflection fixing z.
  have a : (rot F h ^ (-i)) (F false z) = (rot F h ^ k) z :=
    (DFunLike.congr_fun (reflection F h false i).symm z).trans e.symm
  have t := congrArg (⇑(rot F h ^ (-k))) a
  simp only [← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero,Equiv.Perm.one_apply] at t
  exact t
noncomputable def slide (z : X) (i : ℤ) (x : X) : X := by
  classical
  exact if track F h z x then (rot F h ^ i) x
    else if track F h z (F false x) then (rot F h ^ (-i)) x else x
lemma reflectApply (b : Bool) (x : X) (i : ℤ) :
    F b ((rot F h ^ i) x) = (rot F h ^ (-i)) (F b x) :=
  DFunLike.congr_fun (reflection F h b i) x
lemma undo (z : X) (i : ℤ) (x : X) : slide F h z (-i) (slide F h z i x) = x := by
  classical
  by_cases a : track F h z x
  · simp only [slide,a,ite_true,shift]
    rw [← Equiv.Perm.mul_apply,← zpow_add,neg_add_cancel,zpow_zero];rfl
  by_cases b : track F h z (F false x)
  · simp only [slide,a,ite_false,b,ite_true,shift,reflectApply,neg_neg]
    rw [← Equiv.Perm.mul_apply,← zpow_add,add_neg_cancel,zpow_zero];rfl
  · simp [slide,a,b]
include free in
theorem symmetry (z : X) (i : ℤ) :
    Function.Bijective (slide F h z i) ∧ ∀ b x, slide F h z i (F b x) = F b (slide F h z i x) := by
  classical
  have left : Function.LeftInverse (slide F h z (-i)) (slide F h z i) := undo F h z i
  have right : Function.RightInverse (slide F h z (-i)) (slide F h z i) :=
    fun x => by simpa using undo F h z (-i) x
  refine ⟨⟨left.injective,right.surjective⟩,?_⟩
  intro b x
  have t : track F h z (F false (F b x)) ↔ track F h z x :=
    (cross F h z (F b x) b).symm.trans (by rw [h b _])
  by_cases a : track F h z x
  · have d := separate F h free z x a
    simp only [slide,t,cross F h z x b,a,d,ite_false,ite_true,reflectApply]
  · by_cases d : track F h z (F false x) <;>
      simp only [slide,t,cross F h z x b,a,d,ite_false,ite_true,reflectApply,neg_neg]
def intrinsic (P : X → Prop) := ∀ u : X → X, Function.Bijective u →
  (∀ b x, u (F b x) = F b (u x)) → ∀ x, P (u x) ↔ P x
include free
theorem blind (P : X → Prop) (p : intrinsic F P) (z : X) (i : ℤ) :
    P ((rot F h ^ i) z) ↔ P z := by
  have a := symmetry F h free z i
  have t : track F h z z := ⟨0,by rw [zpow_zero];rfl⟩
  simpa [slide,t] using p _ a.1 a.2 z
theorem impossible (P : X → Prop) (p : intrinsic F P) (w : List Bool) :
    ¬arrow P (eval F h w) := by
  rintro ⟨ok,x,a,b⟩
  rcases normal F h w with ⟨k,e⟩|⟨k,e⟩
  · rw [e] at b;exact a ((blind F h free P p x k).mp b)
  · have v := ok _ b
    rw [e,oddInvolution F h k x] at v;exact a v
