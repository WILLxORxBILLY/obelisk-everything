import Std

namespace Contact

-- On x--y--z, let d be the old x,z answer. y is to receive x.
-- Before the hit, send y into z exactly when d is true.
theorem keepTree : ∀ d : Bool, ((true ^^ (d ^^ (d && true))) = true) := by decide

theorem cutClosed (bxy byz bxz : Bool) (offline : bxy = false ∨ bxz = false) :
    (byz ^^ (bxy && bxz)) = byz := by
  rcases offline with h | h <;> simp [h]

structure Rule (S : Type) where
  cmp : S → S → Bool
  mul : S → S → S
  inv : S → S
  neg : ∀ a, inv (inv a) = a
  undo : ∀ x a, mul (mul x a) (inv a) = x
  relay : ∀ x y, mul y (inv (mul x y)) = inv x
  sym : ∀ a b, cmp a b = cmp b a
  alt : ∀ a, cmp a a = false
  add : ∀ a b c, cmp a (mul b c) = (cmp a b ^^ cmp a c)
  sign : ∀ a b, cmp (inv a) b = cmp a b

variable {S : Type} (p : Rule S)
def send (a x : S) := if p.cmp a x then p.mul x a else x
def pass (x y : S) : S × S :=
  let m := send p y x
  (m,send p (p.inv m) y)

theorem rev (a x : S) : send p (p.inv a) (send p a x) = x := by
  have h : p.cmp a (p.mul x a) = p.cmp a x := by rw [p.add,p.alt];simp
  cases e : p.cmp a x <;> simp [send,p.sign,h,e,p.undo]

theorem passed (x y : S) (e : p.cmp x y = true) :
    pass p x y = (p.mul x y, p.inv x) := by
  have g : p.cmp y x = true := by rw [p.sym,e]
  have h : p.cmp (p.mul x y) y = true := by rw [p.sym,p.add,p.alt,g];rfl
  simp [pass,send,g,p.sign,h,p.relay]

theorem stopped (x y : S) (e : p.cmp x y = false) : pass p x y = (x,y) := by
  have g : p.cmp y x = false := by rw [p.sym,e]
  simp [pass,send,g,p.sign,e]

def carrier (x : S) : List S → S
 | [] => x
 | y::ys => carrier (pass p x y).2 ys

def allHit (x : S) : List S → Bool
 | [] => true
 | y::ys => p.cmp x y && allHit x ys

def quiet (t : S) : List S → Prop
 | [] => True
 | y::ys => p.cmp y t = false ∧ quiet t ys ∧ quiet y ys

def orient (k : Nat) (a : S) : S := Nat.rec a (fun _ v => p.inv v) k

theorem cold (ys : List S) (x t : S) (e : p.cmp x t = false)
    (g : quiet p t ys) (h : quiet p x ys) :
    p.cmp (carrier p x ys) t = false := by
  induction ys generalizing x with
  | nil => exact e
  | cons y ys ih =>
    have hy : p.cmp x y = false := by rw [p.sym,h.1]
    rw [carrier, stopped p x y hy]
    exact ih y g.1 g.2.1 g.2.2

theorem parity (n : Nat) (x y : S) :
    p.cmp (orient p n x) y = p.cmp x y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change p.cmp (p.inv (orient p n x)) y = _
    rw [p.sign,ih]

theorem invertTail (ys : List S) (a : S) :
    allHit p (p.inv a) ys = allHit p a ys := by
  induction ys with
  | nil => rfl
  | cons y ys ih => simp only [allHit,p.sign,ih]

theorem shift (n : Nat) (a : S) : orient p n (p.inv a) = orient p n.succ a := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg p.inv ih

theorem chain (ys : List S) (a t : S) (q : quiet p t ys) :
    (allHit p a ys = true → carrier p a ys = orient p ys.length a) ∧
    (allHit p a ys = false → p.cmp (carrier p a ys) t = false) := by
  induction ys generalizing a with
  | nil => simp [allHit,carrier,orient]; rfl
  | cons y ys ih =>
    cases e : p.cmp a y with
    | false =>
      simp only [allHit,e,carrier,stopped p a y e]
      exact ⟨by simp,fun _ => cold p ys y t q.1 q.2.1 q.2.2⟩
    | true =>
      have h := ih (p.inv a) q.2.1
      rw [invertTail,shift] at h
      simpa [allHit,e,carrier,passed p a y e] using h

theorem twice (n : Nat) (a : S) : orient p n (orient p n a) = a := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    change p.inv (orient p n (p.inv (orient p n a))) = _
    rw [shift]
    change p.inv (p.inv (orient p n (orient p n a))) = _
    rw [p.neg,ih]

theorem delivered (ys : List S) (a t : S) (q : quiet p t ys) :
    send p (orient p ys.length (carrier p a ys)) t =
      if allHit p a ys then send p a t else t := by
  have h := chain p ys a t q
  cases e : allHit p a ys with
  | true => simp [h.1 e,twice]
  | false => simp [send,parity,h.2 e]

-- A programmed translation is exact even if its lift has invisible data.
-- Fixed projection implies an order-dividing-four lift on that fibre.
def four (w : S → S) (x : S) := w (w (w (w x)))
theorem clean {P : Type} (look : S → P) (w back pulse : S → S)
    (cancel : ∀ v, back (w v) = v)
    (bounded : ∀ v, look (w v) = look v → four w v = v)
    (x : S) (take : Bool)
    (yes : take = true → look (w x) = look x ∧ look (w (pulse x)) = look (pulse x))
    (no : take = false → pulse (four w x) = four w x) :
    four back (pulse (four w x)) = if take then pulse x else x := by
  have unwind : ∀ y, four back (four w y) = y := by
    intro y
    simp [four,cancel]
  cases take with
  | false => rw [no rfl,unwind];rfl
  | true =>
    rw [bounded _ (yes rfl).1]
    have z := unwind (pulse x)
    rw [bounded _ (yes rfl).2] at z
    exact z

-- Triliteral star. The hits on A and on an active leaf are (1,0),(1,1),(0,1).
inductive Tri where | base | out | park deriving DecidableEq
open Tri
def source : Tri → Tri | base => out | out => base | park => park
def leaf : Tri → Tri | base => base | out => park | park => out
def code : Tri → Nat | base => 0 | out => 1 | park => 2
theorem reflectA (v : Tri) : code (source v) = (4-code v)%3 := by cases v <;> decide
theorem reflectR (v : Tri) : code (leaf v) = (3-code v)%3 := by cases v <;> decide

-- Two signs of a single bit-controlled toggle. Uses only y*(a*a^-1)=y.
def toggle (a r t : S) :=
  send p (p.inv r) (send p (p.inv a) (send p r (send p a (send p (p.inv r) t))))
theorem endpoints (a r t : S) (h : p.cmp a t = true) (q : p.cmp r t = false) :
    toggle p a r t = (if p.cmp a r then p.mul t a else t) ∧
    toggle p a r (p.mul t a) = (if p.cmp a r then t else p.mul t a) := by
  have f : p.cmp r a = p.cmp a r := p.sym r a
  have g : p.cmp a (p.inv r) = p.cmp a r := by rw [p.sym,p.sign,p.sym]
  have j : ∀ x y, p.mul (p.mul x (p.inv y)) y = x := by
    intro x y
    have b := p.undo x (p.inv y)
    rw [p.neg] at b
    exact b
  cases e : p.cmp a r <;> simp [toggle,send,p.sign,p.add,p.alt,q,h,f,g,e,j,p.undo,p.sym r (p.inv r)]

#print axioms rev
#print axioms passed
#print axioms chain
#print axioms delivered
#print axioms clean
#print axioms reflectA
#print axioms reflectR
#print axioms endpoints
#print axioms keepTree
#print axioms cutClosed
end Contact
