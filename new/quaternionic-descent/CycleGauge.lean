import Std

/- The nine nondegenerate bars of QuaternionClass.cyc in i^x j^y z^s order.
   Pair gauge values may be arbitrary integers, including quarter-phase numerators. -/
namespace CycleGauge
abbrev Q := BitVec 3

def mul (a b : Q) : Q :=
  let s := (a.getLsbD 0 && b.getLsbD 0) ^^ (a.getLsbD 1 && b.getLsbD 1) ^^
    (a.getLsbD 1 && b.getLsbD 0)
  a ^^^ b ^^^ (if s then 4 else 0)

def eval (f : Q → Q → Q → Int) : Int :=
  -f 1 1 2 + f 1 2 1 - f 1 2 2 - f 1 3 2 - f 1 4 2 -
   f 1 5 2 - f 1 6 2 + f 2 1 2 + f 2 3 1

def cob (p : Q → Q → Int) (g h k : Q) :=
  p h k - p (mul g h) k + p g (mul h k) - p g h

theorem gauge (p : Q → Q → Int) (f : Q → Q → Q → Int)
    (left : ∀ x, p 0 x = 0) (right : ∀ x, p x 0 = 0) :
    eval (fun g h k => f g h k + cob p g h k) = eval f := by
  simp only [eval, cob]
  have h1 : mul 1 1 = 4 := rfl
  have h2 : mul 1 2 = 3 := rfl
  have h3 : mul 2 1 = 7 := rfl
  have h4 : mul 2 2 = 4 := rfl
  have h5 : mul 1 3 = 6 := rfl
  have h6 : mul 3 2 = 5 := rfl
  have h7 : mul 1 4 = 5 := rfl
  have h8 : mul 4 2 = 6 := rfl
  have h9 : mul 1 5 = 0 := rfl
  have ha : mul 5 2 = 7 := rfl
  have hb : mul 1 6 = 7 := rfl
  have hc : mul 6 2 = 0 := rfl
  have hd : mul 2 3 = 1 := rfl
  have he : mul 3 1 = 2 := rfl
  simp only [h1,h2,h3,h4,h5,h6,h7,h8,h9,ha,hb,hc,hd,he,left,right]
  omega

def localBeta (g h k : Q) : Int :=
  if g.getLsbD 0 && h.getLsbD 0 && k.getLsbD 1 then 1 else 0

theorem pairing : eval localBeta = -3 := by decide

theorem calibrated (p : Q → Q → Int) (left : ∀ x, p 0 x = 0) (right : ∀ x, p x 0 = 0) :
    eval (fun g h k => localBeta g h k + cob p g h k) % 2 = 1 := by
  rw [gauge p localBeta left right, pairing]

  decide

#print axioms gauge
#print axioms pairing
#print axioms calibrated
end CycleGauge
