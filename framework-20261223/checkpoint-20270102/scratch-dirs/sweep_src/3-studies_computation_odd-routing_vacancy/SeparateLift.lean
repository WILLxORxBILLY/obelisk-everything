import Separate
namespace Separate
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
open ObeliskV6.Bridges.LiveRelay
open Site
set_option maxHeartbeats 4000000
set_option maxRecDepth 6000

-- The symbols 1 and 2 below only abbreviate the live values in a proof.
def ink (a b j : V) := if j = 0 then 0 else if j = 1 then a else if j = 2 then b else F a b
structure Colour (f : V → V) : Prop where
  z : f 0 = 0
  eq : ∀ a b, (f a == f b) = (a == b)
  plus : ∀ a b, xor (f a) (f b) = f (xor a b)
  meet : ∀ a b, F (f a) (f b) = f (F a b)
theorem palette (a b : V) (h : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) : Colour (ink a b) := by
  have z : ∀ i j : V, i ≠ 0 → j ≠ 0 → i ≠ j → ∀ l r : V,
      ((ink i j l == ink i j r) = (l == r)) ∧
      xor (ink i j l) (ink i j r) = ink i j (xor l r) ∧
      F (ink i j l) (ink i j r) = ink i j (F l r) := by decide +kernel
  specialize z a b h.1 h.2.1 h.2.2
  exact ⟨rfl,fun l r => (z l r).1,fun l r => (z l r).2.1,fun l r => (z l r).2.2⟩
variable {f : V → V}
theorem equiv (c : Colour f) (s : Face) : offers (f ∘ s) = offers s := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp occupancyOnly
  funext i
  have a := c.eq (s i) 0
  rw [c.z] at a
  exact congrArg Bool.not a

-- A uniqueness claim about what is enabled, including the reflected rules.
-- No pulse in a witness list is passed to 'offers'.
def Forced (k : Law) (f : V → V) (s : Board) : List Pulse → Prop
  | [] => offers (view s) = ([],[])
  | q::qs => offers (view s) = ([q.g],[]) ∧
      cmd (view s) q.g = f q.v ∧ Forced k f (fire k s q.g) qs
def run (k : Law) (s : Board) : List Pulse → Board
  | [] => s
  | q::qs => run k (fire k s q.g) qs
def writes (i : Site) : List Pulse → List V
  | [] => []
  | q::qs => if i = q.g.dst then q.v :: writes i qs else writes i qs
def execute (k : Law) (f : V → V) (z : X) (vs : List V) :=
  vs.foldl (fun b v => k.add b (f v)) z
variable (k : Law)
theorem stepView (c : Colour f) (s : Board) (v : Face) (g : Act) (a : V)
    (h : view s = f ∘ v) (z : cmd v g = a) :
    cmd (view s) g = f a ∧ view (fire k s g) = f ∘ pulse v g a := by
  have j : cmd (view s) g = f a := by rw [h,← z]; exact c.meet _ _
  refine ⟨j,?_⟩
  have hv (i : Site) : (s i).1 = f (v i) := congrFun h i
  funext i
  by_cases hi : i = g.dst
  · simp only [hi,view,fire,set,ite_true,Function.comp_apply,pulse,k.showAdd,hv,
      j,c.plus]
  · simp only [view,fire,set,hi,ite_false,Function.comp_apply,pulse,hv]
theorem follow (c : Colour f) (v : Face) (s : Board) (vs : List Pulse)
    (h : view s = f ∘ v) (pass : check v vs = true) :
    Forced k f s vs ∧ ∀ i, run k s vs i = execute k f (s i) (writes i vs) := by
  induction vs generalizing v s with
  | nil =>
    simp only [check,decide_eq_true_eq] at pass
    exact ⟨by rw [Forced,h,equiv c v]; exact pass,fun _ => rfl⟩
  | cons q qs ih =>
    simp only [check,valid,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at pass
    obtain ⟨a,b⟩ := stepView k c s v q.g q.v h pass.1.2.1
    obtain ⟨forced,done⟩ := ih _ _ b pass.2
    refine ⟨?_,?_⟩
    · rw [Forced]
      exact ⟨by rw [h,equiv c v]; exact pass.1.1,
        a,forced⟩
    · intro i
      rw [run,done,writes]
      by_cases hi : i = q.g.dst <;> simp [fire,set,hi,a,execute]

def fork (b : Bool) := if b then other else same
def route (b : Bool) := if b then crossed else aligned
def allWrites (b : Bool) : List Pulse :=
  [⟨first,3⟩,⟨retire,1⟩,⟨fork b,1⟩] ++ route b
def readyAt (s : Board) (b : Bool) := fire k (fire k (fire k s first) retire) (fork b)

-- All offers are specified at each choice and thereafter on the real board.
theorem dispatch (c : Colour f) (s : Board) (h : view s = f ∘ start) (b : Bool) :
    offers (view s) = ([first],[first]) ∧
    offers (view (fire k s first)) = ([retire],[]) ∧
    offers (view (fire k (fire k s first) retire)) = ([same,other],[]) ∧
    Forced k f (readyAt k s b) (route b) ∧
    ∀ i, run k s (allWrites b) i = execute k f (s i) (writes i (allWrites b)) := by
  have m1 : cmd start first = 3 := by decide
  have m2 : cmd born retire = 1 := by decide
  have m3 : cmd hole (fork b) = 1 := by cases b <;> decide
  have ok : check (cut (fork b)) (route b) = true := by
    cases b
    · exact leftRun
    · exact rightRun
  obtain ⟨a1,h1⟩ := stepView k c s start first 3 h m1
  change view (fire k s first) = f ∘ born at h1
  obtain ⟨a2,h2⟩ := stepView k c _ born retire 1 h1 m2
  change view (fire k (fire k s first) retire) = f ∘ hole at h2
  obtain ⟨a3,h3⟩ := stepView k c _ hole (fork b) 1 h2 m3
  obtain ⟨forced,done⟩ := follow k c (cut (fork b)) _ _ h3 ok
  refine ⟨?_,?_,?_,forced,?_⟩
  · rw [h,equiv c start]; exact opening.1
  · rw [h1,equiv c born]; exact opening.2.2.1
  · rw [h2,equiv c hole]; exact opening.2.2.2.2.1
  · intro i
    change run k (readyAt k s b) (route b) i =
      execute k f (s i) (writes i (⟨first,3⟩ :: ⟨retire,1⟩ :: ⟨fork b,1⟩ :: route b))
    unfold readyAt
    rw [done]
    have write (u : Board) (g : Act) (j : Site) :
        fire k u g j = if j = g.dst then k.add (u j) (cmd (view u) g) else u j := by by_cases e1 : j = g.dst <;> simp [fire,set,e1]
    simp only [write,a1,a2,a3,writes]
    split <;> split <;> split <;> rfl

def status (b : Bool) (i : Site) : List V :=
  match i with
  | x => [1,1,1,1]
  | n => [3,3,3,3]
  | t => if b then [] else [1,1,1,1]
  | w => if b then [] else [3,3,3,3]
  | u => if b then [1,1,1,1] else []
  | d | e => if b then [2,2,2,2] else []
  | p => if b then [1] else [3]
  | q1 => if b then [2] else [3]
  | r1 => [3]
  | _ => []
theorem accounting (b : Bool) (i : Site) : writes i (allWrites b) = status b i := by
  cases i <;> cases b <;> decide +kernel
theorem result (c : Colour f) (s : Board) (h : view s = f ∘ start) (b : Bool) :
    (∀ i, i ≠ p → i ≠ q1 → i ≠ r1 → run k s (allWrites b) i = s i) ∧
    view (run k s (allWrites b)) p = f (if b then 1 else 3) ∧
    view (run k s (allWrites b)) q1 = f (if b then 2 else 3) ∧
    view (run k s (allWrites b)) r1 = f 3 := by
  have act := (dispatch k c s h b).2.2.2.2
  refine ⟨?_,?_,?_,?_⟩
  · intro i hi hj hr
    rw [act,accounting]
    cases i <;> cases b <;> first | exact (hi rfl).elim | exact (hj rfl).elim | exact (hr rfl).elim | rfl | exact k.cancel _ _
  all_goals
    have hv (i : Site) : (s i).1 = f (start i) := congrFun h i
    unfold view
    rw [act,accounting]
    cases b <;> simp only [status,execute,List.foldl_cons,List.foldl_nil,
      k.showAdd,hv,c.plus,Bool.false_eq_true,ite_false,ite_true] <;> rfl
