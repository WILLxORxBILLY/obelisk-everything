/-
One.lean -- one journey, one question. The thing asked about, y, may act too; nothing that was made has to.
A letter is a start item, or y itself. Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace One
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
def turn (a x : V) : V := if B a x then add x a else x
/-- a journey: `some c` = the start item c acts, `none` = y itself acts. Written last act first. -/
def go (y : V) : List (Option V) → V
  | [] => y
  | some c :: w => turn add B c (go y w)
  | none :: w => turn add B y (go y w)
def asks (w : List (Option V)) (y : V) : Bool := B y (go add B y w)
variable {add B}
theorem reads_turn (L : Laws add B) (z a x : V) : B z (turn add B a x) = xor (B z x) (B a x && B z a) := by
  unfold turn; cases h : B a x <;> simp [L.addR]
/-- **1. The step, with y as the only extra actor:**  c(y) * [w asks]  =  [w, then y, then c]  xor  [w, then c]. -/
theorem step (L : Laws add B) (c : V) (w : List (Option V)) (y : V) :
    (B c y && asks add B w y) = xor (asks add B (some c :: none :: w) y) (asks add B (some c :: w) y) := by
  simp only [asks, go, reads_turn L, L.silent, L.sym y c]
  cases B c y <;> cases B y (go add B y w) <;> cases B c (go add B y w) <;> rfl
/-- **2. No journey ever asks the constant 1:** where every start item is silent to y, the answer is 0. -/
theorem never_constant (L : Laws add B) (S : V → Prop) (y : V) (h : ∀ c, S c → B c y = false) :
    ∀ w : List (Option V), (∀ c, some c ∈ w → S c) → asks add B w y = false
  | [], _ => L.silent y
  | some c :: w, k => by
      have ih := never_constant L S y h w (fun c m => k c (List.mem_cons_of_mem _ m))
      simp only [asks, go, reads_turn L] at ih ⊢
      rw [ih, L.sym y c, h c (k c (List.mem_cons_self _ _))]; simp
  | none :: w, k => by
      have ih := never_constant L S y h w (fun c m => k c (List.mem_cons_of_mem _ m))
      simp only [asks, go, reads_turn L] at ih ⊢
      rw [ih, L.silent]; simp

/-! ## 3. The chain a - b - c - d: each of the 15 products of readings is ONE journey -/
def bit (x : Fin 16) (i : Nat) : Bool := x.val.testBit i
def Bc (x y : Fin 16) : Bool :=
  xor (xor (xor (bit x 0 && bit y 1) (bit x 1 && bit y 0)) (xor (bit x 1 && bit y 2) (bit x 2 && bit y 1))) (xor (bit x 2 && bit y 3) (bit x 3 && bit y 2))
def ad (x y : Fin 16) : Fin 16 := ⟨(x.val ^^^ y.val) % 16, Nat.mod_lt _ (by decide)⟩
def item (i : Nat) : Fin 16 := ⟨(2 ^ i) % 16, Nat.mod_lt _ (by decide)⟩
def letter (i : Nat) : Option (Fin 16) := if i = 4 then none else some (item i)
/-- (which readings are multiplied, the journey in time order: 0 1 2 3 = a b c d act, 4 = y acts) -/
def table : List (List Nat × List Nat) :=
  [([0], [0]),
   ([1], [1]),
   ([2], [2]),
   ([3], [3]),
   ([0, 2], [2, 0, 4, 2, 4, 2, 0]),
   ([0, 3], [3, 0, 4, 3, 4, 3, 0]),
   ([1, 3], [3, 1, 4, 3, 4, 3, 1]),
   ([0, 1, 3], [0, 4, 3, 1, 4, 0, 4, 3, 0, 1]),
   ([0, 2, 3], [3, 4, 2, 0, 4, 3, 4, 3, 2, 0]),
   ([0, 1], [1, 2, 3, 4, 2, 0, 1, 4, 1, 4, 3, 0]),
   ([2, 3], [2, 1, 0, 4, 3, 1, 2, 4, 2, 4, 3, 0]),
   ([0, 1, 2], [2, 0, 4, 0, 1, 2, 3, 0, 1, 4, 2, 3]),
   ([1, 2, 3], [3, 1, 4, 2, 3, 1, 2, 1, 0, 4, 1, 0]),
   ([0, 1, 2, 3], [3, 4, 1, 2, 0, 1, 4, 0, 4, 3, 2, 1]),
   ([1, 2], [3, 0, 4, 1, 2, 1, 0, 4, 1, 4, 3, 2, 1])]
theorem fifteen : table.length = 15 ∧ (table.map Prod.fst).Nodup := by decide
theorem each_product_is_one_journey : ∀ p, p ∈ table → ∀ y : Fin 16,
    asks ad Bc ((p.2.map letter).reverse) y = p.1.all (fun i => Bc (item i) y) := by decide

/-! ## 4. One pair is too small: no single journey asks a * b -/
def Bp (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def ap (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
/-- what a, b and a+b have become: all the same, or all different, and never nothing -/
def Shape (p q r : Fin 4) : Bool := p != 0 && q != 0 && r != 0 && ((p == q && q == r) || (p != q && q != r && p != r))
theorem shape_kept : ∀ p q r : Fin 4, Shape p q r = true →
    (∀ c : Fin 4, Shape (turn ap Bp c p) (turn ap Bp c q) (turn ap Bp c r) = true) ∧ Shape (turn ap Bp 1 p) (turn ap Bp 2 q) (turn ap Bp 3 r) = true := by decide
theorem shape_always : ∀ w : List (Option (Fin 4)), Shape (go ap Bp 1 w) (go ap Bp 2 w) (go ap Bp 3 w) = true
  | [] => by decide
  | some c :: w => (shape_kept _ _ _ (shape_always w)).1 c
  | none :: w => (shape_kept _ _ _ (shape_always w)).2
theorem one_pair_never_and (w : List (Option (Fin 4))) : ¬ ∀ y, asks ap Bp w y = (Bp 1 y && Bp 2 y) := by
  intro e
  have s := shape_always w
  have e1 := e 1; have e2 := e 2; have e3 := e 3
  simp only [asks] at e1 e2 e3
  revert s e1 e2 e3
  generalize go ap Bp 1 w = p; generalize go ap Bp 2 w = q; generalize go ap Bp 3 w = r
  revert p q r; decide
#print axioms step
#print axioms never_constant
#print axioms each_product_is_one_journey
#print axioms one_pair_never_and
end One
