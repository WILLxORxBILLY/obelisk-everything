import Axial

/-! Classify the two-reading tables that pass the six internal turn tests. -/
namespace Axial
open Paths
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 50000

variable {d : Rule}

theorem twist_reverse (p : Bool → Bool) : Reverse (twist p) := by
  intro i j k _
  unfold twist
  generalize side i = a
  generalize side j = b
  generalize side k = c
  cases a <;> cases b <;> cases c <;> rfl

theorem twist_six (p : Bool → Bool) : Six (twist p) := by
  intro u v _ eq
  refine ⟨fun _ _ => false,fun _ _ => rfl,rfl,fun _ _ _ => rfl,?_,?_,?_⟩
  · intro i _; simp [twist,eq]
  · intro i _; simp [twist,eq]
  intro i j k _
  have same (x : Site) : side (swap u v x) = side x := by
    unfold swap
    split
    · next e => rw [e,eq]
    split
    · next e => rw [e,eq]
    rfl
  simp [twist,same]

theorem twist_choice (p : Bool → Bool) (b : Bool) : choice (twist p) b = p b := by
  cases b
  · exact Bool.false_xor (p false)
  · exact Bool.false_xor (p true)

def clean (d : Rule) (i j k : Site) := d i j k ^^ twist (choice d) i j k

theorem clean_rev (o : Reverse d) : Reverse (clean d) := by
  intro i j k a
  unfold clean
  rw [o i j k a,twist_reverse _ i j k a]

theorem clean_swap (o : Reverse d) (h : Six d) (i j k : Site) (a : Tri i j k) :
    clean d i j k = clean d i k j := by
  have e := ticks o h i j k a
  have f := ticks (twist_reverse (choice d)) (twist_six _) i j k a
  rw [twist_choice] at f
  exact (show ∀ x y z w : Bool, (x ^^ y) = (z ^^ w) → (x ^^ z) = (y ^^ w)
    by decide) _ _ _ _ (e.trans f.symm)

theorem clean_rot (o : Reverse d) (h : Six d) (i j k : Site) (a : Tri i j k) :
    clean d i j k = clean d j k i :=
  (clean_swap o h i j k a).trans (clean_rev o _ _ _ ⟨a.2.1,a.1,a.2.2.symm⟩)

theorem clean_last (h : Six d) (i j k l : Site) (a : Four i j k l)
    (eq : side k = side l) : flat (clean d) i j k l := by
  have e := end_path h i j k l a eq
  have f := end_path (twist_six (choice d)) i j k l a eq
  exact (show ∀ x y z w a b c e : Bool, (x ^^ y) = (z ^^ w) → (a ^^ b) = (c ^^ e) →
    ((x ^^ a) ^^ (y ^^ b)) = ((z ^^ c) ^^ (w ^^ e)) by decide) _ _ _ _ _ _ _ _ e f

theorem clean_paths (o : Reverse d) (h : Six d) : PathsAgree (clean d) := by
  intro i j k l a
  by_cases kl : side k = side l
  · exact clean_last h i j k l a kl
  obtain ⟨⟨ij,ik,jk⟩,il,jl,nkl⟩ := a
  by_cases jl' : side j = side l
  · have e := clean_last h i k j l ⟨⟨ik,ij,jk.symm⟩,il,nkl,jl⟩ jl'
    unfold flat at e
    rw [clean_swap o h i k j ⟨ik,ij,jk.symm⟩,clean_rot o h k j l ⟨jk.symm,nkl,jl⟩,
        clean_swap o h j l k ⟨jl,jk,nkl.symm⟩] at e
    exact (show ∀ a b c f : Bool, (a ^^ f) = (c ^^ b) → (a ^^ b) = (c ^^ f)
      by decide) _ _ _ _ e
  have eq : side j = side k :=
    (show ∀ x y z : Bool, y ≠ z → x ≠ z → x = y by decide) _ _ _ kl jl'
  have e := clean_last h i l j k ⟨⟨il,ij,jl.symm⟩,ik,nkl.symm,jk⟩ eq
  unfold flat at e
  rw [clean_swap o h i l j ⟨il,ij,jl.symm⟩,clean_rot o h l j k ⟨jl.symm,nkl.symm,jk⟩,
      clean_swap o h i l k ⟨il,ik,nkl.symm⟩] at e
  exact (show ∀ a b c f : Bool, (f ^^ a) = (c ^^ b) → (a ^^ b) = (c ^^ f)
    by decide) _ _ _ _ e

def names (d : Rule) (i j : Site) :=
  if i = 0 ∨ j = 0 then false else clean d i j 0

def Named (d : Rule) (p : Bool → Bool) (s : Names) :=
  (∀ i j, s i j = s j i) ∧
  ∀ i j k, Tri i j k → d i j k = (twist p i j k ^^ coboundary s i j k)

theorem normal (o : Reverse d) (h : Six d) : Named d (choice d) (names d) := by
  constructor
  · intro i j
    unfold names
    by_cases i0 : i = 0
    · simp [i0]
    by_cases j0 : j = 0
    · simp [j0]
    by_cases eq : i = j
    · subst j; rfl
    simp only [i0,j0,or_self,↓reduceIte]
    exact (clean_rot o h _ _ _ ⟨eq,i0,j0⟩).trans (clean_swap o h j 0 i ⟨j0,Ne.symm eq,Ne.symm i0⟩)
  intro i j k a
  suffices eq : clean d i j k = coboundary (names d) i j k from
    (show ∀ a b c : Bool, (a ^^ b) = c → a = (b ^^ c) by decide) _ _ _ eq
  unfold coboundary names
  obtain ⟨ij,ik,jk⟩ := a
  by_cases i0 : i = 0
  · subst i; simpa [ij.symm,ik.symm] using clean_rot o h 0 j k ⟨ij,ik,jk⟩
  by_cases j0 : j = 0
  · subst j; simpa [i0,jk.symm] using clean_swap o h i 0 k ⟨ij,ik,jk⟩
  by_cases k0 : k = 0
  · subst k; simp [i0,j0]
  have e := clean_paths o h i j k 0 ⟨⟨ij,ik,jk⟩,i0,j0,k0⟩
  simp only [i0,j0,k0,or_self,↓reduceIte]
  exact (show ∀ a b c f : Bool, (a ^^ b) = (c ^^ f) → a = (f ^^ c ^^ b)
    by decide) _ _ _ _ e

#print axioms twist_reverse
#print axioms twist_six
#print axioms twist_choice
#print axioms clean_rev
#print axioms clean_swap
#print axioms clean_rot
#print axioms clean_last
#print axioms clean_paths
#print axioms normal
end Axial
