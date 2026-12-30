import Std
import Peer

/- Given the recovering law of Reports 12–13, represent a term by its
   original label mask. This theorem does not grant any operation. -/
namespace Descent
set_option autoImplicit false
variable {I : Type}
abbrev Bits (I : Type) := I → Bool
def add (a b : Bits I) : Bits I := fun i => xor (a i) (b i)
infixl:62 " ⊞ " => add
def nul : Bits I := fun _ => false

theorem rt (a b : Bits I) : a ⊞ (a ⊞ b) = b := by
  funext i
  simp [add]

theorem trans (a d b : Bits I) : (a ⊞ d) ⊞ (a ⊞ b) = b ⊞ d := by
  funext i
  exact (show ∀ x y z : Bool, xor (xor x y) (xor x z) = xor z y by decide) (a i) (d i) (b i)

theorem inv (a b d : Bits I) : a ⊞ (b ⊞ d) = (a ⊞ b) ⊞ d := by
  funext i
  exact (show ∀ x y z : Bool, xor x (xor y z) = xor (xor x y) z by decide) (a i) (b i) (d i)

/-- A connected component of active rows. The closure rule is only
for positive products and only on the supplied fibres. -/
structure Grid (I : Type) where
  F : Bits I → Bits I → Prop
  hit : Bits I → Bits I → Prop
  tri : ∀ {q r}, hit q r → hit q (q ⊞ r)
  combine : ∀ {q r a b}, hit q r → F q a → F r b → F (q ⊞ r) (a ⊞ b)
  inhabited : ∀ {q r}, hit q r → ∃ a, F q a
  live : ∀ {q a}, F q a → ∃ r b, hit q r ∧ F r b
  back : ∀ {q r}, hit q r → hit r q
  connected : ∀ (P : Bits I → Prop), (∀ q r, hit q r → P q → P r) →
    ∀ q r a b, F q a → F r b → P q → P r

variable (G : Grid I)
abbrev Rel (I : Type) := Bits I → Bits I → Bits I → Prop

def Stable (R : Rel I) :=
  ∀ q r a b c, G.hit q r → G.F q a → G.F q b → G.F r c →
    R q a b → R (q ⊞ r) (a ⊞ c) (b ⊞ c)

def Has (R : Rel I) (q d : Bits I) :=
  ∃ a, G.F q a ∧ G.F q (a ⊞ d) ∧ R q a (a ⊞ d)

def Every (R : Rel I) (q d : Bits I) :=
  ∀ b, G.F q b → G.F q (b ⊞ d) ∧ R q b (b ⊞ d)

variable {G} {q r a b d : Bits I} {R : Rel I}

/-- One fixed neighbour transports a witnessed equivalence to any
base point of the adjacent fibre. -/
theorem step (stable : Stable G R) (h : G.hit q r) (p : Has G R q d) :
    Every G R r d := by
  obtain ⟨x,fx,fd,eq⟩ := p
  intro y fy
  have f := G.combine h fx fy
  have n := G.tri h
  have k := G.combine n fd f
  have l := stable _ _ _ _ _ n fx fd f eq
  rw [rt,trans] at k
  rw [rt,rt,trans] at l
  exact ⟨k,l⟩

theorem uniform (stable : Stable G R) (p : Has G R q d) (fy : G.F r b) :
    G.F r (b ⊞ d) ∧ R r b (b ⊞ d) := by
  let P := fun z => ∀ z', G.hit z z' → Every G R z' d
  have follow : ∀ u v, G.hit u v → P u → P v := by
    intro u v e h w ew
    obtain ⟨v0,f0⟩ := G.inhabited ew
    exact step stable ew ⟨v0,f0,h v e v0 f0⟩
  obtain ⟨s,fs,_,_⟩ := id p
  obtain ⟨t,w,k,fw⟩ := G.live fy
  have seed : P q := fun _ hh => step stable hh p
  exact G.connected P follow q t s w fs fw seed r (G.back k) _ fy

def Diff (G : Grid I) (d : Bits I) := ∃ q a, G.F q a ∧ G.F q (a ⊞ d)

theorem slide (t : Diff G d) (h : G.F q a) : G.F q (a ⊞ d) := by
  obtain ⟨r,b,k,l⟩ := t
  have s : Stable G (fun _ _ _ => True) := by unfold Stable; intros; trivial
  exact (uniform s (q:=r) (d:=d) ⟨b,k,l,trivial⟩ h).1

theorem affine (h : G.F q a) : G.F q b ↔ Diff G (a ⊞ b) := by
  constructor
  · intro f
    exact ⟨q,a,h,by rw [rt]; exact f⟩
  intro f
  have k := slide f h
  rw [rt] at k
  exact k

variable {T : Type} (G : Grid I) (O : T → Bits I → Bits I → Prop)

def Period (d : Bits I) : Prop :=
  Diff G d ∧ ∀ t q a, G.F q a → (O t q a ↔ O t q (a ⊞ d))

theorem zero (h : G.F q a) : Period G O nul := by
  have a0 (v : Bits I) : v ⊞ nul = v := by funext i; simp [add,nul]
  constructor
  · exact ⟨q,a,h,by rw [a0]; exact h⟩
  · intro t u v _; rw [a0]

theorem closed {e : Bits I} (p : Period G O d) (k : Period G O e) :
    Period G O (d ⊞ e) := by
  constructor
  · obtain ⟨u,v,f,g⟩ := p.1
    exact ⟨u,v,f,by rw [inv]; exact slide k.1 g⟩
  · intro t u v f
    rw [inv]
    exact (p.2 t u v f).trans (k.2 t u _ (slide p.1 f))

def MaskEq (_q a b : Bits I) := Period G O (a ⊞ b)

theorem equiv (h : G.F q a) : Equivalence (MaskEq G O q) := by
  have e (u : Bits I) : u ⊞ u = nul := by funext i; simp [add,nul]
  refine ⟨fun v => ?_,?_,?_⟩
  · unfold MaskEq
    rw [e]; exact zero G O h
  · intro v w k
    have l : w ⊞ v = v ⊞ w := by funext i; exact Bool.xor_comm _ _
    unfold MaskEq
    rw [l]; exact k
  · intro v w u k l
    have g := closed G O k l
    have a1 : (v ⊞ w) ⊞ (w ⊞ u) = v ⊞ u := by rw [← inv, rt]
    rw [a1] at g
    exact g

theorem fixed : Stable G (MaskEq G O) := by
  intro u v x y z _ _ _ _ t
  unfold MaskEq
  have k : (x ⊞ z) ⊞ (y ⊞ z) = x ⊞ y := by
    funext i
    exact (show ∀ a b c : Bool, xor (xor a c) (xor b c) = xor a b by decide) (x i) (y i) (z i)
  rw [k]; exact t

def Safe (R : Rel I) :=
  ∀ q a b, G.F q a → G.F q b → R q a b → ∀ t, O t q a ↔ O t q b

theorem safe : Safe G O (MaskEq G O) := by
  intro u v w f _ p t
  have k := p.2 t u v f
  rw [rt] at k
  exact k

theorem maximal (st : Stable G R) (s : Safe G O R)
    (f : G.F q a) (g : G.F q b) (h : R q a b) : MaskEq G O q a b := by
  have p : Has G R q (a ⊞ b) := ⟨a,f,by rw [rt]; exact g,by rw [rt]; exact h⟩
  refine ⟨(affine f).mp g, ?_⟩
  intro t u v k
  obtain ⟨m,l⟩ := uniform st p k
  exact s u v _ k m l t

end Descent
#print axioms Descent.step
#print axioms Descent.uniform
#print axioms Descent.affine
#print axioms Descent.zero
#print axioms Descent.closed
#print axioms Descent.equiv
#print axioms Descent.fixed
#print axioms Descent.safe
#print axioms Descent.maximal

namespace Descent
set_option autoImplicit false
variable {I : Type}

structure Seed (I : Type) where
  row : I → Bits I
  unit : I → Bits I
  hit : Bits I → Bits I → Prop

inductive Reach (S : Seed I) : Bits I → Bits I → Prop
| atom (i : I) : Reach S (S.row i) (S.unit i)
| pair {q r u v : Bits I} : Reach S q u → Reach S r v → S.hit q r →
    Reach S (q ⊞ r) (u ⊞ v)

variable (S : Seed I) (lift : Bits I → Bits I)
def Chosen := ∀ q u, Reach S q u → Reach S q (lift q)

def Derivative (p : Bits I → Bool) : Prop :=
  (∀ i, p (S.unit i) = p (lift (S.row i))) ∧
  (∀ q r u v, Reach S q u → Reach S r v → S.hit q r →
    xor (p (lift q)) (p (lift r)) = p (lift (q ⊞ r)))

theorem presentation (h : Chosen S lift) (p : Bits I → Bool)
    (linear : ∀ a b, p (a ⊞ b) = xor (p a) (p b)) :
    (∀ q a b, Reach S q a → Reach S q b → p a = p b) ↔ Derivative S lift p := by
  constructor
  · intro ok
    constructor
    · intro i
      exact ok _ _ _ (.atom i) (h _ _ (.atom i))
    · intro q r u v f g hit
      rw [← linear]
      have a := Reach.pair (h _ _ f) (h _ _ g) hit
      exact ok _ _ _ a (h _ _ a)
  · intro eq
    have same : ∀ q u, Reach S q u → p u = p (lift q) := by
      intro q u f
      induction f with
      | atom i => exact eq.1 i
      | pair a b c ia ib =>
        rw [linear,ia,ib]
        exact eq.2 _ _ _ _ a b c
    intro q u v a b
    exact (same _ _ a).trans (same _ _ b).symm

end Descent
#print axioms Descent.presentation

namespace Pull
open Glue.Context
set_option autoImplicit false
variable {H A P Q K : Type}
variable (R : H → K) (S : H → Future A P)
variable (N : List A → Menu Q) (v : List A) (C : List A → P → Q → Prop)

def upper (k : K) (w : List A) (p : P) := ∃ h, R h = k ∧ S h w p

def forced (k : K) (w : List A) (t : P → Prop) :=
  ∀ h, R h = k → hit (S h w) t

/-- Exact on attained profiles. A hit on the union of the fibre
requires a hit in each support separately. No common witness needed. -/
theorem envelopes :
    (∀ h i, R h = R i →
      same N (connect C (next v (S h))) (connect C (next v (S i)))) ↔
    ∀ k w t, N w t → hit (upper R S k (v ++ w)) (pull (C w) t) →
      forced R S k (v ++ w) (pull (C w) t) := by
  constructor
  · rintro obs k w t ok ⟨p,⟨h,e,f⟩,l⟩ i g
    have a := obs h i (e.trans g.symm) w t ok
    simp only [connect,next,pull_hit] at a
    exact a.mp ⟨p,f,l⟩
  · intro test h i e w t ok
    simp only [connect,next,pull_hit]
    constructor
    · rintro ⟨p,f,l⟩
      exact test (R i) w t ok ⟨p,⟨h,e,f⟩,l⟩ i rfl
    · rintro ⟨p,f,l⟩
      exact test (R h) w t ok ⟨p,⟨i,e.symm,f⟩,l⟩ h rfl

-- For unrestricted profiles recover the peer test without strengthening
-- its hypotheses by assuming arbitrary reachable supports.
theorem free (M : List A → Menu P) :
    (∀ s u, same M s u → same N (connect C (next v s)) (connect C (next v u))) ↔
    ∀ w t, N w t → generated (M (v ++ w)) (pull (C w) t) :=
  Glue.Context.residual M N v C

end Pull
#print axioms Pull.envelopes
#print axioms Pull.free
