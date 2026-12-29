import ContactsLaw
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Oriented
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "R" => rot D
local notation "Z" => (fun _ : Fin n => false)

-- Existing binary sign test for the product on (profile, sign).
-- No bilinearity, choice of section, or normalization of s is assumed.
structure Coherent (s : P n → P n → Bool) : Prop where
  assoc : ∀ x y z, xor (s x y) (s (x +ₒ y) z) = xor (s y z) (s x (y +ₒ z))
  reverse : ∀ x y, xor (s x y) (s y x) = B x y
  invariant : ∀ x y, B x y = true → s x y = s (x +ₒ y) x

variable {s : P n → P n → Bool}

theorem self (x : P n) : x +ₒ x = Z := by funext i; simp [otherProfile]

theorem neutral (c : Coherent D s) (x y : P n) : s x Z = s Z y := by
  have g := c.assoc x Z y
  have e (t : P n) : t +ₒ Z = t := by funext; simp [otherProfile]
  rw [e,Activity.comm Z y,e] at g
  exact Bool.xor_left_inj.mp g

theorem square (c : Coherent D s) (h : B a b = true) : s a a = !s Z Z := by
  have g := c.assoc b a a
  rw [Activity.comm b a,← c.invariant a b h,self,neutral D c b Z,
      Bool.xor_comm (s b a),c.reverse a b,h] at g
  cases i : s a a <;> cases j : s Z Z <;> simp [i,j] at g ⊢

-- Normalized squares add on silent pairs. The proof uses associativity alone
-- in addition to the exchange law, even for nonbilinear signs.
theorem silent (c : Coherent D s) (h : B a b = false) :
    s (a +ₒ b) (a +ₒ b) = xor (s a a) (xor (s b b) (s Z Z)) := by
  have i := c.assoc a b (a +ₒ b)
  have j := c.assoc b b a
  have k := c.reverse a b
  rw [Activity.comm a b,Activity.cancel,Activity.comm b a] at i
  rw [self,← neutral D c Z a,Activity.comm b a] at j
  rw [h] at k
  have reduce : ∀ x y z w l r t : Bool, xor x y = xor z w →
      xor l r = xor t z → xor x t = false → y = xor w (xor l r) := by decide
  exact reduce _ _ _ _ _ _ _ i j k

include sym diag
omit diag in
theorem obstruction (c : Coherent D s) (h : B a b = true) : Small D a b := by
  intro z i j t
  apply Bool.eq_false_iff.mpr
  intro e
  have q := square D c h
  have r := square D c ((pairD_symm D sym _ _).trans e)
  have g := square D c (show B (a +ₒ z) b = true by
    rw [Routing.add,h,pairD_symm D sym z b,j];rfl)
  rw [silent D c i,q,r] at g
  cases m : s Z Z <;> simp [m] at g

theorem planeForm (h : B a b = true) (small : Small D a b) (x y : P n) :
    B x y = xor (B a x && B b y) (B b x && B a y) := by
  have r := (pairD_symm D sym b a).trans h
  cases i : B a x <;> cases j : B b x
  · rw [pairD_symm D sym x y,small x i j];rfl
  · have l := by_probes D small x a (i.trans (pairD_self D sym diag _).symm) (j.trans r.symm)
    simp [side D sym l]
  · have l := by_probes D small x b (i.trans h.symm) (j.trans (pairD_self D sym diag _).symm)
    simp [side D sym l]
  · have l := by_probes D small x (a +ₒ b)
      (by rw [Routing.addR,i,h,pairD_self D sym diag];rfl)
      (by rw [Routing.addR,j,r,pairD_self D sym diag];rfl)
    simp [side D sym l,Routing.add,Bool.xor_comm]

theorem signFormula (h : B a b = true) (small : Small D a b) (x y : P n) :
    B x (R a b y) =
    xor (B a x && B a y) (xor (B b x && B b y) (B b x && B a y)) := by
  rw [rot]
  have r := (pairD_symm D sym b a).trans h
  have p := planeForm D sym diag h small x y
  cases i : B a x <;> cases j : B b x <;> cases k : B a y <;> cases l : B b y <;>
    simp [turnProfile,Routing.addR,h,p,pairD_symm D sym x a,pairD_symm D sym x b,i,j,k,l]

theorem makeSign (h : B a b = true) (small : Small D a b) :
    Coherent D (fun x y => B x (R a b y)) := by
  have f := signFormula D sym diag h small
  constructor
  · intro x y z
    simp only [f,Routing.addR]
    generalize B a x = i
    generalize B b x = j
    generalize B a y = k
    generalize B b y = l
    generalize B a z = m
    generalize B b z = t
    revert i j k l m t
    decide
  · intro x y
    rw [f,f,planeForm D sym diag h small x y]
    cases B a x <;> cases B b x <;> cases B a y <;> cases B b y <;> rfl
  · intro x y
    rw [f,f,planeForm D sym diag h small x y,Routing.addR,Routing.addR]
    generalize B a x = i
    generalize B b x = j
    generalize B a y = k
    generalize B b y = l
    revert i j k l
    decide

-- Either relative bit is realizable on the plane.
theorem signs (h : B a b = true) :
    (∃ s, Coherent D s) ↔ Small D a b := by
  exact ⟨fun ⟨_,c⟩ => obstruction D sym c h,
    fun m => ⟨_,makeSign D sym diag h m⟩⟩

theorem both_signs (h : B a b = true) (m : Small D a b) :
    Coherent D (fun x y => B x (R a b y)) ∧ Coherent D (fun x y => B x (R b a y)) ∧
    B a (R a b b) = true ∧ B a (R b a b) = false := by
  have g := (pairD_symm D sym b a).trans h
  refine ⟨makeSign D sym diag h m,makeSign D sym diag g (fun x i j => m x j i),?_,?_⟩
  · rw [(cycle D sym diag h).2.1,Routing.addR,h,pairD_self D sym diag];rfl
  · rw [(cycle D sym diag g).1,pairD_self D sym diag]
end Oriented
#print axioms Oriented.self
#print axioms Oriented.neutral
#print axioms Oriented.square
#print axioms Oriented.silent
#print axioms Oriented.obstruction
#print axioms Oriented.planeForm
#print axioms Oriented.signFormula
#print axioms Oriented.makeSign
#print axioms Oriented.signs
#print axioms Oriented.both_signs
