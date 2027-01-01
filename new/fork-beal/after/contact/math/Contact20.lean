import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Ring.Basic

/- Report 20. All products in the algebra below are formal. No scalar field,
   inner product or normalization gate is required for the statement. -/
set_option autoImplicit false
namespace Contact20
abbrev Sites := Bool × Bool
structure Cross where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
deriving DecidableEq

def atSite (m : Cross) : Sites → Bool
  | (false, false) => m.a
  | (false, true) => m.b
  | (true, false) => m.c
  | (true, true) => m.d

def constant (s : Bool) : Cross := ⟨s,s,s,s⟩
def Same (m : Cross) (s : Bool) := ∀ i, atSite m i = s
def accept (m : Cross) : Bool :=
  (!(m.a ^^ m.b)) && (!(m.a ^^ m.c)) && (!(m.a ^^ m.d))
def reply (m : Cross) := accept m && m.a
def label (m : Cross) := if accept m then some (reply m) else none

theorem uniform_iff (m : Cross) (s : Bool) :
    Same m s ↔ m = constant s := by
  constructor
  · intro h
    have h₀ : m.a = s := h (false,false)
    have h₁ : m.b = s := h (false,true)
    have h₂ : m.c = s := h (true,false)
    have h₃ : m.d = s := h (true,true)
    cases m
    simp_all [constant]
  · rintro rfl ⟨i,j⟩
    cases i <;> cases j <;> rfl

theorem decode (m : Cross) (s : Bool) :
    label m = some s ↔ Same m s := by
  rw [uniform_iff]
  rcases m with ⟨a,b,c,d⟩
  revert a b c d s
  decide +kernel

theorem refuse (m : Cross) :
    label m = none ↔ ∃ i j, atSite m i ≠ atSite m j := by
  constructor
  · intro h
    have f : ¬ Same m m.a := by
      intro s
      rw [(decode m m.a).mpr s] at h
      contradiction
    by_cases b : m.b = m.a
    · by_cases c : m.c = m.a
      · by_cases d : m.d = m.a
        · exact (f (by rintro ⟨i,j⟩; cases i <;> cases j <;> simp [atSite,b,c,d])).elim
        · exact ⟨(true,true),(false,false),d⟩
      · exact ⟨(true,false),(false,false),c⟩
    · exact ⟨(false,true),(false,false),b⟩
  · rintro ⟨i,j,h⟩
    cases e : label m with
    | none => rfl
    | some s =>
      have g := (decode m s).mp e
      exact (h ((g i).trans (g j).symm)).elim

section Signs
variable {R : Type} [Ring R]

def flip (b : Bool) (x : R) : R := if b then -x else x

theorem compose (p q : Bool) (x : R) :
    flip p (flip q x) = flip (p ^^ q) x := by
  cases p <;> cases q <;> simp [flip]

theorem map_flip (b : Bool) (r : R →+ R) (x : R) :
    r (flip b x) = flip b (r x) := by
  cases b <;> simp [flip]

theorem signed_pair (x y : R) (p q : Bool) :
    flip p x * flip q y = flip (p ^^ q) (x*y) := by
  cases p <;> cases q <;> simp [flip]

theorem transported (x y : R) (p q m : Bool)
    (h : y*x = flip m (x*y)) :
    flip q y * flip p x = flip ((m ^^ p) ^^ q) (x*y) := by
  rw [signed_pair,h,compose]
  cases m <;> cases p <;> cases q <;> rfl

def word (x z : Bool → R) := (x false + x true) * (z false + z true)

/-- Cross commutation on the actual signed parents. -/
def Relations (m : Cross) (x z : Bool → R) :=
  ∀ i j, z j * x i = flip (atSite m (i,j)) (x i * z j)

/-- Distinct grades with unit coefficients. These are mathematical coordinates,
    not extra queries available to an agent. -/
def Axes (r : Sites → R →+ R) (x z : Bool → R) :=
  ∀ i j, r i (x j.1 * z j.2) = if i = j then 1 else 0

theorem coordinates {m : Cross} {x z : Bool → R} {r : Sites → R →+ R}
    (cross : Relations m x z) (axes : Axes r x z) (i : Sites) :
    r i (word x z) = 1 ∧ r i (word z x) = flip (atSite m i) 1 := by
  unfold Relations at cross
  have h₀ := axes i (false,false)
  have h₁ := axes i (false,true)
  have h₂ := axes i (true,false)
  have h₃ := axes i (true,true)
  dsimp only at h₀ h₁ h₂ h₃
  simp only [word,add_mul,mul_add,cross,map_add,map_flip,h₀,h₁,h₂,h₃]
  rcases i with ⟨u,v⟩
  cases u <;> cases v <;> simp [flip]

theorem contact_iff {m : Cross} {x z : Bool → R} {r : Sites → R →+ R}
    (cross : Relations m x z) (axes : Axes r x z) (sep : (1:R) ≠ -1) (s : Bool) :
    word z x = flip s (word x z) ↔ label m = some s := by
  rw [decode]
  constructor
  · intro e i
    obtain ⟨u,v⟩ := coordinates cross axes i
    rw [e,map_flip,u] at v
    cases h : atSite m i <;> cases s <;> simp_all [flip, Ne.symm sep]
  · intro h
    unfold Same at h
    unfold Relations at cross
    cases s <;> simp only [word,add_mul,mul_add,cross,h,flip] <;> simp [add_assoc,add_comm,add_left_comm]

def changed (u : Bool → Bool) (x : Bool → R) (i : Bool) := flip (u i) (x i)
def drift (m : Cross) (u v : Bool → Bool) : Cross :=
  ⟨(m.a ^^ u false) ^^ v false, (m.b ^^ u false) ^^ v true,
   (m.c ^^ u true) ^^ v false, (m.d ^^ u true) ^^ v true⟩

theorem reversed_drift {m : Cross} {x z : Bool → R}
    (cross : Relations m x z) (u v : Bool → Bool) (i j : Bool) :
    changed v z j * changed u x i = flip (atSite (drift m u v) (i,j)) (x i * z j) := by
  rw [changed,changed,transported _ _ _ _ _ (cross i j)]
  cases i <;> cases j <;> rfl

theorem branch_coeff {m : Cross} {x z : Bool → R} {r : Sites → R →+ R}
    (cross : Relations m x z) (axes : Axes r x z) (u v : Bool → Bool) (i : Sites) :
    r i (word (changed v z) (changed u x)) = flip (atSite (drift m u v) i) 1 := by
  have h₀ := axes i (false,false)
  have h₁ := axes i (false,true)
  have h₂ := axes i (true,false)
  have h₃ := axes i (true,true)
  dsimp only at h₀ h₁ h₂ h₃
  simp only [word,add_mul,mul_add,reversed_drift cross,map_add,map_flip,h₀,h₁,h₂,h₃]
  rcases i with ⟨j,k⟩
  cases j <;> cases k <;> simp [flip]

theorem drift_iff {m : Cross} {x z : Bool → R} {r : Sites → R →+ R}
    (cross : Relations m x z) (axes : Axes r x z) (sep : (1:R) ≠ -1) (s : Bool)
    (u v : Bool → Bool) :
    word (changed v z) (changed u x) = flip s (word x z) ↔ label (drift m u v) = some s := by
  rw [decode]
  constructor
  · intro e i
    have b := branch_coeff cross axes u v i
    rw [e,map_flip,(coordinates cross axes i).1] at b
    cases h : atSite (drift m u v) i <;> cases s <;> simp_all [flip, Ne.symm sep]
  · intro h
    unfold Same at h
    cases s <;> simp only [word,add_mul,mul_add,reversed_drift cross,h,flip] <;>
      simp [add_assoc,add_comm,add_left_comm]

/-- Unscaled two-sector recombination. -/
def combine (x y : R) (s : Bool) := x + flip s y

theorem sector {m : Cross} {x z : Bool → R} {r : Sites → R →+ R}
    (cross : Relations m x z) (axes : Axes r x z)
    (u v : Bool → Bool) (i : Sites) (s : Bool) :
    r i (combine (word x z) (word (changed v z) (changed u x)) s) =
      if s = atSite (drift m u v) i then (1+1 : R) else 0 := by
  rw [combine,map_add,map_flip,(coordinates cross axes i).1,branch_coeff cross axes u v]
  cases s <;> cases atSite (drift m u v) i <;> simp [flip]

theorem recombine (x y : R) (s : Bool) :
    combine x y (!s) = 0 ↔ y = flip s x := by
  cases s <;> simp [combine,flip]
  · rw [← sub_eq_add_neg,sub_eq_zero,eq_comm]
  · rw [add_eq_zero_iff_neg_eq,eq_comm]

theorem same_action (s : Bool) (a w b : R) :
    flip s a * w * flip s b = a*w*b := by
  cases s <;> simp [flip]

theorem receipt_square (x y : R) (hx : x*x=1) (hy : y*y=1) (h : y*x = -(x*y)) :
    (x+y)*(x+y) = 1+1 := by
  simp only [mul_add,add_mul,hx,hy,h]
  simp [add_left_comm,add_comm]

def Positive (x : Bool → R) :=
  x false * x false = 1 ∧ x true * x true = 1 ∧ x true * x false = -(x false * x true)

theorem return_route {x z : Bool → R} (hx : Positive x) (hz : Positive z) (w : R) :
    word z x * (word x z * w) = (w+w)+(w+w) := by
  have a := receipt_square _ _ hx.1 hx.2.1 hx.2.2
  have b := receipt_square _ _ hz.1 hz.2.1 hz.2.2
  change (z false + z true)*(x false+x true) * ((x false+x true)*(z false+z true)*w) = _
  rw [← mul_assoc ((z false + z true)*(x false+x true)),← mul_assoc _ _ (z false+z true),
      mul_assoc (z false+z true) (x false+x true),a]
  generalize z false + z true = Z at b ⊢
  simp [mul_add,add_mul,b]

def box (q : R × R) : R × R := (combine q.1 q.2 false,combine q.1 q.2 true)
def alter (s : Bool) (q : R × R) := (q.1,flip s q.2)
def project (q : R × R) := (q.1, (0:R))
def swap (s : Bool) (q : R × R) := if s then (q.2,q.1) else q

theorem recombination (s : Bool) (x y : R) :
    box (alter s (box (x,y))) = swap s (x+x,y+y) := by
  cases s <;> simp [box,alter,flip,combine,swap,add_assoc,add_left_comm]

theorem unsensed (x : R) : project (swap true (project (x,0))) = (0,0) := by rfl
theorem return_defect (x : R) :
    project (swap true (swap true (project (x,0)))) = (x,0) := by rfl

end Signs

def total (m : Cross) := m.a ^^ m.b ^^ m.c ^^ m.d
def translate (x y : Cross) : Cross :=
  ⟨x.a ^^ y.a, x.b ^^ y.b, x.c ^^ y.c, x.d ^^ y.d⟩

theorem invariant (m : Cross) (u v : Bool → Bool) : total (drift m u v) = total m := by
  unfold drift total
  rcases m with ⟨a,b,c,d⟩
  generalize u false = p; generalize u true = q
  generalize v false = r; generalize v true = s
  revert a b c d p q r s
  decide +kernel

theorem complete (m n : Cross) :
    (∃ u v : Bool → Bool, drift m u v = n) ↔ total m = total n := by
  constructor
  · rintro ⟨u,v,rfl⟩
    exact (invariant m u v).symm
  · intro h
    refine ⟨(fun i => if i then m.c ^^ n.c else m.a ^^ n.a),
      (fun j => if j then (m.a ^^ n.a) ^^ m.b ^^ n.b else false),?_⟩
    rcases m with ⟨a,b,c,d⟩
    rcases n with ⟨e,f,g,k⟩
    revert a b c d e f g k
    decide +kernel

theorem odd_refuses (m : Cross) (h : total m = true) (u v : Bool → Bool) :
    label (drift m u v) = none := by
  cases e : label (drift m u v) with
  | none => rfl
  | some b =>
    have k := (uniform_iff _ _).mp ((decode _ _).mp e)
    rw [← invariant m u v,k] at h
    cases b <;> contradiction

theorem even_all (m : Cross) (h : total m = false) (s : Option Bool) :
    ∃ u v, label (drift m u v) = s := by
  have can : ∃ n, total n = false ∧ label n = s := by
    cases s with
    | none => exact ⟨⟨true,true,false,false⟩,rfl,rfl⟩
    | some b => exact ⟨constant b, by cases b <;> rfl, by cases b <;> rfl⟩
  obtain ⟨n,p,q⟩ := can
  obtain ⟨u,v,e⟩ := (complete m n).mpr (h.trans p.symm)
  exact ⟨u,v, by rw [e,q]⟩

def XORRead {A : Type} (f : Cross → A) :=
  ∀ x y z, f x = f y → f (translate x z) = f (translate y z)

theorem total_add (x y : Cross) : total (translate x y) = (total x ^^ total y) := by
  rcases x with ⟨a,b,c,d⟩
  rcases y with ⟨e,f,g,h⟩
  revert a b c d e f g h
  decide +kernel

theorem self (x : Cross) : translate x x = constant false := by
  simp [translate,constant]

theorem cancel (x y : Cross) (h : translate x y = constant false) : x = y := by
  rcases x with ⟨a,b,c,d⟩
  rcases y with ⟨e,f,g,k⟩
  revert a b c d e f g k
  decide +kernel

/-- On a subspace of effective patterns any exact affine pre-read of the trichotomy
    must be injective. This applies to the full cube and the even fibre. -/
theorem full_panel {A : Type} (f : Cross → A) (lin : XORRead f)
    (allowed : Cross → Prop)
    (close : ∀ x y, allowed x → allowed y → allowed (translate x y))
    (good : ∀ x y, allowed x → allowed y → f x = f y → label x = label y)
    (x y : Cross) (hx : allowed x) (hy : allowed y) (e : f x = f y) : x = y := by
  have h := good _ _ (close x y hx hy) (close y y hy hy) (lin x y y e)
  rw [self] at h
  have h₀ : label (constant false) = some false := rfl
  apply cancel
  exact (uniform_iff _ _).mp ((decode _ _).mp (h.trans h₀))

def evenTriple (x : Cross) : Bool × Bool × Bool := (x.a,x.b,x.c)
def shortLabel (a b c : Bool) : Option Bool :=
  let ok := (!(a ^^ b)) && (!(a ^^ c))
  if ok then some (ok && a) else none

theorem even_read (x : Cross) (h : total x = false) : label x = shortLabel x.a x.b x.c := by
  rcases x with ⟨a,b,c,d⟩
  revert a b c d
  decide +kernel

theorem triple_xor : XORRead evenTriple := by
  intro x y z
  simp [translate,evenTriple]

theorem even_separate {A : Type} (f : Cross → A) (lin : XORRead f)
    (good : ∀ x y, total x = false → total y = false → f x = f y → label x = label y)
    (x y : Cross) (hx : total x = false) (hy : total y = false) (e : f x = f y) : x = y := by
  apply full_panel f lin (fun m => total m = false) _ good x y hx hy e
  intro p q h₁ h₂
  rw [total_add,h₁,h₂]
  rfl

theorem unanchored {A : Type} (record : Bool → A) (heard : record false = record true)
    (m : Cross) (s : Bool) (h : label m = some s) :
    ¬ ∃ d : A → Bool, ∀ e, d (record e) = reply (drift m (fun _ => e) (fun _ => false)) := by
  rintro ⟨d,ok⟩
  have f := ok false
  have t := ok true
  have k := (uniform_iff _ _).mp ((decode _ _).mp h)
  rw [heard,t,k] at f
  cases s <;> contradiction


theorem rooted_iff {A : Type} [DecidableEq A] (record : Bool → A)
    (m : Cross) (s : Bool) (h : label m = some s) :
    (∃ d : A → Bool, ∀ e, d (record e) = reply (drift m (fun _ => e) (fun _ => false))) ↔
    record false ≠ record true := by
  constructor
  · intro hd he
    exact unanchored record he m s h hd
  · intro ne
    refine ⟨fun a => if a = record false then s else !s,?_⟩
    have k := (uniform_iff _ _).mp ((decode _ _).mp h)
    rw [k]
    intro e
    cases e
    · simp only [ite_true]
      cases s <;> rfl
    · simp only [ite_eq_right (Ne.symm ne)]
      cases s <;> rfl

section Locked
variable {R : Type} [Ring R]

def send (x : Bool → R) (v : R) := (x false + x true)*v*(x false + x true)

theorem transport_mode (x : Bool → R) (hx : Positive x) (u : Bool → Bool) :
    send (changed u x) (x false) = flip (u false ^^ u true) (x true + x true) := by
  have a := hx.1
  have b := hx.2.1
  have c := hx.2.2
  have h : x true*x false*x false = x true := by rw [mul_assoc,a,mul_one]
  have h' : x true*x false*x true = -x false := by rw [c,neg_mul,mul_assoc,b,mul_one]
  unfold send changed
  cases u false <;> cases u true <;>
    simp only [Bool.false_xor,Bool.true_xor,Bool.not_false,Bool.not_true,flip,ite_true,
      Bool.false_eq_true,ite_false,add_mul,mul_add,neg_mul,mul_neg,neg_neg,a,one_mul,h,h'] <;>
    simp [add_assoc,add_left_comm,add_comm]

theorem locked (x : Bool → R) (hx : Positive x)
    (sep : x true + x true ≠ -(x true + x true)) (u : Bool → Bool) :
    (∀ v, send (changed u x) v = send x v) ↔ u false = u true := by
  constructor
  · intro h
    have k := h (x false)
    rw [transport_mode x hx] at k
    have p := transport_mode x hx (fun _ => false)
    have p' : send x (x false) = x true + x true := p
    rw [p'] at k
    cases c : u false <;> cases d : u true <;> simp_all [flip]
  · intro same v
    unfold send changed
    rw [same]
    cases u true <;> simp only [flip,ite_true,Bool.false_eq_true,ite_false,← neg_add,neg_mul,mul_neg,neg_neg]

end Locked
#print axioms uniform_iff
#print axioms decode
#print axioms refuse
#print axioms compose
#print axioms map_flip
#print axioms signed_pair
#print axioms transported
#print axioms coordinates
#print axioms contact_iff
#print axioms reversed_drift
#print axioms branch_coeff
#print axioms drift_iff
#print axioms sector
#print axioms recombine
#print axioms same_action
#print axioms receipt_square
#print axioms return_route
#print axioms recombination
#print axioms unsensed
#print axioms return_defect
#print axioms invariant
#print axioms complete
#print axioms odd_refuses
#print axioms even_all
#print axioms total_add
#print axioms self
#print axioms cancel
#print axioms full_panel
#print axioms even_read
#print axioms triple_xor
#print axioms even_separate
#print axioms unanchored
#print axioms rooted_iff
#print axioms transport_mode
#print axioms locked
end Contact20
