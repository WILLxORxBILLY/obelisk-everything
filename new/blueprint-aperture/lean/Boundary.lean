import Read
namespace Aperture
set_option autoImplicit false

/-- Strategies may adapt the next command and stopping decision to each reply.
    One command may reveal the entire accessible state, port labels included. -/
inductive Plan (C R : Type) where
  | done (v : Bool)
  | ask (c : C) (next : R → Plan C R)

section
variable {X Y C R : Type}
def play (handler : X → C → R × X) : Plan C R → X → List R × Bool
  | .done v, _ => ([],v)
  | .ask c next, x =>
    let (r,s) := handler x c
    let (rs,b) := play handler (next r) s
    (r::rs,b)

/-- No common adaptive interaction can distinguish two placements that
    agree at the complete interface, including all next states up to relation. -/
theorem coupled (A : X → C → R × X) (B' : Y → C → R × Y) (rel : X → Y → Prop)
    (h : ∀ x y, rel x y → ∀ c,
        (A x c).1 = (B' y c).1 ∧ rel (A x c).2 (B' y c).2)
    (p : Plan C R) (x : X) (y : Y) (r : rel x y) :
    play A p x = play B' p y := by
  induction p generalizing x y with
  | done => rfl
  | ask c next ih =>
    obtain ⟨e,z⟩ := h x y r c
    simp only [play]
    rw [e,ih _ _ _ z]

/-- The hidden label is carried and never consulted by an accessible operation. -/
def copied (A : X → C → R × X) (g : Bool × X) (c : C) : R × Bool × X :=
  let r := A g.2 c
  (r.1,g.1,r.2)
theorem latent (A : X → C → R × X) (p : Plan C R) (x : X) :
    play (copied A) p (true,x) = play (copied A) p (false,x) := by
  apply coupled _ _ (fun u v => u.2 = v.2) _ _ _ _ rfl
  intro u v t c
  simp only [copied,t,and_self]

theorem noHiddenDecision (A : X → C → R × X) (p : Plan C R) (x : X) :
    ¬ ∃ decode : List R × Bool → Bool, ∀ b, decode (play (copied A) p (b,x)) = b := by
  rintro ⟨decode,h⟩
  have e := h true
  rw [latent,h] at e
  contradiction

/-- One additional bit attached to those two possibilities attains the
    binary lower bound only if its measurement separates the true cases. -/
theorem bitCriterion {Z : Type} (t : Bool → Z) (tie : t true = t false) (sensor : Bool → Bool) :
    (∃ decode : Z × Bool → Bool, ∀ b, decode (t b,sensor b) = b) ↔
      sensor true ≠ sensor false := by
  constructor
  · rintro ⟨dec,h⟩ e
    have r := h true
    rw [tie,e,h] at r
    contradiction
  · intro e
    refine ⟨fun p => decide (p.2 = sensor true),?_⟩
    intro b
    cases b <;> simp [Ne.symm e]
end

/-- Even a complete ambient state after each full law, with any common
    intervening commands, lies in the preceding indistinguishability class. -/
theorem ambient {C R X : Type}
    (A : (V → V) → X → C → R × X) (p : Plan C R) (x : X) :
    play (A (full E)) p x = play (A (full U)) p x := by
  rw [funext identical]

/-- A new undisclosed mask may be chosen before each scalar, from the same
    size class. This is a strictly weaker association than a fixed aperture. -/
inductive Fits (f : Sites) (r : Fin 4) : Plan (V × V) Bool → List Bool × Bool → Prop
  | done (b : Bool) : Fits f r (.done b) ([],b)
  | ask (x y : V) (next : Bool → Plan (V × V) Bool)
      (m : Mask) (h : size m = r.val) (b : Bool) (e : read f m x y = b)
      (rs : List Bool) (d : Bool) (tail : Fits f r (next b) (rs,d)) :
      Fits f r (.ask (x,y) next) (b::rs,d)

theorem switchable (r : Fin 4) (hr : r.val ≠ 0) (p : Plan (V × V) Bool) :
    ∃ t, Fits E r p t ∧ Fits U r p t := by
  induction p with
  | done b => exact ⟨([],b),.done b,.done b⟩
  | ask u next ih =>
    rcases u with ⟨x,y⟩
    obtain ⟨m,n,hm,hn,e⟩ := sameBit x y r hr
    obtain ⟨⟨rs,d⟩,i,j⟩ := ih (read U n x y)
    exact ⟨(read U n x y::rs,d),.ask x y next m hm _ e rs d i,
      .ask x y next n hn _ rfl rs d j⟩

section
variable {State Instruction : Type}

/-- Top-level issue model. A single handler may contain arbitrary internal
    loops or data-dependent dispatch. The unissued suffix is not an output. -/
inductive Advances (exec : State → Instruction → State) :
    State × List Instruction → State × List Instruction → Prop where
  | run (s op rest) : Advances exec (s,op::rest) (exec s op,rest)

theorem noIssue (exec : State → Instruction → State) (returned : State) :
    ¬ ∃ final, Advances exec (returned,[]) final := by
  rintro ⟨_,h⟩
  cases h

theorem scheduled (exec : State → Instruction → State) (returned : State)
    (op : Instruction) (tail : List Instruction) :
    Advances exec (returned,op::tail) (exec returned op,tail) ∧
    ∀ final, Advances exec (returned,op::tail) final → final = (exec returned op,tail) := by
  refine ⟨.run ..,?_⟩
  intro f h
  cases h
  rfl

theorem suffixHidden (exec : State → Instruction → State) (s : State)
    (op : Instruction) :
    ¬ ∃ decideNext : State → Bool, ∀ rest : List Instruction,
      decideNext s = true ↔ ∃ z, Advances exec (s,rest) z := by
  rintro ⟨d,h⟩
  have on := (h [op]).mpr ⟨_,(scheduled exec s op []).1⟩
  exact noIssue exec s ((h []).mp on)

theorem immediateCost (exec : State → Instruction → State)
    (paid : State → State → Prop) (s : State) :
    (∃ rest z, Advances exec (s,rest) z ∧ paid s z.1) ↔
    ∃ op, paid s (exec s op) := by
  constructor
  · rintro ⟨_,_,h,p⟩
    cases h
    exact ⟨_,p⟩
  · rintro ⟨op,p⟩
    exact ⟨[op],(exec s op,[]),.run ..,p⟩
end

#print axioms coupled
#print axioms noHiddenDecision
#print axioms bitCriterion
#print axioms ambient
#print axioms switchable
#print axioms noIssue
#print axioms scheduled
#print axioms suffixHidden
#print axioms immediateCost
end Aperture
