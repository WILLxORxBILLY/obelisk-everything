import FeedWindow

/-! Classify every signal of the final label, even when the entire local depth log is available. The collision uses two legal handoffs from the very same preparation. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

/- There is no assumption that a reachable transport can simply be inserted
after a handoff. Prepare it by legal replacements with any first and last labels. -/
open Return in
theorem prepare (s i : Key) (o : Bool) (x : E) :
    ∃ w, Goes s i w ∧ output o w = x := by
  obtain ⟨reuse,_,_⟩ := same_machine ((0,0) : Point)
  obtain ⟨w,c,d,_⟩ := pad (abc reuse).cancel (0,0) s (rep x) i
  rw [eval_same,eval_same] at d
  have e := (Joint.same example16 realized (0,0) w (rep x)).mp d
  exact ⟨w,c,(congrArg (project o) e).trans (represented o x)⟩

def localLog (f : Depth) : Path → List Rat
  | [] => [f []]
  | i::w => f (i::w) :: localLog f w

def record (f : Depth) (m : Key → Y) (h : Hist s) :=
  (localLog f h.path,m h.last)

def determines (s : Key) (o : Bool) (f : Depth) (m : Key → Y) :=
  Recovers (record (s := s) f m) (fun h => output o h.path)

theorem indistinguishable (c : form o f i a b) (s : Key) :
    ∃ u, Goes s i u ∧ f ((i+1)::u) = f ((i+2)::u) ∧
      output o ((i+1)::u) ≠ output o ((i+2)::u) := by
  obtain ⟨x,h⟩ := fork i a b o
  obtain ⟨u,p,e⟩ := prepare s i o x
  refine ⟨u,p,(c _ _).mpr ?_,fun same => ?_⟩
  · rwa [apply_letter,apply_letter,e]
  · rw [apply_letter,apply_letter] at same
    exact (by decide : ∀ i : Key, i+1 ≠ i+2) i (inject _ _ _ _ same)

theorem necessary (c : form o f i a b) {m : Key → Y} (d : determines s o f m) :
    separates i m := by
  obtain ⟨u,g,e,n⟩ := indistinguishable c s
  have h1 : i+1 ≠ i := (by decide : ∀ i : Key, i+1 ≠ i) _
  have h2 : i+2 ≠ i := (by decide : ∀ i : Key, i+2 ≠ i) _
  intro eq
  apply n
  apply criterion.mp d (⟨_,_,g.append _ h1⟩ : Hist s) (⟨_,_,g.append _ h2⟩ : Hist s)
  exact Prod.ext (by change localLog f ((i+1)::u) = localLog f ((i+2)::u)
                     rw [localLog,localLog,e]) eq

theorem shape (h : Hist s) : h.path = [s] ∨ ∃ z : Span, h.path = finish z ∧ h.last = z.last := by
  rcases h with ⟨i,w,t⟩
  cases t with
  | beginAt => exact .inl rfl
  | @append l w a i n =>
    have e : ∃ v, w = l::v := by cases a <;> exact ⟨_,rfl⟩
    obtain ⟨v,rfl⟩ := e
    exact .inr ⟨⟨v,l,i,n⟩,rfl,rfl⟩

theorem log_length (f : Depth) (w : Path) : (localLog f w).length = w.length + 1 := by
  induction w with
  | nil => rfl
  | cons i w h => simp only [localLog,List.length_cons,h]

theorem logged {z t : Span} (e : localLog f (finish z) = localLog f (finish t)) :
    trace f z = trace f t := by
  have point (w : Path) : (localLog f w).head? = some (f w) := by cases w <;> rfl
  have p := List.cons.inj e
  have q := List.cons.inj p.2
  have u := congrArg List.head? q.2
  change (localLog f z.start).head? = (localLog f t.start).head? at u
  rw [point,point] at u
  exact Prod.ext (Option.some.inj u) (Prod.ext q.1 p.1)

theorem suffice {m : Key → Y}
    (p : Recovers (notified f m) (fun z => output o (finish z))) :
    determines s o f m := by
  apply criterion.mpr
  intro h t e
  have l : localLog f h.path = localLog f t.path := congrArg Prod.fst e
  have a : m h.last = m t.last := congrArg Prod.snd e
  have r := congrArg List.length l
  rw [log_length,log_length] at r
  change output o h.path = output o t.path
  rcases shape h with b|⟨z,b,q⟩ <;> rcases shape t with d|⟨w,d,j⟩
  · rw [b,d]
  · simp [b,d,finish,middle] at r
  · simp [b,d,finish,middle] at r
  · rw [b,d] at l ⊢
    rw [q,j] at a
    exact criterion.mp p z w (Prod.ext (logged l) a)

theorem last_iff (c : form o f i a b) (s : Key) (m : Key → Y) :
    determines s o f m ↔ separates i m :=
  ⟨necessary c,fun d => suffice (endpoint c d)⟩

#print axioms prepare
#print axioms indistinguishable
#print axioms necessary
#print axioms shape
#print axioms log_length
#print axioms logged
#print axioms suffice
#print axioms last_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
