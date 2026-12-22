namespace Names
open Obelisk.One Capacity Native
noncomputable section
variable {P Y Z : Type} {H : Op P}
def naturalName (H : Op P) (g : P → P → P) :=
  ∀ u v a b, g (s H u v a) (s H u v b) = s H u v (g a b)
def code (f : P → P → Y) (g : P → P → P) (p : Edge P) := (f p.a p.b,g p.a p.b)
theorem pinned (h : Axiom H) (m : Room P) {g : P → P → P}
    (e : naturalName H g) {a b : P} (t : a ≠ b) : g a b = a ∨ g a b = b := by
  have k := ((axiom_iff H).mp h).fixed m _ _ t
  apply (k _).mp
  rw [← e,(k a).mpr (Or.inl rfl),(k b).mpr (Or.inr rfl)]
theorem oneFails (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b)
    {f : P → P → Y} {g : P → P → P} (d : blind H f) (e : naturalName H g)
    (t : Edge P → Z) : ¬Return.solve (message (code f g) t) (bit H) := by
  obtain ⟨c,ac,bc⟩ := m a b ab
  intro k
  have q := ((Capacity.exact h m _ _).mp k).1
  have out : c ∉ ends ⟨a,b,ab⟩ := fun h => h.elim ac.symm bc.symm
  rcases pinned h m e ab with w|w
  · obtain ⟨u,i,j⟩ := exchange h m ab ac
    have v : code f g ⟨a,b,ab⟩ = code f g ⟨a,c,ac⟩ := by
      have x := d a u a b
      have y := e a u a b
      rw [i,j] at x
      rw [i,j,w,i] at y
      exact Prod.ext x.symm (w.trans y.symm)
    apply out;rw [q _ _ v];exact Or.inr rfl
  · obtain ⟨u,i,j⟩ := exchange h m ab.symm bc
    have v : code f g ⟨a,b,ab⟩ = code f g ⟨c,b,bc.symm⟩ := by
      have x := d b u a b
      have y := e b u a b
      rw [i,j] at x
      rw [i,j,w,i] at y
      exact Prod.ext x.symm (w.trans y.symm)
    apply out;rw [q _ _ v];exact Or.inl rfl
theorem twoWin (h : Axiom H) (m : Room P) :
    Return.solve (message (fun p => (p.a,p.b)) (fun p => (p.a,p.b))) (bit H) := by
  have g : keeps (fun p : Edge P => (p.a,p.b)) := by
    intro p q e;unfold ends;rw [(Prod.mk.inj e).1,(Prod.mk.inj e).2]
  exact (Capacity.exact h m _ _).mpr ⟨g,g⟩
end
end Names
