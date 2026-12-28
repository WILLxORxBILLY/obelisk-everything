import Fusion

namespace GravityFusion
noncomputable section
variable {I : Type}

/-- Interchanging the order of two insertions erases all cross-dependence
between packets moving with distinct velocities. -/
theorem removeCross {p : I → V} {H : Multiset I → M} (pos : ∀ i, 0 < p i 0)
    (side : ∀ w i, walls (p i) (delta H w i))
    (w : Multiset I) {i j : I} (ne : distinct (p i) (p j)) :
    gain (p i) (delta H (j ::ₘ w) i) = gain (p i) (delta H w i) := by
  have same (r : I) (v : Multiset I) (x : Fin 4) :
      delta H v r 0 x = gain (p r) (delta H v r) * p r x := by
    calc
    _ = (gain (p r) (delta H v r) • stress (p r)) 0 x :=
      congrArg (fun B : M => B 0 x) (wallShape (pos r) (side v r))
    _ = _ := by
      change gain _ _ * (p r 0 * p r x / p r 0) = _
      rw [mul_div_cancel_left₀ _ (pos r).ne']
  have r := separate (pos i) (pos j)
      (a := gain (p i) (delta H (j ::ₘ w) i) - gain (p i) (delta H w i))
      (b := gain (p j) (delta H w j) - gain (p j) (delta H (i ::ₘ w) j))
      (c := 0) ne (by
        intro x
        rw [sub_mul,sub_mul,← same,← same,← same,← same]
        simp only [delta,Pi.sub_apply,Multiset.cons_swap j i]
        ring)
  exact sub_eq_zero.mp r.1

def parallelOnly (p : I → V) (w : Multiset I) (i : I) :=
  ∀ j ∈ w, ¬ distinct (p i) (p j)

theorem noSpectators {p : I → V} {H : Multiset I → M} (pos : ∀ i, 0 < p i 0)
    (side : ∀ w i, walls (p i) (delta H w i))
    (w : Multiset I) (i : I) (h : ∀ j ∈ w, distinct (p i) (p j)) :
    gain (p i) (delta H w i) = gain (p i) (delta H 0 i) := by
  induction w using Multiset.induction_on with
  | empty => rfl
  | @cons j w ih =>
    rw [removeCross pos side w (h j (by simp))]
    exact ih (fun r hr => h r (by simp [hr]))

theorem transverse {p q r : V} (h : distinct p q) (g : ¬ distinct p r) (hp : 0 < r 0) :
    distinct q r := by
  obtain ⟨k,w⟩ := h
  unfold distinct at g
  push Not at g
  refine ⟨k,?_⟩
  intro e
  have z : (p k*q 0-q k*p 0)*r 0 = 0 := by
    linear_combination q 0 * g k - p 0 * e
  exact w (sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_right hp.ne'))

theorem extendGain (p : I → V) (H : Multiset I → M) (k : ℝ)
    (pos : ∀ i, 0 < p i 0) (side : ∀ w i, walls (p i) (delta H w i))
    (vac : ∀ i, gain (p i) (delta H 0 i) = k)
    (partner : ∀ w i, w ≠ 0 → parallelOnly p w i → ∃ j, channel p H w i j) :
    ∃ κ : ℝ, ∀ w, H w = H 0 + κ • total p w := by
  have all (w : Multiset I) (i : I) : gain (p i) (delta H w i) = k := by
    induction w using Multiset.strongInductionOn with
    | ih w ih =>
      by_cases z : w = 0
      · rw [z,vac]
      by_cases par : parallelOnly p w i
      · obtain ⟨j,edge⟩ := partner w i z par
        rw [(step pos side edge).1,noSpectators pos side w j
          (fun r hr => transverse edge.1 (par r hr) (pos r)),vac]
      unfold parallelOnly at par
      push Not at par
      obtain ⟨j,mem,ne⟩ := par
      obtain ⟨v,rfl⟩ := Multiset.exists_cons_of_mem mem
      rw [removeCross pos side v ne]
      exact ih v (Multiset.lt_cons_self _ _)
  refine ⟨k,?_⟩
  intro w
  induction w using Multiset.induction_on with
  | empty => simp [total]
  | @cons i w ih =>
    have h := wallShape (pos i) (side w i)
    rw [all w i] at h
    unfold delta at h
    have g : total p (i ::ₘ w) = stress (p i) + total p w := by simp [total]
    rw [g,smul_add,sub_eq_iff_eq_add.mp h,ih]
    abel

/-- The connected set of channels is only required in vacuum. In a
nonempty population, allow a fusion only when every spectator travels
at the same velocity as the packet being tested. One partner suffices. -/
theorem sparseFusion (p : I → V) (H : Multiset I → M) (root : I)
    (pos : ∀ i, 0 < p i 0) (side : ∀ w i, walls (p i) (delta H w i))
    (connected : ∀ i, Relation.ReflTransGen (channel p H 0) root i)
    (partner : ∀ w i, w ≠ 0 → parallelOnly p w i → ∃ j, channel p H w i j) :
    ∃ κ : ℝ, ∀ w, H w = H 0 + κ • total p w := by
  let k := gain (p root) (delta H 0 root)
  have vac (i : I) : gain (p i) (delta H 0 i) = k := by
    have path := connected i
    induction path with
    | refl => rfl
    | tail _ edge ih => exact (step pos side edge).1.symm.trans ih
  exact extendGain p H k pos side vac partner

#print axioms removeCross
#print axioms sparseFusion
end
end GravityFusion

namespace GravityFusion
noncomputable section
variable {I C : Type}

/-- The graph may select only a subset of the other pairs.
Availability of a fusion and regularity of its contact are inputs. -/
theorem chargeRecovery (charge : I → C) (other : C → C → Prop) (chosen : I → I → Prop)
    (p : I → V) (H : Multiset I → M) (root : I)
    (pos : ∀ i, 0 < p i 0)
    (side : ∀ w i, walls (p i) (delta H w i))
    (reaches : ∀ i, Relation.ReflTransGen
       (fun i j => chosen i j ∧ other (charge i) (charge j) ∧ distinct (p i) (p j)) root i)
    (unlike : ∀ i, ∃ j, chosen i j ∧ other (charge i) (charge j) ∧ distinct (p i) (p j))
    (realize : ∀ w i j, chosen i j → other (charge i) (charge j) →
       distinct (p i) (p j) → parallelOnly p w i → channel p H w i j)
    {Y : Type} (detector : ℝ → Y) :
    ∃ k : ℝ, ∀ w u v, gap (H 0) u v = 0 →
      detector (gap (H w) u v) = detector (k * gap (total p w) u v) := by
  have conn (i : I) : Relation.ReflTransGen (channel p H 0) root i := by
    have t := reaches i
    induction t with
    | refl => exact .refl
    | tail _ e ih => exact .tail ih (realize _ _ _ e.1 e.2.1 e.2.2 (by simp [parallelOnly]))
  have next (w : Multiset I) (i : I) (_ : w ≠ 0) (h : parallelOnly p w i) :
      ∃ j, channel p H w i j := by
    obtain ⟨j,a,b,c⟩ := unlike i
    exact ⟨j,realize _ _ _ a b c h⟩
  obtain ⟨k,e⟩ := sparseFusion p H root pos side conn next
  refine ⟨k,?_⟩
  intro w u v h
  rw [e w,comparison _ _ _ _ _ h]

#print axioms chargeRecovery
end
end GravityFusion
