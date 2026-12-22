import Obelisk.Recovery

/-! Binary order discrepancies in a simultaneous system of pairwise
    constraints. No temporal successor is assumed. -/
namespace InternalReturn
variable {V : Type} {E : V → V → Prop}

inductive Walk (E : V → V → Prop) (v : V) : V → Prop where
  | refl : Walk E v v
  | next {a b} : Walk E v a → E a b → Walk E v b

def Exact (E : V → V → Prop) (s : V → Bool) : Prop :=
  ∀ a b, E a b → (s a ^^ s b) = false

theorem along {s : V → Bool} (h : Exact E s) {a b : V}
    (p : Walk E a b) : s a = s b := by
  induction p with
  | refl => rfl
  | @next x y _ step ih =>
    apply ih.trans
    have hxy := h x y step
    cases hx : s x <;> cases hy : s y <;> simp_all

theorem locked (root : V) (conn : ∀ x, Walk E root x) (s : V → Bool) :
    Exact E s ↔ s = (fun _ => false) ∨ s = (fun _ => true) := by
  constructor
  · intro h
    have all : s = fun _ => s root := funext fun x => (along h (conn x)).symm
    cases e : s root with
    | false => left; exact all.trans (congrArg (fun b => fun _ : V => b) e)
    | true => right; exact all.trans (congrArg (fun b => fun _ : V => b) e)
  · rintro (rfl|rfl) <;> intro a b _ <;> rfl

theorem allPairs (a b : Bool) : ((!a) ^^ (!b)) = (a ^^ b) := by
  cases a <;> cases b <;> rfl

theorem noDecoder {X R : Type} (record : X → R) (target : X → Bool)
    (flip : X → X) (a : X) (even : record (flip a) = record a)
    (odd : target (flip a) = !(target a)) :
    ¬ ∃ d : {r // ∃ x, record x = r} → Bool, ∀ x, d ⟨record x,x,rfl⟩ = target x := by
  intro h
  have same := (Obelisk.recovery_iff_constant_on_fibres record target).mp h (flip a) a even
  rw [odd] at same
  cases e : target a <;> simp [e] at same

theorem triangle (root : V) (conn : ∀ x, Walk E root x)
    (s : V → Bool) (h : Exact E s) (a b c x : V) (base : Bool) :
    (((s a ^^ s b ^^ s c) ^^ base) ^^ base) = s x := by
  rcases (locked root conn s).mp h with rfl | rfl <;> cases base <;> rfl

theorem chooseSide (u v r : Bool) (opp : u ≠ v) :
    (r = u ∧ r ≠ v) ∨ (r = v ∧ r ≠ u) := by
  cases u <;> cases v <;> cases r <;> simp_all
end InternalReturn
#print axioms InternalReturn.along
#print axioms InternalReturn.locked
#print axioms InternalReturn.allPairs
#print axioms InternalReturn.noDecoder
#print axioms InternalReturn.triangle
#print axioms InternalReturn.chooseSide
