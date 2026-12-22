import Universal
/-! Exact separation of individual histories. No finite state bound.
The quotient identifies only what follows from one proposed collision,
ordinary equality, fourfold return and appending the same next command. -/
namespace Shared
variable {u v : W} {X : Type}
inductive Link (u v : W) : W → W → Prop where
  | seed : Link u v u v
  | refl (x) : Link u v x x
  | sym {x y} : Link u v x y → Link u v y x
  | chain {x y z} : Link u v x y → Link u v y z → Link u v x z
  | push {x y} (a : L) : Link u v x y → Link u v (x ++ [a]) (y ++ [a])
  | undo (x a) : Link u v (x ++ [a,a,a,a]) x

theorem sound (m : Device X) (h : Four m.step) (e : read m u = read m v)
    {x y} (l : Link u v x y) : read m x = read m y := by
  induction l with
  | seed => exact e
  | refl => rfl
  | sym _ ih => exact ih.symm
  | chain _ _ i j => exact i.trans j
  | push a _ ih => exact future m _ _ ih [a]
  | undo x a => exact (joinRun m x _).trans (h _ a)

def rel (u v : W) : Setoid W :=
  ⟨Link u v,⟨Link.refl,Link.sym,Link.chain⟩⟩
abbrev Space (u v : W) := Quotient (rel u v)
def box (u v : W) (x : W) : Space u v := Quotient.mk (rel u v) x
def next (p : Space u v) (a : L) : Space u v :=
  Quotient.lift (s := rel u v) (fun x => box u v (x ++ [a]))
    (fun _ _ h => Quotient.sound (Link.push a h)) p
theorem action (u v x y : W) : run next (box u v x) y = box u v (x ++ y) := by
  induction y generalizing x with
  | nil => simp [run]
  | cons a w ih =>
    change run next (box u v (x ++ [a])) w = _
    rw [ih,List.append_assoc]; rfl
theorem period (u v : W) : Four (@next u v) := by
  intro p a
  refine Quotient.inductionOn p ?_
  intro x
  exact (action u v x _).trans (Quotient.sound (Link.undo x a))
def make (e : vis u = vis v) : Device (Space u v) where
  start := box u v []
  showV := Quotient.lift vis (fun _ _ l => sound flat (by change Four add; unfold Four; decide) e l)
  step := next
  blank := rfl
  cover := by
    intro p a
    refine Quotient.inductionOn p ?_
    intro x
    exact joinRun flat x [a]
  rev := revFour (period u v)

def Consistent (u v : W) := ∀ x : W, ∀ a b c : L, a ≠ b → a ≠ c → b ≠ c →
  ¬ Link u v (x ++ [a,a]) x ∧ ¬ Link u v (x ++ [a,b,c]) x ∧
  ¬ Link u v (x ++ [a,b]) (x ++ [b,a]) ∧ ¬ Link u v (x ++ [a,b,a,b]) x ∧
  ∀ d, ¬ Link u v (x ++ [a,b,c]) (x ++ [d,d])

theorem quotientStrong (e : vis u = vis v) (ok : Consistent u v) : Strong (make e) := by
  have sep (x y z : W) (ne : ¬ Link u v (x ++ y) (x ++ z)) :
      run next (box u v x) y ≠ run next (box u v x) z := by
    rw [action, action]
    exact fun h => ne (Quotient.exact h)
  refine ⟨period u v,?_,?_⟩
  · intro p a b c i j k
    refine Quotient.inductionOn p ?_
    intro x
    obtain ⟨r,t,o,f,_⟩ := ok x a b c i j k
    exact ⟨sep x [a,a] [] (by simpa using r),sep x [a,b,c] [] (by simpa using t),
      sep x [a,b] [b,a] o,sep x [a,b,a,b] [] (by simpa using f)⟩
  · intro p a b c d i j k
    refine Quotient.inductionOn p ?_
    intro x
    exact sep x _ _ ((ok x a b c i j k).2.2.2.2 d)

theorem possible (u v : W) :
    (∃ (Z : Type) (m : Device Z), Strong m ∧ read m u = read m v) ↔
      vis u = vis v ∧ Consistent u v := by
  constructor
  · rintro ⟨Z,m,h,e⟩
    refine ⟨(project m u).symm.trans ((congrArg m.showV e).trans (project m v)),?_⟩
    intro x a b c i j k
    obtain ⟨r,t,o,f⟩ := h.2.1 (read m x) a b c i j k
    have cut (y z : W) (l : Link u v (x ++ y) (x ++ z)) :
        run m.step (read m x) y = run m.step (read m x) z :=
      (joinRun m x y).symm.trans ((sound m h.1 e l).trans (joinRun m x z))
    exact ⟨fun l => r ((joinRun m x _).symm.trans (sound m h.1 e l)),
      fun l => t ((joinRun m x _).symm.trans (sound m h.1 e l)),
      fun l => o (cut _ _ l),fun l => f ((joinRun m x _).symm.trans (sound m h.1 e l)),
      fun d l => h.2.2 (read m x) a b c d i j k (cut _ _ l)⟩
  · rintro ⟨e,ok⟩
    refine ⟨_,make e,quotientStrong e ok,?_⟩
    exact (action u v [] u).trans ((Quotient.sound Link.seed).trans (action u v [] v).symm)

def choice (m : Device X) (u v : W) (b : Bool) := if b then read m u else read m v

theorem pair (u v : W) :
    (∀ (Z : Type) (m : Device Z), Strong m → Decode (choice m u v) id) ↔
    ¬ (vis u = vis v ∧ Consistent u v) := by
  rw [← possible]
  constructor
  · rintro h ⟨Z,m,s,e⟩
    exact Bool.noConfusion ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h Z m s) true false e)
  · intro h Z m s
    have ne : read m u ≠ read m v := fun e => h ⟨Z,m,s,e⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j
    cases i <;> cases j <;> simp [choice,ne,Ne.symm ne]
end Shared
