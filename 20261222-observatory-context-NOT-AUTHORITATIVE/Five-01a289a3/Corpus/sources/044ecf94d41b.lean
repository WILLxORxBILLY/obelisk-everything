import Capacity
namespace Acquisition
open Obelisk Obelisk.One Intermediate
variable {P X Y Z R : Type} {H : Op P}

/-- Recovery forces a changed answer for any two different targets. -/
theorem witness {I : Type} (read : X → I → Y) (target : X → Z)
    (ok : Visibility.Rec read target) {x y : X} (ne : target x ≠ target y) :
    ∃ i, read x i ≠ read y i := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  by_contra! no
  exact ne (ok x y (funext no))

/-- No simultaneous exchange of all four roles can encode a distinction
    accessible through the isolated observer's complete equality diagram. -/
theorem noRigid (h : Axiom H) (record : X → Cell P) (target : X → Z)
    (ok : Visibility.Rec (fun x => diagram H (record x)) target)
    {x y : X} (ne : target x ≠ target y) (a b : P) :
    record y ≠ s H a b ∘ record x := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  intro same
  apply ne
  apply ok
  rw [same,invariant h]

/-- The other argument of the source-controlled gate can carry an arbitrary
    port, distinct from the pole. -/
theorem inject (h : Axiom H) {u m : P} (um : u ≠ m) :
    Function.Injective (fun q : {a : P // u ≠ a} => s H u q.val m) := by
  intro p q e
  have k := (axiom_iff H).mp h
  apply Subtype.ext
  apply ((k.contact p.property q.property (.inl rfl) (.inl rfl) m).mp
    (show s H u p.val (s H u q.val m) = m by
      rw [← show s H u p.val m = s H u q.val m from e,k.twice])).resolve_right um.symm

theorem sourceRecord (h : Axiom H) {u m : P} (um : u ≠ m) :
    Visibility.Rec (fun q : {a : P // u ≠ a} => s H u q.val m) id := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  exact inject h um

noncomputable def write (H : Op P) (u y x : P) (i : Bool) : P :=
  s H u (if i then y else x) x

def test (H : Op P) (u b y z : P) : Prop := s H u b y ≠ z

theorem bit (h : Axiom H) (room : Room P) {u b y x : P}
    (ux : u ≠ x) (uy : u ≠ y) (yx : y ≠ x) (blank : s H u b y = x)
    (i : Bool) : test H u b y (write H u y x i) ↔ i = true := by
  unfold test write
  rw [blank]
  have right := (Maintenance.fixR h room u x)
  have moved := (active h room u y x).mpr ⟨uy,ux,yx⟩
  cases i
  · simp [right]
  · simp [Ne.symm moved]

theorem internal (h : Axiom H) (room : Room P) {u b y x : P}
    (ux : u ≠ x) (uy : u ≠ y) (yx : y ≠ x) (blank : s H u b y = x) :
    Visibility.Rec (fun i => test H u b y (write H u y x i)) id := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  have q := (bit h room ux uy yx blank i).symm.trans
    ((Iff.of_eq e).trans (bit h room ux uy yx blank j))
  cases i <;> cases j <;> simp_all only [id_eq, Bool.false_eq_true, iff_false, not_true_eq_false]

theorem minimum (read : Bool → R) :
    Visibility.Rec read id ↔ read false ≠ read true := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun ok e => Bool.false_ne_true (ok false true e)
  · intro ne i j eq
    cases i <;> cases j <;> grind

/-- A fixed observer state and identical input stream prefix force
    identical internal state at that horizon, regardless of storage. -/
def run (update : R → Bool → R) (init : R) (stream : Nat → Bool) : Nat → R
  | 0 => init
  | n+1 => update (run update init stream n) (stream n)

theorem samePrefix (update : R → Bool → R) (init : R) (a b : Nat → Bool)
    (N : Nat) (same : ∀ j < N, a j = b j) :
    run update init a N = run update init b N := by
  induction N with
  | zero => rfl
  | succ n ih =>
    rw [run,run,ih (fun j lt => same j (by omega)),same n (by omega)]

open Capacity
def signal (n : Nat) := future step obs (mark n)
theorem tooEarly (update : R → Bool → R) (init : R) {n m N : Nat}
    (lt : n < m) (early : N ≤ 2*n+4) :
    ¬ Visibility.Rec (fun i : Bool => run update init (signal (if i then m else n)) N) id := by
  rw [minimum]
  intro ne
  apply ne
  apply samePrefix
  intro j h
  change obs (step^[j] (mark n)) = obs (step^[j] (mark m))
  by_cases zero : j=0
  · subst j; rfl
  rw [silent n j (by omega) (by omega),silent m j (by omega) (by omega)]

def parity (q i : Bool) := q ^^ i

theorem firstRead {n m : Nat} (lt : n < m) :
    Visibility.Rec (fun i : Bool =>
        run parity false (signal (if i then m else n)) (2*n+5)) id := by
  rw [minimum]
  have eq : run parity false (signal n) (2*n+4) = run parity false (signal m) (2*n+4) := by
    apply samePrefix
    intro j h
    by_cases zero : j=0
    · subst j; rfl
    unfold signal future
    rw [silent n j (by omega) h,silent m j (by omega) (by omega)]
  have a : signal n (2*n+4) = true := by
    unfold signal future
    rw [hit]
    rfl
  have b : signal m (2*n+4) = false := silent m _ (by omega) (by omega)
  change run parity false (signal n) (2*n+4+1) ≠ run parity false (signal m) (2*n+4+1)
  change parity (run parity false (signal n) (2*n+4)) (signal n (2*n+4)) ≠ parity (run parity false (signal m) (2*n+4)) (signal m (2*n+4))
  rw [eq,a,b]
  cases run parity false (signal m) (2*n+4) <;> decide

#print axioms noRigid
#print axioms inject
#print axioms internal
#print axioms minimum
#print axioms tooEarly
#print axioms firstRead
end Acquisition

namespace Acquisition
open Obelisk Obelisk.One
variable {P : Type} {H : Op P}

theorem binarySquare (z : Bool → Bool) (inj : Function.Injective z) (b : Bool) :
    z (z b) = b := by
  have ne := inj.ne (show false ≠ true by decide)
  cases b <;> cases h : z false <;> cases k : z true <;> simp_all

def event {R : Type} (z h : R → R) (start : R) (k : Nat) (i : Bool) :=
  h (z^[if i then k+2 else k] start)

theorem binaryFail (z h : Bool → Bool) (inj : Function.Injective z) (start : Bool)
    (k : Nat) : ¬ Visibility.Rec (event z h start k) id := by
  rw [minimum]
  change ¬ (h (z^[k] start) ≠ h (z^[k+2] start))
  rw [Function.iterate_succ_apply',Function.iterate_succ_apply',binarySquare z inj]
  simp

noncomputable def swap (H : Op P) (a b c : P) := s H c (s H a b c)
noncomputable def spin (H : Op P) (a b c : P) :=
  swap H a b c ∘ swap H b c a

theorem pairSwap (h : Axiom H) (room : Room P) {a b c : P}
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    swap H a b c a = b ∧ swap H a b c b = a ∧ swap H a b c c = c := by
  have law := (axiom_iff H).mp h
  have move := (Intermediate.active h room a b c).mpr ⟨ab,ac,bc⟩
  have e : swap H a b c a = b := (law.exchange room).reciprocal ab move.symm rfl
  refine ⟨e,?_,Maintenance.fixL h room c _⟩
  exact (congrArg (swap H a b c) e.symm).trans (law.twice _ _ _)

theorem spins (h : Axiom H) (room : Room P) {a b c : P}
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    spin H a b c a = b ∧ spin H a b c b = c ∧ spin H a b c c = a := by
  obtain ⟨p,q,r⟩ := pairSwap h room ab ac bc
  obtain ⟨x,y,z⟩ := pairSwap h room bc ab.symm ac.symm
  simp [spin,p,q,r,x,y,z]

theorem threeWin (h : Axiom H) (room : Room P) {a b c : P}
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (k : Nat) :
    Visibility.Rec (event (spin H a b c) id a k) id := by
  rw [minimum]
  let f := spin H a b c
  have injSwap (i j l : P) : Function.Injective (swap H i j l) :=
    Function.LeftInverse.injective (show Function.LeftInverse (swap H i j l) (swap H i j l)
      from ((axiom_iff H).mp h).twice _ _)
  have inj : Function.Injective f := (injSwap a b c).comp (injSwap b c a)
  change f^[k] a ≠ f^[k+2] a
  rw [Function.iterate_add_apply]
  apply (inj.iterate k).ne
  obtain ⟨p,q,_⟩ := spins h room ab ac bc
  change a ≠ spin H a b c (spin H a b c a)
  rwa [p,q]

#print axioms binaryFail
#print axioms spins
#print axioms threeWin
end Acquisition
