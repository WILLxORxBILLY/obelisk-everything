import Recall
import Unbounded

namespace Capacity
open Obelisk
variable {X R : Type}

def future (F : X → X) (O : X → Bool) (x : X) (n : Nat) := O (F^[n] x)
def bounded (F : X → X) (O : X → Bool) :=
  ∃ (Y : Type) (_ : Finite Y) (read : X → Y), Visibility.Rec read (future F O)

theorem criterion (F : X → X) (onto : Function.Surjective F) (O : X → Bool) :
    bounded F O ↔ ∃ p : Nat, 0 < p ∧ ∀ x, O (F^[p] x) = O x := by
  constructor
  · rintro ⟨Y,fin,read,decode,correct⟩
    let : Finite Y := fin
    let col := fun n (r : {y // ∃ x, read x = y}) => decode r n
    obtain ⟨i,j,ne,e⟩ := Finite.exists_ne_map_eq_of_infinite col
    have ret (a b : Nat) (lt : a < b) (same : col a = col b) :
        ∃ p : Nat, 0 < p ∧ ∀ x, O (F^[p] x) = O x := by
      refine ⟨b-a,by omega,?_⟩
      intro x
      obtain ⟨z,rfl⟩ := onto.iterate a x
      have q := congrFun same ⟨read z,z,rfl⟩
      unfold col at q
      rw [correct] at q
      unfold future at q
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel lt.le]
      exact q.symm
    rcases lt_or_gt_of_ne ne with t|t
    · exact ret i j t e
    · exact ret j i t e.symm
  · rintro ⟨p,hp,same⟩
    refine ⟨Fin p → Bool,inferInstance,fun x i => O (F^[i.val] x),?_⟩
    rw [Visibility.Rec,Obelisk.recovery_iff_constant_on_fibres]
    intro x y e
    funext n
    unfold future
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      by_cases small : n < p
      · exact congrFun e ⟨n,small⟩
      have t := ih (n-p) (by omega)
      have red (z : X) : O (F^[n] z) = O (F^[n-p] z) := by
        have r := same (F^[n-p] z)
        rw [← Function.iterate_add_apply, show p+(n-p)=n by omega] at r
        exact r
      rw [red x,red y,t]

abbrev State := ℤ × ℤ × Bool
def flip (x l : ℤ) (v : Bool) := (v ^^ decide (x=0)) ^^ decide (x=l)
def grow (x : ℤ) : ℤ := if x=0 then 1 else 0
def dir (v : Bool) : ℤ := if v then 1 else -1
def step (s : State) : State :=
  let v := flip s.1 s.2.1 s.2.2
  (s.1+dir v,s.2.1+grow s.1,v)
def back (s : State) : State :=
  let x := s.1 - dir s.2.2
  let l := s.2.1 - grow x
  (x,l,flip x l s.2.2)
theorem flip2 (x l : ℤ) (v : Bool) : flip x l (flip x l v) = v := by
  unfold flip
  cases v <;> cases decide (x=0) <;> cases decide (x=l) <;> rfl
theorem reversible (s : State) : back (step s) = s ∧ step (back s) = s := by
  simp [step,back,flip2]

def mark (n : Nat) : State := (0,n+1,false)
def obs (s : State) := decide (s.1=0)
theorem outbound (n i : Nat) (h : i ≤ n+1) :
    step^[i+1] (mark n) = ((i:ℤ)+1,(n:ℤ)+2,true) := by
  induction i with
  | zero =>
    simp [step,mark,flip,dir,grow,show (0:ℤ) ≠ (n:ℤ)+1 by omega]
    omega
  | succ i ih =>
    rw [Function.iterate_succ_apply',ih (by omega)]
    simp [step,flip,dir,grow,show (i:ℤ)+1 ≠ 0 by omega,
      show (i:ℤ)+1 ≠ (n:ℤ)+2 by omega]

theorem inbound (n i : Nat) (h : i ≤ n+1) :
    step^[n+3+i] (mark n) = ((n:ℤ)+1-i,(n:ℤ)+2,false) := by
  induction i with
  | zero =>
    rw [Nat.add_zero,Function.iterate_succ_apply',outbound n (n+1) le_rfl]
    simp [step,flip,dir,grow,
      show (n:ℤ)+1+1 = (n:ℤ)+2 by omega,show (n:ℤ)+2 ≠ 0 by omega]
    omega
  | succ i ih =>
    rw [Nat.add_succ,Function.iterate_succ_apply',ih (by omega)]
    simp [step,flip,dir,grow,show (n:ℤ)+1-i ≠ 0 by omega,
      show (n:ℤ)+1-i ≠ (n:ℤ)+2 by omega]
    omega

theorem hit (n : Nat) : step^[2*n+4] (mark n) = mark (n+1) := by
  rw [show 2*n+4 = n+3+(n+1) by omega,inbound n (n+1) le_rfl]
  simp [mark]
  omega

theorem orbit (n : Nat) : step^[n*(n+3)] (mark 0) = mark n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show (n+1)*(n+1+3)=2*n+4+n*(n+3) by ring,
      Function.iterate_add_apply,ih,hit]

theorem silent (n j : Nat) (pos : 0 < j) (lt : j < 2*n+4) :
    obs (step^[j] (mark n)) = false := by
  by_cases t : j ≤ n+2
  · rw [show j = (j-1)+1 by omega,outbound n (j-1) (by omega)]
    simp [obs]
    omega
  rw [show j=n+3+(j-(n+3)) by omega,inbound n (j-(n+3)) (by omega)]
  simp [obs]
  omega

theorem separate {n m : Nat} (lt : n < m) :
    future step obs (mark n) ≠ future step obs (mark m) := by
  intro e
  have t := congrFun e (2*n+4)
  unfold future at t
  rw [hit,silent m _ (by omega) (by omega)] at t
  contradiction

theorem infiniteRead [Finite R] (read : Nat → R) :
    ¬ Visibility.Rec read (fun n => future step obs (mark n)) := by
  rw [Visibility.Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  obtain ⟨i,j,ne,e⟩ := Finite.exists_ne_map_eq_of_infinite read
  rcases lt_or_gt_of_ne ne with t|t
  · exact separate t (ok i j e)
  · exact separate t (ok j i e.symm)

#print axioms criterion
#print axioms reversible
#print axioms orbit
#print axioms infiniteRead
end Capacity

namespace Capacity
/- On the finite affine part, refl a z is S_{∞,a} z and
   mid p z is S_{∞, S_{0,p} ∞} z. Only the latter uses the diagonal. -/
def refl (a z : ℤ) := 2*a-z
def mid (p z : ℤ) := if p=0 then z else p-z
def turn (x l v : ℤ) :=
  refl l (refl x (mid (refl x (refl l 0)) v))
def inc (x l : ℤ) :=
  mid x (refl 1 (refl 0 (mid x (refl 1 (refl 0 l)))))
def circuit (s : ℤ × ℤ × ℤ) :=
  let v := turn s.1 s.2.1 (turn s.1 0 s.2.2)
  (refl v (refl 0 s.1),inc s.1 s.2.1,v)
def code (s : State) := (4*s.1,4*s.2.1,2*dir s.2.2)

theorem turn_eq (x l v : ℤ) : turn x l v = if x=l then v else -v := by
  unfold turn refl mid
  split_ifs <;> omega

theorem inc_eq (x l : ℤ) : inc x l = if x=0 then l+4 else l := by
  unfold inc mid refl
  split_ifs <;> omega

theorem compiled (s : State) : circuit (code s) = code (step s) := by
  obtain ⟨x,l,v⟩ := s
  simp only [circuit,code,step,turn_eq,inc_eq,flip,dir,grow,refl]
  by_cases a : x=0 <;> by_cases b : x=l <;> cases v <;>
    simp [a,b,show (4*x=0) ↔ x=0 by omega,show (4*x=4*l) ↔ x=l by omega] <;> omega
#print axioms compiled
end Capacity
