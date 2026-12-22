import Obelisk
namespace FromOther
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
local instance pairAll (p : Bool × Bool → Prop) [DecidablePred p] :
    Decidable (∀ z, p z) :=
  decidable_of_iff (∀ x y, p (x,y)) ⟨fun h z => h z.1 z.2, fun h a b => h (a,b)⟩

local instance fourAll (p : Bool × Bool × Bool × Bool → Prop) [DecidablePred p] :
    Decidable (∀ z, p z) :=
  decidable_of_iff (∀ x y a b, p (x,y,a,b))
    ⟨fun h z => h z.1 z.2.1 z.2.2.1 z.2.2.2, fun h a b c d => h (a,b,c,d)⟩

abbrev W := List Bool
abbrev aa : W := [false,false]
abbrev bb : W := [true,true]
abbrev abab : W := [false,true,false,true]
variable {X : Type}
def future (d : W → X) (p : W) := fun t => d (p ++ t)
def D (d : W → X) := ∀ p, future d (p ++ aa) = future d (p ++ bb) ∧
    future d (p ++ aa) = future d (p ++ abab)
def R (d : W → X) := ∃ w, future d (w ++ aa) = future d []
def L (d : W → X) := future d [] ≠ future d aa
def run (U : X → Bool → X) (s : X) (w : W) := w.foldl U s
theorem join (U : X → Bool → X) (s : X) (p t : W) :
    run U s (p ++ t) = run U (run U s p) t := List.foldl_append
theorem same (U : X → Bool → X) (s : X) (p t : W) :
    future (run U s) p = future (run U s) t ↔ run U s p = run U s t := by
  constructor
  · intro h
    simpa only [future,List.append_nil] using congrFun h []
  · intro h
    funext z
    simp only [future,join,h]
theorem noReturnLive (d : W → X) (h : ¬ R d) : L d :=
  fun eq => h ⟨[],eq.symm⟩

-- The strong unique-other interpretation, with the additional update choice.
theorem literalOther (U : X → X) (h : OneOther.Law U) (x : X) :
    U x ≠ x ∧ U (U x) = x := ⟨OneOther.other h x,OneOther.twice h x⟩

-- Static charge and comparison. The observed row identifies the present charge.
theorem profile (x y : G) :
    (∀ t, chiB t x = chiB t y) ↔ x = y := by
  constructor
  · intro h
    have hx := h gX
    have hz := h gZ
    exact Prod.ext (by simpa [chiB,gX] using hx) (by simpa [chiB,gZ] using hz)
  · rintro rfl t; rfl

def tag (b : Bool) := if b then gZ else gX
def update (copy : Bool) (x q : G) : G :=
  if copy && chiB x q then q else add x q
def move (copy : Bool) (x : G) (b : Bool) := update copy x (tag b)
def four (copy : Bool) := run (move copy) gXZ

theorem staticFacts : chiB gX gZ = true ∧ (∀ x, chiB x x = false) ∧
    (∀ x y, chiB x y = chiB y x) ∧
    (∀ x q, q ≠ zero → update false x q ≠ x ∧ update true x q ≠ x) ∧
    (∀ x q, chiB x q = false → update false x q = update true x q) := by
  decide +kernel

theorem symmetricUpdate (e : G → G)
    (keep : ∀ x y, chiB (e x) (e y) = chiB x y) (onto : ∀ y, ∃ x, e x = y)
    (k : Bool) (x q : G) :
    update k (e x) (e q) = e (update k x q) := by
  have linear : ∀ i j t, chiB t (add i j) = (chiB t i ^^ chiB t j) := by decide +kernel
  have f : add (e x) (e q) = e (add x q) := by
    apply (profile _ _).mp
    intro t
    obtain ⟨s,rfl⟩ := onto t
    rw [linear,keep,keep,keep,linear]
  unfold update
  rw [keep,f]
  split <;> rfl

theorem translated : D (four false) ∧ R (four false) ∧ ¬ L (four false) := by
  have h : ∀ x, run (move false) x aa = x ∧ run (move false) x bb = x ∧
      run (move false) x abab = x := by decide +kernel
  refine ⟨?_,⟨[],(same _ _ _ _).mpr rfl⟩,fun l => l ((same _ _ _ _).mpr rfl)⟩
  intro p
  unfold four
  rw [same,same,join,join,join]
  exact ⟨(h _).1.trans (h _).2.1.symm,(h _).1.trans (h _).2.2.symm⟩

theorem copied : ¬ D (four true) ∧ ¬ R (four true) ∧ L (four true) := by
  have deny : ¬ R (four true) := by
    rintro ⟨w,h⟩
    have t := (same _ _ _ _).mp h
    rw [join] at t
    have f : ∀ x, run (move true) x aa ≠ gXZ := by decide +kernel
    exact f _ t
  refine ⟨fun h => ?_,deny,noReturnLive _ deny⟩
  exact (by decide +kernel : four true ([] ++ aa) ≠ four true ([] ++ abab))
    ((same _ _ _ _).mp (h []).2)

-- All four combinations with a live double. The same input and output types,
-- initial state, projection and charge comparison are used throughout.
abbrev Cell := Bool × Bool × Bool × Bool
def origin : Cell := (false,false,false,false)
def advance (k r : Bool) (t : Cell) (b : Bool) : Cell :=
  let (x,y,s,h) := t
  let u := if r then !h else true
  if b then (x,!y,s ^^ y ^^ (k && x),u) else (!x,y,s ^^ x,u)
def obs (k r : Bool) := run (advance k r) origin
theorem realChanges (k r : Bool) : ∀ t b,
    advance k r t b ≠ t ∧ advance k r t false ≠ advance k r t true ∧
    advance k r (advance k r t b) b ≠ t ∧
    run (advance k r) t aa = run (advance k r) t bb := by
  cases k <;> cases r <;> decide +kernel
theorem common_iff (k r : Bool) : D (obs k r) ↔ k = true := by
  constructor
  · intro h
    have t := (same _ _ _ _).mp (h []).2
    have f : ∀ i j, run (advance i j) origin ([] ++ aa) =
        run (advance i j) origin ([] ++ abab) → i = true := by decide +kernel
    exact f k r t
  · rintro rfl p
    unfold obs
    rw [same,same,join,join,join]
    have h : ∀ j t, run (advance true j) t aa = run (advance true j) t abab := by decide +kernel
    exact ⟨(realChanges true r _ false).2.2.2,h r _⟩
theorem return_iff (k r : Bool) : R (obs k r) ↔ r = true := by
  constructor
  · rintro ⟨w,eq⟩
    have t := (same _ _ _ _).mp eq
    rw [join] at t
    have h : ∀ i j x, run (advance i j) x aa = origin → j = true := by decide +kernel
    exact h _ _ _ t
  · rintro rfl
    exact ⟨aa,(same _ _ _ _).mpr (by cases k <;> rfl)⟩
theorem live (k r : Bool) : L (obs k r) :=
  fun h => (realChanges k r origin false).2.2.1 ((same _ _ _ _).mp h).symm

def verdict (p : Bool × Bool) : Prop × Prop := (D (obs p.1 p.2), R (obs p.1 p.2))
theorem repair {Y : Type} (read : Bool × Bool → Y) :
    (∃ dec : {y // ∃ p, read p = y} → Prop × Prop,
      ∀ p, dec ⟨read p,p,rfl⟩ = verdict p) ↔ Function.Injective read := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h p q v
    have a := congrArg Prod.fst (h p q v)
    have b := congrArg Prod.snd (h p q v)
    simp only [verdict,common_iff,return_iff] at a b
    exact Prod.ext (by simpa using a) (by simpa using b)
  · intro h p q v
    exact congrArg verdict (h v)

-- A stronger optional assumption identifies the static pairing with the
-- commutator. Even the guarded refinement law leaves the common double open.
theorem square_iff (q : G → Bool) (h : isRefinement q = true) (n : q zero = false) :
    (q gX = q gZ ∧ q gX = q gXZ) ↔ (q gX = true ∧ q gZ = true) := by
  have hz := refinements_all q h n gXZ
  simp only [refine,gXZ] at hz
  unfold gXZ
  rw [hz]
  cases q gX <;> cases q gZ <;> decide

-- All four cases fit the very same binary answer set.
def lamp (t : Cell) := !t.1 && !t.2.1 && (t.2.2.1 == t.2.2.2)
variable {Y : Type}
def showCharge (j : Bool → Y) (k r : Bool) (w : W) := j (lamp (obs k r w))

theorem post {u v : W} {d : W → X} (j : X → Y) (eq : future d u = future d v) :
    future (j ∘ d) u = future (j ∘ d) v :=
  funext (fun t => congrArg j (congrFun eq t))
theorem probeAA (k r : Bool) : lamp (obs k r aa) = !r := by
  cases k <;> cases r <;> rfl
theorem probeABAB (k r : Bool) : lamp (obs k r abab) = (k ^^ r) := by
  cases k <;> cases r <;> rfl

theorem another (j : Bool → Y) (hj : Function.Injective j) (k r : Bool) :
    D (showCharge j k r) ↔ k = true := by
  constructor
  · intro h
    have e := hj (show j (lamp (obs k r aa)) = j (lamp (obs k r abab)) from
      (by simpa only [future,showCharge,List.nil_append,List.append_nil] using
        congrFun (h []).2 []))
    rw [probeAA,probeABAB] at e
    cases k <;> cases r <;> first | rfl | contradiction
  · intro h p
    have a := (common_iff k r).mpr h p
    exact ⟨post (j ∘ lamp) a.1, post (j ∘ lamp) a.2⟩

theorem again (j : Bool → Y) (hj : Function.Injective j) (k r : Bool) :
    R (showCharge j k r) ↔ r = true := by
  constructor
  · rintro ⟨w,h⟩
    have s := congrFun h []
    have t := congrFun h aa
    simp only [future,showCharge,obs,List.append_nil,List.nil_append,join] at s t
    have fail : ∀ i b x,
        lamp (run (advance i b) x aa) = lamp origin →
        lamp (run (advance i b) (run (advance i b) x aa) aa) =
          lamp (run (advance i b) origin aa) → b = true := by decide +kernel
    exact fail k r _ (hj s) (hj t)
  · intro h
    obtain ⟨w,t⟩ := (return_iff k r).mpr h
    exact ⟨w,post (j ∘ lamp) t⟩

theorem detectable (j : Bool → Y) (hj : Function.Injective j) (k r : Bool) :
    L (showCharge j k r) := by
  cases r
  · exact noReturnLive _ (fun e => Bool.false_ne_true ((again j hj k false).mp e))
  · intro h
    have v := congrFun h []
    simp only [future,showCharge,List.append_nil] at v
    have a := hj v
    rw [probeAA] at a
    exact Bool.false_ne_true a.symm

theorem anyPair (a b : Y) (ne : a ≠ b) (k r : Bool) :
    ∃ d : W → Y, (∀ w, d w = a ∨ d w = b) ∧
        (D d ↔ k = true) ∧ (R d ↔ r = true) ∧ L d := by
  let j := fun v : Bool => if v then b else a
  have inj : Function.Injective j := by
    intro u v h
    cases u <;> cases v <;> simp_all [j,Ne.symm ne]
  refine ⟨showCharge j k r,?_,another j inj k r,again j inj k r,detectable j inj k r⟩
  intro w
  unfold showCharge
  cases lamp (obs k r w) <;> simp [j]

end FromOther
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms OneOther.twice
#print axioms ObeliskV6.Bridges.RefinementTable.refinements_all
#print axioms FromOther.join
#print axioms FromOther.same
#print axioms FromOther.noReturnLive
#print axioms FromOther.literalOther
#print axioms FromOther.profile
#print axioms FromOther.staticFacts
#print axioms FromOther.symmetricUpdate
#print axioms FromOther.translated
#print axioms FromOther.copied
#print axioms FromOther.realChanges
#print axioms FromOther.common_iff
#print axioms FromOther.return_iff
#print axioms FromOther.live
#print axioms FromOther.repair
#print axioms FromOther.square_iff
#print axioms FromOther.post
#print axioms FromOther.probeAA
#print axioms FromOther.probeABAB
#print axioms FromOther.another
#print axioms FromOther.again
#print axioms FromOther.detectable
#print axioms FromOther.anyPair
