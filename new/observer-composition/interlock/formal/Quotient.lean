import Cycle
set_option autoImplicit false

namespace Quotient52
open Cycle51
variable {I V X A : Type} [DecidableEq I]
def raw (L : Law V) (i j : I) (s : I → V) : I → V :=
  fun r => if r = j then hit L (s i) (s j) else s r

variable (L : Law V)
theorem here (s : I → V) (i j : I) : raw L i j s j = hit L (s i) (s j) := by
  simp [raw]

theorem away (s : I → V) (i j k : I) (h : k ≠ j) : raw L i j s k = s k := by
  simp [raw,h]

theorem miss (s : I → V) (i j : I) (h : L.B (s i) (s j) = false) :
    raw L i j s = s := by
  funext r
  by_cases hr : r = j
  · subst r; rw [here,cold L h]
  · rw [away L s i j r hr]

theorem invol (s : I → V) (i j : I) (h : i ≠ j) :
    raw L i j (raw L i j s) = s := by
  funext r
  by_cases hr : r = j
  · subst r; rw [here,here,away L s i j i h,undo]
  · rw [away _ _ _ _ _ hr,away _ _ _ _ _ hr]

theorem hex (s : I → V) (i j : I) (h : i ≠ j) :
    raw L j i (raw L i j (raw L j i (raw L i j (raw L j i (raw L i j s))))) = s := by
  have t := six_id L (s i,s j)
  simp only [six,triple,tick] at t
  funext r
  by_cases u : r = i
  · subst r; simp only [raw,ite_eq_right h,ite_eq_right (Ne.symm h)]
    exact congrArg Prod.fst t
  by_cases v : r = j
  · subst r; simp only [raw,ite_eq_right h,ite_eq_right (Ne.symm h)]
    exact congrArg Prod.snd t
  simp [raw,u,v]

theorem independent (s : I → V) (i j k l : I) (h : j ≠ l) (u : i ≠ l) (v : k ≠ j) :
    raw L i j (raw L k l s) = raw L k l (raw L i j s) := by
  funext r
  by_cases hr : r = j
  · simp [raw,hr,h,u]
  · simp [raw,hr,v,Ne.symm h]

def cube (T : A → X → X) (a b : A) (x : X) :=
  T b (T a (T b (T a (T b (T a x)))))

theorem isolated (T : A → X → X) (a b : A) (x y : X) (ne : y ≠ x)
    (g : T a x = y) (r : T a y = x) (m : T b x = x) (n : T b y = y) :
    cube T a b x ≠ x := by
  unfold cube
  rw [g,n,r,m,g,n]
  exact ne

structure Model (L : Law V) (I X A : Type) [DecidableEq I] where
  T : A → X → X
  name : I → I → A
  D : (I → V) → X
  ok : (I → V) → Prop
  cover : ∀ x, ∃ s, ok s ∧ D s = x
  close : ∀ s i j, i ≠ j → ok s → ok (raw L i j s)
  factor : ∀ s i j, i ≠ j → ok s → D (raw L i j s) = T (name i j) (D s)
  separate : ∀ a b, (∀ x, cube T a b x = x) → a = b

variable {L} (M : Model L I X A)

theorem opposite (i j : I) (h : i ≠ j) : M.name i j = M.name j i := by
  apply M.separate
  intro x
  obtain ⟨s,hs,rfl⟩ := M.cover x
  have h₁ := M.close _ _ _ h hs
  have h₂ := M.close _ _ _ (Ne.symm h) h₁
  have h₃ := M.close _ _ _ h h₂
  have h₄ := M.close _ _ _ (Ne.symm h) h₃
  have h₅ := M.close _ _ _ h h₄
  unfold cube
  rw [← M.factor _ _ _ h hs,← M.factor _ _ _ (Ne.symm h) h₁,← M.factor _ _ _ h h₂,
      ← M.factor _ _ _ (Ne.symm h) h₃,← M.factor _ _ _ h h₄,
      ← M.factor _ _ _ (Ne.symm h) h₅,hex _ _ _ _ h]

theorem independent_image (i j k l : I) (h : i ≠ j) (g : k ≠ l)
    (z : j ≠ l) (u : i ≠ l) (v : k ≠ j) (x : X) :
    M.T (M.name i j) (M.T (M.name k l) x) = M.T (M.name k l) (M.T (M.name i j) x) := by
  obtain ⟨s,hs,rfl⟩ := M.cover x
  rw [← M.factor _ _ _ g hs,← M.factor _ _ _ h hs,
      ← M.factor _ _ _ h (M.close _ _ _ g hs),← M.factor _ _ _ g (M.close _ _ _ h hs),
      independent _ _ _ _ _ _ z u v]

theorem commute (i j k l : I) (h : i ≠ j) (g : k ≠ l) (x : X) :
    M.T (M.name i j) (M.T (M.name k l) x) = M.T (M.name k l) (M.T (M.name i j) x) := by
  by_cases p : j = l
  · subst l
    by_cases t : i = k
    · subst k; rfl
    rw [opposite M i j h,opposite M k j g]
    exact independent_image M _ _ _ _ (Ne.symm h) (Ne.symm g) t (Ne.symm g) (Ne.symm h) x
  by_cases q : i = l
  · subst l
    by_cases t : k = j
    · subst k; rw [opposite M i j h]
    rw [opposite M k i g]
    exact independent_image M _ _ _ _ h (Ne.symm g) (Ne.symm t) (Ne.symm g) h x
  by_cases r : k = j
  · subst k
    rw [opposite M i j h]
    exact independent_image M _ _ _ _ (Ne.symm h) g q p (Ne.symm h) x
  exact independent_image M _ _ _ _ h g p q r x

theorem pullback (s : I → V) (hs : M.ok s) (i j k l : I)
    (h : i ≠ j) (g : k ≠ l)
    (fix : M.D (raw L i j (raw L k l s)) = M.D (raw L k l s)) :
    M.D (raw L i j s) = M.D s := by
  have q := congrArg (M.T (M.name k l)) fix
  have ht := M.close _ _ _ g hs
  rw [M.factor _ _ _ h ht, ← commute M i j k l h g, ← M.factor _ _ _ g ht,
    invol L s k l g] at q
  rw [M.factor _ _ _ h hs]
  exact q

theorem shared (s : I → V) (hs : M.ok s) (i j k : I)
    (h : i ≠ j) (a : k ≠ i) (_b : k ≠ j)
    (ij : L.B (s i) (s j) = true) (ki : L.B (s k) (s i) = true)
    (kj : L.B (s k) (s j) = true) :
    M.D (raw L i j s) = M.D s := by
  apply pullback M _ hs _ _ k i h a
  have q : L.B (raw L k i s i) (raw L k i s j) = false := by
    rw [here,away L s k i j (Ne.symm h),edges,ij,ki,kj]; rfl
  rw [miss _ _ _ _ q]

theorem touches_actor (s : I → V) (hs : M.ok s) (i j k : I)
    (h : i ≠ j) (a : k ≠ i) (b : k ≠ j)
    (ij : L.B (s i) (s j) = true) (ki : L.B (s k) (s i) = true) :
    M.D (raw L i j s) = M.D s := by
  cases kj : L.B (s k) (s j) with
  | true => exact shared M s hs i j k h a b ij ki kj
  | false =>
    apply pullback M _ hs _ _ i k h (Ne.symm a)
    apply shared M _ (M.close _ _ _ (Ne.symm a) hs) i j k h a b
    · rw [away L s i k i (Ne.symm a),away L s i k j (Ne.symm b),ij]
    · rw [here,away L s i k i (Ne.symm a),edges,ki,L.alt,Bool.and_false]; rfl
    · rw [here,away L s i k j (Ne.symm b),edges,kj,L.sym,ki,ij]; rfl

theorem neighbour (s : I → V) (hs : M.ok s) (i j k : I)
    (h : i ≠ j) (a : k ≠ i) (b : k ≠ j)
    (link : L.B (s k) (s i) = true ∨ L.B (s k) (s j) = true) :
    M.D (raw L i j s) = M.D s := by
  cases ij : L.B (s i) (s j) with
  | false => rw [miss _ _ _ _ ij]
  | true =>
    rcases link with l|l
    · exact touches_actor M s hs i j k h a b ij l
    · rw [M.factor _ _ _ h hs,opposite M i j h,← M.factor _ _ _ (Ne.symm h) hs]
      exact touches_actor M s hs j i k (Ne.symm h) b a ((L.sym _ _).trans ij) l

#print axioms here
#print axioms away
#print axioms miss
#print axioms invol
#print axioms hex
#print axioms independent
#print axioms isolated
#print axioms opposite
#print axioms independent_image
#print axioms commute
#print axioms pullback
#print axioms shared
#print axioms touches_actor
#print axioms neighbour
end Quotient52
