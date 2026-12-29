import Together
namespace Together
open OnlyThoseTwo OnlyThoseTwo.Thing Fair
set_option autoImplicit false
variable {V : Type} {F : Frame V} {ρ : Nat → V → V}
variable {p : Nat → Rec V} {L : Law V} {u v : Thing V}

def Joint (F : Frame V) (ρ : Nat → V → V) (p : Nat → Rec V) (x y : V) :=
  ∃ a, Occurs p a ∧ mean F a = x ∧ mean F (swap ρ a) = y

def ClosedBoth (F : Frame V) (ρ : Nat → V → V) (p : Nat → Rec V) :=
  ∀ u v, Occurs p u → Occurs p v → both F ρ u v → Occurs p (made u v)

theorem combine (h : ClosedBoth F ρ p) {a b c d : V}
    (x : Joint F ρ p a b) (y : Joint F ρ p c d) (l : F.B a c = true) (r : F.B b d = true) :
    Joint F ρ p (F.add a c) (F.add b d) := by
  obtain ⟨i,hi,rfl,rfl⟩ := x
  obtain ⟨j,hj,rfl,rfl⟩ := y
  exact ⟨_,h i j hi hj ⟨l,r⟩,rfl,rfl⟩

theorem flip (a : both F ρ u v) : both F ρ v u :=
  ⟨(F.symm _ _).trans a.1,(F.symm _ _).trans a.2⟩

/-- Even a single matching partner supplies infinitely many different
constructions with precisely the same pair of meanings. -/
theorem fresh (h : ClosedBoth F ρ p)
    (hu : Occurs p u) (hv : Occurs p v) (a : both F ρ u v) (n : Nat) :
    ∃ w, Occurs p w ∧ w ∉ p n ∧ mean F w = mean F v ∧
      mean F (swap ρ w) = mean F (swap ρ v) := by
  by_cases old : v ∈ p n
  · obtain ⟨z,k,⟨l,r⟩,top⟩ := longest (fun x =>
      mean F x = mean F v ∧ mean F (swap ρ x) = mean F (swap ρ v)) (p n)
      ⟨v,old,rfl,rfl⟩
    have b : both F ρ z u := by
      have f := flip a
      unfold both hit at *
      rw [l,r];exact f
    have m := h z u ⟨n,k⟩ hu b
    have q := h _ _ m hu ⟨repeat_hit F b.1,repeat_hit F b.2⟩
    have one : mean F (made (made z u) u) = mean F v := (F.back _ _).trans l
    have two : mean F (swap ρ (made (made z u) u)) = mean F (swap ρ v) :=
      (F.back _ _).trans r
    refine ⟨_,q,?_,one,two⟩
    intro mem
    have bad := top _ mem ⟨one,two⟩
    simp at bad;omega
  · exact ⟨v,hv,old,rfl,rfl⟩

/-- After any finite prefix, the very same construction acts in both
orders with one new partner realizing the requested two meanings. -/
theorem again (run : Runs F L p) (base : ∀ a b, made a b ∉ p 0) (h : ClosedBoth F ρ p)
    (hu : Occurs p u) {x y : V} (b : Joint F ρ p x y)
    (l : F.B (mean F u) x = true) (r : F.B (mean F (swap ρ u)) y = true)
    (n : Nat) :
    ∃ w i j, n ≤ i ∧ n ≤ j ∧ mean F w = x ∧ mean F (swap ρ w) = y ∧
      p (i+1) = made u w :: p i ∧ p (j+1) = made w u :: p j := by
  obtain ⟨v,hv,rfl,rfl⟩ := b
  have a : both F ρ u v := ⟨l,r⟩
  obtain ⟨w,hw,freshW,c,d⟩ := fresh h hu hv a n
  have pos : both F ρ u w := by unfold both hit;rw [c,d];exact a
  have never {a b : Thing V} (z : a = w ∨ b = w) (q : made a b ∈ p n) : False := by
    have contained : ∀ k, made a b ∈ p k → a ∈ p k ∧ b ∈ p k := by
      intro k
      induction k with
      | zero => exact fun z => False.elim (base _ _ z)
      | succ k ih =>
        obtain ⟨i,j,g,e⟩ := run k
        rw [e]
        intro present
        rcases List.mem_cons.mp present with eq|mem
        · cases eq
          exact ⟨List.mem_cons_of_mem _ g.1,List.mem_cons_of_mem _ g.2.1⟩
        exact ⟨List.mem_cons_of_mem _ (ih mem).1,List.mem_cons_of_mem _ (ih mem).2⟩
    rcases z with rfl|rfl
    · exact freshW (contained n q).1
    · exact freshW (contained n q).2
  obtain ⟨i,hi,ei⟩ := event run (n := n) (never (Or.inr rfl)) (h _ _ hu hw pos)
  obtain ⟨j,hj,ej⟩ := event run (n := n) (never (Or.inl rfl)) (h _ _ hw hu (flip pos))
  exact ⟨w,i,j,hi,hj,c,d,ei,ej⟩

#print axioms combine
#print axioms flip
#print axioms fresh
#print axioms again
end Together
