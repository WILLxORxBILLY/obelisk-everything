import Std
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace Live
variable {X A O R M : Type}

/-- A machine simulates an issued letter on its reached codes. -/
def Runs (t : A → X → X) (obs : X → O) (c : X → M) : Prop :=
  ∃ (step back : A → M → M) (readout : M → O),
    (∀ x, readout (c x) = obs x) ∧
    (∀ a x, step a (c x) = c (t a x)) ∧ (∀ a x, back a (c (t a x)) = c x)

def Compatible (t : A → X → X) (obs : X → O) (c : X → M) : Prop :=
  (∀ x y, c x = c y → obs x = obs y) ∧
    ∀ a x y, c (t a x) = c (t a y) ↔ c x = c y

private theorem factor (f : X → M) (g : X → O) [Nonempty O]
    (h : ∀ x y, f x = f y → g x = g y) : ∃ r : M → O, ∀ x, r (f x) = g x := by
  classical
  let r : M → O := fun m => if p : ∃ x, f x = m then g p.choose else Classical.choice (inferInstance : Nonempty O)
  refine ⟨r, fun x => ?_⟩
  have e : ∃ y, f y = f x := ⟨x, rfl⟩
  simp only [r, dite_eq_left e]
  exact h _ _ e.choose_spec

theorem executable [Nonempty M] [Nonempty O] (t : A → X → X) (obs : X → O) (c : X → M) :
    Runs t obs c ↔ Compatible t obs c := by
  constructor
  · rintro ⟨s,b,d,r,f,g⟩
    refine ⟨fun x y e => by rw [← r x, ← r y, e], fun a x y => ?_⟩
    constructor
    · intro e
      rw [← g a x, ← g a y, e]
    · intro e
      rw [← f a x, ← f a y, e]
  · rintro ⟨r,h⟩
    obtain ⟨d,hd⟩ := factor c obs r
    have f : ∀ a, ∃ s : M → M, ∀ x, s (c x) = c (t a x) :=
      fun a => factor c (fun x => c (t a x)) (fun x y => (h a x y).mpr)
    have g : ∀ a, ∃ b : M → M, ∀ x, b (c (t a x)) = c x :=
      fun a => factor (fun x => c (t a x)) c (fun x y => (h a x y).mp)
    exact ⟨fun a => (f a).choose, fun a => (g a).choose,d,hd,
      fun a => (f a).choose_spec, fun a => (g a).choose_spec⟩

def word (t : A → X → X) (x : X) (w : List A) := w.foldl (fun y a => t a y) x
def same (t : A → X → X) (obs : X → O) (x y : X) :=
  ∀ w, obs (word t x w) = obs (word t y w)

theorem lower {t : A → X → X} {o : X → O} {c : X → M} (h : Compatible t o c)
    {x y : X} (p : c x = c y) : same t o x y := by
  intro w
  induction w generalizing x y with
  | nil => exact h.1 x y p
  | cons a w ih => exact ih ((h.2 a x y).mpr p)

theorem inverse_closed (t : A → X → X) (o : X → O) (a b : A)
    (inv : ∀ x, t b (t a x) = x) (x y : X) :
    same t o (t a x) (t a y) ↔ same t o x y := by
  constructor
  · intro h w
    have e := h (b::w)
    change o (word t (t b (t a x)) w) = o (word t (t b (t a y)) w) at e
    rwa [inv, inv] at e
  · exact fun h w => h (a::w)

theorem sharp_fiber (f : R → X) (c : X → M) (live : X → A) (fix : ∀ i j, live (f i) = live (f j))
    (out : A → M → R) (decode : ∀ i, out (live (f i)) (c (f i)) = i)
    (i j : R) (tie : c (f i) = c (f j)) : i = j :=
  by calc
    i = out (live (f i)) (c (f i)) := (decode i).symm
    _ = out (live (f j)) (c (f j)) := by rw [fix i j,tie]
    _ = j := decode j

theorem no_readout (r : X → R) (o : X → O) (x y : X)
    (tie : r x = r y) (sep : o x ≠ o y) : ¬ ∃ f : R → O, ∀ z, f (r z) = o z := by
  rintro ⟨f,p⟩
  exact sep ((p x).symm.trans ((congrArg f tie).trans (p y)))

-- Check square holonomy after specializing the commuting central involutions to signs.
-- Pair (s,t) encodes s + t*xy in the algebra x²=y²=1, xy=-yx.
def b (v : Bool) : Int := if v then -1 else 1
def pair (x _y z : Bool) : Int × Int :=
  (b x*b z+1, b z-b x) -- (z+y)(x+y) with x and z on the first axis
    -- x,y,z denote signs; multiply second component by the middle sign below.
def arc (x y z : Bool) : Int × Int := ((pair x y z).1,(pair x y z).2*b y)
def mul (a c : Int × Int) : Int × Int := (a.1*c.1-a.2*c.2,a.1*c.2+a.2*c.1)
theorem square (x y z w : Bool) :
    mul (arc z w x) (arc x y z) =
    (if (x != z) = (y != w) then 4*b x*b z else 4,0) := by
  cases x <;> cases y <;> cases z <;> cases w <;> decide

def step (x : Bool × Bool) (a : Bool) : Bool × Bool :=
  (xor x.1 a, xor x.2 (x.1 && !a))
theorem involution (x : Bool × Bool) (a : Bool) : step (step x a) a = x := by
  obtain ⟨p,q⟩ := x
  cases p <;> cases q <;> cases a <;> decide
theorem order (x : Bool × Bool) :
    (step (step x true) false).2 = !(step (step x false) true).2 := by
  obtain ⟨p,q⟩ := x
  cases p <;> cases q <;> decide
theorem two_positions (x y : Bool) (h : x ≠ y) :
    (if x then (x,y) else (y,x)) = (true,false) := by
  cases x <;> cases y <;> simp_all
#print axioms executable
#print axioms lower
#print axioms inverse_closed
#print axioms sharp_fiber
#print axioms no_readout
#print axioms square
#print axioms involution
#print axioms order
#print axioms two_positions
end Live
namespace Live

-- The extension of a projected parity to a consistent parity on reached effects.
variable {S Z Y : Type}
theorem descent_iff [Nonempty Z] (project : S → Y) (value : S → Z) :
    (∃ h : Y → Z, ∀ s, h (project s) = value s) ↔
    ∀ a b, project a = project b → value a = value b := by
  constructor
  · rintro ⟨h,e⟩ a c p
    rw [← e a, ← e c, p]
  · exact factor project value

-- Two opposite equal-length four-call routes in the three-direction example.
-- At each binary character represent (even X + odd Y) by the real 2 × 2
-- reflection [[x,y],[y,-x]], omitting its common sqrt(2) denominator.
-- The two routes have vertex sign lists
-- [-1,-1,p,p,pq] and [-1,q,q,pq,pq] after the two rooted flips.
def four (a b c d e : Bool) := mul (arc c d e) (arc a b c)
theorem opposite (p q : Bool) :
    let u := four true true p p (xor p q)
    let v := four true q q (xor p q) (xor p q)
    u.1 = -v.1 ∧ u.2 = -v.2 ∧ u.1*u.1+u.2*u.2=16 := by
  cases p <;> cases q <;> decide
#print axioms descent_iff
#print axioms opposite
end Live
