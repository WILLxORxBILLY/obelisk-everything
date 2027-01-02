import Anonymous
namespace Relay
open Obelisk.One Intermediate Visibility
variable {P : Type} {H : Op P}

-- Each instruction uses the current occupants, never a saved value.
noncomputable def gate (H : Op P) (a : Bool) (c : Cell P) : Cell P :=
  if a then s H (c 2) (c 3) ∘ c else s H (c 0) (c 1) ∘ c

noncomputable def run (H : Op P) (c : Cell P) : List Bool → Cell P
  | [] => c
  | a :: w => run H (gate H a c) w

theorem blind (h : Axiom H) (c : Cell P) (w : List Bool) :
    diagram H (run H c w) = diagram H c := by
  induction w generalizing c with
  | nil => rfl
  | cons a w ih =>
    rw [run, ih]
    cases a <;> exact invariant h _ _ c

-- Every port of every new cell is any old word.
noncomputable def replace (f : Cell Word) : Word → Word
  | .port i => f i
  | .op a b x => .op (replace f a) (replace f b) (replace f x)

theorem subst_eval (c : Cell P) (f : Cell Word) (w : Word) :
    eval H (eval H c ∘ f) w = eval H c (replace f w) := by
  induction w with
  | port => rfl
  | op a b x ia ib ix => simp only [eval,replace,ia,ib,ix]

theorem future {c d : Cell P} (same : diagram H c = diagram H d)
    (f : Cell Word) :
    diagram H (eval H c ∘ f) = diagram H (eval H d ∘ f) := by
  funext w v
  unfold diagram
  rw [subst_eval,subst_eval,subst_eval,subst_eval]
  exact congrFun (congrFun same (replace f w)) (replace f v)

-- Inverse words reconstruct even mixed pre/post questions.
theorem mixed (H : Op P) (back : Cell Word) {X : Type} (pre post : X → Cell P)
    (inv : ∀ t, pre t = eval H (post t) ∘ back) (i j : Fin 4) :
    Rec (fun t => diagram H (post t)) (fun t => pre t i = post t j) := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  rw [inv x,inv y]
  exact congrFun (congrFun e (back i)) (.port j)

def perm (a : Bool) : Fin 4 → Fin 4 :=
  if a then ![1,0,2,3] else ![0,1,3,2]

def Good (H : Op P) (c : Cell P) :=
  Closure.Closed H (c 0) (c 1) (c 2) (c 3)

theorem step (h : Axiom H) (room : Room P) {c : Cell P} (g : Good H c)
    (a : Bool) : gate H a c = c ∘ perm a ∧ Good H (c ∘ perm a) := by
  have k := (axiom_iff H).mp h
  obtain ⟨p,q,r,t,d,e⟩ := g
  have fix := fun (a b : P) (ab : a ≠ b) => (k.sym a b b).trans (k.anchor room b a ab.symm)
  cases a
  · constructor
    · funext i
      fin_cases i
      · exact k.anchor room _ _ e.symm
      · exact fix _ _ e.symm
      · exact p
      · exact q
    · exact ⟨q,p,(k.sym _ _ _).trans r,(k.sym _ _ _).trans t,d.symm,e⟩
  · constructor
    · funext i
      fin_cases i
      · exact r
      · exact t
      · exact k.anchor room _ _ d.symm
      · exact fix _ _ d.symm
    · exact ⟨(k.sym _ _ _).trans p,(k.sym _ _ _).trans q,t,r,d,e.symm⟩

def route : List Bool → Fin 4 → Fin 4
  | [] => id
  | a :: w => perm a ∘ route w

theorem closes (h : Axiom H) (room : Room P) {c : Cell P} (g : Good H c)
    (w : List Bool) : run H c w = c ∘ route w ∧ Good H (run H c w) := by
  induction w generalizing c with
  | nil => exact ⟨rfl,g⟩
  | cons a w ih =>
    obtain ⟨e,g'⟩ := step h room g a
    rw [run,e]
    exact ih g'

end Relay

namespace Relay
open Obelisk.One Intermediate Visibility
variable {P : Type} {H : Op P}

def flipA : List Bool → Bool
  | [] => false
  | a :: w => a ^^ flipA w

def pack (p a : Bool) : Fin 4 → Fin 4 :=
  ![if a then 1 else 0, if a then 0 else 1,
    if p ^^ a then 3 else 2, if p ^^ a then 2 else 3]

theorem packed (w : List Bool) :
    route w = pack (decide (w.length % 2 = 1)) (flipA w) := by
  have tick : ∀ a p b i, perm a (pack p b i) = pack (!p) (a ^^ b) i := by decide
  induction w with
  | nil => funext i; fin_cases i <;> rfl
  | cons a w ih =>
    have e : decide ((a :: w).length % 2 = 1) = !decide (w.length % 2 = 1) := by
      rw [List.length_cons, Bool.eq_iff_iff, decide_eq_true_eq]
      by_cases b : w.length % 2 = 1 <;> simp [b] <;> omega
    rw [e,route,ih,flipA]
    exact funext (tick _ _ _)

noncomputable def traceRead (H : Op P) (c : Cell P) (w : List Bool) :=
  (w.length, fun n : Nat => diagram H (run H c (w.take n)))

def first : List Bool := [false,true,false,true]
def second : List Bool := [false,false,false,true]

theorem sameRead (h : Axiom H) (c : Cell P) :
    traceRead H c first = traceRead H c second := by
  refine Prod.ext rfl ?_
  funext n
  exact (blind h c _).trans (blind h c _).symm

theorem endpoints (h : Axiom H) (room : Room P) {c : Cell P} (g : Good H c) :
    run H c first = c ∧ run H c second = ![c 1,c 0,c 3,c 2] := by
  rw [(closes h room g first).1,(closes h room g second).1]
  constructor <;> funext i <;> fin_cases i <;> rfl

theorem hidden (h : Axiom H) (c : Cell P) : ¬ Rec (traceRead H c) route := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  have bad := congrFun (ok first second (sameRead h c)) 0
  exact (by decide : route first 0 ≠ route second 0) bad

theorem lower (h : Axiom H) (c : Cell P) {Y : Type} (r : List Bool → Y)
    (ok : Rec (fun w => (traceRead H c w, r w)) route) : r first ≠ r second := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  intro e
  exact (by decide : route first 0 ≠ route second 0)
    (congrFun (ok first second (Prod.ext (sameRead h c) e)) 0)

theorem upper (H : Op P) (c : Cell P) :
    Rec (fun w => (traceRead H c w, flipA w)) route := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro v w e
  have l : v.length = w.length := congrArg (fun z => z.1.1) e
  have b : flipA v = flipA w := congrArg Prod.snd e
  rw [packed,packed w,l,b]

theorem cross (h : Axiom H) (room : Room P) {c : Cell P} (g : Good H c)
    (w : List Bool) : (run H c w 0 ≠ c 0) ↔ flipA w = true := by
  have ne : c 1 ≠ c 0 := g.2.2.2.2.2
  rw [(closes h room g w).1,packed]
  cases flipA w
  · exact iff_of_false (fun k => k rfl) (by decide)
  · exact iff_of_true ne rfl

#print axioms blind
#print axioms future
#print axioms mixed
#print axioms endpoints
#print axioms hidden
#print axioms lower
#print axioms upper
#print axioms cross
end Relay

namespace Relay
open Obelisk.One Intermediate
variable {P : Type} {H : Op P}

-- Reuse the retained parity as an instruction. It changes the actual
-- target pair, while the word diagrams on the four data slots coincide.
theorem control (h : Axiom H) (room : Room P) {c : Cell P} (g : Good H c) :
    gate H true c 0 ≠ gate H false c 0 ∧
    diagram H (gate H true c) = diagram H (gate H false c) := by
  constructor
  · rw [(step h room g true).1,(step h room g false).1]
    exact g.2.2.2.2.2
  · exact (blind h c [true]).trans (blind h c [false]).symm

theorem roundTrip (h : Axiom H) (room : Room P) {c : Cell P} (g : Good H c) :
    let tick := fun d => run H d [false,true]
    tick c ≠ c ∧ tick (tick c) = c := by
  exact ⟨fun e => ((cross h room g [false,true]).mpr rfl) (congrFun e 0),
    (endpoints h room g).1⟩

#print axioms control
#print axioms roundTrip
end Relay

namespace Relay
open Obelisk.One Intermediate Visibility
variable {P : Type} {H : Op P}

-- An arbitrary observation of four current ports and one held reference
-- must be invariant under simultaneous exchange of all five.
def Joint (H : Op P) (read : Cell P → P → Prop) :=
  ∀ a b c r, read (s H a b ∘ c) (s H a b r) = read c r

theorem reference (h : Axiom H) (u v : P) (c : Cell P) (i : Fin 4) :
    (∀ read, Joint H read → read (s H u v ∘ c) (c i) = read c (c i)) ↔
    s H u v (c i) = c i := by
  constructor
  · intro blindAll
    have test : Joint H (fun d r => d i = r) := by
      intro a b d r
      have inj : Function.Injective (s H a b) :=
        Function.LeftInverse.injective (show Function.LeftInverse (s H a b) (s H a b)
          from ((axiom_iff H).mp h).twice a b)
      exact propext inj.eq_iff
    exact Eq.mpr (blindAll _ test) rfl
  · intro fixed read ok
    have e := ok u v c (c i)
    rw [fixed] at e
    exact e
#print axioms reference
end Relay
