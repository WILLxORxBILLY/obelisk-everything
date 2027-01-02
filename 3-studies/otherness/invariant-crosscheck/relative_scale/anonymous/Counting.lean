import Obelisk
import Read
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap
noncomputable section
variable {V : Type} {G : Graph V}

def count (T : V → Equiv.Perm V) (x y : V) : ℕ → V
  | 0 => x
  | 1 => y
  | n+2 => T (count T x y (n+1)) (count T x y n)

-- This version quantifies over all admissible vertex symmetries.
-- The equation is checked before choosing either end of any edge.
def counting (R : Graph V) (T : V → Equiv.Perm V) (x a b : V) (p q : ℕ) :=
  ∃ y z, R x y ∧ R a y ∧ R x z ∧ R b z ∧ count T x y p = count T x z q

def ratioQuery (G : Graph V) (x a b : V) (p q : ℕ) :=
  ∀ T : V → Equiv.Perm V, (∀ v, moving G v (T v)) → counting (read G T) T x a b p q

theorem query (r : View G) (e : Exact G) (x a b : V) (p q : ℕ) :
    ratioQuery G x a b p q ↔ counting r.val (spin r) x a b p q := by
  have m (v) : moving G v (spin r v) := ⟨(cert r v).1,(cert r v).2.1⟩
  constructor
  · intro h
    have k := h _ m
    rwa [reads_turns r.property (cert r)] at k
  intro h T F
  have u : T = spin r := funext (fun v => (one_cell r.property v).mp e _ _
    (F v).1 (m v).1 (F v).2 (m v).2)
  rwa [u,reads_turns r.property (cert r)]

theorem count_sym (r : View G) (a x y : V) (n : ℕ) :
    spin r a (count (spin r) x y n) =
      count (spin r) (spin r a x) (spin r a y) n := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n hn hs =>
    simp only [count,← hs,← hn]
    rw [reflection,invol]

open PortPairs.Line
def ray (t : ℚ) : Vertex := pair table (show (none : Pt) ≠ some t by simp)

theorem ray_fixed (t : ℚ) (p : Pt) :
    (ray t).val p = p ↔ p = none ∨ p = some t := fixed rational_model Anonymous.space _ _

theorem ray_inj : Function.Injective ray := by
  intro i j e
  have f := (ray_fixed i (some i)).mpr (.inr rfl)
  rw [e,ray_fixed] at f
  exact Option.some.inj (f.resolve_left (by simp))

theorem ray_move (t z : ℚ) : spin actual (ray t) (ray z) = ray (2*t-z) := by
  rw [real_spin]
  unfold ray
  rw [Anonymous.turn_pair]
  apply Subtype.ext
  change s table (s table none (some t) none) (s table none (some t) (some z)) = _
  rw [PortPairs.Line.reflect]
  rfl

theorem ray_count (t : ℚ) (n : ℕ) :
    count (spin actual) pole (ray t) n = ray (n*t) := by
  induction n using Nat.twoStepInduction with
  | zero => rw [count,Nat.cast_zero,zero_mul]; rfl
  | one => rw [count,Nat.cast_one,one_mul]
  | more n hn hs =>
    rw [count,hn,hs,ray_move]
    congr 1
    push_cast
    ring

def flip := spin actual (spoke 1 (by decide))
theorem flip_pole : flip pole = pole :=
  ((Second.mirror actual _).2.2 _).mpr (.inr (rev actual (incidence _)))

theorem flip_spoke {i : ℚ} (hi : 0 < i) :
    flip (spoke i hi) = spoke (1/i) (by positivity) := by
  unfold flip
  rw [spoke_move]
  have e : 1^2/i = 1/i := by ring
  exact (show ∀ a b : ℚ, ∀ ha : 0 < a, ∀ hb : 0 < b, a = b → spoke a ha = spoke b hb
    from by rintro _ _ _ _ rfl; rfl) _ _ _ _ e

theorem flip_count (t : ℚ) (n : ℕ) :
    count (spin actual) pole (flip (ray t)) n = flip (ray (n*t)) := by
  rw [← ray_count]
  exact (show flip (count (spin actual) pole (ray t) n) =
    count (spin actual) pole (flip (ray t)) n by
    have g := count_sym actual (spoke 1 (by decide)) pole (ray t) n
    rw [show spin actual (spoke 1 (by decide)) pole = pole from flip_pole] at g
    exact g).symm

theorem flip_zero (t : ℚ) : (flip (ray t)).val (some 0) = some 0 := by
  have p := Blind.image_fix rational_model (spoke 1 (by decide)) (ray t)
    ((ray_fixed t none).mpr (.inl rfl))
  have f := (switch rational_model Anonymous.space _ (show (none : Pt) ≠ some 0 by decide)).mp
    ((PortChoice.reverse _ _).mp (incidence (i := 1) (by decide)))
  rw [f] at p
  unfold flip
  rw [real_spin]
  exact p

def link (a y : Vertex) := actual.val pole y ∧ actual.val a y

theorem flip_link {i : ℚ} (hi : 0 < i) (y : Vertex) :
    link (spoke (1/i) (by positivity)) (flip y) ↔ link (spoke i hi) y := by
  have e (u v : Vertex) : actual.val (flip u) (flip v) = actual.val u v :=
    congrFun (congrFun (cert actual (spoke 1 (by decide))).2.2 u) v
  have f := e pole y
  rw [flip_pole] at f
  unfold link
  rw [← flip_spoke hi,f,e]

theorem on_ray {i : ℚ} (hi : 0 < i) (t : ℚ) :
    link (spoke i hi) (ray t) ↔ t = i ∨ t = -i := by
  have k : (spoke i hi).val (some t) = some t ↔ t = i ∨ t = -i := by
    rw [show (spoke i hi).val (some t) = some t ↔ some t = some i ∨ some t = some (-i)
      from fixed rational_model Anonymous.space _ _]
    simp
  have n : (spoke i hi).val none ≠ none := by
    intro eq
    exact (show (none : Pt) = some i ∨ none = some (-i)
      from (fixed rational_model Anonymous.space _ _).mp eq).elim (by simp) (by simp)
  constructor
  · intro h
    obtain ⟨p,u,v,_⟩ := stationary rational_model _ _ h.2
    rcases (ray_fixed t p).mp v with rfl|rfl
    · exact (n u).elim
    exact k.mp u
  intro e
  have ht : t ≠ 0 := by rcases e with rfl|rfl <;> linarith
  refine ⟨corner rational_model Anonymous.space _ _
    (fun f => ht (Option.some.inj f.symm)), (shared rational_model Anonymous.space _ _).mpr
      ⟨⟨some t,k.mpr e,(ray_fixed t _).mpr (.inr rfl)⟩,?_⟩⟩
  intro eq
  apply n
  rw [eq]
  exact (ray_fixed t _).mpr (.inl rfl)

theorem links {i : ℚ} (hi : 0 < i) (y : Vertex) :
    link (spoke i hi) y ↔
      (∃ t, (t = i ∨ t = -i) ∧ y = ray t) ∨
      (∃ t, (t = 1/i ∨ t = -(1/i)) ∧ y = flip (ray t)) := by
  have first {k : ℚ} (hk : 0 < k) (z : Vertex)
      (l : link (spoke k hk) z) (f : z.val none = none) :
      ∃ t, (t = k ∨ t = -k) ∧ z = ray t := by
    obtain ⟨p,np,e⟩ := rebase rational_model Anonymous.space z f
    cases p with
    | none => exact (np rfl).elim
    | some t => rw [e] at l; exact ⟨t,(on_ray hk t).mp l,e⟩
  have back : flip (flip y) = y := invol actual _ y
  constructor
  · intro l
    obtain ⟨p,hp,yp,_⟩ := stationary rational_model _ _ l.1
    rcases (ray_fixed 0 p).mp hp with rfl|rfl
    · exact .inl (first hi y l yp)
    have f := Blind.image_fix rational_model (spoke 1 (by decide)) y yp
    have g := (switch rational_model Anonymous.space _ (show (none : Pt) ≠ some 0 by decide)).mp
      ((PortChoice.reverse _ _).mp (incidence (i := 1) (by decide)))
    have h0 : (spoke 1 (by decide)).val (some 0) = none :=
      (congrArg (spoke 1 (by decide)).val g.symm).trans (twice rational_model _ _)
    rw [h0] at f
    have u : (flip y).val none = none := by unfold flip; rw [real_spin]; exact f
    obtain ⟨t,t0,t1⟩ := first _ (flip y) ((flip_link hi y).mpr l) u
    exact .inr ⟨t,t0,back.symm.trans (congrArg flip t1)⟩
  rintro (⟨t,e,rfl⟩|⟨t,e,rfl⟩)
  · exact (on_ray hi _).mpr e
  apply (flip_link hi _).mp
  rw [show flip (flip (ray t)) = ray t from invol actual _ _]
  exact (on_ray _ _).mpr e
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.query
#print axioms AnonymousScale.count_sym
#print axioms AnonymousScale.ray_fixed
#print axioms AnonymousScale.ray_inj
#print axioms AnonymousScale.ray_move
#print axioms AnonymousScale.ray_count
#print axioms AnonymousScale.flip_pole
#print axioms AnonymousScale.flip_spoke
#print axioms AnonymousScale.flip_count
#print axioms AnonymousScale.flip_zero
#print axioms AnonymousScale.flip_link
#print axioms AnonymousScale.on_ray
#print axioms AnonymousScale.links
