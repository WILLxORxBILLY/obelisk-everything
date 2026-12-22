import Std
namespace Cut
variable {X L R : Type} (l : X → L) (r : X → R)
def Sep := ∀ x y, l x = l y → r x = r y → x = y
def Fill := ∀ x y, ∃ z, l z = l x ∧ r z = r y
theorem forced (s : Sep l r) (f : Fill l r) (x y : X) :
    ∃ z, (l z = l x ∧ r z = r y) ∧ ∀ t, l t = l x → r t = r y → t = z := by
  obtain ⟨z,h,k⟩ := f x y
  exact ⟨z,⟨h,k⟩,fun t a b => s t z (a.trans h.symm) (b.trans k.symm)⟩
variable (p : X → X → X) (a : ∀ x y, l (p x y) = l x) (b : ∀ x y, r (p x y) = r y)
include a b in
theorem involutive (s : Sep l r) (x y : X) : p (p x y) (p y x) = x := by
  apply s <;> simp only [a,b]
include a b in
theorem overwrite (s : Sep l r) (x y u v : X) : p (p x y) (p u v) = p x v := by
  apply s <;> simp only [a,b]
theorem anyCutSeparates (h : ∀ x y, p x y = p y x → x = y)
    (d : ∀ x y u v, l x = l u → r y = r v → p x y = p u v) : Sep l r := by
  intro x y i j
  exact h x y (d x y y x i j.symm)
theorem localPersistence (T : X → X) (f : L → L)
    (h : ∀ x, l (T x) = f (l x)) (k : ∀ x, r (T x) = r x)
    (i : ∀ x y, f x = f y → x = y) (s : Sep l r) :
    ∀ x y, T x = T y → x = y := by
  intro x y e
  apply s
  · apply i
    rw [← h, ← h, e]
  · exact (k x).symm.trans ((congrArg r e).trans (k y))
end Cut

namespace Survival
variable {X : Type} (step : X → X) (words : (X → X) → Prop)
theorem onto (x : X)
    (reach : ∀ u v, ∃ w, words w ∧ w u = v)
    (central : ∀ w, words w → ∀ u, w (step u) = step (w u)) :
    ∃ y, step y = x := by
  obtain ⟨w,hw,e⟩ := reach (step x) x
  exact ⟨w x,(central w hw x).symm.trans e⟩
theorem undo (x : X)
    (reach : ∀ u v, ∃ w, words w ∧ w u = v)
    (comm : ∀ w v, words w → words v → ∀ u, w (v u) = v (w u))
    (hs : words step)
    (closed : ∀ w v, words w → words v → words (fun u => w (v u))) :
    ∃ w, words w ∧ ∀ y, w (step y) = y := by
  obtain ⟨w,hw,e⟩ := reach (step x) x
  refine ⟨w,hw,?_⟩
  intro y
  obtain ⟨t,ht,rfl⟩ := reach x y
  exact (comm (fun u => w (step u)) t (closed w step hw hs) ht x).trans (congrArg t e)

theorem fillFromWords (l r : X → X) (o : X)
    (reach : ∀ x, ∃ f g : X → X, f o = l x ∧ g o = r x ∧
      (∀ y, l (f y) = f (l y) ∧ r (f y) = r y) ∧
      (∀ y, l (g y) = l y ∧ r (g y) = g (r y)))
    (hl : l o = o) (hr : r o = o) : Cut.Fill l r := by
  intro x y
  obtain ⟨f,_,hf,_,a,_⟩ := reach x
  obtain ⟨_,g,_,hg,_,b⟩ := reach y
  exact ⟨f (g o),by rw [(a _).1,(b _).1,hl,hf],by rw [(a _).2,(b _).2,hr,hg]⟩
end Survival

namespace Histories
variable {H : Type} (E : H → H → Prop)
def Factors (f g : H → H) := ∀ x y, E x y ↔ E (f x) (f y) ∧ E (g x) (g y)
theorem refine {a b c d : H → H} (h : Factors E a b) (k : Factors E c d) (x y : H) :
    E x y ↔ (E (c (a x)) (c (a y)) ∧ E (d (a x)) (d (a y))) ∧
             (E (c (b x)) (c (b y)) ∧ E (d (b x)) (d (b y))) := by
  exact (h x y).trans (and_congr (k _ _) (k _ _))
theorem pastes {a b : H → H} (h : Factors E a b)
    (cat : H → H → H) (ha : ∀ x y, a (cat (a x) (b y)) = a x)
    (hb : ∀ x y, b (cat (a x) (b y)) = b y)
    {x y u v : H} (i : E x u) (j : E y v) :
    E (cat (a x) (b y)) (cat (a u) (b v)) := by
  apply (h _ _).mpr
  rw [ha,ha,hb,hb]
  exact ⟨((h _ _).mp i).1,((h _ _).mp j).2⟩
end Histories

namespace Independent
variable {X L R : Type} {l : X → L} {r : X → R}
theorem commute (s : Cut.Sep l r) (a b : X → X) (f : L → L) (g : R → R)
    (ha : ∀ x, l (a x) = f (l x)) (ka : ∀ x, r (a x) = r x)
    (hb : ∀ x, r (b x) = g (r x)) (kb : ∀ x, l (b x) = l x) :
    ∀ x, a (b x) = b (a x) := by
  intro x
  apply s
  · rw [ha,kb,kb,ha]
  · rw [ka,hb,hb,ka]

theorem localReflection (s : Cut.Sep l r) (full : Cut.Fill l r)
    (a : X → X) (f : L → L)
    (ha : ∀ x, l (a x) = f (l x)) (ka : ∀ x, r (a x) = r x)
    (inj : ∀ x y, a x = a y → x = y) :
    ∀ x y, f (l x) = f (l y) → l x = l y := by
  intro x y h
  obtain ⟨z,hz,kz⟩ := full y x
  have e : a x = a z := s _ _ (by rw [ha,ha,hz,h]) (by rw [ka,ka,kz])
  exact (congrArg l (inj _ _ e)).trans hz
end Independent
