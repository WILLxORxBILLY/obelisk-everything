import During

namespace Count
open ObeliskV6.Bridges.ExchangeSelectors
open Return Privilege Joint
variable {m : Machine} {x : X} {D : Type}
def observable (m : Machine) (x : X) (f : Nat → D) :=
  Reads (Joint.actual m x) (fun w => f w.length)

-- Any equal endpoints can be prefixed with a common list of arbitrary length.
theorem translate {f : Nat → D} (obs : observable m x f)
    {u v : Path} (eq : Joint.actual m x u = Joint.actual m x v) (n : Nat) :
    f (n + u.length) = f (n + v.length) := by
  let w : Path := List.replicate n 0
  have h : Joint.actual m x (w ++ u) = Joint.actual m x (w ++ v) := by
    rw [Auxiliary.at_append,Auxiliary.at_append,eq]
  have a := (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x)
    (fun a => f a.length)).mp obs _ _ h
  simpa only [List.length_append,w,List.length_replicate] using a

theorem constant (r : Reuse m x) {f : Nat → D} (obs : observable m x f)
    (bad : ¬ m.Regular) : ∀ n, f n = f 0 := by
  have stepEq (n : Nat) : f (n+1) = f (n+2) := by
    apply Classical.byContradiction
    intro ne
    have each (i j k : Key) : Pass m x i j k := by
      apply (decode _ _ _ _).mpr
      exact ⟨fun h => ne (translate obs (u := [i]) (v := [j,k]) h n),
        fun h => ne (translate obs (u := [i]) (v := [k,j]) h n)⟩
    exact bad ((classification r).2.1.mp ⟨each _ _ _,each _ _ _,each _ _ _⟩)
  have after (n : Nat) : f (n+1) = f 1 := by
    induction n with
    | zero => rfl
    | succ n ih => exact (stepEq n).symm.trans ih
  obtain ⟨y,hy⟩ := m.p.2.2 x
  have full : ∃ w, Joint.actual m x w = y := by
    rcases some_pass r with h|h|h
    · exact orbit_full (by unfold perm; decide) h y
    · exact orbit_full (by unfold perm; decide) h y
    · exact orbit_full (by unfold perm; decide) h y
  obtain ⟨w,hw⟩ := full
  have loop : Joint.actual m x (0::w) = Joint.actual m x [] := by
    change m.P (Joint.actual m x w) = x
    rw [hw,hy]
  have zero := (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x)
    (fun a => f a.length)).mp obs _ _ loop
  rintro (_|n)
  · rfl
  · exact (after n).trans ((after w.length).symm.trans zero)

theorem period (r : Reuse m x) {f : Nat → D} (obs : observable m x f) (n : Nat) :
    f (n+2) = f n := by
  by_cases reg : m.Regular
  · have ok := m.regular_iff.mpr reg
    have a := translate obs ((same m ok x [0,0] [0,1,0,1]).mpr (by decide +kernel)) n
    have b := translate obs ((same m ok x [0,0,0,0] []).mpr (by decide +kernel)) n
    exact a.trans b
  · exact (constant r obs reg _).trans (constant r obs reg _).symm

-- The borrowed register may have arbitrary state space and arbitrary dynamics.
-- Only the state still present when the history ends matters.
def returnsLoan (m : Machine) (x : X) (f : Nat → D) :=
  ∃ reset : X × D → X × D,
    (∀ a b, reset a = reset b → a = b) ∧
    ∀ w, reset (Joint.actual m x w, f w.length) = (Joint.actual m x w, f 0)

theorem recover {f : Nat → D} (h : returnsLoan m x f) : observable m x f := by
  obtain ⟨reset,inj,ok⟩ := h
  apply (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x) (fun a => f a.length)).mpr
  intro u v e
  exact congrArg Prod.snd (inj _ _ ((ok u).trans (by rw [e,ok])))

theorem force (r : Reuse m x) {f : Nat → D} (h : returnsLoan m x f)
    (live : ∃ n, f n ≠ f 0) : Reads (Joint.actual m x) During.parity ∧
      m.Regular ∧ f 1 ≠ f 0 ∧ ∀ n, f (n+2) = f n := by
  obtain ⟨n,ne⟩ := live
  have obs := recover h
  have reg := Classical.byContradiction (fun bad => ne (constant r obs bad n))
  refine ⟨(During.parityIff r).mpr reg,reg,?_,period r obs⟩
  intro e
  have all (k : Nat) : f k = f 0 ∧ f (k+1) = f 0 := by
    induction k with
    | zero => exact ⟨rfl,e⟩
    | succ k h => exact ⟨h.2,(period r obs k).trans h.1⟩
  exact ne (all n).1

-- A binary witness for the converse, with no choice of a particular command.
def alt : Nat → Bool
  | 0 => false
  | n+1 => !(alt n)

theorem alt_eq (w : Path) : alt w.length = During.parity w := by
  have last (v : Path) (i : Key) (b : Bool) :
      During.toggle (v ++ [i]) b = !(During.toggle v b) := by
    induction v generalizing b with
    | nil => rfl
    | cons k v ih => exact ih (!b)
  induction w with
  | nil => rfl
  | cons i w ih =>
    unfold During.parity at *
    rw [List.length_cons,alt,List.reverse_cons,last,ih]

theorem exactCriterion (r : Reuse m x) :
    m.Regular ↔ ∃ f : Nat → Bool, returnsLoan m x f ∧ ∃ n, f n ≠ f 0 := by
  constructor
  · intro reg
    obtain ⟨reset,inv,ok⟩ := (During.cleanup r).mpr reg
    refine ⟨alt,⟨reset,fun a b h => ?_,fun w => ?_⟩,1,by decide⟩
    · exact (inv a).symm.trans ((congrArg reset h).trans (inv b))
    · rw [alt_eq]; exact ok w
  · rintro ⟨f,h,n⟩
    exact (force r h n).2.1

theorem tooMuch (r : Reuse m x) {f : Nat → D} (ne : f 2 ≠ f 0) :
    ¬ returnsLoan m x f := fun h => ne (period r (recover h) 0)
end Count
#print axioms Count.force
#print axioms Count.exactCriterion
#print axioms Count.tooMuch
