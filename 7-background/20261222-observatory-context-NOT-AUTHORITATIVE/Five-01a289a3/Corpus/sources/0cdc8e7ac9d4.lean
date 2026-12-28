import Std
namespace Overlap
variable {X : Type}
def diff (v : X → Bool) (a b : X) := v a != v b
def apart (a b c d : X) := ¬ ((a=c ∧ b=d) ∨ (a=d ∧ b=c))
def privateEnd (a c d e f : X) := a≠c ∧ a≠d ∧ a≠e ∧ a≠f

theorem two (a b c d : X) (ab : a ≠ b) (cd : c ≠ d)
    (dist : apart a b c d) (i j : Bool) :
    ∃ v : X → Bool, diff v a b = i ∧ diff v c d = j := by
  classical
  have one : (a≠c ∧ a≠d) ∨ (b≠c ∧ b≠d) := by unfold apart at dist; grind
  have other : (c≠a ∧ c≠b) ∨ (d≠a ∧ d≠b) := by unfold apart at dist; grind
  rcases one with h|h <;> rcases other with k|k
  · refine ⟨fun x => if a=x then i else if c=x then j else false,?_⟩
    simp [diff,ab,cd,h.1,h.2,k.2]
  · refine ⟨fun x => if a=x then i else if d=x then j else false,?_⟩
    simp [diff,ab,Ne.symm cd,h.1,h.2,k.2]
  · refine ⟨fun x => if b=x then i else if c=x then j else false,?_⟩
    simp [diff,Ne.symm ab,cd,h.1,h.2,k.1]
  · refine ⟨fun x => if b=x then i else if d=x then j else false,?_⟩
    simp [diff,Ne.symm ab,Ne.symm cd,h.1,h.2,k.1]

theorem shared (a b c d e f : X) (ab : a≠b) (cd : c≠d) (ef : e≠f)
    (dist : apart c d e f) (i j k : Bool)
    (miss : ∀ v : X → Bool, diff v a b = i → diff v c d = j → diff v e f ≠ k) :
    ¬ privateEnd a c d e f := by
  classical
  rintro ⟨ac,ad,ae,af⟩
  obtain ⟨w,h,g⟩ := two c d e f cd ef dist j k
  let v := fun x => if a=x then i ^^ w b else w x
  apply miss v
  · simp [diff,v,ab]
  · simpa [diff,v,ac,ad] using h
  · simpa [diff,v,ae,af] using g

theorem triangle (a b c d e f : X) (ab : a≠b) (cd : c≠d) (ef : e≠f)
    (h : apart a b c d) (j : apart a b e f) (k : apart c d e f)
    (ha : ¬ privateEnd a c d e f) (hb : ¬ privateEnd b c d e f)
    (hc : ¬ privateEnd c a b e f) (hd : ¬ privateEnd d a b e f)
    (he : ¬ privateEnd e a b c d) (hf : ¬ privateEnd f a b c d) :
    ((c=a ∨ d=a) ∧ (e=b ∨ f=b) ∨ (c=b ∨ d=b) ∧ (e=a ∨ f=a)) ∧
    (c=e ∨ c=f ∨ d=e ∨ d=f) := by
  unfold privateEnd apart at *
  grind

theorem binary_triangle (a b c : Bool) :
    ((a != b) ^^ (b != c) ^^ (c != a)) = false := by
  cases a <;> cases b <;> cases c <;> rfl
theorem missing (a b c d e f : X) (ab : a≠b) (cd : c≠d) (ef : e≠f)
    (h : apart a b c d) (j : apart a b e f) (k : apart c d e f)
    (u v w : Bool)
    (miss : ∀ x : X → Bool, diff x a b = u → diff x c d = v → diff x e f ≠ w) :
    ((c=a ∨ d=a) ∧ (e=b ∨ f=b) ∨ (c=b ∨ d=b) ∧ (e=a ∨ f=a)) ∧
    (c=e ∨ c=f ∨ d=e ∨ d=f) := by
  have swap (x : X → Bool) (i j : X) : diff x i j = diff x j i := by
    unfold diff
    cases x i <;> cases x j <;> rfl
  apply triangle a b c d e f ab cd ef h j k
  · exact shared a b c d e f ab cd ef k u v w miss
  · apply shared b a c d e f ab.symm cd ef k u v w
    intro x eq
    exact miss x ((swap x a b).trans eq)
  · exact shared c d a b e f cd ab ef j v u w (fun x p q => miss x q p)
  · exact shared d c a b e f cd.symm ab ef j v u w
      (fun x p q => miss x q ((swap x c d).trans p))
  · exact shared e f a b c d ef ab cd h w u v (fun x p q r => miss x q r p)
  · exact shared f e a b c d ef.symm ab cd h w u v
      (fun x p q r => miss x q r ((swap x e f).trans p))

theorem commonColor {A : Type} (D : A → A → Bool) (a : A)
    (sym : ∀ x y, D x y = D y x)
    (noSingle : ∀ x y z, D x y = false → D y z = false → D x z = false)
    (noAll : ∀ x y z, D x y = true → D y z = true → D x z = false) :
    ∀ x y, D x y = (D a x != D a y) := by
  intro x y
  cases hx : D a x <;> cases hy : D a y <;> cases h : D x y <;> try rfl
  all_goals grind

-- No graph layout is assumed. A question is given by two endpoint maps.
theorem locate {I : Type} (l r : I → X) (simple : ∀ i, l i ≠ r i)
    (j : I) :
    (∃ i, ((l i = l j ∨ r i = l j) ↔ ¬ (l i = r j ∨ r i = r j))) ↔
    (∃ i, (l i = l j ∨ r i = l j ∨ l i = r j ∨ r i = r j) ∧
      apart (l i) (r i) (l j) (r j)) := by
  have h := simple j
  constructor
  · rintro ⟨i,hi⟩
    refine ⟨i,?_⟩
    unfold apart
    grind
  · rintro ⟨i,hi⟩
    refine ⟨i,?_⟩
    unfold apart at hi
    grind

theorem oneChange {A : Type} (D : A → A → Bool) (a b : A)
    (aa : D a a = false) (ab : D a b = true) (ba : D b a = true)
    [DecidableEq X] (p q z : X) (ne : p ≠ q) :
    D (if p=z then b else a) (if q=z then b else a) = true ↔ (p=z ∨ q=z) := by
  by_cases h : p=z
  · have k : q≠z := by grind
    simp [h,k,ba]
  · by_cases k : q=z <;> simp [h,k,ab,aa]
end Overlap
