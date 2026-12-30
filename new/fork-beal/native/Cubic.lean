import SaturationCert

namespace Cubic
open ObeliskDictionary
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev Word := Bool → Bool → Bool → Bool → Bool
def plus (u v : Word) : Word := fun x y z t => otherBit (u x y z t) (v x y z t)
def mul (u v : Word) : Word := fun x y z t => changeBit (u x y z t) (v x y z t)
def tap (k : Bool) (u : Word) : Word := fun x y z t => k && u x y z t
def lin (a b c d e : Bool) : Word := fun x y z t =>
  a ^^ (b && x) ^^ (c && y) ^^ (d && z) ^^ (e && t)
def Aff (f : Word) := ∃ a b c d e, f = lin a b c d e
def face (f : Word) := ∃ a b c d, ∀ x y z, f x y z false = lin a b c d false x y z false
def tri (f : Word) := f false false false false ^^ f false false true false ^^
  f false true false false ^^ f false true true false ^^ f true false false false ^^
  f true false true false ^^ f true true false false ^^ f true true true false
def rect (f : Word) := f false false false false ^^ f false false false true ^^
  f true false false false ^^ f true false false true

def A : Word := fun x y z t => otherBit (changeBit x (changeBit y z)) t
def B : Word := fun x y z t => otherBit (changeBit x (otherBit (changeBit y z) t)) y

theorem affine_face {f : Word} (h : Aff f) : face f := by
  obtain ⟨a,b,c,d,e,rfl⟩ := h
  exact ⟨a,b,c,d,by simp [lin]⟩

theorem affine_rect {f : Word} (h : Aff f) : rect f = false := by
  obtain ⟨a,b,c,d,e,rfl⟩ := h
  exact (by decide +kernel : ∀ a b c d e, rect (lin a b c d e) = false) a b c d e

theorem affine_tri {f : Word} (h : face f) : tri f = false := by
  obtain ⟨a,b,c,d,h⟩ := h
  have t := (by decide +kernel : ∀ a b c d, tri (lin a b c d false) = false) a b c d
  simpa only [tri,h] using t

theorem mul_tri {f g : Word} (h : face f) (k : face g) : tri (mul f g) = false := by
  obtain ⟨a,b,c,d,h⟩ := h
  obtain ⟨e,i,j,l,k⟩ := k
  have t := (by decide +kernel : ∀ a b c d e i j l,
    tri (mul (lin a b c d false) (lin e i j l false)) = false) a b c d e i j l
  simpa only [tri,mul,h,k] using t

theorem interchange : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) :=
  by decide +kernel

theorem distribute : ∀ a b c : Bool, ((a ^^ b) && c) = ((a && c) ^^ (b && c)) :=
  by decide +kernel

theorem tri_plus (a b : Word) : tri (plus a b) = (tri a ^^ tri b) := by
  simp only [tri,plus,otherBit]
  rw [interchange _ _ (a false false true false) (b false false true false),
    interchange _ _ (a false true false false) (b false true false false),
    interchange _ _ (a false true true false) (b false true true false),
    interchange _ _ (a true false false false) (b true false false false),
    interchange _ _ (a true false true false) (b true false true false),
    interchange _ _ (a true true false false) (b true true false false),
    interchange _ _ (a true true true false) (b true true true false)]

theorem rect_plus (a b : Word) : rect (plus a b) = (rect a ^^ rect b) := by
  simp only [rect,plus,otherBit]
  rw [interchange (a false false false false) (b false false false false),interchange _ _ (a true false false false),interchange _ _ (a true false false true)]

theorem tri_tap (a : Word) (b : Bool) : tri (tap b a) = (b && tri a) := by
  simp only [tri,tap,Bool.and_xor_distrib_left]

theorem rect_tap (a : Word) (b : Bool) : rect (tap b a) = (b && rect a) := by
  simp only [rect,tap,Bool.and_xor_distrib_left]

theorem face_plus {f g : Word} (h : face f) (k : face g) : face (plus f g) := by
  obtain ⟨a,b,c,d,h⟩ := h
  obtain ⟨e,i,j,l,k⟩ := k
  refine ⟨a^^e,b^^i,c^^j,d^^l,?_⟩
  intro x y z
  simp only [plus,otherBit,h,k,lin,distribute,Bool.and_false,Bool.xor_false]
  rw [interchange _ (d && z) _ (l && z), interchange _ (c && y) _ (j && y), interchange a (b && x) e]

theorem face_tap {f : Word} (h : face f) (k : Bool) : face (tap k f) := by
  cases k
  · exact ⟨false,false,false,false,by simp [lin,tap]⟩
  · rw [show tap true f = f by funext x y z t; simp [tap]];exact h

def wire (p h : Word) (e : Bool) := plus p (tap e h)
def out (p h g : Word) (e f : Bool) := wire (wire p h e) g f

-- Affine forms are arbitrary and either paid gate may be tapped repeatedly.
theorem two_impossible {p q r s a b : Word}
    (hp : Aff p) (hq : Aff q) (hr : Aff r) (hs : Aff s) (ha : Aff a) (hb : Aff b)
    (i j k l m n : Bool) (h g : Word)
    (h1 : h = mul p q) (h2 : g = mul (wire r h i) (wire s h j))
    (Aeq : out a h g k m = A) (Beq : out b h g l n = B) : False := by
  have hh : tri h = false := by rw [h1];exact mul_tri (affine_face hp) (affine_face hq)
  have hA := congrArg tri Aeq
  have hB := congrArg tri Beq
  have rA := congrArg rect Aeq
  have rB := congrArg rect Beq
  simp only [out,wire,tri_plus,tri_tap,affine_tri (affine_face ha),affine_tri (affine_face hb),
    hh,Bool.and_false,Bool.false_xor,show tri A = true by rfl,show tri B = true by rfl] at hA hB
  simp only [out,wire,rect_plus,rect_tap,affine_rect ha,affine_rect hb,Bool.false_xor,
    show rect A = false by rfl,show rect B = true by rfl] at rA rB
  have u : m = true ∧ n = true ∧ k ≠ l := by
    have use : ∀ m n k l H G T : Bool, (m && T) = true → (n && T) = true →
        ((k && H) ^^ (m && G)) = false → ((l && H) ^^ (n && G)) = true →
        m = true ∧ n = true ∧ k ≠ l := by decide +kernel
    exact use _ _ _ _ _ _ _ hA hB rA rB
  obtain ⟨rfl,rfl,ne⟩ := u
  have fh : face h := by
    have e := face_plus (face_plus (affine_face ha) (affine_face hb))
      (affine_face (f:=lin false false true false false)
        ⟨false,false,true,false,false,rfl⟩)
    obtain ⟨a',b',c',d',e⟩ := e
    refine ⟨a',b',c',d',?_⟩
    intro x y z
    have e1 := congrFun (congrFun (congrFun (congrFun Aeq x) y) z) false
    have e2 := congrFun (congrFun (congrFun (congrFun Beq x) y) z) false
    simp only [A,B,otherBit,changeBit,out,wire,plus,tap,Bool.true_and,Bool.xor_false] at e1 e2
    have c : ∀ a b h g i j y t : Bool,
        i ≠ j → (a ^^ (i && h) ^^ g) = t → (b ^^ (j && h) ^^ g) = (t ^^ y) →
        h = (a ^^ b ^^ y) := by decide +kernel
    have v := c _ _ _ _ _ _ _ _ ne e1 e2
    rw [v,←e]
    simp [plus,otherBit,lin]
  have bad : tri g = false := by
    rw [h2]
    exact mul_tri (face_plus (affine_face hr) (face_tap fh i))
      (face_plus (affine_face hs) (face_tap fh j))
  simp [bad] at hA

#print axioms two_impossible
end Cubic

namespace Cubic
open Cert_Saturation
set_option autoImplicit false

theorem backed : ∀ i : Fin 16,
    (w_0_0 i = i.val.testBit 3 ∧ w_0_1 i = i.val.testBit 2 ∧
     w_0_2 i = i.val.testBit 1 ∧ w_0_3 i = i.val.testBit 0) ∧
    A (w_0_0 i) (w_0_1 i) (w_0_2 i) (w_0_3 i) = tgt_1_0 i ∧
    B (w_0_0 i) (w_0_1 i) (w_0_2 i) (w_0_3 i) = tgt_2_0 i := by decide +kernel

def amounts (f : Fin 16 → Bool) (r : Bool) :=
  (List.range 4).map fun w =>
    ((List.finRange 16).filter fun i => i.val/4 == w && f i == r).length

theorem counts :
    amounts tgt_1_0 false = [2,2,2,2] ∧ amounts tgt_1_0 true = [2,2,2,2] ∧
    amounts tgt_2_0 false = [4,0,2,2] ∧ amounts tgt_2_0 true = [0,4,2,2] ∧
    amounts tgt_4_0 false = [3,3,1,1] ∧ amounts tgt_4_0 true = [1,1,3,3] ∧
    amounts tgt_6_0 false = [3,1,4,0] ∧ amounts tgt_6_0 true = [1,3,0,4] := by decide +kernel

#print axioms backed
#print axioms counts
end Cubic
