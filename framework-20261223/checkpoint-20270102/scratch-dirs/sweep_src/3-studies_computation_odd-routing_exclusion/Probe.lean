import Obelisk
import SeparateLift
/-!
Use the preceding study's physical site, pulse and register types.
A new, unordered set of rules. The two competing retirements at the
second fork read only their three incident sites, all occupied.
-/
namespace Borrow
open Separate
open Separate.Site
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
open ObeliskV6.Bridges.LiveRelay
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000
set_option synthInstance.maxSize 4096

def dropN : Act := ⟨n,t,e⟩
def dropT : Act := ⟨t,n,e⟩
def contacts : List Rule := [
  ⟨⟨d,n,u⟩,[],[d,t,p]⟩,
  ⟨⟨d,n,u⟩,[],[d,t,e,r1]⟩,
  ⟨⟨d,n,u⟩,[d,e,q1],[]⟩,
  ⟨⟨e,n,u⟩,[],[e,p]⟩,
  ⟨⟨e,n,u⟩,[e,p],[d,r1]⟩,
  ⟨⟨e,n,u⟩,[r1],[e,x,t]⟩,
  ⟨⟨e,n,u⟩,[x,d],[e,t]⟩,
  ⟨⟨e,n,u⟩,[e,x],[d]⟩,
  ⟨⟨n,t,e⟩,[n],[]⟩,
  ⟨⟨n,x,e⟩,[n],[u,q1]⟩,
  ⟨⟨n,x,e⟩,[u],[n,t]⟩,
  ⟨⟨n,x,y⟩,[],[n,p,N,P]⟩,
  ⟨⟨n,x,y⟩,[d,q1],[n]⟩,
  ⟨⟨n,x,y⟩,[n,r1],[u,w]⟩,
  ⟨⟨p,t,y⟩,[w],[p]⟩,
  ⟨⟨p,x,u⟩,[],[p]⟩,
  ⟨⟨q1,d,e⟩,[],[q1,n]⟩,
  ⟨⟨q1,x,y⟩,[t],[q1,w]⟩,
  ⟨⟨r1,p,q1⟩,[t],[r1]⟩,
  ⟨⟨t,n,e⟩,[t],[]⟩,
  ⟨⟨t,n,y⟩,[],[t,x,u,d]⟩,
  ⟨⟨t,n,y⟩,[d],[t,x,e]⟩,
  ⟨⟨t,n,y⟩,[t,u,p],[d]⟩,
  ⟨⟨t,n,y⟩,[t,x,u],[]⟩,
  ⟨⟨t,w,y⟩,[],[t,u]⟩,
  ⟨⟨t,w,y⟩,[t,q1],[n]⟩,
  ⟨⟨u,n,e⟩,[u,p],[q1]⟩,
  ⟨⟨u,n,e⟩,[],[u,x]⟩,
  ⟨⟨u,n,y⟩,[t],[u,w]⟩,
  ⟨⟨u,n,y⟩,[u,x],[d,e]⟩,
  ⟨⟨w,t,y⟩,[],[w,x,n]⟩,
  ⟨⟨w,t,y⟩,[w,x],[q1]⟩,
  ⟨⟨w,t,y⟩,[w,n],[x]⟩,
  ⟨⟨w,x,y⟩,[t,r1],[w,n]⟩,
  ⟨⟨x,n,e⟩,[d],[x,p]⟩,
  ⟨⟨x,n,e⟩,[r1],[x]⟩,
  ⟨⟨x,n,y⟩,[x],[u,p]⟩,
  ⟨⟨x,n,y⟩,[x,q1],[r1]⟩,
  ⟨⟨x,n,y⟩,[x,t],[u]⟩,
  ⟨⟨x,n,y⟩,[d,r1],[x]⟩,
  ⟨⟨x,w,y⟩,[p],[x,n]⟩]
def localMenu (s : Site → Bool) := (contacts.filter (ready s)).map Rule.gate
def menu (s : Face) := (localMenu (occ s),localMenu (occ (turn s)))
theorem bounded :
    contacts.length = 41 ∧ contacts.all (fun g => safe g.gate && (scope g).length ≤ 6) = true := by
  decide +kernel
theorem reflected (s : Face) : menu (turn s) = (menu s).swap := by simp [menu,twice]
theorem incident (s : Site → Bool) :
    ready s ⟨dropN,[n],[]⟩ = (s t && s e && s n) ∧
    ready s ⟨dropT,[t],[]⟩ = (s n && s e && s t) := by
  simp [ready,dropN,dropT]
theorem vacancy : Reads occ menu := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b h
  exact Prod.ext (congrArg localMenu h) (congrArg localMenu (congrArg turn h))

-- These certificates are never read by the rules. The expected menus
-- include both possible first receivers and both possible retirements.
def path (across : Bool) : List Pulse := if across then [
  ⟨⟨n,x,y⟩,3⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨u,n,y⟩,1⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨t,n,e⟩,1⟩,⟨⟨d,n,u⟩,2⟩,⟨⟨x,n,e⟩,1⟩,
  ⟨⟨p,x,u⟩,1⟩,⟨⟨u,n,e⟩,1⟩,⟨⟨n,x,e⟩,3⟩,⟨⟨q1,d,e⟩,2⟩,
  ⟨⟨n,x,y⟩,3⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨u,n,e⟩,1⟩,⟨⟨d,n,u⟩,2⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨d,n,u⟩,2⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨r1,p,q1⟩,3⟩,
  ⟨⟨x,n,y⟩,1⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨e,n,u⟩,2⟩,⟨⟨d,n,u⟩,2⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨u,n,y⟩,1⟩,⟨⟨n,x,y⟩,3⟩] else [
  ⟨⟨n,x,y⟩,3⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨u,n,y⟩,1⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨n,t,e⟩,3⟩,⟨⟨w,t,y⟩,3⟩,⟨⟨p,t,y⟩,3⟩,
  ⟨⟨x,w,y⟩,1⟩,⟨⟨w,t,y⟩,3⟩,⟨⟨q1,x,y⟩,3⟩,⟨⟨r1,p,q1⟩,3⟩,
  ⟨⟨w,x,y⟩,3⟩,⟨⟨t,w,y⟩,1⟩,⟨⟨n,x,e⟩,3⟩,⟨⟨e,n,u⟩,2⟩,
  ⟨⟨u,n,y⟩,1⟩,⟨⟨t,w,y⟩,1⟩,⟨⟨x,n,y⟩,1⟩,⟨⟨w,t,y⟩,3⟩,
  ⟨⟨u,n,y⟩,1⟩,⟨⟨t,n,y⟩,1⟩,⟨⟨e,n,u⟩,2⟩,⟨⟨x,n,e⟩,1⟩,
  ⟨⟨e,n,u⟩,2⟩,⟨⟨u,n,y⟩,1⟩,⟨⟨n,x,y⟩,3⟩]
def expect (i : Nat) (g : Act) : List Act × List Act :=
  if i = 0 then ([first],[first])
  else if i = 5 then ([dropN,dropT],[])
  else ([g],[])
def verify (s : Face) (i : Nat) : List Pulse → Bool
  | [] => decide (menu s = ([],[]))
  | c::cs => decide (menu s = expect i c.g) && (expect i c.g).1.contains c.g &&
      valid s c.g c.v && verify (pulse s c.g c.v) (i+1) cs
theorem checked (b : Bool) : (path b).length = 27 ∧ verify start 0 (path b) := by
  cases b <;> decide +kernel
variable {f : V → V}
theorem transport (c : Colour f) (s : Face) : menu (f ∘ s) = menu s := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp vacancy
  funext i
  have a := c.eq (s i) 0
  rw [c.z] at a
  exact congrArg Bool.not a
def Correct (k : Law) (f : V → V) (s : Board) (i : Nat) : List Pulse → Prop
  | [] => menu (view s) = ([],[])
  | q::qs => menu (view s) = expect i q.g ∧ (expect i q.g).1.contains q.g ∧
      cmd (view s) q.g = f q.v ∧ Correct k f (fire k s q.g) (i+1) qs
variable (k : Law)
theorem liftRun (c : Colour f) (v : Face) (s : Board) (i : Nat) (vs : List Pulse)
    (h : view s = f ∘ v) (pass : verify v i vs = true) :
    Correct k f s i vs ∧ ∀ j, run k s vs j = execute k f (s j) (writes j vs) := by
  induction vs generalizing i v s with
  | nil =>
    simp only [verify,decide_eq_true_eq] at pass
    exact ⟨by rw [Correct,h,transport c v]; exact pass,fun _ => rfl⟩
  | cons q qs ih =>
    simp only [verify,valid,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at pass
    obtain ⟨a,b⟩ := stepView k c s v q.g q.v h pass.1.2.1
    obtain ⟨forced,done⟩ := ih _ _ _ b pass.2
    refine ⟨?_,?_⟩
    · rw [Correct]
      exact ⟨by rw [h,transport c v]; exact pass.1.1.1,pass.1.1.2,a,forced⟩
    · intro j
      rw [run,done,writes]
      by_cases hi : j = q.g.dst <;> simp [fire,Separate.set,hi,a,execute]
def ledger (b : Bool) (i : Site) :=
  match i with
  | t | u => [1,1,1,1]
  | e => [2,2,2,2]
  | _ => status b i
theorem counts (b : Bool) (i : Site) : writes i (path b) = ledger b i := by
  cases i <;> cases b <;> decide +kernel
theorem restore (c : Colour f) (s : Board) (h : view s = f ∘ start) (b : Bool) :
    (∀ i, i ≠ p → i ≠ q1 → i ≠ r1 → run k s (path b) i = s i) ∧
    view (run k s (path b)) p = f (if b then 1 else 3) ∧
    view (run k s (path b)) q1 = f (if b then 2 else 3) ∧
    view (run k s (path b)) r1 = f 3 := by
  have act := (liftRun k c start s 0 (path b) h (checked b).2).2
  refine ⟨?_,?_,?_,?_⟩
  · intro i hi hj hr
    rw [act,counts]
    cases i <;> cases b <;> first | exact (hi rfl).elim | exact (hj rfl).elim | exact (hr rfl).elim | rfl | exact k.cancel _ _
  all_goals
    have hv (i : Site) : (s i).1 = f (start i) := congrFun h i
    unfold view
    rw [act,counts]
    cases b <;> simp only [ledger,status,execute,List.foldl_cons,List.foldl_nil,
      k.showAdd,hv,c.plus,Bool.false_eq_true,ite_false,ite_true] <;> rfl

def pair (l r : V) (z : List Bool) :=
  z.foldl (fun a i => LegalParity.hand a.1 a.2 i) (l,r)
def comparePair (a b : V × V) := (F a.1 b.2,F b.1 a.2)
def terminals (a b : V) (across : Bool) :=
  let l := pair a b (if across then [true,false,false,true] else [true,true])
  let m := pair a b (if across then [true,false,true] else [true,true,true,true])
  comparePair l m
def verdict (s : Board) := view s p == view s q1
theorem experiment (k : Law) (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b)
    (s : Board) (startOK : view s = ink a b ∘ start) (across : Bool) :
    let endState := run k s (path across)
    Correct k (ink a b) s 0 (path across) ∧
    (view endState p,view endState q1) = terminals a b across ∧
    view endState r1 = F (view endState p) (view endState q1) ∧
    verdict endState = !across ∧
    (∀ i, i ≠ p → i ≠ q1 → i ≠ r1 → endState i = s i) := by
  obtain ⟨clean,p1,p2,p3⟩ := restore k (palette _ _ ok) s startOK across
  have g : ∀ i j : V, i ≠ 0 → j ≠ 0 → i ≠ j → ∀ z : Bool,
      let a1 := ink i j (if z then 1 else 3)
      let b1 := ink i j (if z then 2 else 3)
      (a1,b1) = terminals i j z ∧ ink i j 3 = F a1 b1 ∧ (a1 == b1) = !z := by
    decide +kernel
  have g0 := g a b ok.1 ok.2.1 ok.2.2 across
  refine ⟨(liftRun k (palette _ _ ok) start s 0 _ startOK (checked across).2).1,?_,?_,?_,clean⟩
  · rw [p1,p2]; exact g0.1
  · rw [p1,p2,p3]; exact g0.2.1
  · rw [verdict,p1,p2]; exact g0.2.2

