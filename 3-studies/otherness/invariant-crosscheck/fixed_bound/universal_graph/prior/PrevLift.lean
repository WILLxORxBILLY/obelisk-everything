import PrevReconstruct
namespace Anonymous
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {P Q : Type} {H : Op P} {K : Op Q} [Nontrivial P] [Nontrivial Q]
def Matches (e : Act H ≃ Act K) (p : P) (q : Q) :=
  ∀ x, Through H p x ↔ Through K q (e x)
def Tracks (e : Act H ≃ Act K) (i : P ≃ Q) := ∀ p, Matches e p (i p)
def Preserves (e : Act H ≃ Act K) := ∀ x y, agrees K (e x) (e y) ↔ agrees H x y
def Iso (e : Act H ≃ Act K) := ∀ x y, OrderFree (e x) (e y) ↔ OrderFree x y

omit [Nontrivial P] [Nontrivial Q] in
theorem fan_move (e : Act H ≃ Act K) (he : Preserves e) (x y w : Act H) :
    fan (agrees K) (e x) (e y) (e w) ↔ fan (agrees H) x y w := by
  unfold fan
  have step (u v) : meets (agrees K) (e u) (e v) ↔ meets (agrees H) u v := by
    rw [meets,meets,e.injective.eq_iff,he]
  rw [e.surjective.exists]
  simp only [step,ne_eq,e.injective.eq_iff]

section
variable (h : Axiom H) (m : Room P) (k : Axiom K) (n : Room Q)
include h m k n

theorem partner (e : Act H ≃ Act K) (he : Preserves e) (p : P) :
    ∃ q, Matches e p q := by
  obtain ⟨x,y,xy,t⟩ := (ports_exact h m (Through H p)).mpr ⟨p,rfl⟩
  obtain ⟨q,u⟩ := (ports_exact k n _).mp ⟨e x,e y,(he x y).mpr xy,rfl⟩
  exact ⟨q,fun w => by rw [t,← u,fan_move e he]⟩

theorem lift_ports (e : Act H ≃ Act K) (he : Preserves e) :
    ∃ i : P ≃ Q, Tracks e i := by
  choose i hi using partner h m k n e he
  have inj : Function.Injective i := by
    intro p q eq
    apply separates h m
    funext w
    exact propext ((hi p w).trans (eq.symm ▸ (hi q w).symm))
  have rev : Preserves e.symm := by
    intro x y
    simpa only [Equiv.apply_symm_apply] using (he (e.symm x) (e.symm y)).symm
  have sur : Function.Surjective i := by
    intro q
    obtain ⟨p,r⟩ := partner k n h m e.symm rev q
    refine ⟨p,separates k n _ _ ?_⟩
    funext w
    obtain ⟨x,rfl⟩ := e.surjective w
    apply propext
    rw [← hi p x,r (e x),Equiv.symm_apply_apply]
  exact ⟨Equiv.ofBijective i ⟨inj,sur⟩,hi⟩

variable {e : Act H ≃ Act K} {i : P ≃ Q}

omit [Nontrivial P] [Nontrivial Q] in
theorem lifted_pair (tr : Tracks e i) {a b : P} (ab : a ≠ b) :
    e (pair H ab) = pair K (i.injective.ne ab) := by
  have q := (fixes_both h m (pair H ab) ab).mpr rfl
  exact (fixes_both k n _ _).mp ⟨(tr a _).mp q.1,(tr b _).mp q.2⟩

omit [Nontrivial P] [Nontrivial Q] in
theorem conjugate (g : Iso e) (tr : Tracks e i) (x : Act H) (p : P) :
    (e x).val (i p) = i (x.val p) := by
  by_cases fp : x.val p = p
  · rw [fp]; exact (tr p x).mp fp
  apply (switch k n _ (i.injective.ne (Ne.symm fp))).mp
  rw [← lifted_pair h m k n tr (Ne.symm fp),g]
  exact (switch h m _ (Ne.symm fp)).mpr rfl

theorem comparison_lift (e : Act H ≃ Act K) (g : Iso e) :
    Preserves e ↔ ∃! i : P ≃ Q, (∀ x p, (e x).val (i p) = i (x.val p)) ∧
      ∀ a b c, s K (i a) (i b) (i c) = i (s H a b c) := by
  constructor
  · intro he
    obtain ⟨i,t⟩ := lift_ports h m k n e he
    refine ⟨i,⟨conjugate h m k n g t,?_⟩,?_⟩
    · intro a b c
      by_cases ab : a = b
      · simp [ab]
      have p := conjugate h m k n g t (pair H ab) c
      rw [lifted_pair h m k n t ab] at p
      exact p
    · rintro j ⟨conj,_⟩
      apply Equiv.ext
      intro p
      apply separates k n
      funext w
      obtain ⟨x,rfl⟩ := e.surjective w
      apply propext
      rw [← t p x]
      unfold Through
      rw [conj,j.injective.eq_iff]
  · rintro ⟨i,⟨conj,_⟩,_⟩ x y
    simp only [agrees,shared k n,shared h m,ne_eq,e.injective.eq_iff]
    rw [i.surjective.exists]
    simp only [conj,i.injective.eq_iff]

end
end
end Anonymous
-- AUDIT
#print axioms Anonymous.fan_move
#print axioms Anonymous.partner
#print axioms Anonymous.lift_ports
#print axioms Anonymous.lifted_pair
#print axioms Anonymous.conjugate
#print axioms Anonymous.comparison_lift
