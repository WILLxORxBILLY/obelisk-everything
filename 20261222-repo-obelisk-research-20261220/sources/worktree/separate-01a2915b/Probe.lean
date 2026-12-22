import Obelisk
import Obelisk.Readings.CellTouching
open Obelisk Obelisk.ThreeOrders Obelisk.Readings.CellTouching Lean.Grind
namespace Incidence
section Geometry
variable {α Θ : Type} [CommRing α] [LE α] [LT α]
theorem encoded (a b c d : α) (θ : Θ) (h : IsCell (ofPair a b θ))
    (k : IsCell (ofPair c d θ)) :
    ShareLevel (ofPair a b θ) (ofPair c d θ) ↔ a=c ∨ b=d := by
  change ShareLevel (withDepths a b θ) (withDepths c d θ) ↔ _
  rw [ShareLevel, x_withDepths,x_withDepths,y_withDepths,y_withDepths]
  exact ⟨fun e => e.2.2,fun e => ⟨h,k,e⟩⟩
theorem triangle (p q r : Pt α Θ) (a : ShareLevel p q)
    (b : ShareLevel q r) (c : ShareLevel r p) :
    (x p = x q ∧ x q = x r) ∨ (y p = y q ∧ y q = y r) := by
  unfold ShareLevel at *
  grind
theorem bridge (p q r : Pt α Θ) (a : ShareLevel p q)
    (b : ShareLevel q r) (c : ¬ShareLevel p r) :
    (x q = x p ∧ y q = y r) ∨ (x q = x r ∧ y q = y p) := by
  unfold ShareLevel at *
  grind
end Geometry

-- The two mixed relations used in the classification.
section Powers
variable {X : Type}
def it (u : X → X) : Nat → X → X
  | 0, a => a
  | n+1, a => u (it u n a)
theorem conjugate (s t : X → X) (h : ∀ z, s (t (s z)) = t (s (t z))) (n : Nat) (z : X) :
    s (t (it s n z)) = it t n (s (t z)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [it,it,h,ih]
end Powers

section Mixed
variable {A : Type} [IntModule A]
variable (f g : A → A → A)
def l (p : A × A × A) := (f p.1 p.2.1,g p.1 p.2.1,p.2.2)
def r (p : A × A × A) := (p.1,f p.2.1 p.2.2,g p.2.1 p.2.2)
def c (p : A × A × A) := (p.1+p.1-p.2.1,p.1,p.2.2)
def d (p : A × A × A) := (p.1,p.2.1+p.2.1-p.2.2,p.2.1)
theorem identities
    (h : ∀ z, r f g (l f g (d z)) = c (r f g (l f g z)))
    (j : ∀ z, l f g (r f g (c z)) = d (l f g (r f g z))) :
    (∀ a b w, f (g a w) b = f a b) ∧
    (∀ a b w, g a (f b w) = g a w) ∧
    (∀ a b w, g (a+a-b) w = g a w + g a w - g b w) := by
  have k (a b w : A) : g a (f b w) = g a w :=
    congrArg (fun p : A × A × A => p.2.2) (j (a,b,w)) |>.symm
  refine ⟨?_,k,?_⟩
  · intro a b w
    have e : f (g a (b+b-(b+b-w))) b = f a b :=
      congrArg (fun p : A × A × A => p.2.1) (h (a,b,b+b-w))
    rwa [show b+b-(b+b-w) = w by grind] at e
  · intro a b w
    have e : g (a+a-b) (f a w) = g a (f b w) + g a (f b w) - g b w :=
      congrArg (fun p : A × A × A => p.2.1) (j (a,b,w))
    rwa [k,k] at e
end Mixed
end Incidence
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.setpoints_ofPair
#print axioms Obelisk.isCell_ofPair_iff
#print axioms Incidence.encoded
#print axioms Incidence.triangle
#print axioms Incidence.bridge
#print axioms Incidence.conjugate
#print axioms Incidence.identities

namespace Incidence
variable {A : Type} [IntModule A]
def pair (f g : A → A → A) (z : A × A) := (f z.1 z.2, g z.1 z.2)
def cross (z : A × A) := (z.1+z.1-z.2,z.1)
theorem itcomm {X : Type} (t : X → X) (n : Nat) (z : X) :
    it t n (t z) = t (it t n z) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [it,ih,it]
theorem bij {X : Type} (t : X → X) (n : Nat)
    (hi : ∀ a b, it t n a = it t n b → a = b)
    (ho : ∀ b, ∃ a, it t n a = b) (nn : n ≠ 0) :
    (∀ a b, t a = t b → a = b) ∧ (∀ b, ∃ a, t a = b) := by
  cases n with
  | zero => contradiction
  | succ n =>
    constructor
    · intro a b e
      apply hi
      rw [it,it,← itcomm t n a,← itcomm t n b,e]
    · intro b
      obtain ⟨a,h⟩ := ho b
      exact ⟨it t n a,h⟩
set_option maxHeartbeats 2000000
theorem form (f g : A → A → A) (half : ∀ a : A, ∃ x, x+x=a)
    (cancel : ∀ x y : A, x+x=y+y → x=y)
    (inj : ∀ a b, pair f g a = pair f g b → a=b)
    (onto : ∀ b, ∃ a, pair f g a = b)
    (fg : ∀ a b w, f (g a w) b = f a b)
    (gf : ∀ a b w, g a (f b w) = g a w)
    (j : ∀ a b w, g (a+a-b) w = g a w + g a w - g b w)
    (link : ∀ a b, g (a+a-b) a = f a b) :
    ∃ B : A → A, (∀ x, B (B x) = x) ∧
        ∀ a b, pair f g (a,b) = (a + B (a-b), b + B (a-b)) := by
  have mono (x y t : A) (e : g x t = g y t) : x = y := by
    have q : f x t = f y t := by rw [← fg x t t,e,fg]
    exact congrArg Prod.fst (inj (x,t) (y,t) (Prod.ext q e))
  have sur (t z : A) : ∃ x, g x t = z := by
    obtain ⟨⟨a,b⟩,h⟩ := onto (t,z)
    simp only [pair,Prod.mk.injEq] at h
    exact ⟨a,by rw [← h.1,gf,h.2]⟩
  have diag (a : A) : g a a = a := by
    have k := link a a
    rw [show a+a-a=a by grind] at k
    have q := link (g a a) a
    rw [fg,show g (g a a + g a a - a) (g a a) = g (g a a + g a a - a) a by
      rw [k,gf]] at q
    have e := mono _ _ _ (q.trans k.symm)
    apply cancel
    grind
  have refl (c x : A) : f c x = c+c-g x c := by rw [← link,j,diag]
  have shift (x z t : A) : g (x+z) t - g x t = g (t+z) t - t := by
    obtain ⟨m,hm⟩ := half (x+z+t)
    have h := j m t t
    have k := j m x t
    rw [hm,show x+z+t-t=x+z by grind,diag] at h
    rw [hm,show x+z+t-x=t+z by grind] at k
    grind
  let D := fun c z => g (c+z) c - c
  have alt (c z : A) : D c z = f c (c-z) - c := by
    unfold D
    rw [← link, show c+c-(c-z)=c+z by grind]
  have kf (c x z : A) : D (f c x) z = D x z := by
    rw [← show g (f c x + z) (f c x) - g (f c x) (f c x) = D (f c x) z by
      unfold D; rw [diag],gf,gf,shift]
  have kg (x c z : A) : D (g x c) z = D x z := by
    have e : f (g x c) (g x c) = g x c := by rw [refl,diag]; grind
    have h := shift (g x c-z) z x
    rw [show g x c-z+z=g x c by grind] at h
    rw [alt,fg,refl]
    rw [fg,refl] at e
    unfold D
    grind
  have allD (t z : A) : D t z = D 0 z := by
    obtain ⟨c,hc⟩ := half t
    obtain ⟨x,hx⟩ := sur c 0
    have e := (kf c x z).trans (kg x c z).symm
    rwa [refl,hx,hc,show t-0=t by grind] at e
  let B := D 0
  have gy (a b : A) : g a b = b + B (a-b) := by
    have e := allD b (a-b)
    change g (b+(a-b)) b - b = B (a-b) at e
    rw [show b+(a-b)=a by grind] at e
    grind
  have fx (a b : A) : f a b = a + B (a-b) := by
    rw [← link,gy,show a+a-b-a=a-b by grind]
  refine ⟨B,?_,fun a b => Prod.ext (fx a b) (gy a b)⟩
  intro x
  have w := fg x 0 0
  rw [fx (g x 0) 0,gy x 0,fx] at w
  simp only [show ∀ u : A, u-0=u by intro u; grind,show ∀ u : A, 0+u=u by intro u; grind] at w
  grind
end Incidence
#print axioms Incidence.itcomm
#print axioms Incidence.bij
#print axioms Incidence.form

namespace Incidence
variable {A : Type} [IntModule A]
def times (a : A) : Nat → A
  | 0 => 0
  | n+1 => times a n + a

set_option maxHeartbeats 1500000
theorem classify (f g : A → A → A) (half : ∀ a : A, ∃ x, x+x=a)
    (cancel : ∀ x y : A, x+x=y+y → x=y)
    (n : Nat) (nn : n ≠ 0)
    (braid : ∀ z, l f g (r f g (l f g z)) = r f g (l f g (r f g z)))
    (pow : ∀ z, it (pair f g) n z = cross z) :
    (∀ a b, pair f g (a,b) = (a + times (a-b) n, b + times (a-b) n)) ∧
    (∀ a : A, times (times a n) n = a) := by
  have left (m : Nat) (a b w : A) :
      it (l f g) m (a,b,w) = ((it (pair f g) m (a,b)).1,(it (pair f g) m (a,b)).2,w) := by
    induction m with
    | zero => rfl
    | succ m ih => simp only [it,ih,l,pair]
  have right (m : Nat) (a b w : A) :
      it (r f g) m (a,b,w) = (a,it (pair f g) m (b,w)) := by
    induction m with
    | zero => rfl
    | succ m ih => rw [it,ih,it]; rfl
  have pl (z : A × A × A) : it (l f g) n z = c z := by
    obtain ⟨a,b,w⟩ := z
    rw [left,pow]; rfl
  have pr (z : A × A × A) : it (r f g) n z = d z := by
    obtain ⟨a,b,w⟩ := z
    rw [right,pow]; rfl
  have mix := identities f g (by
    intro z
    rw [←pr,←pl,conjugate (r f g) (l f g) (fun p => (braid p).symm)]) (by
    intro z
    rw [←pl,←pr,conjugate (l f g) (r f g) braid])
  have both := bij (pair f g) n (by
    intro a b e
    rw [pow,pow] at e
    simp only [cross,Prod.mk.injEq] at e
    exact Prod.ext e.2 (by grind)) (by
    intro b
    refine ⟨(b.2,b.2+b.2-b.1),?_⟩
    rw [pow]
    exact Prod.ext (by simp only [cross]; grind) rfl) nn
  have link (a b : A) : g (a+a-b) a = f a b := by
    have h := itcomm (pair f g) n (a,b)
    rw [pow,pow] at h
    exact congrArg Prod.snd h.symm
  obtain ⟨B,inv,v⟩ := form f g half cancel both.1 both.2 mix.1 mix.2.1 mix.2.2 link
  have repeatStep (m : Nat) (a b : A) :
      it (pair f g) m (a,b) = (a + times (B (a-b)) m,b + times (B (a-b)) m) := by
    induction m with
    | zero => simp only [it,times,Prod.mk.injEq]; grind
    | succ m ih =>
      rw [it,ih,v,show a+times (B (a-b)) m - (b+times (B (a-b)) m)=a-b by grind,times]
      exact Prod.ext (by simp; grind) (by simp; grind)
  have h (x : A) : times (B x) n = x := by
    have e := repeatStep n x 0
    rw [pow,show x-0=x by grind] at e
    simp only [cross,Prod.mk.injEq] at e
    grind
  have val (x : A) : times x n = B x := by
    have e := h (B x)
    rwa [inv] at e
  exact ⟨fun a b => by rw [v,val],fun a => by rw [val a,h]⟩
end Incidence
#print axioms Incidence.classify
namespace Incidence
variable {A : Type} [IntModule A]
theorem linear (n : Nat) (a b : A) : times (a-b) n = times a n - times b n ∧
    times (a+b) n = times a n + times b n := by
  induction n with
  | zero => simp only [times]; grind
  | succ n h => simp only [times,h.1,h.2]; grind
set_option maxHeartbeats 1500000
theorem realize (n : Nat) (inv : ∀ x : A, times (times x n) n = x) :
    let f := fun a b : A => a + times (a-b) n
    let g := fun a b : A => b + times (a-b) n
    (∀ z, l f g (r f g (l f g z)) = r f g (l f g (r f g z))) ∧
    (∀ z, it (pair f g) n z = cross z) := by
  let f := fun a b : A => a + times (a-b) n
  let g := fun a b : A => b + times (a-b) n
  have add (a b : A) := (linear n a b).2
  have sub (a b : A) := (linear n a b).1
  constructor
  · intro z
    simp only [l,r,Prod.mk.injEq,add,sub,inv]
    grind
  · rintro ⟨a,b⟩
    have rep (m : Nat) :
        it (pair f g) m (a,b) = (a + times (times (a-b) n) m,b + times (times (a-b) n) m) := by
      induction m with
      | zero => simp only [it,times,Prod.mk.injEq]; grind
      | succ m ih =>
        rw [it,ih,times]
        simp only [pair,f,g,Prod.mk.injEq,add,sub]
        grind
    change it (pair f g) n (a,b) = _
    rw [rep,inv]
    simp only [cross,Prod.mk.injEq]
    grind
end Incidence
#print axioms Incidence.linear
#print axioms Incidence.realize
