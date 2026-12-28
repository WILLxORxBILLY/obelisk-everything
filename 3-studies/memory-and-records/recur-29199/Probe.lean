import Obelisk
import Mathlib.Data.Set.Basic
namespace Recur
variable {X T : Type}
def share (f : T → Set X) (i j : T) := ∃ x, x ∈ f i ∧ x ∈ f j
def star (f : T → Set X) (x : X) := {i | x ∈ f i}
def completeThird (N A B : Set T) (i : T) := {j | j = i ∨ (j ∈ N ∧ j ∉ A ∧ j ∉ B)}

theorem third (f : T → Set X)
    (linear : ∀ i j, i ≠ j → ∀ x y, x ∈ f i → y ∈ f i → x ∈ f j → y ∈ f j → x = y)
    (i : T) (a b c : X) (ac : a ≠ c) (bc : b ≠ c)
    (row : ∀ x, x ∈ f i ↔ x = a ∨ x = b ∨ x = c) :
    star f c = completeThird {j | share f i j} (star f a) (star f b) i := by
  ext j
  change c ∈ f j ↔ j = i ∨ (share f i j ∧ a ∉ f j ∧ b ∉ f j)
  have hc := (row c).2 (.inr (.inr rfl))
  constructor
  · intro h
    by_cases e : i = j
    · exact .inl e.symm
    exact .inr ⟨⟨c,hc,h⟩, fun k => ac (linear i j e a c ((row a).2 (.inl rfl)) hc k h),
      fun k => bc (linear i j e b c ((row b).2 (.inr (.inl rfl))) hc k h)⟩
  · rintro (rfl|⟨⟨x,h,k⟩,u,v⟩)
    · exact hc
    rcases (row x).1 h with rfl|rfl|rfl
    · contradiction
    · contradiction
    · exact k

theorem recur (f : T → Set X)
    (rich : ∀ x, ∃ i j, i ≠ j ∧ x ∈ f i ∧ x ∈ f j)
    (linear : ∀ i j, i ≠ j → ∀ x y, x ∈ f i → y ∈ f i → x ∈ f j → y ∈ f j → x = y) :
    ∃ d : {s // ∃ x, star f x = s} → X, ∀ x, d ⟨star f x,x,rfl⟩ = x := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mpr
  intro x y h
  obtain ⟨i,j,k,u,v⟩ := rich x
  exact linear i j k x y u (show i ∈ star f y from h ▸ (show i ∈ star f x from u)) v
    (show j ∈ star f y from h ▸ (show j ∈ star f x from v))

theorem collision {Y : Type} (r : X → Y) {a b : X} (e : r a = r b) (h : a ≠ b) :
    ¬ ∃ d : {s // ∃ x, r x = s} → X, ∀ x, d ⟨r x,x,rfl⟩ = x := by
  intro ok
  exact h ((Obelisk.recovery_iff_constant_on_fibres _ id).mp ok a b e)

theorem anchor (hit : X → T → Prop) (R : Set T)
    (miss : ∀ a b c, ¬(∀ i ∈ R, hit a i) → ¬(∀ i ∈ R, hit b i) → ¬(∀ i ∈ R, hit c i) →
      ∃ i ∈ R, ¬hit a i ∧ ¬hit b i ∧ ¬hit c i)
    (a b c : X) :
    (∀ i ∈ R, hit a i ∨ hit b i ∨ hit c i) ↔
    (∀ i ∈ R, hit a i) ∨ (∀ i ∈ R, hit b i) ∨ (∀ i ∈ R, hit c i) := by
  constructor
  · intro h
    by_contra z
    obtain ⟨i,k,u,v,w⟩ := miss a b c (fun q => z (.inl q)) (fun q => z (.inr (.inl q))) (fun q => z (.inr (.inr q)))
    exact w (((h i k).resolve_left u).resolve_left v)
  · rintro (u|v|w) i k
    · exact .inl (u i k)
    · exact .inr (.inl (v i k))
    · exact .inr (.inr (w i k))
#print axioms third
#print axioms recur
#print axioms collision
#print axioms anchor
end Recur
