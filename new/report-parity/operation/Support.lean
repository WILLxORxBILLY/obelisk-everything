import Record
namespace History
open OnlyThoseTwo OnlyThoseTwo.Thing Realize
set_option autoImplicit false
variable {V : Type} [Add V] [Zero V] {f g : Orbit.Form V} {r t : Rec V}
variable {L K : Law V} {q : V → Bool}

/-- For the application to roles the values here are formal parity vectors.
All candidate tables have the same addition. -/
theorem same (f g : Orbit.Form V) (u : Thing V) : val f u = val g u := by
  induction u with
  | start => rfl
  | made a b i j =>
    change val f a + val f b = val g a + val g b
    rw [i,j]

def Support (f : Orbit.Form V) (t : Rec V) (x : V) := ∃ u ∈ t, val f u = x

def Unit (f : Orbit.Form V) (t : Rec V) (q : V → Bool) :=
  ∀ u ∈ t, q (val f u) = true

def Polar (g : Orbit.Form V) (q : V → Bool) :=
  ∀ x y, q (x+y) = (q x ^^ q y ^^ g.B x y)

theorem read (f : Orbit.Form V) (t : Rec V) (q : V → Bool) :
    Unit f t q ↔ ∀ x, Support f t x → q x = true := by
  constructor
  · rintro h _ ⟨u,m,rfl⟩
    exact h u m
  · exact fun h u m => h _ ⟨u,m,rfl⟩

theorem necessity (init : Unit f r q) (polar : Polar g q)
    (run : Later (frame g) K r t) : Unit f t q := by
  induction run with
  | refl => exact init
  | @act z u v _ ok ih =>
    intro x m
    rcases List.mem_cons.mp m with rfl|a
    · change q (val f u + val f v) = true
      have pos : g.B (val g u) (val g v) = true := ok.2.2.1
      rw [polar,ih _ ok.1,ih _ ok.2.1,same f g u,same f g v,pos]
      rfl
    · exact ih _ a

/-- One unordered set of parity vectors tests replay of the entire
ordered history, with the very same individuals as parents. -/
theorem replay_iff (two : OnlyTwo K) (mg : ByMeaning (frame g) K)
    (nn : NoNames (frame g) K) (act : Acts (frame g) K)
    (init : Unit f r q) (polar : Polar g q) (run : Later (frame f) L r t) :
    Later (frame g) K r t ↔ ∀ x, Support f t x → q x = true := by
  rw [← read]
  refine ⟨necessity init polar,?_⟩
  induction run with
  | refl => exact fun _ => .refl
  | @act z u v _ ok ih =>
    intro h
    have old : Unit f z q := fun _ m => h _ (List.mem_cons_of_mem _ m)
    have b := h _ List.mem_cons_self
    change q (val f u + val f v) = true at b
    rw [polar,old _ ok.1,old _ ok.2.1,same f g u,same f g v] at b
    have pos : g.B (val g u) (val g v) = true := by
      simpa using b
    exact .act (ih old) ⟨ok.1,ok.2.1,pos,every_other (frame g) two mg nn act _ _ _ pos,ok.2.2.2.2⟩

/-- Even when the rival is allowed to realize the observed support in
any order, existence of some realization implies exact replay. -/
theorem forget (two : OnlyTwo K) (mg : ByMeaning (frame g) K)
    (nn : NoNames (frame g) K) (act : Acts (frame g) K)
    (init : Unit f r q) (polar : Polar g q) (run : Later (frame f) L r t) :
    (∃ z, Later (frame g) K r z ∧ ∀ x, Support f t x → Support f z x) ↔
      Later (frame g) K r t := by
  constructor
  · rintro ⟨z,k,w⟩
    exact (replay_iff two mg nn act init polar run).mpr fun x m =>
      (read f z q).mp (necessity init polar k) x (w x m)
  · exact fun h => ⟨t,h,fun _ m => m⟩

#print axioms same
#print axioms read
#print axioms necessity
#print axioms replay_iff
#print axioms forget
end History
