import HistoryTwo

/-! Reachability is derived from the sixteen-state assumptions.
No history group or label symmetry is required. -/
namespace TwistStudy.Memory.Privilege
open Joint Return Circuit
variable {m : Machine} {i j k : Key} {x : X}
set_option synthInstance.maxSize 4096

def Pass (m : Machine) (x : X) (i j k : Key) :=
  Reads (trial (step m i) (step m j) (step m k) x) direct
def One (a b c : Prop) := (a ∧ ¬b ∧ ¬c) ∨ (¬a ∧ b ∧ ¬c) ∨ (¬a ∧ ¬b ∧ c)
def Lone (m : Machine) (x : X) :=
  One (Pass m x 0 1 2) (Pass m x 1 0 2) (Pass m x 2 0 1)
def Three (m : Machine) (x : X) :=
  Pass m x 0 1 2 ∧ Pass m x 1 0 2 ∧ Pass m x 2 0 1
def TwoPass (m : Machine) (x : X) :=
  ∃ i j k, perm i j k ∧ Pass m x i j k ∧ Pass m x j i k

theorem shift (r : Reuse m x) {u v : Path} (e : Joint.actual m x u = Joint.actual m x v)
    (w : Path) : Joint.actual m (Joint.actual m x w) u = Joint.actual m (Joint.actual m x w) v := by
  rw [← Auxiliary.at_append,← Auxiliary.at_append]
  exact (fibres _ _).mp r (u,w) (v,w) (congrArg (fun z => (z,Joint.actual m x w)) e)

theorem some_pass (r : Reuse m x) :
    Pass m x 0 1 2 ∨ Pass m x 1 0 2 ∨ Pass m x 2 0 1 := by
  simp only [Pass,decode,Origin]
  apply Classical.byContradiction; intro n
  have first : m.P x = m.Q (m.R x) ∨ m.P x = m.R (m.Q x) := by
    simp [step,Joint.actual] at n; grind
  have second : m.Q x = m.P (m.R x) ∨ m.Q x = m.R (m.P x) := by
    simp [step,Joint.actual] at n; grind
  have last : m.R x = m.P (m.Q x) ∨ m.R x = m.Q (m.P x) := by
    simp [step,Joint.actual] at n; grind
  rcases first with a|a
  · rcases second with b|b
    · have e : m.P (m.R x) = m.Q (m.R (m.R x)) :=
        shift r (u := [0]) (v := [1,2]) a [2]
      exact (m.repeats x).2.2 (m.q.2.1 _ _ (e.symm.trans b.symm))
    · rcases last with c|c
      · exact (m.persists (m.P x)).2.1 (by rw [← b,← c,← a])
      · exact (m.repeats (m.P x)).2.1 (by rw [← c,← a])
  · rcases second with b|b
    · rcases last with c|c
      · exact (m.repeats (m.Q x)).1 (by rw [← c,← b])
      · exact (m.persists (m.Q x)).1 (by rw [← a,← c,← b])
    · exact (m.repeats (m.P x)).2.2 (by rw [← b,← a])

theorem orbit_full (h : perm i j k) (p : Pass m x i j k) (y : X) :
    ∃ u, Joint.actual m x u = y := by
  have l := (decode _ _ _ _).mp p
  let A := step m i; let B := step m j; let C := step m k
  let a := A (A x); let b := A (B (C x)); let c := A (C (B x))
  have ha : a.1 = x.1 := closedSq m i x
  have hb : b.1 = x.1 := closedTri m h x
  have hc : c.1 = x.1 := closedTri m h.swap.turn x
  have na : a ≠ x := square m i x
  have nb : b ≠ x := triangle m h x
  have nc : c ≠ x := triangle m h.swap.turn x
  have ab : a ≠ b := fun e => l.1 (inj m i _ _ e)
  have ac : a ≠ c := fun e => l.2 (inj m i _ _ e)
  have bc : b ≠ c := fun e => order m h.turn x (inj m i _ _ e)
  have start (z : X) (e : z.1 = x.1) : ∃ u, Joint.actual m x u = z := by
    have full : z = x ∨ z = a ∨ z = b ∨ z = c := by
      have cover : ∀ o a b c d : V, a ≠ o → b ≠ o → c ≠ o → a ≠ b → a ≠ c → b ≠ c →
          d = o ∨ d = a ∨ d = b ∨ d = c := by decide +kernel
      simp only [ne_eq,Prod.ext_iff,e,ha,hb,hc,true_and] at na nb nc ab ac bc ⊢
      exact cover _ _ _ _ _ na nb nc ab ac bc
    rcases full with rfl|rfl|rfl|rfl
    · exact ⟨[],rfl⟩
    · exact ⟨[i,i],rfl⟩
    · exact ⟨[i,j,k],rfl⟩
    · exact ⟨[i,k,j],rfl⟩
  have go (u : Key) (v : V) (f : Covers (step m u) v) (e : y.1 = xor x.1 v) :
      ∃ w, Joint.actual m x w = y := by
    obtain ⟨z,rfl⟩ := f.2.2 y
    rw [f.1] at e
    obtain ⟨w,rfl⟩ := start z ((by decide : ∀ p q r : V, xor p r = xor q r → p = q) _ _ _ e)
    exact ⟨u::w,rfl⟩
  rcases (by decide : ∀ p q : V, q = p ∨ q = xor p 1 ∨ q = xor p 2 ∨ q = xor p 3) x.1 y.1
      with e|e|e|e
  · exact start _ e
  · exact go 0 1 m.p e
  · exact go 1 2 m.q e
  · exact go 2 3 m.r e

theorem unif (r : Reuse m x) : Uniform m := by
  apply uniform x r
  rcases some_pass r with h|h|h
  · exact orbit_full (by unfold perm; decide) h
  · exact orbit_full (by unfold perm; decide) h
  · exact orbit_full (by unfold perm; decide) h

theorem good (r : Reuse m x) (p : Pass m x i j k) :
    Good (step m i) (step m j) (step m k) := by
  have e := (decode _ _ _ _).mp p
  exact fun y => ⟨fun h => e.1 (unif r [i] [j,k] y h x),fun h => e.2 (unif r [i] [k,j] y h x)⟩

theorem all_of_two (r : Reuse m x) (p : TwoPass m x) : Three m x := by
  obtain ⟨i,j,k,h,l,q⟩ := p
  have a := good r l
  have b := good r q
  have c := third (unif r) h a b
  have full : ∀ u v w, perm u v w → Good (step m u) (step m v) (step m w) := by
    intro u v w t
    rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;>
      rcases six t with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;>
      first | exact a | exact b | exact c | exact a.rev | exact b.rev | exact c.rev
  simp only [Three,Pass,decode]
  exact ⟨full _ _ _ (by unfold perm; decide) x,full _ _ _ (by unfold perm; decide) x,
    full _ _ _ (by unfold perm; decide) x⟩

theorem test_of_three (r : Reuse m x) (p : Three m x) : m.Test := by
  have a := good r p.1
  have b := good r p.2.1
  have c := good r p.2.2
  intro y
  apply (Return.panel_iff _ _ _ _ _).mpr
  have e : m.P (m.P y) = m.Q (m.Q y) := equal_squares (unif r)
    (by unfold perm; decide) a b y
  have f : m.P (m.P y) = m.R (m.R y) := equal_squares (unif r)
    (by unfold perm; decide) a.rev c y
  have u : m.P (m.P y) ≠ m.T y := fun z => (a y).1 (m.p.2.1 _ _ z)
  have v : m.Q (m.Q y) ≠ m.U y := fun z => (b y).1 (m.q.2.1 _ _ z)
  unfold Apart Machine.S
  rw [← e,← f]
  rw [← e] at v
  exact ⟨⟨u,v⟩,⟨u,v⟩,⟨u,v⟩⟩

theorem three_of_test (ok : m.Test) (x : X) : Three m x := by
  have key (a b c : Key) (n : home [a] ≠ home [b,c] ∧ home [a] ≠ home [c,b]) :
      Pass m x a b c := by
    apply (decode _ _ _ _).mpr
    exact ⟨fun h => n.1 ((same m ok x [a] [b,c]).mp h),
      fun h => n.2 ((same m ok x [a] [c,b]).mp h)⟩
  exact ⟨key _ _ _ (by decide),key _ _ _ (by decide),key _ _ _ (by decide)⟩

theorem classification (r : Reuse m x) :
    (TwoPass m x ↔ Three m x) ∧ (Three m x ↔ m.Regular) ∧
    (Lone m x ↔ ¬ m.Test) := by
  have t : Three m x ↔ m.Test := ⟨test_of_three r,fun ok => three_of_test ok x⟩
  refine ⟨⟨all_of_two r,fun q => ⟨0,1,2,by unfold perm; decide,q.1,q.2.1⟩⟩,
    t.trans m.regular_iff,?_⟩
  rw [← t]
  have any := some_pass r
  have both (i j k : Key) (h : perm i j k) (a : Pass m x i j k) (b : Pass m x j i k) :=
    all_of_two r ⟨i,j,k,h,a,b⟩
  have ab := both 0 1 2 (by unfold perm; decide)
  have ac (a : Pass m x 0 1 2) := both 0 2 1 (by unfold perm; decide)
    ((decode _ _ _ _).mpr ((good r a).rev x))
  have bc (b : Pass m x 1 0 2) (c : Pass m x 2 0 1) :=
    both 1 2 0 (by unfold perm; decide) ((decode _ _ _ _).mpr ((good r b).rev x))
      ((decode _ _ _ _).mpr ((good r c).rev x))
  unfold Lone One Three
  unfold Three at ab ac bc
  grind

#print axioms some_pass
#print axioms orbit_full
#print axioms unif
#print axioms all_of_two
#print axioms test_of_three
#print axioms classification
end TwistStudy.Memory.Privilege
