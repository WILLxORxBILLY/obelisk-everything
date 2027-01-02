import Obelisk.Recovery
import Mathlib.Algebra.Group.Basic
namespace Port
-- An adjacent pair has a sum whose comparison column is the XOR.
structure Frame (V : Type) where
  b : V → V → Bool
  s : V → V → V
  sym : ∀ x y, b x y = b y x
  alt : ∀ x, b x x = false
  add : ∀ x y z, b x (s y z) = (b x y ^^ b x z)
variable {V R : Type} (F : Frame V) [Semigroup R]
local notation x " ~> " y => F.b x y = true
variable (p : V → V → R)
def Tri : Prop := ∀ x y z, (x ~> y) → (y ~> z) → (x ~> z) →
    p x y * p y z = p x z
variable (T : Tri F p)
include T
theorem via (x y z w : V) (a : x ~> y) (b : y ~> z)
    (c : x ~> w) (d : w ~> z) (e : y ~> w) :
    p x y * p y z = p x w * p w z := by
  rw [← T y w z e d b, ← mul_assoc, T x y w a e c]
theorem two (x y z w : V) (a : x ~> y) (b : y ~> z)
    (c : x ~> w) (d : w ~> z) :
    p x y * p y z = p x w * p w z := by
  cases h : F.b x z with
  | true => rw [T x y z a b h,T x w z c d h]
  | false =>
    cases k : F.b y w with
    | true => exact via F p T x y z w a b c d k
    | false =>
      let v := F.s x y
      have xv : x ~> v := by rw [show v = F.s x y from rfl,F.add,F.alt,a]; rfl
      have vz : v ~> z := by
        rw [F.sym,show v = F.s x y from rfl,F.add,F.sym z x,F.sym z y,h,b]; rfl
      have yv : y ~> v := by
        rw [show v = F.s x y from rfl,F.add,F.sym y x,a,F.alt]; rfl
      have wv : w ~> v := by
        rw [show v = F.s x y from rfl,F.add,F.sym w x,F.sym w y,c,k]; rfl
      exact (via F p T x y z v a b xv vz yv).trans (via F p T x w z v c d xv vz wv).symm
theorem absorb (x y w : V) (a : x ~> y) (c : x ~> w) :
    p x y * p y x * p x w = p x w := by
  let v := F.s x w
  have xv : x ~> v := by rw [show v = F.s x w from rfl,F.add,F.alt,c]; rfl
  have vw : v ~> w := by rw [F.sym,show v = F.s x w from rfl,F.add,F.sym w x,c,F.alt]; rfl
  have vx : v ~> x := (F.sym v x).trans xv
  rw [two F p T x y x v a ((F.sym y x).trans a) xv vx, mul_assoc,
      T v x w vx c vw,T x v w xv vw c]
theorem shorten (x y z w : V) (a : x ~> y) (b : y ~> z) (c : z ~> w)
    (h : F.b x z = false) :
    ∃ v, (x ~> v) ∧ (v ~> w) ∧ p x y * p y z * p z w = p x v * p v w := by
  cases g : F.b y w with
  | true => exact ⟨y,a,g,by rw [mul_assoc,T y z w b c g]⟩
  | false =>
    let v := F.s y z
    have xv : x ~> v := by rw [show v = F.s y z from rfl,F.add,a,h]; rfl
    have vz : v ~> z := by rw [F.sym,show v = F.s y z from rfl,F.add,F.sym z y,b,F.alt]; rfl
    have vw : v ~> w := by
      rw [F.sym,show v = F.s y z from rfl,F.add,F.sym w y,F.sym w z,g,c]; rfl
    exact ⟨v,xv,vw,by rw [two F p T x y z v a b xv vz,mul_assoc,T v z w vz c vw]⟩
-- Positive paths only. Idle updates act as identity.
inductive Walk : V → V → R → Prop
  | edge (x y) (a : F.b x y = true) : Walk x y (p x y)
  | snoc {x y r} (w : Walk x y r) (z) (a : F.b y z = true) : Walk x z (r * p y z)
def Normal (x z : V) (r : R) : Prop :=
    ((x ~> z) ∧ r = p x z) ∨
    (F.b x z = false ∧ ∃ y, (x ~> y) ∧ (y ~> z) ∧ r = p x y * p y z)
theorem normal {x z r} (u : Walk F p x z r) : Normal F p x z r := by
  induction u with
  | edge y a => exact .inl ⟨a,rfl⟩
  | @snoc y r _ z b ih =>
    rcases ih with ⟨a,rfl⟩ | ⟨h,w,a,c,rfl⟩
    · cases e : F.b x z with
      | true => exact .inl ⟨e,T x y z a b e⟩
      | false => exact .inr ⟨e,y,a,b,rfl⟩
    · obtain ⟨v,d,g,eq⟩ := shorten F p T x w y z a c b h
      cases e : F.b x z with
      | true => exact .inl ⟨e,eq.trans (T x v z d g e)⟩
      | false => exact .inr ⟨e,v,d,g,eq⟩
theorem collapse {x y r s} (u : Walk F p x y r) (v : Walk F p x y s) : r = s := by
  rcases normal F p T u with ⟨a,rfl⟩ | ⟨a,z,b,c,rfl⟩ <;>
    rcases normal F p T v with ⟨d,rfl⟩ | ⟨d,w,e,f,rfl⟩
  · rfl
  · simp [a] at d
  · simp [a] at d
  · exact two F p T x z y w b c e f
theorem idempotent {x r} (u : Walk F p x x r) : r * r = r := by
  obtain ⟨a,z,b,c,rfl⟩ := (normal F p T u).resolve_left (by simp [F.alt])
  rw [← mul_assoc,absorb F p T x z z b b]
#print axioms collapse
#print axioms idempotent
end Port
namespace Native
open Port
variable {V R : Type} [AddCommGroup V] [Monoid R]
variable (F : Frame V) (p : V → V → R)
def turn (a x : V) := if F.b x a then x+a else x
def update (a x : V) : R := if F.b x a then p x (x+a) else 1
def F19 : Prop := ∀ a b x,
    update F p a x * update F p b (turn F a x) =
    update F p b x * update F p (turn F b a) (turn F b x)
variable (sum : ∀ x y, F.s x y = x+y) (self : ∀ x : V, x+x=0)
include sum self
theorem triangle (h : F19 F p) : Tri F p := by
  intro x y z a b c
  have lin (u v w : V) : F.b u (v+w) = (F.b u v ^^ F.b u w) := by
    rw [← sum,F.add]
  have d : F.b x (x+y) = true := by rw [lin,F.alt,a]; rfl
  have e : F.b y (y+z) = true := by rw [lin,F.alt,b]; rfl
  have f : F.b x (y+z) = false := by rw [lin,a,c]; rfl
  have g : F.b (x+y) (y+z) = true := by
    rw [F.sym,lin,F.sym _ x,F.sym _ y,f,e]; rfl
  have j : F.b x (x+z) = true := by rw [lin,F.alt,c]; rfl
  have red (u v : V) : u+(u+v)=v := by rw [← add_assoc,self,zero_add]
  have join : x+y+(y+z)=x+z := by rw [add_assoc,red]
  have m := h (x+y) (y+z) x
  simp only [update,turn,d,e,f,g,j,red,join,ite_true,Bool.false_eq_true,ite_false,one_mul] at m
  exact m
theorem same {x y r s} (h : F19 F p) (a : Walk F p x y r) (b : Walk F p x y s) : r=s :=
  collapse F p (triangle F p sum self h) a b
theorem once {x r} (h : F19 F p) (a : Walk F p x x r) : r*r=r :=
  idempotent F p (triangle F p sum self h) a
omit sum self in
theorem mark : ∀ u v w : Bool, (u || (v ^^ (u && w))) = (v || (u ^^ (v && w))) := by decide
omit sum self in
theorem repair {Y : Type} (f : Bool → Y) :
    (∃ d : {y // ∃ b, ((),f b) = y} → Bool, ∀ b, d ⟨((),f b),b,rfl⟩ = b) ↔
    f false ≠ f true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun b => ((),f b)) (fun b => b)]
  constructor
  · intro h e; exact Bool.false_ne_true (h false true (by simp [e]))
  · intro h x y; cases x <;> cases y <;> simp [h,Ne.symm h]
#print axioms triangle
#print axioms same
#print axioms once
#print axioms mark
#print axioms repair
end Native
namespace Native
open Port
variable {V R : Type} [AddCommGroup V] [Monoid R] (F : Frame V) (p : V → V → R)
def fired : List V → V → Bool
  | [],_ => false
  | a::w,x => F.b x a || fired w (turn F a x)
def finish : List V → V → V
  | [],x => x
  | a::w,x => finish w (turn F a x)
def effect : List V → V → R
  | [],_ => 1
  | a::w,x => update F p a x * effect w (turn F a x)
theorem first (w : List V) (x : V) : fired F w x = w.any (F.b x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    cases h : F.b x a <;> simp [fired,h,turn,ih]
omit [AddCommGroup V] in
theorem prepend {y z : V} {r : R} (w : Walk F p y z r) (x : V)
    (a : F.b x y = true) : Walk F p x z (p x y * r) := by
  induction w with
  | edge z b => exact .snoc (.edge x y a) z b
  | snoc _ z b ih => rw [← mul_assoc]; exact .snoc ih z b
variable (sum : ∀ x y, F.s x y = x+y)
include sum
theorem splitWord (w : List V) (x : V) :
    if fired F w x then Walk F p x (finish F w x) (effect F p w x)
    else finish F w x = x ∧ effect F p w x = 1 := by
  induction w generalizing x with
  | nil => simp [fired,finish,effect]
  | cons a w ih =>
    cases h : F.b x a with
    | false => simpa [fired,finish,effect,update,h,turn] using ih x
    | true =>
      have e : F.b x (x+a) = true := by rw [← sum,F.add,F.alt,h]; rfl
      simp only [fired,finish,effect,update,h,turn,ite_true,Bool.true_or]
      have m := ih (x+a)
      split at m
      · exact prepend F p m x e
      · rw [m.1,m.2,mul_one]; exact .edge x _ e
variable (self : ∀ x : V, x+x=0)
include self
theorem complete (h : F19 F p) (x : V) (u v : List V)
    (a : finish F u x = finish F v x) (b : fired F u x = fired F v x) :
    effect F p u x = effect F p v x := by
  have i := splitWord F p sum u x
  have j := splitWord F p sum v x
  rw [a,b] at i
  cases k : fired F v x <;> simp only [k,Bool.false_eq_true,ite_false,ite_true] at i j
  · exact i.2.trans j.2.symm
  · exact same F p sum self h i j
omit self in
theorem crosses (a b x : V) :
    fired F [a,b] x = fired F [b,turn F b a] x := by
  rw [first,first]
  unfold turn
  split
  · simp only [List.any_cons,List.any_nil,Bool.or_false,← sum,F.add]
    cases F.b x a <;> cases F.b x b <;> rfl
  · simp [Bool.or_comm]
#print axioms complete
#print axioms first
#print axioms crosses
end Native
namespace Memory
theorem loss {X : Type} (q : X → X) (idem : ∀ x, q (q x) = q x)
    (x : X) (mark : x ≠ q x) : ¬ Function.Injective q := by
  intro h
  exact mark (h (idem x)).symm
-- Squared overlap, or any invariant relation zero between blank and marked.
theorem orbit {X : Type} (U : X → X) (orth : X → X → Prop)
    (iso : ∀ a b, orth a b → orth (U a) (U b)) (x : X)
    (n : ℕ) (seen : ∀ k, 0 < k → k ≤ n → orth x (U^[k] x)) :
    ∀ i j : ℕ, i < j → j ≤ n → orth (U^[i] x) (U^[j] x) := by
  intro i
  induction i with
  | zero => exact fun j h k => seen j h k
  | succ i ih =>
    intro j h k
    cases j with
    | zero => omega
    | succ j =>
      rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
      exact iso _ _ (ih j (by omega) (by omega))
#print axioms loss
#print axioms orbit
end Memory
namespace Queries
-- An all-positive record and an alternative for each single missing response.
theorem necessary {X : Type} (tests : X → Prop) (x : X)
    (alt : X → Bool) (off : ∀ y, y ≠ x → alt y = true) (atx : alt x = false)
    (valid : (∀ y, tests y → alt y = true) → alt = (fun _ => true)) :
    tests x := by
  by_contra h
  have e := valid (by
    intro y hy
    exact off y (by intro eq; exact h (eq ▸ hy)))
  have c := congrFun e x
  rw [atx] at c
  contradiction
#print axioms necessary
theorem readOff {W X Y : Type} (view : W → X → Bool) (record : W → Y)
    (sep : Function.Injective view) :
    (∃ d : {y // ∃ x, record x = y} → (X → Bool), ∀ w, d ⟨record w,w,rfl⟩ = view w) ↔
      Function.Injective record := by
  rw [Obelisk.recovery_iff_constant_on_fibres record view]
  exact ⟨fun h _ _ e => sep (h _ _ e), fun h _ _ e => congrArg view (h e)⟩
#print axioms readOff
end Queries
namespace Stable
-- Positive transports compose by endpoints. No cancellation is assumed.
theorem fibres {X Y : Type} (f : X → Y) (g : Y → X)
    (triangle : ∀ x, f (g (f x)) = f x) (x y : X) :
    f x = f y ↔ g (f x) = g (f y) := by
  constructor
  · exact congrArg g
  · intro h
    exact (triangle x).symm.trans ((congrArg f h).trans (triangle y))
theorem reversible {V G : Type} [Group G] (F : Port.Frame V) (p : V → V → G)
    (h : Port.Tri F p) {x r} (a : Port.Walk F p x x r) : r = 1 := by
  exact mul_left_cancel ((Port.idempotent F p h a).trans (mul_one r).symm)
#print axioms fibres
#print axioms reversible
end Stable
