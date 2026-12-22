import Tracks

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P I : Type} {H : Op P} {p : P} {L R : I → I}

def touches (L R : I → I) (i j : I) := L i = j ∨ R i = j
def Mutual (L R : I → I) := ∀ i j, touches L R i j → touches L R j i
def via (L R : I → I) (i j k : I) :=
  (L j = i ∧ R j = k) ∨ (R j = i ∧ L j = k)
def run (H : Op P) (L R : I → I) (x : I → P) (i : I) := s H (x (L i)) (x (R i)) (x i)
def DoubleRay (L R : I → I) := ∃ e : ℤ → I, Function.Injective e ∧ Track (via L R) e

theorem onPath (h : Axiom H) {x : I → P} {i j k : I} (v : via L R i j k) :
    run H L R x j = s H (x i) (x k) (x j) := by
  rcases v with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rfl
  · exact ((axiom_iff H).mp h).sym _ _ _

-- A nontrivial uniform output forces an actual two-sided infinite
-- component. No path, order, valence or connectedness is assumed.
theorem necessity (h : Axiom H) (m : Room P) (symm : Mutual L R)
    {x : I → P} (out : ∀ i, run H L R x i = p) {i : I} (nz : p ≠ x i) :
    ∃ e : ℤ → I, e 0 = i ∧ Track (via L R) e ∧ Function.Injective (x ∘ e) ∧
      Uniform H p (x ∘ e) := by
  let D (j k : I) := touches L R j k ∧ p ≠ x k
  have step (j k : I) (jk : D j k) : ∃ l, via L R j k l ∧ D k l := by
    obtain ⟨lp,rp,_⟩ := localStep h m jk.2 (out k)
    rcases symm _ _ jk.1 with l|r
    · exact ⟨R k,.inl ⟨l,rfl⟩,.inr rfl,rp⟩
    · exact ⟨L k,.inr ⟨r,rfl⟩,.inl rfl,lp⟩
  have flip {a b c : I} (v : via L R a b c) : via L R c b a :=
    v.elim (fun k => .inr k.symm) (fun k => .inl k.symm)
  have u : D i (L i) := ⟨.inl rfl,(localStep h m nz (out i)).1⟩
  obtain ⟨e,t,e0,_⟩ := extend (B := via L R) (D := D) flip step u ⟨symm _ _ u.1,nz⟩
  have common : Uniform H p (x ∘ e) :=
    fun z => (onPath h (x := x) (t z)).symm.trans (out _)
  have z : p ≠ (x ∘ e) 0 := by simpa [e0] using nz
  exact ⟨e,e0,t,distinct h m common (away h m common z),common⟩

theorem sufficiency (h : Axiom H) (symm : Mutual L R)
    {a b : P} (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) (d : DoubleRay L R) :
    ∃ x, (∀ i, run H L R x i = p) ∧ ∃ i, p ≠ x i := by
  classical
  obtain ⟨e,inj,t⟩ := d
  obtain ⟨r,u,za,_⟩ := through h pa pb ab
  let x (i : I) := if k : ∃ z, e z = i then r k.choose else p
  have get (z : ℤ) : x (e z) = r z := by
    have k : ∃ l, e l = e z := ⟨z,rfl⟩
    simp only [x,dite_eq_left k,inj k.choose_spec]
  refine ⟨x,?_,e 0,by rw [get,za]; exact pa⟩
  intro i
  by_cases k : ∃ z, e z = i
  · obtain ⟨z,rfl⟩ := k
    rw [onPath h (t z),get,get,get]
    exact u z
  have off (j : I) (v : touches L R i j) : x j = p := by
    have bad : ¬ ∃ z, e z = j := by
      rintro ⟨z,rfl⟩
      have q := symm _ _ v
      apply k
      rcases t z with ⟨l,g⟩|⟨g,l⟩ <;> rcases q with q|q
      · exact ⟨_,l.symm.trans q⟩
      · exact ⟨_,g.symm.trans q⟩
      · exact ⟨_,l.symm.trans q⟩
      · exact ⟨_,g.symm.trans q⟩
    simp [x,bad]
  rw [run,off (L i) (.inl rfl),off (R i) (.inr rfl)]
  simp [x,k]

theorem exactTopology (h : Axiom H) (symm : Mutual L R)
    {a b : P} (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    (∃ x, (∀ i, run H L R x i = p) ∧ ∃ i, p ≠ x i) ↔ DoubleRay L R := by
  refine ⟨?_,sufficiency h symm pa pb ab⟩
  rintro ⟨x,out,i,k⟩
  obtain ⟨e,_,t,inj,_⟩ := necessity h (of_triple pa pb ab) symm out k
  exact ⟨e,fun _ _ q => inj (congrArg x q),t⟩

theorem finiteInvariant [Finite I] (h : Axiom H) (m : Room P) (symm : Mutual L R)
    (x : I → P) (p : P) :
    (∀ i, run H L R x i = p) ↔ ∀ i, x i = p := by
  constructor
  · intro out i
    by_contra k
    obtain ⟨e,_,_,inj,_⟩ := necessity h m symm out (Ne.symm k)
    have ei : Function.Injective e := fun _ _ q => inj (congrArg x q)
    exact (inferInstance : Infinite ℤ).not_finite (Finite.of_injective e ei)
  · intro same i
    simp [run,same]

#print axioms onPath
#print axioms necessity
#print axioms sufficiency
#print axioms exactTopology
#print axioms finiteInvariant
end
end LastDifference
