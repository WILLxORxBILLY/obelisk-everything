import FeedLast

/-! Both branches are the original handoffs. In a fixed preparation one slot's own replacement event resolves the endpoint ambiguity. The alternating orientation can be obtained from the local log. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

def component (side : Bool) (p : Key × Key) := if side then p.2 else p.1

def changed (side : Bool) (v w : Key × Key) :=
  decide (component side v ≠ component side w)

theorem own : ∀ side i b t, changed side (pair i b) (write i b t) = (side == t) := by
  decide

def slotChange (side b : Bool) (h : Hist s) (t : Bool) :=
  changed side (live b h) (live b (advance b t h))

theorem physical_change (side b : Bool) (h : Hist s) (t : Bool) :
    slotChange side b h t = (side == t) := by
  unfold slotChange
  rw [(advance_ok b t h).1]
  exact own _ _ _ _

def stepSpan (b t : Bool) (h : Hist s) : Span :=
  ⟨h.path.tail,h.last,answer h.last (color b h.path) t,
    (options _ _ _).mp ⟨t,rfl⟩⟩

theorem here (b t : Bool) (h : Hist s) : middle (stepSpan b t h) = h.path := by
  rcases h with ⟨_,_,e⟩
  cases e <;> rfl

theorem there (b t : Bool) (h : Hist s) :
    finish (stepSpan b t h) = (advance b t h).path := by
  rw [finish,here]; rfl

theorem in_place (c : form o f i a b) {r t : Span}
    (e : trace f r = trace f t) (v : Bool)
    (l : r.last = pick r.first v) (d : t.last = pick t.first v) :
    output o (finish r) = output o (finish t) := by
  have m : output o (middle r) = output o (middle t) := criterion.mp (interior c) _ _ e
  have same := (c _ _).mp (congrArg Prod.fst e : f r.start = f t.start)
  rw [before o r.first r.start,before o t.first t.start] at same
  change code i a b (move (!o) r.first (output o (middle r))) =
    code i a b (move (!o) t.first (output o (middle t))) at same
  rw [m] at same
  have endEq := (c _ _).mp (congrArg (fun z => z.2.2) e : f (finish r) = f (finish t))
  unfold finish at endEq ⊢
  rw [apply_letter,apply_letter,m] at endEq ⊢
  by_cases u : r.last = t.last
  · rw [u]
  have n : r.first ≠ t.first := fun p => u (l.trans ((congrArg (fun x => pick x v) p).trans d.symm))
  obtain ⟨g,h⟩ := diverge _ _ _ _ _ _ _ n same
  obtain ⟨x,y⟩ := diverge _ _ _ _ _ _ _ u endEq
  rw [l] at x
  rw [d] at y
  exact False.elim ((by decide : ∀ i p q v, p ≠ q → p ≠ i → q ≠ i → pick p v ≠ i →
    pick q v ≠ i → False) i r.first t.first v n g h x y)

/-- An optional bounded observer. Retain the last three own depths, the
alternating color of the input and whether the local slot changed. -/
def localView (s : Key) (f : Depth) (side start : Bool) (u : Hist s × Bool) :=
  (trace f (stepSpan start u.2 u.1),color start u.1.path,slotChange side start u.1 u.2)

def extended (start : Bool) (u : Hist s × Bool) := (advance start u.2 u.1).path

theorem at_end (c : form o f i a b) (s : Key) (side start : Bool) :
    Recovers (localView s f side start) (fun u => output o (extended start u)) := by
  apply criterion.mpr
  rintro ⟨u,t⟩ ⟨v,l⟩ e
  obtain ⟨r,q,z⟩ := (show trace f (stepSpan start t u) = trace f (stepSpan start l v) ∧
      color start u.path = color start v.path ∧
      slotChange side start u t = slotChange side start v l from by
        simpa only [localView,Prod.mk.injEq] using e)
  rw [physical_change,physical_change] at z
  have p : t = l := (by decide : ∀ s t l : Bool, (s == t) = (s == l) → t = l) _ _ _ z
  have h := in_place c r (color start u.path ^^ t) rfl (by rw [q,p]; rfl)
  rw [there,there] at h
  exact h

theorem parity_eq : ∀ u v : Path, u.length = v.length → parity u = parity v := by
  intro u; induction u with
  | nil => intro v h; cases v <;> simp_all
  | cons i u ih =>
    intro v h
    cases v with
    | nil => simp at h
    | cons j v => rw [parity,parity,ih v (Nat.succ.inj h)]

def readLocal (f : Depth) (side start : Bool) (u : Hist s × Bool) :=
  (localLog f (extended start u), slotChange side start u.1 u.2)

theorem no_color_input (c : form o f i a b) (s : Key) (side start : Bool) :
    Recovers (readLocal (s := s) f side start) (fun u => output o (extended start u)) := by
  apply criterion.mpr
  intro u v e
  apply criterion.mp (at_end c s side start)
  have l : localLog f (extended start u) = localLog f (extended start v) := congrArg Prod.fst e
  have len := congrArg List.length l
  rw [log_length,log_length] at len
  have p := parity_eq u.1.path v.1.path (Nat.succ.inj (Nat.succ.inj len))
  have col : color start u.1.path = color start v.1.path := by unfold color; rw [p]
  have same : slotChange side start u.1 u.2 = slotChange side start v.1 v.2 := congrArg Prod.snd e
  refine Prod.ext (logged ?_) (Prod.ext col same)
  rw [there,there]; exact l

#print axioms own
#print axioms physical_change
#print axioms here
#print axioms there
#print axioms in_place
#print axioms at_end
#print axioms parity_eq
#print axioms no_color_input
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
