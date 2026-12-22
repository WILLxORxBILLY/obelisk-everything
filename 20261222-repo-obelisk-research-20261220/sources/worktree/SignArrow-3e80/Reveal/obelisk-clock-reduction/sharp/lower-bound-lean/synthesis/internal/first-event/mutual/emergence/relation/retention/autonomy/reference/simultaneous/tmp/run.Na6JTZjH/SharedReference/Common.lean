namespace Common
open RefFrame Obelisk.One RationalPorts Generators Worlds Alignment
noncomputable section
def state : State Triple.R Triple.L :=
  ⟨identity op,fun _ v h => Triple.apart _ h _ v rfl⟩
theorem instances :
    (∀ n, Nonempty (Binary.Family Triple.R Triple.L n)) ∧
    (∀ (Y : Type) [Finite Y] (a : Pt) (q : Pt → Pt) (tag : State Triple.R Triple.L → Y),
      ¬Return.solve (fun v => (Alignment.next a q v,tag v)) answers) ∧
    Return.solve (fun v : State Triple.R Triple.L =>
      (image none v, image (some 0) v, image (some 1) v)) answers :=
  ⟨Binary.existsFamily Triple.rightFinite Triple.leftFinite state TripleLoss.pre.1,
    fun _ _ => Alignment.noFinite Triple.rightFinite Triple.leftFinite state,
    three TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2⟩

def val4 (i : Fin 4) : Pt := some (2+(i.val:ℚ))
theorem enumerated {x : Pt} (h : x ∈ Triple.R) : ∃ i : Fin 4, val4 i=x := by
  simp only [Triple.R,Set.mem_insert_iff,Set.mem_singleton_iff] at h
  rcases h with rfl|rfl|rfl|rfl
  · exact ⟨0,by norm_num [val4]⟩
  · exact ⟨1,by norm_num [val4]⟩
  · exact ⟨2,by norm_num [val4]⟩
  · exact ⟨3,by norm_num [val4]⟩
theorem excluded (i j k t : Fin 4) (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    form (val4 i) (val4 j) (val4 k) (val4 t) ≠ 0 := by
  have e : ∀ a b c d : Fin 4, a ≠ b → a ≠ c → b ≠ c →
      ((a.val:ℤ)-c.val)*(b.val-d.val : ℤ) + ((a.val:ℤ)-d.val)*(b.val-c.val : ℤ) ≠ 0 := by
    decide +kernel
  have k' : ((i.val:ℚ)-k.val)*(j.val-t.val : ℚ) + ((i.val:ℚ)-t.val)*(j.val-k.val : ℚ) ≠ 0 := by
    exact_mod_cast e i j k t ij ik jk
  simp only [form,val4,det,add_sub_add_left_eq_sub]
  exact k'
theorem intrinsic : ¬∃ e : Aut op, ∀ x ∈ Triple.L, e.val x ∈ Triple.R := by
  rintro ⟨e,u⟩
  obtain ⟨i,a⟩ := enumerated (u none (by simp [Triple.L]))
  obtain ⟨j,b⟩ := enumerated (u (some 0) (by simp [Triple.L]))
  obtain ⟨k,c⟩ := enumerated (u (some 1) (by simp [Triple.L]))
  obtain ⟨t,d⟩ := enumerated (u (some (-1)) (by simp [Triple.L]))
  have neq {i j : Fin 4} {x y : Pt} (f : val4 i = e.val x) (g : val4 j = e.val y)
      (p : x ≠ y) : i ≠ j := fun z => p (e.val.injective (f.symm.trans ((congrArg val4 z).trans g)))
  have a' := excluded i j k t (neq a b TripleLoss.pre.1)
    (neq a c TripleLoss.pre.2.1) (neq b c TripleLoss.pre.2.2)
  rw [a,b,c,d] at a'
  apply a'
  rw [← harmonic (e.val.injective.ne TripleLoss.pre.1),← e.property,Triple.yes]

theorem commonConstant {Y : Type} (r t : Aut op → Y)
    (same : ∀ e f, separate Triple.L Triple.R e f → r e=t f) :
    ∃ c, (∀ e, r e = c) ∧ ∀ f, t f=c :=
  agreement sentence _ (Coordinates.infinite sentence TripleLoss.pre.1
    TripleLoss.pre.2.1 TripleLoss.pre.2.2).1 Triple.leftFinite Triple.rightFinite r t same

theorem inaccessible (r t : Aut op → Pt) (u : ∀ e g, r (join e g) = g.val (r e)) :
    ∃ e f, separate Triple.L Triple.R e f ∧ r e ≠ t f :=
  noPoint sentence _ (Coordinates.infinite sentence TripleLoss.pre.1
    TripleLoss.pre.2.1 TripleLoss.pre.2.2).1 Triple.leftFinite Triple.rightFinite r t u
end
end Common
