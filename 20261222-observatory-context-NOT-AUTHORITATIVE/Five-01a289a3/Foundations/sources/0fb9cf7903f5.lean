import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.crossing_eq_and
#print axioms Obelisk.BinarySign.choose_eq
namespace Successor
open Obelisk.BinarySign
variable {X Y M : Type}

def Recovers (r : X → Y) (q : X → M) :=
  ∃ d : {v // ∃ x, r x = v} → M, ∀ x, d ⟨r x,x,rfl⟩ = q x

def Act (F : X → X) (x : X) := x ≠ F x
def Continues (F : X → X) := ∀ x, Act F x → Act F (F x)

theorem exact (F : X → X) : Recovers F (Act F) ↔ Continues F := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x a e
    exact a (by
      have bad : ¬ Act F (F x) := fun k => k e
      exact Classical.byContradiction (fun k => bad ((h x (F x) e) ▸ k)))
  · intro h x y e
    apply propext
    constructor
    · intro a k
      exact h x a (by rw [e,← k]; exact k)
    · intro a k
      exact h y a (by rw [← e,← k]; exact k)

theorem decodesByNext (F : X → X) (h : Continues F) (x : X) :
    Act F (F x) ↔ Act F x := by
  exact ⟨fun e k => e (congrArg F k),h x⟩

theorem noEntry (F : X → X) : Continues F ↔ ∀ x, F (F x) = F x → F x = x := by
  constructor
  · intro h x e
    exact Classical.byContradiction (fun n => h x (Ne.symm n) e.symm)
  · exact fun h x a e => a (h x e.symm).symm

theorem repairConflict (F : X → X) {a b : X} (d : a ≠ b)
    (step : F a = b) (stays : F b = b) :
    ¬ Continues F ∧ ¬ Recovers F (Act F) := by
  have n : ¬ Continues F := by
    intro h
    exact d (((noEntry F).mp h a (by rw [step,stays])).symm.trans step)
  exact ⟨n,fun h => n ((exact F).mp h)⟩

theorem finalStep (F : X → X) (h : Continues F) (n : Nat) (x : X)
    (a : Act F x) : Act F (Nat.repeat F n x) := by
  induction n generalizing x with
  | zero => exact a
  | succ n ih => exact h _ (ih x a)

theorem finiteRepair (F : X → X) (n : Nat) (x : X) (a : Act F x)
    (stop : F (Nat.repeat F n x) = Nat.repeat F n x) :
    ¬ Recovers F (Act F) := by
  intro r
  exact finalStep F ((exact F).mp r) n x a stop.symm

theorem price (F : X → X) (m : X → M) :
    Recovers (fun x => (F x,m x)) (Act F) ↔
    ∀ x, Act F x → F (F x) = F x → m x ≠ m (F x) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x a z e
    have same := h x (F x) (Prod.ext z.symm e)
    exact (Eq.mp same a) z.symm
  · intro h x y e
    have f : F x = F y := congrArg Prod.fst e
    have g : m x = m y := congrArg Prod.snd e
    apply propext
    constructor
    · intro a k
      have p := f.trans k.symm
      exact h x a (by rw [p]; exact k.symm) (by rw [p,g])
    · intro a k
      have p := f.symm.trans k.symm
      exact h y a (by rw [p]; exact k.symm) (by rw [p,g])

theorem oneBit (F : X → X) [DecidableEq X] :
    Recovers (fun x => (F x,decide (x ≠ F x))) (Act F) := by
  apply (price F _).mpr
  intro x a e
  have k : x ≠ F x := a
  simp [e,k]

-- The circuit has no table of desired answers.
def vote (p q r : Bool) := p ^^ crossing (p ^^ q) (p ^^ r)
theorem majority (p q r : Bool) :
    vote p q r = (if q = r then q else p) := by
  unfold vote
  rw [crossing_eq_and]
  cases p <;> cases q <;> cases r <;> rfl

def command (old p q r : Bool) := vote (old ^^ p) (old ^^ q) (old ^^ r)
def write (old p q r : Bool) := choose (command old p q r) (!old) old
theorem circuit (old p q r : Bool) :
    write old p q r = vote p q r ∧ command old p q r = (old ^^ vote p q r) := by
  unfold write command
  rw [choose_eq,majority,majority]
  cases old <;> cases p <;> cases q <;> cases r <;> decide

abbrev S := Fin 5
abbrev Board := S → S → Bool
def base (c : S → Bool) (i j : S) := c i ^^ c j
def fault (u v i j : S) := decide ((i = u ∧ j = v) ∨ (i = v ∧ j = u))
def damage (x : Board) (u v i j : S) := x i j ^^ fault u v i j
def path (x : Board) (i j k : S) := x i k ^^ x k j
def valid (i j a b c : S) :=
  a ≠ i ∧ a ≠ j ∧ b ≠ i ∧ b ≠ j ∧ c ≠ i ∧ c ≠ j ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c
def routes (i j : S) : S × S × S :=
  match (min i j).val, (max i j).val with
  | 0,1 => (2,3,4)
  | 0,2 => (1,3,4)
  | 0,3 => (1,2,4)
  | 0,4 => (1,2,3)
  | 1,2 => (0,3,4)
  | 1,3 => (0,2,4)
  | 1,4 => (0,2,3)
  | 2,3 => (0,1,4)
  | 2,4 => (0,1,3)
  | _,_ => (0,1,2)

theorem routeCheck : ∀ i j : S, i ≠ j →
    valid i j (routes i j).1 (routes i j).2.1 (routes i j).2.2 := by
  unfold valid
  decide

def fixEdge (x : Board) (i j a b c : S) :=
  write (x i j) (path x i j a) (path x i j b) (path x i j c)
def step (x : Board) (i j : S) :=
  if i = j then false else
  fixEdge x i j (routes i j).1 (routes i j).2.1 (routes i j).2.2
def signal (x : Board) (i j : S) := x i j ^^ step x i j

theorem pathOK (c : S → Bool) (i j k : S) :
    path (base c) i j k = base c i j := by
  unfold path base
  cases c i <;> cases c j <;> cases c k <;> rfl

theorem stationary (c : S → Bool) : step (base c) = base c := by
  funext i j
  by_cases e : i = j
  · subst j; simp [step,base]
  · simp only [step,ite_eq_right e,fixEdge,(circuit _ _ _ _).1,pathOK,majority,ite_true]

theorem badPath (c : S → Bool) (u v i j k : S)
    (bad : path (damage (base c) u v) i j k ≠ base c i j) :
    ((i = u ∧ k = v) ∨ (i = v ∧ k = u)) ∨
    ((k = u ∧ j = v) ∨ (k = v ∧ j = u)) := by
  apply Classical.byContradiction
  intro h
  have l := (not_or.mp h).1
  have r := (not_or.mp h).2
  apply bad
  simpa [path,damage,fault,l,r] using pathOK c i j k

theorem twoPaths (c : S → Bool) (u v i j a b : S)
    (ai : a ≠ i) (_aj : a ≠ j) (bi : b ≠ i) (bj : b ≠ j) (ab : a ≠ b) :
    path (damage (base c) u v) i j a = base c i j ∨
    path (damage (base c) u v) i j b = base c i j := by
  by_cases h : path (damage (base c) u v) i j a = base c i j
  · exact .inl h
  right
  apply Classical.byContradiction
  intro k
  have p := badPath c u v i j a h
  have q := badPath c u v i j b k
  grind

theorem repaired (p : S → Bool) (u v : S) : step (damage (base p) u v) = base p := by
  funext i j
  by_cases e : i = j
  · subst j; simp [step,base]
  obtain ⟨a,b,c,ha,hb,hc⟩ : ∃ a b c, (routes i j).1 = a ∧
      (routes i j).2.1 = b ∧ (routes i j).2.2 = c := ⟨_,_,_,rfl,rfl,rfl⟩
  obtain ⟨ai,aj,bi,bj,ci,cj,ab,ac,bc⟩ := routeCheck i j e
  rw [ha] at ai aj ab ac
  rw [hb] at bi bj ab bc
  rw [hc] at ci cj ac bc
  have x := twoPaths p u v i j a b ai aj bi bj ab
  have y := twoPaths p u v i j a c ai aj ci cj ac
  have z := twoPaths p u v i j b c bi bj ci cj bc
  simp only [step,ite_eq_right e,fixEdge,(circuit _ _ _ _).1,ha,hb,hc,majority]
  split <;> grind

theorem distinguishes (p : S → Bool) (u v : S) :
    signal (damage (base p) u v) u v = true ∧ signal (base p) u v = false := by
  unfold signal
  rw [repaired,stationary]
  simp [damage,fault]

theorem worked (p : S → Bool) (u v : S) :
    Act step (damage (base p) u v) ∧ ¬ Act step (base p) := by
  refine ⟨?_,fun e => e (stationary p).symm⟩
  intro h
  rw [repaired] at h
  have k := congrFun (congrFun h u) v
  simp [damage,fault] at k

theorem collapse (p : S → Bool) :
    ¬ Recovers step (Act step) ∧ ∀ u v, step (damage (base p) u v) = step (base p) := by
  refine ⟨?_, fun u v => (repaired p u v).trans (stationary p).symm⟩
  exact (repairConflict step (fun h => (worked p 0 1).1 (h.trans (repaired p 0 1).symm))
    (repaired p 0 1) (stationary p)).2

-- The work state holds a proposed replacement, or no instruction.
-- Neither the test phase nor the commit phase requires an external clock.
noncomputable def mechanism (F : X → X) (s : X × Option X) : X × Option X := by
  classical
  exact match s.2 with
    | none => if s.1 = F s.1 then s else (s.1,some (F s.1))
    | some y => (y,none)

theorem staged (F : X → X) (x y : X) (e : F x = y) (d : x ≠ y) (h : F y = y) :
    mechanism F (x,none) = (x,some y) ∧
    mechanism F (x,some y) = (y,none) ∧
    mechanism F (y,none) = (y,none) ∧
    ¬ Recovers (mechanism F) (Act (mechanism F)) := by
  have t : mechanism F (y,none) = (y,none) := by simp [mechanism,h]
  have a : mechanism F (x,some y) = (y,none) := rfl
  exact ⟨by simp [mechanism,e,d],a,t,
    (repairConflict (mechanism F) (by simp) a t).2⟩

theorem internal (p : S → Bool) (u v : S) :
    let y := base p
    let x := damage y u v
    mechanism step (x,none) = (x,some y) ∧
    mechanism step (x,some y) = (y,none) ∧
    mechanism step (y,none) = (y,none) ∧
    ¬ Recovers (mechanism step) (Act (mechanism step)) := by
  apply staged step _ _ (repaired p u v) _ (stationary p)
  exact fun e => (worked p u v).1 (e.trans (repaired p u v).symm)

-- Any finite sequence of separate one-edge challenges can use the same mechanism.
-- Challenges are controlled tests of capacity, not spontaneous post-rest changes.
def challenge (e : S × S) (x : Board) := damage x e.1 e.2
noncomputable def test (x : Board) (e : S × S) :=
  mechanism step (mechanism step (challenge e x,none))

theorem reuse (p : S → Bool) (w : List (S × S)) :
    w.foldl (fun s e => test s.1 e) (base p,none) = (base p,none) := by
  induction w with
  | nil => rfl
  | cons e w ih =>
    have h : test (base p) e = (base p,none) := by
      unfold test challenge
      rw [(internal p e.1 e.2).1,(internal p e.1 e.2).2.1]
    simp only [List.foldl_cons,h,ih]

-- Recover the intact comparative table even while the response trace is lost.
theorem preserved :
    Recovers (fun z : (S → Bool) × S × S => step (damage (base z.1) z.2.1 z.2.2))
      (fun z => base z.1) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  simpa only [repaired] using e

-- A real nonconstant partition. The first two charges agree, the other three agree.
def exampleColour (i : S) : Bool := decide (2 ≤ i.val)
theorem inhabited :
    base exampleColour 0 2 = true ∧ base exampleColour 0 1 = false ∧
    damage (base exampleColour) 0 1 0 1 = true ∧
    (∀ i j, step (damage (base exampleColour) 0 1) i j = base exampleColour i j) ∧
    step (base exampleColour) = base exampleColour := by
  exact ⟨rfl,rfl,rfl,fun i j => congrFun (congrFun (repaired exampleColour 0 1) i) j,
    stationary _⟩

-- Stationary clean preparations stay stationary. Visible projection follows F on every step.
-- No persistent distinction between different changing inputs is required.
inductive Phase where | idle | first | second
  deriving DecidableEq,Repr
noncomputable def liftStep (F : X → X) (s : X × Phase) : X × Phase := by
  classical
  exact (F s.1, match s.2 with
    | .idle => if s.1 = F s.1 then .idle else .first
    | .first => .second
    | .second => .first)

theorem liftProjects (F : X → X) (s : X × Phase) : (liftStep F s).1 = F s.1 := rfl

theorem liftIdle (F : X → X) (x : X) (h : F x = x) :
    liftStep F (x,.idle) = (x,.idle) := by simp [liftStep,h]

theorem liftContinues (F : X → X) : Continues (liftStep F) := by
  intro s a
  rcases s with ⟨x,p⟩
  cases p with
  | idle =>
    by_cases e : x = F x
    · exact False.elim (a (liftIdle F x e.symm).symm)
    · simp [Act,liftStep,e]
  | first => simp [Act,liftStep]
  | second => simp [Act,liftStep]

theorem liftActivity (F : X → X) : Recovers (liftStep F) (Act (liftStep F)) :=
  (exact _).mpr (liftContinues F)

theorem threeRequired (F : X → X) (x y : X) (d : x ≠ y) (hit : F x = y) (idle : F y = y)
    (U : X × M → X × M) (zero : M) (proj : ∀ s, (U s).1 = F s.1)
    (quiet : U (y,zero) = (y,zero)) (go : Continues U) :
    ∃ i j : M, zero ≠ i ∧ zero ≠ j ∧ i ≠ j := by
  let a := (x,zero)
  let b := U a
  let c := U b
  have pb : b.1 = y := (proj a).trans hit
  have pc : c.1 = y := (proj b).trans ((congrArg F pb).trans idle)
  have ac : Act U a := fun e => d ((congrArg Prod.fst e).trans pb)
  have bc : Act U b := go a ac
  have cc : Act U c := go b bc
  have rest : ∀ s : X × M, s.1 = y → Act U s → zero ≠ s.2 := by
    intro s hy h e
    have k : s = (y,zero) := Prod.ext hy e.symm
    rw [k] at h
    exact h quiet.symm
  exact ⟨b.2,c.2,rest b pb bc,rest c pc cc,fun e => bc (Prod.ext (pb.trans pc.symm) e)⟩

theorem liftErases (F : X → X) (x z y : X) (dx : x ≠ y) (dz : z ≠ y)
    (a : F x = y) (b : F z = y) :
    liftStep F (x,.idle) = liftStep F (z,.idle) := by
  simp [liftStep,a,b,dx,dz]

-- Force any tested link to zero, then ask which response the same mechanism selects.
def clear (x : Board) (u v : S) : Board := fun i j =>
  if fault u v i j then false else x i j
def reply (x : Board) (u v : S) := signal (clear x u v) u v

theorem response (p : S → Bool) (u v : S) :
    reply (base p) u v = base p u v := by
  cases h : base p u v with
  | false =>
    have z : clear (base p) u v = base p := by
      funext i j
      simp only [clear,fault,decide_eq_true_eq]
      split
      · next e =>
          rcases e with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
          · exact h.symm
          · simpa [base,Bool.xor_comm] using h.symm
      · rfl
    simp [reply,z,signal,stationary]
  | true =>
    have z : clear (base p) u v = damage (base p) u v := by
      funext i j
      unfold clear damage
      by_cases k : fault u v i j = true
      · rw [ite_eq_left k,k]
        simp only [fault,decide_eq_true_eq] at k
        rcases k with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
        · simp [h]
        · have w : base p i j = true := by simpa [base,Bool.xor_comm] using h
          simp [w]
      · have e : fault u v i j = false := by simpa using k
        simp [e]
    unfold reply
    rw [z]
    exact (distinguishes p u v).1

theorem responseTable (p : S → Bool) : reply (base p) = base p := by
  funext i j
  exact response p i j

-- Any record on any family of histories ending in these clean boards.
theorem essential (r : X → M) (p : X → S → Bool) :
    Recovers r (fun x => reply (base (p x))) ↔
    ∀ x y, r x = r y → base (p x) = base (p y) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  simp only [responseTable]

theorem future (F : X → X) (testNext : X → Y) :
    Recovers F (fun x => testNext (F x)) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg testNext e

theorem incompatible (F : X → X) (need : X → Y) {x : X}
    (settle : F (F x) = F x) (d : need x ≠ need (F x)) :
    ¬ Recovers F need := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => d (h _ _ settle.symm)

-- A, B, W are binary charges. Quotient out simultaneous reversal by using
-- p = A xor B and w = A xor W. B xor W is exactly p xor w.
abbrev Cell := Bool × Bool
def enabled (s : Cell) := s.1
def trigger (s : Cell) := crossing (enabled s) s.2
def applyCell (s : Cell) : Cell := (enabled s, choose (trigger s) (!s.2) s.2)
def nonempty (s : Cell) := s.1 = true ∨ s.2 = true
def trial (s : Cell) := trigger (s.1,true)
theorem cellLaw (s : Cell) :
    enabled (applyCell s) = enabled s ∧
    (nonempty s → nonempty (applyCell s)) ∧
    applyCell (applyCell s) = applyCell s ∧
    trial (applyCell s) = enabled s ∧
    (Act applyCell s ↔ trigger s = true) := by
  simp only [applyCell,trial,trigger,crossing_eq_and,choose_eq,nonempty,enabled,Act]
  rcases s with ⟨a,w⟩
  cases a <;> cases w <;> decide

theorem cellCollision :
    trigger (true,true) = true ∧ trigger (true,false) = false ∧
    applyCell (true,true) = (true,false) ∧ applyCell (true,false) = (true,false) ∧
    trial (true,false) ≠ trial (false,true) ∧
    ¬ Recovers applyCell trigger ∧ Recovers applyCell enabled := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨rfl,rfl,rfl,rfl,by decide,?_,?_⟩
  · intro h
    exact Bool.noConfusion (show true = false from h (true,true) (true,false) rfl)
  · intro x y e
    have k : (applyCell x).1 = (applyCell y).1 := congrArg Prod.fst e
    exact k

theorem cellPrice (m : Cell → M) :
    Recovers (fun s => (applyCell s,m s)) trigger ↔
      m (true,true) ≠ m (true,false) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.noConfusion (show true = false from h (true,true) (true,false) (Prod.ext rfl e))
  · intro h s t e
    have f : applyCell s = applyCell t := congrArg Prod.fst e
    have g : m s = m t := congrArg Prod.snd e
    rcases s with ⟨a,b⟩
    rcases t with ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;>
      first | rfl | exact False.elim (h g) | exact False.elim (h g.symm) | contradiction

theorem cellOne : Recovers (fun s => (applyCell s,s.2)) trigger :=
  (cellPrice _).mpr (by decide)

end Successor

-- Reports
#print axioms Successor.exact
#print axioms Successor.decodesByNext
#print axioms Successor.noEntry
#print axioms Successor.repairConflict
#print axioms Successor.finalStep
#print axioms Successor.finiteRepair
#print axioms Successor.price
#print axioms Successor.oneBit
#print axioms Successor.majority
#print axioms Successor.circuit
#print axioms Successor.routeCheck
#print axioms Successor.pathOK
#print axioms Successor.stationary
#print axioms Successor.badPath
#print axioms Successor.twoPaths
#print axioms Successor.repaired
#print axioms Successor.distinguishes
#print axioms Successor.worked
#print axioms Successor.collapse
#print axioms Successor.staged
#print axioms Successor.internal
#print axioms Successor.reuse
#print axioms Successor.preserved
#print axioms Successor.inhabited
#print axioms Successor.liftProjects
#print axioms Successor.liftIdle
#print axioms Successor.liftContinues
#print axioms Successor.liftActivity
#print axioms Successor.threeRequired
#print axioms Successor.liftErases
#print axioms Successor.response
#print axioms Successor.responseTable
#print axioms Successor.essential
#print axioms Successor.future
#print axioms Successor.incompatible
#print axioms Successor.cellLaw
#print axioms Successor.cellCollision
#print axioms Successor.cellPrice
#print axioms Successor.cellOne
