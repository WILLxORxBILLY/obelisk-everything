import ObeliskV6.Bridges.HistoryResponse

/-! The choice here is a quiet path at a specified start and one mixed write as the contact test. -/

namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport
/-! Use the existing active-otherness test on the two visible values
across one write. Equivalently it compares the old value with the
incoming translation. Only positive commands are allowed in a route.
No observer, clock, parity law or choice of transport is assumed. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def key (a : Key) : V := if a = 0 then 1 else if a = 1 then 2 else 3
def hit (m : Machine) (a : Key) (x : X) := Two.chi x.1 (step m a x).1
def active (a : V) := a != 0

theorem projection (m : Machine) (a : Key) (x : X) :
    (step m a x).1 = xor x.1 (key a) := visible _ _ _

theorem local_rule (m : Machine) (a : Key) (x : X) :
    hit m a x = Two.chi x.1 (key a) ∧
    hit m a x = Two.pairing x.1 (key a) ∧
    hit m a x = Two.chi (step m a x).1 x.1 ∧
    (hit m a x = false ↔ x.1 = 0 ∨ (step m a x).1 = 0) ∧
    hit m a x = (true ^^ active x.1 ^^ active (step m a x).1) := by
  unfold hit
  rw [projection]
  generalize x.1 = p
  revert a p; decide +kernel

def Quiet (m : Machine) (x : X) : Path → Prop
  | [] => True
  | a::w => Quiet m x w ∧ hit m a (act m w x) = false
def Route (m : Machine) (x y : X) (n : Nat) :=
  ∃ w, w.length ≤ n ∧ Quiet m x w ∧ act m w x = y

theorem quiet_append (m : Machine) (x : X) (u v : Path) :
    Quiet m x (u ++ v) ↔ Quiet m x v ∧ Quiet m (act m v x) u := by
  induction u with
  | nil => simp [Quiet]
  | cons a u ih =>
    simp only [List.cons_append,Quiet,ih,and_assoc,act,Auxiliary.at_append]

theorem Route.chain {n k : Nat} (p : Route m x y n) (q : Route m y z k) :
    Route m x z (n+k) := by
  obtain ⟨u,l,a,rfl⟩ := p
  obtain ⟨v,f,b,rfl⟩ := q
  exact ⟨v++u,by rw [List.length_append]; omega,(quiet_append _ _ _ _).mpr ⟨a,b⟩,
    Auxiliary.at_append _ _ _ _⟩

theorem still (m : Machine) (x : X) (n) : Route m x x n := ⟨[],Nat.zero_le _,trivial,rfl⟩

theorem edge (m : Machine) (a : Key) (x : X) (h : x.1 = 0 ∨ (step m a x).1 = 0) :
    Route m x (step m a x) 1 :=
  ⟨[a],Nat.le_refl _,⟨trivial,(local_rule m a x).2.2.2.1.mpr h⟩,rfl⟩

theorem hubs (m : Machine) (x : X) :
    (∃ y : X, y.1 = 0 ∧ Route m x y 1) ∧ (∃ z : X, z.1 = 0 ∧ Route m z x 1) := by
  by_cases e : x.1 = 0
  · exact ⟨⟨x,e,still _ _ _⟩,x,e,still _ _ _⟩
  obtain ⟨a,h⟩ := (by decide : ∀ t : V, t ≠ 0 → ∃ a, key a = t) _ e
  have q : (step m a x).1 = 0 := by
    rw [projection,h]
    exact (by decide : ∀ b : V, xor b b = 0) _
  refine ⟨⟨_,q,edge m a _ (.inr q)⟩,?_⟩
  obtain ⟨z,l⟩ := letterOn m a x
  have k := congrArg Prod.fst l
  rw [projection,h] at k
  have o := (by decide : ∀ s t : V, xor s t = t → s = 0) _ _ k
  exact ⟨z,o,l ▸ edge m a z (.inl o)⟩

theorem repeat_route (m : Machine) (a : Key) (e : x.1 = 0) :
    Route m x (step m a (step m a x)) 2 :=
  (edge m a x (.inl e)).chain (edge m a _ (.inr ((closedSq m a x).trans e)))

end React.Formation

/-! On an asymmetric reusable machine, any target is reachable without
ever crossing between two distinct active values. The bound is uniform
over the preparation, the orientations and the hidden coordinates. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def sq (m : Machine) (i : Key) (x : X) := step m i (step m i x)

theorem no_alias (r : Reuse m x) (h : ∀ a b y, sq m a y = sq m b y)
    (p : perm i j k) : step m i x ≠ step m j (step m k x) := by
  intro e
  let A := step m j
  let B := step m k
  let C := step m i
  have c (y) : C y = A (B y) := unif r [i] [j,k] x e y
  have eq (y) : A (A y) = B (B y) := h j k y
  have aba (y) : A (B (A y)) = B y := by
    obtain ⟨z,rfl⟩ := letterOn m k y
    have t : C (C z) = B (B z) := h i k z
    rw [c,c] at t
    exact t
  have commute (y) : A (A (B y)) = B (A (A y)) := by rw [eq,eq y]
  have twice (y) : A (A (A (A y))) = y := by
    apply inj m k
    change B _ = B _
    rw [← commute]
    exact (congrArg A (aba (A y))).trans (aba y)
  apply triangle m (show perm k j i from ⟨p.2.2.symm,p.2.1.symm,p.1.symm⟩) x
  change B (A (C x)) = x
  rw [c,commute,← eq,twice]

theorem different_squares (r : Reuse m x) (bad : ¬m.Regular) (y : X) :
    ∃ a b, sq m a y ≠ sq m b y := by
  apply Classical.byContradiction
  intro no
  have h (a b z) : sq m a z = sq m b z := unif r [a,a] [b,b] y
    (Classical.byContradiction fun n => no ⟨a,b,n⟩) z
  have pass (a b c : Key) (p : perm a b c) : Pass m x a b c :=
    (decode _ _ _ _).mpr ⟨no_alias r h p,no_alias r h p.swap.turn⟩
  exact bad ((classification r).2.1.mp ⟨pass _ _ _ (by unfold perm; decide),
    pass _ _ _ (by unfold perm; decide),pass _ _ _ (by unfold perm; decide)⟩)

theorem zero_routes (r : Reuse m x) (bad : ¬m.Regular) (p : y.1 = 0) (q : z.1 = 0) :
    Route m y z 4 := by
  obtain ⟨a,b,ne⟩ := different_squares r bad y
  let t := sq m a y
  let s := sq m b y
  have l : Route m y t 2 := repeat_route m a p
  have k : Route m y s 2 := repeat_route m b p
  have near (v : X) (e : v = y ∨ v = t ∨ v = s) : Route m y v 2 := by
    rcases e with rfl|rfl|rfl
    · exact still _ _ _
    · exact l
    · exact k
  by_cases reach : z = y ∨ z = t ∨ z = s
  · exact (near _ reach).chain (still _ _ 2)
  obtain ⟨u,rfl⟩ := letterOn m a z
  obtain ⟨v,rfl⟩ := letterOn m a u
  have f : v.1 = 0 := (closedSq m a v).symm.trans q
  apply Route.chain _ (repeat_route m a f)
  apply near
  have et : t.1 = 0 := (closedSq m a y).trans p
  have es : s.1 = 0 := (closedSq m b y).trans p
  have nt : t ≠ y := square m a y
  have ns : s ≠ y := square m b y
  have nv := square m a v
  change t ≠ s at ne
  simp only [ne_eq,Prod.ext_iff,p,q,f,et,es,true_and] at nt ns nv ne reach ⊢
  exact (by decide +kernel : ∀ y t s z v : V, t ≠ y → s ≠ y → z ≠ v → t ≠ s →
    ¬ (z = y ∨ z = t ∨ z = s) → v = y ∨ v = t ∨ v = s) _ _ _ _ _ nt ns nv ne reach

theorem bypass (r : Reuse m x) (bad : ¬m.Regular) (y z : X) : Route m y z 6 := by
  obtain ⟨a,p,u⟩ := (hubs m y).1
  obtain ⟨b,q,v⟩ := (hubs m z).2
  exact (u.chain (zero_routes r bad p q)).chain v

end React.Formation

/-! A sum of actual local comparisons. Its endpoint formula is derived
using the four-element XOR table. Only in the regular case does the
result descend to a function of the original state for every history. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

def trace (m : Machine) (x : X) : Path → Bool
  | [] => false
  | a::w => trace m x w ^^ hit m a (act m w x)

theorem trace_add (m : Machine) (x : X) (u v : Path) :
    trace m x (u ++ v) = (trace m x v ^^ trace m (act m v x) u) := by
  induction u with
  | nil => simp [trace]
  | cons i u ih =>
    simp only [List.cons_append,trace,ih,act,Auxiliary.at_append,Bool.xor_assoc]

theorem quiet_zero (p : Quiet m x u) : trace m x u = false := by
  induction u with
  | nil => rfl
  | cons a w ih => rw [trace,ih p.1,p.2]; rfl

def odd (g : G) := decide (aa g = 1)

theorem telescope (m : Machine) (x : X) (w : Path) :
    trace m x w = (odd (home w) ^^ active x.1 ^^ active (act m w x).1) := by
  induction w with
  | nil => change false = (false ^^ active x.1 ^^ active x.1); cases active x.1 <;> rfl
  | cons a w ih =>
    have t := (local_rule m a (act m w x)).2.2.2.2
    have k : odd (home (a::w)) = !odd (home w) :=
      (by decide +kernel : ∀ a : Key, ∀ g : G, odd (gmul (mark a) g) = !odd g) _ _
    rw [trace,ih,t,k]
    exact (by decide : ∀ e a b c : Bool, ((e ^^ a ^^ b) ^^ (true ^^ b ^^ c)) =
      (!e ^^ a ^^ c)) _ _ _ _

def Counts (m : Machine) (q : X → Bool) :=
  ∀ a y, q (step m a y) = (q y ^^ hit m a y)

theorem integrate {q : X → Bool} (p : Counts m q) (x : X) (w : Path) :
    q (act m w x) = (q x ^^ trace m x w) := by
  induction w with
  | nil => simp [trace]; rfl
  | cons a w ih =>
    change q (step m a (act m w x)) = _
    rw [p,ih,trace,Bool.xor_assoc]

theorem has_bit (r : Reuse m x) (reg : m.Regular) : ∃ q, Counts m q := by
  have read : Reads (Joint.actual m x) (trace m x) := by
    apply (fibres _ _).mpr
    intro u v e
    rw [telescope,telescope,(same m (m.regular_iff.mpr reg) x u v).mp e]
    unfold act; rw [e]
  obtain ⟨decode,h⟩ := read
  let q := fun y => decode ⟨y,onto r x y⟩
  have eq (w) : q (act m w x) = trace m x w := h w
  refine ⟨q,fun a y => ?_⟩
  obtain ⟨w,rfl⟩ := onto r x y
  rw [eq]
  exact eq (a::w)

variable {q : X → Bool}

theorem on_quiet (p : Counts m q) {n} (t : Route m y z n) : q y = q z := by
  obtain ⟨w,_,a,rfl⟩ := t
  rw [integrate p,quiet_zero a,Bool.xor_false]

theorem single_hit (m : Machine) (x : X) :
    ∃ w, w.length ≤ 2 ∧ trace m x w = true := by
  by_cases e : x.1 = 0
  · refine ⟨[0,1],by decide,?_⟩
    change (false ^^ hit m 1 x ^^ hit m 0 (step m 1 x)) = true
    rw [(local_rule _ _ _).1,(local_rule _ _ _).1,projection,e]; decide
  · obtain ⟨a,g⟩ := (by decide : ∀ y : V, y ≠ 0 → ∃ a, Two.chi y (key a) = true) _ e
    exact ⟨[a],by simp,by change (false ^^ hit m a x) = true; rw [(local_rule _ _ _).1,g]; rfl⟩

theorem trace_iff (r : Reuse m x) :
    Reads (Joint.actual m x) (trace m x) ↔ m.Regular := by
  constructor
  · intro e
    apply Classical.byContradiction
    intro bad
    obtain ⟨w,_,h⟩ := single_hit m x
    obtain ⟨u,_,a,b⟩ := bypass r bad x (act m w x)
    exact Bool.false_ne_true ((quiet_zero a).symm.trans (((fibres _ _).mp e u w b).trans h))
  · intro reg
    obtain ⟨q,p⟩ := has_bit r reg
    apply (fibres _ _).mpr
    intro u v e
    have a := congrArg q e
    change q (act m u x) = q (act m v x) at a
    rw [integrate p,integrate p] at a
    exact (by decide : ∀ a b c : Bool, (a ^^ b) = (a ^^ c) → b = c) _ _ _ a

end React.Formation

/-! The regular case has exactly two components under nonmixed writes.
A single missing directed route implies the full classification. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {q : X → Bool}

def UsesContact (m : Machine) := ∃ y z, ¬∃ w, Quiet m y w ∧ act m w y = z

theorem pair_count (p : Counts m q) (y : X) :
    q (sq m 0 y) = q y ∧ q (act m [0,1,2] y) = !q y := by
  have l : (act m [0,0] y).1 = y.1 := closedSq m 0 y
  have k : (act m [0,1,2] y).1 = y.1 := closedTri m (by unfold perm; decide : perm 0 1 2) y
  change q (act m [0,0] y) = _ ∧ _
  rw [integrate p,integrate p,telescope,telescope,l,k]
  generalize q y = a, active y.1 = b
  revert a b; decide +kernel

theorem slots (p : Counts m q) (e : z.1 = y.1) :
    (q y = q z ↔ z = y ∨ z = sq m 0 y) := by
  let a := sq m 0 y
  let b := act m [0,1,2] y
  let c := sq m 0 b
  have l : a.1 = y.1 := closedSq m 0 y
  have k : b.1 = y.1 := closedTri m (by unfold perm; decide : perm 0 1 2) y
  have j : c.1 = y.1 := (closedSq m 0 b).trans k
  have qa : q a = q y := (pair_count p y).1
  have qb : q b = !q y := (pair_count p y).2
  have qc : q c = !q y := (pair_count p b).1.trans qb
  have ay : a ≠ y := square m 0 y
  have cb : c ≠ b := square m 0 b
  have by' : b ≠ y := by grind
  have cy : c ≠ y := by grind
  have ba : b ≠ a := by grind
  have ca : c ≠ a := by grind
  have all : z = y ∨ z = a ∨ z = b ∨ z = c := by
    simp only [ne_eq,Prod.ext_iff,l,k,j,e,true_and] at ay cb by' cy ba ca ⊢
    exact (by decide +kernel : ∀ a b c d z : V, b ≠ a → d ≠ c → c ≠ a →
      d ≠ a → c ≠ b → d ≠ b → z = a ∨ z = b ∨ z = c ∨ z = d)
      _ _ _ _ _ ay cb by' cy ba ca
  change _ ↔ z = y ∨ z = a
  grind

theorem same_class (p : Counts m q) (y z : X) :
    q y = q z ↔ Route m y z 4 := by
  refine ⟨fun e => ?_,on_quiet p⟩
  obtain ⟨a,l,h⟩ := (hubs m y).1
  obtain ⟨b,k,g⟩ := (hubs m z).2
  have eq := (on_quiet p h).symm.trans (e.trans (on_quiet p g).symm)
  have mid : Route m a b 2 := by
    rcases (slots p (k.trans l.symm)).mp eq with rfl|rfl
    · exact still _ _ _
    · exact repeat_route m 0 l
  exact (h.chain mid).chain g

theorem exactly (p : Counts m q) (y z : X) :
    (∃ w, Quiet m y w ∧ act m w y = z) ↔ q y = q z := by
  constructor
  · rintro ⟨w,a,h⟩; exact on_quiet p (n := w.length) ⟨w,Nat.le_refl _,a,h⟩
  · intro e
    obtain ⟨w,_,a,h⟩ := (same_class p _ _).mp e
    exact ⟨w,a,h⟩

theorem necessary (r : Reuse m x) : UsesContact m ↔ m.Regular := by
  constructor
  · rintro ⟨y,z,n⟩
    apply Classical.byContradiction
    intro bad
    obtain ⟨w,_,a,b⟩ := bypass r bad y z
    exact n ⟨w,a,b⟩
  · intro reg
    obtain ⟨q,p⟩ := has_bit r reg
    refine ⟨x,act m [0,1,2] x,fun e => ?_⟩
    have ne := (exactly p _ _).mp e
    rw [(pair_count p x).2] at ne
    cases a : q x <;> simp [a] at ne

theorem endpoints (r : Reuse m x) (reg : m.Regular) (w : Path) :
    (∃ u, Quiet m x u ∧ act m u x = act m w x) ↔ trace m x w = false := by
  obtain ⟨q,p⟩ := has_bit r reg
  rw [exactly p,integrate p]
  exact (by decide : ∀ a b : Bool, a = (a ^^ b) ↔ b = false) _ _

end React.Formation

/-! No specified response values or parity constraint. A response may
have any codomain. We ask what can be changed exclusively at a contact.
The nonconstant case forces every contact to change the response. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {Y : Type} {f : X → Y} {q : X → Bool}

def Stable (m : Machine) (f : X → Y) :=
  ∀ a y, hit m a y = false → f (step m a y) = f y
def Varies (f : X → Y) := ∃ y z, f y ≠ f z

theorem preserve (s : Stable m f) (w : Path) (a : Quiet m x w) :
    f (act m w x) = f x := by
  induction w with
  | nil => rfl
  | cons i w ih => exact (s i _ a.2).trans (ih a.1)

theorem participation (r : Reuse m x) (s : Stable m f) (v : Varies f) :
    m.Regular := by
  obtain ⟨y,z,d⟩ := v
  refine (necessary r).mp ⟨y,z,?_⟩
  rintro ⟨w,a,rfl⟩
  exact d (preserve s w a).symm

theorem constant_on (p : Counts m q) (s : Stable m f) (e : q y = q z) : f y = f z := by
  obtain ⟨w,a,rfl⟩ := (exactly p _ _).mpr e
  exact (preserve s w a).symm

theorem only_bit (p : Counts m q) (s : Stable m f) (v : Varies f) (y z : X) :
    f y = f z ↔ q y = q z := by
  refine ⟨fun eq => ?_,constant_on p s⟩
  apply Classical.byContradiction
  intro no
  have same (t) : f t = f z := by
    rcases (by decide : ∀ a b c : Bool, a ≠ b → c = a ∨ c = b) _ _ (q t) no with l|l
    · exact (constant_on p s l).trans eq
    · exact constant_on p s l
  obtain ⟨a,b,n⟩ := v
  exact n ((same a).trans (same b).symm)

theorem response (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (y : X) (w : Path) :
    f (act m w y) ≠ f y ↔ trace m y w = true := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  rw [ne_eq,only_bit p s v,integrate p]
  exact (by decide : ∀ a b : Bool, (a ^^ b) ≠ a ↔ b = true) _ _

theorem at_formation (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (a : Key) (y : X) :
    f (step m a y) ≠ f y ↔ hit m a y = true := by
  have h := response r s v y [a]
  simp only [trace,Bool.false_xor] at h
  exact h

theorem realizable (r : Reuse m x) :
    (∃ f : X → Bool, Stable m f ∧ Varies f) ↔ UsesContact m := by
  rw [necessary r]
  constructor
  · rintro ⟨f,s,v⟩; exact participation r s v
  · intro reg
    obtain ⟨q,p⟩ := has_bit r reg
    refine ⟨q,fun a y e => ?_,x,act m [0,1,2] x,?_⟩
    · rw [p,e,Bool.xor_false]
    · rw [(pair_count p x).2]; cases q x <;> decide

-- A contact cannot be hidden by any common continuation applied to the
-- two candidates for the same visible endpoint. No observable of this
-- kind distinguishes the two histories within a repeat pair.
def Future (m : Machine) (f : X → Y) (y z : X) :=
  ∀ w, f (act m w y) = f (act m w z)

theorem zeroth_or_first (r : Reuse m x) (s : Stable m f) (v : Varies f) (y z : X) :
    (f y = f z ∧ ∀ a, f (step m a y) = f (step m a z)) ↔
    y.1 = z.1 ∧ f y = f z := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  have iff (e : f y = f z) (a : Key) : f (step m a y) = f (step m a z) ↔
      Two.chi y.1 (key a) = Two.chi z.1 (key a) := by
    rw [only_bit p s v,p,p,(only_bit p s v _ _).mp e,
      (local_rule _ _ _).1,(local_rule _ _ _).1]
    exact (by decide : ∀ a b c : Bool, (a ^^ b) = (a ^^ c) ↔ b = c) _ _ _
  constructor
  · rintro ⟨e,k⟩
    exact ⟨(by decide +kernel : ∀ u v : V, (∀ a, Two.chi u (key a) = Two.chi v (key a)) →
      u = v) _ _ (fun a => (iff e a).mp (k a)),e⟩
  · exact fun ⟨l,e⟩ => ⟨e,fun a => (iff e a).mpr (by rw [l])⟩

theorem futures (r : Reuse m x) (s : Stable m f) (v : Varies f) (y z : X) :
    Future m f y z ↔ z = y ∨ z = sq m 0 y := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  constructor
  · intro a
    obtain ⟨l,e⟩ := (zeroth_or_first r s v y z).mp ⟨a [],fun b => a [b]⟩
    exact (slots p l.symm).mp ((only_bit p s v _ _).mp e)
  · intro e
    have l : y.1 = z.1 := by
      rcases e with rfl|rfl
      · rfl
      · exact (closedSq _ _ _).symm
    have k := (slots p l.symm).mpr e
    intro w
    rw [only_bit p s v,integrate p,integrate p,k,telescope,telescope,l,first_same _ _ _ _ l]

theorem lasting (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (e : y.1 = z.1) (n : f y ≠ f z) (w : Path) : f (act m w y) ≠ f (act m w z) := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  rw [ne_eq,only_bit p s v,integrate p,integrate p,telescope,telescope,e,first_same _ _ _ _ e]
  exact (by decide : ∀ a b c : Bool, a ≠ b → (a ^^ c) ≠ (b ^^ c)) _ _ _
    (mt (only_bit p s v y z).mpr n)

end React.Formation

/-! A distinction between actual endpoints survives every common
two-sided composition. A different description of the same endpoint
has no such guarantee. A contact-free replacement exists for every
individual contact in either asymmetric control. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

theorem contexts (r : Reuse m x) (u v l t : Path) (y : X) :
    act m (l ++ u ++ t) y = act m (l ++ v ++ t) y ↔ act m u x = act m v x := by
  unfold act
  rw [Auxiliary.at_append,Auxiliary.at_append,Auxiliary.at_append,Auxiliary.at_append]
  exact ⟨fun e => unif r u v _ (Auxiliary.Back.injective_word m l _ _ e) x,
    fun e => congrArg (act m l) (unif r u v x e (act m t y))⟩

theorem participates (r : Reuse m x) (n : act m u x ≠ act m v x)
    (l t : Path) (y : X) :
    act m (l ++ u ++ t) y ≠ act m (l ++ v ++ t) y :=
  mt (contexts r u v l t y).mp n

theorem effect (m : Machine) (a : Key) (y : X) (l : Path) :
    act m l (step m a y) ≠ act m l y := by
  intro e
  have same := Auxiliary.Back.injective_word m l _ _ e
  exact square m a y ((congrArg (step m a) same).trans same)

theorem bypass_hit (r : Reuse m x) (bad : ¬m.Regular) (y : X)
    (a : Key) (e : hit m a y = true) :
    ∃ w, w.length ≤ 6 ∧ Quiet m y w ∧ trace m y w ≠ trace m y [a] ∧
      (∀ z, act m w z = step m a z) ∧
      (∀ l t z, act m (l ++ w ++ t) z = act m (l ++ [a] ++ t) z) := by
  obtain ⟨w,h,p,f⟩ := bypass r bad y (step m a y)
  have eq : ∀ z, act m w z = act m [a] z := unif r w [a] y f
  refine ⟨w,h,p,?_,eq,fun l t z => (contexts r w [a] l t z).mpr (eq _)⟩
  rw [quiet_zero p]
  change false ≠ (false ^^ hit m a y)
  rw [e]; decide

theorem indispensable (r : Reuse m x) (y : X) (a : Key) (hitY : hit m a y = true) :
    (¬∃ w, w.length ≤ 6 ∧ Quiet m y w ∧ act m w y = step m a y) ↔ m.Regular := by
  constructor
  · intro no
    exact Classical.byContradiction fun bad => no (bypass r bad _ _)
  · intro reg
    rintro ⟨w,_,p,e⟩
    have t := (endpoints (reusable (unif r) y) reg [a]).mp ⟨w,p,e⟩
    change (false ^^ hit m a y) = false at t
    rw [hitY] at t; contradiction

theorem once_enough (r : Reuse m x) (y z : X) (n : ¬∃ w, Quiet m y w ∧ act m w y = z) :
    ∃ p a u, Quiet m y p ∧ hit m a (act m p y) = true ∧
      Quiet m (step m a (act m p y)) u ∧ act m u (step m a (act m p y)) = z ∧
      p.length + 1 + u.length ≤ 6 := by
  have reg := (necessary r).mp ⟨_,_,n⟩
  obtain ⟨q,b⟩ := has_bit r reg
  have ne := mt (exactly b y z).mpr n
  have start : ∃ p, List.length p ≤ 1 ∧ Quiet m y p ∧ (act m p y).1 ≠ 0 := by
    by_cases zero : y.1 = 0
    · refine ⟨[0],by decide,⟨trivial,(local_rule _ _ _).2.2.2.1.mpr (.inl zero)⟩,?_⟩
      change (step m 0 y).1 ≠ 0
      rw [projection,zero]; decide
    · exact ⟨[],by decide,trivial,zero⟩
  obtain ⟨p,l,quiet,yes⟩ := start
  obtain ⟨a,h⟩ := (by decide : ∀ t : V, t ≠ 0 → ∃ a, Two.chi t (key a) = true) _ yes
  have e := (local_rule m a (act m p y)).1.trans h
  have same : q (step m a (act m p y)) = q z := by
    rw [b,integrate b,quiet_zero quiet,e]
    exact (by decide : ∀ a b : Bool, a ≠ b → (a ^^ false ^^ true) = b) _ _ ne
  obtain ⟨u,k,t,f⟩ := (same_class b _ _).mp same
  exact ⟨p,a,u,quiet,e,t,f,by omega⟩

end React.Formation

/-! For any readout that changes only on actual contact, a comparison
with its initial value and the visible activity flags suffices to act
on the accumulated record. No boundary apparatus is used by the map.
A readable equality test and conditional execution are explicit. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {Y : Type} {f : X → Y} {c : Kit}

def toggle [DecidableEq Y] (f : X → Y) (x y : X) :=
  (decide (f y ≠ f x) ^^ active x.1 ^^ active y.1)
def respond [DecidableEq Y] (m : Machine) (f : X → Y) (x : X) (d : Path) (y : X) :=
  if toggle f x y then act m d y else y

theorem trigger [DecidableEq Y] (r : Reuse m x) (s : Stable m f) (v : Varies f) (w : Path) :
    toggle f x (act m w x) = odd (home w) := by
  have k : decide (f (act m w x) ≠ f x) = trace m x w := by
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_iff,response r s v]
  unfold toggle; rw [k,telescope]
  exact (by decide : ∀ a b c : Bool, (a ^^ b ^^ c ^^ b ^^ c) = a) _ _ _

theorem respond_ok [DecidableEq Y] (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (h : Swap m i j d) : Implements m x d (respond m f x d) := by
  have reg := participation r s v
  have ok := m.regular_iff.mpr reg
  obtain ⟨g,t⟩ := (switch_iff r h).mpr reg
  suffices e : respond m f x d = g by rw [e]; exact t
  funext y
  obtain ⟨w,rfl⟩ := onto r x y
  unfold respond
  rw [trigger r s v,run_switch t]
  simp only [odd,decide_eq_true_eq]
  split <;> rename_i k
  · unfold act; rw [← Auxiliary.at_append]
    apply (same m ok x _ _).mpr
    rw [(Joint.append false (wired false) _ _).1,label ok h,action ok h,shear,ite_eq_left k]
  · apply (same m ok x _ _).mpr
    rw [action ok h,shear,ite_eq_right k]

theorem complement (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (law : SameLaw c) (y : X) (a b : Path) :
    act m a y = act m b y ↔ Equivalent c a b ∧ f (act m a y) = f (act m b y) := by
  obtain ⟨k,l⟩ := law
  have reg := participation r s v
  have ok := m.regular_iff.mpr reg
  rw [l]
  constructor
  · intro e
    exact ⟨congrArg _ ((same m ok y _ _).mp e),congrArg f e⟩
  · rintro ⟨e,eq⟩
    by_cases sameG : home a = home b
    · exact (same m ok y _ _).mpr sameG
    have new : gmul (other k) (home a) = home b :=
      (by decide +kernel : ∀ k a b, project k a = project k b → a ≠ b →
        gmul (other k) a = b) _ _ _ e sameG
    have pair : ∃ p q t, perm p q t ∧ home [p,q,t] = other k := by
      cases k
      · exact ⟨1,0,2,by unfold perm; decide,rfl⟩
      · exact ⟨0,1,2,by unfold perm; decide,rfl⟩
    obtain ⟨p,q,t,g,z⟩ := pair
    have moved : act m [p,q,t] (act m a y) = act m b y := by
      unfold act; rw [← Auxiliary.at_append]
      apply (same m ok y _ _).mpr
      rw [(Joint.append false (wired false) _ _).1,z,new]
    have first : (act m a y).1 = (act m b y).1 := by
      rw [← moved]; exact (closedTri m g _).symm
    classical
    have k1 := trigger (reusable (unif r) y) s v a
    have k2 := trigger (reusable (unif r) y) s v b
    unfold toggle at k1 k2
    rw [eq,first,k2] at k1
    exact False.elim (sameG ((by decide +kernel : ∀ k a b, project k a = project k b →
      odd b = odd a → a = b) _ _ _ e k1))

theorem gate (r : Reuse m x) (h : Swap m i j d) :
    UsesContact m ↔ Works m x d := (necessary r).trans (works_iff r h).symm

theorem physical (r : Reuse m x) (h : Swap m i j d) :
    UsesContact m ↔ CanAct m x d := (necessary r).trans (field_iff r h).symm

theorem to_bulk (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (o : aa g = 1)
    (a : Fin 4) (l : I) {A : Dec} (ha : Decorates f g a l A)
    (r : Reuse m x) :
    (UsesContact m ∧ ∃ kit, Reading m x A kit) ↔ m.Regular ∧ Matches f twist := by
  obtain ⟨w,h⟩ := exists_swap r (by decide : (0 : Key) ≠ 1)
  rw [gate r h]
  exact bulk_iff f hf g hg o a l ha r h

end React.Formation

/-! Allow a report on histories with arbitrary range. Only two values
need occur. Even an occasional response that is unchanged on every quiet
extension costs a full additional bit in the asymmetric models. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React.Formation
open Return Joint Privilege React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {Y : Type} {f : Path → Y} {n : Nat}

def Report (m : Machine) (x : X) (f : Path → Y) :=
  (∀ a w, hit m a (act m w x) = false → f (a::w) = f w) ∧ ∃ u v, f u ≠ f v

theorem quiet_keep (p : Report m x f) (w : Path) (q : Quiet m (act m w x) u) :
    f (u ++ w) = f w := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    rw [List.cons_append,p.1,ih q.1]
    unfold act; rw [Auxiliary.at_append]; exact q.2

theorem independent_report (r : Reuse m x) (bad : ¬m.Regular) (p : Report m x f)
    (y : X) (w : Path) : ∃ t, act m t x = y ∧ f t = f w := by
  obtain ⟨u,_,q,e⟩ := bypass r bad (act m w x) y
  exact ⟨u ++ w,by unfold act; rw [Auxiliary.at_append]; exact e,quiet_keep p w q⟩

theorem trace_report (m : Machine) (x : X) : Report m x (trace m x) := by
  obtain ⟨w,_,e⟩ := single_hit m x
  exact ⟨fun a u h => by rw [trace,h,Bool.xor_false],w,[],by rw [e,trace]; decide⟩

def Fits (m : Machine) (x : X) (n : Nat) :=
  ∃ (code : Path → Fin n) (Y : Type) (f : Path → Y),
    Report m x f ∧ Reads code (Joint.actual m x) ∧ Reads code f

theorem bound {k : Nat} (code : Path → Fin n) (target : Path → Fin k)
    (h : ∀ u v, code u = code v → target u = target v)
    (sur : ∀ a, ∃ w, target w = a) : k ≤ n := by
  classical
  let index := fun a => Classical.choose (sur a)
  have e (a) : target (index a) = a := Classical.choose_spec (sur a)
  have injC (a b) (eq : code (index a) = code (index b)) : a = b :=
    (e a).symm.trans ((h _ _ eq).trans (e b))
  let l := (List.finRange k).map (fun a => code (index a))
  have nd : l.Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (injC _ _ e)) (List.nodup_finRange k))
  have sub : l ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  simpa only [l,List.length_map,List.length_finRange] using nd.length_le_of_subset sub

def tag (y : X) (b : Bool) : Fin 32 :=
  ⟨(name y).val + (if b then 16 else 0),by split <;> omega⟩

theorem tag_eq {a b : Bool} : tag y a = tag z b ↔ y = z ∧ a = b := by
  constructor
  · intro h
    have e : name y = name z ∧ a = b := by
      cases a <;> cases b <;> simp [tag,Fin.ext_iff] at h ⊢ <;> omega
    exact ⟨(pack_state _).symm.trans ((congrArg state e.1).trans (pack_state _)),e.2⟩
  · rintro ⟨rfl,rfl⟩; rfl

open Classical in
theorem minimum (r : Reuse m x) : Fits m x n ↔ (if m.Regular then 16 else 32) ≤ n := by
  classical
  have back : ∀ g : G, name (state g) = g := by decide +kernel
  constructor
  · rintro ⟨c,Y,f,p,h,j⟩
    split
    · apply bound c (fun w => name (act m w x)) (fun u v e =>
        congrArg name ((fibres _ _).mp h u v e))
      intro a
      obtain ⟨w,g⟩ := onto r x (state a)
      exact ⟨w,(congrArg name g).trans (back a)⟩
    · rename_i bad
      obtain ⟨u,v,diff⟩ := p.2
      apply bound c (fun w => tag (act m w x) (decide (f w = f u)))
      · intro a b e
        exact tag_eq.mpr ⟨(fibres _ _).mp h _ _ e,by rw [(fibres _ _).mp j a b e]⟩
      intro a
      let g : G := ⟨a.val%16,by omega⟩
      by_cases lo : a.val < 16
      · obtain ⟨w,l,q⟩ := independent_report r bad p (state g) v
        refine ⟨w,?_⟩
        apply Fin.ext; simp [tag,l,q,Ne.symm diff,back,g]; omega
      · obtain ⟨w,l,q⟩ := independent_report r bad p (state g) u
        refine ⟨w,?_⟩
        apply Fin.ext; simp [tag,l,q,back,g]; omega
  · intro e
    split at e
    · rename_i reg
      let c := fun w => Fin.castLE e (name (act m w x))
      have eq (a b) (q : c a = c b) : act m a x = act m b x := by
        have h : name (act m a x) = name (act m b x) := Fin.ext (congrArg (@Fin.val n) q)
        exact (pack_state _).symm.trans ((congrArg state h).trans (pack_state _))
      exact ⟨c,Bool,_,trace_report m x,(fibres _ _).mpr eq,
        (fibres _ _).mpr fun a b q => (fibres _ _).mp ((trace_iff r).mpr reg) _ _ (eq a b q)⟩
    · let c := fun w => Fin.castLE e (tag (act m w x) (trace m x w))
      have eq (a b) (q : c a = c b) : act m a x = act m b x ∧ trace m x a = trace m x b :=
        tag_eq.mp (Fin.ext (congrArg (@Fin.val n) q))
      exact ⟨c,Bool,_,trace_report m x,(fibres _ _).mpr fun a b q => (eq a b q).1,
        (fibres _ _).mpr fun a b q => (eq a b q).2⟩

theorem capacity_witness :
    Fits example16 (0,0) 16 ∧ ¬ Fits Control.machine (0,0) 31 ∧
    Fits Control.machine (0,0) 32 := by
  have h := witnesses (0,0)
  rw [minimum h.1.1,minimum h.2.1.1,minimum h.2.1.1,
      ite_eq_left (example16.regular_iff.mp realized),ite_eq_right Control.failure.2]
  decide

end React.Formation
end ObeliskV6.Bridges.ExchangeSelectors
