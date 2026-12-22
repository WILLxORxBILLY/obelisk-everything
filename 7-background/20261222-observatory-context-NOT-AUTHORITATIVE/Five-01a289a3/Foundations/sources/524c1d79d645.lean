import Obelisk.Recovery
import OrderTrace
open Reconstruction
namespace Detour
variable {V : Type} [DecidableEq V] {G : Graph V}

def tag (r : Rel V) (e : Move G) (k : V) (p q : Bool) :=
  k ≠ e.src ∧ k ≠ e.dst ∧ r e.src k = p ∧ r e.dst k = q
def profile (r : Rel V) (e : Move G) (p q : Bool) := ∃ k, tag r e k p q
def gains (r : Rel V) (e : Move G) := profile r e true false

theorem exchange (r : Rel V) (e : Move G) (k : V) (p q : Bool) :
    tag (turn r e) e k p q ↔ tag r e k p (xor p q) := by
  by_cases s : k = e.src
  · simp [tag,s]
  by_cases d : k = e.dst
  · simp [tag,d]
  have b := distinct e
  simp [tag,turn,Ne.symm s,Ne.symm d,b,s,d]
  cases p <;> cases q <;> cases h : r e.src k <;> cases t : r e.dst k <;> simp

theorem exchangeProfile (r : Rel V) (e : Move G) (p q : Bool) :
    profile (turn r e) e p q ↔ profile r e p (xor p q) :=
  exists_congr fun k => exchange r e k p q

theorem opens (r : Rel V) (e : Move G) (h : gains r e) :
    ∃ k, r e.dst k = false ∧ turn r e e.dst k = true := by
  obtain ⟨k,i,j,p,q⟩ := h
  exact ⟨k,q,by simp [turn,j.symm,p,q]⟩

abbrev Rule := (Bool → Bool → Prop) → Prop
def permit (P : Rule) (r : Rel V) (e : Move G) :=
  Fires r e ∧ gains r e ∧ P (profile r e)

theorem mixed (P : Rule) (r : Rel V) (diag : ∀ i, r i i = false)
    (e : Move G) (h : permit P r e) :
    permit P (turn r e) e ↔ profile r e true true := by
  constructor
  · intro k
    exact (exchangeProfile r e true false).mp k.2.1
  · intro k
    have same : profile (turn r e) e = profile r e := by
      funext p q
      apply propext
      rw [exchangeProfile]
      cases p
      · simp
      · cases q
        · exact iff_of_true k h.2.1
        · exact iff_of_true h.2.1 k
    exact ⟨(OrderTrace.survives _ diag e).mpr h.1,
      (exchangeProfile r e true false).mpr k,same.symm ▸ h.2.2⟩

def subset (r s : Rel V) := ∀ i j, r i j = true → s i j = true

theorem preserve (r : Rel V) (sym : ∀ i j, r i j = r j i) (diag : ∀ i, r i i = false)
    (e : Move G) (none : ¬ profile r e true true) : subset r (turn r e) := by
  have keep : ∀ k, r e.dst k = true → r e.src k = false := by
    intro k a
    cases c : r e.src k
    · rfl
    · exact False.elim (none ⟨k,fun eq => by rw [eq,diag] at c; contradiction,
        fun eq => by rw [eq,diag] at a; contradiction,c,a⟩)
  intro i j ij
  have n : i ≠ j := fun eq => by rw [eq,diag] at ij; contradiction
  unfold turn
  rw [ite_eq_right n]
  split
  · rename_i eq
    subst i
    simp [keep j ij,ij]
  · split
    · rename_i eq
      subst j
      have t := (sym e.dst i).trans ij
      simp [keep i t,ij]
    · exact ij

def Step (G : Graph V) (P : Rule) (r s : Rel V) :=
  (∀ i j, r i j = r j i) ∧ (∀ i, r i i = false) ∧
  ∃ e : Move G, permit P r e ∧ ¬permit P (turn r e) e ∧ s = turn r e

inductive Walk (G : Graph V) (P : Rule) : Rel V → Rel V → Prop where
  | idle (r) : Walk G P r r
  | next {r s t} : Step G P r s → Walk G P s t → Walk G P r t

theorem grows {P : Rule} {r s : Rel V} (h : Step G P r s) :
    subset r s ∧ ∃ i j, r i j = false ∧ s i j = true := by
  obtain ⟨sym,diag,e,ok,no,rfl⟩ := h
  obtain ⟨k,c⟩ := opens _ e ok.2.1
  exact ⟨preserve r sym diag e (fun shared => no ((mixed P r diag e ok).mpr shared)),
    e.dst,k,c⟩

theorem persistent {P : Rule} {r t : Rel V} (h : Walk G P r t) : subset r t := by
  induction h with
  | idle => exact fun _ _ a => a
  | next st _ ih => exact fun i j a => ih i j ((grows st).1 i j a)

theorem forever {P : Rule} {r s : Rel V} (h : Step G P r s) :
    ∃ i j, r i j = false ∧ ∀ t, Walk G P s t → t i j = true := by
  obtain ⟨i,j,a,b⟩ := (grows h).2
  exact ⟨i,j,a,fun _ w => persistent w i j b⟩

-- Five charges. The same parity rule applies at every visit.
namespace Five
abbrev N := Fin 5
abbrev T := Rel N
def K : Graph N where
  edge i j := decide (i ≠ j)
  symm := by decide +kernel
  loop := by decide +kernel
abbrev M := Move K
def ab : M := ⟨0,1,rfl⟩
def ac : M := ⟨0,2,rfl⟩
def start : T := fun i j => decide (i ≠ j ∧ (i = 0 ∨ j = 0 ∨ (i=2 ∧ j=3) ∨ (j=2 ∧ i=3)))
def bits (r : T) (e : M) (q : Bool) (i : N) :=
  (i != e.src) && (i != e.dst) && r e.src i && (r e.dst i == q)
def count (r : T) (e : M) (q : Bool) :=
  ([0,1,2,3,4] : List N).countP (bits r e q)
def rule (r : T) (e : M) := r e.src e.dst && count r e false % 2 == 1 &&
  count r e true % 2 == 0
theorem swapCount (r : T) (e : M) (q : Bool) :
    count (turn r e) e q = count r e (!q) := by
  have eq : bits (turn r e) e q = bits r e (!q) := by
    funext i
    apply Bool.eq_iff_iff.mpr
    have p := exchange r e i true q
    simpa [tag,bits,and_assoc] using p
  unfold count
  rw [eq]
theorem disables (r : T) (e : M) (yes : rule r e = true) :
    rule (turn r e) e = false := by
  simp [rule] at yes
  simp [rule,swapCount,yes]
def b := turn start ab
def c := turn b ac
def d := turn c ab
def last := turn d ac
theorem loop : rule start ab = true ∧ rule b ac = true ∧ rule c ab = true ∧
    rule d ac = true ∧ last = start := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  funext i j
  revert i j
  decide +kernel

open Cross (Rec)
def endState (w : Bool) := if w then last else start
theorem repair {Y Z : Type} (read : T → Y) (z : Bool → Z) :
    Rec (fun w => (read (endState w),z w)) id ↔ z true ≠ z false := by
  rw [OrderTrace.test]
  simp [endState,loop.2.2.2.2]

end Five

namespace Five
def s : T := fun i j => decide (i ≠ j ∧ (i=0 ∨ j=0 ∨ (i=1 ∧ j=2) ∨ (i=2 ∧ j=1)))
def hub (r : T) (i : N) := ([0,1,2,3,4] : List N).all fun j => (i == j) || r i j
def menu (r : T) (i j : N) := r i j && hub r i && !hub r j
theorem unchanged : menu s 0 1 = true ∧ s 1 3 = false ∧ turn s ab 1 3 = true ∧
    (∀ i j, menu s i j = menu (turn s ab) i j) ∧ turn (turn s ab) ab = s := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  funext i j
  revert i j
  decide +kernel

def wedge : T := fun i j => decide (i ≠ j ∧ (i=0 ∨ j=0) ∧ i.val ≤ 2 ∧ j.val ≤ 2)
def pure : Rule := fun v => ¬v true true
def triangle (w : Bool) := if w then turn wedge ab else turn wedge ac
theorem both : (∀ w, Step K pure wedge (triangle w)) ∧ triangle true = triangle false := by
  have sym : ∀ i j, wedge i j = wedge j i := by decide +kernel
  have diag : ∀ i, wedge i i = false := by decide +kernel
  have go : ∀ e : M, Fires wedge e → gains wedge e → ¬profile wedge e true true →
      Step K pure wedge (turn wedge e) := by
    intro e fire gain no
    have ok : permit pure wedge e := ⟨fire,gain,no⟩
    exact ⟨sym,diag,e,ok,fun h => no ((mixed pure _ diag _ ok).mp h),rfl⟩
  constructor
  · intro w
    cases w
    · apply go ac rfl
      · exact ⟨1,by decide +kernel,by decide +kernel,rfl,rfl⟩
      · unfold profile tag; decide +kernel
    · apply go ab rfl
      · exact ⟨2,by decide +kernel,by decide +kernel,rfl,rfl⟩
      · unfold profile tag; decide +kernel
  · funext i j
    revert i j
    decide +kernel
theorem author {Y Z : Type} (read : T → Y) (z : Bool → Z) :
    Cross.Rec (fun w => (read (triangle w),z w)) id ↔ z true ≠ z false := by
  rw [OrderTrace.test]
  simp [both.2]
end Five
#print axioms exchange
#print axioms exchangeProfile
#print axioms mixed
#print axioms opens
#print axioms preserve
#print axioms grows
#print axioms persistent
#print axioms forever
#print axioms Five.swapCount
#print axioms Five.disables
#print axioms Five.loop
#print axioms Five.repair
#print axioms Five.unchanged
#print axioms Five.both
#print axioms Five.author
end Detour

namespace Detour
variable {V : Type} [DecidableEq V] {G : Graph V}
-- Retain endpoints and a single exterior comparison, leaving other sites isolated.
def focus (r : Rel V) (e : Move G) (k : V) : Rel V :=
  fun i j => if (i = e.src ∨ i = e.dst ∨ i = k) ∧
                  (j = e.src ∨ j = e.dst ∨ j = k) then r i j else false

def independent (r : Rel V) (e : Move G) :=
  ∀ k, k ≠ e.src → k ≠ e.dst → r e.src k = true → gains (focus r e k) e

theorem isolation (r : Rel V) (e : Move G) :
    independent r e ↔ ¬profile r e true true := by
  constructor
  · rintro ok ⟨k,i,j,p,q⟩
    obtain ⟨l,x,y,u,v⟩ := ok k i j p
    have same : l = k := by
      apply Classical.byContradiction; intro h
      simp [focus,x,y,h] at u
    subst l
    simp [focus,q] at v
  · intro none k i j p
    have q : r e.dst k = false := by
      cases h : r e.dst k
      · rfl
      · exact False.elim (none ⟨k,i,j,p,h⟩)
    exact ⟨k,i,j,by simp [focus,p],by simp [focus,q]⟩

theorem reduction (r : Rel V) (P : Rule) (diag : ∀ i, r i i = false)
    (e : Move G) (ok : permit P r e) :
    independent r e ↔ ¬ permit P (turn r e) e := by
  rw [isolation,mixed P r diag e ok]
#print axioms isolation
#print axioms reduction
end Detour
