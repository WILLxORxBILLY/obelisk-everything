import Obelisk
set_option autoImplicit false
namespace Fusion
variable {X A : Type}
def le (p q : X → Prop) := ∀ x, p x → q x
def pool (s : A → X → Prop) (x : X) := ∃ i, s i x
def top (s : A → X → Prop) (a : A) := ∀ i, le (s i) (s a)
variable (D : (X → Prop) → X → Prop)
def run (p : X → Prop) : Nat → X → Prop
  | 0 => p
  | n+1 => D (run p n)
def mono := ∀ p q, le p q → le (D p) (D q)
theorem iter (h : mono D) (p q : X → Prop) (l : le p q) (n : Nat) :
    le (run D p n) (run D q n) := by
  induction n with
  | zero => exact l
  | succ n ih => exact h _ _ ih
theorem hit (h : mono D) (s : A → X → Prop) (a : A) (n : Nat)
    (e : run D (pool s) n = run D (s a) n) :
    top (fun i => run D (s i) n) a := by
  intro i
  change le (run D (s i) n) (run D (s a) n)
  rw [← e]
  exact iter D h _ _ (fun x u => ⟨i,u⟩) n
theorem persist (h : mono D) (s : A → X → Prop) (a : A) (n : Nat)
    (e : run D (pool s) (n+1) = run D (s a) (n+1)) :
    run D (pool (fun i => D (s i))) n = run D (D (s a)) n := by
  have shift (p : X → Prop) (k : Nat) : run D p (k+1) = run D (D p) k := by
    induction k with
    | zero => rfl
    | succ k ih => exact congrArg D ih
  rw [shift,shift] at e
  funext x
  apply propext
  constructor
  · intro hx
    rw [← e]
    apply iter D h _ _ _ n x hx
    rintro y ⟨i,hi⟩
    exact h _ _ (fun z u => ⟨i,u⟩) y hi
  exact iter D h _ _ (fun y u => ⟨a,u⟩) n x
theorem prune (h : mono D) (s : A → X → Prop) (keep : A → Prop)
    (cover : ∀ i, ∃ j, keep j ∧ le (s i) (s j))
    (test : (X → Prop) → Prop) (pos : ∀ p q, le p q → test p → test q) (n : Nat) :
    (∃ i, test (run D (s i) n)) ↔ ∃ j, keep j ∧ test (run D (s j) n) := by
  constructor
  · rintro ⟨i,hi⟩
    obtain ⟨j,k,l⟩ := cover i
    exact ⟨j,k,pos _ _ (iter D h _ _ l n) hi⟩
  exact fun ⟨i,_,t⟩ => ⟨i,t⟩
theorem essential (s : A → X → Prop) (keep : A → Prop) (a : A)
    (maximal : ∀ i, le (s a) (s i) → s i = s a)
    (same : ∀ test : (X → Prop) → Prop, (∀ p q, le p q → test p → test q) →
      (∃ i, test (s i)) → ∃ j, keep j ∧ test (s j)) :
    ∃ j, keep j ∧ s j = s a := by
  obtain ⟨j,k,l⟩ := same (le (s a)) (fun _ _ h t x hx => h x (t x hx)) ⟨a,fun _ u => u⟩
  exact ⟨j,k,maximal j l⟩
theorem decode {R : Type} (s : A → X → Prop) (read : A → R)
    (ok : ∀ i j, read i = read j → s i = s j) (n : Nat) :
    ∃ f : {y // ∃ i, read i = y} → X → Prop,
      ∀ i, f ⟨read i,i,rfl⟩ = run D (s i) n :=
  (Obelisk.recovery_iff_constant_on_fibres read (fun i => run D (s i) n)).mpr
    (fun i j e => congrArg (fun p => run D p n) (ok i j e))
#print axioms iter
#print axioms hit
#print axioms persist
#print axioms prune
#print axioms essential
#print axioms decode
end Fusion
