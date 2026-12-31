import Std
namespace Packing
-- Word coordinates have no dimension assumptions. Left and right can
-- even use different widths if they carry the same child population.
variable {A P I J K : Type}
abbrev Word (I : Type) := I → Bool
def plus (x y : Word I) : Word I := fun i => x i ^^ y i
def zero : Word I := fun _ => false

inductive Span (f : A → Word I) : Word I → Prop where
  | nil : Span f zero
  | step (a b : A) {v} : Span f v → Span f (plus (plus (f a) (f b)) v)

-- Difference maps of a pair of affine outputs.
def Linear (g : Word I → Word J) :=
  g zero = zero ∧ ∀ x y, g (plus x y) = plus (g x) (g y)

theorem sumOnto (f : A → Word J) (g : A → Word K) (p : P → Word I)
    (l : Word I → Word J) (r : Word I → Word K) (hl : Linear l) (hr : Linear r)
    (left : ∀ a b, ∃ x y, l (plus (p x) (p y)) = plus (f a) (f b) ∧
                           r (plus (p x) (p y)) = zero)
    (right : ∀ a b, ∃ x y, l (plus (p x) (p y)) = zero ∧
                            r (plus (p x) (p y)) = plus (g a) (g b))
    (u : Word J) (v : Word K) (hu : Span f u) (hv : Span g v) :
    ∃ w, Span p w ∧ l w = u ∧ r w = v := by
  have z : ∀ (m : Type) (x : Word m), plus zero x = x := by
    intros; funext i; simp [plus,zero]
  induction hu with
  | nil =>
    induction hv with
    | nil => exact ⟨zero,.nil,hl.1,hr.1⟩
    | step a b _ ih =>
      obtain ⟨x,y,hx,hy⟩ := right a b
      obtain ⟨w,hw,h1,h2⟩ := ih
      refine ⟨_,.step x y hw, ?_, ?_⟩
      · rw [hl.2,hx,z,h1]
      · rw [hr.2,hy,h2]
  | step a b _ ih =>
    obtain ⟨x,y,hx,hy⟩ := left a b
    obtain ⟨w,hw,h1,h2⟩ := ih
    refine ⟨_,.step x y hw, ?_, ?_⟩
    · rw [hl.2,hx,h1]
    · rw [hr.2,hy,z,h2]

theorem width (d : Nat → Nat) (h r : Nat) (base : r ≤ d 0)
    (arms : ∀ i, i < h → d i + d i ≤ d (i+1)) : r*2^h ≤ d h := by
  induction h with
  | zero => simpa using base
  | succ h ih =>
    have u := ih (by intro i b; exact arms i (by omega))
    have v := arms h (by omega)
    rw [Nat.pow_succ,← Nat.mul_assoc]
    omega

-- Infinite zero padding. A bounded join uses only the given lower halves.
def weave (x y : Nat → Nat) (i : Nat) := if i%2=0 then x (i/2) else y (i/2)
theorem split (x y : Nat → Nat) (i : Nat) :
    weave x y (2*i) = x i ∧ weave x y (2*i+1) = y i := by
  unfold weave
  rw [show 2*i%2=0 by omega, show (2*i+1)%2=1 by omega,
      show 2*i/2=i by omega, show (2*i+1)/2=i by omega]
  simp
theorem bound (x y : Nat → Nat) (n : Nat)
    (hx : ∀ i, n ≤ i → x i = 0) (hy : ∀ i, n ≤ i → y i = 0) :
    ∀ i, 2*n ≤ i → weave x y i = 0 := by
  intro i h
  unfold weave
  rw [hx _ (by omega),hy _ (by omega)]
  simp

#print axioms sumOnto
#print axioms width
#print axioms split
#print axioms bound
end Packing
