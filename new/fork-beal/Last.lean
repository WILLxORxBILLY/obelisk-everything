import Joint

namespace Passage
open ForkBeal
set_option autoImplicit false
variable {X I : Type} {A : Bank X} {u v p : Wire X} {s : Nat}

/-- One of the three nonzero combinations can omit the last gate. -/
theorem omitOne (sa : Free (adjoin A p) u) (sb : Free (adjoin A p) v) :
    Free A u ∨ Free A v ∨ Free A (wireXor u v) := by
  rcases eliminate sa with ok|⟨a,ha,rfl⟩
  · exact .inl ok
  rcases eliminate sb with ok|⟨b,hb,rfl⟩
  · exact .inr (.inl ok)
  have eq : wireXor (wireXor p a) (wireXor p b) = wireXor a b := by
    funext x; simp only [wireXor]; cases p x <;> cases a x <;> cases b x <;> rfl
  rw [eq]
  exact .inr (.inr (ha.other hb))

def one (A : Bank X) (s : Nat) (u : Wire X) := Can A s (fun _ : Unit => u)

theorem shorter {O : I → Wire X} (prog : Can A (s+1) O) (i j : I) :
    one A s (O i) ∨ one A s (O j) ∨ one A s (wireXor (O i) (O j)) := by
  induction s generalizing A with
  | zero =>
    cases prog with
    | pay a b t =>
      cases t with
      | done n =>
        rcases omitOne (n i) (n j) with h|h|h
        · exact .inl (.done fun _ => h)
        · exact .inr (.inl (.done fun _ => h))
        · exact .inr (.inr (.done fun _ => h))
  | succ s ih =>
    cases prog with
    | pay a b t =>
      rcases ih t with h|h|h
      · exact .inl (.pay a b h)
      · exact .inr (.inl (.pay a b h))
      · exact .inr (.inr (.pay a b h))

variable [Fintype X]
theorem oneZero (c : one A s u) {g : X → K} (p : Silent A (1+s) g) :
    answer g u = 0 := by
  have eq : mask ([()].map (fun _ : Unit => u)) = u := by
    funext x; simp [mask,change]
  exact eq ▸ vanished (tree c [()]) p

/-- A common missing direction for all the linear marginal tests.
    The disjunction has to be OUTSIDE the quantifier over g. -/
theorem common {O : I → Wire X} (prog : Can A (s+1) O) (i j : I) :
    (∀ g, Silent A (1+s) g → answer g (O i) = 0) ∨
    (∀ g, Silent A (1+s) g → answer g (O j) = 0) ∨
    (∀ g, Silent A (1+s) g → answer g (O i) = answer g (O j)) := by
  rcases shorter prog i j with t|t|t
  · exact .inl fun _ => oneZero t
  · exact .inr (.inl fun _ => oneZero t)
  · right; right
    intro g p
    have e := oneZero t p
    rw [plus] at e
    exact add_right_cancel (e.trans (cancel _).symm)

/-- Even two tests distinguish the forbidden pattern. -/
theorem impossible {O : I → Wire X} (prog : Can A (s+1) O) (i j : I)
    (g h : X → K) (a : Silent A (1+s) g) (b : Silent A (1+s) h)
    (gi : answer g (O i) = 1) (gj : answer g (O j) = 0)
    (hj : answer h (O j) = 1) : False := by
  rcases common prog i j with p|p|p
  · exact zero_ne_one ((p g a).symm.trans gi)
  · exact zero_ne_one ((p h b).symm.trans hj)
  · exact zero_ne_one (gj.symm.trans ((p g a).symm.trans gi))

#print axioms omitOne
#print axioms shorter
#print axioms oneZero
#print axioms common
#print axioms impossible
end Passage
