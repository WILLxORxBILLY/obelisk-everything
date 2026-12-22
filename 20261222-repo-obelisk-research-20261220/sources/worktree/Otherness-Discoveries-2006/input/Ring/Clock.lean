/-!
One XOR update per site of a nonempty directed ring, with every control enabled.
At site j, a j is true exactly when the predecessor's new bit is used. An
ordered batch schedule reads the old bit on ties. This proof takes the bits
of the clock as given and works on the relation, without a scheduler.
-/
namespace ResponseRing.Clock
set_option autoImplicit false
variable {n : Nat}

abbrev Word (n : Nat) := Fin (n+1) → Bool

def prev : Fin (n+1) → Fin (n+1) := Fin.cases (Fin.last n) Fin.castSucc

def Step (a x y : Word n) : Prop :=
  ∀ j, y j = (x j ^^ (if a j then y (prev j) else x (prev j)))

/-- Propagate from any one site to the end of the linear list. -/
private theorem tail (P : Fin (n+1) → Prop)
    (next : ∀ i : Fin n, P i.castSucc → P i.succ) (k : Fin (n+1)) :
    P k → P (Fin.last n) :=
  Fin.reverseInduction (motive := fun j => P j → P (Fin.last n))
    id (fun i ih h => ih (next i h)) k

/-- One old-bit edge breaks the circular dependence. -/
theorem right_unique {a x y z : Word n} (cut : ∃ k, a k = false)
    (hy : Step a x y) (hz : Step a x z) : y = z := by
  obtain ⟨k,hk⟩ := cut
  have start : y k = z k := by rw [hy k,hz k,hk]; rfl
  have next (j) (h : y (prev j) = z (prev j)) : y j = z j := by
    rw [hy j,hz j,h]
  have last := tail (fun j => y j = z j) (fun i => next i.succ) k start
  funext j
  exact Fin.induction (motive := fun i => y i = z i)
    (next 0 last) (fun i => next i.succ) j

/-- Sweep twice. After the cut, the last bit is independent of the initial
guess. Reusing that last bit as the guess closes the ring. -/
theorem exists_output {a : Word n} (cut : ∃ k, a k = false) (x : Word n) :
    ∃ y, Step a x y := by
  obtain ⟨k,hk⟩ := cut
  let f (j : Fin (n+1)) (p : Bool) := x j ^^ (if a j then p else x (prev j))
  let sweep (b : Bool) : Word n :=
    Fin.induction (motive := fun _ => Bool) (f 0 b) (fun i => f i.succ)
  let b := sweep false (Fin.last n)
  have start : sweep b k = sweep false k := by
    have eq (p q) : f k p = f k q := by simp [f,hk]
    cases k using Fin.cases with
    | zero => exact eq _ _
    | succ i => exact eq _ _
  have last : sweep b (Fin.last n) = b :=
    tail (fun j => sweep b j = sweep false j)
      (fun i h => congrArg (f i.succ) h) k start
  refine ⟨sweep b,fun j => ?_⟩
  change sweep b j = f j (sweep b (prev j))
  cases j using Fin.cases with
  | zero => exact congrArg (f 0) last.symm
  | succ i => rfl

/-- Swapping the old and new words complements the read choices. -/
theorem complementary (a x y : Word n) :
    Step a x y ↔ Step (fun j => !(a j)) y x := by
  have bit : ∀ p u v r s : Bool,
      (v = (u ^^ (if p then s else r))) ↔
      (u = (v ^^ (if !p then r else s))) := by decide
  exact forall_congr' (fun j => bit (a j) (x j) (y j) (x (prev j)) (y (prev j)))

theorem left_unique {a x y z : Word n} (cut : ∃ k, a k = true)
    (hx : Step a x z) (hy : Step a y z) : x = y := by
  obtain ⟨k,hk⟩ := cut
  exact right_unique ⟨k,by simp [hk]⟩ ((complementary a x z).mp hx)
    ((complementary a y z).mp hy)

theorem exists_input {a : Word n} (cut : ∃ k, a k = true) (y : Word n) :
    ∃ x, Step a x y := by
  obtain ⟨k,hk⟩ := cut
  obtain ⟨x,hx⟩ := exists_output (a := fun j => !(a j)) ⟨k,by simp [hk]⟩ y
  exact ⟨x,(complementary a x y).mpr hx⟩

theorem simultaneous_collision (n : Nat) :
    let off : Word n := fun _ => false
    let on : Word n := fun _ => true
    off ≠ on ∧ Step off off off ∧ Step off on off := by
  exact ⟨fun h => Bool.false_ne_true (congrFun h 0), fun _ => rfl, fun _ => rfl⟩

end ResponseRing.Clock

#print axioms ResponseRing.Clock.right_unique
#print axioms ResponseRing.Clock.exists_output
#print axioms ResponseRing.Clock.complementary
#print axioms ResponseRing.Clock.left_unique
#print axioms ResponseRing.Clock.exists_input
#print axioms ResponseRing.Clock.simultaneous_collision
