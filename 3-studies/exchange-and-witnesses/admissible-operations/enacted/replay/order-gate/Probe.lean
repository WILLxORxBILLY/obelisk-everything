import Obelisk
import Supply
namespace GateOrder
open Supply
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

def A := change (change seed (1,3)) (2,6)
def B := change A (2,0)
def C := change A (2,7)
def P : Edge := (6,0)
def Q : Edge := (0,5)
def R : Edge := (0,3)
def S : Edge := (3,5)
def w : List Edge := [P,Q,P,R,S,R]
def alt : List Edge := [Q,(7,3),(7,5),Q,S,(7,3)]
def step (v : List Nat) (e : Edge) := if contact v e then change v e else v
def run (l : List Edge) (v : List Nat) := l.foldl step v
def works (l : List Edge) := run l A == change A S && run l B == B
theorem scripts : ([w,[R,P,Q,S,P,R],[R,P,Q,P,S,R],alt].all works = true) ∧
    works [Q,P,P,R,S,R] = false ∧ run alt C = C ∧ run w C ≠ C := by decide +kernel

-- The attempted command, including termination, and its complete suffix.
abbrev Row := Fin 14
def phase (i : Row) := i.val % 7
def frame (l : List Edge) (i : Row) := run (l.take (phase i)) (if i.val < 7 then A else B)
def cmd (l : List Edge) (i : Row) := l[phase i]?
def mark (i : Row) := if phase i == 6 then 2 else phase i % 2
def flag (i : Row) := phase i == 6 || phase i % 2 == 1

theorem repeatB : frame w 7 = B ∧ frame w 10 = B ∧ frame w 13 = B ∧
    cmd w 7 = some P ∧ cmd w 10 = some R ∧ cmd w 13 = none := by decide +kernel

theorem noOrder :
    ¬ (∃ d : {y // ∃ i, frame w i = y} → Option Edge,
      ∀ i, d ⟨frame w i,i,rfl⟩ = cmd w i) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide +kernel : cmd w 7 ≠ cmd w 10) (h 7 10 (by decide +kernel))

theorem threeRequired {Y : Type} (m : Row → Y)
    (ok : ∃ d : {y // ∃ i, (frame w i,m i) = y} → Option Edge,
      ∀ i, d ⟨(frame w i,m i),i,rfl⟩ = cmd w i) :
    m 7 ≠ m 10 ∧ m 7 ≠ m 13 ∧ m 10 ≠ m 13 := by
  rw [Obelisk.recovery_iff_constant_on_fibres] at ok
  exact ⟨fun e => (by decide +kernel : cmd w 7 ≠ cmd w 10)
    (ok 7 10 (Prod.ext (by decide +kernel : frame w 7 = frame w 10) e)),
    fun e => (by decide +kernel : cmd w 7 ≠ cmd w 13)
    (ok 7 13 (Prod.ext (by decide +kernel : frame w 7 = frame w 13) e)),
    fun e => (by decide +kernel : cmd w 10 ≠ cmd w 13)
    (ok 10 13 (Prod.ext (by decide +kernel : frame w 10 = frame w 13) e))⟩

theorem threeSuffice :
    (∀ i, mark i < 3) ∧ (∃ d : {y // ∃ i, (frame w i,mark i) = y} → Nat,
      ∀ i, d ⟨(frame w i,mark i),i,rfl⟩ = phase i) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  decide +kernel

def altFrame (i : Fin 21) := run (alt.take (i.val % 7))
  (if i.val < 7 then A else if i.val < 14 then B else C)
def altFlag (i : Fin 21) := i.val % 7 == 6 || i.val % 7 % 2 == 1
theorem bitSuffices :
    ∃ d : {y // ∃ i, (altFrame i,altFlag i) = y} → Nat,
      ∀ i, d ⟨(altFrame i,altFlag i),i,rfl⟩ = i.val % 7 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  decide +kernel

-- Any exact return with a first command needs a distinction from termination.
theorem returnCost {X Y Z : Type} (obs : X → Y) (out : X → Z) (i j : X)
    (eq : obs i = obs j) (ne : out i ≠ out j) :
    ¬ (∃ d : {y // ∃ x, obs x = y} → Z, ∀ x, d ⟨obs x,x,rfl⟩ = out x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => ne (h i j eq)

-- A positive exchange leaves its own guard unchanged. The inverse stays available.
def observe (p : Bool × Bool) (dir : Bool) :=
  if dir then (p.1,p.2 != Obelisk.BinarySign.crossing true p.1)
  else (p.1 != Obelisk.BinarySign.crossing true p.2,p.2)
theorem braid (p : Bool × Bool) :
    observe (observe (observe p true) false) true = (p.2,p.1) ∧
    observe (observe (observe p false) true) false = (p.2,p.1) ∧
    (observe p true = (observe p false).swap ↔ p.1 = p.2) := by
  simp only [observe,Obelisk.BinarySign.crossing_eq_and]
  obtain ⟨x,y⟩ := p
  cases x <;> cases y <;> decide

def reversed := run [P,Q,P,R,(5,3),R] A
def direct := run w A
def flip (i : Nat) := ([0,2,1,5,7,3,6,4] : List Nat).getD i 0
def size (v : List Nat) := (List.range 8).foldl (fun n i =>
  n + ((List.range i).filter fun j => contact v (i,j)).length) 0
theorem structural :
    (direct ≠ reversed ∧ run [P,Q,P,R,(5,3),R] B = B ∧
    ((List.range 8).all fun i => flip (flip i) == i && flip i < 8 &&
      (List.range 8).all fun j =>
        contact direct (i,j) == contact reversed (flip i,flip j)) = true ∧
    size (step direct S) = 17 ∧ size (step reversed S) = 12) := by decide +kernel

def branch (b : Bool) := if b then direct else reversed
def later (b : Bool) := size (step (branch b) S)
-- Both outputs have the same unlabeled graph, witnessed in structural.
theorem futureMinimum {Y Z : Type} (obs : Bool → Y) (same : obs true = obs false)
    (m : Bool → Z) :
    (∃ d : {y // ∃ i, (obs i,m i) = y} → Nat,
      ∀ i, d ⟨(obs i,m i),i,rfl⟩ = later i) ↔ m true ≠ m false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => (by decide +kernel : later true ≠ later false)
      (h true false (Prod.ext same e))
  · intro h i j e
    have eq : m i = m j := congrArg Prod.snd e
    cases i <;> cases j <;> simp_all

-- Reusable decoder principle for a finite menu of future tests.
theorem futureTable {X Y Z : Type} (obs : X → Y) (m : X → Z) (slot : X → Nat)
    (read : X → Nat) (test : X → Nat) (i j : X) (same : obs i = obs j)
    (diff : test i ≠ test j) (ok : ∀ a b, (obs a,m a) = (obs b,m b) → slot a = slot b)
    (factor : ∀ a b, slot a = slot b → read a = read b) :
    (¬ (∃ d : {y // ∃ x, obs x = y} → Nat, ∀ x, d ⟨obs x,x,rfl⟩ = test x)) ∧
    (∃ d : {y // ∃ x, (obs x,m x) = y} → Nat,
      ∀ x, d ⟨(obs x,m x),x,rfl⟩ = read x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres, Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => diff (h i j same),fun a b e => factor a b (ok a b e)⟩

-- With five initial positive contacts, only the x-y guard h varies.
-- After x→b, y→a, y→b if enabled, x→b, the pair is (a+y,b+k y).
theorem conditional (h : Bool) :
    let k := true != h
    let secondX := true != (k && h)
    let finalGuard := (true != true) != k
    secondX = true ∧ finalGuard = !h ∧ (k != finalGuard) = false := by
  cases h <;> decide

section Free
variable {V E : Type} (next : V → E → Bool → V) (goal : V → Prop)
def wins (x : V) : List E → Prop
  | [] => goal x
  | e :: es => ∀ b, wins (next x e b) es

-- A finite certificate suffices for all program lengths. Outside the two
-- graph classes one direction always stays outside. A detour paired with a
-- good state cannot win, since exit requires a shared special contact.
variable (inside good detour : V → Prop) (active : V → E → Prop) (special : E)
variable (terminal : ∀ x, goal x → inside x)
    (closed : ∀ x e, inside (next x e true) → inside (next x e false) → inside x)
include terminal closed in
theorem inRegion (es : List E) (x : V) (h : wins next goal x es) : inside x := by
  induction es generalizing x with
  | nil => exact terminal x h
  | cons e es ih => exact closed x e (ih _ (h true)) (ih _ (h false))

variable (specialOn : ∀ x, good x → active x special)
    (unique : ∀ x e, (good x ∨ detour x) → active x e →
      inside (next x e true) → inside (next x e false) → e = special)
    (quiet : ∀ x e, ¬ active x e → ∀ b, next x e b = x)
    (fork : ∀ x, good x → good (next x special true) ∧ detour (next x special false))
    (miss : ∀ y, detour y → ¬ goal y)
include terminal closed specialOn unique quiet fork miss in
theorem silentOnly (es : List E) (x : V) (hx : good x) (wX : wins next goal x es) :
    (∀ e ∈ es, ¬ active x e) ∧ (∀ y, detour y → ¬ wins next goal y es) := by
  induction es generalizing x with
  | nil => exact ⟨by simp, fun y hy => miss y hy⟩
  | cons e es ih =>
    have bound : ∀ z, (good z ∨ detour z) → wins next goal z (e::es) →
        active z e → e = special := by
      intro z hz win on
      exact unique z e hz on (inRegion next goal inside terminal closed es _ (win true))
        (inRegion next goal inside terminal closed es _ (win false))
    have off : ¬ active x e := by
      intro on
      have eq := bound x (.inl hx) wX on
      subst e
      exact (ih _ (fork x hx).1 (wX true)).2 _ (fork x hx).2 (wX false)
    have rest := wX true
    rw [quiet x e off true] at rest
    obtain ⟨a,b⟩ := ih x hx rest
    refine ⟨?_,?_⟩
    · intro f hf
      rcases List.mem_cons.mp hf with eq|mem
      · exact eq.symm ▸ off
      · exact a f mem
    · intro y hy win
      have no : ¬ active y e := by
        intro on
        exact off ((bound y (.inr hy) win on).symm ▸ specialOn x hx)
      have bad := win true
      rw [quiet y e no true] at bad
      exact b y hy bad
end Free


-- The supplied local pattern on eight participants.
def slots := List.range 8
def quietFour (v xs : List Nat) :=
  xs.any fun i => xs.any fun j => decide (i < j) && !contact v (i,j) &&
    xs.any fun k => decide (j < k) && !contact v (i,k) && !contact v (j,k) &&
      xs.any fun l => decide (k < l) && !contact v (i,l) && !contact v (j,l) && !contact v (k,l)
def candidates (v : List Nat) :=
  slots.flatMap fun i => (slots.filter fun j =>
    i < j && contact v (i,j) &&
    (slots.all fun k => k == i || k == j || contact v (i,k) == contact v (j,k)) &&
    quietFour v (slots.filter fun k => contact v (i,k) && contact v (j,k))).map (i,·)
theorem pattern :
    candidates A = [S] ∧ candidates B = [] ∧ candidates C = [] ∧
    candidates (change A (1,4)) = [] ∧
    candidates (change A S) = [] ∧ candidates (change A (5,3)) = [] := by
  decide +kernel

-- Strong diamond on isomorphism classes implies unique terminal readout.
section Diamond
variable {X : Type} (r : X → X → Prop)
inductive Ends : X → X → Prop
  | done {x} (h : ∀ t, ¬ r x t) : Ends x x
  | more {x y z} (h : r x y) (s : Ends y z) : Ends x z
variable (diamond : ∀ x y z, r x y → r x z → y = z ∨ ∃ t, r y t ∧ r z t)
include diamond in
theorem strip {x y z : X} (path : Ends r x z) (edge : r x y) : Ends r y z := by
  induction path generalizing y with
  | done h => exact False.elim (h _ edge)
  | more h s ih =>
    rcases diamond _ _ _ h edge with eq|⟨t,a,b⟩
    · exact eq ▸ s
    · exact .more b (ih a)
include diamond in
theorem uniqueEnd {x y z : X} (a : Ends r x y) (b : Ends r x z) : y = z := by
  induction a with
  | done h =>
    cases b with
    | done => rfl
    | more e _ => exact False.elim (h _ e)
  | more h _ ih => exact ih (strip r diamond b h)
end Diamond

theorem largeLower {X Y Z U : Type} (obs : X → Y) (out : X → Z) (m : X → U)
    (witness : Fin 48 → X) (same : ∀ i j, obs (witness i) = obs (witness j))
    (apart : ∀ i j, out (witness i) = out (witness j) → i = j)
    (ok : ∃ d : {y // ∃ x, (obs x,m x) = y} → Z,
      ∀ x, d ⟨(obs x,m x),x,rfl⟩ = out x) :
    ∀ i j, m (witness i) = m (witness j) → i = j := by
  rw [Obelisk.recovery_iff_constant_on_fibres] at ok
  exact fun i j eq => apart i j (ok _ _ (Prod.ext (same i j) eq))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms scripts
#print axioms repeatB
#print axioms noOrder
#print axioms threeRequired
#print axioms threeSuffice
#print axioms bitSuffices
#print axioms returnCost
#print axioms braid
#print axioms structural
#print axioms futureMinimum
#print axioms futureTable
#print axioms conditional
#print axioms inRegion
#print axioms silentOnly
#print axioms pattern
#print axioms strip
#print axioms uniqueEnd
#print axioms largeLower
end GateOrder
