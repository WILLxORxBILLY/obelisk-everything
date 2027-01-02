import Std
namespace LocalCut

-- A local precondition on a cut common to histories cannot rule out a stopped realization.
variable {C W O : Type}
theorem stop (cut : W → C) (paid : W → Prop)
    (halt : ∀ c, ∃ w, cut w = c ∧ ¬ paid w)
    (P : C → Prop) (h : ∀ w, P (cut w) → paid w) : ∀ c, ¬ P c := by
  intro c hc
  obtain ⟨w, e, n⟩ := halt c
  exact n (h w (e.symm ▸ hc))

-- U is the relation for *one visible change* via any unpaid internal path.
variable (U : W → O → W → Prop)
def step (S : W → Prop) (a : O) (t : W) := ∃ s, S s ∧ U s a t
def run (S : W → Prop) : List O → W → Prop
  | [] => S
  | a :: l => run (step U S a) l
inductive Path : W → List O → W → Prop
  | nil (x) : Path x [] x
  | cons {x y z a l} : U x a y → Path y l z → Path x (a :: l) z

theorem residual (S : W → Prop) (l : List O) (t : W) :
    run U S l t ↔ ∃ s, S s ∧ Path U s l t := by
  induction l generalizing S with
  | nil =>
    constructor
    · exact fun h => ⟨t,h,.nil _⟩
    · rintro ⟨_,h,p⟩
      cases p
      exact h
  | cons a l ih =>
    rw [run,ih]
    constructor
    · rintro ⟨y,⟨x,h,e⟩,p⟩
      exact ⟨x,h,.cons e p⟩
    · rintro ⟨x,h,p⟩
      cases p with
      | cons e q => exact ⟨_,⟨x,h,e⟩,q⟩

theorem weakest (S : W → Prop) (P : List O → Prop) :
    (∀ x l y, S x → Path U x l y → ¬ P l) ↔
    (∀ l, P l → ∀ y, ¬ run U S l y) := by
  constructor
  · intro h l pl y r
    obtain ⟨s,g,p⟩ := (residual U S l y).mp r
    exact h s l y g p pl
  · exact fun h x l y sx p q => h l q y ((residual U S l y).mpr ⟨x,sx,p⟩)

-- Exact path-difference criterion for a residue. Potential supplied by tree paths.
variable {D : Type}
theorem integrate (e : D → D → Int → Prop) (m : Int) (tree : D → Int)
    (p : ∀ f : D → Int, (∀ x y w, e x y w → m ∣ f y - f x - w) →
      ∀ x y w, e x y w → m ∣ (tree y - tree x) - (f y - f x)) :
    (∃ f : D → Int, ∀ x y w, e x y w → m ∣ f y - f x - w) ↔
      ∀ x y w, e x y w → m ∣ tree y - tree x - w := by
  constructor
  · rintro ⟨f,h⟩ x y w a
    have z := Int.dvd_add (p f h x y w a) (h x y w a)
    have r : tree y - tree x - (f y - f x) + (f y - f x - w) = tree y - tree x - w := by omega
    rw [r] at z
    exact z
  · exact fun h => ⟨tree,h⟩

-- Displacement of a walk and why the tree hypothesis holds.
inductive Walk (e : D → D → Int → Prop) : D → D → Int → Prop
  | nil (x) : Walk e x x 0
  | edge {x y w} : e x y w → Walk e x y w
  | rev {x y w} : Walk e x y w → Walk e y x (-w)
  | cat {x y z w v} : Walk e x y w → Walk e y z v → Walk e x z (w+v)
theorem telescope {e : D → D → Int → Prop} (m : Int) (f : D → Int)
    (h : ∀ x y w, e x y w → m ∣ f y - f x - w)
    {x y w} (p : Walk e x y w) : m ∣ f y - f x - w := by
  induction p with
  | nil => simp [Int.dvd_zero]
  | edge a => exact h _ _ _ a
  | @rev x y w _ ih =>
    rw [show f x - f y - -w = -(f y - f x - w) by omega]
    exact Int.dvd_neg.mpr ih
  | @cat x y z w v _ _ ih jh =>
    rw [show f z - f x - (w+v) = (f y - f x - w) + (f z - f y - v) by omega]
    exact Int.dvd_add ih jh

theorem exactLaw (e : D → D → Int → Prop) (m : Int) (tree : D → Int)
    (paths : ∀ x y w, e x y w → Walk e x y (tree y - tree x)) :
    (∃ f : D → Int, ∀ x y w, e x y w → m ∣ f y - f x - w) ↔
      ∀ x y w, e x y w → m ∣ tree y - tree x - w := by
  apply integrate
  intro f h x y w a
  rw [show tree y - tree x - (f y - f x) = -(f y - f x - (tree y - tree x)) by omega]
  exact Int.dvd_neg.mpr (telescope m f h (paths x y w a))

-- The generated K4 uses a positive pair g,h and a positive pair j,k.
variable {V : Type} (plus : V → V → V) (b : V → V → Bool)
  (sym : ∀ x y, b x y = b y x) (alt : ∀ x, b x x = false)
  (lin : ∀ x y z, b x (plus y z) = (b x y ^^ b x z))
include sym alt lin in
theorem star (x a v t : V) (xa : b x a = true) (xv : b x v = true)
    (av : b a v = false) (ta : b t a = true) (tv : b t v = false) (xt : b x t = true) :
    let h := plus t a
    let j := plus x t
    let k := plus j v
    b t h = true ∧ b t j = true ∧ b t k = true ∧
    b h j = true ∧ b h k = true ∧ b j k = true := by
  have tx := (sym t x).trans xt
  have ax := (sym a x).trans xa
  have at' := (sym a t).trans ta
  have L (u w y : V) : b (plus u w) y = (b u y ^^ b w y) := by
    rw [sym, lin, sym y u, sym y w]
  dsimp
  simp only [lin,L,xa,xv,av,ta,tv,xt,tx,ax,at',alt]
  decide

include lin in
theorem toggle (t x y z : V)
    (h : b t (plus x z) = true) :
    b t (plus x y) = !(b t (plus y z)) := by
  rw [lin] at h
  rw [lin,lin]
  revert h
  cases b t x <;> cases b t y <;> cases b t z <;> decide

#print axioms stop
#print axioms residual
#print axioms weakest
#print axioms exactLaw
#print axioms star
#print axioms toggle
end LocalCut
