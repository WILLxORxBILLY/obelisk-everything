import Signs

namespace Eight

def installed (u : Bool) : List G :=
  if u then [14,96,11,100,16,99,36,128,67] else [1,96,100,8,16,99,36,128,67]

def grade (u : Bool) (i : Fin 9) : G := ((installed u)[i.val]?).getD 0

-- The high bit is a separating functional for the target coloop.
theorem sole (u : Bool) : ∀ i : Fin 9, (grade u i)[7] = (i == 7) := by
  cases u <;> decide +kernel

def gauge (w : W) : W := twist w w.1[7]

theorem gaugeMul (x y : W) : gauge (mul x y) = mul (gauge x) (gauge y) := by
  simp only [gauge, mul, twist, BitVec.getElem_xor]
  simp only [Bool.xor_comm, Bool.xor_left_comm, Bool.xor_assoc]

theorem gaugeInv (x : W) : gauge (inv x) = inv (gauge x) := by
  simp only [gauge, inv, twist]
  simp only [Bool.xor_comm, Bool.xor_left_comm, Bool.xor_assoc]

inductive Expr
| role (i : Fin 9)
| scalar (s : Bool)
| product (a b : Expr)
| inverse (a : Expr)

def eval (b : Fin 9 → W) : Expr → W
| .role i => b i
| .scalar s => (0,s)
| .product x y => mul (eval b x) (eval b y)
| .inverse x => inv (eval b x)

def opposite (b : Fin 9 → W) (i : Fin 9) := twist (b i) (i == 7)

theorem natural (b : Fin 9 → W) (u : Bool) (h : ∀ i, (b i).1 = grade u i) (e : Expr) :
    eval (opposite b) e = gauge (eval b e) := by
  induction e with
  | role i => simp only [eval, opposite, gauge, h, sole]
  | scalar s => simp [eval, gauge, twist]
  | product x y a c => rw [eval, eval, a, c, gaugeMul]
  | inverse x a => rw [eval, eval, a, gaugeInv]

-- Grant access to every expression's grade and to its sign when grade zero.
def view (b : Fin 9 → W) (e : Expr) : G × Option Bool :=
  let out := eval b e
  (out.1, if out.1 = 0 then some out.2 else none)

theorem invisible (b : Fin 9 → W) (u : Bool) (h : ∀ i, (b i).1 = grade u i) :
    view (opposite b) = view b := by
  funext e
  simp only [view, natural b u h, gauge, twist]
  by_cases z : (eval b e).1 = 0
  · simp [z]
  · simp only [ite_eq_right z]

theorem noNine (b : Fin 9 → W) (u : Bool) (h : ∀ i, (b i).1 = grade u i)
    (reader : (Expr → G × Option Bool) → Bool) :
    ¬ (reader (view b) = false ∧ reader (view (opposite b)) = true) := by
  rw [invisible b u h]
  simp

theorem oneBorn (b : Fin 9 → W) (u : Bool) (h : ∀ i, (b i).1 = grade u i) :
    let x := b 7
    let a := b 6
    let w := mul x a
    B x.1 a.1 = true ∧ w.1 = 164 ∧ terminal w x a = (0,false) ∧
      terminal w (opposite b 7) (opposite b 6) = (0,true) := by
  dsimp only
  refine ⟨?_,?_,recomputed _ _,?_⟩
  · rw [h,h]
    cases u <;> decide
  · change ((b 7).1 ^^^ (b 6).1) = 164
    rw [h,h]
    cases u <;> decide
  · change terminal (mul (b 7) (b 6)) (twist (b 7) true) (twist (b 6) false) = _
    have id : twist (b 6) false = b 6 := by simp [twist]
    rw [id,exactRead]

-- At the preannounced grades only the orientation of the child must be retained.
-- This is an encoding of the signed relation. It does not supply a physical read.
theorem compress (x a : W) (hx : x.1 = 128) (ha : a.1 = 36) :
    ((164 : G),(mul x a).2) = mul x a := by
  apply Prod.ext
  · simp [mul,hx,ha]
  · rfl

-- The signs of the *same* unobserved actor at birth and return cancel.
-- Replacing that actor for just one use, or changing the held child, causes
-- a literal collision rather than another identifiable orientation.
theorem contamination (x a : W) (s : Bool) :
    terminal (mul x a) (twist x s) (twist a true) =
    terminal (twist (mul x a) true) (twist x s) a := by
  have eq : terminal (twist (mul x a) false) (twist x s) (twist a true) =
      terminal (twist (mul x a) true) (twist x s) (twist a false) := by
    rw [defect,defect]
    simp
  simpa [twist] using eq

end Eight

#print axioms Eight.sole
#print axioms Eight.gaugeMul
#print axioms Eight.gaugeInv
#print axioms Eight.natural
#print axioms Eight.invisible
#print axioms Eight.noNine
#print axioms Eight.oneBorn
#print axioms Eight.compress
#print axioms Eight.contamination
