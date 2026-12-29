import Obl

/-! A reversible, persistently positive exchange using the historical
Obl.Expr.meet. The sender is itself a changing pair on six sites. -/
namespace Obl.Expr.Port
set_option autoImplicit false
set_option maxHeartbeats 3000000

abbrev Point := Bool × Bool
abbrev X := Point × Bool
abbrev Y := Option Bool × Bool

inductive Site where
  | grid (p : Point)
  | endpt (h : Bool)
  deriving DecidableEq

/-- The six pairs within the four grid sites, and the pair of end sites. -/
inductive Contact where
  | ends
  | row (b : Bool)
  | col (b : Bool)
  | diag (b : Bool)
  deriving DecidableEq

def actor : Contact → Site → Bool
  | .ends, .endpt _ => true
  | .row b, .grid p => decide (p.1 = b)
  | .col b, .grid p => decide (p.2 = b)
  | .diag b, .grid p => decide ((p.1 ^^ p.2) = b)
  | _, _ => false

/-- Every sender state is one actual pair, not a pair plus a private register. -/
def item (x : X) : Site → Bool
  | .grid p => decide (p = x.1)
  | .endpt h => decide (h = x.2)

def mark (x : X) := item x (.endpt true)

def comparePair (x : X) (u : Site → Bool) :=
  u (.grid x.1) ^^ u (.endpt x.2)

/-- The two outgoing bits encode exactly the restricted comparison row. -/
def reply (p : Point) : Contact → Bool
  | .ends => true
  | .row b => decide (p.1 = b)
  | .col b => decide (p.2 = b)
  | .diag b => decide ((p.1 ^^ p.2) = b)

def act (x : X) (k : Contact) : X :=
  if reply x.1 k then
    match k with
    | .ends => (x.1,!x.2)
    | .row _ => ((x.1.1,!x.1.2),x.2)
    | .col _ => ((!x.1.1,x.1.2),x.2)
    | .diag _ => ((!x.1.1,!x.1.2),x.2)
  else x

def sender : Expr Point Contact := ⟨X,Prod.fst,act⟩

theorem honest (x : X) (k : Contact) :
    reply (sender.put x) k = comparePair x (actor k) := by
  cases k <;> simp [sender,reply,comparePair,actor] <;> rfl

theorem encoded (x : X) :
    sender.put x = (comparePair x (actor (.row true)),comparePair x (actor (.col true))) := by
  rcases x with ⟨⟨a,b⟩,h⟩
  cases a <;> cases b <;> rfl

theorem actual_turn (x : X) (k : Contact) (i : Site) :
    item (sender.take x k) i =
      (item x i ^^ (comparePair x (actor k) && actor k i)) := by
  rcases x with ⟨⟨a,b⟩,h⟩
  cases i with
  | grid p =>
    obtain ⟨u,v⟩ := p
    cases a <;> cases b <;> cases h <;> cases u <;> cases v <;>
      cases k <;> first | rfl | (rename_i t; cases t <;> rfl)
  | endpt u =>
    cases a <;> cases b <;> cases h <;> cases u <;>
      cases k <;> first | rfl | (rename_i t; cases t <;> rfl)

theorem sender_undo (x : X) (k : Contact) : sender.take (sender.take x k) k = x := by
  rcases x with ⟨⟨a,b⟩,h⟩
  cases a <;> cases b <;> cases h <;> cases k <;> first | rfl | (rename_i t; cases t <;> rfl)

def choose : Option Bool → Contact
  | none => .ends
  | some b => .row b

def swap (b : Bool) : Option Bool → Option Bool
  | none => some b
  | some r => if r = b then none else some r

/-- The first reply bit selects which row to exchange with the end pair.
The second accumulates by XOR in the receiver. -/
def receiver : Expr Contact Point where
  S := Y
  put y := choose y.1
  take y p := (swap p.1 y.1, y.2 ^^ p.2)

theorem receiver_undo (y : Y) (p : Point) : receiver.take (receiver.take y p) p = y := by
  obtain ⟨o,t⟩ := y
  obtain ⟨a,b⟩ := p
  cases a <;> cases b <;> cases t <;> cases o <;> first | rfl | (rename_i j; cases j <;> rfl)

def back (p : X × Y) : X × Y :=
  let o := swap p.1.1.1 p.2.1
  let x := act p.1 (choose o)
  (x,(o,p.2.2 ^^ x.1.2))

theorem reversible (p : X × Y) :
    back (meet sender receiver p) = p ∧ meet sender receiver (back p) = p := by
  rcases p with ⟨⟨⟨a,b⟩,h⟩,o,t⟩
  cases a <;> cases b <;> cases h <;> cases t <;> cases o <;>
    first | exact ⟨rfl,rfl⟩ | (rename_i j; cases j <;> exact ⟨rfl,rfl⟩)

theorem futures (p : Point) (a b : Bool) (t : List Contact) :
    sender.future (p,a) t = sender.future (p,b) t := by
  induction t generalizing p a b with
  | nil => rfl
  | cons k t ih =>
    change sender.future (act (p,a) k) t = sender.future (act (p,b) k) t
    unfold act
    cases h : reply p k <;> cases k <;> apply ih

/-- The original sovereignty theorem applies even to receivers with
arbitrary private memory and adaptively chosen contacts. -/
theorem sovereign (r : Expr Contact Point) (y : r.S) (p : Point) (a b : Bool) (n : Nat) :
    (meets sender r n ((p,a),y)).2 = (meets sender r n ((p,b),y)).2 :=
  inside_stays_inside sender sender r n _ _ y (futures p a b)

/-- Include the entire incoming port as well as all private receiver states. -/
def transcript (r : Expr Contact Point) (y : r.S) (x : X) (n : Nat) : r.S × Point :=
  let t := meets sender r n (x,y)
  (t.2, sender.put t.1)

theorem same_record (r : Expr Contact Point) (y : r.S) (p : Point) (a b : Bool) :
    transcript r y (p,a) = transcript r y (p,b) := by
  funext n
  apply Prod.ext
  · exact sovereign r y p a b n
  · induction n generalizing y p a b with
    | zero => rfl
    | succ n ih =>
      let k := r.put y
      change (transcript r (r.take y p) (act (p,a) k) n).2 =
        (transcript r (r.take y p) (act (p,b) k) n).2
      unfold act
      cases h : reply p k <;> cases k <;> apply ih

/-- Histories of equal length, both from the same actual edge. -/
def origin : X := ((false,false),false)
def past : Bool → List Contact
  | false => [.row false,.col true]
  | true => [.ends,.diag false]
def old (b : Bool) : X := sender.after origin (past b)

theorem histories (b : Bool) :
    (∃ i j, past b = [i,j] ∧ comparePair origin (actor i) = true ∧
      comparePair (act origin i) (actor j) = true) ∧
    old b = ((true,true),b) ∧ mark (old b) = b := by
  cases b
  · exact ⟨⟨.row false,.col true,rfl,rfl,rfl⟩,rfl,rfl⟩
  · exact ⟨⟨.ends,.diag false,rfl,rfl,rfl⟩,rfl,rfl⟩

theorem no_decoder (r : Expr Contact Point) (y : r.S) :
    ¬ ∃ d : (Nat → r.S × Point) → Bool, ∀ b, d (transcript r y (old b)) = mark (old b) := by
  intro h
  have h' := (recover_iff (fun b => transcript r y (old b)) (fun b => mark (old b))).mp h
  have k := h' false true (same_record _ _ (true,true) false true)
  cases k

def positive (p : X × Y) := comparePair p.1 (actor (receiver.put p.2)) = true

theorem step (p : X × Y) (h : positive p) :
    let t := meet sender receiver p
    positive t ∧ t.1 ≠ p.1 ∧ t.2 ≠ p.2 ∧ receiver.put t.2 ≠ receiver.put p.2 := by
  rcases p with ⟨⟨⟨a,b⟩,z⟩,o,t⟩
  cases a <;> cases b <;> cases z <;> cases t <;> cases o <;>
    first | (rename_i j; cases j) | skip
  all_goals simp_all [positive, meet, sender, receiver, comparePair, swap, choose, actor, act, reply]

theorem stays_positive (p : X × Y) (h : positive p) (n : Nat) :
    positive (meets sender receiver n p) := by
  induction n generalizing p with
  | zero => exact h
  | succ n ih => exact ih _ (step p h).1

def live (b : Bool) (n : Nat) : X × Y :=
  meets sender receiver n (old b,(none,false))

theorem forever (b : Bool) (n : Nat) :
    positive (live b n) ∧
    (meet sender receiver (live b n)).1 ≠ (live b n).1 ∧
    (meet sender receiver (live b n)).2 ≠ (live b n).2 ∧
    receiver.put (meet sender receiver (live b n)).2 ≠ receiver.put (live b n).2 := by
  have h : positive (live b n) := stays_positive _ (by cases b <;> rfl) n
  exact ⟨h,(step _ h).2⟩

/-- The hidden distinction survives in the current item at every time,
including when a different adaptive receiver is used. -/
theorem opposite (r : Expr Contact Point) (y : r.S) (p : Point)
    {a b : Bool} (ne : a ≠ b) (n : Nat) :
    mark (meets sender r n ((p,a),y)).1 ≠ mark (meets sender r n ((p,b),y)).1 := by
  induction n generalizing y p a b with
  | zero => cases a <;> cases b <;> first | exact ne | exact (ne rfl).elim
  | succ n ih =>
    let k := r.put y
    change mark (meets sender r n (act (p,a) k,r.take y p)).1 ≠
      mark (meets sender r n (act (p,b) k,r.take y p)).1
    unfold act
    cases h : reply p k <;> cases k <;> apply ih <;> simp [ne]

theorem no_current_decoder (r : Expr Contact Point) (y : r.S) (n : Nat) :
    ¬ ∃ d : (Nat → r.S × Point) → Bool,
      ∀ b, d (transcript r y (old b)) = mark (meets sender r n (old b,y)).1 := by
  rintro ⟨d,k⟩
  have p : transcript r y (old false) = transcript r y (old true) :=
    same_record r y (true,true) false true
  exact opposite r y (true,true) (a := false) (b := true) (by decide) n
    ((k false).symm.trans ((congrArg d p).trans (k true)))

/-- This additional contact straddles the two blocks of sites. -/
def bridge : Site → Bool
  | .grid p => decide (p = (false,false))
  | .endpt b => b

theorem named (b : Bool) : comparePair (old b) bridge = mark (old b) := by
  cases b <;> rfl

theorem outside : ∀ k, actor k ≠ bridge := by
  intro k eq
  have a := congrFun eq (.endpt true)
  have b := congrFun eq (.endpt false)
  cases k <;> solve | cases a | cases b

#print axioms honest
#print axioms encoded
#print axioms actual_turn
#print axioms sender_undo
#print axioms receiver_undo
#print axioms reversible
#print axioms futures
#print axioms sovereign
#print axioms same_record
#print axioms histories
#print axioms no_decoder
#print axioms step
#print axioms stays_positive
#print axioms forever
#print axioms opposite
#print axioms no_current_decoder
#print axioms named
#print axioms outside
end Obl.Expr.Port
