import Obelisk
import PairedSource

namespace Reference
open Vacancy Relational FirstVisit BoundaryFoundation
open CommonOnly (idx I)
open Obelisk.Readings.MixedWrites.Persistent (V)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 3700000
set_option maxRecDepth 15000

def pair (u v s t : W) := (u=s ∧ v=t) ∨ (u=t ∧ v=s)
def clash (m : M) (r : W → V) (u v : W) :=
  m u=false ∧ m v=false ∧ r u=r v ∧ u≠v
def response (m : M) (w : W) := (m (w++A),m (w++B))
def repeatAt (m : M) (u v : W) :=
  (m BAB=false ∧ pair u v [] BA) ∨ (m baba=false ∧ pair u v B BAB)

theorem incidences (m : M) (h : Admissible m) (u v : W) :
    (m u=false ∧ m v=false ∧ response m u=response m v ∧ u≠v) ↔ repeatAt m u v := by
  have a : ∀ (k : K) (i j : I),
      let f := latch k
      let s := rep i
      let t := rep j
      (f s=false ∧ f t=false ∧ response f s=response f t ∧ s≠t) ↔ repeatAt f s t := by
    unfold response repeatAt pair
    decide +kernel
  have g (w : W) (e : m w=false) : w=rep (idx w) := by
    have d : ¬Can false w := fun z => Bool.noConfusion ((compulsory h.1 z).symm.trans e)
    rcases (exactVacancy w).mp d with rfl|rfl|rfl|rfl|rfl <;> rfl
  constructor
  · intro l
    have e := g u l.1
    have f := g v l.2.1
    rw [e,f,classify h] at l ⊢
    exact (a _ _ _).mp l
  · intro l
    rw [classify h] at l ⊢
    have t : u=rep (idx u) ∧ v=rep (idx v) := by
      rcases l with ⟨_,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩|⟨_,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ <;> exact ⟨rfl,rfl⟩
    rw [t.1,t.2] at l ⊢
    exact (a _ _ _).mpr l

variable {m : M} {x y : V} {r : W → V}
structure Interface (m : M) (x y : V) (r : W → V) : Prop where
  hx : x≠0
  hy : y≠0
  ne : x≠y
  lawful : Admissible m
  wire : wired m x y r

theorem collisions (h : Interface m x y r) (u v : W) :
    clash m r u v ↔ repeatAt m u v := by
  have separate : ∀ i j s t : V, i≠0 → j≠0 → i≠j → s≠0 → t≠0 →
      (s=t ↔ (compare i j s false,compare i j s true)=(compare i j t false,compare i j t true)) :=
    by decide +kernel
  rw [← incidences m h.lawful]
  unfold clash
  refine and_congr_right fun a => and_congr_right fun b => and_congr_left fun _ => ?_
  have q := h.wire u a
  have d := h.wire v b
  change r u=r v ↔ (m (u++[false]),m (u++[true]))=(m (v++[false]),m (v++[true]))
  rw [q.2,q.2,d.2,d.2]
  exact separate x y _ _ h.hx h.hy h.ne q.1 d.1

theorem necessaryAndSufficient (h : Interface m x y r) :
    (OneSource m ↔ clash m r B BAB) ∧
    (OneSource m ↔ clash m r [] BA ∧ clash m r B BAB) := by
  rw [collisions h,collisions h,(bySource h.lawful),← (allEquivalent m h.lawful).2.2.2.2.1]
  have p : m baba=false → m BAB=false := by
    rw [classify h.lawful]
    exact (by decide +kernel : ∀ k : K, latch k baba=false → latch k BAB=false) _
  have t (g : M) : repeatAt g B BAB ↔ g baba=false := by
    have e : ¬pair B BAB [] BA := by unfold pair; decide
    exact ⟨fun z => z.elim (fun f => (e f.2).elim) And.left,fun v => Or.inr ⟨v,Or.inl ⟨rfl,rfl⟩⟩⟩
  rw [t]
  exact ⟨Iff.rfl,⟨fun e => ⟨Or.inl ⟨p e,Or.inl ⟨rfl,rfl⟩⟩,e⟩,And.right⟩⟩

abbrev Blank (m : M) := {w : W // m w=false}
def bitAt (w : W) : Bool := decide ((Paired.point w).val%2=1)
theorem repair (h : Interface m x y r) {Y : Type} (g : W → Y) :
    Reads (fun w : Blank m => (r w.val,g w.val)) (fun w => Paired.point w.val) ↔
      (m BAB=false → g []≠g BA) ∧ (m baba=false → g B≠g BAB) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro p
    have s (u v : W) (j : repeatAt m u v) (k : Paired.point u≠Paired.point v) : g u≠g v := by
      obtain ⟨a,b,d,_⟩ := (collisions h u v).mpr j
      exact fun e => k (p ⟨u,a⟩ ⟨v,b⟩ (Prod.ext d e))
    exact ⟨fun z => s [] BA (Or.inl ⟨z,Or.inl ⟨rfl,rfl⟩⟩) (by decide),
      fun z => s B BAB (Or.inr ⟨z,Or.inl ⟨rfl,rfl⟩⟩) (by decide)⟩
  · rintro ⟨f,j⟩ ⟨u,a⟩ ⟨v,b⟩ e
    obtain ⟨d,t⟩ : r u=r v ∧ g u=g v := Prod.mk.inj e
    by_cases z : u=v
    · subst v; rfl
    rcases (collisions h u v).mp ⟨a,b,d,z⟩ with
      ⟨k,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩|⟨k,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩
    · exact (f k t).elim
    · exact (f k t.symm).elim
    · exact (j k t).elim
    · exact (j k t.symm).elim

theorem oneBit (h : Interface m x y r) :
    Reads (fun w : Blank m => (r w.val, bitAt w.val)) (fun w => Paired.point w.val) :=
  (repair h _).mpr ⟨fun _ => by decide, fun _ => by decide⟩
end Reference
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Reference.incidences
#print axioms Reference.collisions
#print axioms Reference.necessaryAndSufficient
#print axioms Reference.repair
#print axioms Reference.oneBit
