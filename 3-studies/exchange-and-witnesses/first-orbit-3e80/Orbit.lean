import Obelisk.Recovery
import Mathlib.Data.Fintype.Prod
namespace Orbit
-- Nonzero profiles and the F18 table.
inductive P | a | b | c deriving DecidableEq
open P
def T : P → P → P
| a,b | b,a => c
| a,c | c,a => b
| b,c | c,b => a
| u,_ => u
-- Names for histories ε, bb, c, b. No private flag.
inductive W | start | back | atB | atC deriving DecidableEq
open W
def endp : W → P
| start | back => a
| atB => b
| atC => c
def step : P → W → W
| a,start => start
| a,back => back
| a,atB => atC
| a,atC => atB
| b,start | b,back => atC
| b,atC => back
| b,atB => atB
| c,start | c,back => atB
| c,atC => atC
| c,atB => back
def word : W → List P
| start => []
| back => [b,b]
| atB => [c]
| atC => [b]
def run {X : Type} (U : P → X → X) (s : X) (w : List P) :=
  w.foldl (fun x u => U u x) s
structure Device (X : Type) where
  o : X → P
  U : P → X → X
  s : X
  init : o s = a
  view : ∀ u x, o (U u x) = T u (o x)
  silent : ∀ x, U (o x) x = x
  cross : ∀ u v x, U v (U u x) = U (T v u) (U v x)
variable {X : Type} (D : Device X)
def rep (j : W) := run D.U D.s (word j)
theorem observable (j : W) : D.o (rep D j) = endp j := by
  cases j <;> simp [rep,word,run,D.view,D.init,T,endp]
theorem transport (u : P) (j : W) : D.U u (rep D j) = rep D (step u j) := by
  have e := D.silent D.s
  rw [D.init] at e
  have f := D.silent (D.U b D.s)
  have g := D.silent (D.U c D.s)
  have h := D.silent (D.U b (D.U b D.s))
  simp only [D.view,D.init,T] at f g h
  have l : D.U a (D.U b D.s) = D.U c D.s := by rw [D.cross,e]; rfl
  have r : D.U a (D.U c D.s) = D.U b D.s := by rw [D.cross,e]; rfl
  have q : D.U b (D.U b D.s) = D.U c (D.U c D.s) := by
    have z := D.cross b a (D.U b D.s)
    rw [h,l] at z
    exact z
  cases u <;> cases j <;> simp only [rep,run,word,List.foldl_cons,List.foldl_nil,step]
  all_goals try first | exact e | exact f | exact g | exact h | exact l | exact r | exact q.symm
  · rw [q,D.cross,g]; exact r
  · rw [D.cross,f]; exact l

theorem allWords (w : List P) (j : W) :
    run D.U (rep D j) w = rep D (run step j w) := by
  induction w generalizing j with
  | nil => rfl
  | cons u w ih =>
    change run D.U (D.U u (rep D j)) w = rep D (run step (step u j) w)
    rw [transport,ih]
theorem reachable (x : X) :
    (∃ w, run D.U D.s w = x) ↔ ∃ j, rep D j = x := by
  constructor
  · rintro ⟨w,rfl⟩; exact ⟨run step start w,(allWords D w start).symm⟩
  · rintro ⟨j,rfl⟩; exact ⟨word j,rfl⟩
theorem three (eq : rep D start = rep D back) (i j : W) :
    rep D i = rep D j ↔ endp i = endp j := by
  constructor
  · intro h; rw [← observable D i,← observable D j,h]
  · cases i <;> cases j <;> simp [endp,eq]
theorem four (ne : rep D start ≠ rep D back) : Function.Injective (rep D) := by
  intro i j e
  have h := congrArg D.o e
  rw [observable,observable] at h
  cases i <;> cases j <;> first | rfl | contradiction | exact (ne e.symm).elim
def Merge := ∃ (u : P) (i j : W), rep D i ≠ rep D j ∧ D.U u (rep D i) = D.U u (rep D j)
theorem dichotomy : Merge D ↔ rep D start ≠ rep D back := by
  constructor
  · rintro ⟨u,i,j,n,h⟩ eq
    have v := congrArg D.o h
    rw [D.view,D.view,observable,observable] at v
    have inv (p : P) : T u (T u p) = p := by cases u <;> cases p <;> rfl
    apply n
    apply (three D eq i j).mpr
    rw [← inv (endp i),v,inv]
  · exact fun n => ⟨b,start,back,n,by rw [transport,transport]; rfl⟩
theorem recovery (label : W → X) :
    (∃ d : {y // ∃ i, label i = y} → W, ∀ i, d ⟨label i,i,rfl⟩ = i) ↔ Function.Injective label := by
  rw [Obelisk.recovery_iff_constant_on_fibres label (fun i => i)]
  exact ⟨fun h _ _ e => h _ _ e, fun h _ _ e => h e⟩
def plain : Device P where
  o := id
  U := T
  s := a
  init := rfl
  view := by intros; rfl
  silent := by intro x; cases x <;> rfl
  cross := by intro u v x; cases u <;> cases v <;> cases x <;> rfl
theorem noCompulsion : ¬ Merge plain := by rw [dichotomy]; exact fun h => h rfl
theorem fusion (j : W) : D.U b (D.U a (D.U b (rep D j))) = D.U c (rep D j) := by
  simp only [transport]; cases j <;> rfl

-- A single F2^2 register, read and updated by actual primitive expressions.
abbrev Reg := Bool × Bool
def other (x y : Reg) : Reg := (x.1 ^^ y.1,x.2 ^^ y.2)
def cmp (x y : Reg) := (x.1 && y.2) ^^ (x.2 && y.1)
def turn (x y : Reg) := if cmp x y then other x y else y
def produce (x y : Reg) := if cmp x y then other x y else (false,false)
def A : Reg := (true,false)
def B : Reg := (false,true)
def C := turn B A
def zero := other A A
def retract (x : Reg) := other A (produce A x)
def update : P → Reg → Reg
| a,x => turn A x
| b,x => turn B (retract x)
| c,x => turn A (turn B (retract (turn A x)))
def code : W → Reg
| start => zero
| back => A
| atB => B
| atC => C
def decode (x : Reg) : P := if x = B then b else if x = C then c else a
theorem lift (u : P) (j : W) : update u (code j) = code (step u j) := by
  cases u <;> cases j <;> rfl
theorem register (x : Reg) : ∃ j, code j = x := by
  rcases x with ⟨i,k⟩
  cases i <;> cases k <;> first | exact ⟨start,rfl⟩ | exact ⟨back,rfl⟩ | exact ⟨atB,rfl⟩ | exact ⟨atC,rfl⟩
def native : Device Reg where
  o := decode
  U := update
  s := zero
  init := rfl
  view := by
    intro u x
    obtain ⟨j,rfl⟩ := register x
    cases u <;> cases j <;> rfl
  silent := by
    intro x
    obtain ⟨j,rfl⟩ := register x
    cases j <;> rfl
  cross := by
    intro u v x
    obtain ⟨j,rfl⟩ := register x
    cases u <;> cases v <;> cases j <;> rfl
theorem realized (j : W) : rep native j = code j := by cases j <;> rfl
theorem merged : Merge native := (dichotomy native).mpr (by decide)
theorem allFour : Function.Injective (rep native) :=
  four native ((dichotomy native).mp merged)
-- A single comparison with b separates fresh and returned a.
theorem internal : cmp B (rep native start) = false ∧ cmp B (rep native back) = true :=
  ⟨rfl,rfl⟩
theorem generated (x : Reg) : ∃ w, run native.U native.s w = x := by
  obtain ⟨j,rfl⟩ := register x
  exact ⟨word j,realized j⟩
theorem uniqueMap (f : W → X) (s : f start = D.s)
    (acts : ∀ u j, f (step u j) = D.U u (f j)) : f = rep D := by
  funext j
  have p := acts b start
  have q := acts c start
  have r := acts b atC
  rw [s] at p q
  change f atC = _ at p
  rw [p] at r
  cases j
  · exact s
  · exact r
  · exact q
  · exact p
#print axioms allWords
#print axioms reachable
#print axioms three
#print axioms four
#print axioms dichotomy
#print axioms noCompulsion
#print axioms fusion
#print axioms recovery
#print axioms native
#print axioms lift
#print axioms allFour
#print axioms internal
#print axioms generated
#print axioms uniqueMap
end Orbit
namespace Orbit
open W P
def probe (x : Reg) := (cmp B x,cmp B (turn A x))
theorem probeInjective : Function.Injective probe := by
  have h : ∀ x y : Reg, probe x = probe y → x = y := by decide
  exact fun _ _ e => h _ _ e
theorem anyFuture (w : List P) : run native.U native.s w = code (run step start w) :=
  (allWords native w start).trans (realized _)
theorem questionCost {Y : Type} (label : W → Y) :
    (∃ d : {y // ∃ i, label i = y} → Bool × Bool,
      ∀ i, d ⟨label i,i,rfl⟩ = probe (rep native i)) ↔ Function.Injective label := by
  rw [Obelisk.recovery_iff_constant_on_fibres label (fun i => probe (rep native i))]
  exact ⟨fun h _ _ e => allFour (probeInjective (h _ _ e)), fun h _ _ e => congrArg (fun i => probe (rep native i)) (h e)⟩
#print axioms probeInjective
#print axioms anyFuture
#print axioms questionCost
end Orbit
namespace Orbit
open W P
-- Free interpretation: every equality in the register holds in every such machine.
theorem universal (u v : List P) :
    run native.U native.s u = run native.U native.s v ↔
    ∀ (X : Type) (D : Device X), run D.U D.s u = run D.U D.s v := by
  constructor
  · intro eq X D
    have eq' : rep native (run step start u) = rep native (run step start v) :=
      (allWords native u start).symm.trans (eq.trans (allWords native v start))
    exact (allWords D u start).trans ((congrArg (rep D) (allFour eq')).trans
      (allWords D v start).symm)
  · exact fun h => h Reg native
-- Noninjectivity anywhere on the generated orbit forces four distinct states.
theorem realizedMerge {X : Type} (D : Device X) : Merge D ↔
    ∃ (u : P) (p q : List P), run D.U D.s p ≠ run D.U D.s q ∧
      D.U u (run D.U D.s p) = D.U u (run D.U D.s q) := by
  constructor
  · rintro ⟨u,i,j,ne,h⟩; exact ⟨u,word i,word j,ne,h⟩
  · rintro ⟨u,p,q,ne,h⟩
    have f (w : List P) : run D.U D.s w = rep D (run step start w) := allWords D w start
    rw [f p,f q] at ne h
    exact ⟨u,_,_,ne,h⟩
-- From the bare start, precisely a-only histories keep the zero profile.
theorem noExtra (u : P) (x : Reg) : update u x = zero ↔ u = a ∧ x = zero := by
  obtain ⟨j,rfl⟩ := register x
  cases u <;> cases j <;> decide
theorem virgin (w : List P) (x : Reg) :
    run update x w = zero ↔ x = zero ∧ ∀ u ∈ w, u = a := by
  induction w generalizing x with
  | nil => simp [run]
  | cons u w ih =>
    change run update (update u x) w = zero ↔ _
    rw [ih,noExtra]
    simp only [List.forall_mem_cons]
    exact ⟨fun h => ⟨h.1.2,h.1.1,h.2⟩,fun h => ⟨⟨h.2.1,h.1⟩,h.2.2⟩⟩
#print axioms universal
#print axioms realizedMerge
#print axioms virgin
end Orbit
namespace Orbit
open W P
-- No endpoint-only continuation can distinguish the two histories.
theorem endOnly {X : Type} (D : Device X) (w : List P) (x : X) :
    D.o (run D.U x w) = run T (D.o x) w := by
  induction w generalizing x with
  | nil => rfl
  | cons u w ih =>
    change D.o (run D.U (D.U u x) w) = run T (T u (D.o x)) w
    rw [ih,D.view]
theorem noSuffix {X : Type} (D : Device X) (w : List P) :
    D.o (run D.U D.s w) = D.o (run D.U (D.U b (D.U b D.s)) w) := by
  rw [endOnly,endOnly,D.view,D.view,D.init]; rfl
-- A map respecting the three operations sends the four canonical histories
-- to any pointed realization. This proof discharges existence, too.
theorem freeObject {X : Type} (D : Device X) :
    ∃! f : W → X, f start = D.s ∧ ∀ u j, f (step u j) = D.U u (f j) := by
  exact ⟨rep D,⟨rfl,fun u j => (transport D u j).symm⟩,fun f h => uniqueMap D f h.1 h.2⟩
#print axioms endOnly
#print axioms noSuffix
#print axioms freeObject
end Orbit
