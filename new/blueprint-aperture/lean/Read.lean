import Cube
namespace Aperture
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192
abbrev Mask := Fin 16
def on (m : Mask) (i : Nat) := m.val.testBit i
def size (m : Mask) :=
  (on m 0).toNat + (on m 1).toNat + (on m 2).toNat + (on m 3).toNat
def proper (m : Mask) := m.val ≠ 0 ∧ m.val ≠ 15
instance (m : Mask) : Decidable (proper m) := by unfold proper; infer_instance

def window (f : Sites) (m : Mask) (x : V) :=
  fourSum (gate (on m 0) (delta f.a x)) (gate (on m 1) (delta f.b x))
    (gate (on m 2) (delta f.c x)) (gate (on m 3) (delta f.d x))
def read (f : Sites) (m : Mask) (x y : V) := B (window f m x) y
def select (m : Mask) (v : Bits) :=
  ((on m 0 && v.a) ^^ (on m 1 && v.b)) ^^ ((on m 2 && v.c) ^^ (on m 3 && v.d))
def pair (u v : Bits) : Bits := ⟨u.a && v.a, u.b && v.b, u.c && v.c, u.d && v.d⟩
theorem product (f : Sites) (m : Mask) (x y : V) :
    read f m x y = select m (pair (ev f x) (ev f y)) := by
  simp only [read,window,fourSum,polar,delta_gate,gate_read,select,pair,ev]

/-- Distinct probes with the membership held fixed across their two returns. -/
def classify (f : Sites) (m : Mask) (k : Nat) :=
  read f m 16 32 || (if k = 2 then read f m 16 64 else read f m 64 128)
theorem two : ∀ m : Mask, proper m →
    classify E m (size m) = false ∧ classify U m (size m) = true := by decide +kernel

/-- Uniform opposite answers are impossible on any of the three cardinalities.
    Four unrestricted ambient comparisons with x give the first four parameters,
    and those with y give the last four. -/
private theorem no_opposites : ∀ a b c d i j k l : Bool, ∀ r : Fin 4, r.val ≠ 0 →
    ∀ t : Bool, ¬ (∀ m : Mask, size m = r.val →
      select m (pair ⟨a,b,c,d⟩ ⟨i,j,k,l⟩) = t ∧
      select m (pair (mix ⟨a,b,c,d⟩) (mix ⟨i,j,k,l⟩)) = !t) := by decide +kernel

private theorem nonempty (r : Fin 4) : ∃ m : Mask, size m = r.val :=
  (by decide : ∀ u : Fin 4, ∃ m : Mask, size m = u.val) r

private theorem diff (a b : Bool) (h : a ≠ b) : b = !a := by
  cases a <;> cases b <;> simp_all

theorem sameBit (x y : V) (r : Fin 4) (hr : r.val ≠ 0) :
    ∃ m n : Mask, size m = r.val ∧ size n = r.val ∧ read E m x y = read U n x y := by
  apply Classical.byContradiction
  intro h
  have every (m n : Mask) (hm : size m = r.val) (hn : size n = r.val) :
      read E m x y ≠ read U n x y := fun e => h ⟨m,n,hm,hn,e⟩
  obtain ⟨p,hp⟩ := nonempty r
  apply no_opposites (ev E x).a (ev E x).b (ev E x).c (ev E x).d
    (ev E y).a (ev E y).b (ev E y).c (ev E y).d r hr (read E p x y)
  intro m hm
  change select m (pair (ev E x) (ev E y)) = read E p x y ∧
    select m (pair (mix (ev E x)) (mix (ev E y))) = !(read E p x y)
  rw [← product, ← mixed, ← mixed, ← product]
  exact ⟨(diff _ _ (every m p hm hp).symm).trans (diff _ _ (every p p hp hp).symm).symm,
    diff _ _ (every p m hp hm)⟩

def triangle (f : Sites) (m : Mask) :=
  read f m 16 32 || read f m 16 64 || read f m 32 64

theorem three : ∀ m : Mask, proper m → triangle E m = false ∧ triangle U m = true := by decide +kernel
private theorem null_pair : ∀ a b c d i j k l : Bool, ∃ m : Mask, proper m ∧
    select m ⟨a,b,c,d⟩ = false ∧ select m ⟨i,j,k,l⟩ = false := by decide +kernel

/-- If size is hidden, the zero branch of any adaptive two-query strategy
    remains feasible in both frames. Its final decision on that branch must tie. -/
theorem adaptive_zero (f : Sites) (x y : V) (u v : Bool → V) :
    ∃ m : Mask, proper m ∧ read f m x y = false ∧
      read f m (u (read f m x y)) (v (read f m x y)) = false := by
  let p := pair (ev f x) (ev f y)
  let q := pair (ev f (u false)) (ev f (v false))
  obtain ⟨m,hm,h,h'⟩ := null_pair p.a p.b p.c p.d q.a q.b q.c q.d
  have z : read f m x y = false := (product ..).trans h
  refine ⟨m,hm,z,?_⟩
  rw [z,product]
  exact h'

#print axioms product
#print axioms two
#print axioms sameBit
#print axioms three
#print axioms adaptive_zero
end Aperture
