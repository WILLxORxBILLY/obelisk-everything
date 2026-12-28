namespace OneWay
set_option maxHeartbeats 8000000
abbrev V := Fin 4
abbrev State := V × V × V × V
def xor (p q : V) : V := ⟨(p.val ^^^ q.val) % 4, Nat.mod_lt _ (by decide)⟩
def F (p q : V) : V :=
  if p = 0 ∨ q = 0 then 0 else if p = q then p else xor p q

abbrev P := V × V
-- Each write can use any externally prescribed right input, even a new one each time.
def act (p : P) (g : Bool × V) : P :=
  if g.1 then (xor p.1 (F p.2 g.2),p.2) else (p.1,xor p.2 (F p.1 g.2))
def form (p q : P) : V :=
  xor (F (F p.1 1) q.2) (F (F q.1 1) p.2)
theorem localLaw (p q : P) (g : Bool × V) : form (act p g) (act q g) = form p q := by
  rcases p with ⟨x,r⟩
  rcases q with ⟨u,v⟩
  rcases g with ⟨b,t⟩
  revert x r u v b t
  decide +kernel
theorem invariant (l : List (Bool × V)) (p q : P) :
    form (l.foldl act p) (l.foldl act q) = form p q := by
  induction l generalizing p q with
  | nil => rfl
  | cons g l ih => exact (ih (act p g) (act q g)).trans (localLaw p q g)

theorem onlyIdentity (l : List (Bool × V)) (f : V → V)
    (does : ∀ x r, l.foldl act (x,r) = (f x,r)) (x : V) : f x = x := by
  have h := invariant l (x,0) (0,1)
  rw [does,does] at h
  have test : ∀ a b : V, form (a,0) (b,1) = a := by decide +kernel
  rw [test,test] at h
  exact h
#print axioms onlyIdentity
end OneWay
