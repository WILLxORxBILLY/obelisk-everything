import Std
namespace Pivot
set_option autoImplicit false
variable {V : Type}
structure Pairing (V : Type) where
  add : V → V → V
  b : V → V → Bool
  sym : ∀ x y, b x y = b y x
  silent : ∀ x, b x x = false
  linear : ∀ x y z, b x (add y z) = (b x y ^^ b x z)

variable (P : Pairing V)
def act (x y : V) (a : Bool) := if a then P.add x y else x
theorem gate (u x y : V) (a : Bool) :
    P.b u (act P x y a) = (P.b u x ^^ (a && P.b u y)) := by
  cases a <;> simp [act,P.linear]
def clear (a c x : V) := act P (act P x c (P.b a x)) a (P.b c x)
theorem orthogonal (a c x : V) (h : P.b a c = true) :
    P.b a (clear P a c x) = false ∧ P.b c (clear P a c x) = false := by
  have hc : P.b c a = true := (P.sym c a).trans h
  simp [clear,gate,P.silent,h,hc]
theorem remove (a c z x : V) (ha : P.b z a = false) (hc : P.b z c = false) :
    P.b z (clear P a c x) = P.b z x := by simp [clear,gate,ha,hc]
theorem descends (a c z : V) (hz : ∃ x, P.b z x = true)
    (h : P.b a c = true) (ha : P.b z a = false) (hc : P.b z c = false) :
    ∃ y, P.b a y = false ∧ P.b c y = false ∧ P.b z y = true := by
  obtain ⟨x,hx⟩ := hz
  exact ⟨clear P a c x,(orthogonal P a c x h).1,(orthogonal P a c x h).2,
    (remove P a c z x ha hc).trans hx⟩
theorem shifted (p a w : V) (hp : P.b p w = false) :
    P.b (P.add p a) w = P.b a w := by
  rw [P.sym,P.linear,P.sym w p,hp,Bool.false_xor,P.sym]
theorem paired (a c : V) (h : P.b a c = true) :
    P.b (P.add a c) a = true := by
  rw [P.sym,P.linear,P.silent,h]; rfl
theorem label (a c : Bool) : ((a ^^ c) ^^ a) = c := by cases a <;> cases c <;> decide

def find : List Bool → Nat × Bool
  | [] => (0,false)
  | [_] => (0,false)
  | true :: _ :: _ => (1,true)
  | false :: y :: xs => ((find (y::xs)).1+1,(find (y::xs)).2)
def zeros (s : List Bool) := (find s).1 - (find s).2.toNat
theorem trials (s : List Bool) (h : true ∈ s) :
    (find s).1 = zeros s + (find s).2.toNat ∧
    zeros s < s.length ∧ s[zeros s]? = some true ∧
    ∀ j, j < zeros s → s[j]? = some false := by
  induction s with
  | nil => simp at h
  | cons x xs ih =>
    cases xs with
    | nil => simp at h; subst x; simp [zeros,find]
    | cons y ys =>
      cases x with
      | true => simp [zeros,find]
      | false =>
        simp at h
        obtain ⟨hr,hl,hb,hm⟩ := ih (by simpa using h)
        have hg : zeros (false :: y :: ys) = zeros (y::ys)+1 := by
          unfold zeros
          simp only [find]
          unfold zeros at hr
          omega
        rw [hg]
        refine ⟨?_,by simpa using hl, by simpa using hb, ?_⟩
        · simp only [find]; omega
        · intro j hj
          cases j with
          | zero => rfl
          | succ j => simpa using hm j (by omega)
theorem step (s : List Bool) (h : true ∈ s) :
    (find s).1 + (s.length-1-zeros s) + (s.length-1)
    = 2*(s.length-1)+(find s).2.toNat := by
  obtain ⟨a,b,_⟩ := trials s h
  omega
def size (t : Nat) := 2*t*(t-1)
theorem account (t : Nat) : size (t+1) = 4*t + size t := by
  cases t with
  | zero => rfl
  | succ t =>
    simp [size,Nat.add_mul,Nat.mul_add,Nat.mul_comm,Nat.mul_left_comm]
    <;> omega
theorem total (m hits : Nat) (a : hits ≤ m) : m+hits+(m-hits)=2*m := by omega
#print axioms orthogonal
#print axioms descends
#print axioms shifted
#print axioms paired
#print axioms label
#print axioms trials
#print axioms step
#print axioms account
#print axioms total
end Pivot
