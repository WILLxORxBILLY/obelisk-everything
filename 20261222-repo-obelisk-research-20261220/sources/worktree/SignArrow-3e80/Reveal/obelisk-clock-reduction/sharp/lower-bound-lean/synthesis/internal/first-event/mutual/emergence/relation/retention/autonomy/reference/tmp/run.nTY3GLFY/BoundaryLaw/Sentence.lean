theorem affine (a z : ℚ) : s op none (some a) (some z) = some (2*a-z) := by
  rw [harmonic (by simp)]
  simp only [form,det];ring
theorem pole (a : ℚ) : s op none (some a) none = none := by
  rw [harmonic (by simp)];simp [form,det]
theorem midpoint (p : ℚ) (n : p ≠ 0) : s op (some 0) (some p) none = some (p/2) := by
  rw [harmonic (by simp [Ne.symm n])]
  simp only [form,det];ring
theorem normalSample {t : ℚ} {u : Pt}
    (k : sample op none (some 0) (s op none (some 0)) (s op none (some t)) u) :
    ∃ p : ℚ, u = some p ∧ 0 ≤ p*t ∧ (t=0 → p=0) := by
  rcases k with rfl|⟨n,v,i,j,e⟩
  · exact ⟨0,rfl,by simp,fun _ => rfl⟩
  rcases u with _|p
  · exact (n rfl).elim
  rcases v with _|x
  · exact (i rfl).elim
  have nx : x ≠ 0 := fun g => j (congrArg some g)
  have sep : some x ≠ some (-x) := by intro h;apply nx;linarith [Option.some.inj h]
  rw [affine,affine,show (2:ℚ)*0-x= -x by ring,sub_zero,harmonic sep] at e
  simp only [form,det] at e
  refine ⟨p,rfl,?_,?_⟩
  · nlinarith [sq_nonneg x]
  · intro h;subst t;exfalso;nlinarith [sq_pos_of_ne_zero nx]
theorem moving (p z : ℚ) :
    pull op none (some 0) (some p) (some z) = some (z-p) ∧
    push op none (some 0) (some p) (some z) = some (z+p) := by
  by_cases n : p=0
  · simp [n,pull,push]
  simp only [pull,push,Option.some.injEq,n,ite_false,midpoint p n,affine]
  constructor <;> ring
theorem fixed (p : ℚ) :
    pull op none (some 0) (some p) none = none ∧ push op none (some 0) (some p) none = none := by
  by_cases n : p=0
  · simp [n,pull,push]
  simp [pull,push,n,midpoint p n,pole]
theorem normalTest (t : ℚ) {p q : Pt}
    (i : sample op none (some 0) (s op none (some 0)) (s op none (some t)) p)
    (j : sample op none (some 0) (s op none (some 0)) (s op none (some t)) q) (z : Pt) :
    s op none (some 0) (s op none (some t) (pull op none (some 0) p z)) =
      push op none (some 0) q z ↔ some (0:ℚ) = some t ∨ z=none := by
  obtain ⟨x,rfl,u,v⟩ := normalSample i
  obtain ⟨y,rfl,w,k⟩ := normalSample j
  rcases z with _|z
  · simp [(fixed x).1,(fixed y).2,pole]
  rw [(moving x z).1,(moving y z).2,affine,affine]
  simp only [Option.some.injEq,reduceCtorEq,or_false]
  constructor
  · intro e
    by_contra r
    nlinarith only [u,w,congrArg (fun a : ℚ => a*t) e,sq_pos_of_ne_zero (Ne.symm r)]
  · intro e;rw [v e.symm,k e.symm,← e];ring
theorem transportSample {e : Pt ≃ Pt} (g : good e) {a b c p : Pt}
    (k : sample op a b (s op a b) (s op a c) p) :
    sample op (e a) (e b) (s op (e a) (e b)) (s op (e a) (e c)) (e p) := by
  rcases k with rfl|⟨n,t,i,j,rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨e.injective.ne n,e t,e.injective.ne i,e.injective.ne j,
      by simp only [natural g]⟩
theorem reduced {a b c p q : Pt} (ab : a ≠ b) (ac : a ≠ c)
    (i : sample op a b (s op a b) (s op a c) p)
    (j : sample op a b (s op a b) (s op a c) q) (z : Pt) :
    s op a b (s op a c (pull op a b p z)) = push op a b q z ↔ b=c ∨ z=a := by
  obtain ⟨e,g,u,v⟩ := normal ab
  have x := transportSample g i
  have y := transportSample g j
  have f : e (pull op a b p z) = pull op (e a) (e b) (e p) (e z) := by
    by_cases k : p=b <;> simp [pull,k,natural g]
  have k : e (push op a b q z) = push op (e a) (e b) (e q) (e z) := by
    by_cases l : q=b <;> simp [push,l,natural g]
  rw [← e.injective.eq_iff,← e.injective.eq_iff (a:=b) (b:=c),
      ← e.injective.eq_iff (a:=z) (b:=a),natural g,natural g,f,k]
  cases w : e c with
  | none => exact (ac (e.injective (u.trans w.symm))).elim
  | some t =>
    rw [u,v] at x y ⊢
    rw [w] at x y
    exact normalTest t x y _
theorem sentence : Axiom op := by
  apply (axiom_iff _).mpr
  intro a b c ab ac f g hf hg p q hp hq x y z
  have select (u : Pt) (l : Pt → Pt) (k : atPair op a u l) : l = s op a u := by
    rcases k with rfl|rfl
    · rfl
    · exact funext (symmetry _ _)
  rw [select _ _ hf,select _ _ hg] at hp hq ⊢
  have law (r t i : Pt) : s op a b (s op r t i) =
      s op (s op a b r) (s op a b t) (s op a b i) := by
    obtain ⟨e,G,F⟩ := motion a b
    simp only [F,natural G]
  obtain ⟨e,_,F⟩ := motion (s op a b x) (s op a b y)
  rw [law,F,F,e.injective.eq_iff]
  exact reduced ab ac hp hq z
