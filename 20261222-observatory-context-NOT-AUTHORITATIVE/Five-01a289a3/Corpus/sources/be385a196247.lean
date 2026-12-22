import Chronology

/-! A field supplies one binary reading of each visible value. Arbitrary
truth tables are allowed. The middle input is read by the second field. -/
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace TwistStudy.Context
open Circuit Circuit.Routes
set_option maxHeartbeats 15000000

def visible (g : G) : V := ⟨g.val%4, by omega⟩
abbrev Port := V → Bool
def Complete (X Y : Port) :=
  ∀ p q, X p = X q → Y p = Y q → p = q
def Origin (X : Port) : Port := fun p => X p ^^ X 0

theorem recode (X Y : Port) (hc : Complete X Y) : Complete (Origin X) (Origin Y) := by
  have inj : ∀ x y z : Bool, (x ^^ z) = (y ^^ z) → x = y := by decide
  exact fun p q hx hy => hc p q (inj _ _ _ hx) (inj _ _ _ hy)

def readV (i : I) (p : V) := sensor i ⟨p.val,by omega⟩

theorem balanced (X Y : Port) (hc : Complete X Y) (hz : X 0 = false) :
    ∃ i, ∀ g, X (visible g) = sensor i g := by
  have eqs : ∀ p q, p ≠ q → X p ≠ X q ∨ Y p ≠ Y q := by
    intro p q ne
    exact Classical.or_iff_not_imp_left.mpr fun h k => ne (hc p q (Classical.not_not.mp h) k)
  have h := eqs 0 1 (by decide)
  have h' := eqs 0 2 (by decide)
  have h'' := eqs 0 3 (by decide)
  have k := eqs 1 2 (by decide)
  have k' := eqs 1 3 (by decide)
  have k'' := eqs 2 3 (by decide)
  have poss :
      (X 1 = false ∧ X 2 = true ∧ X 3 = true) ∨
      (X 1 = true ∧ X 2 = false ∧ X 3 = true) ∨
      (X 1 = true ∧ X 2 = true ∧ X 3 = false) := by
    have e : ∀ a b c d w x y z : Bool, a = false →
        (a ≠ b ∨ w ≠ x) → (a ≠ c ∨ w ≠ y) → (a ≠ d ∨ w ≠ z) →
        (b ≠ c ∨ x ≠ y) → (b ≠ d ∨ x ≠ z) → (c ≠ d ∨ y ≠ z) →
        (b = false ∧ c = true ∧ d = true) ∨ (b = true ∧ c = false ∧ d = true) ∨
        (b = true ∧ c = true ∧ d = false) := by decide +kernel
    exact e _ _ _ _ _ _ _ _ hz h h' h'' k k' k''
  have cover : ∀ p : V, p = 0 ∨ p = 1 ∨ p = 2 ∨ p = 3 := by decide
  have agree : ∀ i g, readV i (visible g) = sensor i g := by decide +kernel
  have hX : ∃ i, X = readV i := by
    rcases poss with h1|h1|h1
    · refine ⟨0, ?_⟩
      funext p; rcases cover p with rfl|rfl|rfl|rfl <;> simp only [hz,h1.1,h1.2.1,h1.2.2] <;> rfl
    · refine ⟨1, ?_⟩
      funext p; rcases cover p with rfl|rfl|rfl|rfl <;> simp only [hz,h1.1,h1.2.1,h1.2.2] <;> rfl
    · refine ⟨2, ?_⟩
      funext p; rcases cover p with rfl|rfl|rfl|rfl <;> simp only [hz,h1.1,h1.2.1,h1.2.2] <;> rfl
  obtain ⟨i,rfl⟩ := hX
  exact ⟨i,agree i⟩

theorem ports (X Y : Port) (hc : Complete X Y) :
    ∃ i j, i ≠ j ∧ (∀ g, Origin X (visible g) = sensor i g) ∧
      (∀ g, Origin Y (visible g) = sensor j g) := by
  have h := recode X Y hc
  obtain ⟨i,hi⟩ := balanced (Origin X) (Origin Y) h (by simp [Origin])
  obtain ⟨j,hj⟩ := balanced (Origin Y) (Origin X)
    (fun p q a b => h p q b a) (by simp [Origin])
  refine ⟨i,j,(faithful_iff i j).mp ?_,hi,hj⟩
  intro p q hp hq
  rw [← hi,← hi] at hp
  rw [← hj,← hj] at hq
  exact congrArg Fin.val (h _ _ hp hq)

abbrev Rule := Bool → Bool → Bool → Bool
def Depends (f : Rule) := ∃ x z, f x false z ≠ f x true z
def readThree (X Y : Port) (f : Rule) : Triple := fun p q r =>
  f (X (visible p)) (Y (visible q)) (Y (visible r))
def sampled (i j : I) (f : Rule) : Triple := fun p q r => f (sensor i p) (sensor j q) (sensor j r)

def shifted (X Y : Port) (f : Rule) : Rule :=
  fun x y z => f (x ^^ X 0) (y ^^ Y 0) (z ^^ Y 0)

theorem shift_dep (X Y : Port) (f : Rule) : Depends (shifted X Y f) ↔ Depends f := by
  have h (u : Bool) (g : Bool → Bool) : g (false ^^ u) ≠ g (true ^^ u) ↔ g false ≠ g true := by
    cases u <;> simp [ne_comm]
  constructor
  · rintro ⟨x,z,e⟩
    exact ⟨_,_, (h (Y 0) (fun y => f (x ^^ X 0) y (z ^^ Y 0))).mp e⟩
  · rintro ⟨x,z,e⟩
    refine ⟨x ^^ X 0,z ^^ Y 0,?_⟩
    simp only [shifted,Bool.xor_assoc,Bool.xor_self,Bool.xor_false]
    exact (h _ (fun y => f x y z)).mpr e

-- A section choosing a visible history with any desired pair of readings.
theorem onto : ∀ i j : I, i ≠ j → ∀ x y : Bool,
    ∃ g : G, sensor i g = x ∧ sensor j g = y := by decide +kernel

def Law (f : Rule) := ∀ x a y b c : Bool,
  (f a b c ^^ f (x ^^ a) b c ^^ f x (y ^^ b) c ^^ f x y (b ^^ c) ^^ f x y b) = false

theorem local_equation (i j : I) (hne : i ≠ j) (f : Rule) :
    Closed (sampled i j f) ↔ Law f := by
  constructor
  · intro h x a y b c
    obtain ⟨p,hp,_⟩ := onto i j hne x false
    obtain ⟨q,hq,hq'⟩ := onto i j hne a y
    obtain ⟨r,_,hr⟩ := onto i j hne false b
    obtain ⟨s,_,hs⟩ := onto i j hne false c
    simpa only [sampled,sensor_hom,hp,hq,hq',hr,hs] using h p q r s
  · intro h p q r s
    simp only [sampled,sensor_hom]
    exact h _ _ _ _ _

-- The eight entries are independent before imposing endpoint consistency.
def truth (a b c d e f g h : Bool) : Rule := fun x y z =>
  if x then (if y then (if z then h else g) else (if z then f else e))
  else (if y then (if z then d else c) else (if z then b else a))
def form (a b c : Bool) : Rule := fun x y z =>
  (a && x) ^^ (b && z) ^^ (c && x && y && z)

theorem normal_form (f : Rule) :
    Law f ↔ ∃ a b c : Bool, f = form a b c := by
  have all : ∀ a b c d e f g h : Bool,
      (∀ x u y v z : Bool,
        let t := truth a b c d e f g h
        (t u v z ^^ t (x ^^ u) v z ^^ t x (y ^^ v) z ^^ t x y (v ^^ z) ^^ t x y v) = false)
      ↔ ∃ i j k : Bool, ∀ x y z : Bool, truth a b c d e f g h x y z = form i j k x y z := by
    decide +kernel
  have e : f = truth (f false false false) (f false false true) (f false true false)
      (f false true true) (f true false false) (f true false true) (f true true false)
      (f true true true) := by
    funext x y z; cases x <;> cases y <;> cases z <;> rfl
  rw [e]
  simp only [Law, funext_iff]
  exact all _ _ _ _ _ _ _ _

theorem middle (u v w : Bool) : Depends (form u v w) ↔ w = true := by
  unfold Depends
  exact (by decide : ∀ u v w, (∃ x z, form u v w x false z ≠ form u v w x true z) ↔ w = true) _ _ _

#print axioms ports
#print axioms shift_dep
#print axioms local_equation
#print axioms normal_form
#print axioms middle
end TwistStudy.Context
