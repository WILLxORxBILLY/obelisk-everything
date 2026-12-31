import Std
set_option autoImplicit false
namespace Causal
variable {X O Y : Type}

def Feasible (see : X → O) (spec : X → Y → Prop) : Prop :=
  ∀ o, ∃ y, ∀ x, see x = o → spec x y

theorem simultaneous (see : X → O) (spec : X → Y → Prop) :
    Feasible see spec ↔ ∃ d : O → Y, ∀ x, spec x (d (see x)) := by
  classical
  constructor
  · intro h
    exact ⟨fun o => Classical.choose (h o), fun x => Classical.choose_spec (h (see x)) x rfl⟩
  · rintro ⟨d,hd⟩ o
    exact ⟨d o,by intro x eq; rw [← eq];exact hd x⟩

theorem single [Inhabited Y] (see : X → O) (goal : X → Y) :
    (∃ d : O → Y, ∀ x, d (see x) = goal x) ↔
      ∀ x z, see x = see z → goal x = goal z := by
  constructor
  · rintro ⟨d,h⟩ x z e
    rw [← h x,← h z,e]
  · intro h
    apply (simultaneous see (fun x y => y = goal x)).mp
    intro o
    by_cases hex : ∃ x, see x = o
    · obtain ⟨x,hx⟩ := hex
      exact ⟨goal x,fun z hz => h x z (hx.trans hz.symm)⟩
    · exact ⟨default, fun z hz => (hex ⟨z,hz⟩).elim⟩

theorem receipt (see : X → O) (honest fact : X → Prop) :
    (∃ accept : O → Prop, (∀ x, honest x → accept (see x)) ∧
      ∀ x, accept (see x) → fact x) ↔
    ∀ x z, honest x → see x = see z → fact z := by
  constructor
  · rintro ⟨a,h,k⟩ x z hx e
    exact k z (e ▸ h x hx)
  · intro h
    exact ⟨fun o => ∃ x, honest x ∧ see x = o,fun x hx => ⟨x,hx,rfl⟩,
      fun z ⟨x,hx,e⟩ => h x z hx e⟩

variable {A B : Type}
abbrev Tape (A B : Type) := List (A × B)
def run (issue : Tape A B → A) (oracle : X → A → B) (x : X) :
    Nat → Tape A B
  | 0 => []
  | t+1 =>
    let old := run issue oracle x t
    let a := issue old
    (a,oracle x a) :: old

theorem entire (issue : Tape A B → A) (oracle : X → A → B)
    (x z : X) (t : Nat) :
    run issue oracle x t = run issue oracle z t ↔
    ∀ p ∈ run issue oracle x t, oracle z p.1 = p.2 := by
  induction t with
  | zero => simp [run]
  | succ t ih =>
    simp only [run, List.cons.injEq, Prod.mk.injEq, List.forall_mem_cons]
    constructor
    · rintro ⟨⟨_,ha⟩,e⟩
      exact ⟨by rw [ha,e], ih.mp e⟩
    · rintro ⟨ha,h⟩
      have e := ih.mpr h
      exact ⟨⟨congrArg issue e, by rw [← ha,e]⟩,e⟩

theorem undo_iff [Inhabited X] (step : X → Y) (kept : X → O) :
    (∃ back : Y × O → X, ∀ x, back (step x,kept x) = x) ↔
    ∀ x z, step x = step z → kept x = kept z → x = z := by
  simpa only [Prod.mk.injEq, and_imp] using
    single (fun x => (step x,kept x)) (fun x => x)

theorem needs_seed {S : Type} (choose : S → O → Y)
    (view : X → O) (key : X → S) (x z : X)
    (same : view x = view z)
    (bad : choose (key x) (view x) ≠ choose (key z) (view z)) :
    key x ≠ key z := by
  intro e
  exact bad (by rw [e,same])

#print axioms simultaneous
#print axioms single
#print axioms receipt
#print axioms entire
#print axioms undo_iff
#print axioms needs_seed
end Causal

namespace ChartTest
-- On charts q = a + 2 b + 8 c, the bit in position a + 2 b + 4 c is the answer.
def affine (k a b c : Bool) : BitVec 8 :=
  (if k then 255 else 0) ^^^ (if a then 170 else 0) ^^^
  (if b then 204 else 0) ^^^ (if c then 240 else 0)

def weight (x : BitVec 8) : Bool :=
  (x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5] ^^ x[6] ^^ x[7])

def even (x : BitVec 8) := !(weight x)

theorem pair : ∀ j k l m a b c d : Bool,
    weight (affine j k l m &&& affine a b c d) = false := by
  set_option maxHeartbeats 1000000 in decide

theorem linear (x y : BitVec 8) : weight (x ^^^ y) = (weight x ^^ weight y) := by
  simp only [weight, BitVec.getElem_xor]
  have rearrange (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  rw [rearrange x[0] y[0] x[1] y[1]]
  rw [rearrange _ _ x[2] y[2], rearrange _ _ x[3] y[3], rearrange _ _ x[4] y[4],
    rearrange _ _ x[5] y[5], rearrange _ _ x[6] y[6], rearrange _ _ x[7] y[7]]

theorem mux (x y z : BitVec 8) :
    ((~~~x &&& y) ||| (x &&& z)) = ((~~~x &&& y) ^^^ (x &&& z)) := by
  apply BitVec.eq_of_getElem_eq
  intro i h
  simp only [BitVec.getElem_or, BitVec.getElem_xor, BitVec.getElem_and, BitVec.getElem_not]
  cases x[i] <;> simp

theorem comp (j k l m : Bool) : ~~~(affine j k l m) = affine (!j) k l m := by
  cases j <;> cases k <;> cases l <;> cases m <;> decide

theorem two (j k l m a b c d e f g h : Bool) :
    even (((~~~(affine j k l m)) &&& affine a b c d) |||
          ((affine j k l m) &&& affine e f g h)) = true := by
  unfold even
  rw [mux,comp,linear,pair,pair]
  rfl

theorem impossible (j k l m a b c d e f g h : Bool) :
    (((~~~(affine j k l m)) &&& affine a b c d) |||
       ((affine j k l m) &&& affine e f g h)) ≠ 67 := by
  intro eq
  have v := two j k l m a b c d e f g h
  rw [eq] at v
  exact (by decide : even 67 ≠ true) v
#print axioms two
#print axioms impossible
end ChartTest
