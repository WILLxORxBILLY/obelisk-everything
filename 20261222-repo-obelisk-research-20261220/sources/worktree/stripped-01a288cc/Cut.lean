import Std
set_option autoImplicit false
namespace Cut

-- Free queries are finite XORs of given questions on one case.
inductive Query (I : Type) where
  | read (i : I)
  | other (p q : Query I)

variable {I X Y Z A C : Type}

def eval (r : I → X → Bool) : Query I → X → Bool
  | .read i => r i
  | .other p q => fun x => xor (eval r p x) (eval r q x)

def even4 (p : Bool → Bool → Bool) : Prop :=
  xor (xor (p false false) (p false true)) (xor (p true false) (p true true)) = false

def asTable (p : Bool × Bool → Bool) := fun x y => p (x,y)

theorem free_even (r : I → Bool × Bool → Bool)
    (good : ∀ i, even4 (asTable (r i))) (p : Query I) :
    even4 (asTable (eval r p)) := by
  induction p with
  | read i => exact good i
  | other p q hp hq =>
    have rearrange : ∀ a b c d e f g h : Bool,
        xor (xor (xor a e) (xor b f)) (xor (xor c g) (xor d h)) =
        xor (xor (xor a b) (xor c d)) (xor (xor e f) (xor g h)) := by decide
    unfold even4 asTable at *
    simp only [eval]
    rw [rearrange, hp, hq]
    rfl

theorem no_product (r : I → Bool × Bool → Bool)
    (good : ∀ i, even4 (asTable (r i))) (p : Query I) :
    eval r p ≠ fun w => w.1 && w.2 := by
  intro h
  have e := free_even r good p
  rw [h] at e
  unfold even4 asTable at e
  contradiction

-- A single preservation condition works even for non-Boolean answers.
def Covers (r : X → Y) (q : X → Z) :=
  ∀ x y, r x = r y → q x = q y

theorem same_force (r : X → Y) (v : Y) (q : X → Z) (x : X) (hx : r x = v) :
    (∀ y, r y = v → q y = q x) ↔
    Covers (fun _ : {y // r y = v} => ()) (fun y => q y.val) := by
  constructor
  · intro h a b _
    exact (h _ a.property).trans (h _ b.property).symm
  · intro h y hy
    exact h ⟨y,hy⟩ ⟨x,hx⟩ rfl

-- A refusal is none. A legal step returns some successor.
def Reuse (r : X → Y) (label : A → C) (step : X → A → Option X) :=
  ∀ x y a b, r x = r y → label a = label b →
    (step x a).map r = (step y b).map r

theorem reuse_iff (r : X → Y) (label : A → C) (step : X → A → Option X) :
    Reuse r label step ↔
    Covers (fun p : X × A => (r p.1,label p.2))
           (fun p => (step p.1 p.2).map r) := by
  constructor
  · intro h p q e
    exact h p.1 q.1 p.2 q.2 (congrArg Prod.fst e) (congrArg Prod.snd e)
  · intro h x y a b e f
    exact h (x,a) (y,b) (Prod.ext e f)

-- For full action labels, include any visible stop/refusal data in the view.
def future (step : X → A → X) (v : X → Z) (x : X) : List A → Z
  | [] => v x
  | a :: w => future step v (step x a) w

theorem future_covers (step : X → A → X) (v : X → Z) (r : X → Y)
    (out : Covers r v) (up : ∀ a, Covers r (fun x => r (step x a))) :
    Covers r (future step v) := by
  intro x y h
  funext w
  induction w generalizing x y with
  | nil => exact out _ _ h
  | cons a w ih => exact ih _ _ (up a x y h)

theorem future_updates (step : X → A → X) (v : X → Z) (a : A) :
    Covers (future step v) (fun x => future step v (step x a)) := by
  intro x y h
  funext w
  exact congrFun h (a :: w)

theorem future_reads (step : X → A → X) (v : X → Z) :
    Covers (future step v) v := by
  intro x y h
  exact congrFun h []

-- Agreement on the current AND reading does not suffice under a flip.
theorem no_update :
    ¬ Covers (fun w : Bool × Bool => w.1 && w.2)
             (fun w => (!w.1) && w.2) := by
  intro h
  have e := h (false,false) (false,true) rfl
  contradiction

#print axioms no_product
#print axioms same_force
#print axioms reuse_iff
#print axioms future_covers
#print axioms future_updates
#print axioms future_reads
#print axioms no_update
end Cut
