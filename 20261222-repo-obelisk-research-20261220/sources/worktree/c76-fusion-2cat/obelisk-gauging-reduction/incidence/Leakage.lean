import Obelisk
set_option autoImplicit false
namespace Vacuum
variable {C I : Type}
abbrev Table (C I : Type) := C → I → Int
def dark (v : I → Int) := ∀ i, v i = 0
def live (v : I → Int) := ∃ i, v i ≠ 0
def exit (u v : Table C I) (c : C) := live (u c) ∧ dark (v c)
def project (g : C → C → Int) (c : C) (x : Table C I) : Table C I :=
  fun j i => 4096 * x j i - g j c * x c i

-- A common linear diagnostic on the history functions.
structure Filter (I : Type) where
  f : (I → Int) → I → Int
  lin : ∀ (x y : I → Int) (n : Int) (i : I),
    f (fun j => 4096 * x j - n * y j) i = 4096 * f x i - n * f y i
  zero : ∀ i, f (fun _ => 0) i = 0

def agrees (F : Filter I) (u v : Table C I) :=
  ∀ c, dark (u c) ↔ dark (F.f (v c))
theorem stop (F : Filter I) (u v : Table C I) (h : agrees F u v) (c : C) :
    ¬exit u v c := by
  rintro ⟨⟨i,ne⟩,hv⟩
  have eq : v c = fun _ => 0 := funext hv
  apply ne
  apply (h c).mpr
  rw [eq]
  exact F.zero

theorem keep (g : C → C → Int) (F : Filter I) (u v : Table C I)
    (h : agrees F u v) (c : C) (off : dark (u c)) :
    agrees F (project g c u) (project g c v) := by
  have silent := (h c).mp off
  intro j
  have a : dark (project g c u j) ↔ dark (u j) := by
    unfold dark project
    apply forall_congr'
    intro i
    rw [off i]
    omega
  have b : dark (F.f (project g c v j)) ↔ dark (F.f (v j)) := by
    unfold dark project
    apply forall_congr'
    intro i
    rw [F.lin, silent i]
    omega
  exact a.trans ((h j).trans b.symm)

def run (g : C → C → Int) : List C → Table C I → Table C I
  | [],x => x
  | c::w,x => run g w (project g c x)
def priorDark (g : C → C → Int) : List C → Table C I → Prop
  | [],_ => True
  | c::w,x => dark (x c) ∧ priorDark g w (project g c x)

theorem allDepth (g : C → C → Int) (F : Filter I) (u v : Table C I)
    (h : agrees F u v) (w : List C) (off : priorDark g w u) (last : C) :
    ¬exit (run g w u) (run g w v) last := by
  induction w generalizing u v with
  | nil => exact stop F u v h last
  | cons c w ih =>
    exact ih _ _ (keep g F u v h c off.1) off.2

-- Scan until the FIRST untwisted live hit. It cannot be a conclusive hit.
inductive clean (g : C → C → Int) : List C → Table C I → Table C I → Prop
  | nil (u v) : clean g [] u v
  | cons (u v c w) : (dark (u c) ∨ dark (v c)) →
      clean g w (project g c u) (project g c v) → clean g (c::w) u v

theorem mustWaste (g : C → C → Int) (F : Filter I) (u v : Table C I)
    (h : agrees F u v) (w : List C) (last : C)
    (win : exit (run g w u) (run g w v) last) : ¬ clean g w u v := by
  intro k
  induction k with
  | nil => exact stop F _ _ h last win
  | cons u v c w either _ ih =>
    have off : dark (u c) := by
      rcases either with hu|hv
      · exact hu
      · intro i
        exact Classical.byContradiction (fun ne => stop F u v h c ⟨⟨i,ne⟩,hv⟩)
    exact ih (keep g F u v h c off) win

-- At most two first-hit tests cannot give both verdicts.
def bothTwo (g : C → C → Int) (u v : Table C I) (c d : C) :=
  (exit u v c ∧ exit (project g c v) (project g c u) d) ∨
  (exit v u c ∧ exit (project g c u) (project g c v) d)
theorem lower (g : C → C → Int) (F : Filter I) (u v : Table C I)
    (h : agrees F u v) (c d : C) : ¬bothTwo g u v c d := by
  rintro (⟨a,_⟩|⟨a,b⟩)
  · exact stop F u v h c a
  · exact stop F _ _ (keep g F u v h c a.2) d b

-- Concrete family of six pivot subtractions. Each row is an integer linear expression.
def subtract (pivot : Fin 6 → I) (b : Fin 6 → I → Int)
    (x : I → Int) (i : I) (l : List (Fin 6)) :=
  (l.map (fun k => b k i * x (pivot k))).sum

theorem linear (p : Fin 6 → I) (b : Fin 6 → I → Int) (x y : I → Int)
    (n : Int) (i : I) (l : List (Fin 6)) :
    subtract p b (fun j => 4096*x j - n*y j) i l =
      4096*subtract p b x i l - n*subtract p b y i l := by
  unfold subtract
  induction l with
  | nil => simp
  | cons c l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [Int.mul_add, Int.mul_add, Int.mul_sub]
    rw [Int.mul_left_comm (b c i) 4096, Int.mul_left_comm (b c i) n]
    omega

def six (p : Fin 6 → I) (b : Fin 6 → I → Int) : Filter I where
  f x i := x i - subtract p b x i (List.finRange 6)
  lin x y n i := by
    dsimp only
    rw [linear, Int.mul_sub, Int.mul_sub]
    omega
  zero i := by
    have h (l : List (Fin 6)) : subtract p b (fun _ => 0) i l = 0 := by
      unfold subtract
      induction l <;> simp_all
    rw [h]
    rfl

-- Obelisk decoder for the quotient observation on the disjoint union of caps and strips.
theorem recover {X : Type} (F : Filter I) (U V : X → C → I → Int)
    (h : ∀ x, agrees F (U x) (V x)) :
    let r := fun z : X × C => dark (F.f (V z.1 z.2))
    ∃ decode : {y // ∃ z, r z = y} → Prop, ∀ z, decode ⟨r z,z,rfl⟩ = dark (U z.1 z.2) := by
  dsimp
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).2
  intro x y e
  exact propext (((h _ _).trans (Iff.of_eq e)).trans (h _ _).symm)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms stop
#print axioms keep
#print axioms allDepth
#print axioms mustWaste
#print axioms lower
#print axioms linear
#print axioms six
#print axioms recover
end Vacuum

namespace Leak
open Vacuum
variable {C I : Type}
structure Gate (C : Type) where
  c : C
  d : Int
  a : Int
  b : Int
  hd : d ≠ 0
  diff : a ≠ b

def mix (g : C → C → Int) (z : Gate C) (r : Int) (v : Table C I) (j : C) (i : I) :=
  z.d * v j i - r * (g j z.c * v z.c i)
-- Latest gate at head. Each reachable earlier state has both successors.
inductive Reach (g : C → C → Int) (v : Table C I) :
    List (Gate C) → Table C I → Prop
  | base : Reach g v [] v
  | step {w x} (z : Gate C) (r : Int) (h : r = z.a ∨ r = z.b)
      (k : Reach g v w x) : Reach g v (z::w) (mix g z r x)

def mute (g : C → C → Int) (v : Table C I) (w : List (Gate C)) (j : C) :=
  ∀ x, Reach g v w x → dark (x j)

theorem split (d a b x y : Int) (hd : d ≠ 0) (ab : a ≠ b)
    (ha : d*x-a*y = 0) (hb : d*x-b*y = 0) : x = 0 ∧ y = 0 := by
  have k : (a-b)*y = 0 := by rw [Int.sub_mul]; omega
  have z := (Int.mul_eq_zero.mp k).resolve_left (by omega)
  rw [z, Int.mul_zero, Int.sub_zero] at ha
  exact ⟨(Int.mul_eq_zero.mp ha).resolve_left hd,z⟩

theorem eliminate (g : C → C → Int) (v : Table C I) (w : List (Gate C))
    (z : Gate C) (j : C) : mute g v (z::w) j ↔
    mute g v w j ∧ (g j z.c = 0 ∨ mute g v w z.c) := by
  constructor
  · intro h
    have eq (x) (e : Reach g v w x) (i : I) :=
      split z.d z.a z.b (x j i) (g j z.c*x z.c i) z.hd z.diff
        (h _ (.step z z.a (.inl rfl) e) i) (h _ (.step z z.b (.inr rfl) e) i)
    refine ⟨fun x e i => (eq x e i).1, ?_⟩
    by_cases p : g j z.c = 0
    · exact Or.inl p
    exact Or.inr (fun x e i => (Int.mul_eq_zero.mp (eq x e i).2).resolve_left p)
  · rintro ⟨h,k⟩ x e i
    cases e with
    | step _ r _ prev =>
      unfold mix
      rw [h _ prev i]
      rcases k with p|p
      · simp [p]
      · simp [p _ prev i]

theorem transfer (g : C → C → Int) (u v : Table C I)
    (h : ∀ j, dark (v j) → dark (u j)) (w : List (Gate C)) (j : C) :
    mute g v w j → mute g u w j := by
  induction w generalizing j with
  | nil =>
    intro hv x e
    cases e
    exact h j (hv _ .base)
  | cons z w ih =>
    rw [eliminate, eliminate]
    exact fun e => ⟨ih _ e.1, e.2.imp_right (ih _)⟩

theorem obstruction (g : C → C → Int) (F : Filter I) (u v : Table C I)
    (h : agrees F u v) (w : List (Gate C)) (j : C) :
    mute g v w j → mute g u w j := by
  apply transfer
  intro c off i
  exact Classical.byContradiction (fun ne => stop F u v h c ⟨⟨i,ne⟩,off⟩)

-- If every pair of ports overlaps then only the last gate needs to be inspected
-- to add its own port to the necessary set at each backward step.
def need (j : C) (w : List (Gate C)) := j :: w.map Gate.c
theorem closure (g : C → C → Int) (ng : ∀ i j, g i j ≠ 0)
    (v : Table C I) (w : List (Gate C)) (j : C) :
    mute g v w j ↔ ∀ k ∈ need j w, dark (v k) := by
  induction w generalizing j with
  | nil =>
    simp only [need,List.map_nil,List.mem_singleton,forall_eq]
    exact ⟨fun h => h v .base,fun h x e => by cases e; exact h⟩
  | cons z w ih =>
    rw [eliminate, ih, ih, or_iff_right (ng _ _)]
    simp only [need,List.map_cons,List.forall_mem_cons]
    exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.2⟩,h.2⟩⟩
#print axioms split
#print axioms eliminate
#print axioms transfer
#print axioms obstruction
#print axioms closure
end Leak

namespace Leak
-- Let r be the strength at L6. The next exact projection removes this entire term.
theorem bypass (a b c r : Int) :
    8*(64*c-r*a) - (64*b-8*r*a) = 64*(8*c-b) := by grind
theorem residue (a b c r s : Int) (off : 8*c = b) :
    8*(64*c-r*a) - s*(64*b-8*r*a) = (1-s)*(64*b-8*r*a) := by grind
#print axioms bypass
#print axioms residue
end Leak

namespace Leak
open Vacuum
variable {C I : Type}
-- Even with arbitrary prefix states, a possible hit at the start of an uncertain
-- block cannot be excluded in that world by a later hit in the block.
theorem persists (g : C → C → Int) (ng : ∀ i j, g i j ≠ 0) (v : Table C I)
    (w : List (Gate C)) (j k : C) (hk : k ∈ w.map Gate.c)
    (hv : live (v k)) : ¬mute g v w j := by
  rintro h
  obtain ⟨i,e⟩ := hv
  exact e ((closure g ng v w j).mp h k (List.mem_cons.mpr (.inr hk)) i)

-- At a native input every raw cap is live, even without knowing which history.
theorem nativeFirst (g : C → C → Int) (ng : ∀ i j, g i j ≠ 0) (v : Table C I)
    (h : ∀ k, live (v k)) (w : List (Gate C)) (j : C) : ¬mute g v w j := by
  intro m
  obtain ⟨i,e⟩ := h j
  exact e ((closure g ng v w j).mp m j (by simp [need]) i)

-- Chronological segments. Before the first verdict and from it to the second,
-- each segment must escape the fully uncertain model.
theorem twoIntervals (g : C → C → Int) (ng : ∀ i j, g i j ≠ 0)
    (wrongFirst rightFirst : Table C I)
    (h : ∀ k, live (wrongFirst k)) (early late : List (Gate C))
    (j k : C) (hk : k ∈ late.map Gate.c) (success : live (rightFirst k)) :
    (¬mute g wrongFirst early k) ∧ (¬mute g rightFirst late j) :=
  ⟨nativeFirst g ng _ h _ _, persists g ng _ _ _ _ hk success⟩
#print axioms persists
#print axioms nativeFirst
#print axioms twoIntervals
end Leak
