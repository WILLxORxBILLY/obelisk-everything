import Std
/-!
A relation on ordered records. Agreement on one slot is literal equality.
Agreeing spectators can be inserted or deleted at the same position.
Transitive updates only need to preserve swaps on the second input.
No invariance under a reordering of slots or phases is assumed.
-/
set_option autoImplicit false
namespace Frontier
structure Test (X : Type) where
  eqv : List X → List X → Prop
  refl (a) : eqv a a
  symm {a b} : eqv a b → eqv b a
  trans {a b c} : eqv a b → eqv b c → eqv a c
  single {x y} : eqv [x] [y] → x = y
  insert (l m r s : List X) (t : X) : l.length = m.length →
    (eqv (l ++ t :: r) (m ++ t :: s) ↔ eqv (l ++ r) (m ++ s))
  gate : (X → X) → Prop
  reach (x y : X) : ∃ g, gate g ∧ g x = y
  second {g} : gate g → ∀ {x y}, eqv [x,y] [y,x] → eqv [x,g y] [y,g x]

namespace Test
variable {X : Type} (T : Test X) {x y a b : X} {f g : X → X}

def Moves (f : X → X) : Prop := ∀ t s, T.eqv [f t,s] [t,f s]
def Commutes (f : X → X) : Prop := ∀ g, T.gate g → ∀ t, f (g t) = g (f t)

theorem keep_head (p q : List X) (x : X) : T.eqv (x::p) (x::q) ↔ T.eqv p q :=
  T.insert [] [] p q x rfl

theorem tail_pair (p : List X) (x y a b : X) :
    T.eqv (x::a::p) (y::b::p) ↔ T.eqv [x,a] [y,b] := by
  induction p with
  | nil => rfl
  | cons h t ih => exact (T.insert [x,a] [y,b] t t h rfl).trans ih

/-- Insert a copy of the right first entry on either side of the left
first entry, then cancel all the remaining spectators. -/
theorem swap {p q : List X} (h : T.eqv (x::p) (y::q)) : T.eqv [y,x] [x,y] := by
  have left : T.eqv (y::x::p) (y::y::q) := (T.keep_head _ _ _).mpr h
  have right : T.eqv (x::y::p) (y::y::q) := (T.insert [x] [y] p q y rfl).mpr h
  exact (T.tail_pair p y x x y).mp (T.trans left (T.symm right))

/-- If a change can be compensated for every second input, the same
compensator works on the first input. Only a third slot is used. -/
theorem globalize (h : ∀ s, T.eqv [y,s] [x,f s]) : T.Moves f := by
  intro t s
  have r : T.eqv [y,t,s] [x,f t,s] := (T.tail_pair [s] y x t (f t)).mpr (h t)
  have l : T.eqv [y,t,s] [x,t,f s] := (T.insert [y] [x] [s] [f s] t rfl).mpr (h s)
  exact (T.keep_head _ _ x).mp (T.trans (T.symm r) l)

theorem transport {p q : List X} (h : T.eqv (x::p) (y::q)) :
    ∃ f, T.Moves f ∧ f x = y := by
  have compensate (s : X) : ∃ z, T.eqv [y,s] [x,z] := by
    obtain ⟨g,hg,e⟩ := T.reach x s
    have k := T.second hg (T.swap h)
    rw [e] at k
    exact ⟨_,k⟩
  let F (s : X) := Classical.choose (compensate s)
  have prop (s : X) : T.eqv [y,s] [x,F s] := Classical.choose_spec (compensate s)
  exact ⟨F,T.globalize prop,T.single ((T.keep_head _ _ x).mp
    (T.trans (T.symm (prop x)) (T.swap h)))⟩

theorem central (hf : T.Moves f) : T.Commutes f := by
  intro k hk z
  exact T.single ((T.keep_head _ _ z).mp (T.trans (T.symm (hf z (k z))) (T.second hk (hf z z))))

theorem determined (hf : T.Commutes f) (hg : T.Commutes g) (e : f x = g x) :
    f = g := by
  funext z
  obtain ⟨k,hk,rfl⟩ := T.reach x z
  rw [hf k hk,hg k hk,e]

theorem exchange (hf : T.Moves f) (hg : T.Moves g) (s : X) :
    f (g s) = g (f s) := by
  have a1 : T.eqv [f s,g s,s] [s,g s,f s] :=
    (T.insert [f s] [s] [s] [f s] (g s) rfl).mpr (hf s s)
  have a2 : T.eqv [s,g s,f s] [s,s,g (f s)] := (T.keep_head _ _ s).mpr (hg s (f s))
  have b1 : T.eqv [f s,g s,s] [f s,s,g s] := (T.keep_head _ _ (f s)).mpr (hg s s)
  have b2 : T.eqv [f s,s,g s] [s,s,f (g s)] :=
    (T.insert [f s] [s] [g s] [f (g s)] s rfl).mpr (hf s (g s))
  exact T.single ((T.keep_head _ _ s).mp ((T.keep_head _ _ s).mp
    (T.trans (T.symm (T.trans b1 b2)) (T.trans a1 a2))))

theorem product (hf : T.Moves f) (hg : T.Moves g) : T.Moves (f ∘ g) := by
  intro t s
  change T.eqv [f (g t),s] [t,f (g s)]
  rw [T.exchange hf hg s]
  exact T.trans (hf (g t) s) (hg t (f s))

theorem reverse (hf : T.Moves f) (x : X) :
    ∃ g, T.Moves g ∧ (∀ t, g (f t) = t) ∧ (∀ t, f (g t) = t) := by
  obtain ⟨g,hg,e⟩ := T.transport (hf x x)
  have ident : T.Moves id := fun _ _ => T.refl _
  have comp : g ∘ f = id := T.determined (T.central (T.product hg hf))
    (T.central ident) (x := x) e
  have gf (s : X) : g (f s) = s := congrFun comp s
  exact ⟨g,hg,gf,fun s => (T.exchange hf hg s).trans (gf s)⟩

/-- Exact reduction of the whole decision problem to a local transfer
and one decision with one fewer slot. -/
theorem reduce (x y a b : X) (p q : List X) :
    T.eqv (x::a::p) (y::b::q) ↔
    ∃ f, T.Moves f ∧ f x = y ∧ T.eqv (a::p) (f b::q) := by
  constructor
  · intro h
    obtain ⟨f,hf,rfl⟩ := T.transport h
    exact ⟨f,hf,rfl,(T.keep_head _ _ x).mp (T.trans h
      ((T.tail_pair q _ _ _ _).mpr (hf x b)))⟩
  · rintro ⟨f,hf,rfl,h⟩
    exact T.trans ((T.keep_head _ _ x).mpr h)
      (T.symm ((T.tail_pair q _ _ _ _).mpr (hf x b)))

/-- Testing whether a new unary operation is allowed reduces to
commuting with the transfers. No reversibility is required of it. -/
theorem allowed (k : X → X) :
    (∀ x a y b, T.eqv [x,a] [y,b] → T.eqv [x,k a] [y,k b]) ↔
    (∀ f, T.Moves f → ∀ t, f (k t) = k (f t)) := by
  constructor
  · intro pass f hf t
    exact T.single ((T.keep_head _ _ t).mp (T.trans (T.symm (hf t (k t))) (pass _ _ _ _ (hf t t))))
  · intro comm x a y b h
    obtain ⟨f,hf,rfl,e⟩ := (T.reduce x y a b [] []).mp h
    apply (T.reduce x (f x) (k a) (k b) [] []).mpr
    exact ⟨f,hf,rfl, by rw [T.single e,comm _ hf]; exact T.refl _⟩

/-- The two-entry swap check already implies compatibility on every pair. -/
theorem all_pairs {k : X → X} (hk : T.gate k) :
    ∀ x a y b, T.eqv [x,a] [y,b] → T.eqv [x,k a] [y,k b] :=
  (T.allowed k).mpr (fun _ h => T.central h k hk)

end Test
end Frontier
#print axioms Frontier.Test.swap
#print axioms Frontier.Test.globalize
#print axioms Frontier.Test.transport
#print axioms Frontier.Test.central
#print axioms Frontier.Test.exchange
#print axioms Frontier.Test.reverse
#print axioms Frontier.Test.reduce
#print axioms Frontier.Test.allowed
#print axioms Frontier.Test.all_pairs
