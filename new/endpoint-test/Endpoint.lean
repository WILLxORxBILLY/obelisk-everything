import Std
set_option autoImplicit false
namespace Endpoint
variable {X : Type}
abbrev Q (X : Type) := X → Bool
def mul (a b : Q X) : Q X := fun x => a x && b x
def add (a b : Q X) : Q X := fun x => a x ^^ b x
def one : Q X := fun _ => true
def Linear (l : Q X → Bool) := ∀ a b, l (add a b) = (l a ^^ l b)
def Closed (l : Q X → Bool) :=
  ∀ a b, l a = false → l b = false → l (mul a b) = false
def Char (l : Q X → Bool) :=
  l one = true ∧ Linear l ∧ ∀ a b, l (mul a b) = (l a && l b)
def slice (l : Q X → Bool) (p : Q X) := fun a => l (mul p a)
-- A simple proof uses complementary pieces p*f and p*(1+f).
theorem sliceMul (l : Q X → Bool) (lin : Linear l) (cl : Closed l)
    (p : Q X) (hp : l p = true) (a b : Q X) :
    l (mul p (mul a b)) = (l (mul p a) && l (mul p b)) := by
  have e : mul (mul p a) (mul p b) = mul p (mul a b) := by
    funext x
    simp only [mul]
    cases p x <;> simp
  cases ha : l (mul p a) <;> cases hb : l (mul p b)
  · rw [← e]
    exact cl _ _ ha hb
  · have u := cl _ _ ha (show l (add p (mul p b)) = false by rw [lin,hp,hb];rfl)
    have d : mul (mul p a) (add p (mul p b)) = add (mul p a) (mul p (mul a b)) := by
      funext x
      simp only [mul, add]
      cases p x <;> cases a x <;> cases b x <;> rfl
    simpa [d,lin _ _,ha] using u
  · have u := cl _ _ (show l (add p (mul p a)) = false by rw [lin,hp,ha];rfl) hb
    have d : mul (add p (mul p a)) (mul p b) = add (mul p b) (mul p (mul a b)) := by
      funext x
      simp only [mul, add]
      cases p x <;> cases a x <;> cases b x <;> rfl
    simpa [d,lin _ _,hb] using u
  · have u := cl _ _ (show l (add p (mul p a)) = false by rw [lin,hp,ha];rfl)
        (show l (add p (mul p b)) = false by rw [lin,hp,hb];rfl)
    have d : mul (add p (mul p a)) (add p (mul p b)) =
        add p (add (mul p a) (add (mul p b) (mul p (mul a b)))) := by
      funext x
      simp only [mul, add]
      cases p x <;> cases a x <;> cases b x <;> rfl
    simpa [d,lin _ _,hp,ha,hb] using u

theorem character (l : Q X → Bool) (lin : Linear l) (cl : Closed l)
    (p : Q X) (hp : l p = true) : Char (slice l p) := by
  refine ⟨?_,?_,sliceMul l lin cl p hp⟩
  · simpa only [slice, show mul p one = p by funext x; simp [mul,one]] using hp
  · intro a b
    have d : mul p (add a b) = add (mul p a) (mul p b) := by
      funext x
      simp only [mul,add]
      cases p x <;> simp
    simp only [slice,d,lin _ _]

theorem extract (l : Q X → Bool) (lin : Linear l) (quiet : l one = false)
    (p : Q X) (hp : l p = true) (cl : Closed l) :
    ∃ u v, Char u ∧ Char v ∧ u p = true ∧ v p = false ∧
             ∀ a, l a = (u a ^^ v a) := by
  have hn : l (add one p) = true := by rw [lin,quiet,hp];rfl
  refine ⟨slice l p, slice l (add one p), character l lin cl p hp,
      character l lin cl _ hn, ?_, ?_, ?_⟩
  · have h : mul p p = p := by funext x; simp [mul]
    exact (congrArg l h).trans hp
  · have h : mul (add one p) p = add p p := by
      funext x; simp only [mul,add,one];cases p x <;> rfl
    simp [slice,h,lin _ _]
  · intro a
    have h : add (mul p a) (mul (add one p) a) = a := by
      funext x; simp only [mul,add,one];cases p x <;> cases a x <;> rfl
    exact ((congrArg l h).symm.trans (lin _ _))

theorem necessity (u v : Q X → Bool) (hu : Char u) (hv : Char v) :
    Closed (fun a => u a ^^ v a) := by
  intro a b ha hb
  simp at ha hb
  simp [hu.2.2,hv.2.2,ha,hb]

theorem orientedUnique (u v : Q X → Bool) (hu : Char u) (hv : Char v)
    (p : Q X) (a : u p = true) (b : v p = false) :
    slice (fun q => u q ^^ v q) p = u := by
  funext q
  simp [slice,hu.2.2,hv.2.2,a,b]

theorem noDirection {Z : Type} (record : X → X → Z)
    (symm : ∀ a b, record a b = record b a) (a b : X) (ne : a ≠ b) :
    ¬ ∃ f : Z → X, f (record a b) = a ∧ f (record b a) = b := by
  rintro ⟨f,h,k⟩
  exact ne (h.symm.trans ((congrArg f (symm a b)).trans k))
#print axioms sliceMul
#print axioms character
#print axioms extract
#print axioms necessity
#print axioms orientedUnique
#print axioms noDirection

-- Finite completeness is given by an exhaustive list. No choice of endpoints.
theorem point (u : Q X → Bool) (hu : Char u)
    (xs : List X) (full : ∀ x, x ∈ xs) : ∃ x, ∀ f, u f = f x := by
  classical
  apply Classical.byContradiction
  intro bad
  have clear : ∀ ys : List X, ∃ g, u g = true ∧ ∀ x ∈ ys, g x = false := by
    intro ys
    induction ys with
    | nil => exact ⟨one,hu.1,by simp⟩
    | cons x ys ih =>
      have fail : ¬ ∀ f, u f = f x := fun h => bad ⟨x,h⟩
      obtain ⟨f,hf⟩ := Classical.not_forall.mp fail
      have pick : ∃ a, u a = true ∧ a x = false := by
        cases k : u f
        · exact ⟨add one f, by rw [hu.2.1,hu.1,k]; rfl, by
            simp only [add,one]; cases j : f x <;> simp [k,j] at hf ⊢⟩
        · exact ⟨f,k, by cases j : f x <;> simp [k,j] at hf ⊢⟩
      obtain ⟨a,ha,hx⟩ := pick
      obtain ⟨b,hb,hy⟩ := ih
      refine ⟨mul a b, by rw [hu.2.2,ha,hb]; rfl, ?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hm
      · simp [mul,hx]
      · simp [mul,hy _ hm]
  obtain ⟨g,hg,hz⟩ := clear xs
  have eq : g = add one one := by
    funext z
    simp [hz z (full z),add,one]
  rw [eq,hu.2.1,hu.1] at hg
  contradiction

theorem twoPoints (l : Q X → Bool) (lin : Linear l) (quiet : l one = false)
    (p : Q X) (hp : l p = true) (cl : Closed l)
    (xs : List X) (full : ∀ x, x ∈ xs) :
    ∃ x y, x ≠ y ∧ ∀ f, l f = (f x ^^ f y) := by
  obtain ⟨u,v,hu,hv,a,b,h⟩ := extract l lin quiet p hp cl
  obtain ⟨x,hx⟩ := point u hu xs full
  obtain ⟨y,hy⟩ := point v hv xs full
  refine ⟨x,y,?_,fun f => by rw [h,hx,hy]⟩
  rintro rfl
  rw [hx] at a
  rw [hy,a] at b
  contradiction
#print axioms point
#print axioms twoPoints
end Endpoint
