import Routing
import Own
open ObeliskUnified ObeliskDictionary ObeliskBridge Preservation
namespace SelfAction
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "B" => pairD D
theorem comm (u v : P n) : u +ₒ v = v +ₒ u := by
  funext j; exact Bool.xor_comm _ _
theorem cancel (u v : P n) : (u +ₒ v) +ₒ v = u := by
  funext j; unfold otherProfile; cases u j <;> cases v j <;> rfl

def M (u v z : P n) := T u (T v z)
def pass (w : P n × P n) := (T w.1 w.2, w.1)
theorem native (x y : P n) :
    braidWord D [x,y] [0] = [(pass D (x,y)).1,(pass D (x,y)).2] := rfl

include sym diag
theorem undo (x z : P n) : T x (T x z) = z := by
  have e : B x (T x z) = B x z := by rw [shift,pairD_self D sym diag]; simp
  unfold turnProfile at *
  rw [e]
  split <;> simp [*,cancel]

theorem iso (a x y : P n) : B (T a x) (T a y) = B x y := by
  have same : B (T a x) a = B a x := by
    rw [pairD_symm D sym,shift,pairD_self D sym diag]; simp
  rw [shift,same,pairD_symm D sym (T a x) y,shift,pairD_symm D sym y a,
      pairD_symm D sym y x]
  cases B a x <;> cases B a y <;> cases B x y <;> rfl

omit sym diag in
theorem add_turn (a x y : P n) : T a (x +ₒ y) = T a x +ₒ T a y := by
  unfold turnProfile
  rw [Routing.addR]
  funext j
  cases B a x <;> cases B a y <;> simp [otherProfile] <;>
    cases x j <;> cases y j <;> cases a j <;> rfl

theorem pass_keeps (a b : P n) : M (D:=D) (T a b) a = M D a b := by
  funext z
  unfold M
  change (if B (T a b) (T a z) then T a z +ₒ T a b else T a z) =
         T a (if B b z then z +ₒ b else z)
  rw [iso D sym diag]
  split
  · exact (add_turn D a z b).symm
  · rfl

theorem active {x y : P n} (h : B x y = true) :
    B x (x +ₒ y) = true ∧ B (x +ₒ y) y = true ∧
    B (T x y) x = true ∧ T x y = x +ₒ y ∧ T y x = x +ₒ y := by
  have a : B x (x +ₒ y) = true := by rw [Routing.addR,pairD_self D sym diag,h]; rfl
  have b : B (x +ₒ y) y = true := by rw [Routing.add,h,pairD_self D sym diag]; rfl
  have c : T x y = x +ₒ y := by simp [turnProfile,h,comm y x]
  exact ⟨a,b,by rw [c,pairD_symm D sym];exact a,c,by simp [turnProfile,pairD_symm D sym y x,h]⟩

theorem rotation {x y : P n} (h : B x y = true) :
    M D x y x = y ∧ M D x y y = x +ₒ y ∧ M D x y (x +ₒ y) = x := by
  obtain ⟨hx,hy,_,e,f⟩ := active D sym diag h
  unfold M
  rw [f,← e,undo D sym diag,show T y y = y from by simp [turnProfile,pairD_self D sym diag]]
  rw [e,← f,undo D sym diag,show T x x = x from by simp [turnProfile,pairD_self D sym diag]]
  exact ⟨rfl,rfl,rfl⟩

theorem cycle {x y : P n} (h : B x y = true) :
    pass D (x,y) = (x +ₒ y,x) ∧ pass D (x +ₒ y,x) = (y,x +ₒ y) ∧
    pass D (y,x +ₒ y) = (x,y) := by
  obtain ⟨hx,hy,_,e,f⟩ := active D sym diag h
  have g : T (x +ₒ y) x = y := by
    simp only [turnProfile,pairD_symm D sym (x +ₒ y) x,hx,↓reduceIte]
    rw [comm x (x +ₒ y),comm x y,cancel]
  unfold pass
  simp only [e,g,Prod.mk.injEq,true_and,and_true]
  rw [← f,undo D sym diag]

-- Every displacement by M is either zero, the first factor, the second
-- factor or their sum. No nondegeneracy assumption is needed for raw masks.
omit sym diag in
theorem displacement (x y z : P n) (h : M D x y z ≠ z) :
    M D x y z +ₒ z = x ∨ M D x y z +ₒ z = y ∨ M D x y z +ₒ z = x +ₒ y := by
  unfold M turnProfile at *
  split <;> split
  · right;right
    funext j; unfold otherProfile; cases x j <;> cases y j <;> cases z j <;> rfl
  · right;left; rw [comm z y,cancel]
  · left; rw [comm z x,cancel]
  · simp_all

-- Classification of exact ordered maps on the entire raw profile space.
theorem factors {x y u v : P n} (h : B x y = true) (k : B u v = true) :
    M D u v = M D x y ↔
    (u = x ∧ v = y) ∨ (u = x +ₒ y ∧ v = x) ∨ (u = y ∧ v = x +ₒ y) := by
  obtain ⟨r,s,t⟩ := rotation D sym diag h
  obtain ⟨i,j,_⟩ := rotation D sym diag k
  constructor
  · intro eq
    rw [eq] at i j
    have ne : M D x y v ≠ v := by
      intro bad
      have w := (active D sym diag k).2.1
      rw [← j,bad,pairD_self D sym diag] at w
      contradiction
    have dis := displacement D x y v ne
    rw [j,cancel] at dis
    rcases dis with a|a|a
    · exact .inl ⟨a,i.symm.trans (a ▸ r)⟩
    · exact .inr (.inr ⟨a,i.symm.trans (a ▸ s)⟩)
    · exact .inr (.inl ⟨a,i.symm.trans (a ▸ t)⟩)
  · have m := pass_keeps D sym diag x y
    rw [(active D sym diag h).2.2.2.1] at m
    have l := pass_keeps D sym diag (x +ₒ y) x
    have e : T (x +ₒ y) x = y := congrArg Prod.fst (cycle D sym diag h).2.1
    rw [e] at l
    rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · rfl
    · exact m
    · exact l.trans m

-- No first factor of M is fixed by the comparison symmetry M itself.
-- The unaltered effect alone therefore cannot pick a first factor by
-- a choice commuting with that symmetry.
theorem no_fixed_factor {x y u v : P n} (k : B u v = true)
    (eq : M D u v = M D x y) : M D x y u ≠ u := by
  rw [← eq,(rotation D sym diag k).1]
  intro e
  rw [e,pairD_self D sym diag] at k
  contradiction

theorem symmetry (x y r s : P n) :
    B (M D x y r) (M D x y s) = B r s := by
  unfold M
  rw [iso D sym diag,iso D sym diag]

-- At either end, the same comparison stays accessible to a transported
-- probe. In particular the acting profile compares as before to its result.
theorem witness (a z : P n) : B a (T a z) = B a z := by
  rw [shift,pairD_self D sym diag];simp

-- If both current values are turned independently by the other's old value
-- the pair loses its mutual contrast. This does not identify two participants.
theorem simultaneous {x y : P n} (h : B x y = true) :
    B (T y x) (T x y) = false := by
  obtain ⟨_,_,_,e,f⟩ := active D sym diag h
  rw [f,e,pairD_self D sym diag]

-- With no direction label, a single positive update in an active pair
-- already defeats EVERY nonconstant question of the first old profile
-- on that pair's triangle, even if BOTH current slots can be observed.
def Step (w z : P n × P n) : Prop :=
  z = (T w.2 w.1,w.2) ∨ z = (w.1,T w.1 w.2)

theorem collide {X : Type} (q : P n → X)
    (recover : ∀ u v s t, B u v = true → B s t = true →
      ∀ z, Step D (u,v) z → Step D (s,t) z → q u = q s)
    {x y : P n} (h : B x y = true) : q x = q y := by
  obtain ⟨hx,hy,_,e,f⟩ := active D sym diag h
  have ye : T (x +ₒ y) x = y := congrArg Prod.fst (cycle D sym diag h).2.1
  exact recover x y y (x +ₒ y) h (by rw [pairD_symm D sym];exact hy)
    (x,x +ₒ y) (.inr (by simp [e]))
    (.inl (by simp only [Prod.mk.injEq,and_true];exact (undo D sym diag (x +ₒ y) x).symm.trans (congrArg (T (x +ₒ y)) ye)))

-- Common positive neighbours connect all active profiles, even for
-- degenerate D. Only actors actually available in the full span are used.
omit sym diag in
theorem common {x y : P n} (hx : ∃ r, B x r = true) (hy : ∃ s, B y s = true) :
    ∃ z, B x z = true ∧ B y z = true := by
  obtain ⟨r,hr⟩ := hx
  obtain ⟨s,hs⟩ := hy
  cases e : B y r with
  | true => exact ⟨r,hr,e⟩
  | false =>
    cases k : B x s with
    | true => exact ⟨s,k,hs⟩
    | false => exact ⟨r +ₒ s,by rw [Routing.addR,hr,k];rfl,by rw [Routing.addR,e,hs];rfl⟩

theorem only_constant {X : Type} (q : P n → X)
    (recover : ∀ u v s t, B u v = true → B s t = true →
      ∀ z, Step D (u,v) z → Step D (s,t) z → q u = q s)
    {x y : P n} (hx : ∃ r, B x r = true) (hy : ∃ s, B y s = true) : q x = q y := by
  obtain ⟨z,xz,yz⟩ := common D hx hy
  exact (collide D sym diag q recover xz).trans (collide D sym diag q recover yz).symm

#print axioms common
#print axioms only_constant
#print axioms native
#print axioms undo
#print axioms iso
#print axioms add_turn
#print axioms pass_keeps
#print axioms active
#print axioms rotation
#print axioms cycle
#print axioms displacement
#print axioms factors
#print axioms no_fixed_factor
#print axioms symmetry
#print axioms witness
#print axioms simultaneous
#print axioms collide
end SelfAction
