import Obelisk
import Supply
namespace Origin
open Supply
set_option maxRecDepth 20000
set_option maxHeartbeats 18000000

def p : Edge := (1,3)
def q : Edge := (2,6)
def r : Edge := (1,6)
def A := change (change seed p) q
def E := change A r
def X := change E q
def bypass : List Edge := [(0,6),(1,0),(0,6),(1,0),p,q]
def run (v : List Nat) (w : List Edge) := w.foldl change v
def attempt (v : List Nat) (e : Edge) := if contact v e then change v e else v
def legal : List Nat → List Edge → Bool
  | _, [] => true
  | v, e::w => Obelisk.BinarySign.crossing (contact v e) (legal (change v e) w)
theorem legalStep (v : List Nat) (e : Edge) (w : List Edge) :
    legal v (e::w) = (contact v e && legal (change v e) w) := by
  rw [legal, Obelisk.BinarySign.crossing_eq_and]
def trace (v : List Nat) (w : List Edge) := w.scanl change v
def orders := [[p,q,r],[q,p,r],[p,r,q],[q,r,p],[r,p,q],[r,q,p]]
theorem sixPaths :
    (orders.all (fun w => legal seed w && run seed w == E) = true) ∧
    (orders.filter fun w => (trace seed w).contains A) = [[p,q,r],[q,p,r]] ∧
    E = [1,2,4,10,16,32,70,128] := by decide +kernel
theorem indirect :
    legal seed bypass = true ∧ run seed bypass = E ∧
    (trace seed bypass).contains A = false ∧
    (bypass.any fun e => e == r || e == (6,1)) = false := by decide +kernel

-- A stronger rival. Left multiplication by involutions, with an arbitrary associative
-- lift. Even the ordered products agree on every changed position.
theorem detour {T : Type} (mul : T → T → T) (x y z : T)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (xx : ∀ a, mul x (mul x a) = a) (yy : ∀ a, mul y (mul y a) = a) :
    mul (mul y x) (mul x z) = mul y z ∧ mul y (mul y x) = x := by
  rw [assoc,xx,yy]
  exact ⟨rfl,rfl⟩

def loopL : List Edge := [(0,6),(3,6),r,(0,6),(3,6),r]
def loopR : List Edge := [(0,6),(3,6),(7,6),q,(0,6),(3,6),(7,6),q]
def pending : Edge := (0,6)
def chain : List Nat → List Edge → Bool
  | _, [] => true
  | v, e::w =>
    let f := w.headD pending
    contact v e && !contact v f && contact (change v e) f && chain (change v e) w
def incoming (b : Bool) := if b then A else X
def entry (b : Bool) := if b then r else q
def block (b : Bool) := if b then loopR ++ loopL else loopL ++ loopR
theorem twoLoops :
    chain E loopL = true ∧ chain E loopR = true ∧
    run E loopL = E ∧ run E loopR = E ∧
    (trace E loopR).contains A = false ∧ (loopR.contains r = false) ∧
    run E (loopL.take 5) = A ∧ run E (loopR.take 7) = X := by decide +kernel
theorem balanced :
    ∀ b : Bool, (block b).length = 14 ∧ chain E (block b) = true ∧
    run E (block b) = E ∧ run E ((block b).take 13) = incoming b ∧
    (block b).getLast? = some (entry b) := by decide +kernel
theorem appendChain (w t : List Edge) (v : List Nat) (h : t.head? = some pending) :
    chain v (w ++ t) = (chain v w && chain (run v w) t) := by
  induction w generalizing v with
  | nil => simp [run,chain]
  | cons a w ih =>
    have first : (w ++ t).headD pending = w.headD pending := by
      cases w with
      | cons => rfl
      | nil =>
        cases t with
        | nil => rfl
        | cons x xs =>
          simp at h
          subst x
          rfl
    simp only [List.cons_append,chain,first,ih,run,List.foldl_cons,Bool.and_assoc]
def encode : List Bool → List Edge
  | [] => []
  | b::bs => block b ++ encode bs
theorem anyHistory (bs : List Bool) :
    run E (encode bs) = E ∧ chain E (encode bs) = true ∧
    (encode bs).length = 14 * bs.length := by
  induction bs with
  | nil => decide +kernel
  | cons b bs ih =>
    obtain ⟨len,ok,ret,_⟩ := balanced b
    have eq : run E (block b ++ encode bs) = run (run E (block b)) (encode bs) := by
      simp [run]
    simp only [encode,eq,ret,ih.1,List.length_append,len,ih.2.2,List.length_cons]
    refine ⟨trivial,?_,by omega⟩
    cases bs with
    | nil => simpa [encode] using ok
    | cons c cs =>
      have hh : (encode (c::cs)).head? = some pending := by cases c <;> rfl
      rw [appendChain _ _ _ hh,ret,ok,ih.2.1]
      rfl
def now (b : Bool) := (run E (block b),pending)
def later (b : Bool) (w : List Edge) := w.scanl attempt (now b).1
theorem arbitraryFuture (w : List Edge) : later true w = later false w := by
  have h : now true = now false := by decide +kernel
  rw [later,later,h]

-- The last action is 1→6 on one history, 2→6 on the other.
theorem noHistory : ¬ (∃ d : {y // ∃ b, now b = y} → Bool,
    ∀ b, d ⟨now b,b,rfl⟩ = b) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.noConfusion (h true false (by decide +kernel))
theorem minimum {T : Type} (m : Bool → T) :
    (∃ d : {y // ∃ b, (now b,m b) = y} → Bool,
      ∀ b, d ⟨(now b,m b),b,rfl⟩ = b) ↔ m true ≠ m false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false
      (Prod.ext (by decide +kernel : now true = now false) e))
  · intro h i j eq
    have t : m i = m j := congrArg Prod.snd eq
    cases i <;> cases j <;> simp_all

-- Before the last update a single attempted write at 6→4 can leave a physical difference.
def marked (b : Bool) := change (attempt (incoming b) (6,4)) (entry b)
theorem material :
    ∀ b : Bool, contact (attempt (incoming b) (6,4)) (entry b) = true ∧
      contact (marked b) (4,6) = b ∧
      marked b = E.set 4 (if b then 16 else 82) ∧
      change (incoming b) (entry b) = E := by decide +kernel
theorem oneWrite :
    ∃ d : {y // ∃ b, marked b = y} → Bool,
      ∀ b, d ⟨marked b,b,rfl⟩ = b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  rw [← (material i).2.1, ← (material j).2.1, e]

-- If taking a suffix preserves admissibility, an internal state can also start.
theorem suffix {T : Type} (legalRun : List T → Prop)
    (closed : ∀ x xs, legalRun (x::xs) → legalRun xs)
    (xs ys : List T) (h : legalRun (xs ++ ys)) : legalRun ys := by
  induction xs with
  | nil => exact h
  | cons x xs ih => exact ih (closed x _ h)
theorem noSource {T : Type} (rel : T → T → Prop)
    (back : ∀ x y, rel x y → rel y x) (x : T) :
    (¬ ∃ y, rel y x) ↔ ¬ ∃ y, rel x y := by
  constructor <;> rintro h ⟨y,e⟩ <;> exact h ⟨y,back _ _ e⟩
theorem fullCost {T : Type} (m : List Bool → T) (n : Nat)
    (h : ∃ d : {y // ∃ bs : {l : List Bool // l.length = n},
       (run E (encode bs.val),m bs.val) = y} → List Bool,
       ∀ bs, d ⟨(run E (encode bs.val),m bs.val),bs,rfl⟩ = bs.val)
    (x y : List Bool) (hx : x.length = n) (hy : y.length = n)
    (eq : m x = m y) : x = y := by
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  exact h ⟨x,hx⟩ ⟨y,hy⟩ (Prod.ext ((anyHistory x).1.trans (anyHistory y).1.symm) eq)
theorem fullAttain (n : Nat) :
    ∃ d : {y // ∃ bs : {l : List Bool // l.length = n},
       (run E (encode bs.val),bs.val) = y} → List Bool,
       ∀ bs, d ⟨(run E (encode bs.val),bs.val),bs,rfl⟩ = bs.val := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg Prod.snd e


-- All 34 possible incoming exchanges plus a fresh launch.
def places := List.range 8
def sources := E :: (places.flatMap fun i =>
    (places.filter fun j => contact E (i,j)).map fun j => change E (i,j))
def wasA (v : List Nat) := v == A
def probe (v : List Nat) := (contact v (0,6),contact v (4,6))
theorem rawTwo :
    sources.length = 35 ∧
    (sources.all fun v => wasA v == (!(probe v).1 && !(probe v).2)) = true := by
  decide +kernel
theorem rawOne :
    A ∈ sources ∧ (places.all fun i => places.all fun j =>
      sources.any fun v => v != A && contact v (i,j) == contact A (i,j)) = true := by
  decide +kernel

abbrev Trial := {v // v ∈ sources}
def Recover {S T U : Type} (read : S → T) (answer : S → U) : Prop :=
  ∃ d : {y // ∃ v, read v = y} → U, ∀ v, d ⟨read v,v,rfl⟩ = answer v

def startFrame (inProgress : Bool) := if inProgress then change A r else E
theorem startCost {T : Type} (m : Bool → T) :
    Recover (fun b => (startFrame b,m b)) id ↔ m true ≠ m false := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext rfl e))
  · intro h i j eq
    have t : m i = m j := congrArg Prod.snd eq
    cases i <;> cases j <;> simp_all

theorem noSingle (i j : Nat) (hi : i ∈ places) (hj : j ∈ places) :
    ¬ Recover (fun v : Trial => contact v.val (i,j)) (fun v => wasA v.val) := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  obtain ⟨v,hv,e⟩ := List.any_eq_true.mp
    (List.all_eq_true.mp (List.all_eq_true.mp rawOne.2 i hi) j hj)
  obtain ⟨neq,same⟩ := Bool.and_eq_true_iff.mp e
  have eq := h ⟨v,hv⟩ ⟨A,rawOne.1⟩ (eq_of_beq same)
  have ne : v ≠ A := by simpa using neq
  change wasA v = wasA A at eq
  exact ne (eq_of_beq (eq.trans (by simp [wasA])))
theorem rawAttain :
    Recover (fun v : Trial => probe v.val) (fun v => wasA v.val) := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have good (z : Trial) : wasA z.val = (!(probe z.val).1 && !(probe z.val).2) :=
    eq_of_beq (List.all_eq_true.mp rawTwo.2 _ z.property)
  rw [good x,good y,e]

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms legalStep
#print axioms sixPaths
#print axioms indirect
#print axioms detour
#print axioms twoLoops
#print axioms balanced
#print axioms appendChain
#print axioms anyHistory
#print axioms arbitraryFuture
#print axioms noHistory
#print axioms minimum
#print axioms material
#print axioms oneWrite
#print axioms suffix
#print axioms noSource
#print axioms fullCost
#print axioms fullAttain
#print axioms rawTwo
#print axioms rawOne
#print axioms startCost
#print axioms noSingle
#print axioms rawAttain
end Origin
