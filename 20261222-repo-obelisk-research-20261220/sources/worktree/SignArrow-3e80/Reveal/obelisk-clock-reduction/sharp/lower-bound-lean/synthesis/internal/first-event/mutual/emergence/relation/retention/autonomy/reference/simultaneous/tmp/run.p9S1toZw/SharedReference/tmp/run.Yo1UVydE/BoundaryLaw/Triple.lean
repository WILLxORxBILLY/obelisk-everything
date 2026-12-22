namespace TripleLoss
open RationalPorts Obelisk.One Coordinates Correlation
noncomputable section
def dilate (t : ℚ) (e : t ≠ 0) : Pt ≃ Pt :=
  ⟨Option.map (fun x => x/t),Option.map (fun x => x*t),
   by rintro (_|x) <;> simp [e],by rintro (_|x) <;> simp [e]⟩
def weight (t : ℚ) : Pt → ℚ
  | none => t
  | some _ => 1
theorem dilation (t : ℚ) (e : t ≠ 0) : good (dilate t e) := by
  have d (x y : Pt) : det (dilate t e x) (dilate t e y) * t =
      det x y * weight t x * weight t y := by
    cases x <;> cases y <;> simp [det,weight,dilate]; field_simp
  have k (x : Pt) : weight t x ≠ 0 := by cases x <;> simp [weight,e]
  intro a b x y
  have h : form (dilate t e a) (dilate t e b) (dilate t e x) (dilate t e y) * (t*t) =
      form a b x y * (weight t a * weight t b * weight t x * weight t y) := by
    generalize f : dilate t e = q at d ⊢
    calc
      _ = (det (q a) (q x)*t)*(det (q b) (q y)*t) +
          (det (q a) (q y)*t)*(det (q b) (q x)*t) := by unfold form;ring
      _ = _ := by simp only [d,form];ring
  have l := congrArg (fun x : ℚ => x=0) h
  simpa only [mul_eq_zero,e,k,or_false] using l.to_iff
theorem normalize {a b c : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c) :
    ∃ g : Pt ≃ Pt, good g ∧ g a=none ∧ g b=some 0 ∧ g c=some 1 := by
  obtain ⟨g,k,i,j⟩ := normal u
  cases x : g c with
  | none => exact (v (g.injective (i.trans x.symm))).elim
  | some t =>
    have e : t ≠ 0 := by intro eq;subst t;exact w (g.injective (j.trans x.symm))
    exact ⟨g.trans (dilate t e),compose k (dilation t e),by simp [dilate,i],
      by simp [dilate,j],by simp [dilate,x,e]⟩

def homogeneous (r : Pt → Pt → Pt → Prop) :=
  ∀ g : Pt ≃ Pt, (∀ x y z, g (s op x y z) = s op (g x) (g y) (g z)) →
    ∀ a b c, r (g a) (g b) (g c) = r a b c
def allThree (a b c : Pt) (r : {f // homogeneous f}) := r.val a b c
theorem fewer {a b c : Pt} (u : a ≠ b) (v : a ≠ c) (w : b ≠ c) :
    allThree a b c = allThree none (some 0) (some 1) := by
  obtain ⟨g,k,i,j,l⟩ := normalize u v w
  funext f
  have t := f.property g (natural k) a b c
  rw [i,j,l] at t;exact t.symm
def deck (a b c d : Pt) :=
  (allThree a b c,allThree a b d,allThree a c d,allThree b c d)
def hand (n : ℕ) := deck none (some 0) (some 1) (far op none (some 0) (some 1) n)
def answer (n : ℕ) := globalPair op none (some 0) (some 1) n
theorem pre : (none : Pt) ≠ some 0 ∧ (none : Pt) ≠ some 1 ∧ (some 0 : Pt) ≠ some 1 := by simp
theorem flat (i j : ℕ) : hand i=hand j := by
  obtain ⟨l,r,b⟩ := pre
  have f (n : ℕ) : hand n = deck none (some 0) (some 1) (far op none (some 0) (some 1) 0) := by
    have a := Coordinates.disjoint sentence l r b n
    have c := Coordinates.disjoint sentence l r b 0
    unfold hand deck
    rw [fewer l a.2.2.2.1 a.2.2.2.2.1,fewer r a.2.2.2.1 a.2.2.2.2.2,
      fewer b a.2.2.2.2.1 a.2.2.2.2.2,fewer l c.2.2.2.1 c.2.2.2.2.1,
      fewer r c.2.2.2.1 c.2.2.2.2.2,fewer b c.2.2.2.2.1 c.2.2.2.2.2]
  exact (f i).trans (f j).symm
theorem relational {e : Pt ≃ Pt} (k : ∀ a b x, e (s op a b x) = s op (e a) (e b) (e x))
    (a b c d : Pt) : comparison op (e a) (e b) (e c) (e d) = comparison op a b c d := by
  have f (n : ℕ) : seq op (e a) (e b) (e c) n = e (seq op a b c n) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      unfold seq at ih ⊢
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
      simp only [step,k]
  funext n;apply propext
  unfold comparison far;rw [f,e.injective.eq_iff]
theorem complete : Function.Injective answer :=
  distinguishes sentence pre.1 pre.2.1 pre.2.2
theorem obstruction : Axiom op ∧ (∀ i j, hand i = hand j) ∧
    Function.Injective answer ∧ ¬Return.solve hand answer := by
  refine ⟨sentence,flat,complete,?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun g => (by decide : (0:ℕ) ≠ 1) (complete (g _ _ (flat 0 1)))
theorem repair {I Y : Type} (f : I → ℕ) (j : Function.Injective f) (tag : I → Y) :
    Return.solve (fun i => (hand (f i),tag i)) (answer ∘ f) ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun g i k e => j (complete (g i k (Prod.ext (flat _ _) e))),
    fun g _ _ e => congrArg _ (g (Prod.mk.inj e).2)⟩
end
end TripleLoss
