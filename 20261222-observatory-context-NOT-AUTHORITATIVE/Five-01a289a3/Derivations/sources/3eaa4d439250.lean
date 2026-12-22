import CrossingRoutes

/-! Distinguish a comparison with identity from a comparison compatible
with sliding one more crossing. Returns are closed lines on the orbit. -/
namespace Cross
open Junction
set_option maxHeartbeats 1000000

def lag (p : Arrow) : Int := closedLine p p 0 1 % 16
def repeats (p : Arrow) : Nat → Arrow
  | 0 => nil
  | n+1 => plus p (rotL (repeats p n))
def atRow : Nat → K4 → K4
  | 0 => id
  | n+1 => fun x => atRow n (turn x)
def Cancels (p : Arrow) (n : Nat) := Same (repeats p n) nil
def Slides (p : Arrow) (n : Nat) := ∃ u : Cell K4,
  (∀ x, Zero (u (turn x) - u x)) ∧
  ∀ x y, Zero (u y - u x + repeats p n x y)

variable {F : Obj} {p q : Arrow}

theorem pairStable (h : Stable p) (x y : K4) :
    Zero (closedLine p p (turn x) (turn y) - closedLine p p x y) := by
  have k := h x y
  have z : ∀ x, turn (turn x) = halfTurn x := by decide
  simp only [Zero,closedLine,plus,rotL,restrictLine,z]
  omega

theorem twiceLag (f : invariant F halfTurn) (e : Exchanges F p) :
    readSquare p = (2 * lag p) % 16 := by
  have k := (close f (p:=p) (q:=p) (H:=F) e e).1 0 1 2
  have h := pairStable e.2 0 1
  change (closedLine p p 1 2 - closedLine p p 0 1) % 16 = 0 at h
  change closedLine p p 0 2 % 16 = _
  unfold lag
  omega

theorem lagClass (a : Exchanges F p) (b : Exchanges F q) :
    Same p q ↔ lag p = lag q := by
  have i := a.1 0 1 2
  have j := b.1 0 1 2
  rw [cell_iff (F:=F) (H:=rotF F) a b]
  change p 0 2 % 16 = q 0 2 % 16 ↔
    (p 0 1 + p 1 2) % 16 = (q 0 1 + q 1 2) % 16
  omega

theorem toggle (e : Exchanges F p) :
    Exchanges F (plus p sign) ∧ lag (plus p sign) = (lag p + 8) % 16 := by
  refine ⟨chain (H:=rotF F) e (signClass _).1,?_⟩
  have a : sign 0 1 = 0 := rfl
  have b : sign 1 2 = 8 := rfl
  change (p 0 1 + sign 0 1 + (p 1 2 + sign 1 2)) % 16 =
    ((p 0 1 + p 1 2) % 16 + 8) % 16
  omega

theorem stableRepeat (h : Stable p) (n : Nat) : Stable (repeats p n) := by
  induction n with
  | zero => intro x y; rfl
  | succ n ih =>
    intro x y
    have a := h x y
    have b := ih (turn x) (turn y)
    have u : ∀ a, turn (halfTurn a) = halfTurn (turn a) := by decide
    simp only [repeats,rotL,plus,restrictLine,u]
    omega

theorem even (h : Stable p) (m : Nat) (x y : K4) :
    repeats p (2*m) x y % 16 = ((m:Int)*closedLine p p x y) % 16 := by
  induction m with
  | zero => simp [repeats,nil]
  | succ m ih =>
    have a := stableRepeat h (2*m) x y
    have z : ∀ x, turn (turn x) = halfTurn x := by decide
    rw [show 2*(m+1) = 2*m+1+1 by omega,Int.natCast_succ,Int.add_mul,Int.one_mul]
    simp only [repeats,plus,rotL,restrictLine,z]
    change _ = ((m:Int)*closedLine p p x y + closedLine p p x y) % 16
    unfold closedLine plus rotL restrictLine at ih ⊢
    omega

theorem closedRepeat (f : invariant F halfTurn) (e : Exchanges F p) (m : Nat) :
    Hom F F (repeats p (2*m)) := by
  induction m with
  | zero => exact unit F
  | succ m ih =>
    have a : Hom F (rotF F) p := e
    have b := chain a (rotate ih)
    have c := rotate b
    rw [twice f] at c
    rw [show 2*(m+1) = 2*m+1+1 by omega]
    exact chain a c

theorem cancel_iff (f : invariant F halfTurn) (e : Exchanges F p) (m : Nat) :
    Cancels p (2*m) ↔ ((m : Int) * readSquare p) % 16 = 0 := by
  rw [Cancels,erase (closedRepeat f e m),measure,even e.2]
  change ((m : Int)*closedLine p p 0 2)%16 = 0 ↔
    ((m : Int)*(closedLine p p 0 2 % 16))%16 = 0
  rw [Int.mul_emod,Int.mul_emod (m:Int) (_ % 16),Int.emod_emod]

theorem slide_iff (f : invariant F halfTurn) (e : Exchanges F p) (m : Nat) :
    Slides p (2*m) ↔ ((m : Int) * lag p) % 16 = 0 := by
  have edge : repeats p (2*m) 0 1 % 16 = ((m:Int) * lag p) % 16 := by
    rw [even e.2,lag,Int.mul_emod,Int.mul_emod (m:Int) (_ % 16),Int.emod_emod]
  rw [← edge]
  constructor
  · rintro ⟨u,h,k⟩
    have a := h 0
    have b := k 0 1
    change (u 1 - u 0) % 16 = 0 at a
    unfold Zero at b
    omega
  · intro z
    let q := repeats p (2*m)
    have eq (x y : K4) : q (turn x) (turn y) % 16 = q x y % 16 := by
      unfold q
      rw [even e.2,even e.2]
      have a := pairStable e.2 x y
      have b : closedLine p p (turn x) (turn y) % 16 = closedLine p p x y % 16 := by
        unfold Zero at a
        omega
      rw [Int.mul_emod,b,← Int.mul_emod]
    have v (x : K4) : q x (turn x) % 16 = 0 := by
      have a := eq 0 1
      have b := eq 1 2
      have c := eq 2 3
      change q 0 1 % 16 = 0 at z
      have all : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := (by decide : ∀ i : K4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) x
      rcases all with g|g|g|g <;> subst x
      · exact z
      · exact a.trans z
      · exact b.trans (a.trans z)
      · exact c.trans (b.trans (a.trans z))
    have k := (closedRepeat f e m).1
    refine ⟨fun x => -q 0 x,?_,?_⟩
    · intro x
      have u := k 0 x (turn x)
      have a := v x
      simp only [Zero,q] at a ⊢
      omega
    · intro x y
      have u := k 0 x y
      simp only [Zero,q]
      omega

end Cross
#print axioms Cross.pairStable
#print axioms Cross.twiceLag
#print axioms Cross.lagClass
#print axioms Cross.toggle
#print axioms Cross.stableRepeat
#print axioms Cross.even
#print axioms Cross.closedRepeat
#print axioms Cross.cancel_iff
#print axioms Cross.slide_iff
