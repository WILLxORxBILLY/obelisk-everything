import Obelisk
import Separate
/-! Only the register interface from the earlier study is used. The set
of sites is arbitrary. All opposite pairs may write to any third site. -/
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 8000000
set_option maxRecDepth 5000
abbrev Board (I : Type) := I → X
variable {I : Type} [DecidableEq I] {k : Law} {side : I → Bool}
def put (s : Board I) (i : I) (z : X) : Board I := fun j => if j = i then z else s j
@[simp] theorem here (s : Board I) (i : I) (z : X) : put s i z i = z := by simp [put]
@[simp] theorem away (s : Board I) (i : I) (z : X) {j : I} (h : j ≠ i) :
    put s i z j = s j := by simp [put,h]
def add (k : Law) (s : Board I) (i : I) (a : V) := put s i (k.add (s i) a)
def Opp (side : I → Bool) (i j : I) := side i ≠ side j
omit [DecidableEq I] in
theorem apart {i j : I} (h : Opp side i j) : i ≠ j := fun e => h (congrArg side e)
def cmd (s : Board I) (i j : I) := F (s i).1 (s j).1

-- Reachability by a finite sequence of single mixed writes only.
inductive Walk (k : Law) (side : I → Bool) : Board I → Board I → Prop where
 | stay (s) : Walk k side s s
 | fire (s) (i j d : I) (o : Opp side i j) (di : d ≠ i) (dj : d ≠ j) :
     Walk k side s (add k s d (cmd s i j))
 | join {s t u} : Walk k side s t → Walk k side t u → Walk k side s u

theorem step (s : Board I) {i j d : I} {a : V} (o : Opp side i j) (di : d ≠ i) (dj : d ≠ j)
    (h : cmd s i j = a) : Walk k side s (add k s d a) := by
  rw [← h]; exact .fire _ _ _ _ o di dj

theorem toggle (s : Board I) {i j d : I} {a : V} (o : Opp side i j)
    (di : d ≠ i) (dj : d ≠ j) (h : cmd s i j = a) : Walk k side (add k s d a) s := by
  let z := add k s d a
  let u := add k z d a
  let v := add k u d a
  have c (t : Board I) : cmd (add k t d a) i j = cmd t i j := by
    simp [cmd, add,Ne.symm di,Ne.symm dj]
  have w : Walk k side z (add k v d a) := .join (step z o di dj ((c s).trans h))
    (.join (step u o di dj ((c z).trans ((c s).trans h)))
      (step v o di dj ((c u).trans ((c z).trans ((c s).trans h)))))
  have q : add k v d a = s := by
    funext l
    by_cases e : l = d <;> simp [v,u,z,add,e,k.cancel]
  rw [q] at w
  exact w
theorem reverse {s t : Board I} (h : Walk k side s t) : Walk k side t s := by
  induction h with
  | stay => exact .stay _
  | fire s i j d o di dj => exact toggle s o di dj rfl
  | join _ _ a b => exact .join b a

-- Borrow a site and return its full hidden value. The original pulse
-- may use either anchor but never reads the external destination.
theorem borrow (s : Board I) {i j w d : I} {v a : V}
    (o : Opp side i j) (wi : w ≠ i) (wj : w ≠ j)
    (di : d ≠ i) (dj : d ≠ j) (dw : d ≠ w) (c : cmd s i j = v)
    (doIt : Walk k side (add k s w v) (add k (add k s w v) d a)) :
    Walk k side s (add k s d a) := by
  have h : cmd (add k s d a) i j = v := by
    simp [cmd,add,Ne.symm di,Ne.symm dj]; exact c
  have eq : add k (add k s w v) d a = add k (add k s d a) w v := by
    funext l
    by_cases e : l = d
    · simp [add,e,dw]
    by_cases f : l = w <;> simp [add,e,f,Ne.symm dw]
  rw [eq] at doIt
  exact .join (step _ o wi wj c) (.join doIt (toggle _ o wi wj h))

def Room (side : I → Bool) := ∀ (b : Bool) (u v : I), ∃ w, side w = b ∧ w ≠ u ∧ w ≠ v

-- Two distinct labels a,b produce c immediately. To issue a, obtain c
-- temporarily on the a side, paired with b. A dirty helper may first
-- have to toggle from a to b.
theorem firstLetter (s : Board I) {i j d : I} {a b : V} (room : Room side)
    (o : Opp side i j) (di : d ≠ i) (dj : d ≠ j) (ai : (s i).1 = a) (bj : (s j).1 = b)
    (ha : a ≠ 0) (hb : b ≠ 0) : Walk k side s (add k s d a) := by
  have ab : cmd s i j = F a b := by simp [cmd,ai,bj]
  by_cases eq : a = b
  · exact step s o di dj (by rw [ab,← eq];simp [F,ha])
  obtain ⟨w,sw,wi,wd⟩ := room (side i) i d
  have ow : Opp side w j := by unfold Opp; rw [sw];exact o
  have wj := apart ow
  have dw := Ne.symm wd
  have tab : ∀ l r : V, l ≠ 0 → r ≠ 0 → l ≠ r →
      F (F l r) r = l ∧ F r r = r ∧ xor l r = F l r ∧ xor l (F l r) = r ∧
      xor 0 (F l r) = F l r ∧ ∀ z : V, z = 0 ∨ z = l ∨ z = r ∨ z = F l r := by decide +kernel
  obtain ⟨back,bb,ax,bx,zx,four⟩ := tab a b ha hb eq
  have fromB (t : Board I) (ti : (t i).1 = a) (tj : (t j).1 = b) (tw : (t w).1 = b) :
      Walk k side t (add k t d a) := by
    have ib : cmd t w j = b := by simp only [cmd,tw,tj,bb]
    apply borrow t ow (Ne.symm wi) (apart o) dw dj di ib
    apply step _ o di dj
    simp only [cmd,add,here,away _ _ _ (Ne.symm (apart o)),k.showAdd,ti,tj,ax,back]
  rcases four (s w).1 with h|h|h|h
  · apply borrow s o wi wj di dj dw ab
    apply step _ ow dw dj
    simp only [cmd,add,here,away _ _ _ (Ne.symm wj),k.showAdd,h,bj,zx,back]
  · apply borrow s o wi wj di dj dw ab
    apply fromB
    · simp [add, Ne.symm wi,ai]
    · simp [add, Ne.symm wj,bj]
    · simp [add,k.showAdd,h,bx]
  · exact fromB _ ai bj h
  · exact step s ow dw dj (by simp only [cmd,h,bj,back])
