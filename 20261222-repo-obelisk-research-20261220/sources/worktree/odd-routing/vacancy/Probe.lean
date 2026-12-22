import Obelisk

/-!
Two anonymous fields, paired site roles and an unordered set of guarded
single writes. The permitted dispatch is computed by 'offers' alone.
The words below certify the executions. They never drive a guard.
-/
namespace Vacancy
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
open ObeliskV6.Bridges.LiveRelay
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000
set_option synthInstance.maxSize 4096

structure Law where
  add : X → V → X
  showAdd : ∀ q a, (add q a).1 = xor q.1 a
  cancel : ∀ q a, add (add (add (add q a) a) a) a = q

def rival : Law := ⟨Autonomous.put,Autonomous.vis,Autonomous.four⟩
def flat : Law where
  add q a := (xor q.1 a,q.2)
  showAdd := by intros; rfl
  cancel := by intro q; rcases q with ⟨a,b⟩; revert a b; decide

inductive Site where
  | x | n | t | u | w | d | e | p | y | N | T | U | W | D | E | P
  deriving DecidableEq, Repr
open Site
def flip : Site → Site
  | x => y | n => N | t => T | u => U | w => W | d => D | e => E | p => P
  | y => x | N => n | T => t | U => u | W => w | D => d | E => e | P => p
def left : Site → Bool
  | x | n | t | w | d | p | U | E => true
  | _ => false
theorem mirror : ∀ i, flip (flip i) = i ∧ left (flip i) = !left i := by intro i; cases i <;> decide
abbrev Board := Site → X
abbrev Face := Site → V
def view (s : Board) : Face := fun i => (s i).1
def turn {α : Type} (s : Site → α) (i : Site) := s (flip i)
theorem twice {α : Type} (s : Site → α) : turn (turn s) = s := by
  funext i
  simp only [turn,(mirror i).1]
structure Act where
  dst : Site
  a : Site
  b : Site
  deriving DecidableEq, Repr
def cmd (s : Face) (g : Act) : V := F (s g.a) (s g.b)
def set {α : Type} (s : Site → α) (i : Site) (z : α) : Site → α :=
  fun j => if j = i then z else s j
def fire (k : Law) (s : Board) (g : Act) :=
  set s g.dst (k.add (s g.dst) (cmd (view s) g))
def safe (g : Act) := g.dst != g.a && g.dst != g.b && left g.a != left g.b
inductive Test where
  | free | eq (b : Bool) (i j : Site)
  deriving Repr
structure Rule where
  gate : Act
  full : List Site
  empty : List Site
  test : Test
  deriving Repr
def occ (s : Face) (i : Site) := s i != 0
def ready (s : Site → Bool) (r : Rule) :=
  s r.gate.a && s r.gate.b && r.full.all s && r.empty.all (fun i => !s i)
def mode (s : Face) : Bool :=
  occ s p && (s p == s n || s p == s w || s p == F (s x) (s y))
def compareAt (s : Face) : Test → Bool
  | .free => true
  | .eq b i j => (s p == F (s i) (s j)) == b
def need (answer : Bool) : Test → Bool
  | .free => true
  | .eq b _ _ => answer == b
def scope (r : Rule) :=
  ([r.gate.dst, r.gate.a, r.gate.b] ++ r.full ++ r.empty ++
    match r.test with
    | .free => []
    | .eq _ i j => [p,i,j]).eraseDups
def rules : List Rule := [
  ⟨⟨d,n,u⟩,[],[d,p],.free⟩,
  ⟨⟨d,n,u⟩,[d,p],[e],.free⟩,
  ⟨⟨d,n,u⟩,[e,p],[d],.eq false n n⟩,
  ⟨⟨e,n,u⟩,[d],[e,p],.free⟩,
  ⟨⟨e,n,u⟩,[e,d,p],[x],.free⟩,
  ⟨⟨e,n,u⟩,[p],[e,d],.eq true n n⟩,
  ⟨⟨n,t,y⟩,[],[n,x],.free⟩,
  ⟨⟨n,x,y⟩,[],[n,p,N,P],.free⟩,
  ⟨⟨n,x,y⟩,[n,p],[u,w],.eq false n n⟩,
  ⟨⟨n,x,y⟩,[d,p],[n],.eq true x y⟩,
  ⟨⟨p,d,e⟩,[p,x],[n],.eq false x e⟩,
  ⟨⟨p,n,y⟩,[x,t],[p,w],.free⟩,
  ⟨⟨p,n,y⟩,[p,e],[d],.eq true n n⟩,
  ⟨⟨p,t,y⟩,[x,w],[p],.free⟩,
  ⟨⟨p,x,u⟩,[],[p],.free⟩,
  ⟨⟨p,x,y⟩,[p,t],[w],.eq true x y⟩,
  ⟨⟨t,n,y⟩,[],[t,x,u],.free⟩,
  ⟨⟨t,n,y⟩,[t,x,w,p],[],.eq false n n⟩,
  ⟨⟨t,w,y⟩,[t,x],[n],.free⟩,
  ⟨⟨t,w,y⟩,[],[t,x],.free⟩,
  ⟨⟨u,n,y⟩,[],[u,x,t],.free⟩,
  ⟨⟨u,n,y⟩,[u,x,d,p],[],.eq false n n⟩,
  ⟨⟨u,n,y⟩,[p],[u,t],.eq true n n⟩,
  ⟨⟨u,n,y⟩,[u,x],[d],.free⟩,
  ⟨⟨w,t,y⟩,[],[w,x],.free⟩,
  ⟨⟨w,t,y⟩,[w,p],[],.eq true w w⟩,
  ⟨⟨w,t,y⟩,[],[w,n],.free⟩,
  ⟨⟨w,x,y⟩,[w,n],[t],.free⟩,
  ⟨⟨x,n,e⟩,[],[x,p],.free⟩,
  ⟨⟨x,n,y⟩,[x],[t,u,p],.free⟩,
  ⟨⟨x,n,y⟩,[x,u,p],[],.eq true n n⟩,
  ⟨⟨x,n,y⟩,[p],[x,d,e],.eq false n n⟩,
  ⟨⟨x,w,y⟩,[],[x,p],.free⟩,
  ⟨⟨x,w,y⟩,[x],[n,t],.free⟩]
def enabled (s : Face) : List Act :=
  (rules.filter fun r => ready (occ s) r && compareAt s r.test).map Rule.gate
def offers (s : Face) := (enabled s,enabled (turn s))
def byBit (s : Site → Bool) (b : Bool) : List Act :=
  (rules.filter fun r => ready s r && need b r.test).map Rule.gate
def predict (s : Site → Bool) (b : Bool) := (byBit s b,byBit (turn s) b)
def bit (s : Face) := mode s || mode (turn s)
theorem localRules :
    rules.length = 34 ∧ rules.all (fun r => safe r.gate && (scope r).length ≤ 6) = true := by
  decide +kernel
theorem reflection (s : Face) : offers (turn s) = (offers s).swap := by
  simp [offers,twice]
theorem undo (k : Law) (g : Act) (h : safe g) (s : Board) :
    fire k (fire k (fire k (fire k s g) g) g) g = s := by
  simp [safe] at h
  have hold (v : Board) : cmd (view (fire k v g)) g = cmd (view v) g := by
    simp [cmd,view,fire,set,Ne.symm h.1.1,Ne.symm h.1.2]
  funext i
  by_cases hi : i = g.dst
  · have put (v : Board) : fire k v g g.dst = k.add (v g.dst) (cmd (view v) g) := by
      simp [fire,set]
    simp only [hi,put,hold,k.cancel]
  · simp [fire,set,hi]

structure Pulse where
  g : Act
  v : V
  deriving Repr
def aligned : List Pulse := [
  ⟨⟨w,t,y⟩,3⟩,⟨⟨x,w,y⟩,1⟩,⟨⟨p,t,y⟩,3⟩,⟨⟨w,t,y⟩,3⟩,
  ⟨⟨p,x,y⟩,3⟩,⟨⟨p,n,y⟩,1⟩,⟨⟨n,x,y⟩,3⟩,⟨⟨w,t,y⟩,3⟩,
  ⟨⟨t,w,y⟩,1⟩,⟨⟨x,w,y⟩,1⟩,⟨⟨t,w,y⟩,1⟩,⟨⟨n,t,y⟩,3⟩,
  ⟨⟨x,n,y⟩,1⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨w,x,y⟩,3⟩,⟨⟨n,x,y⟩,3⟩]
def crossed : List Pulse := [
  ⟨⟨d,n,u⟩,2⟩,⟨⟨e,n,u⟩,2⟩,⟨⟨x,n,e⟩,1⟩,⟨⟨p,x,u⟩,1⟩,
  ⟨⟨u,n,y⟩,1⟩,⟨⟨n,x,y⟩,3⟩,⟨⟨p,d,e⟩,2⟩,⟨⟨n,x,y⟩,3⟩,
  ⟨⟨u,n,y⟩,1⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨e,n,u⟩,2⟩,⟨⟨d,n,u⟩,2⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨p,n,y⟩,1⟩,⟨⟨d,n,u⟩,2⟩,⟨⟨e,n,u⟩,2⟩,
  ⟨⟨d,n,u⟩,2⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨u,n,y⟩,1⟩,⟨⟨n,x,y⟩,3⟩]
def start : Face := fun i => if i = x then 1 else if i = y then 2 else 0
def first : Act := ⟨n,x,y⟩
def retire : Act := ⟨x,n,y⟩
def same : Act := ⟨t,n,y⟩
def other : Act := ⟨u,n,y⟩
def pulse (s : Face) (g : Act) (z : V) := set s g.dst (xor (s g.dst) z)
def born := pulse start first 3
def hole := pulse born retire 1
def cut (a : Act) := pulse hole a 1
def explained (s : Face) : Bool := decide (offers s = predict (occ s) (bit s))
def valid (s : Face) (g : Act) (z : V) := explained s && cmd s g == z && z != 0
def check (s : Face) : List Pulse → Bool
  | [] => explained s && decide (offers s = ([],[]))
  | c::cs => decide (offers s = ([c.g],[])) && valid s c.g c.v &&
      check (pulse s c.g c.v) cs
theorem opening :
    offers start = ([first],[first]) ∧ valid start first 3 ∧
    offers born = ([retire],[]) ∧ valid born retire 1 ∧
    offers hole = ([same,other],[]) ∧ valid hole same 1 ∧ valid hole other 1 := by
  decide +kernel
theorem leftRun : check (cut same) aligned = true := by decide +kernel
theorem rightRun : check (cut other) crossed = true := by decide +kernel
