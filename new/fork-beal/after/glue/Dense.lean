import Init
set_option autoImplicit false
namespace Glue.Dense
set_option maxRecDepth 4000
set_option maxHeartbeats 1000000
variable {A B H : Type}

def cell (p q : Bool) : Nat := if p && q then 1 else 0
def block (p q r s : Bool) : Prop :=
  (p && q && r && s) = false

theorem six : ∀ l m n r s t : Bool,
    block l m r t → block l m s t → block l n r s → block l n s t →
    block m n r s → block m n r t →
    cell l s + cell l t + cell m r + cell m t + cell n r + cell n s ≤ 2 := by
  unfold block
  decide

def mass (L : A → H → Bool) (R : B → H → Bool) (a : A) (b : B) : List H → Nat
  | [] => 0
  | h::hs => cell (L a h) (R b h) + mass L R a b hs

def flat (L : A → H → Bool) (R : B → H → Bool) (K : A → B → Bool) :=
  ∀ i j u v, (K i u ^^ K i v) ≠ (K j u ^^ K j v) →
    ∀ h, block (L i h) (L j h) (R u h) (R v h)

def center (K : A → B → Bool) (a : A) (b : B) (i : A) (u : B) :=
  (K i u ^^ K i b) ^^ (K a u ^^ K a b)

variable {L : A → H → Bool} {R : B → H → Bool} {K : A → B → Bool}

theorem rectangle (f : A → H → Bool) (g : B → H → Bool)
    (ok : ∀ i u h, L i h = true → R u h = true → K i u = (f i h ^^ g u h)) :
    flat L R K := by
  intro i j u v bad h
  unfold block
  cases p : L i h <;> cases q : L j h <;> cases r : R u h <;> cases s : R v h <;>
    first | rfl | skip
  exfalso
  apply bad
  rw [ok i u h p r,ok i v h p s,ok j u h q r,ok j v h q s]
  exact (by decide : ∀ a b c d : Bool, ((a ^^ c) ^^ (a ^^ d)) = ((b ^^ c) ^^ (b ^^ d)))
    _ _ _ _

theorem normalize (ok : flat L R K) (a : A) (b : B) : flat L R (center K a b) := by
  intro i j u v ne
  apply ok
  intro eq
  apply ne
  unfold center
  exact (by decide : ∀ x y z w p q r s t : Bool, (x ^^ y) = (z ^^ w) →
    ((((x ^^ p) ^^ (r ^^ t)) ^^ ((y ^^ p) ^^ (s ^^ t)))) =
    ((((z ^^ q) ^^ (r ^^ t)) ^^ ((w ^^ q) ^^ (s ^^ t))))) _ _ _ _ _ _ _ _ _ eq

theorem strict (ok : flat L R K) (hs : List H)
    (high : ∀ i u, hs.length < 2 * mass L R i u hs) (a i : A) (b u : B) :
    center K a b i u = false := by
  suffices e : (K i u ^^ K i b) = (K a u ^^ K a b) by simp [center,e]
  apply Decidable.byContradiction
  intro ne
  have step (h : H) : cell (L i h) (R u h) + cell (L a h) (R b h) ≤ 1 :=
    (by unfold block; decide : ∀ p q r s : Bool, block p q r s → cell p r + cell q s ≤ 1)
      _ _ _ _ (ok i a u b ne h)
  have sum (xs : List H) : mass L R i u xs + mass L R a b xs ≤ xs.length := by
    induction xs with
    | nil => simp [mass]
    | cons h xs ih =>
      simp only [mass,List.length_cons]
      have := step h
      omega
  have := sum hs
  have v := high i u
  have w := high a b
  omega

theorem exclude (ok : flat L R K) (hs : List H)
    (high : ∀ i u, hs.length < 3 * mass L R i u hs)
    (i j k : A) (u v w : B)
    (a : (K i u ^^ K i w) ≠ (K j u ^^ K j w))
    (b : (K i v ^^ K i w) ≠ (K j v ^^ K j w))
    (c : (K i u ^^ K i v) ≠ (K k u ^^ K k v))
    (d : (K i v ^^ K i w) ≠ (K k v ^^ K k w))
    (e : (K j u ^^ K j v) ≠ (K k u ^^ K k v))
    (f : (K j u ^^ K j w) ≠ (K k u ^^ K k w)) : False := by
  have sum (xs : List H) : mass L R i v xs + mass L R i w xs +
      mass L R j u xs + mass L R j w xs + mass L R k u xs + mass L R k v xs ≤
      2*xs.length := by
    induction xs with
    | nil => simp [mass]
    | cons h xs ih =>
      simp only [mass,List.length_cons]
      have bound := six (L i h) (L j h) (L k h) (R u h) (R v h) (R w h)
        (ok _ _ _ _ a h) (ok _ _ _ _ b h) (ok _ _ _ _ c h) (ok _ _ _ _ d h)
        (ok _ _ _ _ e h) (ok _ _ _ _ f h)
      omega
  have bound := sum hs
  have h1 := high i v
  have h2 := high i w
  have h3 := high j u
  have h4 := high j w
  have h5 := high k u
  have h6 := high k v
  omega

theorem pivot (ok : flat L R K) (hs : List H)
    (high : ∀ i u, hs.length < 3 * mass L R i u hs)
    (a j i : A) (b v u : B)
    (row : ∀ x, K a x = false) (col : ∀ x, K x b = false)
    (one : K j v = true) :
    K i u = (K j u && K i v) := by
  apply Decidable.byContradiction
  intro bad
  cases p : K j u <;> cases q : K i v <;> cases r : K i u <;>
    simp only [p,q,r] at bad <;> try exact (bad rfl).elim
  · apply exclude ok hs high a j i b u v <;> simp [row,col,one,p,q,r]
  · apply exclude ok hs high a j i u b v <;> simp [row,col,one,p,q,r]
  · apply exclude ok hs high a j i v u b <;> simp [row,col,one,p,q,r]
  · apply exclude ok hs high a j i u v b <;> simp [row,col,one,p,q,r]

theorem one_product (ok : flat L R K) (hs : List H)
    (high : ∀ i u, hs.length < 3 * mass L R i u hs)
    (a j i : A) (b v u : B)
    (one : center K a b j v = true) :
    center K a b i u = (center K a b j u && center K a b i v) :=
  pivot (normalize ok a b) hs high a j i b v u (by simp [center]) (by simp [center]) one

/-- Endpoint controls. At exactly one half, the joint bit can be AND. -/
def ports : List (Bool × Bool) :=
  [(false,false),(false,true),(true,false),(true,true)]
def left (_ : Bool) (_ : Bool × Bool) := true
def right (b : Bool) (h : Bool × Bool) := decide (b = h.1)
def x (a : Bool) (h : Bool × Bool) := (a && h.1) ^^ h.2
def y (_ : Bool) (h : Bool × Bool) := h.2

theorem half_and : (∀ a b, mass left right a b ports = 2) ∧
    (∀ a b h, right b h = true → (x a h ^^ y b h) = (a && b)) ∧
    (∀ a b t, right b (b,t) = true ∧ x a (b,t) ≠ x a (b,!t) ∧ y b (b,t) ≠ y b (b,!t)) ∧
    center (fun a b => a && b) false false true true = true := by
  refine ⟨by decide,?_,by decide,by decide⟩
  rintro a b ⟨j,t⟩
  cases a <;> cases b <;> cases j <;> cases t <;> decide

#print axioms six
#print axioms rectangle
#print axioms normalize
#print axioms strict
#print axioms exclude
#print axioms pivot
#print axioms one_product
#print axioms half_and
end Glue.Dense
