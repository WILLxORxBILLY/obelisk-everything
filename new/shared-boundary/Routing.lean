import Principles
import Interface
open ObeliskUnified ObeliskDictionary ObeliskBridge Preservation
namespace Routing
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (a q : P n)

-- This is a test instance of the existing deterministic interface. A reply
-- is a supplied turn argument. Only one comparison is emitted.
def endpoint : Expr Bool (P n) where
  S := P n
  put := pairD D a
  take x r := turnProfile D r x

theorem replies (w : List (P n)) (x : P n) :
    (endpoint D a).future x w = pairD D a (run D x w) := by
  induction w generalizing x with
  | nil => rfl
  | cons r w ih => exact ih (turnProfile D r x)

theorem add (u v x : P n) :
    pairD D (otherProfile u v) x = xor (pairD D u x) (pairD D v x) := by
  have h := pairD_comb_left D u v x true
  simp only [Bool.true_and] at h
  exact h
theorem addR (u v x : P n) :
    pairD D x (otherProfile u v) = xor (pairD D x u) (pairD D x v) := by
  have h := pairD_comb_right D x u v true
  simp only [Bool.true_and] at h
  exact h

variable (seen : ∃ x, pairD D q x = true)
  (diff : ¬ ∀ x, pairD D a x = pairD D q x)
  (quiet : pairD D a q = false)

include seen diff in
theorem hidden : ∃ y, pairD D a y = false ∧ pairD D q y = true := by
  obtain ⟨v,hv⟩ := seen
  by_cases k : pairD D a v = false
  · exact ⟨v,k,hv⟩
  apply Classical.byContradiction
  intro bad
  apply diff
  intro x
  have b : ¬ (pairD D a x = false ∧ pairD D q x = true) := fun h => bad ⟨x,h⟩
  have c : ¬ (pairD D a (otherProfile v x) = false ∧ pairD D q (otherProfile v x) = true) :=
    fun h => bad ⟨_,h⟩
  rw [addR, addR] at c
  cases ha : pairD D a x <;> cases hq : pairD D q x <;> grind

include sym diag seen diff quiet in
theorem twin (s : P n) : ∃ x, pairD D a x = false ∧ pairD D q x = true ∧
      pairD D a (turnProfile D s x) = false := by
  obtain ⟨y,ay,qy⟩ := hidden D a q seen diff
  have qa := (pairD_symm D sym q a).trans quiet
  have aa := pairD_self D sym diag a
  have pick : ∃ x, pairD D a x = false ∧ pairD D q x = true ∧
      pairD D a (turnProfile D s x) = false := by
    by_cases e : pairD D a s = true ∧ pairD D s y = true
    · refine ⟨otherProfile y a, ?_, ?_, ?_⟩
      · rw [addR,ay,aa]; rfl
      · rw [addR,qy,qa]; rfl
      · rw [shift,addR,addR,ay,aa,pairD_symm D sym s a,e.1,e.2]; rfl
    · refine ⟨y,ay,qy,?_⟩
      rw [shift,ay]
      cases r : pairD D s y <;> cases t : pairD D a s <;> grind
  exact pick

-- Even choosing the first actor after seeing the initial bit and keeping
-- both readings cannot extract this old hidden comparison in one turn.
include sym diag seen diff quiet in
theorem one_insufficient (f : Bool → P n) :
    ¬ Covers (fun x => (pairD D a x,
         pairD D a (turnProfile D (f (pairD D a x)) x))) (pairD D q) := by
  let s := f false
  have pick := twin D sym diag a q seen diff quiet s
  obtain ⟨x,hx,yes,post⟩ := pick
  intro ok
  have bad := ok x (fun _ => false) (by
    simp only [hx,zero_read]
    exact Prod.ext rfl (post.trans (by rw [shift,zero_read,zero_read]; rfl)))
  rw [yes,zero_read] at bad
  contradiction

-- Exact classification on every input, with only the last a-bit retained.
def delivers (s t : P n) :=
  Covers (fun x => pairD D a (turnProfile D t (turnProfile D s x))) (pairD D q)
def partner (s : P n) := otherProfile (otherProfile a q) s

include sym diag seen diff quiet in
theorem two_iff (s t : P n) :
    delivers D a q s t ↔ pairD D a s = true ∧ pairD D q s = true ∧
        ∀ x, pairD D t x = pairD D (partner a q s) x := by
  have basic := one_bit (fun x => pairD D a (turnProfile D t (turnProfile D s x)))
    (pairD D q) seen ⟨fun _ => false,by simp only [shift,zero_read]; rfl,zero_read D _⟩
  unfold delivers
  rw [basic]
  simp only [shift,partner,add]
  have aa := pairD_self D sym diag a
  have ss := pairD_self D sym diag s
  have qa := (pairD_symm D sym q a).trans quiet
  have sa := pairD_symm D sym s a
  have ta := pairD_symm D sym t a
  constructor
  · intro eq
    have k := eq a
    rw [aa,sa,ta,qa] at k
    have somehit : ¬ (pairD D a s = false ∧ pairD D a t = false) := by
      rintro ⟨hs,ht⟩
      exact diff (fun x => by simpa [hs,ht] using eq x)
    have facts : pairD D a s = true ∧ pairD D a t = true ∧ pairD D t s = false := by
      cases hs : pairD D a s <;> cases ht : pairD D a t <;> cases ts : pairD D t s <;> grind
    obtain ⟨hs,ht,ts⟩ := facts
    have atS := eq s
    simp only [ss,hs,ht,ts] at atS
    refine ⟨hs,by simpa using atS.symm,?_⟩
    intro x
    have r := eq x
    rw [hs,ht,ts] at r
    cases h : pairD D a x <;> cases j : pairD D s x <;> cases l : pairD D t x <;> grind
  · rintro ⟨hs,qs,k⟩ x
    have ht : pairD D a t = true := by rw [← ta,k,aa,qa,sa,hs]; rfl
    have ts : pairD D t s = false := by rw [k,ss,qs,hs]; rfl
    rw [hs,ht,ts,k]
    cases pairD D a x <;> cases pairD D q x <;> cases pairD D s x <;> rfl

include sym diag seen diff quiet in
theorem both_orders (s t : P n) (h : delivers D a q s t) :
    pairD D s t = false ∧ delivers D a q t s := by
  obtain ⟨hs,qs,k⟩ := (two_iff D sym diag a q seen diff quiet s t).mp h
  simp only [partner,add] at k
  have sa := pairD_symm D sym s a
  have sq := pairD_symm D sym s q
  have qa := (pairD_symm D sym q a).trans quiet
  refine ⟨?_, (two_iff D sym diag a q seen diff quiet t s).mpr ⟨?_,?_,?_⟩⟩
  · rw [pairD_symm D sym s t,k,pairD_self D sym diag,hs,qs]; rfl
  · rw [pairD_symm D sym a t,k,pairD_self D sym diag,qa,sa,hs]; rfl
  · rw [pairD_symm D sym q t,k,pairD_self D sym diag,quiet,sq,qs]; rfl
  · intro x
    rw [partner,add,add,k]
    cases pairD D a x <;> cases pairD D q x <;> cases pairD D s x <;> rfl

include sym diag seen diff quiet in
theorem attainable (openA : ∃ x, pairD D a x = true) :
    ∃ s t, s ≠ t ∧ delivers D a q s t ∧ delivers D a q t s := by
  obtain ⟨x,hx⟩ := openA
  obtain ⟨y,ay,qy⟩ := hidden D a q seen diff
  have k : ∃ s, pairD D a s = true ∧ pairD D q s = true := by
    cases e : pairD D q x with
    | true => exact ⟨x,hx,e⟩
    | false => exact ⟨otherProfile x y,by rw [addR,hx,ay]; rfl,by rw [addR,e,qy]; rfl⟩
  obtain ⟨s,hs,qs⟩ := k
  let t := partner a q s
  have ok := (two_iff D sym diag a q seen diff quiet s t).mpr ⟨hs,qs,fun _ => rfl⟩
  refine ⟨s,t,?_,ok,(both_orders D sym diag a q seen diff quiet s t ok).2⟩
  intro same
  have e := congrArg (fun r => pairD D r y) same
  change pairD D s y = pairD D (otherProfile (otherProfile a q) s) y at e
  rw [add,add,ay,qy] at e
  cases r : pairD D s y <;> simp [r] at e

#print axioms replies
#print axioms add
#print axioms addR
#print axioms hidden
#print axioms twin
#print axioms one_insufficient
#print axioms two_iff
#print axioms both_orders
#print axioms attainable
end Routing
