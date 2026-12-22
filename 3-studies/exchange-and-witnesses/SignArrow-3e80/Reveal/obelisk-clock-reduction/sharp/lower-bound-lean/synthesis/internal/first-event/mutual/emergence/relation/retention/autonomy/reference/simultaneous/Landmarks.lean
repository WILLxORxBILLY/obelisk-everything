namespace Landmarks
open RefFrame RationalPorts Pulse Synchrony Escape Witness EndToEnd
noncomputable section

theorem infinity : p.val none=some (-5/2) := by
  rw [applyP,Unlabelled.arithmetic (some 2)]
  norm_num [Unlabelled.turn,affine]
theorem atPole : p.val (some (5/2))=none := by
  rw [applyP,Unlabelled.arithmetic (some 2)]
  norm_num [Unlabelled.turn,pole]
theorem noFixed (x : Pt) : x ≠ p.val x :=
  fun e => noPoint x ((Spectrum.common _ _).mpr e.symm)
theorem noTwo (x : Pt) : x ≠ p.val (p.val x) := by
  intro h
  cases x with
  | none =>
    rw [infinity,compute _ (by norm_num)] at h
    contradiction
  | some x =>
    by_cases a : 5-2*x=0
    · have v : x=5/2 := by linarith
      subst x;rw [atPole,infinity] at h;norm_num at h
    rw [compute _ a] at h
    by_cases b : 5-2*next x=0
    · rw [show next x=5/2 by linarith, atPole] at h
      contradiction
    rw [compute _ b] at h
    have u : next x * (5-2*x) = 5*x-12 := (eq_div_iff a).mp rfl
    have v : x*(5-2*next x)=5*next x-12 := (eq_div_iff b).mp (Option.some.inj h)
    apply noFixed (some x)
    rw [compute _ a]
    exact congrArg some (by linarith)

theorem free (x : Pt) : Function.Injective (fun n => (run n).val x) := by
  intro a b h
  change (run a).val x=(run b).val x at h
  have advance (y : Pt) (k : (run a).val y=(run b).val y) :
      (run a).val (p.val y)=(run b).val (p.val y) := by
    change (run (a+1)).val y=(run (b+1)).val y
    rw [step,step,k]
  have i := advance _ h
  have j := advance _ i
  apply Escape.injective
  apply RefFrame.ext
  intro t
  apply Generators.unique (run a).property (run b).property _
    (Generators.triple (noFixed x) (noTwo x) (noFixed (p.val x)) t)
  intro z u
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at u
  rcases u with rfl|rfl|rfl
  · exact h
  · exact i
  · exact j

def report (S : Set Pt) (w : State) : Set Pt := (left w).1.val '' S
theorem closure {S : Set Pt} (x : Pt) (f : S.Finite) :
    ¬∀ n, (run n).val x ∈ S := by
  intro h
  let t : ℕ → S := fun n => ⟨(run n).val x,h n⟩
  have i : Function.Injective t := fun a b d => free x (congrArg Subtype.val d)
  have : Finite S := f.to_subtype
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

variable {Y Z : Type}
theorem noTag [Finite Z] (goal : State → Y) (a : Return.solve A goal)
    (b : Return.solve B goal) (tag : State → Z) (S : Set Pt) (f : S.Finite) (t : S.Nonempty) :
    ¬Return.solve (fun w => (goal w,tag w)) (report S) := by
  obtain ⟨x,u⟩ := t
  intro k
  have c := (commonLaw goal).mp ⟨a,b⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k c
  let w := fun n => aligned (join (run n) (identity op))
  have constant (m n : ℕ) : goal (w m)=goal (w n) :=
    c _ _ (Orbit.same.mpr ((links (identity op) m).back.glue (links _ n)))
  let bag := fun z : Z => {y : Pt | ∃ n, tag (w n)=z ∧ y ∈ report S (w n)}
  have each (z : Z) (_ : z ∈ Set.univ) : (bag z).Finite := by
    by_cases v : ∃ n, tag (w n)=z
    · obtain ⟨n,d⟩ := v
      apply (f.image (left (w n)).1.val).subset
      rintro y ⟨m,i,h⟩
      have r := k _ _ (Prod.ext (constant m n) (i.trans d.symm))
      rw [r] at h
      exact h
    · exact Set.finite_empty.subset (by rintro y ⟨n,d,_⟩;exact (v ⟨n,d⟩).elim)
  have fin : (⋃ z ∈ (Set.univ : Set Z), bag z).Finite := Set.finite_univ.biUnion each
  have hit (n : ℕ) : (run n).val x ∈ ⋃ z ∈ (Set.univ : Set Z), bag z :=
    Set.mem_biUnion (Set.mem_univ (tag (w n))) (show (run n).val x ∈ bag (tag (w n))
      from ⟨n,rfl,x,u,rfl⟩)
  exact closure x fin hit

theorem noFiniteSet (S : Set Pt) (f : S.Finite) (t : S.Nonempty) :
    ¬(Return.solve A (report S) ∧ Return.solve B (report S)) := by
  rintro ⟨a,b⟩
  apply noTag _ a b (fun _ => ()) S f t
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ d => (Prod.mk.inj d).1

theorem countableRepair (S : Set Pt) :
    ∃ tag : State → ℕ, Return.solve (fun w => (common w,tag w)) (report S) := by
  obtain ⟨tag,k⟩ := attainable.2.2
  refine ⟨tag,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  exact fun a b d => congrArg (fun e : motion => e.val '' S) (k a b d)
end
end Landmarks
