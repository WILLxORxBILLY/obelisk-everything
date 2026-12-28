import Persistent

namespace BoundaryTransport
open Persistent
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096

-- Chronological product, with the same visible and hidden coordinates as push.
def join (p q : H) : H :=
  (xor p.1 q.1, xor (xor p.2 q.2) (delta p.1 q.1))
def atom (a : V) : H := (a,0)
def swap (a : V) := route 1 a
def shear (k : V) : V := if k = 1 then 3 else if k = 3 then 1 else k
def mirror (p : H) : H := (swap p.1,shear p.2)
def fixedMirror (p : H) : H := (swap p.1,xor p.2 (if p.1 = 0 then 0 else 2))
def cycle (p : H) : H := (rot p.1,p.2)

theorem associative : ∀ a b c i j k : V,
    join (join (a,i) (b,j)) (c,k) = join (a,i) (join (b,j) (c,k)) := by decide +kernel
theorem elementary : ∀ a i t : V, join (a,i) (atom t) = push (a,i) t := by decide +kernel

-- Even fixing the named letters as a set does not exclude a reflection.
theorem reflection :
    (∀ x i y j : V, mirror (join (x,i) (y,j)) = join (mirror (x,i)) (mirror (y,j))) ∧
    (∀ x i : V, mirror (mirror (x,i)) = (x,i)) ∧
    (∀ x : V, mirror (atom x) = atom (swap x)) ∧
    (∀ x y : V, swap (F x y) = F (swap x) (swap y)) ∧
    (∀ x i t : V, mirror (push (x,i) t) = push (mirror (x,i)) (swap t)) ∧
    mirror (0,1) = (0,3) ∧ swap 2 = 3 ∧ swap 3 = 2 := by decide +kernel

-- Alternatively fix the entire blank fibre but change the lifts of letters.
theorem fixedReflection :
    (∀ x i y j : V, fixedMirror (join (x,i) (y,j)) =
      join (fixedMirror (x,i)) (fixedMirror (y,j))) ∧
    (∀ x i : V, fixedMirror (fixedMirror (x,i)) = (x,i)) ∧
    (∀ k : V, fixedMirror (0,k) = (0,k)) ∧
    (∀ x i k : V, fixedMirror (shift k (x,i)) = shift k (fixedMirror (x,i))) ∧
    fixedMirror (atom 1) ≠ atom 1 := by decide +kernel

def natural (T : H → H) (f : V → V) : Prop :=
  ∀ p a, T (push p a) = push (T p) (f a)
def triangle (p : H) (a b c : V) := push (push (push p a) b) c
def cyclic (f : V → V) : Prop :=
  f = id ∨ f = rot ∨ f = rot ∘ rot

-- One fixed triangle detects all three odd permutations.
theorem test : ∀ a b c k : V, a ≠ 0 → b ≠ 0 → c ≠ 0 →
    a ≠ b → b ≠ c → a ≠ c →
    (triangle (0,k) a b c = shift k (triangle (0,0) 1 2 3) ↔
    (a,b,c) = (1,2,3) ∨ (a,b,c) = (2,3,1) ∨ (a,b,c) = (3,1,2)) := by decide +kernel

theorem classification (T : H → H) (f : V → V)
    (inj : ∀ a b, f a = f b → a = b) (zero : f 0 = 0)
    (blank : (T (0,0)).1 = 0)
    (offsets : ∀ k, T (0,k) = shift k (T (0,0)))
    (law : natural T f) : cyclic f := by
  have neq {a b : V} (h : a ≠ b) : f a ≠ f b := fun e => h (inj _ _ e)
  have nz {a : V} (h : a ≠ 0) : f a ≠ 0 := zero ▸ neq h
  obtain ⟨k,hk⟩ : ∃ k, T (0,0) = (0,k) := ⟨_,Prod.ext blank rfl⟩
  have t : triangle (0,k) (f 1) (f 2) (f 3) = shift k (triangle (0,0) 1 2 3) := by
    have act : T (triangle (0,0) 1 2 3) = triangle (T (0,0)) (f 1) (f 2) (f 3) := by
      unfold triangle
      rw [law,law,law]
    rw [hk] at act
    rw [← act]
    have closed : triangle (0,0) 1 2 3 = (0,1) := by decide +kernel
    rw [closed,offsets,hk]
    exact (by decide +kernel : ∀ u : V, shift 1 (0,u) = shift u (0,1)) k
  have h := (test (f 1) (f 2) (f 3) k (nz (by decide)) (nz (by decide))
    (nz (by decide)) (neq (by decide)) (neq (by decide)) (neq (by decide))).mp t
  have four : ∀ x : V, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by decide +kernel
  simp only [Prod.mk.injEq] at h
  rcases h with h | h | h
  · left
    funext x
    rcases four x with rfl | rfl | rfl | rfl <;> simp [zero,h]
  · right; left
    funext x
    rcases four x with rfl | rfl | rfl | rfl <;> simp [zero,h,rot]
  · right; right
    funext x
    rcases four x with rfl | rfl | rfl | rfl <;> simp [zero,h,rot]

-- Actual circuits. A stage uses a prescribed read-only control. Scratch
-- values carry across stages, even if a stage leaves them changed.
abbrev Triple := H × H × H
abbrev Stage := List Op × H
def stage (p : Triple) (s : Stage) : Triple :=
  let v := s.1.foldl step (p.1,p.2.1,p.2.2,s.2)
  (v.1,v.2.1,v.2.2.1)
def move (k : V) (p : Triple) : Triple := (shift k p.1,p.2)
theorem stable (k : V) (p : Triple) (l : List Stage) :
    l.foldl stage (move k p) = move k (l.foldl stage p) := by
  have zero : ∀ x : V, xor x 0 = x := by decide +kernel
  have once (u : Triple) (s : Stage) : stage (move k u) s = move k (stage u s) := by
    have h := through (k,0,0,0) (u.1,u.2.1,u.2.2,s.2) s.1
    have hz : ∀ a : H, shift 0 a = a := fun a => Prod.ext rfl (zero a.2)
    simp only [offset,hz] at h
    simp only [stage,move,h]
  induction l generalizing p with
  | nil => rfl
  | cons s l ih => simp only [List.foldl_cons,once,ih]

def implements (T : H → H) : Prop :=
  ∃ l : List Stage, ∀ x r d : H, l.foldl stage (x,r,d) = (T x,r,d)
theorem unchanged (T : H → H) (device : implements T) (k : V) :
    T (0,k) = shift k (T (0,0)) := by
  obtain ⟨l,h⟩ := device
  have s := stable k ((0,0),(0,0),(0,0)) l
  have z : shift k (0,0) = (0,k) := (by decide +kernel : ∀ a : V, shift a (0,0) = (0,a)) k
  simp only [move,z,h,Prod.mk.injEq] at s
  exact s.1

theorem runRow (x r d y : H) :
    stage (x,r,d) (word,y) = ((route y.1 x.1,x.2),r,d) := by
  unfold stage
  rw [show (x,r,d,y) = ((x.1,x.2),(r.1,r.2),(d.1,d.2),(y.1,y.2)) from rfl, restored]

theorem cycleBuilt : implements cycle := by
  refine ⟨[(word,(2,0)),(word,(1,0))], ?_⟩
  intro x r d
  have table : ∀ a : V, route 1 (route 2 a) = rot a := by decide +kernel
  simp only [List.foldl_cons,List.foldl_nil,runRow,table,cycle]

theorem cycleLaw : natural cycle rot := by
  rintro ⟨a,b⟩ c
  revert a b c
  decide +kernel

theorem exactRoutes (f : V → V) (inj : ∀ a b, f a = f b → a = b) (zero : f 0 = 0) :
    (∃ T, implements T ∧ (∀ u : H, (T u).1 = f u.1) ∧ natural T f) ↔ cyclic f := by
  constructor
  · rintro ⟨T,device,cover,law⟩
    exact classification T f inj zero ((cover (0,0)).trans zero) (unchanged T device) law
  · rintro (rfl | rfl | rfl)
    · exact ⟨id,⟨[],fun _ _ _ => rfl⟩,fun _ => rfl,fun _ _ => rfl⟩
    · exact ⟨cycle,cycleBuilt,fun _ => rfl,cycleLaw⟩
    · obtain ⟨l,h⟩ := cycleBuilt
      refine ⟨cycle ∘ cycle,⟨l ++ l,?_⟩,fun _ => rfl,?_⟩
      · intro x r d
        rw [List.foldl_append,h,h]
        rfl
      · intro p a
        simp only [Function.comp_apply]
        rw [cycleLaw,cycleLaw]

-- A 20-write correction makes the product-preserving reflection executable.
open Persistent.Op
def echo (a : V) : Stage := ([rxy,xry,xry,rxy,rxy,rxy],(a,0))
def adjust : List Stage := [([xry,xry],(1,0)),echo 1,echo 2,echo 3]
def charge (p : H) : H := (p.1,xor p.2 (if p.1 = 0 then 0 else 2))
def toggle (x r : H) : H := shift (if r.1 = 0 then 0 else 2) x
theorem doubleLaw (x r d : H) :
    stage (x,r,d) ([xry,xry],(1,0)) = (toggle x r,r,d) := by
  have eq : ∀ a b c : V, push (push (a,b) (F c 1)) (F c 1) =
      toggle (a,b) (c,0) := by decide +kernel
  exact Prod.ext (eq x.1 x.2 r.1) rfl
def flag (x r : H) (a : V) : H := toggle x (push r (F x.1 a))
theorem echoLaw (x r d : H) (a : V) (ha : a ≠ 0) :
    stage (x,r,d) (echo a) = (flag x r a,r,d) := by
  have eq : ∀ i j c t : V, t ≠ 0 →
      push (push (i,j) (F c t)) (F c t) = toggle (i,j) (c,0) := by decide +kernel
  have back : ∀ i j c : V, push (push (push (push (i,j) c) c) c) c = (i,j) := by decide +kernel
  let v := push r (F x.1 a)
  let u := push (push x (F v.1 a)) (F v.1 a)
  have e : u = flag x r a := eq x.1 x.2 v.1 a ha
  change (u,push (push (push v (F u.1 a)) (F u.1 a)) (F u.1 a),d) = _
  rw [e]
  exact Prod.ext rfl (Prod.ext (back r.1 r.2 (F x.1 a)) rfl)
theorem adjustLaw (x r d : H) :
    adjust.foldl stage (x,r,d) = (charge x,r,d) := by
  have eq : ∀ i j c : V, let u := (i,j); let v := (c,0)
    flag (flag (flag (toggle u v) v 1) v 2) v 3 = charge u := by decide +kernel
  simp only [adjust,List.foldl_cons,List.foldl_nil]
  rw [doubleLaw,echoLaw _ _ _ 1 (by decide),echoLaw _ _ _ 2 (by decide),
      echoLaw _ _ _ 3 (by decide)]
  exact Prod.ext (eq x.1 x.2 r.1) rfl

theorem executableReflection : implements fixedMirror := by
  refine ⟨(word,(1,0)) :: adjust, ?_⟩
  intro x r d
  rw [List.foldl_cons,runRow,adjustLaw]
  have z : ∀ a b : V, charge (route 1 a,b) = fixedMirror (a,b) := by decide +kernel
  exact Prod.ext (z x.1 x.2) rfl

-- Changing the diagram to the actual two-input write is equivalent.
def mixed (T : H → H) (f : V → V) : Prop :=
  ∀ p a b, T (push p (F a b)) = push (T p) (F (f a) (f b))
theorem writeLaw (T : H → H) (f : V → V)
    (cov : ∀ a b, f (F a b) = F (f a) (f b)) : mixed T f ↔ natural T f := by
  have diag : ∀ a : V, F a a = a := by decide +kernel
  constructor
  · intro h p a
    simpa only [diag] using h p a a
  · intro h p a b
    rw [h,cov]

theorem exactMixed (f : V → V) (inj : ∀ a b, f a = f b → a = b) (zero : f 0 = 0) :
    (∃ T, implements T ∧ (∀ u : H, (T u).1 = f u.1) ∧ mixed T f) ↔ cyclic f := by
  constructor
  · rintro ⟨T,d,v,h⟩
    refine (exactRoutes f inj zero).mp ⟨T,d,v,?_⟩
    have diag : ∀ a : V, F a a = a := by decide +kernel
    intro p a
    simpa only [diag] using h p a a
  · intro c
    obtain ⟨T,d,v,h⟩ := (exactRoutes f inj zero).mpr c
    have cov : ∀ a b, f (F a b) = F (f a) (f b) := by
      rcases c with rfl | rfl | rfl <;> decide +kernel
    exact ⟨T,d,v,(writeLaw T f cov).mpr h⟩

#print axioms exactMixed
#print axioms associative
#print axioms elementary
#print axioms reflection
#print axioms fixedReflection
#print axioms executableReflection
#print axioms exactRoutes
#print axioms writeLaw
end BoundaryTransport
