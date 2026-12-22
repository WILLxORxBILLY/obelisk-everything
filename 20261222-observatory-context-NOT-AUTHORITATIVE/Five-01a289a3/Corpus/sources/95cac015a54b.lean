import FeedOperations

/-! Two ways to resolve the open end of a handoff. Among Boolean tests of the last label the shared test is unique up to polarity. Each active slot also carries the actual choice by its own change. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

def marker (j l : Key) := sideBit j [l]

theorem marks (j l : Key) : marker j l = decide (j ≠ l) := by
  revert j l; decide

theorem forced_mark (n : i ≠ t) (p : i ≠ j) (q : t ≠ j) (m : Key → Bool) :
    separates i m ∧ separates t m ↔ m = marker j ∨ m = fun x => !(marker j x) := by
  have rel : ∀ (i t j : Key) (a b c : Bool), i ≠ t → i ≠ j → t ≠ j →
      let z := fun x : Key => if x = 0 then a else if x = 1 then b else c
      (separates i z ∧ separates t z ↔ ∀ x, z x = (z j ^^ marker j x)) := by
    unfold separates; decide +kernel
  have same : (fun x : Key => if x = 0 then m 0 else if x = 1 then m 1 else m 2) = m := by
    funext x
    rcases (by decide : ∀ x : Key, x = 0 ∨ x = 1 ∨ x = 2) x with rfl|rfl|rfl <;> rfl
  have e := rel i t j (m 0) (m 1) (m 2) n p q
  let z := fun x : Key => if x = 0 then m 0 else if x = 1 then m 1 else m 2
  change separates i z ∧ separates t z ↔ ∀ x, z x = (z j ^^ marker j x) at e
  change z = m at same
  rw [same] at e
  rw [e]
  constructor
  · intro h
    cases b : m j with
    | false => exact .inl (funext fun l => by simpa [b] using h l)
    | true => exact .inr (funext fun l => by simpa [b] using h l)
  · rintro (rfl|rfl) x <;> simp [marks]

theorem common_mark {c e : Bool}
    (n : i ≠ t) (p : i ≠ j) (q : t ≠ j)
    (L : form o f i a b) (R : form (!o) g t c e) (s : Key) (m : Key → Bool) :
    determines s o f m ∧ determines s (!o) g m ↔
      m = marker j ∨ m = fun x => !(marker j x) := by
  rw [last_iff L,last_iff R,forced_mark n p q]

/-- For either choice of slot and a fixed preparation, at some legal
history both choices of replacement give identical new depth. Even the
entire preceding word cannot determine which transport followed. -/
theorem dilemma (c : form o f i a b) (s : Key) (start : Bool) :
    ∃ h : Hist s,
      localLog f (extended start (h,false)) = localLog f (extended start (h,true)) ∧
      output o (extended start (h,false)) ≠ output o (extended start (h,true)) ∧
      ∀ side, slotChange side start h false ≠ slotChange side start h true := by
  obtain ⟨u,h,d,y⟩ := indistinguishable c s
  let p : Hist s := ⟨i,u,h⟩
  have test (b : Bool) : localLog f ((answer i b false)::u) = localLog f ((answer i b true)::u) ∧
      output o ((answer i b false)::u) ≠ output o ((answer i b true)::u) := by
    cases b
    · exact ⟨congrArg (fun x => x::localLog f u) d,y⟩
    · exact ⟨congrArg (fun x => x::localLog f u) d.symm,Ne.symm y⟩
  refine ⟨p,(test (color start u)).1,(test (color start u)).2,fun side => ?_⟩
  rw [physical_change,physical_change]
  cases side <;> decide

theorem slot_exact (c : form o f i a b) (s : Key) (side start : Bool) (m : Bool → Y) :
    Recovers (fun u : Hist s × Bool =>
        (localLog f (extended start u),m (slotChange side start u.1 u.2)))
      (fun u => output o (extended start u)) ↔ m false ≠ m true := by
  constructor
  · intro d e
    obtain ⟨h,l,n,_⟩ := dilemma c s start
    apply n
    apply criterion.mp d (h,false) (h,true)
    refine Prod.ext l ?_
    have eq (a b) : m a = m b := by cases a <;> cases b <;> first | rfl | exact e | exact e.symm
    exact eq _ _
  · intro d
    apply criterion.mpr
    intro u v e
    have inj (a b : Bool) (h : m a = m b) : a = b := by
      cases a <;> cases b <;> first | rfl | exact False.elim (d h) | exact False.elim (d h.symm)
    have same : localLog f (extended start u) = localLog f (extended start v) := congrArg Prod.fst e
    have t : m (slotChange side start u.1 u.2) = m (slotChange side start v.1 v.2) :=
      congrArg Prod.snd e
    exact criterion.mp (no_color_input c s side start) _ _ (Prod.ext same (inj _ _ t))

#print axioms marks
#print axioms forced_mark
#print axioms common_mark
#print axioms dilemma
#print axioms slot_exact
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
