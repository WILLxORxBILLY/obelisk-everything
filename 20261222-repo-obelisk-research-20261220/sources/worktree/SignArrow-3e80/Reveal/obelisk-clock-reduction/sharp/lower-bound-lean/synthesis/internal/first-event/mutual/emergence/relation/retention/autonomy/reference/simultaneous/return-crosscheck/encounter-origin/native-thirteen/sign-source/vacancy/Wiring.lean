import Contact
namespace Vacancy
open BoundaryFoundation Relational FirstVisit
open CommonOnly (I idx)
open ObeliskV6.Bridges.QuaternionClass (Q)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

-- Visible value of the final right register for the four exhibited programs.
def program (k : K) (x y v f : V) : V :=
  let a := F x y
  let l := F v y
  match k.val with
  | 0 => xor a (F (xor l (F v a)) y)
  | 1 => xor a (F l y)
  | 2 => xor (xor a l) (F f y)
  | _ => Charge.ref x y v f

def pin (k : K) (x y : V) (q : Q) : V :=
  let z := Native.picture x y (q,false)
  program k x y z.v.1 (Pulse.color x (Pulse.sense x y z.v.2))

theorem rows : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ k : K, ∀ i : I,
    lamp k i=false →
    pin k x y (C (rep i))≠0 ∧
    ∀ c, lamp k (action i c)=compare x y (pin k x y (C (rep i))) c := by
  decide +kernel

theorem realizes (x y : V) (hx : x≠0) (hy : y≠0) (d : x≠y) (k : K) :
    wired (latch k) x y (fun w => pin k x y (C w)) := by
  intro w h
  obtain ⟨a,b⟩ := rows x y hx hy d k (idx w) h
  dsimp only
  rw [productRep w]
  refine ⟨a,fun c => ?_⟩
  rw [latch,CommonOnly.splits w [c]]
  exact b c

theorem lastReference (x y : V) (hx : x≠0) (hy : y≠0) (d : x≠y) (k : K) (w : W) :
    (latch k w=false ∧ pin k x y (C w)=y) ↔ w=last k := by
  rw [← terminal]
  have e := realizes x y hx hy d k
  constructor
  · rintro ⟨h,q⟩
    obtain ⟨nz,f⟩ := e w h
    have a := (trichotomy _ _ _ hx hy d nz).2.2.mpr q
    exact ⟨h,(f false).trans a.1,(f true).trans a.2⟩
  · rintro ⟨h,b,c⟩
    obtain ⟨nz,f⟩ := e w h
    exact ⟨h,(trichotomy _ _ _ hx hy d nz).2.2.mp
      ⟨(f false).symm.trans b,(f true).symm.trans c⟩⟩

-- A conditional test involving no comparison at the return and no assumed polarity.
theorem consequence (m : M) (x y : V) (r : W → V) (hx : x≠0) (hy : y≠0) (d : x≠y)
    (h : Doubles m) (p : Holds m) (o : m []=false) (s : m B=false) (t : wired m x y r) :
    (∀ w, openAt m w → r w≠y) ↔
      Reads (State m) (Future (origin false)) := by
  obtain ⟨a,b,_⟩ := physicalCriterion m x y r hx hy d h p o s t
  rw [b,necessity m a,bySource a]

theorem inside (s : Native.Seed) (w : W) :
    (∀ alt : Bool, (Twin.walk s alt w).1.e.1≠0) ↔ Can false w := by
  have r (b : Bool) : (Twin.walk s b w).1.e.1≠0 ↔ Charge.traceMark b w=true := by
    rw [Twin.allWords,← Charge.matching]
    have k : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ z : Bool,
        (Native.picture x y (q,z)).e.1≠0 ↔ z=true := by decide +kernel
    exact k _ _ s.lit.1 s.lit.2.1 s.lit.2.2 (C w) (Charge.traceMark b w)
  rw [← native]
  exact ⟨fun h b => (r b).mp (h b),fun h b => (r b).mpr (h b)⟩

theorem allEquivalent (m : M) (h : Admissible m) :
    (OneSource m ↔ m=expected) ∧
    (Justified m ↔ m=expected) ∧
    (Live m ↔ m=expected) ∧
    (Reads (State m) (Future (origin false)) ↔ m=expected) ∧
    (m baba=false ↔ m=expected) ∧
    (Turn4 m 2 ↔ m=expected) := by
  refine ⟨bySource h,noFresh h,(persistence h).trans (bySource h),
    (necessity m h).trans (bySource h),?_,?_⟩
  · constructor
    · intro b
      have d : chooseIndex m=3 :=
        (by decide +kernel : ∀ k : K, latch k baba=false → k=3) _ (by rw [← classify h];exact b)
      exact (classify h).trans ((congrArg latch d).trans late)
    · rintro rfl
      rfl
  · constructor
    · intro t
      have f := (hits (chooseIndex m) 2).mp (by rw [← classify h];exact t)
      have d : chooseIndex m=3 := Fin.ext f.symm
      exact (classify h).trans ((congrArg latch d).trans late)
    · rintro rfl
      rw [← late,hits]
      rfl
end Vacancy
