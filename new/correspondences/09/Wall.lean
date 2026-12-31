import Std
namespace Cone
set_option maxRecDepth 12000
set_option maxHeartbeats 8000000
-- Additive sign convention. Endpoint labels are arbitrary, even noncommutative.
theorem rectangle (abc bcd a_bcd ab_cd a_bc_d f h k j m n s t : Bool)
    (main : (abc ^^ f ^^ bcd) = (h ^^ k))
    (unitB : f = (j ^^ m))
    (unitA : (n ^^ a_bc_d) = (s ^^ m))
    (unitA' : (n ^^ ab_cd) = (t ^^ k)) :
    (abc ^^ bcd ^^ a_bcd ^^ ab_cd ^^ a_bc_d) =
      (h ^^ a_bcd ^^ j ^^ s ^^ t) := by
  decide +revert +kernel

-- In (1), h, j, s and t depend on c,d through cd only.
-- h xor f(a,b,cd) need not be separated further.
theorem force {G : Type} (e : G) (mul : G → G → G)
    (left : ∀ a, mul e a = a) (right : ∀ a, mul a e = a)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (w F H K : G → G → G → Bool)
    (u : ∀ a b, w e a b = false)
    (v : ∀ a b, w a e b = false)
    (z : ∀ a b, w a b e = false)
    (compat : ∀ a b c d,
       (w a b c ^^ F a (mul b c) d ^^ w b c d) =
       (H a b (mul c d) ^^ K (mul a b) c d))
    (a b c d : G) :
    (w a b c ^^ w b c d ^^ w a b (mul c d) ^^ w (mul a b) c d ^^ w a (mul b c) d) = false := by
  have step (x y : G) :
      (w a b x ^^ w b x y ^^ w a b (mul x y) ^^ w (mul a b) x y ^^ w a (mul b x) y) =
      (H a b (mul x y) ^^ w a b (mul x y) ^^ H a e (mul b (mul x y)) ^^
       H e a (mul b (mul x y)) ^^ H e (mul a b) (mul x y)) := by
    have hb := compat a e (mul b x) y
    have ha := compat e a (mul b x) y
    have ht := compat e (mul a b) x y
    simp only [u, v, left, right, Bool.false_xor, Bool.xor_false, assoc] at hb ha ht
    exact rectangle _ _ _ _ _ _ _ _ _ _ _ _ _ (compat a b x y) hb ha ht
  rw [step]
  have he := step e (mul c d)
  simp only [v, z, left, right, Bool.false_xor, Bool.xor_false, Bool.xor_self] at he
  exact he.symm

-- Any gauge cochain on the eight pair positions of Z.
theorem closed (ij ik ii jk mj jj kk jm : Bool) :
    ((ij ^^ mj ^^ ik ^^ ii) ^^ (jk ^^ kk ^^ ii ^^ ij) ^^
     (jj ^^ mj ^^ jm ^^ jj) ^^ (kk ^^ ik ^^ jm ^^ jk)) = false := by
  decide +revert +kernel

def sign (b u v p q : Bool) := b ^^ (u && q) ^^ (v && p)
theorem recover (b u v : Bool) :
    let r := sign b u v
    (r false false, r false false ^^ r false true, r false false ^^ r true false) = (b,u,v) ∧
    (r false false ^^ r false true ^^ r true false ^^ r true true) = false := by
  cases b <;> cases u <;> cases v <;> decide

-- xxy, xaa, yaa on the lifted four terms. k has both character bits.
theorem graph (b u v p q : Bool) :
    ((b ^^ (u && p && q)) ^^ (u && q && (p ^^ q)) ^^
      (v && q && q) ^^ (v && (p ^^ q) && (p ^^ q))) = sign b u v p q := by
  unfold sign
  decide +revert +kernel
#print axioms rectangle
#print axioms force
#print axioms closed
#print axioms recover
#print axioms graph
end Cone
