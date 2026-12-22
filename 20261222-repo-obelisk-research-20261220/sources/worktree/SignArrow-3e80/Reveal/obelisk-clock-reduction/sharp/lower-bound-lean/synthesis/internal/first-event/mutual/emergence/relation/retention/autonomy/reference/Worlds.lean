namespace Worlds
open RefFrame Obelisk.One
noncomputable section
variable {P Y : Type} {H : Op P}
def avoid (A B : Set P) (e : Aut H) := ∀ x ∈ A, e.val x ∉ B
def separate (A B : Set P) (e f : Aut H) := ∀ a ∈ A, ∀ b ∈ B, e.val a ≠ f.val b
theorem move (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) : ∃ e : Aut H, avoid A B e := by
  have l := (axiom_iff H).mp h
  obtain ⟨o,ho⟩ := Capacity.fresh j inj a
  let bad (x : P) := {t | t ≠ o ∧ s H o t x ∈ B}
  have d (x : P) (k : x ∈ A) : (bad x).Finite := by
    have xo : x ≠ o := fun t => ho (t ▸ k)
    have i : Set.InjOn (fun t => s H o t x) (bad x) := by
      intro r v t w m
      change s H o r x = s H o t x at m
      have g : s H o r (s H o t x) = x := by rw [← m,l.twice]
      exact ((l.contact (Ne.symm v.1) (Ne.symm w.1) (.inl rfl) (.inl rfl) x).mp g).resolve_right xo
    exact Set.Finite.of_finite_image (b.subset (by rintro _ ⟨t,k,rfl⟩;exact k.2)) i
  obtain ⟨t,u⟩ := Capacity.fresh j inj ((a.biUnion d).insert o)
  refine ⟨exchange h o t,fun x k f => ?_⟩
  exact u (Or.inr (Set.mem_biUnion k (show t ∈ bad x from ⟨fun y => u (Or.inl y),f⟩)))

theorem bridge (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (e f : Aut H) :
    ∃ g : Aut H, separate A B e g ∧ separate A B f g := by
  obtain ⟨g,w⟩ := move h j inj b ((a.image e.val).union (a.image f.val))
  exact ⟨g,fun x k y l t => w y l (Or.inl ⟨x,k,t⟩),
    fun x k y l t => w y l (Or.inr ⟨x,k,t⟩)⟩

theorem agreement (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (r t : Aut H → Y)
    (same : ∀ e f, separate A B e f → r e = t f) :
    ∃ c, (∀ e, r e = c) ∧ ∀ f, t f = c := by
  have d (e f : Aut H) : r e = r f := by
    obtain ⟨g,u,v⟩ := bridge h j inj a b e f
    exact (same e g u).trans (same f g v).symm
  refine ⟨r (identity H),fun e => d e _,fun f => ?_⟩
  obtain ⟨g,u,_⟩ := bridge h j inj b a f f
  exact (same g f (fun x k y l => (u y l x k).symm)).symm.trans (d _ _)

theorem noPoint (h : Axiom H) (j : ℕ → P) (inj : Function.Injective j)
    {A B : Set P} (a : A.Finite) (b : B.Finite) (r t : Aut H → P)
    (equiv : ∀ e g, r (join e g) = g.val (r e)) :
    ∃ e f, separate A B e f ∧ r e ≠ t f := by
  by_contra! k
  obtain ⟨c,u,_⟩ := agreement h j inj a b r t k
  have m := of_triple (inj.ne (show 0≠1 by decide))
    (inj.ne (show 0≠2 by decide)) (inj.ne (show 1≠2 by decide))
  obtain ⟨y,p⟩ := Capacity.fresh j inj (Set.finite_singleton c)
  obtain ⟨l,w,d⟩ := Native.transit h m c y
  have z := equiv (identity H) (exchange h l w)
  rw [u,u] at z
  exact p (Eq.symm (z.trans d))
end
end Worlds
