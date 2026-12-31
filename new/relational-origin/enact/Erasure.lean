import OnlyThoseTwo
namespace Enactment
variable {A S R : Type}

-- Whatever a controller does with the visible input stream, an identical
-- stream and common initialization give identical states at each cut.
def scan (f : S → A → S) (s : S) (v : Nat → A) : Nat → S
  | 0 => s
  | n+1 => f (scan f s v n) (v n)

theorem blind (f : S → A → S) (s : S) (v w : Nat → A)
    (same : ∀ n, v n = w n) (k : Nat) :
    scan f s v k = scan f s w k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [scan,scan,ih,same]

-- A finite history whose effects are reversed at every accessible slot.
theorem erased (go undo : S → S) (x : S) (back : undo (go x) = x)
    (view : S → R) :
    ¬∃ ever : R → Bool, ever (view x) = false ∧ ever (view (undo (go x))) = true := by
  rintro ⟨d,a,b⟩
  rw [back,a] at b
  contradiction

-- Any property with both extensions from each prefix has no positive
-- or negative deciding prefix. A monitor can still say "unknown".
theorem undecided (extendsCut : R → S → Prop) (good : S → Prop)
    (both : ∀ p, (∃ x, extendsCut p x ∧ good x) ∧ (∃ x, extendsCut p x ∧ ¬good x))
    (test : R → Option Bool)
    (yes : ∀ p x, extendsCut p x → test p = some true → good x)
    (no : ∀ p x, extendsCut p x → test p = some false → ¬good x) :
    ∀ p, test p = none := by
  intro p
  obtain ⟨⟨x,a,g⟩,⟨y,b,n⟩⟩ := both p
  cases e : test p with
  | none => rfl
  | some v =>
    cases v
    · exact False.elim (no p x a e g)
    · exact False.elim (n (yes p y b e))

-- Every finite prefix in an underlying behavior can be followed stepwise
-- in a total extension. Use the lifted path to refute a universal claim.
theorem liftPath {X Y : Type} (p : Y → X) (base : X → X → Prop)
    (next : Y → Y → Prop)
    (openStep : ∀ y x, base (p y) x → ∃ z, next y z ∧ p z = x)
    (u : Nat → X) (ok : ∀ i, base (u i) (u (i+1)))
    (start : Y) (init : p start = u 0) :
    ∃ v : Nat → Y, v 0 = start ∧ (∀ i, next (v i) (v (i+1))) ∧ ∀ i, p (v i) = u i := by
  let F := fun i => { y : Y // p y = u i }
  have step : ∀ i, ∀ y : F i, ∃ z : F (i+1), next y.val z.val := by
    intro i y
    obtain ⟨z,h,k⟩ := openStep y.val (u (i+1)) (by rw [y.property]; exact ok i)
    exact ⟨⟨z,k⟩,h⟩
  let v : ∀ i, F i := fun i => Nat.rec (motive:=F) ⟨start,init⟩
    (fun j y => Classical.choose (step j y)) i
  exact ⟨fun i => (v i).val,rfl,fun i => Classical.choose_spec (step i (v i)),
     fun i => (v i).property⟩

open OnlyThoseTwo
theorem repeats {V : Type} (F : Frame V) (a x : V) :
    turn F a (turn F a x) = x := by
  unfold turn
  cases e : F.B a x with
  | false => simp [e]
  | true => simp [F.B_add,F.self,e,F.back]

#print axioms blind
#print axioms erased
#print axioms undecided
#print axioms liftPath
#print axioms repeats
end Enactment
