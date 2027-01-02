import Obelisk

/-!
Two anonymous fields, paired site roles and an unordered set of guarded
single writes. The permitted dispatch is computed by 'offers' alone.
The words below certify the executions. They never drive a guard.
-/
namespace Separate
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
  | x | n | t | u | w | d | e | p | q1 | r1 | y | N | T | U | W | D | E | P | J | R
  deriving DecidableEq, Repr
open Site
def flip : Site → Site
  | q1 => J | J => q1 | r1 => R | R => r1
  | x => y | n => N | t => T | u => U | w => W | d => D | e => E | p => P
  | y => x | N => n | T => t | U => u | W => w | D => d | E => e | P => p
def left : Site → Bool
  | x | n | t | w | d | p | U | E | J | r1 => true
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
structure Rule where
  gate : Act
  full : List Site
  empty : List Site
  deriving Repr
def occ (s : Face) (i : Site) := s i != 0
def ready (s : Site → Bool) (g : Rule) :=
  s g.gate.a && s g.gate.b && g.full.all s && g.empty.all (fun i => !s i)
def scope (g : Rule) := ([g.gate.dst,g.gate.a,g.gate.b] ++ g.full ++ g.empty).eraseDups
def rules : List Rule := [
  ⟨⟨d,n,u⟩,[],[d,p]⟩,
  ⟨⟨d,n,u⟩,[e,r1],[d]⟩,
  ⟨⟨d,n,u⟩,[d,p],[e]⟩,
  ⟨⟨e,n,u⟩,[p],[e,d,r1]⟩,
  ⟨⟨e,n,u⟩,[d],[e,p]⟩,
  ⟨⟨e,n,u⟩,[e,d,p],[x]⟩,
  ⟨⟨n,t,y⟩,[],[n,x]⟩,
  ⟨⟨n,x,y⟩,[],[n,p,N,P]⟩,
  ⟨⟨n,x,y⟩,[d,q1],[n]⟩,
  ⟨⟨n,x,y⟩,[n,r1],[u,w]⟩,
  ⟨⟨n,x,y⟩,[n,d],[u,q1]⟩,
  ⟨⟨p,t,y⟩,[x],[p]⟩,
  ⟨⟨p,x,u⟩,[],[p]⟩,
  ⟨⟨q1,d,e⟩,[],[q1,n]⟩,
  ⟨⟨q1,x,y⟩,[t],[q1,w]⟩,
  ⟨⟨r1,p,q1⟩,[e],[r1,d]⟩,
  ⟨⟨r1,p,q1⟩,[t],[r1]⟩,
  ⟨⟨t,n,y⟩,[],[t,x,u]⟩,
  ⟨⟨t,n,y⟩,[t,x,w,q1],[]⟩,
  ⟨⟨t,w,y⟩,[],[t,x]⟩,
  ⟨⟨t,w,y⟩,[t,x],[n]⟩,
  ⟨⟨u,n,y⟩,[],[u,x,t]⟩,
  ⟨⟨u,n,y⟩,[d,q1],[u]⟩,
  ⟨⟨u,n,y⟩,[u,x],[d]⟩,
  ⟨⟨u,n,y⟩,[u,p],[q1]⟩,
  ⟨⟨w,t,y⟩,[],[w,x]⟩,
  ⟨⟨w,t,y⟩,[],[w,n]⟩,
  ⟨⟨w,t,y⟩,[w,p],[q1]⟩,
  ⟨⟨w,x,y⟩,[w,n],[t]⟩,
  ⟨⟨x,n,e⟩,[],[x,p]⟩,
  ⟨⟨x,n,y⟩,[r1],[x,d,e]⟩,
  ⟨⟨x,n,y⟩,[x],[t,u,p]⟩,
  ⟨⟨x,n,y⟩,[x,u,d,q1],[]⟩,
  ⟨⟨x,w,y⟩,[],[x,p]⟩,
  ⟨⟨x,w,y⟩,[x],[n,t]⟩]
def select (s : Site → Bool) := (rules.filter (ready s)).map Rule.gate
def enabled (s : Face) := select (occ s)
def offers (s : Face) := (enabled s,enabled (turn s))
theorem occupancyOnly : Reads occ offers := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b h
  exact Prod.ext (congrArg select h) (congrArg select (congrArg turn h))
theorem localRules :
    rules.length = 35 ∧ rules.all (fun r => safe r.gate && (scope r).length ≤ 6) = true := by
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
  ⟨⟨q1,x,y⟩,3⟩,⟨⟨r1,p,q1⟩,3⟩,⟨⟨n,x,y⟩,3⟩,⟨⟨w,t,y⟩,3⟩,
  ⟨⟨t,w,y⟩,1⟩,⟨⟨x,w,y⟩,1⟩,⟨⟨t,w,y⟩,1⟩,⟨⟨n,t,y⟩,3⟩,
  ⟨⟨x,n,y⟩,1⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨w,x,y⟩,3⟩,⟨⟨n,x,y⟩,3⟩]
def crossed : List Pulse := [
  ⟨⟨d,n,u⟩,2⟩,⟨⟨e,n,u⟩,2⟩,⟨⟨x,n,e⟩,1⟩,⟨⟨p,x,u⟩,1⟩,
  ⟨⟨u,n,y⟩,1⟩,⟨⟨n,x,y⟩,3⟩,⟨⟨q1,d,e⟩,2⟩,⟨⟨n,x,y⟩,3⟩,
  ⟨⟨u,n,y⟩,1⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨e,n,u⟩,2⟩,⟨⟨d,n,u⟩,2⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨r1,p,q1⟩,3⟩,⟨⟨d,n,u⟩,2⟩,⟨⟨e,n,u⟩,2⟩,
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
def valid (s : Face) (g : Act) (z : V) := cmd s g == z && z != 0
def check (s : Face) : List Pulse → Bool
  | [] => decide (offers s = ([],[]))
  | c::cs => decide (offers s = ([c.g],[])) && valid s c.g c.v &&
      check (pulse s c.g c.v) cs
theorem opening :
    offers start = ([first],[first]) ∧ valid start first 3 ∧
    offers born = ([retire],[]) ∧ valid born retire 1 ∧
    offers hole = ([same,other],[]) ∧ valid hole same 1 ∧ valid hole other 1 := by
  decide +kernel
theorem leftRun : check (cut same) aligned = true := by decide +kernel
theorem rightRun : check (cut other) crossed = true := by decide +kernel
