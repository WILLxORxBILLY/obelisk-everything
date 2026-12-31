import Mathlib.Algebra.Group.Basic

/-! Total F18 turns. The index set V is the chart with binary comparison.
    We count only effective hits modulo two, separately from word length. -/
set_option autoImplicit false
namespace EvenTransport

variable {V : Type} [AddCommMonoid V]

structure Space (V : Type) [AddCommMonoid V] where
  B : V → V → Bool
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  add : ∀ x y z, B (x + y) z = (B x z ^^ B y z)
  two : ∀ x : V, x + x = 0

variable (S : Space V)

def turn (b x : V) := if S.B x b then x + b else x
def endAt (w : List V) (x : V) : V := w.foldl (fun y a => turn S a y) x
def bill : List V → V → Bool
| [], _ => false
| a :: t, x => S.B x a ^^ bill t (turn S a x)

lemma Badd (x y z : V) : S.B x (y+z) = (S.B x y ^^ S.B x z) := by
  rw [S.sym, S.add, S.sym y, S.sym z]

lemma involution (b x : V) : turn S b (turn S b x) = x := by
  by_cases h : S.B x b
  · simp [turn, S.add, S.alt, h, add_assoc, S.two b]
  · simp [turn, h]

lemma isometry (b x y : V) : S.B (turn S b x) (turn S b y) = S.B x y := by
  cases h : S.B x b <;> cases g : S.B y b <;>
    simp [turn,h,g,Badd,S.add,S.alt,S.sym b]

lemma linear (b x y : V) : turn S b (x+y) = turn S b x + turn S b y := by
  cases h : S.B x b <;> cases g : S.B y b <;> simp [turn,h,g,S.add]
  · exact add_assoc ..
  · exact add_right_comm ..
  · rw [show x+b+(y+b) = x+y+(b+b) by rw [add_assoc x b, ← add_assoc b, add_comm b y, add_assoc, ← add_assoc x],S.two b,add_zero]

lemma conjugate (b a x : V) :
    turn S (turn S b a) (turn S b x) = turn S b (turn S a x) := by
  conv => lhs; rw [turn]
  simp only [isometry]
  cases h : S.B x a <;> simp only [show turn S a x = if S.B x a then x+a else x by rfl,
    h, Bool.false_eq_true, ↓reduceIte, linear]

lemma end_snoc (w : List V) (a x : V) :
    endAt S (w ++ [a]) x = turn S a (endAt S w x) := by
  simp [endAt]

lemma bill_snoc (w : List V) (a x : V) :
    bill S (w ++ [a]) x = (bill S w x ^^ S.B (endAt S w x) a) := by
  induction w generalizing x with
  | nil => simp [bill, endAt]
  | cons b w ih =>
    rw [List.cons_append, bill, ih, bill, Bool.xor_assoc]
    rfl

lemma word_isometry (w : List V) (x y : V) :
    S.B (endAt S w x) (endAt S w y) = S.B x y := by
  induction w generalizing x y with
  | nil => rfl
  | cons a w ih =>
    exact (ih (turn S a x) (turn S a y)).trans (isometry S a x y)

lemma word_conjugate (w : List V) (b x : V) :
    endAt S (w.map (turn S b)) (turn S b x) = turn S b (endAt S w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    change endAt S (w.map (turn S b)) (turn S (turn S b a) (turn S b x)) = _
    rw [conjugate, ih]
    rfl

/-- A sequence of actors all crossing b tracks its hit parity on b. -/
lemma tracks (w : List V) (b x : V) (h : ∀ a ∈ w, S.B a b = true) :
    bill S w x = (S.B x b ^^ S.B (endAt S w x) b) := by
  induction w generalizing x with
  | nil => simp [bill, endAt]
  | cons a w ih =>
    rw [bill, ih _ (fun y hy => h y (List.mem_cons_of_mem _ hy))]
    rw [← Bool.xor_assoc]
    have aux : (S.B x a ^^ S.B (turn S a x) b) = S.B x b := by
      cases hx : S.B x a <;> cases hy : S.B x b <;> simp [turn, S.add, hx, hy, h a List.mem_cons_self]
    rw [aux]
    rfl

def plusOne (w : List V) (b : V) := w.map (turn S b) ++ [b]
def plusTwo (w : List V) (b : V) := plusOne S w b ++ [endAt S w b]

theorem plusOne_end (w : List V) (b x : V) :
    endAt S (plusOne S w b) x = endAt S w (turn S b x) := by
  rw [plusOne,end_snoc]
  have H := word_conjugate S w b (turn S b x)
  rw [involution] at H
  rw [H, involution]

theorem plusOne_bill (w : List V) (b x : V) (h : ∀ a ∈ w, S.B a b = true) :
    bill S (plusOne S w b) x = S.B x b := by
  have hh : ∀ a ∈ w.map (turn S b), S.B a b = true := by
    intro a ha
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp ha
    simp [turn, h y hy, S.add, S.alt]
  rw [plusOne, bill_snoc, tracks S _ b _ hh]
  simp

theorem plusTwo_full (w : List V) (b x : V) (h : ∀ a ∈ w, S.B a b = true) :
    endAt S (plusTwo S w b) x = endAt S w x ∧ bill S (plusTwo S w b) x = false := by
  rw [plusTwo, end_snoc, bill_snoc, plusOne_bill S w b x h, plusOne_end]
  have hh : S.B (endAt S w (turn S b x)) (endAt S w b) = S.B x b := by
    rw [word_isometry,turn]; split <;> simp [S.add, S.alt]
  rw [hh]
  clear h hh
  suffices turn S (endAt S w b) (endAt S w (turn S b x)) = endAt S w x by simp [this]
  induction w generalizing b x with
  | nil => exact involution S b x
  | cons a w ih =>
    change turn S (endAt S w (turn S a b)) (endAt S w (turn S a (turn S b x))) = _
    rw [← conjugate]
    apply ih

/-- The identity controlling the even-trace obstruction for actors in one
    translate of a totally isotropic space. -/
lemma advance (a b x y : V) (e : Bool)
    (h : S.B x y = (e ^^ ((!e) && (S.B x b ^^ S.B y b))))
    (k : (S.B x a ^^ S.B y a) = ((e && S.B a b) ^^ S.B x b ^^ S.B y b)) :
    S.B x (turn S a y) =
      ((e ^^ S.B y a) ^^ ((!(e ^^ S.B y a)) && (S.B x b ^^ S.B (turn S a y) b))) := by
  have alg : ∀ i j c s t d : Bool, (i ^^ j) = ((d && c) ^^ s ^^ t) →
      ((d ^^ ((!d) && (s ^^ t))) ^^ (j && i)) =
      ((d ^^ j) ^^ ((!(d ^^ j)) && (s ^^ (t ^^ (j && c))))) := by decide
  specialize alg _ _ _ _ _ _ k
  rw [turn]
  cases q : S.B y a
  · simp [h]
  · rw [q] at alg
    simpa [Badd,S.add,h] using alg

lemma preserve (a b c x y : V) (e : Bool)
    (k : (S.B x c ^^ S.B y c) = ((e && S.B c b) ^^ S.B x b ^^ S.B y b))
    (j : S.B a c = (S.B a b ^^ S.B c b)) :
    (S.B x c ^^ S.B (turn S a y) c) =
      (((e ^^ S.B y a) && S.B c b) ^^ S.B x b ^^ S.B (turn S a y) b) := by
  rw [turn]
  cases q : S.B y a
  · simpa using k
  · simp only [↓reduceIte,S.add,j]
    have alg : ∀ i j c s t d l : Bool, (i ^^ j) = ((d && c) ^^ s ^^ t) →
        (i ^^ (j ^^ (l ^^ c))) = (((d ^^ true) && c) ^^ s ^^ (t ^^ l)) := by decide
    exact alg _ _ _ _ _ _ _ k

lemma walk_aux (w : List V) (b x y : V) (e : Bool)
    (silent : ∀ a ∈ w, ∀ c ∈ w, S.B a c = (S.B a b ^^ S.B c b))
    (h : S.B x y = (e ^^ ((!e) && (S.B x b ^^ S.B y b))))
    (k : ∀ a ∈ w, (S.B x a ^^ S.B y a) = ((e && S.B a b) ^^ S.B x b ^^ S.B y b)) :
    S.B x (endAt S w y) =
      ((e ^^ bill S w y) ^^ ((!(e ^^ bill S w y)) && (S.B x b ^^ S.B (endAt S w y) b))) := by
  induction w generalizing y e with
  | nil => simpa [bill, endAt] using h
  | cons a w ih =>
    rw [bill, ← Bool.xor_assoc e]
    exact ih (turn S a y) (e ^^ S.B y a)
      (fun u hu v hv => silent u (by simp [hu]) v (by simp [hv]))
      (advance S a b x y e h (k a List.mem_cons_self))
      (fun c hc => preserve S a b c x y e (k c (by simp [hc]))
         (silent a List.mem_cons_self c (by simp [hc])))

theorem even_displacement (w : List V) (b x : V)
    (silent : ∀ a ∈ w, ∀ c ∈ w, S.B a c = (S.B a b ^^ S.B c b))
    (paid : bill S w x = false) :
    S.B x (endAt S w x) = S.B (x + endAt S w x) b := by
  have aux := walk_aux S w b x x false silent (by simp [S.alt]) (by simp)
  simpa [paid,S.add] using aux

theorem measured (a x : V) : S.B x (turn S a x) = S.B x a := by
  cases h : S.B x a <;> simp [turn, h, Badd, S.alt]

#print axioms measured
#print axioms involution
#print axioms isometry
#print axioms conjugate
#print axioms tracks
#print axioms plusOne_end
#print axioms plusOne_bill
#print axioms plusTwo_full
#print axioms even_displacement
end EvenTransport
