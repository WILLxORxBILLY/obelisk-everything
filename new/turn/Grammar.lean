import Turns
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified
namespace Grammar
-- The two-leaf profile expressions. These constructors only encode the
-- indicated, already existing .obl dictionary operations.
inductive Term where
  | actor | target
  | other (u v : Term)
  | turn (u v : Term)
  | produce (u v : Term)

abbrev Coeff := Bool × Bool
def plus (u v : Coeff) : Coeff := (xor u.1 v.1, xor u.2 v.2)
def gate (b : Bool) (u v : Coeff) := b && xor (u.1 && v.2) (u.2 && v.1)
-- First coordinate multiplies a, second multiplies x. The same table
-- works across all spaces, all actors and all targets.
def coeff (b : Bool) : Term → Coeff
  | .actor => (true,false)
  | .target => (false,true)
  | .other u v => plus (coeff b u) (coeff b v)
  | .turn u v => if gate b (coeff b u) (coeff b v)
                 then plus (coeff b v) (coeff b u) else coeff b v
  | .produce u v => if gate b (coeff b u) (coeff b v)
                    then plus (coeff b u) (coeff b v) else (false,false)

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "T" => turnProfile D
local notation "O" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

def eval (a x : P n) : Term → P n
  | .actor => a
  | .target => x
  | .other u v => eval a x u +ₒ eval a x v
  | .turn u v => T (eval a x u) (eval a x v)
  | .produce u v => F (eval a x u) (eval a x v)

def lin (a x : P n) (c : Coeff) : P n :=
  fun i => xor (c.1 && a i) (c.2 && x i)

theorem lin_plus (a x : P n) (u v : Coeff) :
    lin a x (plus u v) = lin a x u +ₒ lin a x v := by
  funext i
  unfold lin plus otherProfile
  dsimp only
  rcases u with ⟨q,r⟩
  rcases v with ⟨s,t⟩
  generalize a i = b
  generalize x i = d
  revert b d q r s t
  decide

include sym diag
theorem pairing (a x : P n) (u v : Coeff) :
    B (lin a x u) (lin a x v) = gate (B a x) u v := by
  have z (t : P n) : B O t = false := (pairD_symm D sym _ _).trans (zero_read D t)
  have e0 : lin a x (false,false) = O := by funext; simp [lin]
  have ea : lin a x (true,false) = a := by funext; simp [lin]
  have ex : lin a x (false,true) = x := by funext; simp [lin]
  have es : lin a x (true,true) = a +ₒ x := by funext; simp [lin,otherProfile]
  rcases u with ⟨b,c⟩
  rcases v with ⟨d,e⟩
  cases b <;> cases c <;> cases d <;> cases e <;>
    simp [gate,e0,ea,ex,es,z,zero_read,Routing.add,Routing.addR,pairD_symm D sym x a,
      pairD_self D sym diag]

theorem normal (a x : P n) (t : Term) :
    eval D a x t = lin a x (coeff (B a x) t) := by
  induction t with
  | actor => funext; simp [eval,lin,coeff]
  | target => funext; simp [eval,lin,coeff]
  | other u v h k => rw [eval,h,k,coeff,lin_plus]
  | turn u v h k =>
    rw [eval,h,k,turnProfile,pairing D sym diag,coeff]
    split
    · rw [lin_plus]
    · rfl
  | produce u v h k =>
    rw [eval,h,k,produceProfile,pairing D sym diag,coeff]
    split
    · rw [lin_plus]
    · funext; simp [lin]

-- All sixteen coefficient tables are attainable even without turn.
def choose (b : Bool) (t : Term) : Term := if b then t else .other .actor .actor
def mask (d : Bool) (r t : Term) := choose d (.produce r (.produce r t))
def realize (f : Bool → Coeff) : Term :=
  .other (.other (choose (f false).1 .actor) (choose (f false).2 .target))
    (.other (mask (xor (f false).1 (f true).1) .target .actor)
            (mask (xor (f false).2 (f true).2) .actor .target))

omit sym diag in
theorem complete (f : Bool → Coeff) (b : Bool) :
    coeff b (realize f) = f b := by
  unfold realize
  cases b <;> generalize f false = l <;> generalize f true = r <;>
    rcases l with ⟨q,s⟩ <;> rcases r with ⟨u,v⟩ <;> revert q s u v <;> decide

def turnFree : Term := .other .target (.produce .target (.produce .target .actor))

theorem synthesized (a x : P n) : eval D a x turnFree = T a x := by
  rw [normal D sym diag,turnProfile]
  cases B a x with
  | false =>
    change lin a x (false,true) = x
    funext; simp [lin]
  | true =>
    change lin a x (true,true) = x +ₒ a
    funext; simp [lin,otherProfile,Bool.xor_comm]

-- Recovery of the original comparison profile from the resulting one.
-- No assumption that the raw coordinates are separated.
def Keeps (U : P n → P n) :=
  ∀ x y, (∀ z, B z (U x) = B z (U y)) → ∀ z, B z x = B z y

def Geometry (U : P n → P n) := ∀ x y, B (U x) (U y) = B x y

def action (a : P n) (t : Term) (x : P n) := eval D a x t

def switch (a : P n) (f : Bool → Bool) (x : P n) :=
  if f (B a x) then x +ₒ a else x

omit diag in
theorem required (a : P n) (seen : ∃ z, B a z = true) (U : P n → P n)
    (keep : Keeps D U) : ∀ x, U x ≠ U (x +ₒ a) := by
  obtain ⟨z,h⟩ := seen
  intro x e
  have d := keep x (x +ₒ a) (fun y => by rw [e]) z
  rw [Routing.addR,pairD_symm D sym z a,h] at d
  cases q : B z x <;> simp [q] at d

theorem target_kept (a : P n) (seen : ∃ z, B a z = true) (t : Term)
    (keep : Keeps D (action D a t)) : ∀ b, (coeff b t).2 = true := by
  have ne := required D sym a seen _ keep
  obtain ⟨z,h⟩ := seen
  intro b
  have inp : ∃ x, B a x = b := by
    cases b with
    | false => exact ⟨a,pairD_self D sym diag a⟩
    | true => exact ⟨z,h⟩
  obtain ⟨x,e⟩ := inp
  cases f : (coeff b t).2 with
  | true => rfl
  | false =>
    exfalso
    apply ne x
    rw [action,action,normal D sym diag,normal D sym diag,Routing.addR,pairD_self D sym diag,e,
      Bool.xor_false]
    funext i
    simp [lin,f]

theorem shape (a : P n) (t : Term) (e : ∀ b, (coeff b t).2 = true) :
    action D a t = switch D a (fun b => (coeff b t).1) := by
  funext x
  rw [action,normal D sym diag,switch]
  cases g : (coeff (B a x) t).1 <;> funext i <;> simp [lin,g,e,otherProfile,Bool.xor_comm]

theorem switch_keeps (a : P n) (f : Bool → Bool) : Keeps D (switch D a f) := by
  intro x y k z
  have stable (v : P n) : B a (switch D a f v) = B a v := by
    unfold switch
    split
    · simp [Routing.addR,pairD_self D sym diag]
    · rfl
  have same := k a
  rw [stable,stable] at same
  have both := k z
  unfold switch at both
  rw [same] at both
  split at both
  · rw [Routing.addR,Routing.addR] at both
    cases i : B z x <;> cases j : B z y <;> cases m : B z a <;> simp [i,j,m] at both ⊢
  · exact both

theorem keeps_iff (a : P n) (seen : ∃ z, B a z = true) (t : Term) :
    Keeps D (action D a t) ↔ ∀ b, (coeff b t).2 = true := by
  refine ⟨target_kept D sym diag a seen t,fun h => ?_⟩
  rw [shape D sym diag a t h]
  exact switch_keeps D sym diag _ _

-- There are exactly four reversible switches. They either toggle the
-- silent side or leave it alone, and independently do so on the positive side.
theorem involution (a : P n) (f : Bool → Bool) (x : P n) :
    switch D a f (switch D a f x) = x := by
  unfold switch
  cases e : f (B a x) with
  | false => simp [e]
  | true =>
    simp only [↓reduceIte,Routing.addR,pairD_self D sym diag,Bool.xor_false,e]
    funext i; simp [otherProfile]

omit sym diag in
theorem geometry_keeps (U : P n → P n) (e : Geometry D U) : Keeps D U := by
  intro x y h z
  rw [← e z x,← e z y,h]

theorem geometry_iff (a : P n) (seen : ∃ z, B a z = true) (t : Term) :
    Geometry D (action D a t) ↔ (∀ b, (coeff b t).2 = true) ∧ (coeff false t).1 = false := by
  constructor
  · intro g
    have h := target_kept D sym diag a seen t (geometry_keeps D _ g)
    refine ⟨h,?_⟩
    rw [shape D sym diag a t h] at g
    obtain ⟨z,b⟩ := seen
    have m := g z O
    cases e : (coeff false t).1 with
    | false => rfl
    | true =>
      cases w : (coeff true t).1 <;>
        simp [switch,zero_read,e,b,w,Routing.add,Routing.addR,pairD_symm D sym z a,
          pairD_self D sym diag] at m
  · rintro ⟨h,k⟩
    rw [shape D sym diag a t h]
    cases e : (coeff true t).1 with
    | false =>
      have id (x : P n) : switch D a (fun b => (coeff b t).1) x = x := by
        unfold switch; cases B a x <;> simp [e,k]
      intro x y
      rw [id,id]
    | true =>
      have turn (x : P n) : switch D a (fun b => (coeff b t).1) x = T a x := by
        unfold switch turnProfile; cases B a x <;> simp [e,k]
      intro x y
      rw [turn,turn,Turns.invariant D sym diag]

-- The table extracted from the syntax is independent of the particular
-- actor. One preserving instance for a visible actor suffices.
theorem uniform (a : P n) (seen : ∃ z, B a z = true) (t : Term)
    (g : Geometry D (action D a t)) :
    (∀ q x, eval D q x t = x) ∨ (∀ q x, eval D q x t = T q x) := by
  obtain ⟨h,k⟩ := (geometry_iff D sym diag a seen t).mp g
  cases e : (coeff true t).1 with
  | false =>
    left
    intro q x
    change action D q t x = x
    rw [shape D sym diag q t h,switch]
    cases B q x <;> simp [e,k]
  | true =>
    right
    intro q x
    change action D q t x = T q x
    rw [shape D sym diag q t h,switch,turnProfile]
    cases B q x <;> simp [e,k]

theorem motion (a : P n) (seen : ∃ z, B a z = true) (t : Term)
    (g : Geometry D (action D a t)) (w : ∃ q x, eval D q x t ≠ x) :
    ∀ q x, eval D q x t = T q x := by
  obtain ⟨q,x,m⟩ := w
  exact (uniform D sym diag a seen t g).resolve_left (fun e => m (e q x))

omit sym diag in
theorem lin_read (a x z : P n) (c : Coeff) :
    B z (lin a x c) = xor (c.1 && B z a) (c.2 && B z x) := by
  have e0 : lin a x (false,false) = O := by funext; simp [lin]
  have ea : lin a x (true,false) = a := by funext; simp [lin]
  have ex : lin a x (false,true) = x := by funext; simp [lin]
  have es : lin a x (true,true) = a +ₒ x := by funext; simp [lin,otherProfile]
  rcases c with ⟨b,d⟩
  cases b <;> cases d <;> simp [e0,ea,ex,es,zero_read,Routing.addR]

-- Even at comparison rank two all sixteen tables describe different
-- operations. It suffices to sample the targets zero, a and one neighbor.
theorem distinct (a : P n) (seen : ∃ z, B a z = true) (t u : Term) :
    (∀ x y, B y (eval D a x t) = B y (eval D a x u)) ↔
      ∀ b, coeff b t = coeff b u := by
  constructor
  · intro h
    obtain ⟨z,k⟩ := seen
    have l := (pairD_symm D sym z a).trans k
    have e := h O z
    have f := h a z
    have g := h z z
    have j := h z a
    simp only [normal D sym diag,lin_read,zero_read,k,l,pairD_self D sym diag,
      Bool.and_true,Bool.and_false,Bool.xor_false,Bool.false_xor] at e f g j
    intro b
    cases b with
    | false =>
      refine Prod.ext e ?_
      rw [e] at f
      cases i : (coeff false u).1 <;> simp [i] at f <;> exact f
    | true => exact Prod.ext g j
  · intro c x y
    rw [normal D sym diag,normal D sym diag,c]

end Grammar
#print axioms Grammar.lin_plus
#print axioms Grammar.pairing
#print axioms Grammar.normal
#print axioms Grammar.complete
#print axioms Grammar.synthesized
#print axioms Grammar.required
#print axioms Grammar.target_kept
#print axioms Grammar.shape
#print axioms Grammar.switch_keeps
#print axioms Grammar.keeps_iff
#print axioms Grammar.involution
#print axioms Grammar.geometry_keeps
#print axioms Grammar.geometry_iff
#print axioms Grammar.uniform
#print axioms Grammar.motion
#print axioms Grammar.lin_read
#print axioms Grammar.distinct
