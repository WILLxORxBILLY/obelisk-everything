import Std
namespace Recycling
set_option autoImplicit false

abbrev Bits := Nat → Bool
abbrev Fn := Bits → Bool

/-- Syntactic degree bound on square-free binary polynomials. -/
inductive Deg : Nat → Fn → Prop
  | const (v : Bool) : Deg 0 (fun _ => v)
  | plus {n f g} : Deg n f → Deg n g → Deg n (fun x => f x ^^ g x)
  | pad {n f} : Deg n f → Deg (n+1) f
  | bit {n f} (i : Nat) : Deg n f → Deg (n+1) (fun x => x i && f x)

theorem constD (v : Bool) (n : Nat) : Deg n (fun _ => v) := by
  induction n with
  | zero => exact .const v
  | succ _ h => exact .pad h

theorem times {n m : Nat} {f g : Fn} (hf : Deg n f) (hg : Deg m g) :
    Deg (m+n) (fun x => f x && g x) := by
  induction hf with
  | const v => cases v <;> simp; exact constD _ _; exact hg
  | plus a b u v =>
    simp only [Bool.and_xor_distrib_right]
    exact .plus u v
  | pad _ u => exact .pad u
  | bit i _ u =>
    simp only [Bool.and_assoc]
    exact .bit i u

def edit (x : Bits) (i : Nat) (v : Bool) : Bits := fun j => if j = i then v else x j
def diff (f : Fn) (i : Nat) : Fn := fun x => f (edit x i false) ^^ f (edit x i true)

theorem restrictD {n : Nat} {f : Fn} (hf : Deg n f) (i : Nat) (b : Bool) :
    Deg n (fun x => f (edit x i b)) := by
  induction hf with
  | const v => exact .const v
  | plus _ _ u v => exact .plus u v
  | pad _ u => exact .pad u
  | bit j _ u =>
    by_cases c : j = i
    · subst j; simp only [edit, ite_true]; cases b
      · simp only [Bool.false_and]; exact constD _ _
      · simp only [Bool.true_and]; exact .pad u
    · simp only [edit, ite_eq_right c]
      exact .bit j u

theorem diffD {n : Nat} {f : Fn} (hf : Deg n f) (i : Nat) :
    match n with
    | 0 => diff f i = (fun _ => false)
    | k+1 => Deg k (diff f i) := by
  induction hf with
  | const v => cases v <;> rfl
  | @plus n f g _ _ u v =>
    have id : diff (fun x => f x ^^ g x) i = (fun x => diff f i x ^^ diff g i x) := by
      funext x
      simp [diff, Bool.xor_left_comm]
    rw [id]
    cases n with
    | zero => simp [u,v]
    | succ => exact .plus u v
  | @pad n f _ u =>
    cases n with
    | zero => simp only at u; rw [u]; exact .const false
    | succ => exact .pad u
  | @bit n f j h u =>
    by_cases c : j = i
    · subst j
      have id : diff (fun x => x i && f x) i = fun x => f (edit x i true) := by
        funext x; simp [diff,edit]
      rw [id]; exact restrictD h i true
    · have id : diff (fun x => x j && f x) i = fun x => x j && diff f i x := by
        funext x; simp [diff,edit,c,Bool.and_xor_distrib_left]
      rw [id]
      cases n with
      | zero => simp only at u; simp [u]; exact .const false
      | succ => exact .bit j u

def delta (n : Nat) : Fn :=
  match n with
  | 0 => fun _ => true
  | k+1 => fun x => !x k && delta k x

theorem invariant {n i : Nat} (h : n ≤ i) (x : Bits) (b : Bool) :
    delta n (edit x i b) = delta n x := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have q : k ≠ i := by omega
    simp only [delta,ih (by omega),edit,ite_eq_right q]

theorem diff_delta (k : Nat) : diff (delta (k+1)) k = delta k := by
  funext x
  simp only [diff,delta,invariant (Nat.le_refl k),edit,ite_true]
  simp

theorem bound {n m : Nat} (h : Deg m (delta n)) : n ≤ m := by
  induction n generalizing m with
  | zero => omega
  | succ k ih =>
    have d := diffD h k
    rw [diff_delta] at d
    cases m with
    | succ m => exact Nat.succ_le_succ (ih d)
    | zero =>
      have one : ∀ i, delta i (fun _ => false) = true := by
        intro i; induction i <;> simp_all [delta]
      have w := congrFun (show delta k = (fun _ => false) from d) (fun _ => false)
      simp [one] at w

def agree : List Fn → Fn
  | [] => fun _ => true
  | q::t => fun x => agree t x && q x

theorem charge {n m : Nat} {f : Fn} (h : Deg m f) (qs : List Fn)
    (test : ∀ q ∈ qs, Deg 1 q)
    (certificate : (fun x => agree qs x && f x) = delta n) : n ≤ m + qs.length := by
  have D : Deg qs.length (agree qs) := by
    clear certificate
    induction qs with
    | nil => exact .const true
    | cons q qs ih =>
      rw [List.length_cons, Nat.add_comm,agree]
      exact times (ih (fun g a => test g (by simp [a]))) (test q (by simp))
  apply bound
  rw [←certificate]
  exact times D h

-- Terminal 4-coordinate pocket. The remaining possible (b,c) states are
-- (0,0),(0,1),(1,0) at d=0 and only (1,1) at d=d*. Choose d*=(1,0).
theorem last_hit (s t b c : Bool) :
    ((((!s && !t) ^^ (b && c && !t)) && !(s ^^ b ^^ c))) =
       (!s && !t && !b && !c) := by
  cases s <;> cases t <;> cases b <;> cases c <;> decide

#print axioms times
#print axioms diffD
#print axioms bound
#print axioms charge
#print axioms last_hit
end Recycling
