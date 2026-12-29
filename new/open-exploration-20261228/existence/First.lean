import Std

/- Four fixed slots carrying three pairwise positive values.
   A turn takes the remaining third value on a positive comparison. -/
namespace First
inductive Site | u | v | a | b deriving DecidableEq, Repr
inductive Val | x | y | z deriving DecidableEq, Repr
inductive Phase | start | second | third deriving DecidableEq, Repr
open Site Val Phase
abbrev Send := Site × Site
abbrev Choice := Bool × Bool
abbrev State := Site → Val

def next : Phase → Phase
  | start => second
  | second => third
  | third => start

def play (c : Choice) (p : Phase) : Send :=
  (match p with
   | start => if c.1 then b else a
   | second => if c.2 then u else v
   | third => if c.1 then a else b,
   if c.2 then v else u)

def init : State
  | u | v => z
  | a => x
  | b => y

def state (c : Choice) (p : Phase) (i : Site) : Val :=
  if i = (play c p).2 then
    match p with
    | start => z
    | second => if c.1 then x else y
    | third => if c.1 then y else x
  else init i

def exchange : Val → Val → Val
  | x,y | y,x => z
  | z,x | x,z => y
  | z,y | y,z => x
  | i,_ => i

def turn (s : State) (e : Send) (i : Site) : Val :=
  if i = e.2 then exchange (s e.1) (s e.2) else s i

def active (s : State) (e : Send) := s e.1 != s e.2
def opens (s : State) (e : Send) := [u,v,a,b].any fun j =>
  (s e.2 == s j) && (turn s e e.2 != turn s e j)

set_option synthInstance.maxSize 24000
set_option maxRecDepth 8000
set_option maxHeartbeats 1500000

theorem sites (P : Site → Prop) : (∀ i, P i) ↔ P u ∧ P v ∧ P a ∧ P b := by
  constructor
  · exact fun f => ⟨f _,f _,f _,f _⟩
  · rintro ⟨h1,h2,h3,h4⟩ i
    cases i <;> assumption

theorem phases (P : Phase → Prop) : (∀ i, P i) ↔ P start ∧ P second ∧ P third := by
  constructor
  · exact fun f => ⟨f _,f _,f _⟩
  · rintro ⟨h1,h2,h3⟩ i
    cases i <;> assumption

theorem base : ∀ c : Choice, ∀ i : Site, state c start i = init i := by
  simp only [Prod.forall,sites]
  decide

theorem step : ∀ c : Choice, ∀ p : Phase,
    active (state c p) (play c p) = true ∧
    opens (state c p) (play c p) = true ∧
    active (state c p) (play c (next p)) = false ∧
    ∀ i : Site, turn (state c p) (play c p) i = state c (next p) i := by
  simp only [Prod.forall,sites,phases]
  decide

theorem initial : ∀ e : Send, active init e = true → opens init e = true →
    [play (false,false) start, play (false,true) start,
     play (true,false) start, play (true,true) start].contains e = true := by
  simp only [Prod.forall,sites]
  decide

theorem only : ∀ c : Choice, ∀ p : Phase, ∀ e : Send,
    active (state c p) e = false →
    active (state c (next p)) e = true →
    opens (state c (next p)) e = true → e = play c (next p) := by
  simp only [Prod.forall,sites,phases]
  decide

-- Even at different dates two consecutive sends pin down the initial choice.
theorem decode : ∀ c d : Choice, ∀ p q : Phase,
    play c p = play d q → play c (next p) = play d (next q) → c = d := by
  simp only [Prod.forall,phases]
  decide

def time : Nat → Phase
  | 0 => start
  | n+1 => next (time n)

structure History (s : Nat → State) (e : Nat → Send) (c : Choice) : Prop where
  birth : s 0 = init
  first : e 0 = play c start
  pos : ∀ n, active (s n) (e n) = true
  newEdge : ∀ n, active (s n) (e (n+1)) = false
  write : ∀ n, s (n+1) = turn (s n) (e n)

-- The next newly positive comparison is evidence of an opening.
theorem History.opensNow {s e c} (h : History s e c) (n : Nat) :
    opens (s n) (e n) = true := by
  have hp := h.pos (n+1)
  rw [h.write] at hp
  have hf := h.newEdge n
  have all : ∀ i : Site, i ∈ [u,v,a,b] := by
    intro i
    cases i <;> simp
  let j := (e n).2
  let r := (e (n+1)).1
  let t := (e (n+1)).2
  change (turn (s n) (e n) r != turn (s n) (e n) t) = true at hp
  change (s n r != s n t) = false at hf
  unfold opens
  apply List.any_eq_true.mpr
  by_cases a : r = j
  · rw [a] at hf hp
    exact ⟨t,all _,by simp_all [j]⟩
  by_cases b : t = j
  · rw [b] at hf hp
    exact ⟨r,all _,by
      apply Bool.and_eq_true_iff.mpr
      constructor
      · have eq : s n r = s n j := by simpa using hf
        exact beq_iff_eq.mpr eq.symm
      · exact bne_iff_ne.mpr (Ne.symm (bne_iff_ne.mp hp))⟩
  simp only [j] at a b
  simp [turn,a,b,hf] at hp

theorem actual (c : Choice) :
    History (fun n => state c (time n)) (fun n => play c (time n)) c :=
  ⟨funext (base c),rfl,fun n => (step c (time n)).1,
    fun n => (step c (time n)).2.2.1,fun n => (funext (step c (time n)).2.2.2).symm⟩

theorem forced {s e c} (h : History s e c) (n : Nat) :
    s n = state c (time n) ∧ e n = play c (time n) := by
  induction n with
  | zero => exact ⟨h.birth.trans (funext (base c)).symm,h.first⟩
  | succ n ih =>
    have sn : s (n+1) = state c (next (time n)) := by
      rw [h.write,ih.1,ih.2]
      exact funext (step c (time n)).2.2.2
    refine ⟨sn,only c (time n) _ ?_ ?_ ?_⟩
    · rw [← ih.1]; exact h.newEdge n
    · rw [← sn]; exact h.pos (n+1)
    · rw [← sn]; exact h.opensNow (n+1)

theorem forever {s e c t f d} (h : History s e c) (k : History t f d) (n m : Nat)
    (one : e n = f m) (two : e (n+1) = f (m+1)) : c = d := by
  rw [(forced h n).2,(forced k m).2] at one
  rw [(forced h (n+1)).2,(forced k (m+1)).2] at two
  exact decode c d (time n) (time m) one two

#print axioms initial
#print axioms actual
#print axioms forever
end First
