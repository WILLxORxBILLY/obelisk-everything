import Std
/- No scalar arithmetic is in the input. F r s acts on the old third link.
   The triangle equation is the scalar consequence of a crossing on
   four slots. The orbit hypothesis uses both orientations. -/
namespace Local
variable {L : Type}

structure Law (L : Type) where
  z : L
  F : L → L → L → L
  G : L → L → L → L
  fg : ∀ r s x, F r s (G r s x) = x
  gf : ∀ r s x, G r s (F r s x) = x
  left : ∀ s x, F z s x = x
  right : ∀ r x, F r z x = x
  crossing : ∀ r p u t l x,
    F r (F p u t) (F l u x) = F (F r p l) u (F r t x)

namespace Law
variable (C : Law L)
theorem commute (r s p q x : L) :
    C.F r s (C.F p q x) = C.F p q (C.F r s x) := by
  simpa only [C.left,C.right] using C.crossing r C.z q s p x

def Central (f : L → L) := ∀ r s x, f (C.F r s x) = C.F r s (f x)

theorem back {f : L → L} (h : C.Central f) (r s x : L) :
    f (C.G r s x) = C.G r s (f x) := by
  have e := congrArg (C.G r s) (h r s (C.G r s x))
  rw [C.fg,C.gf] at e
  exact e.symm

theorem cc (r s : L) : C.Central (C.F r s) := C.commute r s

theorem cg (r s : L) : C.Central (C.G r s) := by
  intro p q x
  exact (C.back (C.cc p q) r s x).symm

theorem comp {f g : L → L} (h : C.Central f) (k : C.Central g) :
    C.Central (fun x => f (g x)) := by
  intro r s x
  change f (g (C.F r s x)) = C.F r s (f (g x))
  rw [k r s x,h r s]

-- The diagonal is the only seed.
inductive InOrbit : L → Prop where
 | root : InOrbit C.z
 | step {x} : InOrbit x → ∀ r s, InOrbit (C.F r s x)
 | undo {x} : InOrbit x → ∀ r s, InOrbit (C.G r s x)

theorem translate {x} (p : C.InOrbit x) :
    ∃ f : L → L, C.Central f ∧ f C.z = x ∧ ∃ y, f y = C.z := by
  induction p with
  | root => exact ⟨id,fun _ _ _ => rfl,rfl,C.z,rfl⟩
  | step _ a b ih =>
    obtain ⟨f,h,k,y,j⟩ := ih
    refine ⟨_,C.comp (C.cc a b) h,congrArg _ k,C.G a b y,?_⟩
    rw [C.back h,j,C.fg]
  | @undo x _ a b ih =>
    obtain ⟨f,h,k,y,j⟩ := ih
    refine ⟨_,C.comp (C.cg a b) h,congrArg _ k,C.F a b y,?_⟩
    rw [h a b,j,C.gf]

def Connected := ∀ x, C.InOrbit x
variable {C} (w : C.Connected)
include w in
theorem determine {f g : L → L} (h : C.Central f) (k : C.Central g)
    (e : f C.z = g C.z) (x : L) : f x = g x := by
  induction w x with
  | root => exact e
  | step _ a b ih => rw [h a b,k a b,ih]
  | undo _ a b ih => rw [C.back h,C.back k,ih]

noncomputable def add (w : C.Connected) (x : L) : L → L :=
  Classical.choose (C.translate (w x))

theorem spec (w : C.Connected) (x : L) :
    C.Central (add w x) ∧ add w x C.z = x ∧ ∃ y, add w x y = C.z :=
  Classical.choose_spec (C.translate (w x))

theorem az (w : C.Connected) (x : L) : add w x C.z = x := (spec w x).2.1
theorem za (w : C.Connected) (x : L) : add w C.z x = x :=
  determine w (spec w C.z).1 (g:=id) (fun _ _ _ => rfl) (az w C.z) x

theorem assoc (w : C.Connected) (x y t : L) :
    add w (add w x y) t = add w x (add w y t) := by
  apply determine w (spec w _).1 (C.comp (spec w x).1 (spec w y).1)
  simp only [az]

theorem advance (w : C.Connected) (r s x y : L) :
    add w (C.F r s x) y = C.F r s (add w x y) := by
  apply determine w (spec w _).1 (C.comp (C.cc r s) (spec w x).1)
  simp only [az]

theorem comm (w : C.Connected) (x y : L) : add w x y = add w y x := by
  induction w x with
  | root => rw [az,za]
  | step _ a b ih => rw [advance,ih,(spec w y).1 a b]
  | @undo x _ a b ih =>
    have e := advance w a b (C.G a b x) y
    rw [C.fg,ih] at e
    have j := congrArg (C.G a b) e
    rw [C.gf] at j
    rw [C.back (spec w y).1]
    exact j.symm

def mul (C : Law L) (a b : L) := C.F a b C.z
theorem shift (w : C.Connected) (r s x : L) :
    add w (C.mul r s) x = C.F r s x := by
  rw [mul,advance,za]

-- Two specializations of the crossing law propagate to the whole orbit.
theorem mulAssoc (r p u : L) (C : Law L) :
    C.mul r (C.mul p u) = C.mul (C.mul r p) u := by
  simpa only [mul,C.left,C.right] using C.crossing r p u C.z C.z C.z

theorem shiftLeft (C : Law L) (r p u t : L) :
    C.mul r (C.F p u t) = C.F (C.mul r p) u (C.mul r t) := by
  simpa only [mul,C.left] using C.crossing r p u t C.z C.z

theorem shiftRight (C : Law L) (r p u t : L) :
    C.mul (C.F r p t) u = C.F r (C.mul p u) (C.mul t u) := by
  simpa only [mul,C.right] using (C.crossing r p u C.z t C.z).symm

theorem distL (w : C.Connected) (a x y : L) :
    C.mul a (add w x y) = add w (C.mul a x) (C.mul a y) := by
  induction w x with
  | root => simp only [mul,C.right,za]
  | step _ r s ih => rw [advance,C.shiftLeft,ih,C.shiftLeft,advance]
  | @undo x _ r s ih =>
    have e := advance w r s (C.G r s x) y
    rw [C.fg] at e
    rw [e,C.shiftLeft] at ih
    have f := C.shiftLeft a r s (C.G r s x)
    rw [C.fg] at f
    rw [f,advance] at ih
    simpa only [C.gf] using congrArg (C.G (C.mul a r) s) ih

theorem distR (w : C.Connected) (a x y : L) :
    C.mul (add w x y) a = add w (C.mul x a) (C.mul y a) := by
  induction w x with
  | root => simp only [mul,C.left,za]
  | step _ r s ih => rw [advance,C.shiftRight,ih,C.shiftRight,advance]
  | @undo x _ r s ih =>
    have e := advance w r s (C.G r s x) y
    rw [C.fg] at e
    rw [e,C.shiftRight] at ih
    have f := C.shiftRight r s a (C.G r s x)
    rw [C.fg] at f
    rw [f,advance] at ih
    simpa only [C.gf] using congrArg (C.G r (C.mul s a)) ih

#print axioms commute
#print axioms spec
#print axioms assoc
#print axioms comm
#print axioms shift
#print axioms mulAssoc
#print axioms distL
#print axioms distR
end Law
end Local

namespace Local.Law
variable {L : Type} (C : Law L)
theorem operatorAssoc (r p u d : L) :
    C.F r (C.mul p u) d = C.F (C.mul r p) u d := by
  simpa only [mul,C.left,C.right] using C.crossing r p u C.z C.z d
theorem slotL (r p u t d : L) :
    C.F r (C.F p u t) d = C.F r (C.mul p u) (C.F r t d) := by
  rw [C.operatorAssoc]
  simpa only [mul,C.left] using C.crossing r p u t C.z d
theorem slotR (r p u t d : L) :
    C.F (C.F r p t) u d = C.F (C.mul r p) u (C.F t u d) := by
  rw [← C.operatorAssoc]
  simpa only [mul,C.right] using (C.crossing r p u C.z t d).symm
#print axioms operatorAssoc
#print axioms slotL
#print axioms slotR
end Local.Law
