import Obelisk.Recovery

namespace OddRouting
-- Same six instructions as v7/topological-twist/Circuit.lean.
set_option maxHeartbeats 80000000
set_option maxRecDepth 8000
abbrev V := Fin 4
abbrev State := V × V × V × V
def xor (p q : V) : V := ⟨(p.val ^^^ q.val) % 4, Nat.mod_lt _ (by decide)⟩
def F (p q : V) : V :=
  if p = 0 ∨ q = 0 then 0 else if p = q then p else xor p q

inductive Op where
  | xrd | xry | rxd | rxy | dxy | dry
open Op

def step (s : State) (op : Op) : State :=
  let (x,r,d,y) := s
  match op with
  | xrd => (xor x (F r d),r,d,y)
  | xry => (xor x (F r y),r,d,y)
  | rxd => (x,xor r (F x d),d,y)
  | rxy => (x,xor r (F x y),d,y)
  | dxy => (x,r,xor d (F x y),y)
  | dry => (x,r,xor d (F r y),y)

def word : List Op :=
  [dxy, rxd, dxy, xry, dxy, xrd, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy,
   xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd,
   rxy, rxd, xrd, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy,
   xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd,
   dxy, dry, xrd, dxy, xry, dxy, rxd, dxy, rxd, xry, dxy, xrd, rxy, dry, dxy, xrd, rxy,
   rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd,
   xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy,
   dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry,
   rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, xrd, dxy, xry, rxd, xrd, rxd, dxy, rxy, rxd,
   xry, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy,
   dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, xry,
   rxd, rxy, dxy, dry, rxd, xry, rxd, dry, dxy, xrd, dry, dxy, xrd, rxy, rxd, xrd, dry,
   rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy,
   dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, xrd, dxy, dry, rxd, xry, rxd, dry, rxd, xrd,
   dry, xry, dxy, rxd, xrd, dry, xrd, rxd, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry,
   dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy,
   xrd, rxy, rxd, xrd, dry, rxy, rxd, xrd, dry, xrd, rxd, dxy, rxd, xrd, dry, xrd, rxd,
   dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry,
   dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, rxd, xrd,
   dry, xrd, rxd, xry, dry, xry, rxd, xrd, dry, xrd, dxy, dry, dxy, xrd, rxy, rxd, xrd,
   dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dry, dxy, xrd, rxy, rxd, xrd, dry,
   rxy, dry, dxy, xrd, rxy, rxd, xrd, dry, rxy, dxy, xrd, dry, xrd, rxd, dxy, rxd, xrd,
   dry, xrd, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy,
   dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry, rxy, dry, xrd, rxd, rxy, xrd, dxy, dry,
   xrd, dry, xrd, rxd, dxy, xry]

def route (y x : V) : V := if y = 0 then x else F y x
theorem restored : word.length = 414 ∧ ∀ x r d y : V,
    word.foldl step (x,r,d,y) = (route y x,r,d,y) := by decide +kernel
#print axioms restored

theorem transpositions :
    (∀ x : V, route 0 x = x) ∧
    (route 1 0,route 1 1,route 1 2,route 1 3) = (0,1,3,2) ∧
    (route 2 0,route 2 1,route 2 2,route 2 3) = (0,3,2,1) ∧
    (route 3 0,route 3 1,route 3 2,route 3 3) = (0,2,1,3) := by decide +kernel

-- Without d, only xry and rxy remain. Without r, only dxy remains.
def missing (noD : Bool) (o : Op) : Prop :=
  if noD then o = xry ∨ o = rxy else o = dxy
def stays (noD : Bool) (s : State) : Prop :=
  if noD then s = (2,0,0,1) ∨ s = (0,3,0,1) ∨ s = (2,3,0,1)
  else s.1 = 2

theorem invariant (b : Bool) (l : List Op) (s : State) (hs : stays b s)
    (ok : ∀ o ∈ l, missing b o) : stays b (l.foldl step s) := by
  induction l generalizing s with
  | nil => exact hs
  | cons o l ih =>
    apply ih _ _ (fun p hp => ok p (List.mem_cons_of_mem _ hp))
    have ho := ok o (by simp)
    cases b
    · simp only [missing, Bool.false_eq_true, ↓reduceIte] at ho
      subst o
      exact hs
    · simp only [missing, stays, ↓reduceIte] at ho hs
      rcases ho with rfl | rfl <;> rcases hs with rfl | rfl | rfl <;> simp only [stays, ↓reduceIte] <;> decide +kernel

theorem oneBorrowFails (b : Bool) (l : List Op) (ok : ∀ o ∈ l, missing b o) :
    l.foldl step (2,0,0,1) ≠ (route 1 2,0,0,1) := by
  have hs : stays b (2,0,0,1) := by cases b <;> simp only [stays, Bool.false_eq_true, ↓reduceIte] <;> decide +kernel
  have z := invariant b l _ hs ok
  intro e
  rw [e] at z
  cases b <;> simp [stays, route, F, xor] at z
#print axioms transpositions
#print axioms oneBorrowFails
def R (x : V) := route 1 (route 2 x)
def χ (x y : V) : Bool := decide (x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y)
-- Head is the latest letter.
abbrev W := List V
def total : W → V
  | [] => 0
  | a :: w => xor (total w) a
def h (g : V → V) : W → Bool
  | [] => false
  | a :: w => (h g w) ^^ χ (total w) (g a)
def even (w : W) := (total w, h id w, h R w, h (R ∘ R) w)
def one (w : W) := (even w,h (route 1) w)
def allSix (w : W) := (even w,h (route 1) w,h (route 2) w,h (route 3) w)
def compact (w : W) := (total w,h id w,h R w)
def via {Y Z : Type} (read : W → Y) (target : W → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem collision : even [1,1] = even [2,2] ∧ ¬ via even one := by
  have e : even [1,1] = even [2,2] := by decide +kernel
  refine ⟨e, fun d => ?_⟩
  exact (by decide +kernel : one [1,1] ≠ one [2,2])
    ((Obelisk.recovery_iff_constant_on_fibres even one).mp d _ _ e)

theorem parity (w : W) :
    h (R ∘ R) w = (h id w ^^ h R w) ∧
    h (route 3) w = (h (route 1) w ^^ h (route 2) w) := by
  have law : ∀ x y : V, ∀ a b : Bool,
      ((a ^^ b) ^^ χ x (R (R y))) = ((a ^^ χ x y) ^^ (b ^^ χ x (R y))) ∧
      ((a ^^ b) ^^ χ x (route 3 y)) =
        ((a ^^ χ x (route 1 y)) ^^ (b ^^ χ x (route 2 y))) := by decide +kernel
  induction w with
  | nil => exact ⟨rfl,rfl⟩
  | cons a w ih =>
    simp only [h, ih.1, ih.2, Function.comp_apply, id_eq]
    exact ⟨(law (total w) a _ _).1, (law (total w) a _ _).2⟩

theorem sixteen : via compact even := by
  apply (Obelisk.recovery_iff_constant_on_fibres compact even).mpr
  intro x y e
  simp only [compact, Prod.mk.injEq] at e
  simp only [even, (parity x).1, (parity y).1, e.1, e.2.1, e.2.2]

theorem oneBit : via (fun w => (compact w,h (route 1) w)) one := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ one).mpr
  intro x y e
  exact Prod.ext ((Obelisk.recovery_iff_constant_on_fibres compact even).mp sixteen x y
    (congrArg Prod.fst e)) (by have z := congrArg Prod.snd e; exact z)

theorem twoBits : via (fun w => (compact w,h (route 1) w,h (route 2) w)) allSix := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ allSix).mpr
  intro x y e
  have eq := (Obelisk.recovery_iff_constant_on_fibres compact even).mp sixteen x y
    (congrArg Prod.fst e)
  simp only [Prod.mk.injEq] at e
  simp only [allSix, eq, (parity x).2, (parity y).2, e.2.1, e.2.2]

def witness (v : V) (i j a b : Bool) : W :=
  v :: (match i,j,a,b with
    | false, false, false, false => []
    | true, false, false, false => [3, 2, 1]
    | false, true, false, false => [3, 3, 2, 2, 1, 1]
    | true, true, false, false => [2, 3, 1]
    | false, false, true, false => [3, 3, 1, 1]
    | true, false, true, false => [2, 3, 2, 2, 1]
    | false, true, true, false => [2, 2]
    | true, true, true, false => [3, 2, 2, 2, 1]
    | false, false, false, true => [3, 3, 2, 2]
    | true, false, false, true => [2, 3, 1, 1, 1]
    | false, true, false, true => [1, 1]
    | true, true, false, true => [3, 2, 1, 1, 1]
    | false, false, true, true => [2, 2, 1, 1]
    | true, false, true, true => [3, 3, 2, 3, 1]
    | false, true, true, true => [3, 3]
    | true, true, true, true => [3, 3, 3, 2, 1])

theorem reaches : ∀ v : V, ∀ i j a b : Bool,
    let w := witness v i j a b
    compact w = (v,i,j) ∧ h (route 1) w = a ∧ h (route 2) w = b := by decide +kernel

-- Every exact record separates this entire family, including arbitrary encoders.
theorem necessary {Y Z U : Type} (read : W → Y) (target : W → Z) (idx : U → W)
    (sep : ∀ u v, target (idx u) = target (idx v) → u = v)
    (d : via read target) : ∀ u v, read (idx u) = read (idx v) → u = v :=
  fun u v e => sep u v ((Obelisk.recovery_iff_constant_on_fibres read target).mp d _ _ e)

abbrev E := V × Bool × Bool
def sample (p : E) (a b : Bool) := witness p.1 p.2.1 p.2.2 a b
def dropThird (e : V × Bool × Bool × Bool) : E := (e.1,e.2.1,e.2.2.1)

theorem min16 {Y : Type} (read : W → Y) (d : via read even) :
    ∀ p q : E, read (sample p false false) = read (sample q false false) → p = q := by
  apply necessary read even (fun p => sample p false false) _ d
  intro p q e
  have z : compact (sample p false false) = compact (sample q false false) :=
    congrArg dropThird e
  unfold sample at z
  rw [(reaches ..).1, (reaches ..).1] at z
  exact z

theorem min32 {Y : Type} (read : W → Y) (d : via read one) :
    ∀ p q : E × Bool, read (sample p.1 p.2 false) = read (sample q.1 q.2 false) → p = q := by
  apply necessary read one (fun p : E × Bool => sample p.1 p.2 false) _ d
  intro p q e
  have z := congrArg (fun t => (dropThird t.1,t.2)) e
  change (compact (sample p.1 p.2 false),h (route 1) (sample p.1 p.2 false)) =
    (compact (sample q.1 q.2 false),h (route 1) (sample q.1 q.2 false)) at z
  unfold sample at z
  rw [(reaches ..).1, (reaches ..).1, (reaches ..).2.1, (reaches ..).2.1] at z
  exact z

def idx64 (p : E × Bool × Bool) := sample p.1 p.2.1 p.2.2
theorem min64 {Y : Type} (read : W → Y) (d : via read allSix) :
    ∀ p q, read (idx64 p) = read (idx64 q) → p = q := by
  apply necessary read allSix idx64 _ d
  intro p q e
  have z := congrArg (fun t => (dropThird t.1,t.2.1,t.2.2.1)) e
  change (compact (idx64 p),h (route 1) (idx64 p),h (route 2) (idx64 p)) =
    (compact (idx64 q),h (route 1) (idx64 q),h (route 2) (idx64 q)) at z
  unfold idx64 sample at z
  rw [(reaches ..).1, (reaches ..).1, (reaches ..).2.1, (reaches ..).2.1,
      (reaches ..).2.2, (reaches ..).2.2] at z
  exact z

#print axioms collision
#print axioms sixteen
#print axioms oneBit
#print axioms twoBits
#print axioms min16
#print axioms min32
#print axioms min64
end OddRouting
