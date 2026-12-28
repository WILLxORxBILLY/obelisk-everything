import Axial

/-!
The final output edge is selected. Relative to oriented concatenation,
d i k j records the reversal at output ij through vertex k.
-/
namespace FaceSpan
open Paths Axial
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 40000

abbrev Selection := Site → Site → Prop

def A (d : Rule) (S : Selection) :=
  ∀ i j k, Tri i j k → S i j → err d k i j = false

def D (d : Rule) (S : Selection) :=
  ∀ i j k l, Four i j k l → S i j →
    (d i k j ^^ d i l j) = (d i l k ^^ d k l j)

def P (d : Rule) (S : Selection) :=
  ∀ i j k l, Four i j k l → S i j →
    (d i k j ^^ d i l j) = (d l k j ^^ d i l k)

def Hitting (S : Selection) :=
  ∀ i j, i ≠ j → ∃ k, Tri i j k ∧ (S i k ∨ S j k)

variable {d : Rule} {S : Selection}

private theorem outsideErr (o : Reverse d) (dis : D d S) (p : P d S)
    {i j k l : Site} (f : Four i j k l) (s : S i j) : err d j k l = false := by
  have h := (dis i j k l f s).symm.trans (p i j k l f s)
  obtain ⟨⟨_,_,jk⟩,_,jl,kl⟩ := f
  rw [o k l j ⟨kl,jk.symm,jl.symm⟩,o l k j ⟨kl.symm,jl.symm,jk.symm⟩] at h
  exact (show ∀ x y z : Bool, (x ^^ y) = (z ^^ x) → (z ^^ y) = false by decide) _ _ _ h

/-- Two failures on one face would leave their joining edge unhit. -/
private theorem pair (o : Reverse d) (sym : ∀ i j, S i j → S j i) (a : A d S)
    (dis : D d S) (p : P d S) (hit : Hitting S)
    (i j k : Site) (f : Tri i j k) : err d i j k = false ∨ err d j i k = false := by
  obtain ⟨ij,ik,jk⟩ := f
  obtain ⟨l,⟨_,il,jl⟩,s⟩ := hit i j ij
  by_cases lk : l = k
  · subst l
    exact s.elim (fun h => .inr (a i k j ⟨ik,ij,jk.symm⟩ h))
      (fun h => .inl (a j k i ⟨jk,ij.symm,ik.symm⟩ h))
  rcases s with h | h
  · exact .inl (outsideErr o dis p ⟨⟨il.symm,jl.symm,ij⟩,lk,ik,jk⟩ (sym i l h))
  · exact .inr (outsideErr o dis p ⟨⟨jl.symm,il.symm,ij.symm⟩,lk,jk,ik⟩ (sym j l h))

def Cyclic (d : Rule) := ∀ i j k, Tri i j k → err d i j k = false

theorem cyclic (o : Reverse d) (sym : ∀ i j, S i j → S j i) (a : A d S)
    (dis : D d S) (p : P d S) (hit : Hitting S) : Cyclic d := by
  intro i j k f
  have h := pair o sym a dis p hit i j k f
  obtain ⟨ij,ik,jk⟩ := f
  have g := pair o sym a dis p hit i k j ⟨ik,ij,jk.symm⟩
  unfold err at h g ⊢
  rw [o j k i ⟨jk,ij.symm,ik.symm⟩] at h
  rw [o k i j ⟨ik.symm,jk.symm,ij⟩,o k j i ⟨jk.symm,ik.symm,ij.symm⟩] at g
  exact (show ∀ x y z : Bool, (x ^^ y) = false ∨ (z ^^ y) = false →
      (y ^^ x) = false ∨ (z ^^ x) = false → (x ^^ y) = false by decide) _ _ _ h g

private theorem tail (c : Cyclic d) (i j k : Site) (f : Tri i j k) :
    d i j k = d i k j :=
  (show ∀ x y : Bool, (x ^^ y) = false → x = y by decide) _ _ (c i j k f)

private theorem head (o : Reverse d) (c : Cyclic d) (i j k : Site) (f : Tri i j k) :
    d i j k = d j i k := by
  obtain ⟨ij,ik,jk⟩ := f
  rw [o i j k ⟨ij,ik,jk⟩,tail c k j i ⟨jk.symm,ik.symm,ij.symm⟩,
    o k i j ⟨ik.symm,jk.symm,ij⟩]

/-- Failure is independent of the ordering of the four sites. -/
private structure Bad (d : Rule) (i j k l : Site) : Prop where
  distinct : Four i j k l
  fails : ¬ flat d i j k l

variable {i j k l : Site}

private theorem Bad.left (h : Bad d i j k l) (o : Reverse d) (c : Cyclic d) :
    Bad d j i k l := by
  obtain ⟨⟨⟨ij,ik,jk⟩,il,jl,kl⟩,ne⟩ := h
  refine ⟨⟨⟨ij.symm,jk,ik⟩,jl,il,kl⟩, fun e => ne ?_⟩
  unfold flat at e ⊢
  rw [head o c j i k ⟨ij.symm,jk,ik⟩,head o c j i l ⟨ij.symm,jl,il⟩] at e
  exact (show ∀ a b x y : Bool, (a ^^ x) = (b ^^ y) → (a ^^ b) = (x ^^ y)
    by decide) _ _ _ _ e

private theorem Bad.mid (h : Bad d i j k l) (o : Reverse d) (c : Cyclic d) :
    Bad d i k j l := by
  obtain ⟨⟨⟨ij,ik,jk⟩,il,jl,kl⟩,ne⟩ := h
  refine ⟨⟨⟨ik,ij,jk.symm⟩,il,kl,jl⟩, fun e => ne ?_⟩
  unfold flat at e ⊢
  rw [tail c i k j ⟨ik,ij,jk.symm⟩,head o c k j l ⟨jk.symm,kl,jl⟩] at e
  exact (show ∀ a b x y : Bool, (a ^^ y) = (x ^^ b) → (a ^^ b) = (x ^^ y)
    by decide) _ _ _ _ e

private theorem Bad.right (h : Bad d i j k l) (c : Cyclic d) :
    Bad d i j l k := by
  obtain ⟨⟨⟨ij,ik,jk⟩,il,jl,kl⟩,ne⟩ := h
  refine ⟨⟨⟨ij,il,jl⟩,ik,jk,kl.symm⟩, fun e => ne ?_⟩
  unfold flat at e ⊢
  rw [tail c i l k ⟨il,ik,kl.symm⟩,tail c j l k ⟨jl,jk,kl.symm⟩] at e
  exact (show ∀ a b x y : Bool, (y ^^ b) = (x ^^ a) → (a ^^ b) = (x ^^ y)
    by decide) _ _ _ _ e

private theorem selected (o : Reverse d) (c : Cyclic d) (dis : D d S)
    (f : Four i j k l) (s : S i j) : flat d i j k l := by
  have e := dis i j k l f s
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := f
  rw [tail c i k j ⟨ik,ij,jk.symm⟩,tail c i l j ⟨il,ij,jl.symm⟩,
    tail c i l k ⟨il,ik,kl.symm⟩,o k l j ⟨kl,jk.symm,jl.symm⟩,
    tail c j l k ⟨jl,jk,kl.symm⟩] at e
  exact (show ∀ a b x y : Bool, (a ^^ y) = (b ^^ x) → (a ^^ b) = (x ^^ y)
    by decide) _ _ _ _ e

private theorem endSelected (o : Reverse d) (c : Cyclic d) (dis : D d S)
    (f : Four i j k l) (s : S i l) : flat d i j k l := by
  unfold flat
  apply Decidable.byContradiction
  intro bad
  have b := ((Bad.mk f bad).right c).mid o c
  exact b.fails (selected o c dis b.distinct s)

private def Outside (i j k l r : Site) := i ≠ r ∧ j ≠ r ∧ k ≠ r ∧ l ≠ r

/-- The sum of the five discrepancies vanishes, since each face occurs twice. -/
private theorem Bad.noShared (b : Bad d i j k l) (o : Reverse d) (c : Cyclic d)
    (dis : D d S) {r : Site} (ex : Outside i j k l r) (u : S i r) (v : S j r) : False := by
  obtain ⟨⟨⟨ij,ik,jk⟩,il,jl,kl⟩,ne⟩ := b
  obtain ⟨ir,jr,kr,lr⟩ := ex
  have f := endSelected o c dis ⟨⟨ij,ik,jk⟩,ir,jr,kr⟩ u
  have g := endSelected o c dis ⟨⟨ij,il,jl⟩,ir,jr,lr⟩ u
  have h := endSelected o c dis ⟨⟨ik,il,kl⟩,ir,kr,lr⟩ u
  have p := endSelected o c dis ⟨⟨jk,jl,kl⟩,jr,kr,lr⟩ v
  apply ne
  exact (show ∀ a b x y m n q s t w : Bool,
    (a ^^ n) = (s ^^ m) → (y ^^ q) = (t ^^ m) →
    (b ^^ q) = (w ^^ n) → (x ^^ t) = (w ^^ s) → (a ^^ b) = (x ^^ y)
    by decide +kernel) _ _ _ _ _ _ _ _ _ _ f g h p

private def Linked (S : Selection) (i : Site) := ∃ r, i ≠ r ∧ S i r

private theorem Bad.leaves (b : Bad d i j k l) (o : Reverse d) (c : Cyclic d)
    (dis : D d S) (u : Linked S i) : ∃ r, Outside i j k l r ∧ S i r := by
  obtain ⟨r,ir,s⟩ := u
  refine ⟨r,⟨ir,?_,?_,?_⟩,s⟩
  · rintro rfl
    exact b.fails (selected o c dis b.distinct s)
  · rintro rfl
    have g := b.mid o c
    exact g.fails (selected o c dis g.distinct s)
  · rintro rfl
    exact b.fails (endSelected o c dis b.distinct s)

private theorem twoOutside : ∀ i j k l, Four i j k l →
    ∀ r, Outside i j k l r → ∀ s, Outside i j k l s → ∀ t, Outside i j k l t →
    r = s ∨ r = t ∨ s = t := by
  unfold Outside
  decide +kernel

/-- Three vertices with incident selected edges must share an outside neighbour
    if there is no selected edge inside the four-set. -/
private theorem Bad.three (b : Bad d i j k l) (o : Reverse d) (c : Cyclic d)
    (dis : D d S) (u : Linked S i) (v : Linked S j) (w : Linked S k) : False := by
  obtain ⟨r,hr,sr⟩ := b.leaves o c dis u
  obtain ⟨s,⟨js,is',ks,ls⟩,ss⟩ := (b.left o c).leaves o c dis v
  obtain ⟨t,⟨kt,it,jt,lt⟩,st⟩ := ((b.mid o c).left o c).leaves o c dis w
  rcases twoOutside i j k l b.distinct r hr s ⟨is',js,ks,ls⟩ t ⟨it,jt,kt,lt⟩ with e|e|e
  · subst s
    exact b.noShared o c dis hr sr ss
  · subst t
    exact (b.mid o c).noShared o c dis ⟨it,kt,jt,lt⟩ sr st
  · subst t
    exact ((b.left o c).mid o c).noShared o c dis ⟨js,ks,is',ls⟩ ss st

private theorem eitherLinked (hit : Hitting S) (ne : i ≠ j) : Linked S i ∨ Linked S j := by
  obtain ⟨r,⟨_,ir,jr⟩,s⟩ := hit i j ne
  exact s.elim (fun h => .inl ⟨r,ir,h⟩) (fun h => .inr ⟨r,jr,h⟩)

private theorem Bad.two (b : Bad d i j k l) (o : Reverse d) (c : Cyclic d)
    (dis : D d S) (hit : Hitting S) (u : Linked S i) (v : Linked S j) : False := by
  rcases eitherLinked hit b.distinct.2.2.2 with w | w
  · exact b.three o c dis u v w
  · exact (b.right c).three o c dis u v w

private theorem Bad.one (b : Bad d i j k l) (o : Reverse d) (c : Cyclic d)
    (dis : D d S) (hit : Hitting S) (u : Linked S i) : False := by
  rcases eitherLinked hit b.distinct.1.2.2 with v | v
  · exact b.two o c dis hit u v
  · exact (b.mid o c).two o c dis hit u v

theorem paths (o : Reverse d) (c : Cyclic d) (dis : D d S) (hit : Hitting S) :
    PathsAgree d := by
  intro i j k l f
  apply Decidable.byContradiction
  intro ne
  have b : Bad d i j k l := ⟨f,ne⟩
  rcases eitherLinked hit f.1.1 with u | u
  · exact b.one o c dis hit u
  · exact (b.left o c).one o c dis hit u

theorem force (o : Reverse d) (sym : ∀ i j, S i j → S j i) (a : A d S)
    (dis : D d S) (p : P d S) (hit : Hitting S) :
    (∀ i j k, Tri i j k → err d i j k = false) ∧ PathsAgree d := by
  have c := cyclic o sym a dis p hit
  exact ⟨c,paths o c dis hit⟩

#print axioms cyclic
#print axioms paths
#print axioms force
end FaceSpan
