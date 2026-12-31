import Std

namespace Literal
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 3000

/- Endpoint chart counts. The two entries correspond to distinct outer
   ends pairing to zero and one. Position one starts with a single hit. -/
abbrev Pair := Nat × Nat
def splice (l r : Pair) : Pair :=
  let a := l.1*r.1
  let b := l.1*r.2 + l.2*r.1
  let c := l.2*r.2
  (13*a + 16*b + 16*c, 15*a + 15*b + 16*c)
def sum (p q : Pair) : Pair := (p.1+q.1,p.2+q.2)
def next (xs : List Pair) : Pair :=
  (List.zipWith splice xs xs.reverse).foldl sum (0,0)
def counts : List Pair :=
  [(0,1),(16,16),(1024,992),(80128,78080),(7028736,6869504),
    (660938752,647012352),(65125482496,63818022912),(6636717539328,6508016369664),
    (693718139011072,680611671572480),(73966225148870656,72596930410053632)]
def checked : Bool :=
  (List.range 9).all fun i => counts[i+1]? == some (next (counts.take (i+1)))
def size (xs : List Pair) :=
  xs.foldl (fun s u => s + 63*(30*u.1 + 32*u.2)) 63
theorem recurrence : checked = true := by decide
theorem exact : size counts = 288860735533098613311 := by decide
theorem width : 2^67 < size counts ∧ size counts < 2^68 := by decide
theorem fullDepth : 2^67 < 63 * (30*73966225148870656 + 32*72596930410053632 : Nat) := by
  decide

/- The same arithmetic works in a selected branch and for a fixed endpoint.
   No inverse formula is used at a zero-sized right child. -/
def mix (k x y : Nat) := y+k*x
def unmix (k c : Nat) := (c/k,c%k)
theorem right {k x y : Nat} (hy : y < k) : unmix k (mix k x y) = (x,y) := by
  have h : k > 0 := by omega
  simp [unmix,mix,Nat.add_mul_div_left y x h,Nat.div_eq_of_lt hy,
    Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hy]
theorem left (k c : Nat) : mix k (unmix k c).1 (unmix k c).2 = c := by
  exact Nat.mod_add_div _ _
theorem inRange {j k x y : Nat} (hx : x < j) (hy : y < k) : mix k x y < j*k := by
  have a := Nat.mul_le_mul_left k (show x.succ ≤ j from hx)
  rw [Nat.mul_succ] at a
  rw [Nat.mul_comm j k]
  unfold mix
  omega
theorem outRange {j k c : Nat} (h : c < j*k) :
    (unmix k c).1 < j ∧ (unmix k c).2 < k := by
  have p : 0 < k := by
    cases k with
    | zero => simp at h
    | succ n => exact Nat.zero_lt_succ n
  exact ⟨(Nat.div_lt_iff_lt_mul p).2 h,Nat.mod_lt c p⟩

/- Anonymous recursive splitting and observable leaves force injectivity.
   Using equality only on the image of the encoder suffices. -/
inductive Tree where
  | root (x : Nat)
  | leaf (x y : Nat)
  | pair (a b : Tree)

def observation {A : Type} (f : Tree → A) : Tree → (Nat × Nat) ⊕ ((Nat × Nat) ⊕ (A × A))
  | .root x => .inl (x,0)
  | .leaf x y => .inr (.inl (x,y))
  | .pair a b => .inr (.inr (f a,f b))
theorem separation {A : Type} (f : Tree → A) (valid : Tree → Prop)
    (hered : ∀ a b, valid (.pair a b) → valid a ∧ valid b)
    (decode : ∀ a b, valid a → valid b → f a = f b → observation f a = observation f b)
    (x y : Tree) (hx : valid x) (hy : valid y) (eq : f x = f y) : x = y := by
  induction x generalizing y with
  | root a =>
    have e := decode _ _ hx hy eq
    cases y <;> simp [observation] at e ⊢
    exact e
  | leaf a b =>
    have e := decode _ _ hx hy eq
    cases y <;> simp [observation] at e ⊢
    exact e
  | pair a b ia ib =>
    have e := decode _ _ hx hy eq
    cases y with
    | root => simp [observation] at e
    | leaf => simp [observation] at e
    | pair c d =>
      simp [observation] at e
      have X := hered a b hx
      have Y := hered c d hy
      rw [ia c X.1 Y.1 e.1,ib d X.2 Y.2 e.2]

#print axioms recurrence
#print axioms exact
#print axioms width
#print axioms fullDepth
#print axioms right
#print axioms left
#print axioms inRange
#print axioms outRange
#print axioms separation

/- The child pair is a single object of type A. Both exclusive-or stages
   are involutions for all contents, even outside the valid promise. -/
variable {A B : Type}
def first (f : A → B) (xb : B → B → B) (z : A × B) := (z.1,xb z.2 (f z.1))
def second (g : B → A) (xa : A → A → A) (z : A × B) := (xa z.1 (g z.2),z.2)
theorem uncompute (f : A → B) (g : B → A) (xa : A → A → A) (xb : B → B → B)
    (ha : ∀ x y, xa (xa x y) y = x) (hb : ∀ x y, xb (xb x y) y = x)
    (z : A × B) : first f xb (second g xa (second g xa (first f xb z))) = z := by
  simp [first,second,ha,hb]
theorem legal (f : A → B) (g : B → A) (xa : A → A → A) (xb : B → B → B)
    (za : A) (zb : B) (ha : ∀ x, xa x x = za) (hb : ∀ y, xb zb y = y)
    (x : A) (hx : g (f x) = x) :
    second g xa (first f xb (x, zb)) = (za, f x) := by
  simp [first,second,ha,hb,hx]

#print axioms uncompute
#print axioms legal
end Literal
