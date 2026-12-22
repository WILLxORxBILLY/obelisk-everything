import Extension
set_option autoImplicit false
namespace Otherness.Population
open Otherness.Info Otherness.Return
variable {X Y : Type}

theorem forcedValue (a b c : F) (ab : a = b) (bc : b = c) (rel : a+b = c) :
    a = 0 := by
  rw [← bc, ← ab] at rel
  exact add_eq_right.mp rel

theorem noInvariantLabel (S : X → X → X) (f : X → F)
    (tri : ∀ x, ∃ y z, S z x = y ∧ S x y = z ∧ f x + f y = f z)
    (inv : ∀ z x, f (S z x) = f x) (x : X) : f x = 0 := by
  obtain ⟨y,z,h,k,r⟩ := tri x
  exact forcedValue _ _ _ (h ▸ (inv z x).symm : f x = f y)
    (k ▸ (inv x y).symm : f y = f z) r

theorem hiddenClass (w : X → Y) (r : X → X) (a : X)
    (same : w (r a) = w a) (moved : r a ≠ a) : ¬ Rec w id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => moved (h _ _ same)

theorem oneBitRepair (w : X → Y) (r : X → X)
    (pair : ∀ a b, w a = w b → a = b ∨ r a = b)
    (same : ∀ a, w (r a) = w a) (moved : ∀ a, r a ≠ a)
    {Z : Type} (t : X → Z) :
    Rec (fun a => (w a,t a)) id ↔ ∀ a, t (r a) ≠ t a := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a e
    exact moved a (h _ _ (Prod.ext (same a) e))
  intro h a b e
  rcases pair a b (congrArg Prod.fst e) with k|k
  · exact k
  · subst b
    exact (h a (congrArg Prod.snd e.symm)).elim

section
variable {G A : Type} [Group G] [Group A]
theorem sectionLaw (p : G →* A) (grade : G →* Multiplicative F)
    (lift : A → G) (right : ∀ a, p (lift a) = a)
    (even : ∀ a, grade (lift a) = 1)
    (detect : ∀ g, p g = 1 → grade g = 1 → g = 1) (a b : A) :
    lift (a*b) = lift a * lift b := by
  apply inv_mul_eq_one.mp
  apply detect
  · rw [map_mul, map_inv, map_mul, right, right, right, inv_mul_cancel]
  · rw [map_mul, map_inv, map_mul, even, even, even, inv_one, one_mul, one_mul]
end

theorem gradeRecovery {G A : Type} [Group G] [Group A]
    (p : G →* A) (grade : G →* Multiplicative F)
    (detect : ∀ g, p g = 1 → grade g = 1 → g = 1) :
    Rec (fun g => (p g,grade g)) id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro a b h
  change a = b
  apply inv_mul_eq_one.mp
  apply detect
  · rw [map_mul,map_inv,show p a = p b from congrArg Prod.fst h,inv_mul_cancel]
  · rw [map_mul,map_inv,show grade a = grade b from congrArg Prod.snd h,inv_mul_cancel]

-- Seven nonzero points of an isotropic binary three-space.
-- For the three old coordinates, sum the four coefficients containing that coordinate.
-- The radical coefficient is the sum of all seven.
theorem flat (a b c t : F) :
    (a+t)+(a+b+t)+(a+c+t)+(a+b+c+t) = 0 ∧
    (b+t)+(a+b+t)+(b+c+t)+(a+b+c+t) = 0 ∧
    (c+t)+(a+c+t)+(b+c+t)+(a+b+c+t) = 0 ∧
    (a+t)+(b+t)+(c+t)+(a+b+t)+(a+c+t)+(b+c+t)+(a+b+c+t) = t := by
  revert a b c t
  decide +kernel

theorem oddCorrection (t : F) :
    t+t+t+t+t+t+t+t = 0 := by
  revert t
  decide +kernel

theorem forcedCorrection (t : F) :
    1+t+t+t+t+t+t+t = 0 ↔ t = 1 := by
  revert t
  decide +kernel

theorem edgeTwist (a b : F) : (a+b)+(a+b) = 0 := by
  revert a b
  decide +kernel

theorem noGeneration {V : Type} [AddCommGroup V] [Module F V]
    (p : V →ₗ[F] F) (x y : V) (hx : p x = 0) (hy : p y = 0) : p (x+y) = 0 := by
  rw [map_add,hx,hy,add_zero]

-- Four coefficients in a mutually orthogonal span of the three axes and r.
-- The four dual readings stay fixed throughout these commuting transvections.
abbrev Point := Bool × Bool × Bool × Bool
def shift (p q : Point) : Point :=
  (p.1 ^^ q.1,p.2.1 ^^ q.2.1,p.2.2.1 ^^ q.2.2.1,p.2.2.2 ^^ q.2.2.2)
def z : Point := (false,false,false,false)
def rad : Point := (false,false,false,true)
def seven : List Point :=
  [(true,false,false,true),(false,true,false,true),(true,true,false,true),
   (false,false,true,true),(true,false,true,true),(false,true,true,true),
   (true,true,true,true)]
def eval (d v : Point) : Bool :=
  (d.1 && v.1) ^^ (d.2.1 && v.2.1) ^^ (d.2.2.1 && v.2.2.1) ^^ (d.2.2.2 && v.2.2.2)
def delta (correct : Bool) (d : Point) : Point :=
  seven.foldl (fun p v =>
    let t := if eval d v then shift p v else p
    if correct && d.2.2.2 then shift t rad else t) z
set_option maxHeartbeats 4000000 in
theorem sevenAction : ∀ d : Point,
    delta false d = (if d.2.2.2 then rad else z) ∧ delta true d = z := by
  decide +kernel

theorem sevenObstruction : ¬ Rec (fun b : Bool => if b then delta false z else z)
    (fun b => if b then delta false rad else z) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : delta false rad ≠ z) (h true false (by decide))

theorem sevenRepair {T : Type} (f : Bool → T) :
    Rec (fun b => (if b then delta false z else z,f b))
      (fun b => if b then delta false rad else z) ↔ f true ≠ f false := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : delta false rad ≠ z) (h true false (Prod.ext (by change delta false z = z; decide) e))
  intro h a b e
  have k : f a = f b := congrArg Prod.snd e
  cases a <;> cases b <;> first | rfl | exact (h k).elim | exact (h k.symm).elim

-- An anisotropic axis in the moving image forces its preimage to pair to one.
theorem anisotropicPreimage {V : Type} [AddCommGroup V] (Q : V → F) (B : V → V → F)
    (polar : ∀ x y, Q (x+y) = Q x + Q y + B x y)
    (x v : V) (iso : Q (x+v) = Q x) (axis : Q v = 1) : B x v = 1 := by
  rw [polar,axis,add_assoc] at iso
  have t := add_eq_left.mp iso
  have u : ∀ a : F, 1+a = 0 → a = 1 := by decide +kernel
  exact u _ t

-- A sequence of positive triangles based at a transversal.
inductive Walk {V : Type} [AddCommGroup V] (P : V → V → Prop) : V → List V → V → Prop
  | nil (v : V) : Walk P v [] v
  | step {v x w : V} {xs : List V} : P v x → Walk P (v+x) xs w → Walk P v (x::xs) w

theorem telescope {V G : Type} [AddCommGroup V] [AddCommGroup G]
    {P : V → V → Prop} (f : V → G) (add : ∀ a b, P a b → f (a+b) = f a + f b)
    {v w : V} {xs : List V} (path : Walk P v xs w) : f w = f v + (xs.map f).sum := by
  induction path with
  | nil => simp
  | step pos _ ih => rw [ih, add _ _ pos, List.map_cons,List.sum_cons,add_assoc]

theorem matchingKilled {V G : Type} [AddCommGroup V] [AddCommGroup G]
    {P : V → V → Prop} (f : V → G) (add : ∀ a b, P a b → f (a+b) = f a + f b)
    {v : V} {xs : List V} (path : Walk P v xs v) : (xs.map f).sum = 0 :=
  add_eq_left.mp (telescope f add path).symm

theorem noFaithfulInclusion {G H : Type} [AddCommGroup G] [AddCommGroup H]
    (i : G →+ H) (r : G) (hr : r ≠ 0) (k : i r = 0) : ¬ Rec i id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact hr (h r 0 (k.trans (map_zero i).symm))
end Otherness.Population
