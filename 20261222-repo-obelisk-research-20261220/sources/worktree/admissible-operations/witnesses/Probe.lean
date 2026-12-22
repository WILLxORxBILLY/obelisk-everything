import Obelisk
import Supply
namespace Witness
open Supply
set_option maxRecDepth 20000
set_option maxHeartbeats 16000000

-- Any finite derivation, even retaining all intermediates.
inductive Built {X : Type} (B : X → X → Bool) (add : X → X → X)
    (seeded : X → Prop) : X → Prop
  | start (x) (h : seeded x) : Built B add seeded x
  | act {x y} (p : Built B add seeded x) (q : Built B add seeded y)
      (h : B x y = true) : Built B add seeded (add y x)

theorem silent {X : Type} {B : X → X → Bool} {add : X → X → X}
    {seeded : X → Prop} {r x : X}
    (lin : ∀ y z, B (add y z) r = (B y r != B z r))
    (base : ∀ y, seeded y → B y r = false)
    (made : Built B add seeded x) : B x r = false := by
  induction made with
  | start y h => exact base y h
  | act _ _ _ ih jh => rw [lin,ih,jh]; rfl

theorem excluded {X : Type} {B : X → X → Bool} {add : X → X → X}
    {seeded : X → Prop} {r : X} (f : X → Bool) (hit : f r = true)
    (lin : ∀ y z, B (add y z) r = (B y r != B z r))
    (base : ∀ y, seeded y → B y r = false) :
    ¬ ∃ x, Built B add seeded x ∧ B x = f := by
  rintro ⟨x,h,rfl⟩
  rw [silent lin base h] at hit
  contradiction

-- An output isolates the actor exactly when all outsider bits cancel.
theorem twin (u v : Bool) :
    ((u != v) = false ↔ u = v) ∧
    (opening u v = true ↔ u = true ∧ v = false) := by
  rw [Supply.onset, Obelisk.BinarySign.crossing_eq_and]
  cases u <;> cases v <;> decide

def IsDual {I X : Type} [DecidableEq I] (B : X → X → Bool)
    (v : I → X) (x : X) (i : I) := ∀ j, B x (v j) = decide (i = j)

theorem twoHits {I X : Type} [DecidableEq I] {B : X → X → Bool}
    {v : I → X} {x : X} {j k : I} (ne : j ≠ k)
    (p : B x (v j) = true) (q : B x (v k) = true) :
    ∀ i, ¬ IsDual B v x i := by
  intro i h
  rw [h] at p q
  exact ne ((of_decide_eq_true p).symm.trans (of_decide_eq_true q))

-- v is the new frame, old is the target before the exchange a → b.
-- Both endpoints b,k of every new contact still see a.
theorem freshExcludesDual {I X : Type} [DecidableEq I] {B : X → X → Bool}
    {v : I → X} {a b k : I} (ab : a ≠ b) (ak : a ≠ k)
    (symm : ∀ x y, B x y = B y x) (old : X)
    (law : ∀ y, B (v b) y = (B old y != B (v a) y))
    (self : B (v a) (v a) = false) (permit : B old (v a) = true)
    (off : B old (v k) = false) (on : B (v b) (v k) = true) :
    (∀ i, ¬ IsDual B v (v b) i) ∧ (∀ i, ¬ IsDual B v (v k) i) := by
  have keep : B (v b) (v a) = true := by rw [law,permit,self]; rfl
  have h : B (v a) (v k) = true := by
    rw [law,off] at on
    cases e : B (v a) (v k) <;> simp_all
  exact ⟨twoHits ak keep on,
    twoHits ab ((symm _ _).trans h) ((symm _ _).trans on)⟩

-- Freshness in both mirrored frames cannot hold for one successor.
theorem incompatible {I : Type} {a b c d : I} (ab : a ≠ b)
    (old : I → I → Bool) (symm : ∀ i j, old i j = old j i)
    (positive : old a b = true) (fresh : old c d = false)
    (primal : c = b ∨ d = b) (dual : c = a ∨ d = a) : False := by
  rcases primal with h|h <;> rcases dual with k|k
  · exact ab (k.symm.trans h)
  · rw [h,k,symm,positive] at fresh; contradiction
  · rw [h,k,positive] at fresh; contradiction
  · exact ab (k.symm.trans h)

def g : List Nat := [102,121,193,130,34,211,167,108]
def image (rows : List Nat) (m : Nat) := (List.range rows.length).foldl
  (fun r i => if m.testBit i then r ^^^ rows.getD i 0 else r) 0
def radical := [0,69,187,254]
theorem exactKernel : (List.range 256).filter (fun m => image g m == 0) = radical := by
  decide +kernel

abbrev K := Bool × Bool
def vector (x : K) := (if x.1 then 69 else 0 : Nat) ^^^ (if x.2 then 187 else 0)
def seen (x : K) := image g (vector x)
theorem invisible (x : K) : seen x = 0 := by
  rcases x with ⟨a,b⟩
  cases a <;> cases b <;> decide +kernel

theorem collisionK : ¬ (∃ d : {y // ∃ x, seen x = y} → K,
    ∀ x, d ⟨seen x,x,rfl⟩ = x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : (true,true) ≠ (false,false)) (h _ _ (by rw [invisible,invisible]))

theorem repairK {Y : Type} (r : K → Y) :
    (∃ d : {y // ∃ x, (seen x,r x) = y} → K,
      ∀ x, d ⟨(seen x,r x),x,rfl⟩ = x) ↔ Function.Injective r := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => h _ _ (Prod.ext (by rw [invisible,invisible]) e),
    fun h _ _ e => h (congrArg Prod.snd e)⟩

theorem oneFails (r : K → Bool) :
    ¬ (∃ d : {y // ∃ x, (seen x,r x) = y} → K,
      ∀ x, d ⟨(seen x,r x),x,rfl⟩ = x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have inj : Function.Injective r := fun _ _ e => h _ _ (Prod.ext (by rw [invisible,invisible]) e)
  have p := inj.ne (by decide : (false,false) ≠ (false,true))
  have q := inj.ne (by decide : (false,false) ≠ (true,false))
  have t := inj.ne (by decide : (false,true) ≠ (true,false))
  revert p q t
  cases r (false,false) <;> cases r (false,true) <;> cases r (true,false) <;> decide

-- Two extra rows agree with bits zero and one on the original space.
def ext : List Nat := [358,633,193,130,34,211,167,108,513,258]
def dual : List Nat := [510,581,995,641,609,597,951,589,69,254]
def frame := seed ++ [256,512]
def record (x : Fin 256) := (image g x.val, x.val % 4)
def back (y : Nat × Nat) := image dual (y.1 + 256*y.2)
theorem decodeAll : ∀ x : Fin 256, back (record x) = x.val := by decide +kernel
theorem twoAttain : ∃ d : {y // ∃ x, record x = y} → Fin 256,
    ∀ x, d ⟨record x,x,rfl⟩ = x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  apply Fin.ext
  rw [← decodeAll x, ← decodeAll y, e]

-- Columns of the inverse are charges of the full ten-dimensional space.
theorem extension : (dual.map (image ext) = frame ∧ frame.map (image dual) = dual) := by
  decide +kernel

-- Updated tests on (69,187) are propagated by the actor-side XOR.
def initial : List Nat := [3,2,1,2,2,2,1,2]
def block := lap.take 2 ++ [(2,3),(6,3),(0,3),(1,3)] ++ lap.drop 2
def run := (List.replicate 6 block).flatten
def missing : List Nat → List Edge → Bool
  | v, [] => v == initial
  | v, e::w => !v.contains 0 && missing (change v (e.2,e.1)) w
theorem missingAll : (run.length == 168 && missing initial run) = true := by decide +kernel

def v1 := change seed (1,3)
def v2 := change v1 (3,5)
theorem production : (contact seed (1,3) && !contact seed (3,5) && contact v1 (3,5)
    && image g 42 == 40 && v2.getD 5 0 == 42 &&
    v2.map (positive 42) == [false,false,false,true,false,false,false,false] &&
    !((List.range 8).any fun k => !contact v1 (5,k) && contact v2 (5,k))) = true := by
  decide +kernel

-- The dual reversal acts by exactly the same guarded operation.
def guard (d : List Nat) (a b : Nat) :=
  let r := image ext (d.getD b 0)
  (List.range 10).foldl (fun c i => c != (r.testBit i && (d.getD a 0).testBit i)) false
def paired : List Nat → List Edge → Bool
  | d, [] => d == dual
  | d, e::w => guard d e.1 e.2 && paired (change d (e.2,e.1)) w
theorem reverseSix :
    (audit (0,1) seed (detour ++ detour) 6 && paired dual (detour ++ detour)) = true := by
  decide +kernel

-- A two-bit determinant, evaluated on the restrictions of the duals to K.
def cross (u v : Nat) :=
  (u.testBit 0 && v.testBit 1) != (u.testBit 1 && v.testBit 0)
theorem detGuard : ∀ u v : Fin 4, u.val ≠ 0 → v.val ≠ 0 →
    (cross u.val v.val = true ↔ u.val ^^^ v.val ≠ 0) := by decide +kernel

def mirrored : List Nat → List Edge → Bool
  | f, [] => f == initial
  | f, e::w => cross (f.getD e.1 0) (f.getD e.2 0) &&
    mirrored (change f (e.2,e.1)) w
theorem fullMirror : (mirrored initial run && audit (0,1) seed run 24) = true := by
  decide +kernel

-- A row in the 28 unknown pairings, ordered (0,1),...,(6,7).
def indices := (List.range 8).flatMap fun i =>
  ((List.range 8).filter fun j => i < j).map fun j => (i,j)
def wedge (u v : Nat) := indices.zipIdx.foldl (fun r t =>
  let i := t.1.1
  let j := t.1.2
  if (u.testBit i && v.testBit j) != (u.testBit j && v.testBit i)
    then r + 2^t.2 else r) 0
def equations : List Nat → List Edge → List Nat
  | _, [] => []
  | f, e::w => wedge (f.getD e.1 0) (f.getD e.2 0) ::
    equations (change f (e.2,e.1)) w
def take31 := equations seed (run.take 31)
def cert : List Nat := [1, 1030, 52, 1445997374, 1164331564, 25165825, 1462774538, 2, 36, 1221018904, 1312520244, 27335689, 1461524226, 4, 1255089200, 2048, 1599502090, 1749492736, 519531558, 1412124946, 8, 1062892290, 1101140524, 519531814, 564477484, 4096, 1120539184, 8192]
theorem forcesAllPairs : (indices.length = 28 ∧ take31.length = 31 ∧
    cert.map (image take31) = (List.range 28).map (fun i => 2^i)) := by decide +kernel

def D : List Nat := [254,69,187,69,69,69,187,69]
def joinRows (x y : List Nat) :=
  (x.zipIdx.map fun t => t.1 + 256*2^t.2) ++ (y.zipIdx.map fun t => 256*t.1 + 2^t.2)
def joint := joinRows g D
def inverse := joinRows D g
theorem jointInverse :
    ((List.range 8).all (fun i => (List.range 8).all (fun j =>
     ((D.getD i 0).testBit j == cross (initial.getD i 0) (initial.getD j 0)))) = true ∧
     joint.map (image inverse) = (List.range 16).map (fun i => 2^i) ∧
     inverse.map (image joint) = (List.range 16).map (fun i => 2^i)) := by decide +kernel

-- Inputs are the formal coefficients of eight primal and eight dual charges.
-- The comparison map M has the inverse N just checked on the basis above.
theorem jointRecovery {X Y : Type} (M N : X → X) (left : ∀ x, N (M x) = x)
    (state : X → Y) :
    (∃ d : {y // ∃ x, state x = y} → X,
       ∀ x, d ⟨state x,x,rfl⟩ = M x) ↔ Function.Injective state := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    rw [← left x, ← left y, h x y e]
  · intro h x y e
    exact congrArg M (h e)

theorem jointAttains {X : Type} (M N : X → X) (left : ∀ x, N (M x) = x) :
    ∃ d : {y // ∃ x, M x = y} → X, ∀ x, d ⟨M x,x,rfl⟩ = x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  rw [← left x, ← left y, e]

-- A bystander already present can become the witness while a contact opens.
theorem bystander :
    (let w := change seed (1,5)
     contact seed (1,5) && !contact seed (5,3) && contact w (5,3) &&
     w.getD 4 0 == 16 && image g 16 == 34 &&
     w.map (positive 16) == [false,true,false,false,false,false,false,false]) = true := by
  decide +kernel

-- The 72 and 168 step loops make the same first three moves.
def straight := lap ++ lap ++ lap
def forward (choice : Bool) := if choice then straight else run
def physical (w : List Edge) := (w.foldl change seed,
    w.foldl (fun f e => change f (e.2,e.1)) seed)
def visible (choice : Bool) := physical ((forward choice).take 3)
def following (choice : Bool) := (forward choice).getD 3 (9,9)
theorem bothCycles :
    (mirrored initial straight && audit (0,1) seed straight 0 &&
     (straight.take 3 == run.take 3) &&
     (physical straight == (seed,seed)) && (physical run == (seed,seed)) &&
     (following true == (3,6)) && (following false == (6,3))) = true := by
  decide +kernel

theorem samePhysicalFork : ¬ (∃ d : {y // ∃ t, visible t = y} → Edge,
    ∀ t, d ⟨visible t,t,rfl⟩ = following t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide +kernel : following true ≠ following false)
    (h _ _ (by decide +kernel))

theorem forkMinimum {Y : Type} (r : Bool → Y) :
    (∃ d : {y // ∃ t, (visible t,r t) = y} → Edge,
      ∀ t, d ⟨(visible t,r t),t,rfl⟩ = following t) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide +kernel : following true ≠ following false)
      (h _ _ (Prod.ext (by decide +kernel : visible true = visible false) e))
  · intro h x y e
    have k := congrArg Prod.snd e
    change r x = r y at k
    cases x <;> cases y <;> simp_all

theorem forkAttain : ∃ d : {y // ∃ t, (visible t,t) = y} → Edge,
    ∀ t, d ⟨(visible t,t),t,rfl⟩ = following t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg following (congrArg Prod.snd e)

-- Read a single linear functional of the unknown input. The supplied 'difference'
-- laws say that equal profiles or answers have zero difference, in both directions.
theorem testCriterion {X R : Type} (add : X → X → X) (zero : X)
    (read : X → R) (f : X → Bool)
    (pr : ∀ x y, read x = read y ↔ read (add x y) = read zero)
    (pf : ∀ x y, f x = f y ↔ f (add x y) = f zero) :
    (∃ d : {y // ∃ x, read x = y} → Bool,
     ∀ x, d ⟨read x,x,rfl⟩ = f x) ↔ ∀ r, read r = read zero → f r = f zero := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h r e => h r zero e, fun h x y e => (pf x y).mpr (h _ ((pr x y).mp e))⟩

theorem missingTest {X R : Type} (read : X → R) (f : X → Bool) (r zero : X)
    (eq : read r = read zero) (ne : f r ≠ f zero) :
    ¬ (∃ d : {y // ∃ x, read x = y} → Bool, ∀ x, d ⟨read x,x,rfl⟩ = f x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => ne (h r zero eq)

theorem testBit {X R : Type} (read : X → R) (f : X → Bool) :
    ∃ d : {y // ∃ x, (read x,f x) = y} → Bool,
        ∀ x, d ⟨(read x,f x),x,rfl⟩ = f x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ h => congrArg Prod.snd h

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms silent
#print axioms excluded
#print axioms twin
#print axioms twoHits
#print axioms freshExcludesDual
#print axioms incompatible
#print axioms exactKernel
#print axioms invisible
#print axioms collisionK
#print axioms repairK
#print axioms oneFails
#print axioms decodeAll
#print axioms twoAttain
#print axioms extension
#print axioms missingAll
#print axioms production
#print axioms reverseSix
#print axioms detGuard
#print axioms fullMirror
#print axioms forcesAllPairs
#print axioms jointInverse
#print axioms jointRecovery
#print axioms jointAttains
#print axioms bystander
#print axioms bothCycles
#print axioms samePhysicalFork
#print axioms forkMinimum
#print axioms forkAttain
#print axioms testCriterion
#print axioms missingTest
#print axioms testBit
end Witness
