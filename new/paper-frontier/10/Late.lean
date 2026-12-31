import Acquisition
open Acquisition
namespace Borrow
set_option maxHeartbeats 3000000
def total (f : Nat → Rat) : Nat → Rat
 | 0 => 0
 | n+1 => total f n + f n
def dot (m : Nat) (X Y : Grid) :=
 total (fun i => total (fun j => X i j * Y i j) m) m
def Pad (m : Nat) (X : Grid) := ∀ i j, m≤i ∨ m≤j → X i j = 0

theorem eqTotal (f g : Nat → Rat) (n : Nat) (h : ∀ i, i<n → f i = g i) :
 total f n = total g n := by
 induction n with
 | zero => rfl
 | succ n ih => rw [total, total, h _ (by omega), ih (by intros;apply h;omega)]

theorem nonneg (f : Nat → Rat) (n : Nat) (h : ∀ i, 0 ≤ f i) :
 0 ≤ total f n ∧ (total f n = 0 → ∀ i, i<n → f i=0) := by
 induction n with
 | zero => simp [total]
 | succ n ih =>
    rw [total]
    have := h n
    constructor
    · grind
    intro z i hi
    by_cases e : i=n
    · grind
    exact ih.2 (by grind) i (by omega)

theorem definite (m : Nat) (X : Grid) (h : dot m X X=0) (pad : Pad m X) :
 ∀ i j, X i j=0 := by
 have pos : ∀ i j, 0 ≤ X i j * X i j := by
    intro i j
    by_cases a : 0 ≤ X i j
    · exact Rat.mul_nonneg a a
    have b : 0 ≤ -X i j := by grind
    have := Rat.mul_nonneg b b
    grind
 intro i j
 by_cases out : m≤i ∨ m≤j
 · exact pad _ _ out
 have row := (nonneg (fun i => total (fun j => X i j * X i j) m) m
    (fun i => (nonneg _ m (pos i)).1)).2 h i (by omega)
 have := (nonneg _ m (pos i)).2 row j (by omega)
 grind

def flux (X Y : Grid) (i j : Nat) :=
 X (i+1) j * Y i j - X i j * Y (i+1) j
def diff (f : Nat → Rat) (i : Nat) := f i - (if i>0 then f (i-1) else 0)
theorem telescope (f : Nat → Rat) (m : Nat) :
 total (diff f) m = if 0<m then f (m-1) else 0 := by
 induction m with
 | zero => simp [total]
 | succ m ih => rw [total,ih];unfold diff;split <;> grind

theorem sumDiff (f g : Nat → Rat) (m : Nat) :
 total (fun i => f i-g i) m = total f m - total g m := by
 induction m with
 | zero => simp [total];grind
 | succ m ih => rw [total,ih,total,total];grind

theorem zeroTot (f : Nat → Rat) (m : Nat) (h : ∀ i, f i=0) : total f m = 0 := by
 induction m with
 | zero => rfl
 | succ n ih => rw [total,ih,h];grind

theorem subZ (x : Rat) : x-0=x := by grind
theorem green (m : Nat) (X Y : Grid) (x : Pad m X) (y : Pad m Y) :
 dot m (tick m X) Y = dot m X (tick m Y) := by
 let u := fun i j => flux X Y i j/4
 let v := fun j i => (X i j*Y i (j+1)-X i (j+1)*Y i j)/4
 let b := fun i => total (u i) m
 have h : ∀ i, i<m → total (fun j => tick m X i j * Y i j) m -
     total (fun j => X i j * tick m Y i j) m = diff b i := by
    intro i hi
    have hv : total (diff (fun j => v j i)) m = 0 := by
      rw [telescope]
      simp [show 0<m by omega,v,show m-1+1=m by omega,x i m (by omega),y i m (by omega)];grind
    have hu : diff b i = total (fun j => diff (fun l => u l j) i) m := by
      unfold diff b
      by_cases e : 0<i
      · simp only [e, ite_true,sumDiff]
      simp [e,subZ]
    rw [hu,←sumDiff,←subZ (total (fun j => diff (fun l => u l j) i) m),←hv,←sumDiff]
    apply eqTotal
    intro j hj
    simp only [tick,hi,hj,and_self,ite_true,diff,u,v,flux]
    split <;> split <;> grind
 unfold dot
 have hb : total (diff b) m=0 := by
    rw [telescope]
    split
    · rename_i e
      unfold b
      apply zeroTot
      intro j
      simp [u,flux,show m-1+1=m by omega,x m j (by omega),y m j (by omega)];grind
    rfl
 have := eqTotal _ _ m h
 rw [sumDiff,hb] at this
 grind
end Borrow
namespace Borrow
set_option maxHeartbeats 3000000
theorem padHist (m : Nat) (F : Grid) (pad : Pad m F) (t : Nat) : Pad m (history m F t) := by
  cases t with
  | zero => exact pad
  | succ t =>
    intro a b h
    rw [history,tick];split <;> grind

theorem symHist (m : Nat) (F : Grid) (sym : ∀ i j, F i j = F j i)
    (t i j : Nat) : history m F t i j=history m F t j i := by
  induction t generalizing i j with
  | zero => exact sym i j
  | succ t ih =>
    rw [history,tick,tick]
    have := ih (i+1) j
    have := ih i (j+1)
    have := ih (i-1) j
    have := ih i (j-1)
    grind

theorem parity (m p : Nat) (F : Grid) (ch : ∀ i j, (i+j)%2≠p → F i j=0)
   (t i j : Nat) (e : (t+i+j)%2≠p) : history m F t i j=0 := by
  induction t generalizing i j with
  | zero => exact ch i j (by omega)
  | succ t ih =>
    rw [history,tick]
    split
    · rw [ih (i+1) j (by omega),ih i (j+1) (by omega)]
      split <;> split <;> first
        | solve | grind
        | solve | rw [ih (i-1) j (by omega), ih i (j-1) (by omega)];grind
        | solve | rw [ih (i-1) j (by omega)];grind
        | solve | rw [ih i (j-1) (by omega)];grind
    rfl

theorem shift (m : Nat) (F : Grid) (a t : Nat) :
    history m F (a+t)=history m (history m F a) t := by
  induction t with
  | zero => rfl
  | succ t ih => exact congrArg (tick m) ih

theorem back (m : Nat) (F : Grid) (pad : Pad m F) (t : Nat)
    (z : ∀ i j, history m F (t+1) i j = 0) : ∀ i j, tick m F i j = 0 := by
  induction t with
  | zero => exact z
  | succ t ih =>
    apply ih
    apply definite m _ _ (padHist m F pad (t+1))
    change dot m (tick m (history m F t)) (history m F (t+1)) = 0
    rw [green m _ _ (padHist m F pad t) (padHist m F pad (t+1))]
    unfold dot
    apply zeroTot
    intro i
    apply zeroTot
    intro j
    change history m F t i j * history m F (t+1+1) i j = 0
    rw [z,Rat.mul_zero]

-- d is any even shift for the odd subspace, any odd shift for the even subspace.
theorem late (m p d : Nat) (F : Grid)
   (sym : ∀ i j, F i j=F j i) (pad : Pad m F) (diag : ∀ i, F i i=0)
   (ch : ∀ i j, (i+j)%2≠p → F i j=0) (par : d%2≠p)
   (read : ∀ t i, sampled m t i → t%2=1 → history m F (d+t) i i=0) :
   ∀ i j, F i j=0 := by
  have z := acquire m (history m F d) (symHist m F sym d) (padHist m F pad d)
    (fun i => parity m p F ch d i i (by omega)) (by
      intro t i obs
      rw [←shift]
      by_cases e : t%2=1
      · exact read t i obs e
      exact parity m p F ch _ _ _ (by omega))
  cases d with
  | zero => exact z
  | succ t =>
    have h := back m F pad t z
    have vanish : ∀ k i j, history m F (k+1) i j=0 := by
      intro k
      induction k with
      | zero => exact h
      | succ k ih =>
        intro i j
        rw [history,tick];simp only [ih];split <;> grind
    apply acquire m F sym pad diag
    intro k i obs
    cases k with
    | zero => exact diag i
    | succ k => exact vanish k i i

#print axioms late
end Borrow
