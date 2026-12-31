import Read
/- Effective contact means the elementary F18 contribution was nonzero.
   A changed register alone does not identify a physical site. -/
namespace Aperture
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

def separate (f : Sites) (m : Mask) (k : Nat) : Bool :=
  if k = 2 then
    let y := if read f m 240 48 then (32 : V) else 64
    read f m 16 y
  else
    read f m 48 64 ^^ read f m 192 16

def touches (v x : V) := decide (turn v x ≠ x)
def once (v : V) := touches v 48 ^^ touches v 192
def contacted (f : Sites) :=
  [f.a,f.b,f.c,f.d].all (fun v => once v && touches v 240)

theorem effective : contacted E = true ∧ contacted U = true := by decide
theorem service : ∀ m : Mask, proper m →
    separate E m (size m) = false ∧ separate U m (size m) = true := by decide +kernel

/-- Service on every permitted pair in a frame requires that every index
    be sensitive to at least one of the two launches. -/
def covers (p q : Bits) :=
  ((p.a || q.a) && (p.b || q.b) && (p.c || q.c) && (p.d || q.d)) = true
def wt (p : Bits) := p.a.toNat + p.b.toNat + p.c.toNat + p.d.toNat
def same (p : Bits) := p.a = p.b ∧ p.b = p.c ∧ p.c = p.d
def zero (p q : Bits) := ∃ m : Mask, size m = 2 ∧ select m p = false ∧ select m q = false
def rich (p q : Bits) := wt p = 2 ∧ wt q = 2 ∧
  ∀ i j : Bool, (i || j) = true → ∃ m : Mask, size m = 2 ∧ select m p = i ∧ select m q = j

instance (p q : Bits) : Decidable (covers p q) := by unfold covers; infer_instance
instance (p : Bits) : Decidable (same p) := by unfold same; infer_instance
instance (p q : Bits) : Decidable (zero p q) := by unfold zero; infer_instance
instance (p q : Bits) : Decidable (rich p q) := by unfold rich; infer_instance

/-- In a single frame, two-bit labels either coincide somewhere or biject
    with the four possible values. In the latter case every nonzero XOR occurs. -/
private theorem labels (p q : Bits) : ¬ zero p q → rich p q :=
  (by decide +kernel : ∀ a b c d i j k l : Bool,
    ¬ zero ⟨a,b,c,d⟩ ⟨i,j,k,l⟩ → rich ⟨a,b,c,d⟩ ⟨i,j,k,l⟩)
      p.a p.b p.c p.d q.a q.b q.c q.d

private theorem constant (p : Bits) :
    (∀ m : Mask, size m = 2 → select m p = false) → same p :=
  (by decide : ∀ a b c d : Bool,
    (∀ m : Mask, size m = 2 → select m ⟨a,b,c,d⟩ = false) → same ⟨a,b,c,d⟩)
      p.a p.b p.c p.d

/-- A constant coefficient product here and a balanced product there
    force a sparse launch here. In the weight-two case the launch itself
    is the balanced product in the other frame. -/
private theorem sparse (u v : Bits) :
    same (pair u v) → wt (pair (mix u) (mix v)) = 2 →
    wt u ≤ 2 ∧ (wt u = 2 → pair (mix u) (mix v) = u) := by
  have aux : ∀ a b c d i j k l : Bool,
      same (pair ⟨a,b,c,d⟩ ⟨i,j,k,l⟩) →
      wt (pair (mix ⟨a,b,c,d⟩) (mix ⟨i,j,k,l⟩)) = 2 →
      wt ⟨a,b,c,d⟩ ≤ 2 ∧ (wt ⟨a,b,c,d⟩ = 2 →
        pair (mix ⟨a,b,c,d⟩) (mix ⟨i,j,k,l⟩) = ⟨a,b,c,d⟩) := by decide +kernel
  exact aux u.a u.b u.c u.d v.a v.b v.c v.d

private theorem complement (p q : Bits) :
    covers p q → wt p ≤ 2 → wt q ≤ 2 → wt p = 2 ∧ wt q = 2 ∧ zero p q :=
  (by decide +kernel : ∀ a b c d i j k l : Bool,
    covers ⟨a,b,c,d⟩ ⟨i,j,k,l⟩ → wt ⟨a,b,c,d⟩ ≤ 2 → wt ⟨i,j,k,l⟩ ≤ 2 →
      wt ⟨a,b,c,d⟩ = 2 ∧ wt ⟨i,j,k,l⟩ = 2 ∧ zero ⟨a,b,c,d⟩ ⟨i,j,k,l⟩)
      p.a p.b p.c p.d q.a q.b q.c q.d

def apart (p q r s : Bits) :=
  ∀ m n : Mask, size m = 2 → size n = 2 →
    select m p = select n r → select m q = select n s → False

private theorem cannot_miss (a b c d : Bits) (serviceHere : covers a c)
    (h : apart (pair a b) (pair c d) (pair (mix a) (mix b)) (pair (mix c) (mix d))) :
    zero (pair (mix a) (mix b)) (pair (mix c) (mix d)) := by
  apply Classical.byContradiction
  intro hh
  obtain ⟨u,v,all⟩ := labels _ _ hh
  have z (m : Mask) (hm : size m = 2) :
      select m (pair a b) = false ∧ select m (pair c d) = false := by
    cases e : (select m (pair a b) || select m (pair c d))
    · cases f : select m (pair a b) <;> cases g : select m (pair c d) <;> simp_all
    · obtain ⟨n,hn,i,j⟩ := all _ _ e
      exact False.elim (h m n hm hn i.symm j.symm)
  obtain ⟨x,y⟩ := sparse a b (constant _ (fun m hm => (z m hm).left)) u
  obtain ⟨w,t⟩ := sparse c d (constant _ (fun m hm => (z m hm).right)) v
  obtain ⟨hx,hw,hz⟩ := complement a c serviceHere x w
  apply hh
  rw [y hx,t hw]
  exact hz

theorem mix_twice (p : Bits) : mix (mix p) = p :=
  (by decide : ∀ a b c d : Bool, mix (mix ⟨a,b,c,d⟩) = ⟨a,b,c,d⟩) p.a p.b p.c p.d

/-- The query order is launch x, reader y, launch z, reader w.
    Coverage is simultaneous on the two frames. For k = 2 a fixed pair
    of queries therefore cannot also classify the frame. -/
theorem static_collision (x y z w : V)
    (se : covers (ev E x) (ev E z)) (su : covers (ev U x) (ev U z)) :
    ∃ m n : Mask, size m = 2 ∧ size n = 2 ∧
      read E m x y = read U n x y ∧ read E m z w = read U n z w := by
  simp only [product,mixed] at *
  apply Classical.byContradiction
  intro bad
  have h : apart (pair (ev E x) (ev E y)) (pair (ev E z) (ev E w))
      (pair (mix (ev E x)) (mix (ev E y))) (pair (mix (ev E z)) (mix (ev E w))) :=
    fun m n hm hn i j => bad ⟨m,n,hm,hn,i,j⟩
  obtain ⟨n,hn,f,g⟩ := cannot_miss _ _ _ _ se h
  have back := cannot_miss (ev U x) (ev U y) (ev U z) (ev U w)
  simp only [mixed,mix_twice] at back
  obtain ⟨m,hm,i,j⟩ := back su (fun m n hm hn i j => h n m hn hm i.symm j.symm)
  exact h m n hm hn (i.trans f.symm) (j.trans g.symm)

def allServed (f : Sites) (x z : V) :=
  ∀ m : Mask, size m = 2 →
    (on m 0 → (touches f.a x || touches f.a z) = true) ∧
    (on m 1 → (touches f.b x || touches f.b z) = true) ∧
    (on m 2 → (touches f.c x || touches f.c z) = true) ∧
    (on m 3 → (touches f.d x || touches f.d z) = true)

private theorem touch_implies (v x : V) : touches v x → B v x := by
  unfold touches turn
  cases h : B v x <;> simp

private theorem covered (v x z : V) (h : (touches v x || touches v z) = true) :
    (B v x || B v z) = true := by
  rw [Bool.or_eq_true] at *
  exact h.imp (touch_implies v x) (touch_implies v z)

theorem needs_cover (f : Sites) (x z : V) (h : allServed f x z) :
    covers (ev f x) (ev f z) := by
  have ⟨a,b,_,_⟩ := h 3 (by decide)
  have ⟨_,_,c,d⟩ := h 12 (by decide)
  simp only [covers,ev, Bool.and_eq_true]
  exact ⟨⟨⟨covered _ _ _ (a (by decide)),covered _ _ _ (b (by decide))⟩,
    covered _ _ _ (c (by decide))⟩,covered _ _ _ (d (by decide))⟩

theorem no_static_pair (x y z w : V)
    (se : allServed E x z) (su : allServed U x z) :
    ∃ m n : Mask, size m = 2 ∧ size n = 2 ∧
      read E m x y = read U n x y ∧ read E m z w = read U n z w :=
  static_collision x y z w (needs_cover _ _ _ se) (needs_cover _ _ _ su)

#print axioms effective
#print axioms service
#print axioms no_static_pair
end Aperture
