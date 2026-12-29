import Residual
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace SelfView
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable (p : P n) (H : P n → Prop)
variable {a b c d u v w z : P n}

-- Compare two worlds under one common expression. 'own' calls the
-- stored turn T_p. There is no primitive test for equality with p.
inductive Built (a b c d : P n) : P n → P n → Prop where
  | first : Built a b c d a c
  | second : Built a b c d b d
  | mark {m : P n} : H m → Built a b c d m m
  | other {u v w z : P n} : Built a b c d u v → Built a b c d w z → Built a b c d (u +ₒ w) (v +ₒ z)
  | own {u v : P n} : Built a b c d u v → Built a b c d (T p u) (T p v)
  | turn {u v w z : P n} : Built a b c d u v → Built a b c d w z → Built a b c d (T u w) (T v z)
  | produce {u v w z : P n} : Built a b c d u v → Built a b c d w z →
      Built a b c d (produceProfile D u w) (produceProfile D v z)

def SameView (a b c d : P n) := ∀ u v w z,
    Built D p H a b c d u v → Built D p H a b c d w z → B u w = B v z

def Marks (a c : P n) := B p a = B p c ∧ ∀ m, H m → B m a = B m c
def Gram (a b c d : P n) := B a b = B c d ∧ Marks D p H a c ∧ Marks D p H b d
def Aligned (a b c d u v : P n) :=
  B a u = B c v ∧ B b u = B d v ∧ Marks D p H u v
def Tests (a b c d u v : P n) :=
  ∀ w z, Aligned D p H a b c d w z → B u w = B v z
def Quiet (z : P n) := B p z = false ∧ ∀ m, H m → B m z = false

theorem addTest (i : Tests D p H a b c d u v) (j : Tests D p H a b c d w z) :
    Tests D p H a b c d (u +ₒ w) (v +ₒ z) := by
  intro r s h; rw [Routing.add,Routing.add,i _ _ h,j _ _ h]

include sym diag
theorem aligned (g : Gram D p H a b c d) (i : Tests D p H a b c d u v) :
    Aligned D p H a b c d u v := by
  have back {l r} (j : Aligned D p H a b c d l r) : B l u = B r v := by
    rw [pairD_symm D sym l u,pairD_symm D sym r v,i _ _ j]
  have probe (m) (x : B m a = B m c) (y : B m b = B m d) : B m u = B m v :=
    back ⟨by rw [pairD_symm D sym a m,pairD_symm D sym c m,x],
          by rw [pairD_symm D sym b m,pairD_symm D sym d m,y],rfl,fun _ _ => rfl⟩
  refine ⟨back ⟨by rw [pairD_self D sym diag,pairD_self D sym diag],?_,g.2.1⟩,
    back ⟨g.1,by rw [pairD_self D sym diag,pairD_self D sym diag],g.2.2⟩,
    probe p g.2.1.1 g.2.2.1,fun m h => probe m (g.2.1.2 _ h) (g.2.2.2 _ h)⟩
  rw [pairD_symm D sym b a,pairD_symm D sym d c,g.1]

theorem closed (g : Gram D p H a b c d) (i : Built D p H a b c d u v) :
    Tests D p H a b c d u v := by
  induction i with
  | first => exact fun _ _ h => h.1
  | second => exact fun _ _ h => h.2.1
  | mark m => exact fun _ _ h => h.2.2.2 _ m
  | other _ _ x y => exact addTest D p H x y
  | own _ x =>
    have l := aligned D sym diag p H g x
    simp only [turnProfile,l.2.2.1]
    split
    · exact addTest D p H x (fun _ _ h => h.2.2.1)
    · exact x
  | turn _ _ x y =>
    simp only [turnProfile,x _ _ (aligned D sym diag p H g y)]
    split
    · exact addTest D p H y x
    · exact y
  | produce _ _ x y =>
    simp only [produceProfile,x _ _ (aligned D sym diag p H g y)]
    split
    · exact addTest D p H x y
    · intro l r _
      rw [pairD_symm D sym _ l,pairD_symm D sym _ r,zero_read,zero_read]

theorem own_bit (u : P n) : B u (T p u) = B p u := by
  cases i : B p u <;> simp [turnProfile,i,Routing.addR,pairD_symm D sym u p,pairD_self D sym diag]

theorem exact : SameView D p H a b c d ↔ Gram D p H a b c d := by
  constructor
  · intro e
    have l {r s} (h : Built D p H a b c d r s) : Marks D p H r s := by
      refine ⟨?_,fun m j => e _ _ _ _ (.mark j) h⟩
      rw [← own_bit D sym diag p r,← own_bit D sym diag p s]
      exact e _ _ _ _ h (.own h)
    exact ⟨e _ _ _ _ .first .second,l .first,l .second⟩
  · intro g _ _ _ _ h i
    exact closed D sym diag p H g h _ _ (aligned D sym diag p H g (closed D sym diag p H g i))

-- Every simultaneous substitution of two built profiles is a congruence.
-- Iteration therefore covers every finite word of such updates.
theorem future (e : SameView D p H a b c d)
    (h : Built D p H a b c d u v) (i : Built D p H a b c d w z) :
    SameView D p H u w v z := by
  have g := (exact D sym diag p H).mp e
  exact (exact D sym diag p H).mpr ⟨e _ _ _ _ h i,
    (aligned D sym diag p H g (closed D sym diag p H g h)).2.2,
    (aligned D sym diag p H g (closed D sym diag p H g i)).2.2⟩

theorem blind (a : P n) : SameView D p H p a p (a +ₒ p) ↔ Quiet D p H p := by
  rw [exact D sym diag p H]
  constructor
  · intro g
    refine ⟨pairD_self D sym diag _,fun m e => ?_⟩
    have t := g.2.2.2 m e
    rw [Routing.addR] at t
    cases l : B m a <;> cases j : B m p <;> simp [l,j] at t ⊢
  · rintro ⟨h,f⟩
    have q : B p a = B p (a +ₒ p) := by rw [Routing.addR,h,Bool.xor_false]
    exact ⟨q,⟨rfl,fun _ _ => rfl⟩,q,fun m e => by rw [Routing.addR,f m e,Bool.xor_false]⟩
end SelfView
#print axioms SelfView.addTest
#print axioms SelfView.aligned
#print axioms SelfView.closed
#print axioms SelfView.own_bit
#print axioms SelfView.exact
#print axioms SelfView.future
#print axioms SelfView.blind
