import JunctionOrbit

/-! Exchange on the product itself. All lifted phases now count sixteenths.
The two graphs on the ends and their cochains determine the output defect.
The choice of a particular exchange lift cancels in its square. -/
namespace Junction
open ObeliskV6.Bridges.CosetLoops (Full overlap cycle)
set_option maxHeartbeats 8000000

def Exchanges (F : Face K4) (p : Line K4) :=
  (∀ a b c, (p b c - p a c + p a b -
    2 * (F (turn a) (turn b) (turn c) - F a b c)) % 16 = 0) ∧
  ∀ a b, (p (halfTurn a) (halfTurn b) - p a b) % 16 = 0

def readSquare (p : Line K4) := (p 0 2 + p 1 3) % 16
def traceCycle (F : Face K4) :=
  df F 0 1 1 2 + df F 0 1 2 3 + df F 0 1 3 0 + df F 0 1 0 1

theorem squareFormula {F : Face K4} {p : Line K4}
    (z : invariant F halfTurn) (e : Exchanges F p) :
    readSquare p = (2*traceCycle F) % 16 := by
  have a := e.1 0 0 1
  have b := e.1 0 1 2
  have c := e.1 0 2 3
  have d := e.1 0 3 0
  have h := e.1 1 2 3
  have q := z 0 1 2
  have s := e.2 1 2
  simp only [readSquare,turn,halfTurn,
    show (0:K4)+1 = 1 by rfl,show (1:K4)+1 = 2 by rfl,
    show (2:K4)+1 = 3 by rfl,show (3:K4)+1 = 0 by rfl,
    show (0:K4)+2 = 2 by rfl,show (1:K4)+2 = 3 by rfl,
    show (2:K4)+2 = 0 by rfl] at a b c d h q s ⊢
  suffices w : (p 0 2 + p 1 3 - 2*traceCycle F) % 16 = 0 by
    have aux : ∀ x y : Int, (x-y)%16=0 → x%16=y%16 := by intros; omega
    exact aux _ _ w
  unfold traceCycle df
  omega

private theorem fromCycle (F : Face K4)
    (W : ObeliskV6.Bridges.CosetLoops.Table) (t : Fin 2)
    (z : invariant F halfTurn)
    (f : ∀ a b c d : K4, (df F a b c d - W (b-a) (c-b) (d-c)) % 8 = 0)
    (h : cycle W % 8 = 4*(t.val : Int)) :
    (∃ p, Exchanges F p) ∧ ∀ p, Exchanges F p → readSquare p = 8 * (t.val : Int) := by
  let G := pull F turn
  constructor
  · have same : ∀ a b c d, (df G a b c d - df F a b c d) % 8 = 0 := by
      intro a b c d
      have h := f (turn a) (turn b) (turn c) (turn d)
      have e := f a b c d
      have sub : ∀ x y, turn x - turn y = x-y := by decide
      simp only [sub] at h
      change (df F (turn a) (turn b) (turn c) (turn d) - df F a b c d) % 8 = 0
      omega
    have iv : invariant (diff F G) halfTurn := by
      intro a b c
      have comm : ∀ x, turn (halfTurn x) = halfTurn (turn x) := by decide
      simp only [diff,G,pull,comm,z _ _ _]
    exact linePossible same iv (by decide) (flag:=fun a => decide (a.val ≥ 2)) (by decide) 0
  · intro p e
    rw [squareFormula z e]
    have a := f 0 1 1 2
    have b := f 0 1 2 3
    have c := f 0 1 3 0
    have d := f 0 1 0 1
    simp only [show (1:K4)-0 = 1 by rfl,show (1:K4)-1 = 0 by rfl,
      show (2:K4)-1 = 1 by rfl,show (3:K4)-2 = 1 by rfl,
      show (3:K4)-1 = 2 by rfl, show (0:K4)-3 = 1 by rfl,show (0:K4)-1 = 3 by rfl,
      cycle] at a b c d h
    have aux : ∀ (a b : Int), (a-b)%8=0 → (2*a)%16=2*(b%8) := by intros; omega
    have h₁ : (traceCycle F - cycle W)%8=0 := by
      unfold traceCycle cycle
      omega
    rw [aux _ _ h₁]
    unfold cycle
    omega

variable {i j k : Idx} {t : Fin 2} {l m r : Fin 8}
theorem productExchange (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
    (u : Full (overlap i j t (m-l))) (v : Full (overlap j k t (r-m))) :
    (∃ p, Exchanges (pairFace i j k t l m r) p) ∧
    ∀ p, Exchanges (pairFace i j k t l m r) p → readSquare p = 8 * (t.val : Int) := by
  exact fromCycle _ _ t (halfInvariant ij jk ik t l m r) (exactOverlap ij jk ik u v)
    (MixedOutput.residue_path i j k ij jk ik t l m r u v)

end Junction
#print axioms Junction.squareFormula
#print axioms Junction.productExchange
