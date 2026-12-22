import Project
import Repair
import Twins
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
open Repair
variable {N : Type} [Fintype N]

theorem Chart.naming (C : Chart V q) (T R : N → N → N → Prop) (t : Gives C.A C.h T)
    (r : Gives C.A C.h R) : ∃ F : N ≃ N, ∀ x y z, R x y z ↔ T (F x) (F y) (F z) := by
  obtain ⟨f,i,c,l⟩ := t
  obtain ⟨g,j,d,u⟩ := r
  obtain ⟨F,v⟩ := enlarge (V := N) (W := N) rfl (fun x y => g x = f y)
    (fun _ _ _ a b => j (a.trans b.symm)) (fun _ _ _ a b => i (a.symm.trans b))
  have eq (x y : N) : F x = y → (∃ a, f a = g x) → g x = f y := by
    rintro rfl ⟨a,h⟩
    rw [v x a h.symm,h]
  have rev (x : N) (h : ∃ a, g a = f (F x)) : g x = f (F x) := by
    obtain ⟨a,k⟩ := h
    rwa [F.injective (v _ _ k)] at k
  refine ⟨F,fun x y z => ?_⟩
  rw [u,l]
  change C.tri (g x) (g y) (g z) ↔ C.tri (f (F x)) (f (F y)) (f (F z))
  constructor
  · intro h
    obtain ⟨a,b,e,A,B,E⟩ := C.namedTriple f c h
    rwa [←eq x _ rfl ⟨a,A⟩,←eq y _ rfl ⟨b,B⟩,←eq z _ rfl ⟨e,E⟩]
  intro h
  obtain ⟨a,b,e,A,B,E⟩ := C.namedTriple g d h
  rwa [rev x ⟨a,A⟩,rev y ⟨b,B⟩,rev z ⟨e,E⟩]

abbrev Input (N : Type) := {T : N → N → N → Prop // Named.Valid T}

def reading (x : Input N) := graphOf x.val

theorem fullFibre (x : Input N) (r : N → N → N → Prop) :
    (∃ y : Input N, reading y = reading x ∧ y.val = r) ↔
      ∃ f : Aut (reading x), pull (reading x) x.val f = r := by
  obtain ⟨I,i,A,m,k,a,t⟩ := x.property
  constructor
  · rintro ⟨y,e,rfl⟩
    obtain ⟨J,j,B,n,l,b,u⟩ := y.property
    have iso := (orbitFromPairs A B _ _ _ _ a b _ _ t u e.symm).2
    obtain ⟨C,v,w⟩ := chartOf B n l b
    have h := iso.transport t
    rw [←v,←w] at h u
    obtain ⟨F,s⟩ := C.naming _ _ h u
    have p (x' y' : N) : reading x x' y' ↔ reading x (F x') (F y') := by
      have b : reading x x' y' ↔ ∃ z, y.val x' y' z := by rw [←e]; rfl
      rw [b]
      constructor
      · exact fun ⟨z,c⟩ => ⟨_,(s _ _ _).mp c⟩
      rintro ⟨z,c⟩
      obtain ⟨z,rfl⟩ := F.surjective z
      exact ⟨_,(s _ _ _).mpr c⟩
    exact ⟨⟨F,p⟩,by funext x' y' z; exact propext (s _ _ _).symm⟩
  rintro ⟨f,rfl⟩
  have h : Named.Valid (pull (reading x) x.val f) := by
    obtain ⟨g,j,c,h⟩ := t
    refine ⟨I,i,A,m,k,a,g ∘ f.val,j.comp f.val.injective,?_,fun _ _ _ => h _ _ _⟩
    intro l u adj
    obtain ⟨d,rfl⟩ := c _ _ adj
    exact ⟨f.val.symm d,by simp⟩
  refine ⟨⟨_,h⟩,?_,rfl⟩
  funext p y
  apply propext
  rw [f.property p y]
  constructor
  · exact fun ⟨z,u⟩ => ⟨f.val z,u⟩
  rintro ⟨z,u⟩
  obtain ⟨z,rfl⟩ := f.val.surjective z
  exact ⟨z,u⟩

theorem globalRepair (N : Type) [Fintype N] (b : ℕ) :
    Joint (reading (N := N)) Subtype.val (Fin b → Bool) ↔
    ∀ x : Input N, Repair.index (reading x) x.val ≤ 2^b := by
  rw [allGraphs _ _ fullFibre,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin]

abbrev fibre (x : Input N) := {y : Input N // reading y = reading x}

theorem namedRepair (x : Input N) (b : ℕ) :
    Fits (fun y : fibre x => y.val.val) (Fin b → Bool) ↔ Repair.index (reading x) x.val ≤ 2^b := by
  apply namedFibreBits
  intro t
  rw [←fullFibre]
  exact ⟨fun ⟨y,h⟩ => ⟨_,y.property,h⟩,fun ⟨y,h,t⟩ => ⟨⟨y,h⟩,t⟩⟩
