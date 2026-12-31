import Std
namespace Extremal
def masks11 : List Nat := [0, 0, 3, 3, 15, 15, 65, 263, 1, 1, 7, 7, 16, 32, 131, 527, 1039]
def edges11 : List (List Nat × List Nat) := [([0, 1],[8, 9]),([8, 9],[2, 3]),([2, 3],[10, 11]),([10, 11],[4, 5]),([0, 1],[12]),([0, 1],[13]),([8, 9],[6]),([2, 3],[14]),([10, 11],[7]),([4, 5],[15]),([4, 5],[16])]
theorem masksChecked11 :
    (edges11.zipIdx.all fun ((l,r),i) =>
       l.all fun x => r.all fun y => (masks11[x]! ^^^ masks11[y]!) == 2^i) = true := by decide
def masks12 : List Nat := [0, 0, 3, 3, 3, 15, 15, 65, 519, 1, 1, 7, 7, 16, 32, 131, 259, 1039, 2063]
def edges12 : List (List Nat × List Nat) := [([0, 1],[9, 10]),([9, 10],[2, 3, 4]),([2, 3, 4],[11, 12]),([11, 12],[5, 6]),([0, 1],[13]),([0, 1],[14]),([9, 10],[7]),([2, 3, 4],[15]),([2, 3, 4],[16]),([11, 12],[8]),([5, 6],[17]),([5, 6],[18])]
theorem masksChecked12 :
    (edges12.zipIdx.all fun ((l,r),i) =>
       l.all fun x => r.all fun y => (masks12[x]! ^^^ masks12[y]!) == 2^i) = true := by decide

def word (f : α → Bool) (l : List α) (b : Bool) :=
    l.foldl (fun c j => c != f j) b
theorem parity (f g h : α → Bool) (inc : ∀ a, (f a != g a) = h a)
    (l : List α) (s t : Bool) :
    (word f l s != word g l t) = word h l (s != t) := by
  induction l generalizing s t with
  | nil => rfl
  | cons a l ih =>
    change (word f l (s != f a) != word g l (t != g a)) = word h l ((s != t) != h a)
    rw [ih, ← inc]
    congr 1
    cases s <;> cases t <;> cases f a <;> cases g a <;> decide

theorem five (k c a n : Nat) (q : n=2*k+c+a) (h : c≥1)
    (lb : k≥5) (ub : n≤12) : k=5 ∧ c+a≤2 := by omega
theorem eleven (k c a n : Nat) (q : n=2*k+c+a) (h : c≥1)
    (lb : k≥5) (ub : n≤11) : k=5 ∧ c=1 ∧ a=0 := by omega
theorem expense (s e j c : Nat) (cost : c+e≤j)
    (budget : 636*s ≤ 1000*(e+(j-c))) (nonempty : e>0) :
    s<4*(j-c) := by omega
theorem exceptionalLinks (m e j c : Nat) (cost : c+e≤j)
    (budget : m ≤ 5*(e+(j-c))) : m≤10*(j-c) := by omega
theorem gramSize (h k b c : Nat) (hk : h≤k) (bk : b≤k) (pos : 0<c)
    (hc : c≤h) : 2*(h-c)+2*b≤4*k-2 := by omega
theorem multiple (s : Nat) (hs : 0<s) (hv : 636*s≤1000) : s=1 := by omega
theorem triad (x y z : Nat) (a : x≤10) (b : y≤2) (c : z≤2) :
    1+x+y+z≤15 ∧ (10<1+x+y+z → 6≤x) := by omega
theorem cubic (x y z : Nat) (a : x≤2) (b : y≤2) (c : z≤2) :
    1+x+y+z≤7 := by omega
theorem farArms (d : Nat) (a : d+1≤10) (p : d≥1) : 1≤d ∧ d≤9 := by omega
theorem coneOrder (k : Nat) (h : 2≤k) : 2*(k-1)+k=3*k-2 := by omega
theorem imaginaryCubic (a b : Int) : 8*(a-b) - (2*a-8*b) = 6*a := by omega
theorem rationalMargin : 636^2 * 5 > (2:Nat) * 1000^2 := by decide
end Extremal
#print axioms Extremal.masksChecked11
#print axioms Extremal.masksChecked12
#print axioms Extremal.parity
#print axioms Extremal.five
#print axioms Extremal.eleven
#print axioms Extremal.expense
#print axioms Extremal.exceptionalLinks
#print axioms Extremal.gramSize
#print axioms Extremal.multiple
#print axioms Extremal.triad
#print axioms Extremal.cubic
#print axioms Extremal.farArms
#print axioms Extremal.coneOrder
#print axioms Extremal.imaginaryCubic
#print axioms Extremal.rationalMargin
