import Slice
open Preservation ObeliskDictionary
namespace Price
variable {n : Nat} {ι : Type}
local notation "Z" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

variable {L K V : List (P n)} {a b : Wire n} {d : P n}
-- A basis of available input and previously paid wires. Free constants
-- are deliberately allowed in the lower bound.
abbrev Bank (n : Nat) := Wire n → Prop
inductive Free (S : Bank n) : Wire n → Prop where
  | given {f} : S f → Free S f
  | const (c : Bool) : Free S (fun _ => c)
  | sum {f g} : Free S f → Free S g → Free S (fun x => f x ^^ g x)

def extend (S : Bank n) (a b : Wire n) : Bank n :=
  fun f => S f ∨ f = (fun x => a x && b x)

inductive Program : Bank n → Nat → (ι → Wire n) → Prop where
  | out {S o} : (∀ i, Free S (o i)) → Program S 0 o
  | pay {S a b k o} : Free S a → Free S b → Program (extend S a b) k o → Program S (k+1) o

variable {S U : Bank n} {o : ι → Wire n} {k : Nat}

theorem freeFlat (h : ∀ f, S f → Flat L f) (p : Free S a) : Flat L a := by
  induction p with
  | given g => exact h _ g
  | const c => intro _ _ _ _;simp
  | sum _ _ i j => exact flatX i j

theorem freeDir (h : ∀ f, S f → Dir L f) (p : Free S a) : Dir L a := by
  induction p with
  | given g => exact h _ g
  | const c => intro _ _ _;simp
  | sum _ _ i j => exact dirX i j

theorem liftFree {f : Wire n} (p : Free S a) : Free (extend S b f) a := by
  induction p with
  | given g => exact .given (.inl g)
  | const c => exact .const c
  | sum _ _ i j => exact .sum i j

theorem mapFree (g : P n → P n)
    (f : ∀ a, S a → Free U (fun x => a (g x))) (p : Free S a) :
    Free U (fun x => a (g x)) := by
  induction p with
  | given m => exact f _ m
  | const c => exact .const c
  | sum _ _ i j => exact .sum i j

theorem mapProgram (g : P n → P n) (p : Program S k o)
    (f : ∀ a, S a → Free U (fun x => a (g x))) :
    Program U k (fun i x => o i (g x)) := by
  induction p generalizing U with
  | out h => exact .out (fun i => mapFree g f (h i))
  | pay l r _ ih =>
    refine .pay (mapFree g f l) (mapFree g f r) (ih ?_)
    rintro a (h|rfl)
    · exact liftFree (f _ h)
    · exact .given (.inr rfl)

-- If distinct inputs differing by d collide only on K, all points of
-- the final affine slice lie in K.
def Detect (K V : List (P n)) (o : ι → Wire n) :=
  (∀ i, ∀ x ∈ K, o i x = o i Z) ∧
  ∀ d ∈ V, d ≠ Z → ∀ x, (∀ i, o i x = o i (x +ₒ d)) → x ∈ K

theorem slice_bound (p : Program S k o) (s : Sub L) (m : d ∈ L)
    (f : ∀ a, S a → Flat L a) (gap : d ≠ Z) (w : d ∈ V) (v : V ⊆ K)
    (dct : Detect K V o) :
    L.length ≤ 2 ^ k * K.length := by
  induction p generalizing L with
  | out h =>
    have sub : L ⊆ K := by
      intro x u
      apply dct.2 d w gap x
      intro i
      rw [freeFlat f (h i) x u d m,dct.1 i d (v w),Bool.xor_assoc,Bool.xor_self,Bool.xor_false]
    simpa using s.nd.length_le_of_subset sub
  | pay l r _ ih =>
    obtain ⟨J,c,u,b,sz,q⟩ := slice s m (freeFlat f l) (freeFlat f r)
    have m1 := ih c b (by
      rintro a (h|rfl)
      · exact fun x i y j => f _ h x (u i) y (u j)
      · exact q) dct
    rw [Nat.pow_succ,Nat.mul_comm _ 2,Nat.mul_assoc]
    exact Nat.le_trans sz (Nat.mul_le_mul_left 2 m1)


def pin (f : Wire n) (d : P n) (x : P n) := if f x then x +ₒ d else x

theorem remap (q : ∀ f, S f → Dir V f) (i : d ∈ V)
    {f : Wire n} (a0 : Free S f) (x : Wire n) (m : S x) :
    Free S (fun y => x (pin f d y)) := by
  by_cases e : x d = x Z
  · have t : (fun y => x (pin f d y)) = x := by
      funext y
      simp [pin,apply_ite x,q x m y d i,e]
    rw [t]
    exact .given m
  · have t : (fun y => x (pin f d y)) = (fun y => x y ^^ f y) := by
      funext y
      rw [pin]
      split
      · rw [q x m y d i]
        rename_i k
        rw [k]
        revert e;cases x d <;> cases x Z <;> cases x y <;> decide
      · rename_i k; rw [Bool.eq_false_iff.mpr k,Bool.xor_false]
    rw [t]
    exact .sum (.given m) a0

theorem kill (q : ∀ f, S f → Dir V f)
    (i : d ∈ V) {f : Wire n} (e : f d ≠ f Z) (g : Free S f)
    (which : f = a ∨ f = b) (p : Program (extend S a b) k o) :
    Program S k (fun j x => o j (pin f d x)) := by
  have off (x) : f (pin f d x) = false := by
    rw [pin];split
    · rename_i h
      rw [freeDir q g x d i,h]
      revert e;cases f d <;> cases f Z <;> decide
    · exact Bool.eq_false_iff.mpr (by assumption)
  apply mapProgram (pin f d) p
  rintro u (h|rfl)
  · exact remap q i g _ h
  · have t : (fun x => a (pin f d x) && b (pin f d x)) = (fun _ => false) := by
      rcases which with rfl|rfl <;> funext x <;> simp [off]
    rw [t];exact .const _

-- Find the FIRST product reading a remaining hidden direction. Earlier
-- products are invariant along those directions, so they can all be kept.
theorem eliminate (p : Program S k o) (q : ∀ f, S f → Dir V f) :
    (∀ j, Dir V (o j)) ∨
    (∃ t f d, k = t+1 ∧ d ∈ V ∧ f d ≠ f Z ∧ Dir V f ∧
      Program S t (fun j x => o j (pin f d x))) := by
  induction p with
  | out h => exact .inl (fun i => freeDir q (h i))
  | @pay S a b k o u v tail ih =>
    have l := freeDir q u
    have r := freeDir q v
    by_cases h : ∃ d ∈ V, a d ≠ a Z
    · obtain ⟨d,i,e⟩ := h
      exact .inr ⟨k,a,d,rfl,i,e,l,kill q i e u (.inl rfl) tail⟩
    by_cases z : ∃ d ∈ V, b d ≠ b Z
    · obtain ⟨d,i,e⟩ := z
      exact .inr ⟨k,b,d,rfl,i,e,r,kill q i e v (.inr rfl) tail⟩
    have j : ∀ f, extend S a b f → Dir V f := by
      rintro f (h0|rfl)
      · exact q _ h0
      intro x y i
      have f1 : a y = a Z := Classical.byContradiction (fun e => h ⟨y,i,e⟩)
      have f2 : b y = b Z := Classical.byContradiction (fun e => z ⟨y,i,e⟩)
      simp [l x y i,r x y i,f1,f2]
    rcases ih j with w|⟨t,f,d,eq,i,e,fd,smaller⟩
    · exact .inl w
    · exact .inr ⟨t+1,f,d,by rw [eq],i,e,fd,.pay u v smaller⟩

end Price
#print axioms Price.freeFlat
#print axioms Price.freeDir
#print axioms Price.liftFree
#print axioms Price.mapFree
#print axioms Price.mapProgram
#print axioms Price.slice_bound
#print axioms Price.remap
#print axioms Price.kill
#print axioms Price.eliminate
