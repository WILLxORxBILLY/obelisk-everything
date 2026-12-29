import Activity
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified
namespace Turns
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile

-- The successive readings of one continuing target, initial bit included.
def record (p : P n) (x : P n) : List (P n) → List Bool
  | [] => [B p x]
  | a::w => B p x :: record p (T a x) w

theorem first (p x y : P n) (w) (e : record D p x w = record D p y w) :
    B p x = B p y := by
  cases w <;> simp only [record,List.cons.injEq] at e <;> exact e.1

include sym diag
theorem invariant (a x y : P n) : B (T a x) (T a y) = B x y := by
  unfold turnProfile
  cases l : B a x <;> cases r : B a y <;>
    simp [Routing.add,Routing.addR,l,r,pairD_symm D sym x a,pairD_self D sym diag]

theorem next (p q x : P n) (e : B p q = true) :
    B p (T (p +ₒ q) x) = B q x := by
  rw [shift,Routing.add,Routing.addR,pairD_self D sym diag,e]
  cases B p x <;> cases B q x <;> rfl

-- The earlier bit z is known and B(p,z)=1. If a desired comparison q
-- is silent against p, use q+z and cancel the known z reading.
theorem later (p z : P n) (e : B p z = true) (qs : List (P n)) :
    ∃ w, w.length = qs.length ∧ ∀ x y, B z x = B z y →
      record D p x w = record D p y w → ∀ q ∈ qs, B q x = B q y := by
  generalize eqn : qs.length = count
  induction count generalizing qs z with
  | zero => rw [List.length_eq_zero_iff.mp eqn]; exact ⟨[],rfl,by simp⟩
  | succ count ih =>
    obtain _|⟨q,qs⟩ := qs
    · contradiction
    have length : qs.length = count := Nat.succ.inj eqn
    let f := if B p q then q else q +ₒ z
    have a : B p f = true := by
      unfold f
      cases u : B p q <;> simp [Routing.addR,e,u]
    let r := p +ₒ f
    have l : B p (T r p) = true := by
      rw [next D sym diag _ _ _ a,pairD_symm D sym]; exact a
    have aux (xs : List (P n)) (len : xs.length = qs.length)
        (g : ∃ w, w.length = xs.length ∧ ∀ x y, B (T r p) x = B (T r p) y →
          record D p x w = record D p y w → ∀ t ∈ xs, B t x = B t y)
        (m : ∀ t ∈ qs, T r t ∈ xs) :
        ∃ w, w.length = (q::qs).length ∧ ∀ x y, B z x = B z y →
          record D p x w = record D p y w → ∀ t ∈ q::qs, B t x = B t y := by
      obtain ⟨w,k,b⟩ := g
      refine ⟨r::w,by simp [k,len],fun x y same out t j => ?_⟩
      simp only [record,List.cons.injEq] at out
      rcases List.mem_cons.mp j with eq|mem
      · subst t
        have u := first D _ _ _ _ out.2
        unfold r at u
        rw [next D sym diag _ _ _ a,next D sym diag _ _ _ a] at u
        unfold f at u
        split at u
        · exact u
        · rw [Routing.add,Routing.add,same] at u
          cases i : B q x <;> cases j : B q y <;> cases v : B z y <;>
            simp [i,j,v] at u ⊢
      · have k' : B (T r p) (T r x) = B (T r p) (T r y) := by
          rw [invariant D sym diag,invariant D sym diag,out.1]
        have u := b _ _ k' out.2 _ (m t mem)
        rwa [invariant D sym diag,invariant D sym diag] at u
    rw [← eqn]
    have ready := ih (T r p) l (qs.map (T r)) (by simp [length])
    exact aux (qs.map (T r)) (by simp) (by simpa only [List.length_map,length] using ready)
      (fun t h => List.mem_map_of_mem h)

-- Eagerly fix the first query q that meets p. Later queries may be
-- arbitrary. The single word has one turn per additional comparison.
theorem read_all (p q : P n) (e : B p q = true) (qs : List (P n)) :
    ∃ w, w.length = qs.length + 1 ∧ ∀ x y,
      record D p x w = record D p y w →
        B p x = B p y ∧ B q x = B q y ∧ ∀ t ∈ qs, B t x = B t y := by
  let a := p +ₒ q
  have l : B p (T a p) = true := by
    rw [next D sym diag _ _ _ e,pairD_symm D sym]; exact e
  obtain ⟨w,k,b⟩ := later D sym diag p _ l (qs.map (T a))
  refine ⟨a::w,by simp [k],fun x y out => ?_⟩
  simp only [record,List.cons.injEq] at out
  refine ⟨out.1,?_,fun t h => ?_⟩
  · have u := first D _ _ _ _ out.2
    unfold a at u
    rwa [next D sym diag _ _ _ e,next D sym diag _ _ _ e] at u
  · have g : B (T a p) (T a x) = B (T a p) (T a y) := by
      rw [invariant D sym diag,invariant D sym diag,out.1]
    have u := b _ _ g out.2 (T a t) (List.mem_map_of_mem h)
    rwa [invariant D sym diag,invariant D sym diag] at u
end Turns
#print axioms Turns.first
#print axioms Turns.invariant
#print axioms Turns.next
#print axioms Turns.later
#print axioms Turns.read_all
