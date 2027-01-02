import Obelisk.Recovery
import Undo
namespace Gate
open Undo Reconstruction
open Cross (Rec)
def mirror (i : N) : N := match i.val with
  | 0 => 1
  | 1 => 0
  | 2 => 3
  | _ => 2
def flip (r : T) : T := fun i j => r (mirror i) (mirror j)
def respects (p : T → N → N → Prop) :=
  ∀ r i j, p r i j → p (flip r) (mirror i) (mirror j)
def admit (p : T → N → N → Prop) : T → List M → Prop
  | _,[] => True
  | r,m::ms => p r m.src m.dst ∧ admit p (turn r m) ms

theorem symmetry : flip seed = seed ∧ flip (run [ab]) = run [ba] ∧
    (∀ i, mirror (mirror i) = i) := by
  refine ⟨?_,?_,by decide +kernel⟩ <;> funext i j <;> revert i j <;> decide +kernel
theorem shortcut (p : T → N → N → Prop) (sym : respects p)
    (ok : admit p seed real) : admit p seed [ba,ad] := by
  change p seed 0 1 ∧ p (run [ab]) 1 2 ∧ _ at ok
  have h := sym _ _ _ ok.1
  have k := sym _ _ _ ok.2.1
  rw [symmetry.1] at h
  rw [symmetry.2.1] at k
  exact ⟨h,k,trivial⟩
def two (w : Bool) := run (if w then real else [ba,ad])
theorem same : two true = two false := by
  funext i j
  revert i j
  decide +kernel
theorem price {Y Z : Type} (r : T → Y) (z : Bool → Z) :
    Rec (fun w => (r (two w),z w)) id ↔ z true ≠ z false :=
  restored _ same r z

def size (f : N → Bool) := (f 0).toNat + (f 1).toNat + (f 2).toNat + (f 3).toNat
def allow (r : T) (i j : N) := r i j && (size (r j) == 2) &&
    (size (fun k => r i k && !r j k && k != j) == 1)
def legal : T → List M → Prop
  | _,[] => True
  | r,m::ms => allow r m.src m.dst = true ∧ legal (turn r m) ms
def center (b : Bool) : N := if b then 1 else 0
def side (b : Bool) (k : Fin 3) : N :=
  if k.val = 0 then center (!b) else if k.val = 1 then 2 else 3
-- k is the leaf, indexed among the three noncentral vertices.
def state (b : Bool) (k : Fin 3) : T := fun i j =>
  decide (i ≠ j ∧ (i = center b ∨ j = center b ∨ (i ≠ side b k ∧ j ≠ side b k)))
def mark (r : T) : Bool :=
  (size (r 0) != 3) && ([0,1,2,3] : List N).any (fun i => r 0 i && size (r i) == 3)
def actorA (ms : List M) : Bool := match ms with
  | [] => false
  | m::_ => m.src == 0 && m.dst == 1

set_option maxHeartbeats 4000000
theorem first : ∀ i j, allow seed i j = true ↔
    (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) := by decide +kernel
theorem enters : run [ab] = state true 2 ∧ run [ba] = state false 1 := by
  constructor <;> funext i j <;> revert i j <;> decide +kernel
theorem read : mark seed = false ∧ ∀ b k, mark (state b k) = b := by decide +kernel

def act (r : T) (i j x y : N) :=
  if x = y then false else if x = j then xor (r x y) (r i y)
  else if y = j then xor (r x y) (r i x) else r x y
theorem closed : ∀ b k i j, allow (state b k) i j = true →
    ∃ l, l ≠ k ∧ ∀ x y, act (state b k) i j x y = state b l x y := by
  decide +kernel
theorem live : ∀ b k, ∀ l, l ≠ k → ∃ i j, allow (state b k) i j = true ∧
    ∀ x y, act (state b k) i j x y = state b l x y := by
  decide +kernel

theorem forever (b : Bool) (k : Fin 3) (ms : List M) (ok : legal (state b k) ms) :
    mark (go (state b k) ms) = b := by
  induction ms generalizing k with
  | nil => exact read.2 b k
  | cons m ms ih =>
    obtain ⟨l,_,e⟩ := closed b k m.src m.dst ok.1
    have d : turn (state b k) m = state b l := funext fun x => funext (e x)
    have tail := ok.2
    rw [d] at tail
    rw [go,d]
    exact ih l tail

theorem sound (ms : List M) (ok : legal seed ms) : mark (run ms) = actorA ms := by
  cases ms with
  | nil => exact read.1
  | cons m ms =>
    have tail := ok.2
    unfold run
    rw [go]
    rcases (first _ _).mp ok.1 with ⟨i,j⟩|⟨i,j⟩
    · have h : m = ab := by cases m; simp_all [ab]
      subst m
      have d : turn seed ab = state true 2 := enters.1
      rw [d] at tail ⊢
      exact forever true 2 ms tail
    · have h : m = ba := by cases m; simp_all [ba]
      subst m
      have d : turn seed ba = state false 1 := enters.2
      rw [d] at tail ⊢
      exact forever false 1 ms tail

abbrev History := {ms : List M // legal seed ms}
theorem recovery : Rec (fun h : History => mark (run h.val)) (fun h => actorA h.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  exact (sound _ i.property).symm.trans (e.trans (sound _ j.property))

theorem irreversible : allow seed 0 1 = true ∧ allow seed 1 0 = true ∧
    allow (run [ab]) 0 1 = false ∧ allow (run [ba]) 1 0 = false ∧
    ∀ b k, ∀ i j, allow (state b k) i j = true → i = center b := by decide +kernel

def later (w : Bool) := if w then [ba,ab] else [ba,ad,ac]
theorem ungated : (∀ w, legal seed (later w)) ∧
    (∀ w, ((later w).map (fun e => (e.src,e.dst))).contains (0,1) = w) ∧
    run (later true) = run (later false) := by
  refine ⟨?_,by decide +kernel,?_⟩
  · intro w; cases w <;> simp only [later,legal,ite_true,ite_false,Bool.false_eq_true] <;> decide +kernel
  · funext i j; revert i j; decide +kernel

theorem unqualified {Y Z : Type} (r : T → Y) (z : Bool → Z) :
    Rec (fun w => (r (run (later w)),z w)) id ↔ z true ≠ z false :=
  restored (fun w => run (later w)) ungated.2.2 r z

-- The order of any number of later steps is unrestricted.
theorem neverFalse (h : History)
    (no : (h.val.map fun e => (e.src,e.dst)).contains (0,1) = false) :
    mark (run h.val) = false := by
  rw [sound _ h.property]
  obtain ⟨ms,_⟩ := h
  cases ms with
  | nil => rfl
  | cons m tl =>
    change ((m.src == 0) && (m.dst == 1)) = false
    cases i : m.src == 0
    · rfl
    cases j : m.dst == 1
    · rfl
    have a := of_decide_eq_true (show decide (m.src = 0) = true from by simpa using i)
    have b := of_decide_eq_true (show decide (m.dst = 1) = true from by simpa using j)
    change (((m.src,m.dst) :: (tl.map fun e => (e.src,e.dst))).contains (0,1)) = false at no
    simp [a,b] at no

theorem noReturn {H S Y : Type} (endState : H → S) (event : H → Bool)
    (p : S → Y) (good : Rec (fun h => p (endState h)) event)
    (idle active : H) (neg : event idle = false) (pos : event active = true) :
    endState active ≠ endState idle := by
  intro eq
  have clash := (Obelisk.recovery_iff_constant_on_fibres _ _).mp good active idle
    (congrArg p eq)
  rw [neg,pos] at clash
  contradiction

theorem noSeed (h : History) (yes : actorA h.val = true) : run h.val ≠ seed :=
  noReturn (fun u : History => run u.val) (fun u => actorA u.val) mark recovery
    ⟨[],trivial⟩ h rfl yes

theorem degree : size (seed 0) = 2 ∧ size (run [ab] 0) = 2 ∧
    size (run [ab,bc] 0) = 1 ∧ legal seed [ab,bc] := by
  unfold legal
  simp only [legal]
  decide +kernel

#print axioms symmetry
#print axioms shortcut
#print axioms same
#print axioms price
#print axioms first
#print axioms enters
#print axioms read
#print axioms closed
#print axioms live
#print axioms forever
#print axioms sound
#print axioms recovery
#print axioms irreversible
#print axioms ungated
#print axioms unqualified
#print axioms neverFalse
#print axioms noReturn
#print axioms noSeed
#print axioms degree
end Gate

namespace Gate
open Undo Cross
theorem oneQuestion : size (seed 1) ≠ 3 ∧ ∀ b k, (size (state b k 1) == 3) = b := by
  decide +kernel
theorem queryTail (b : Bool) (k : Fin 3) (ms : List M) (ok : legal (state b k) ms) :
    (size (go (state b k) ms 1) == 3) = b := by
  induction ms generalizing k with
  | nil => exact oneQuestion.2 b k
  | cons m ms ih =>
    obtain ⟨l,_,e⟩ := closed b k m.src m.dst ok.1
    have d : Reconstruction.turn (state b k) m = state b l := funext fun x => funext (e x)
    have tail := ok.2
    rw [d] at tail
    rw [go,d]
    exact ih l tail

theorem minimalAccess : ¬Rec (fun h : History => run h.val 0) (fun h => actorA h.val) ∧
    Rec (fun h : History => (size (run h.val 1) == 3)) (fun h => actorA h.val) := by
  constructor
  · intro ok
    let u : History := ⟨[],trivial⟩
    let v : History := ⟨[ab],⟨(first 0 1).mpr (.inl ⟨rfl,rfl⟩),trivial⟩⟩
    have e : run u.val 0 = run v.val 0 := by funext j; revert j; decide +kernel
    have d : false = true := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok u v e
    contradiction
  · have q : ∀ h : History, (size (run h.val 1) == 3) = actorA h.val := by
      rintro ⟨ms,ok⟩
      change (size (run ms 1) == 3) = actorA ms
      cases ms with
      | nil => rfl
      | cons m ms =>
        have tail := ok.2
        unfold run
        rw [go]
        rcases (first _ _).mp ok.1 with ⟨i,j⟩|⟨i,j⟩
        · have h : m = ab := by cases m; simp_all [ab]
          subst m
          have d : Reconstruction.turn seed ab = state true 2 := enters.1
          rw [d] at tail ⊢
          exact queryTail true 2 ms tail
        · have h : m = ba := by cases m; simp_all [ba]
          subst m
          have d : Reconstruction.turn seed ba = state false 1 := enters.2
          rw [d] at tail ⊢
          exact queryTail false 1 ms tail
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun i j e =>
      (q i).symm.trans (e.trans (q j))
#print axioms oneQuestion
#print axioms queryTail
#print axioms minimalAccess
end Gate
