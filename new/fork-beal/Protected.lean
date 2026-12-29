import Std

/- Independent reconstruction from the December 21 Beal display G00308–05.
   No recovered proof text. All divisions are cleared over the integers. -/
namespace ForkBeal
set_option autoImplicit false
set_option maxHeartbeats 1200000

abbrev Wire (X : Type) := X → Bool
abbrev Bank (X : Type) := Wire X → Prop
variable {X Y Z I J : Type}

inductive Free (A : Bank X) : Bank X where
  | raw {u} (h : A u) : Free A u
  | bit (b : Bool) : Free A (fun _ => b)
  | other {u v} (a : Free A u) (b : Free A v) : Free A (fun x => u x ^^ v x)

def adjoin (A : Bank X) (p : Wire X) : Bank X := fun q => A q ∨ q = p
def change (u v : Wire X) : Wire X := fun x => u x && v x

/-- All paid intermediates join the bank permanently. -/
inductive Can : Bank X → Nat → (I → Wire X) → Prop where
  | done {A O} (h : ∀ i, Free A (O i)) : Can A 0 O
  | pay {A O n u v} (hu : Free A u) (hv : Free A v)
      (rest : Can (adjoin A (change u v)) n O) : Can A (n+1) O

variable {A : Bank X} {B : Bank Y} {n r d : Nat} {O : I → Wire X}

theorem Free.sub {u : Wire X} (p : Free A u) (f : Y → X)
    (h : ∀ v, A v → Free B (fun y => v (f y))) : Free B (fun y => u (f y)) := by
  induction p with
  | raw hv => exact h _ hv
  | bit b => exact .bit b
  | other _ _ a b => exact a.other b

theorem Free.extend {u w : Wire X} (p : Free A u) : Free (adjoin A w) u :=
  p.sub id (fun _ h => .raw (.inl h))

theorem Can.sub (p : Can A n O) (f : Y → X) (j : J → I)
    (h : ∀ v, A v → Free B (fun y => v (f y))) :
    Can B n (fun i y => O (j i) (f y)) := by
  induction p generalizing B with
  | done a => exact .done (fun i => (a _).sub f h)
  | pay a b _ ih =>
    apply Can.pay (a.sub f h) (b.sub f h)
    apply ih
    rintro v (hv|rfl)
    · exact (h _ hv).extend
    · exact .raw (.inr rfl)

/-- Unnormalized sum over the private coordinates. Only translation
invariance, additivity and nonzero mass are used. -/
structure Pool (Z : Type) where
  add : Z → Z → Z
  size : Int
  sum : (Z → Int) → Int
  point : Z
  pos : 0 < size
  const : ∀ k, sum (fun _ => k) = size * k
  linear : ∀ f g, sum (fun z => f z + g z) = sum f + sum g
  shift : ∀ f v, sum (fun z => f (add z v)) = sum f

variable {P : Pool Z}

abbrev Linear (P : Pool Z) (h : Wire Z) := ∀ z v, h (P.add z v) = (h z ^^ h v)
def Mix (A : Bank X) (P : Pool Z) : Bank (X × Z) := fun q =>
  ∃ a h, Free A a ∧ Linear P h ∧ ∀ x z, q (x,z) = (a x ^^ h z)

theorem Mix.lift {a : Wire X} (h : Free A a) : Mix A P (fun t => a t.1) :=
  ⟨a,fun _ => false,h,fun _ _ => rfl,fun _ _ => (Bool.xor_false _).symm⟩

theorem Mix.other {u v} (l : Mix A P u) (r : Mix A P v) :
    Mix A P (fun t => u t ^^ v t) := by
  obtain ⟨a,h,ha,lh,eh⟩ := l
  obtain ⟨b,k,hb,lk,ek⟩ := r
  have perm (x y z w : Bool) : ((x ^^ y) ^^ (z ^^ w)) = ((x ^^ z) ^^ (y ^^ w)) := by decide +kernel +revert
  refine ⟨_,fun z => h z ^^ k z,ha.other hb,?_,?_⟩
  · intro z d
    simp only [lh z d,lk z d];exact perm _ _ _ _
  · intro x z
    simp only [eh,ek];exact perm _ _ _ _

theorem Mix.close {u} (h : Free (Mix A P) u) : Mix A P u := by
  induction h with
  | raw a => exact a
  | bit b => exact Mix.lift (.bit b)
  | other _ _ a b => exact a.other b

theorem Mix.extend {u w} (p : Mix A P u) : Mix (adjoin A w) P u := by
  obtain ⟨a,h,ha,lh,e⟩ := p
  exact ⟨a,h,ha.extend,lh,e⟩

def pack (F : I → Wire X) (G : Wire (X × Z)) : Option I → Wire (X × Z)
  | none => G
  | some i => fun t => F i t.1

def Lower (A : Bank X) (F : I → Wire X) (r : Nat) := ∀ n, Can A n F → r ≤ n
variable {F : I → Wire X} {G : Wire (X × Z)}

theorem slice (lo : Lower A F r) (p : Can (Mix A P) n (pack F G)) : r ≤ n := by
  apply lo n
  apply Can.sub p (fun x => (x,P.point)) some
  rintro v ⟨a,h,ha,_,e⟩
  simp only [e]
  exact ha.other (.bit _)


def sign (b : Bool) : Int := if b then -1 else 1
def bias (P : Pool Z) (g : Wire Z) := P.sum (fun z => sign (g z))
def Dyad (P : Pool Z) (d : Nat) (g : Wire Z) :=
  ∃ k : Int, 2^d * bias P g = P.size * k

theorem affine {u} (h : Mix A P u) (x : X) : Dyad P d (fun z => u (x,z)) := by
  obtain ⟨a,g,_,l,e⟩ := h
  by_cases hit : ∃ v, g v = true
  · obtain ⟨v,hv⟩ := hit
    have z : (fun z => sign (u (x,z)) + sign (u (x,P.add z v))) = (fun _ => (0:Int)) := by
      funext z
      simp only [e,l z v,hv]
      cases a x <;> cases g z <;> decide
    have t := congrArg P.sum z
    rw [P.linear, P.shift (fun z => sign (u (x,z))) v, P.const, Int.mul_zero] at t
    refine ⟨0,?_⟩
    have p : P.sum (fun z => sign (u (x,z))) = 0 := by omega
    simp only [bias,p,Int.mul_zero]
  · have zero (v) : g v = false := Bool.not_eq_true _ |>.mp (fun h => hit ⟨v,h⟩)
    refine ⟨2^d * sign (a x),?_⟩
    simp only [bias,e,zero,Bool.xor_false,P.const]
    exact Int.mul_left_comm _ _ _

/-- Set a selected affine wire to b by a translation of the private coordinates. -/
def force (P : Pool Z) (u : Wire (X × Z)) (v : Z) (b : Bool) (t : X × Z) :=
  (t.1, if u t ^^ b then P.add t.2 v else t.2)

theorem stable {u w} (l : Mix A P u) (m : Mix A P w) (v : Z) (b : Bool) :
    Mix A P (fun t => w (force P u v b t)) := by
  obtain ⟨a,g,f,gL,e⟩ := m
  cases h : g v with
  | false =>
    have eq : (fun t => w (force P u v b t)) = w := by
      funext ⟨x,z⟩
      simp only [force,e]
      split <;> simp [gL z v,h]
    rw [eq]
    exact ⟨a,g,f,gL,e⟩
  | true =>
    have eq : (fun t => w (force P u v b t)) = (fun t => w t ^^ (u t ^^ b)) := by
      funext ⟨x,z⟩
      simp only [force,e]
      cases (u (x,z) ^^ b)
      · exact (Bool.xor_false _).symm
      · simp only [ite_true,gL z v,h]; exact (Bool.xor_assoc _ _ _).symm
    rw [eq]
    exact Mix.other ⟨a,g,f,gL,e⟩ (l.other (Mix.lift (.bit b)))

abbrev Toggles (P : Pool Z) (u : Wire (X × Z)) (v : Z) :=
  ∀ x z, u (x,P.add z v) = !(u (x,z))

theorem dichotomy {u} (m : Mix A P u) :
    (∃ v, Toggles P u v) ∨ (∃ a, Free A a ∧ u = fun t => a t.1) := by
  obtain ⟨a,g,f,l,e⟩ := m
  by_cases hit : ∃ v, g v = true
  · obtain ⟨v,hv⟩ := hit
    left
    refine ⟨v,fun x z => ?_⟩
    simp only [e,l z v,hv]; rw [← Bool.xor_assoc,Bool.xor_true]
  · right
    refine ⟨a,f,?_⟩
    funext ⟨x,z⟩
    have zero : g z = false := Bool.not_eq_true _ |>.mp (fun h => hit ⟨z,h⟩)
    simp only [e,zero,Bool.xor_false]

theorem dropGate {u w v} (l : Mix A P u) (m : Mix A P w) (h : Toggles P u v)
    (p : Can (adjoin (Mix A P) (change u w)) n (pack F G)) (b : Bool) :
    Can (Mix A P) n (pack F (fun t => G (force P u v b t))) := by
  have tr : pack F (fun t => G (force P u v b t)) =
      fun i t => pack F G i (force P u v b t) := by funext i; cases i <;> rfl
  rw [tr]
  apply Can.sub p (force P u v b) id
  rintro a (ha|rfl)
  · exact .raw (stable l ha v b)
  · have eu : ∀ t, u (force P u v b t) = b := by
      rintro ⟨x,z⟩
      simp only [force]
      cases b <;> cases hz : u (x,z) <;> simp [h x z,hz]
    simp only [change,eu]
    cases b
    · simp only [Bool.false_and]; exact .bit false
    · simp only [Bool.true_and]; exact .raw (stable l m v true)


theorem joined {u : Wire (X × Z)} {v : Z} (x : X)
    (q : ∀ b, Dyad P d (fun z => G (force P u v b (x,z)))) :
    Dyad P (d+1) (fun z => G (x,z)) := by
  obtain ⟨k,e⟩ := q false
  obtain ⟨l,f⟩ := q true
  have sum :
      bias P (fun z => G (force P u v false (x,z))) +
      bias P (fun z => G (force P u v true (x,z))) =
      2 * bias P (fun z => G (x,z)) := by
    unfold bias
    rw [←P.linear,Int.two_mul]
    conv => rhs; rhs; rw [←P.shift _ v]
    rw [←P.linear]
    congr 1
    funext z
    simp only [force]
    cases u (x,z)
    · rfl
    · exact Int.add_comm _ _
  refine ⟨k+l,?_⟩
  rw [Int.pow_succ,Int.mul_assoc,←sum,Int.mul_add,e,f,Int.mul_add]


theorem denominator (x : X) (lo : Lower A F r)
    (p : Can (Mix A P) n (pack F G)) (room : n ≤ r + d) :
    Dyad P d (fun z => G (x,z)) := by
  induction n generalizing A r G d with
  | zero =>
    cases p with
    | done h => exact affine (Mix.close (h none)) x
  | succ n ih =>
    have cut {u w : Wire (X × Z)} (a : Mix A P u) (b : Mix A P w)
        (sel : ∃ v, Toggles P u v)
        (tail : Can (adjoin (Mix A P) (change u w)) n (pack F G)) :
        Dyad P d (fun z => G (x,z)) := by
      obtain ⟨v,t⟩ := sel
      have l := slice lo (dropGate a b t tail true)
      cases d with
      | zero => omega
      | succ d =>
        apply joined (u:=u) (v:=v) x
        intro i
        exact ih lo (dropGate a b t tail i) (by omega)
    cases p with
    | @pay _ _ _ u v a b tail =>
      have ma := Mix.close a
      have mb := Mix.close b
      rcases dichotomy ma with s|⟨f,hf,rfl⟩
      · exact cut ma mb s tail
      rcases dichotomy mb with s|⟨g,hg,rfl⟩
      · apply cut mb ma s
        have sw (i j : Wire (X × Z)) : change i j = change j i :=
          funext (fun _ => Bool.and_comm _ _)
        rw [sw]; exact tail
      have lower : Lower (adjoin A (change f g)) F (r-1) := by
        intro k q
        have z := lo (k+1) (.pay hf hg q)
        omega
      apply ih lower _ (by omega)
      apply Can.sub tail id id
      rintro u (hu|rfl)
      · exact .raw hu.extend
      · exact .raw (Mix.lift (P:=P) (A:=adjoin A (change f g)) (a:=change f g) (.raw (.inr rfl)))

theorem price {g : Wire Z} {p : Nat} {u : Int} (h : Dyad P d g)
    (exactMean : 2^p * bias P g = P.size * (2*u+1)) : p ≤ d := by
  obtain ⟨k,eq⟩ := h
  apply Nat.le_of_not_gt; intro h
  have split : p = d + (p-d-1+1) := by omega
  rw [split,Int.pow_add,Int.mul_comm ((2:Int)^d),Int.mul_assoc,eq,Int.mul_left_comm] at exactMean
  have t := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt P.pos) exactMean
  rw [Int.pow_succ,Int.mul_comm _ 2,Int.mul_assoc] at t
  omega

theorem protectedCost (x : X) {p : Nat} {u : Int} (lo : Lower A F r)
    (exactMean : 2^p * bias P (fun z => G (x,z)) = P.size * (2*u+1))
    (prog : Can (Mix A P) n (pack F G)) : r + p ≤ n := by
  have h := slice lo prog
  have k := price (denominator (d:=n-r) x lo prog (by omega)) exactMean
  omega


#print axioms Free.sub
#print axioms Can.sub
#print axioms affine
#print axioms stable
#print axioms dropGate
#print axioms joined
#print axioms denominator
#print axioms price
#print axioms protectedCost

end ForkBeal
