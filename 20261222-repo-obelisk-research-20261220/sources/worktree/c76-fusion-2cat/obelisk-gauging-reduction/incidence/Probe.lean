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
