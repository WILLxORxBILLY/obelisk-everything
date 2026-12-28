import SuiteData

/-! XOR row reduction. The certificate is checked in the kernel. -/
namespace Eliminate
open SuiteData Signature
set_option autoImplicit false
set_option maxHeartbeats 160000000
set_option maxRecDepth 100000

def add (x : Nat) : List Nat → List Nat
  | [] => [x]
  | b::bs =>
    if b < x ∧ b < (x ^^^ b) then x::b::bs
    else b :: add (min x (x ^^^ b)) bs

def build : List Nat → List Nat
  | [] => []
  | x::xs => add x (build xs)

def reduce (x : Nat) : List Nat → Nat
  | [] => x
  | b::bs => reduce (min x (x ^^^ b)) bs

def rows := checks.map (fun t => row t.x t.y t.a)
def basis := build rows

variable {f : Nat → Bool} (lin : ∀ u v, f (u ^^^ v) = (f u ^^ f v))
def Vanish (f : Nat → Bool) (s : List Nat) := ∀ x ∈ s, f x = false

include lin

theorem smaller (x b : Nat) (h : f b = false) : f (min x (x ^^^ b)) = f x := by
  cases Nat.le_total x (x ^^^ b) with
  | inl he => rw [Nat.min_eq_left he]
  | inr he => rw [Nat.min_eq_right he,lin,h,Bool.xor_false]

theorem insert (x : Nat) (l : List Nat) (hx : f x = false) (h : Vanish f l) :
    Vanish f (add x l) := by
  induction l generalizing x with
  | nil => simpa [add,Vanish] using hx
  | cons b bs ih =>
    simp only [Vanish,List.forall_mem_cons] at h
    rw [add]
    split
    · exact List.forall_mem_cons.mpr ⟨hx,List.forall_mem_cons.mpr h⟩
    · exact List.forall_mem_cons.mpr ⟨h.1,ih _ ((smaller lin _ _ h.1).trans hx) h.2⟩

theorem build_ok (l : List Nat) (h : Vanish f l) : Vanish f (build l) := by
  induction l with
  | nil => exact h
  | cons x xs ih =>
    obtain ⟨hx,t⟩ := List.forall_mem_cons.mp h
    exact insert lin _ _ hx (ih t)

theorem reduce_ok (x : Nat) (l : List Nat) (h : Vanish f l) : f (reduce x l) = f x := by
  induction l generalizing x with
  | nil => rfl
  | cons b bs ih =>
    obtain ⟨hb,t⟩ := List.forall_mem_cons.mp h
    exact (ih _ t).trans (smaller lin x b hb)

omit lin in
theorem certificate : direct.all (fun x => reduce x basis == 0) = true := by decide +kernel

theorem enough (zero : f 0 = false) (h : Vanish f rows) : Vanish f direct := by
  intro x hx
  have e : reduce x basis = 0 := eq_of_beq (List.all_eq_true.mp certificate x hx)
  rw [← reduce_ok lin x _ (build_ok lin rows h)]
  exact (congrArg f e).trans zero

#print axioms smaller
#print axioms insert
#print axioms build_ok
#print axioms reduce_ok
#print axioms certificate
#print axioms enough
end Eliminate
