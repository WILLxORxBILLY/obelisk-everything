import Persistent
namespace Arbitrary
open Persistent
set_option maxHeartbeats 40000000
set_option synthInstance.maxSize 4096

structure Memory (X : Type) where
  see : X → V
  write : X → V → X
  idle : ∀ p, write p 0 = p
  covers : ∀ p a, see (write p a) = xor (see p) a
  cancel : ∀ a p q, write p a = write q a → p = q
  order : ∀ p a b, a ≠ 0 → b ≠ 0 → a ≠ b →
    write (write p a) b ≠ write (write p b) a

variable {X : Type} (M : Memory X)
abbrev State3 (X : Type) := X × X × X
def step3 (p : State3 X) (g : Op × V) : State3 X :=
  let (x,r,d) := p
  let w (k i : X) (j : V) := M.write k (F (M.see i) j)
  match g.1 with
  | .xrd => (w x r (M.see d),r,d)
  | .xry => (w x r g.2,r,d)
  | .rxd => (x,w r x (M.see d),d)
  | .rxy => (x,w r x g.2,d)
  | .dxy => (x,r,w d x g.2)
  | .dry => (x,r,w d r g.2)

def executable (T : X → X) := ∃ l : List (Op × V), ∀ x r d : X,
    l.foldl (step3 M) (x,r,d) = (T x,r,d)
def respects (T : X → X) (f : V → V) :=
  ∀ p a b, T (M.write p (F a b)) = M.write (T p) (F (f a) (f b))
def allows (f : V → V) := ∃ T, executable M T ∧ respects M T f ∧
    ∀ p, M.see (T p) = f (M.see p)

theorem fixed (T : X → X) (dev : executable M T) (p : X) (hp : M.see p = 0) :
    T p = p := by
  have freeze (l : List (Op × V)) : l.foldl (step3 M) (p,p,p) = (p,p,p) := by
    induction l with
    | nil => rfl
    | cons g l ih =>
      have e : step3 M (p,p,p) g = (p,p,p) := by
        rcases g with ⟨o,y⟩
        cases o <;> simp [step3,hp,F,M.idle]
      rw [List.foldl_cons,e,ih]
  obtain ⟨l,h⟩ := dev
  exact congrArg Prod.fst ((h p p p).symm.trans (freeze l))

theorem fresh {T : X → X} {f : V → V} (law : respects M T f) (p : X) (a : V) :
    T (M.write p a) = M.write (T p) (f a) := by
  have e : ∀ t : V, F t t = t := by decide +kernel
  simpa only [e] using law p a a

theorem closed {f : V → V} (h : allows M f) (p : X) (hp : M.see p = 0)
    (l : List V) (end0 : M.see (l.foldl M.write p) = 0) :
    l.foldl M.write p = (l.map f).foldl M.write p := by
  obtain ⟨T,dev,law,_⟩ := h
  have nat (w : List V) (x : X) :
      T (w.foldl M.write x) = (w.map f).foldl M.write (T x) := by
    induction w generalizing x with
    | nil => rfl
    | cons a w ih => rw [List.foldl_cons,ih,fresh M law,List.map_cons,List.foldl_cons]
  simpa only [fixed M T dev _ end0,fixed M T dev p hp] using nat l p

theorem noSwap {f : V → V} (h : allows M f) (p : X) (hp : M.see p = 0)
    (a b c : V) (ha : a ≠ 0) (hb : b ≠ 0) (ne : a ≠ b)
    (sum : xor (xor (xor 0 a) b) c = 0) (fa : f a = b) (fb : f b = a) (fc : f c = c) :
    False := by
  have e := closed M h p hp [a,b,c] (by simp only [List.foldl_cons,List.foldl_nil,M.covers,hp,sum])
  simp only [List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil,fa,fb,fc] at e
  exact M.order p a b ha hb ne (M.cancel c _ _ e)

def cyclic (f : V → V) := f = id ∨ f = rot ∨ f = rot ∘ rot
theorem onlyCycles {f : V → V} (h : allows M f) (p : X) (hp : M.see p = 0)
    (inj : ∀ a b, f a = f b → a = b) : cyclic f := by
  have z : f 0 = 0 := by
    obtain ⟨T,d,_,cov⟩ := h
    simpa only [fixed M T d p hp,hp] using (cov p).symm
  have ne {a b : V} (e : a ≠ b) : f a ≠ f b := fun q => e (inj a b q)
  have nz {a : V} (e : a ≠ 0) : f a ≠ 0 := z ▸ ne e
  have six : ∀ a b c : V, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c →
      (a,b,c) = (1,2,3) ∨ (a,b,c) = (2,3,1) ∨ (a,b,c) = (3,1,2) ∨
      (a,b,c) = (2,1,3) ∨ (a,b,c) = (3,2,1) ∨ (a,b,c) = (1,3,2) := by decide +kernel
  have s := six (f 1) (f 2) (f 3) (nz (by decide)) (nz (by decide)) (nz (by decide))
    (ne (by decide)) (ne (by decide)) (ne (by decide))
  have four : ∀ t : V, t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by decide +kernel
  simp only [Prod.mk.injEq] at s
  rcases s with q|q|q|q|q|q
  · left; funext t; rcases four t with rfl|rfl|rfl|rfl <;> simp [z,q]
  · right; left; funext t; rcases four t with rfl|rfl|rfl|rfl <;> simp [z,q,rot]
  · right; right; funext t; rcases four t with rfl|rfl|rfl|rfl <;> simp [z,q,rot]
  · exact (noSwap M h p hp 1 2 3 (by decide) (by decide) (by decide) (by decide) q.1 q.2.1 q.2.2).elim
  · exact (noSwap M h p hp 1 3 2 (by decide) (by decide) (by decide) (by decide) q.1 q.2.2 q.2.1).elim
  · exact (noSwap M h p hp 2 3 1 (by decide) (by decide) (by decide) (by decide) q.2.1 q.2.2 q.1).elim

theorem square {f : V → V} (h : allows M f) (p : X) (hp : M.see p = 0) (a : V) :
    M.write (M.write p a) a = M.write (M.write p (f a)) (f a) := by
  have q : ∀ t : V, xor (xor 0 t) t = 0 := by decide +kernel
  exact closed M h p hp [a,a] (by simp only [List.foldl_cons,List.foldl_nil,M.covers,hp,q])

-- The C4 semidirect C4 action. Coordinates are residues modulo four.
abbrev Pair := V × V
def look (p : Pair) : V := ⟨(p.1.val % 2 + 2 * (p.2.val % 2)) % 4,Nat.mod_lt _ (by decide)⟩
def letter (a : V) : Pair := if a = 0 then (0,0) else if a = 1 then (1,0)
  else if a = 2 then (0,1) else (1,1)
def act (p : Pair) (a : V) : Pair :=
  let q := letter a
  (if q.2.val % 2 = 0 then q.1 + p.1 else q.1 - p.1, q.2 + p.2)

local instance allPair (P : Pair → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ i j : V, P (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩

def rival : Memory Pair where
  see := look
  write := act
  idle := by decide +kernel
  covers := by decide +kernel
  cancel := by decide +kernel
  order := by decide +kernel

def returns (N : Memory Pair) : Prop :=
  ∀ p : Pair, ∀ a b c : V,
    (a ≠ 0 → N.write (N.write p a) a ≠ p) ∧
    (a ≠ 0 → b ≠ 0 → a ≠ b →
      N.write (N.write (N.write (N.write p a) b) a) b ≠ p ∧
      (c ≠ 0 → a ≠ c → b ≠ c → N.write (N.write (N.write p a) b) c ≠ p))

theorem rivalReturns : returns rival := by unfold returns; decide +kernel
theorem rivalRigid (f : V → V) (h : allows rival f) (inj : ∀ a b, f a = f b → a = b) :
    f = id := by
  rcases onlyCycles rival h (0,0) rfl inj with e|e|e
  · exact e
  · subst f
    exact (by decide +kernel : act (act (0,0) 1) 1 ≠ act (act (0,0) (rot 1)) (rot 1))
      (square rival h (0,0) rfl 1) |>.elim
  · subst f
    exact (by decide +kernel : act (act (0,0) 1) 1 ≠ act (act (0,0) (rot (rot 1))) (rot (rot 1)))
      (square rival h (0,0) rfl 1) |>.elim

-- A second cyclic action. The slot is a residue, not a pair of independent bits.
def tick (v a : V) : V :=
  let j := xor v a
  if v = 0 ∨ a = 0 then 0 else if j = 0 ∨ j = rot v then 1 else 2
def advance (p : Pair) (a : V) : Pair := (xor p.1 a,p.2 + tick p.1 a)
def ring : Memory Pair where
  see := Prod.fst
  write := advance
  idle := by decide +kernel
  covers := by decide +kernel
  cancel := by decide +kernel
  order := by decide +kernel

theorem ringReturns : returns ring := by unfold returns; decide +kernel
theorem ringLaw : respects ring (fun p => (rot p.1,p.2)) rot := by
  unfold respects
  decide +kernel
theorem eight :
    ∀ p : Pair, let w := fun q => advance q 1
    w (w (w (w p))) ≠ p ∧ w (w (w (w (w (w (w (w p))))))) = p := by decide +kernel

#print axioms fixed
#print axioms closed
#print axioms onlyCycles
#print axioms rivalReturns
#print axioms rivalRigid
#print axioms ringLaw
#print axioms ringReturns
#print axioms eight
end Arbitrary
