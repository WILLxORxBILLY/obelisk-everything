/-!
On the three meanings of one pair, a single cyclic change of names
forces transport from both sides when each fibre has two readings and
each maker can be recovered given the other. Only distinct meanings fire.
Lean 4.15.0, core only.
-/
namespace Binary
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 4000

inductive M where
  | X | Y | Z
  deriving DecidableEq
open M
abbrev S := M × Bool
abbrev Rule := M → M → Bool → Bool → Bool

def next : M → M
  | X => Y | Y => Z | Z => X

def third : M → M → M
  | X,Y | Y,X => Z
  | Y,Z | Z,Y => X
  | Z,X | X,Z => Y
  | i,_ => i

def mul (f : Rule) (x y : S) : S :=
  (third x.1 y.1, f x.1 y.1 x.2 y.2)

/-- For each active ordered pair the two rows and two columns are injective. -/
def Lossless (f : Rule) : Prop :=
  ∀ i j, i ≠ j → (∀ p, f i j p false ≠ f i j p true) ∧
    (∀ q, f i j false q ≠ f i j true q)

def Perm (σ : M → M) := ∀ i j, i ≠ j → σ i ≠ σ j

def Preserves (f : Rule) (F : S → S) := ∀ x y : S, x.1 ≠ y.1 →
  F (mul f x y) = mul f (F x) (F y)

/-- An arbitrary lift on the six states, allowing independent changes of
bit names in all three fibres. Injectivity on each fibre is bijectivity. -/
def Lift (f : Rule) (σ : M → M) := ∃ F : S → S,
  (∀ x, (F x).1 = σ x.1) ∧ (∀ i, (F (i,false)).2 ≠ (F (i,true)).2) ∧ Preserves f F

def All (f : Rule) := ∀ σ, Perm σ → Lift f σ

/-- false places the actor on the right, true on the left. -/
def turn (f : Rule) (left : Bool) (a x : S) : S :=
  if x.1 = a.1 then x else if left then mul f a x else mul f x a

def Carry (f : Rule) (left : Bool) := ∀ a, Preserves f (turn f left a)

def normal (u v : Bool) : Rule :=
  fun i j p q => (p ^^ q ^^ (if j = next i then u else v))

def Form (f : Rule) := ∃ u v : Bool, ∀ i j, i ≠ j → ∀ p q, f i j p q = normal u v i j p q

variable {f : Rule}

/-- The two-bit truth table reduction of Step 106. -/
theorem affine (l : Lossless f) (i j : M) (h : i ≠ j) (p q : Bool) :
    f i j p q = (p ^^ q ^^ f i j false false) := by
  have e : ∀ a b c d : Bool, a ≠ b → c ≠ d → a ≠ c →
      b = (!a) ∧ c = (!a) ∧ d = a := by decide
  obtain ⟨r,s⟩ := l i j h
  obtain ⟨b,c,d⟩ := e _ _ _ _ (r false) (r true) (s false)
  cases p <;> cases q <;> simp [b,c,d]

private theorem name {p q : Bool} (h : p ≠ q) (b : Bool) :
    (if b then q else p) = (b ^^ p) := by
  revert h
  cases p <;> cases q <;> cases b <;> decide

private theorem three (s : M → Bool) (i j : M) (h : i ≠ j) :
    (s i ^^ s j ^^ s (third i j)) = (s X ^^ s Y ^^ s Z) := by
  cases i <;> cases j <;> first | exact (h rfl).elim |
    (simp only [third] <;> cases s X <;> cases s Y <;> cases s Z <;> rfl)

/-- A cyclic relabeling shifts all six constants by the same bit.
Its third power cannot shift them. -/
theorem of_rotation (l : Lossless f) (lift : Lift f next) : Form f := by
  obtain ⟨F,mean,ren,prod⟩ := lift
  let s (i : M) := (F (i,false)).2
  have bit (i : M) (p : Bool) : (F (i,p)).2 = (p ^^ s i) := by
    have h := name (ren i) p
    cases p <;> exact h
  let k := s X ^^ s Y ^^ s Z
  have shift (i j : M) (ne : i ≠ j) :
      f (next i) (next j) false false = (f i j false false ^^ k) := by
    have key := congrArg Prod.snd (prod (i,false) (j,false) ne)
    change (F (third i j, f i j false false)).2 =
      f (F (i,false)).1 (F (j,false)).1 (s i) (s j) at key
    have hn : next i ≠ next j := by
      revert ne
      cases i <;> cases j <;> decide
    rw [bit,mean,mean,affine l (next i) (next j) hn] at key
    unfold k
    rw [← three s i j ne]
    exact (show ∀ a b c d e : Bool, (a ^^ b) = (c ^^ d ^^ e) →
        e = (a ^^ (c ^^ d ^^ b)) by decide) _ _ _ _ _ key
  have a := shift X Y (by decide)
  have b := shift Y Z (by decide)
  have c := shift Z X (by decide)
  have kk := (show ∀ u v w k : Bool, v = (u ^^ k) → w = (v ^^ k) →
    u = (w ^^ k) → k = false by decide) _ _ _ _ a b c
  have eq (i j : M) (ne : i ≠ j) :
      f (next i) (next j) false false = f i j false false := by
    rw [shift i j ne,kk,Bool.xor_false]
  have h1 := eq X Y (by decide)
  have h2 := eq Y Z (by decide)
  have h3 := eq Y X (by decide)
  have h4 := eq Z Y (by decide)
  simp only [next] at h1 h2 h3 h4
  refine ⟨f X Y false false,f Y X false false,?_⟩
  intro i j ne p q
  rw [affine l i j ne]
  cases i <;> cases j <;> first | exact (ne rfl).elim | simp [normal,next,h1,h2,h3,h4]

local instance allM {p : M → Prop} [DecidablePred p] :
    Decidable (∀ i, p i) :=
  decidable_of_iff (p X ∧ p Y ∧ p Z)
    ⟨fun h i => by cases i; exact h.1; exact h.2.1; exact h.2.2,
      fun h => ⟨h X,h Y,h Z⟩⟩

local instance allS {p : S → Prop} [DecidablePred p] :
    Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i b, p (i,b))
    ⟨fun h x => h x.1 x.2,fun h i b => h (i,b)⟩

def swap (i j : M) : M := if j = i then j else third j i

private theorem swap_perm : ∀ i, Perm (swap i) := by unfold Perm; decide

private theorem active : ∀ (i : M) (l : Bool) (j : M),
    (if j = i then j else if l then third i j else third j i) = swap i j := by decide

theorem direction (f : Rule) (left : Bool) (a x : S) :
    (turn f left a x).1 = swap a.1 x.1 := by
  unfold turn
  split
  · rename_i e; simp [swap,e]
  · rename_i e
    have h := active a.1 left x.1
    cases left <;> simpa [e] using h

private theorem carry_normal : ∀ (u v left : Bool), Carry (normal u v) left := by
  unfold Carry Preserves
  decide

theorem of_form (h : Form f) (left : Bool) : Carry f left := by
  obtain ⟨u,v,eq⟩ := h
  have products (x y : S) (ne : x.1 ≠ y.1) :
      mul f x y = mul (normal u v) x y := by
    unfold mul
    rw [eq _ _ ne]
  have turns (a x : S) : turn f left a x = turn (normal u v) left a x := by
    unfold turn
    by_cases e : x.1 = a.1
    · simp [e]
    simp [e,products x a e,products a x (Ne.symm e)]
  intro a x y ne
  have moved : (turn f left a x).1 ≠ (turn f left a y).1 := by
    rw [direction,direction]
    exact swap_perm _ _ _ ne
  rw [products x y ne,products _ _ moved,turns,turns,turns]
  exact carry_normal u v left a x y ne

/-- Carry gives a lift of each transposition by using an actual actor. -/
theorem lift_swap (l : Lossless f) {left : Bool} (h : Carry f left) (i : M) :
    Lift f (swap i) := by
  refine ⟨turn f left (i,false),direction f left (i,false),?_,h (i,false)⟩
  intro j
  by_cases e : j = i
  · simp [turn,e]
  cases left
  · simpa [turn,e,mul] using (l j i e).2 false
  · simpa [turn,e,mul] using (l i j (Ne.symm e)).1 false

theorem compose {σ τ : M → M} (p : Perm σ) (s : Lift f σ) (t : Lift f τ) :
    Lift f (fun i => τ (σ i)) := by
  obtain ⟨F,mF,bF,oF⟩ := s
  obtain ⟨G,mG,bG,oG⟩ := t
  refine ⟨fun x => G (F x),fun x => (mG _).trans (congrArg τ (mF x)),?_,?_⟩
  · intro i
    have e (b : Bool) : F (i,b) = (σ i,(F (i,b)).2) := Prod.ext (mF _) rfl
    change (G (F (i,false))).2 ≠ (G (F (i,true))).2
    rw [e false,e true]
    have ne := bF i
    revert ne
    cases (F (i,false)).2 <;> cases (F (i,true)).2
    · exact fun h => (h rfl).elim
    · exact fun _ => bG _
    · exact fun _ => Ne.symm (bG _)
    · exact fun h => (h rfl).elim
  · intro x y ne
    change G (F (mul f x y)) = mul f (G (F x)) (G (F y))
    rw [oF _ _ ne]
    apply oG
    rw [mF,mF]
    exact p _ _ ne

/-- A permutation of the meanings is the identity, one swap or two.
The product-preserving relabelings need only exist separately. -/
theorem all_of_carry (l : Lossless f) {left : Bool} (h : Carry f left) : All f := by
  have one := lift_swap l h
  have two (i j : M) := compose (swap_perm i) (one i) (one j)
  have cases3 : ∀ i j k : M, i ≠ j → i ≠ k → j ≠ k →
      (i = X ∧ j = Y ∧ k = Z) ∨ (i = X ∧ j = Z ∧ k = Y) ∨
      (i = Z ∧ j = Y ∧ k = X) ∨ (i = Y ∧ j = X ∧ k = Z) ∨
      (i = Y ∧ j = Z ∧ k = X) ∨ (i = Z ∧ j = X ∧ k = Y) := by decide
  intro σ p
  have by_values (τ : M → M) (t : Lift f τ)
      (e : σ X = τ X ∧ σ Y = τ Y ∧ σ Z = τ Z) : Lift f σ := by
    have same : σ = τ := by
      funext i
      cases i
      · exact e.1
      · exact e.2.1
      · exact e.2.2
    rw [same]
    exact t
  rcases cases3 _ _ _ (p X Y (by decide)) (p X Z (by decide)) (p Y Z (by decide)) with
    e|e|e|e|e|e
  · exact by_values _ (two X X) e
  · exact by_values _ (one X) e
  · exact by_values _ (one Y) e
  · exact by_values _ (one Z) e
  · exact by_values _ (two X Z) e
  · exact by_values _ (two Z X) e

theorem rotation_iff (l : Lossless f) : Lift f next ↔ Form f :=
  ⟨of_rotation l,fun h => all_of_carry l (of_form h false) next (by unfold Perm; decide)⟩

theorem all_iff (l : Lossless f) : All f ↔ Lift f next :=
  ⟨fun h => h next (by unfold Perm; decide),fun h => all_of_carry l (of_form (of_rotation l h) false)⟩

theorem carry_iff (l : Lossless f) (left : Bool) : Carry f left ↔ Lift f next :=
  ⟨fun h => (all_iff l).mp (all_of_carry l h),fun h => of_form (of_rotation l h) left⟩

theorem both (l : Lossless f) (h : Lift f next) : Carry f false ∧ Carry f true :=
  ⟨(carry_iff l false).mpr h,(carry_iff l true).mpr h⟩

/-- Generation from two given states. Silent pairs create nothing. -/
inductive Reached (f : Rule) (p q : Bool) : S → Prop where
  | first : Reached f p q (X,p)
  | second : Reached f p q (Y,q)
  | fire {x y : S} : Reached f p q x → Reached f p q y → x.1 ≠ y.1 →
      Reached f p q (mul f x y)

def chosen (p q u : Bool) : M → Bool
  | X => p | Y => q | Z => p ^^ q ^^ u

/-- In the order-blind case exactly one state per meaning is reachable. -/
theorem three_reached (p q u : Bool)
    (rule : ∀ i j, i ≠ j → ∀ a b, f i j a b = (a ^^ b ^^ u)) (x : S) :
    Reached f p q x ↔ x.2 = chosen p q u x.1 := by
  have close : ∀ i j : M, i ≠ j →
      (chosen p q u i ^^ chosen p q u j ^^ u) = chosen p q u (third i j) := by
    revert p q
    cases u <;> decide
  constructor
  · intro h
    induction h with
    | first => rfl
    | second => rfl
    | @fire x y _ _ ne hx hy =>
      change f x.1 y.1 x.2 y.2 = chosen p q u (third x.1 y.1)
      rw [rule _ _ ne,hx,hy]
      exact close _ _ ne
  · obtain ⟨i,b⟩ := x
    change b = chosen p q u i → _
    intro e
    subst b
    cases i
    · exact .first
    · exact .second
    · have z : Reached f p q (mul f (X,p) (Y,q)) :=
        .fire .first .second (by intro h; cases h)
      change Reached f p q (Z,f X Y p q) at z
      rw [rule X Y (by decide)] at z
      exact z

private theorem two {P : Bool → Prop} {a b : Bool} (ne : a ≠ b) (ha : P a) (hb : P b)
    (c : Bool) : P c := by
  rcases (show ∀ i j k : Bool, i ≠ j → k = i ∨ k = j by decide) _ _ c ne with h|h
  · rw [h]; exact ha
  · rw [h]; exact hb

/-- Distinguishing the first two orders suffices to reach the six states,
even before imposing any symmetry. -/
theorem six_reached (l : Lossless f) (p q : Bool) (different : f X Y p q ≠ f Y X q p) :
    ∀ x, Reached f p q x := by
  have z (b : Bool) : Reached f p q (Z,b) :=
    two (P := fun r => Reached f p q (Z,r)) different
      (Reached.fire Reached.first Reached.second (by intro h; cases h))
      (Reached.fire Reached.second Reached.first (by intro h; cases h)) b
  rintro ⟨i,b⟩
  cases i
  · exact two (P := fun r => Reached f p q (X,r)) ((l Y Z (by decide)).1 q)
      (Reached.fire Reached.second (z false) (by intro h; cases h))
      (Reached.fire Reached.second (z true) (by intro h; cases h)) b
  · exact two (P := fun r => Reached f p q (Y,r)) ((l X Z (by decide)).1 p)
      (Reached.fire Reached.first (z false) (by intro h; cases h))
      (Reached.fire Reached.first (z true) (by intro h; cases h)) b
  · exact z b

theorem reached_iff (l : Lossless f) (h : Lift f next) (p q : Bool) :
    (∀ x, Reached f p q x) ↔ f X Y p q ≠ f Y X q p := by
  refine ⟨?_,six_reached l p q⟩
  intro all eq
  obtain ⟨u,v,t⟩ := of_rotation l h
  rw [t X Y (by decide),t Y X (by decide)] at eq
  have e := (show ∀ a b c d : Bool, (a ^^ b ^^ c) = (b ^^ a ^^ d) → c = d
    by decide) p q u v eq
  subst v
  have rule (i j : M) (ne : i ≠ j) (a b : Bool) : f i j a b = (a ^^ b ^^ u) := by
    rw [t i j ne]
    simp [normal]
  have impossible : (!p) = p :=
    (three_reached p q u rule (X,!p)).mp (all (X,!p))
  cases p <;> contradiction

/-- No particular permutation is prescribed. Any meaning can be sent
to any other by some lift of a permutation. -/
def Transitive (f : Rule) := ∀ i j : M, ∃ σ : M → M, Perm σ ∧ Lift f σ ∧ σ i = j

theorem transitive_iff (l : Lossless f) : Transitive f ↔ Lift f next := by
  constructor
  · intro h
    obtain ⟨σ,p,s,x⟩ := h X Y
    obtain ⟨τ,q,t,y⟩ := h X Z
    have key : ∀ a b c d : M, Y ≠ a → Y ≠ b → a ≠ b → Z ≠ c → Z ≠ d → c ≠ d →
        (a = Z ∧ b = X) ∨ (c = X ∧ d = Y) ∨ (a = X ∧ b = Z ∧ c = Y ∧ d = X) := by
      decide
    have e := key (σ Y) (σ Z) (τ Y) (τ Z) (x ▸ p X Y (by decide))
      (x ▸ p X Z (by decide)) (p Y Z (by decide)) (y ▸ q X Y (by decide))
      (y ▸ q X Z (by decide)) (q Y Z (by decide))
    rcases e with ⟨a,b⟩|⟨c,d⟩|⟨a,b,c,d⟩
    · have eq : σ = next := by
        funext i
        cases i <;> assumption
      exact eq ▸ s
    · have eq : (fun i => τ (τ i)) = next := by
        funext i
        cases i <;> simp [y,c,d,next]
      exact eq ▸ compose q t t
    · have eq : (fun i => τ (σ i)) = next := by
        funext i
        cases i <;> simp [x,y,a,b,c,d,next]
      exact eq ▸ compose p s t
  · intro h i j
    let σ := swap (third i j)
    exact ⟨σ,swap_perm _,(all_iff l).mpr h σ (swap_perm _),by
      unfold σ
      cases i <;> cases j <;> rfl⟩

/-- Both classes are realized. Reversal distinguishes every active pair
exactly when the two orientation constants differ. -/
theorem examples (u v : Bool) :
    Lossless (normal u v) ∧ All (normal u v) ∧
    ∀ i j, i ≠ j → ∀ p q, (normal u v i j p q ≠ normal u v j i q p ↔ u ≠ v) := by
  have loss : Lossless (normal u v) := by
    intro i j _
    unfold normal
    generalize (if j = next i then u else v) = k
    cases k <;> decide
  have form : Form (normal u v) := ⟨u,v,fun _ _ _ _ _ => rfl⟩
  refine ⟨loss,all_of_carry loss (of_form form false),?_⟩
  clear loss form
  revert u v
  decide

#print axioms affine
#print axioms of_rotation
#print axioms of_form
#print axioms lift_swap
#print axioms compose
#print axioms all_of_carry
#print axioms rotation_iff
#print axioms all_iff
#print axioms carry_iff
#print axioms both
#print axioms three_reached
#print axioms six_reached
#print axioms reached_iff
#print axioms transitive_iff
#print axioms examples
end Binary
