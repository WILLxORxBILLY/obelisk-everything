import Descent

/- Histories here are newest-first. Pop emits the most recent actor, with a separate
   root reply. No direction choice, clock or earlier actor enters its argument. -/
namespace Derive
variable {A X R : Type} (hist : X → List A) (pop : X → Option (A × X))

def prior (x : X) : Option (A × List A) :=
  match hist x with
  | [] => none
  | a::xs => some (a,xs)

def faithful :=
  ∀ x, (pop x).map (fun p => (p.1,hist p.2)) = prior hist x

def reflected (code : X → R) (x : X) := (pop x).map (fun p => (p.1,code p.2))

def usable (code : X → R) :=
  ∀ x y, code x = code y → reflected pop code x = reflected pop code y

-- A stationary E is still a cons cell. Refusal to pop at root is a different answer.
theorem popRequires (ok : faithful hist pop) (code : X → R) (stable : usable pop code) :
    ∀ x y, code x = code y → hist x = hist y := by
  have same : ∀ (xs : List A) x y, hist x = xs → code x = code y → hist y = xs := by
    intro xs
    induction xs with
    | nil =>
      intro x y hx eq
      have fx := ok x
      have fy := ok y
      have h := stable x y eq
      cases py : hist y with
      | nil => rfl
      | cons a ys =>
        cases e : pop x <;> cases f : pop y <;>
          simp [prior,hx,py,e,f,reflected] at fx fy h
    | cons a xs ih =>
      intro x y hx eq
      have fx := ok x
      have fy := ok y
      have h := stable x y eq
      cases py : hist y with
      | nil =>
        cases e : pop x <;> cases f : pop y <;>
          simp [prior,hx,py,e,f,reflected] at fx fy h
      | cons b ys =>
        cases e : pop x <;> cases f : pop y <;>
          simp [prior,hx,py,e,f,reflected] at fx fy h
        have labels := fy.1.symm.trans (h.1.symm.trans fx.1)
        have tails := fy.2.symm.trans (ih _ _ fx.2 h.2)
        rw [labels,tails]
  exact fun x y h => (same _ x y rfl h).symm

-- One row per prefix. Any encoding separating those prefixes gives a table.
variable [DecidableEq R] (code : X → R) (bank : List X)

def back (r : R) : Option (A × R) :=
  (bank.find? (fun x => decide (code x = r))).bind (reflected pop code)

theorem popIff (ok : faithful hist pop) (one : ∀ x y, hist x = hist y → x = y)
    (all : ∀ x, x ∈ bank) :
    (∀ x, back pop code bank (code x) = reflected pop code x) ↔
    ∀ x y, code x = code y → x = y := by
  constructor
  · intro compiled x y h
    have stable : usable pop code := by
      intro u v q
      rw [← compiled u,q,compiled v]
    exact one x y (popRequires hist pop ok code stable x y h)
  · intro inj x
    unfold back
    cases e : bank.find? (fun y => decide (code y = code x)) with
    | none => exact False.elim ((List.find?_eq_none.mp e) x (all x) (by simp))
    | some y =>
      have eq := inj y x (by simpa using List.find?_some e)
      subst y
      rfl

end Derive
#print axioms Derive.popRequires
#print axioms Derive.popIff

/- The late-noise cut is a different problem. Tags must already be assigned
   when a pin pattern arrives. One common possible pattern creates a conflict. -/
namespace Derive
variable {X R D P : Type} (can : X → P → Bool) (need : X → D)
  [DecidableEq R] (tag : X → R) (bank : List X)

def repair (r : R) (p : P) : Option D :=
  (bank.find? (fun x => decide (tag x = r) && can x p)).map need

def conflict (x y : X) :=
  need x ≠ need y ∧ ∃ p, can x p = true ∧ can y p = true

theorem repairIff (all : ∀ x, x ∈ bank) :
    (∀ x p, can x p = true → repair can need tag bank (tag x) p = some (need x)) ↔
    ∀ x y, conflict can need x y → tag x ≠ tag y := by
  constructor
  · rintro h x y ⟨diff,p,cx,cy⟩ eq
    have b := h x p cx
    rw [eq,h y p cy] at b
    exact diff (Option.some.inj b).symm
  · intro h x p cx
    unfold repair
    cases e : bank.find? (fun y => decide (tag y = tag x) && can y p) with
    | none => exact False.elim ((List.find?_eq_none.mp e) x (all x) (by simp [cx]))
    | some y =>
      have both := List.find?_some e
      simp at both
      have same : need y = need x := by
        apply Classical.byContradiction
        exact fun diff => h y x ⟨diff,p,both.2,cx⟩ both.1
      exact congrArg some same

-- This lower bound works for any decoder, including one that ignores case order.
theorem conflictPrice {m : Nat} (store : X → Fin m) (read : Fin m → P → D)
    (ok : ∀ x p, can x p = true → read (store x) p = need x)
    (xs : List X) (clique : xs.Pairwise (conflict can need)) :
    xs.length ≤ m := by
  have uniq : (xs.map store).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    apply List.Pairwise.imp _ clique
    rintro a b ⟨diff,p,pa,pb⟩ eq
    have h := ok a p pa
    rw [eq,ok b p pb] at h
    exact diff h.symm
  have bound := uniq.length_le_of_subset (l₂ := List.finRange m) (fun {_} _ => List.mem_finRange _)
  simpa using bound

end Derive
#print axioms Derive.repairIff
#print axioms Derive.conflictPrice
