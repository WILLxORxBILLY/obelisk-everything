import Shell
import Mathlib.Data.Fintype.Card

namespace Origins
set_option maxHeartbeats 2000000

/-- Identify the intersection of *all* generating sets, without restricting size. -/
theorem mandatory_iff {X : Type} (R : X → X → X → Prop) (x : X) :
    (∀ G : X → Prop, (∀ t, Generates R G t) → G x) ↔
    ¬ ∃ a b, a ≠ x ∧ b ≠ x ∧ R a b x := by
  constructor
  · rintro h ⟨a,b,u,v,e⟩
    have all (t : X) : Generates R (fun z => z ≠ x) t := by
      intro S k m
      by_cases z : t = x
      · subst t
        exact k _ _ _ (m _ u) (m _ v) e
      · exact m t z
    exact (h _ all) rfl
  · intro h G gen
    have k : Closed R (fun z => z = x → G x) := by
      intro a b c p q e m
      subst c
      by_cases u : a = x
      · exact p u
      by_cases v : b = x
      · exact q v
      exact (h ⟨a,b,u,v,e⟩).elim
    exact gen x _ k (fun z hz e => e ▸ hz) rfl

/- A fixed membership panel. Its entries are chosen in advance. -/
section Marks
variable {X W : Type} (g : W → X → Prop)
def Marks (p : X → Prop) (w : W) : X → Prop := fun x => p x ∧ g w x
def ExchangeAll :=
  ∀ a b : X, a ≠ b → ∃ u v : W, u ≠ v ∧ ∀ t, t ≠ a → t ≠ b → (g u t ↔ g v t)
def Incomparable := ∀ u v : W, u ≠ v → ∃ t, g u t ∧ ¬ g v t

theorem fixed_iff (p : X → Prop) (ex : ExchangeAll g) (anti : Incomparable g) :
    Recover (Marks g p) id ↔ ∀ a b, ¬ p a → ¬ p b → a = b := by
  rw [fibre]
  constructor
  · intro read a b x y
    apply Classical.byContradiction
    intro n
    obtain ⟨u,v,d,k⟩ := ex a b n
    apply d
    apply read u v
    funext t
    apply propext
    by_cases z : p t
    · have e := k t (fun l => x (l ▸ z)) (fun l => y (l ▸ z))
      exact ⟨fun h => ⟨h.1,e.mp h.2⟩,fun h => ⟨h.1,e.mpr h.2⟩⟩
    · simp [Marks,z]
  · intro h u v same
    apply Classical.byContradiction
    intro n
    obtain ⟨a,p₁,p₂⟩ := anti u v n
    obtain ⟨b,p₃,p₄⟩ := anti v u (Ne.symm n)
    have x : ¬ p a := fun t => p₂ ((Eq.mp (congrFun same a) ⟨t,p₁⟩).2)
    have y : ¬ p b := fun t => p₄ ((Eq.mpr (congrFun same b) ⟨t,p₃⟩).2)
    exact p₂ ((h a b x y).symm ▸ p₃)
end Marks

/-- Exact code cost on a constant record with n distinct targets. -/
def Adequate (n b : Nat) := ∃ f : Fin n → Fin (2^b),
  Recover (fun i => (C,f i)) id

theorem codes (n b : Nat) : Adequate n b ↔ n ≤ 2^b := by
  constructor
  · rintro ⟨f,h⟩
    have inj : Function.Injective f := fun _ _ e => (fibre _ _).mp h _ _ (Prod.ext rfl e)
    simpa using Fintype.card_le_of_injective f inj
  · intro h
    refine ⟨Fin.castLE h,(fibre _ _).mpr ?_⟩
    intro a c eq
    have same : Fin.castLE h a = Fin.castLE h c := congrArg Prod.snd eq
    change a = c
    exact Fin.ext (congrArg (fun x : Fin (2^b) => x.val) same)

theorem bit_cost (n b : Nat) (lo : 2^(b-1) < n) (hi : n ≤ 2^b) :
    Adequate n b ∧ ∀ i, Adequate n i → b ≤ i := by
  refine ⟨(codes _ _).mpr hi,?_⟩
  intro i h
  apply Nat.le_of_not_gt
  intro ne
  exact Nat.not_lt_of_le (Nat.le_trans ((codes _ _).mp h)
    (Nat.pow_le_pow_right (by decide) (show i ≤ b-1 by omega))) lo

theorem census_arithmetic :
    (Adequate 2701 12 ∧ ∀ i, Adequate 2701 i → 12 ≤ i) ∧
    (Adequate 786036917376 40 ∧ ∀ i, Adequate 786036917376 i → 40 ≤ i) ∧
    (Adequate 394813440 29 ∧ ∀ i, Adequate 394813440 i → 29 ≤ i) ∧
    (Adequate 72 7 ∧ ∀ i, Adequate 72 i → 7 ≤ i) ∧
    119*64*27*16*5*4*3*2 = 394813440 ∧ 80273378 * 394813440 = 786036917376 * 40320 := by
  exact ⟨bit_cost _ _ (by decide) (by decide),bit_cost _ _ (by decide) (by decide),
    bit_cost _ _ (by decide) (by decide),bit_cost _ _ (by decide) (by decide),by decide,by decide⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms mandatory_iff
#print axioms fixed_iff
#print axioms codes
#print axioms bit_cost
#print axioms census_arithmetic
end Origins
