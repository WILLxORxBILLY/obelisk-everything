import Init
namespace Blueprint20
set_option autoImplicit false
variable {Q : Type}

abbrev Lease (Q : Type) := Nat × (Q → Bool)
inductive Issue (Q : Type)
  | expire
  | request (q : Q) (valid : Bool)

def step (s : Lease Q) (i : Issue Q) : Lease Q × Option Bool :=
  match s.1, i with
  | k+1, .request q true => ((k,s.2), some (s.2 q))
  | _, _ => ((0,s.2), none)

theorem expired (f : Q → Bool) (is : List (Issue Q)) :
    is.foldl (fun s i => (step s i).1) ((0,f) : Lease Q) = (0,f) ∧
    is.map (fun i => (step (0,f) i).2) = is.map (fun _ => none) := by
  induction is with
  | nil => exact ⟨rfl,rfl⟩
  | cons i is ih =>
    simp [step] at *; exact ih

theorem refusal (s : Lease Q) (q : Q) :
    step s (.request q false) = ((0,s.2), none) ∧
    step s .expire = ((0,s.2), none) := by
  rcases s with ⟨_|k,f⟩ <;> exact ⟨rfl,rfl⟩

def repeatAsk (s : Lease Q) (q : Q) : Nat → Option Bool
  | 0 => (step s (.request q true)).2
  | n+1 => repeatAsk (step s (.request q true)).1 q n

theorem repeatLaw (f : Q → Bool) (q : Q) (k n : Nat) :
    repeatAsk (k,f) q n = (if n < k then some (f q) else none) := by
  induction n generalizing k with
  | zero => cases k <;> rfl
  | succ n ih =>
    cases k with
    | zero => simpa [repeatAsk,step] using ih 0
    | succ k => simpa [repeatAsk,step] using ih k

theorem predictive (q0 : Q) (a b : Nat) (f g : Q → Bool) :
    (∀ q n, repeatAsk (a,f) q n = repeatAsk (b,g) q n) ↔
    a = b ∧ (a = 0 ∨ f = g) := by
  simp only [repeatLaw]
  constructor
  · intro h
    have eq : a = b := by
      have x := h q0 a
      have y := h q0 b
      by_cases u : a < b
      · simp [u] at x
      by_cases v : b < a
      · simp [v] at y
      omega
    subst b
    by_cases z : a = 0
    · exact ⟨rfl,.inl z⟩
    exact ⟨rfl,.inr (funext fun q => by simpa [Nat.pos_of_ne_zero z] using h q 0)⟩
  · rintro ⟨rfl,h|rfl⟩ <;> simp_all

theorem drift {Obs S : Type} (s t : Obs) (same : s = t)
    (f g : Q → Bool) (q : Q) (different : f q ≠ g q)
    (save : Obs → S) (caller : S → Q → Bool) :
    ¬ (caller (save s) q = f q ∧ caller (save t) q = g q) := by
  subst t
  exact fun p => different (p.1.symm.trans p.2)

def fromIndex {B K : Nat} (functions : Fin B → Q → Bool)
    (i : Option (Fin K × Fin B)) : Lease Q :=
  match i with
  | none => (0,fun _ => false)
  | some (k,b) => (k.val+1,functions b)

theorem sharpLease {S : Type} {B K : Nat}
    (functions : Fin B → Q → Bool) (separate : ∀ i j, functions i = functions j → i = j)
    (q0 : Q) (save : Lease Q → S) (serve : S → Q → Nat → Option Bool)
    (correct : ∀ s q n, serve (save s) q n = repeatAsk s q n)
    (i j : Option (Fin K × Fin B))
    (same : save (fromIndex functions i) = save (fromIndex functions j)) :
    i = j := by
  have h := (predictive q0 (fromIndex functions i).1 (fromIndex functions j).1
      (fromIndex functions i).2 (fromIndex functions j).2).mp (by
    intro q n
    change repeatAsk (fromIndex functions i) q n = repeatAsk (fromIndex functions j) q n
    rw [← correct, ← correct,same])
  rcases i with _|⟨u,a⟩ <;> rcases j with _|⟨v,b⟩ <;> simp [fromIndex] at *
  exact ⟨Fin.ext h.1,separate _ _ h.2⟩

#print axioms expired
#print axioms refusal
#print axioms repeatLaw
#print axioms predictive
#print axioms drift
#print axioms sharpLease
end Blueprint20
