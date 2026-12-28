import ForceDictionary
import Obelisk.Pairs
/-!
Algebraic consequences on the rational carrier. No scheduler, update,
inner product or storage convention is part of these definitions.
-/
open ObeliskUnified ObeliskV6.Forms.Traceless ObeliskV6.Forms.BinaryForm
open Obelisk.ExteriorField Obelisk.Games
namespace Ends
abbrev V := Rat × Rat
def act (T : Traceless) (v : V) := T.app v.1 v.2
def scale (k : Rat) (v : V) : V := (k*v.1,k*v.2)
def line (p q : Port Rat) : Traceless :=
  let t := el ⟨p,q⟩
  ⟨t.a,t.b,t.c⟩

theorem ends (p q : Port Rat) :
    let d := bracket p q
    line q p = line p q ∧ (line p q).sq = d*d ∧
    act (line p q) (p.u,p.v) = scale (-d) (p.u,p.v) ∧
    act (line p q) (q.u,q.v) = scale d (q.u,q.v) := by
  simp only [line, el, Traceless.sq, act, Traceless.app, scale, bracket,
    Prod.mk.injEq, Traceless.mk.injEq]
  grind

theorem twice (T : Traceless) (v : V) : act T (act T v) = scale T.sq v := by
  simp only [act, Traceless.app, Traceless.sq, scale, Prod.mk.injEq]
  grind

theorem cancel {k x y : Rat} (h : k ≠ 0) (e : k*x = k*y) : x = y := by
  have eq : k*(x-y) = 0 := by grind
  have z := (Rat.mul_eq_zero.mp eq).resolve_left h
  grind

theorem recover (T : Traceless) (h : T.sq ≠ 0) : Covers (act T) id := by
  intro x y eq
  have e := congrArg (act T) eq
  rw [twice, twice] at e
  simp only [scale,Prod.mk.injEq] at e
  exact Prod.ext (cancel h e.1) (cancel h e.2)

theorem active (T : Traceless) (l m u v w z : Rat)
    (a : T.app u v = (l*u,l*v)) (b : T.app w z = (m*w,m*z))
    (d : ¬ Same u v w z) (h : T ≠ Traceless.zero) :
    m = -l ∧ T.sq = l*l ∧ Covers (act T) id := by
  have r := state_exists_iff_active_two_ends T l m u v w z a b d
  exact ⟨r.1,r.2.1,recover T (Ne.symm (Rat.ne_of_lt ((r.2.2.2.mp h).2)))⟩

theorem word (w : List Traceless) (h : ∀ T ∈ w, T.sq ≠ 0) :
    Covers (fun x : V => w.foldl (fun v T => act T v) x) id := by
  induction w with
  | nil => exact fun _ _ e => e
  | cons t w ih =>
    intro x y e
    exact recover t (h t (by simp)) x y
      (ih (fun s hs => h s (by simp [hs])) (act t x) (act t y) e)

-- Unnormalized spectral components (kI+T, kI-T). No division required.
def part (T : Traceless) (k : Rat) (v : V) : V :=
  (k*v.1 + (act T v).1,k*v.2 + (act T v).2)
theorem complementary (T : Traceless) (k : Rat) (hk : k ≠ 0) :
    Covers (fun v => (part T k v, part T (-k) v)) id := by
  intro x y h
  simp only [part,Prod.mk.injEq] at h
  have a : k*x.1 = k*y.1 := by grind
  have b : k*x.2 = k*y.2 := by grind
  exact Prod.ext (cancel hk a) (cancel hk b)

theorem one_side (T : Traceless) (k : Rat) (v : V) (hv : v ≠ (0,0))
    (e : act T v = scale (-k) v) : ¬ Covers (part T k) id := by
  intro h
  apply hv
  apply h
  simp only [part,scale,Prod.mk.injEq,act,Traceless.app] at *
  grind

theorem same_side (T : Traceless) (k : Rat) (sq : T.sq = k*k) (v : V) :
    part T k (act T v) = scale k (part T k v) := by
  simp only [part, twice, sq, scale, Prod.mk.injEq]
  grind

theorem shared (p q r : Port Rat) (h : bracket p r ≠ 0) (h4 : q.u ≠ 0 ∨ q.v ≠ 0) :
    let N := Traceless.comm (line p q) (line q r)
    N.sq = 0 ∧ N ≠ Traceless.zero ∧ act N (q.u,q.v) = (0,0) ∧ ¬ Covers (act N) id := by
  intro N
  have sq : N.sq = 0 := by
    simp only [N,line,el,Traceless.comm,Traceless.sq]
    grind
  have kill : act N (q.u,q.v) = (0,0) := by
    simp only [act, N,line,el,Traceless.comm,Traceless.app,Prod.mk.injEq]
    grind
  have nz : N ≠ Traceless.zero := by
    intro eq
    have b : 4 * bracket p r * q.u * q.u = 0 := by
      have e := congrArg Traceless.b eq
      simp only [N,line,el,Traceless.comm,Traceless.zero] at e
      unfold bracket
      grind
    have c : 4 * bracket p r * q.v * q.v = 0 := by
      have e := congrArg Traceless.c eq
      simp only [N,line,el,Traceless.comm,Traceless.zero] at e
      unfold bracket
      grind
    simp only [Rat.mul_eq_zero] at b c
    grind
  refine ⟨sq,nz,kill,?_⟩
  intro ok
  have bad := ok (q.u,q.v) (0,0) (by rw [kill]; simp [act,Traceless.app] <;> grind)
  simp only [id,Prod.mk.injEq] at bad
  grind

theorem cell {Θ : Type} : Covers
    (fun p : Obelisk.Pt Rat Θ => (Obelisk.radialSetpoint p, Obelisk.verticalSetpoint p)) id := by
  intro p q e
  apply Obelisk.pair_injective
  all_goals
    simp only [Obelisk.pairX,Obelisk.pairY, id, Obelisk.radialSetpoint, Obelisk.verticalSetpoint,
      Obelisk.Pt.mk.injEq, Prod.mk.injEq] at *
    grind

#print axioms cancel
-- One supplied rational linear reading. This is a test on the carrier,
-- independent of the interpreter's bit-valued incidence of a LineVal.
def readAt (u v : Rat) (x : V) := u*x.1 + v*x.2
def samples (T : Traceless) (u v : Rat) (x : V) : Nat → Rat
  | 0 => readAt u v x
  | n+1 => samples T u v (act T x) n

theorem single_fails (u v : Rat) (h : u ≠ 0 ∨ v ≠ 0) :
    ¬ Covers (readAt u v) id := by
  intro ok
  have e := ok (-v,u) (0,0) (by simp only [readAt]; grind)
  simp only [id,Prod.mk.injEq] at e
  grind

theorem two_samples (T : Traceless) (u v : Rat) (h : u ≠ 0 ∨ v ≠ 0) :
    Covers (fun x => (readAt u v x, readAt u v (act T x))) id ↔ T.fixPoly (-v) u ≠ 0 := by
  constructor
  · intro ok hz
    have e := ok (-v,u) (0,0) (by
      simp only [Prod.mk.injEq, readAt, act, Traceless.app, Traceless.fixPoly] at *
      grind)
    simp only [id,Prod.mk.injEq] at e
    grind
  · intro nz x y e
    simp only [Prod.mk.injEq, readAt, act, Traceless.app] at e
    apply Prod.ext
    · apply cancel nz
      simp only [id,Traceless.fixPoly]
      grind
    · apply cancel nz
      simp only [id,Traceless.fixPoly]
      grind

theorem all_samples (T : Traceless) (u v : Rat) :
    Covers (samples T u v) id ↔ Covers (fun x => (readAt u v x, readAt u v (act T x))) id := by
  constructor
  · intro ok x y eq
    apply ok
    funext n
    have aux : ∀ m a b, (readAt u v a,readAt u v (act T a)) =
        (readAt u v b,readAt u v (act T b)) → samples T u v a m = samples T u v b m := by
      intro m
      induction m with
      | zero => exact fun _ _ e => congrArg Prod.fst e
      | succ n ih =>
        intro a b e
        apply ih (act T a) (act T b)
        apply Prod.ext
        · exact congrArg Prod.snd e
        · have ab : readAt u v a = readAt u v b := congrArg Prod.fst e
          simp only [twice,scale,readAt] at ab ⊢
          grind
    exact aux n x y eq
  · intro ok x y e
    exact ok x y (Prod.ext (congrFun e 0) (congrFun e 1))

#print axioms single_fails
#print axioms two_samples
#print axioms all_samples
-- Fixed shared port Q=(1,0), normalized other ends (t,1).
-- Each factor has the opposite overall sign to the walkthrough's at_port.
-- The product and commutator are unchanged by negating both factors.
def member (t : Rat) := line ⟨1,0⟩ ⟨t,1⟩
def meeting (a b : Rat) (v : V) := act (member a) (act (member b) v)
theorem difference (a b : Rat) (v : V) :
    meeting a b v = (v.1 + 2*(a-b)*v.2, v.2) ∧
    act (Traceless.comm (member a) (member b)) v = (4*(a-b)*v.2,0) := by
  simp only [meeting, member, act, Traceless.comm, Traceless.app, line, el, Prod.mk.injEq]
  grind

theorem contact_fibre (a b c d : Rat) :
    meeting a b = meeting c d ↔ ∃ t, c = a+t ∧ d = b+t := by
  constructor
  · intro e
    have h := congrFun e (0,1)
    rw [(difference _ _ _).1,(difference _ _ _).1] at h
    simp only [Prod.mk.injEq] at h
    exact ⟨c-a,by grind,by grind⟩
  · rintro ⟨t,rfl,rfl⟩
    funext v
    rw [(difference _ _ _).1,(difference _ _ _).1]
    grind

theorem contact_inverse (a b : Rat) (v : V) : meeting b a (meeting a b v) = v := by
  rw [(difference _ _ _).1, (difference _ _ _).1]
  cases v
  simp only [Prod.mk.injEq]
  grind

theorem network {I : Type} (a b : I → Rat) (base : I) :
    (∀ i, meeting (a i) (a base) = meeting (b i) (b base)) ↔
      ∃ t, ∀ i, b i = a i + t := by
  constructor
  · intro h
    refine ⟨b base - a base, ?_⟩
    intro i
    obtain ⟨t,c,d⟩ := (contact_fibre _ _ _ _).mp (h i)
    grind
  · rintro ⟨t,h⟩ i
    exact (contact_fibre _ _ _ _).mpr ⟨t,h i,h base⟩

#print axioms difference
#print axioms contact_fibre
#print axioms contact_inverse
#print axioms network
#print axioms ends
#print axioms twice
#print axioms recover
#print axioms active
#print axioms word
#print axioms complementary
#print axioms one_side
#print axioms same_side
#print axioms shared
#print axioms cell
end Ends
