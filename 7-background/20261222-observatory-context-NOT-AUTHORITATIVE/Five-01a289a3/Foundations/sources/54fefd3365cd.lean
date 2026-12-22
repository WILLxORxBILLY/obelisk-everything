import Twist

namespace PublicPrediction
open ChangeQuestion Return Layer Physical

def msg {Q : Type} (a b : Q) (p : Bool) := if p then b else a

theorem raw {Q : Type} (B : Q → Q → Bool) (a b : Q)
    (op : B a b = true) (diag : B b b = false) (p : Bool) :
    B (msg a b p) b = !p := by
  cases p <;> simp [msg,op,diag]

theorem nine {Q S : Type} {M : Machine Q S} {s : S} (h : Data M s)
    (a b c : Q) (ab : a ≠ b) (bc : b ≠ c) (ac : a ≠ c) (p : Bool) :
    diff M s (msg a b p) b = !p :=
  raw (diff M s) a b (h.cycle a b c ab bc ac).1 (h.twice b) p

def observed {S : Type} (M : Machine Q S) (s : S) (m b : Q) : Bool :=
  xor (diff M s b m) (diff M (M.step b s) m b)

theorem telescope {S : Type} (M : Machine Q S) (s : S) (m b : Q) :
    observed M s m b = xor (M.answer b s) (M.answer b (M.step m (M.step b s))) := by
  unfold observed diff
  cases M.answer b s <;> cases M.answer m (M.step b s) <;>
    cases M.answer b (M.step m (M.step b s)) <;> rfl

theorem native : ∀ (s : P) (m b : Q), observed N s m b = decide (m ≠ b) := by
  simp only [Option.forall]
  decide +kernel

theorem twist : ∀ (s : Twist.T) (m b : Q),
    observed Twist.machine s m b = decide (m ≠ b) := by
  intro s m b
  exact native s.1 m b

theorem anyLaw {S : Type} {M : Machine Q S} {s : S}
    (h : Law M s) (w : Word) (m b : Q) :
    observed M (go M s w) m b = decide (m ≠ b) := by
  have e := (cut w [b,m,b] (h (w ++ [b,m,b]))).2
  have i := e [] b m [b] rfl
  have j := e [b] m b [] rfl
  change diff M (go M s w) b m = diff N (go N none w) b m at i
  change diff M (M.step b (go M s w)) m b = diff N (N.step b (go N none w)) m b at j
  unfold observed
  rw [i,j]
  exact native (go N none w) m b

theorem fails {S : Type} {M : Machine Q S} {s : S}
    (h : Law M s) (w : Word) (a b : Q) (d : a ≠ b) (p : Bool) :
    observed M (go M s w) (msg a b p) b = !p := by
  rw [anyLaw h]
  cases p <;> simp [msg,d]

theorem echo (s : Twist.T) (m b : Q) :
    go Twist.machine (go Twist.machine s [b,m,b]) [b,m,b] = s := by
  have inv := Twist.self_inverse
  unfold invol at inv
  simp only [go,inv]

#print axioms raw
#print axioms nine
#print axioms telescope
#print axioms native
#print axioms twist
#print axioms anyLaw
#print axioms fails
#print axioms echo
end PublicPrediction

namespace PublicPrediction
open ChangeQuestion Return Layer Physical
theorem two : ∀ i j : Q, ∃ s : P, diff N s i j = false := by
  have e : ∀ i j : Q, diff N (some j) i j = false := by decide +kernel
  exact fun i j => ⟨some j,e i j⟩

theorem three : ∀ i j k : Q,
    (∀ s : P, xor (diff N s i j) (diff N (N.step i s) j k) = true)
    ↔ i = k ∧ i ≠ j := by
  simp only [Option.forall]
  decide +kernel

theorem shortImpossible (u v : Bool → Q) (g : Bool → Bool) :
    ∃ p : Bool, ∃ s : P, g (diff N s (u p) (v p)) = p := by
  obtain ⟨s,e⟩ := two (u (g false)) (v (g false))
  exact ⟨g false,s,by rw [e]⟩

theorem recoverable {X : Type} (issue : X → Bool) (event : X → Bool)
    (anti : ∀ x, event x = !(issue x)) :
    (∀ x, issue x ≠ event x) ∧ (∀ x y, issue x = issue y → event x = event y) := by
  constructor
  · intro x
    rw [anti]
    cases issue x <;> decide
  · intro x y h
    rw [anti,anti,h]

#print axioms two
#print axioms three
#print axioms shortImpossible
#print axioms recoverable
end PublicPrediction
