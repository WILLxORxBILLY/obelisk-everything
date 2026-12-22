import Boundary
import Repair
open Absence Pattern
namespace Loss
variable {I Y : Type}

-- Even a single finite certificate anywhere would force the value everywhere.
theorem certificate {T : (I → Bool) → Y} (r : robust T)
    (v : I → Bool) (F : Set I) (fin : F.Finite)
    (cert : ∀ u, (∀ i ∈ F, u i = v i) → T u = T v) (w : I → Bool) : T w = T v := by
  classical
  let u := fun i => if i ∈ F then v i else w i
  exact (finite_edit r F fin w u (by intro i hi; simp [u,hi])).trans
    (cert u (by intro i hi; simp [u,hi]))

theorem no_finite_reading {T : (I → Bool) → Y} (r : robust T)
    (nontriv : ∃ v w, T v ≠ T w) (F : Set I) (fin : F.Finite) :
    ¬ Rec (fun v : I → Bool => fun i : F => v i.val) T := by
  intro d
  obtain ⟨v,w,k⟩ := nontriv
  apply k
  apply certificate r w F fin _ v
  intro u g
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp d u w
    (funext fun i => g i.val i.property)

theorem both_values :
    ∃ v w : (ℕ × Bool) → Bool, endless v ≠ endless w := by
  refine ⟨Prod.snd,fun _ => false,?_⟩
  have a : endless (@Prod.snd ℕ Bool) := by
    intro b
    have hi : Function.Injective (fun n : ℕ => (n,b)) := fun _ _ e => congrArg Prod.fst e
    apply (Set.infinite_range_of_injective hi).mono
    rintro _ ⟨n,rfl⟩
    rfl
  intro eq
  have bad := eq.mp a true
  exact bad (by simp [side])

-- No dependence on element names or an answer polarity. This is eligibility of
-- a bit as a target, with no requirement that it survive anything.
theorem split_anonymous : anonymous (@split I) := by
  rintro v w ⟨f,h⟩
  rw [no_named_choice,no_named_choice]
  apply propext
  constructor
  · rintro ⟨i,j,k⟩
    exact ⟨f i,f j,(h i j).symm.trans k⟩
  · rintro ⟨i,j,k⟩
    exact ⟨f.symm i,f.symm j,by simpa using (h (f.symm i) (f.symm j)).trans (by simpa using k)⟩

-- A single prechosen comparison to an available partner suffices when the
-- omitted slot i is known. The lower bound is Loss.collision.
theorem one_edge (i j : I) (ne : i ≠ j) :
    Rec (fun v => (read {i} v, rel v i j)) (@split I) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro v w eq
  have e := congrArg Prod.snd eq
  change decide (v i ≠ v j) = decide (w i ≠ w j) at e
  have a := congrArg Prod.fst eq
  have full : rel v = rel w := by
    apply (complete v w).mpr
    rcases (fibres {i} v w).mp a with k|k
    · left
      funext t
      by_cases g : t = i
      · subst t
        rw [k j (Ne.symm ne)] at e
        revert e
        cases v i <;> cases w j <;> cases w i <;> decide
      exact k t g
    · right
      intro t
      by_cases g : t = i
      · subst t
        rw [k j (Ne.symm ne)] at e
        revert e
        cases v i <;> cases w j <;> cases w i <;> decide
      exact k t g
  rw [no_named_choice,no_named_choice,full]

end Loss
#print axioms Loss.certificate
#print axioms Loss.no_finite_reading
#print axioms Loss.both_values
#print axioms Loss.split_anonymous
#print axioms Loss.one_edge

namespace Loss
open Absence Pattern
variable {I : Type}

-- A singleton side is the precise obstruction when unanimity is possible.
def alone (v : I → Bool) (i : I) := ∀ j, j ≠ i → v i ≠ v j

theorem singleton_iff (S : Set (I → Bool)) (constant : (fun _ => false) ∈ S)
    (i j : I) (ne : i ≠ j) :
    Rec (fun v : S => read {i} v.val) (fun v : S => split v.val) ↔
      ∀ v ∈ S, ¬ alone v i := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k v hv a
    have e : read {i} v = read {i} (fun _ => false) := by
      funext x y
      have u := a x.val x.property
      have w := a y.val y.property
      change decide (v x.val ≠ v y.val) = false
      revert u w
      cases v i <;> cases v x.val <;> cases v y.val <;> decide
    have g := k ⟨v,hv⟩ ⟨_,constant⟩ e
    have d : split v := ⟨i,j,a j (Ne.symm ne)⟩
    obtain ⟨_,_,n⟩ := g.mp d
    exact n rfl
  · intro h
    have detect (v : S) : split v.val ↔ ∃ x y, read {i} v.val x y = true := by
      constructor
      · intro d
        by_contra miss
        have same (x y : I) (a : x ≠ i) (b : y ≠ i) : v.val x = v.val y := by
          by_contra bad
          exact miss ⟨⟨x,a⟩,⟨y,b⟩,decide_eq_true bad⟩
        apply h v.val v.property
        intro x a k
        have all (t : I) : v.val t = v.val x := by
          by_cases l : t = i
          · rw [l,k]
          exact same t x l a
        obtain ⟨s,t,n⟩ := d
        exact n ((all s).trans (all t).symm)
      · rintro ⟨x,y,g⟩
        exact ⟨x.val,y.val,of_decide_eq_true g⟩
    intro v w eq
    change read {i} v.val = read {i} w.val at eq
    rw [detect,detect,eq]
end Loss
#print axioms Loss.singleton_iff
