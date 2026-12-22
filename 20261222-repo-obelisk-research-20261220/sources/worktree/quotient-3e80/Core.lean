import Global
open Orbit Orbit.P
namespace Core
variable {X : Type} (D : Device X)
def sq (u : P) (x : X) := D.U u (D.U u x)
def stable (x : X) := ∀ u, sq D u x = x
def activeImage (x : X) := ∃ u y, u ≠ D.o y ∧ D.U u y = x
theorem inv (v p : P) : T v (T v p) = p := by cases v <;> cases p <;> rfl
theorem commute (v u : P) (x : X) : sq D v (D.U u x) = D.U u (sq D v x) := by
  unfold sq
  rw [D.cross u v,D.cross (T v u) v,inv]
theorem fixed (x : X) : sq D (D.o x) x = x := by unfold sq; rw [D.silent,D.silent]
theorem equal (x : X) (u v : P) (hu : u ≠ D.o x) (hv : v ≠ D.o x) :
    sq D u x = sq D v x := by
  by_cases e : u = v
  · rw [e]
  have k : T (D.o x) u = v := by
    generalize D.o x = p at *
    cases p <;> cases u <;> cases v <;> first | contradiction | rfl
  have h := D.silent (sq D u x)
  unfold sq at *
  rw [D.view,D.view,inv,D.cross u (D.o x),D.cross u (D.o x),D.silent,k] at h
  exact h.symm
theorem lands {u : P} {x : X} (h : u ≠ D.o x) : stable D (D.U u x) := by
  intro v
  by_cases e : v = D.o (D.U u x)
  · rw [e,fixed]
  have n : D.o x ≠ D.o (D.U u x) := by
    rw [D.view]
    generalize D.o x = p at *
    cases p <;> cases u <;> first | contradiction | decide
  rw [equal D _ _ _ e n,commute,fixed]
theorem existsActor (p : P) : ∃ u, u ≠ p := by cases p <;> first | exact ⟨a,by decide⟩ | exact ⟨b,by decide⟩
theorem again {u : P} {x : X} (h : u ≠ D.o x) : u ≠ D.o (D.U u x) := by
  rw [D.view]
  generalize D.o x = p at *
  cases p <;> cases u <;> first | contradiction | decide
theorem image (x : X) : activeImage D x ↔ stable D x := by
  constructor
  · rintro ⟨u,y,h,rfl⟩; exact lands D h
  · intro s
    obtain ⟨u,h⟩ := existsActor (D.o x)
    exact ⟨u,_,again D h,s u⟩
def retractState (x : X) := sq D a (sq D b x)
theorem collapse {x : X} {u : P} (h : u ≠ D.o x) : retractState D x = sq D u x := by
  unfold retractState
  by_cases e : b = D.o x
  · rw [e,fixed]
    exact equal D x a u (by rw [← e]; decide) h
  exact (lands D (again D e) a).trans (equal D x b u e h)
theorem retracts (x : X) : stable D (retractState D x) := by
  obtain ⟨u,h⟩ := existsActor (D.o x)
  rw [collapse D h]
  exact lands D (again D h)
theorem same (x : X) : D.o (retractState D x) = D.o x := by
  unfold retractState sq
  rw [D.view,D.view,inv,D.view,D.view,inv]
theorem merger {x : X} (leaf : ¬ activeImage D x) (u : P) (h : u ≠ D.o x) :
    x ≠ retractState D x ∧ D.U u x = D.U u (retractState D x) := by
  constructor
  · intro e; apply leaf; rw [e,image]; exact retracts D x
  · rw [collapse D h]; exact (lands D h u).symm
theorem unavoidable [Fintype X] (n : ℕ) (vol : Fintype.card X = 2^n) :
    ∃ x, ¬ activeImage D x := by
  by_contra! all
  have inj (u : P) : Function.Injective (D.U u) := by
    intro x y e
    exact (((image D x).mp (all x) u).symm.trans (congrArg (D.U u) e)).trans
      ((image D y).mp (all y) u)
  exact Global.oddIndex n vol D.o D.U D.view a b (by decide) ⟨inj a,inj b⟩
#print axioms image
#print axioms collapse
#print axioms retracts
#print axioms same
#print axioms merger
#print axioms unavoidable
end Core
namespace Core
open Orbit Orbit.P Orbit.W
theorem cover : ∀ i j k l : Reg, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
    ∀ x : Reg, x = i ∨ x = j ∨ x = k ∨ x = l := by
  intro i j k l ij ik il jk jl kl x
  have e : ({i,j,k,l} : Finset Reg) = Finset.univ := by
    apply Finset.eq_univ_of_card
    simp [ij,ik,il,jk,jl,kl,Reg]
  have m : x ∈ ({i,j,k,l} : Finset Reg) := by rw [e]; exact Finset.mem_univ _
  simpa using m
theorem uniqueLeaf (D : Device Reg) : ∃! x, ¬ activeImage D x := by
  obtain ⟨x,h⟩ := unavoidable D 2 (by decide)
  let f (i : W) := retractState D (rep D i)
  have live (i : W) : activeImage D (f i) := (image D _).mpr (retracts D _)
  have sep (i : W) : x ≠ f i := fun e => h (e.symm ▸ live i)
  have pair (i j : W) (n : endp i ≠ endp j) : f i ≠ f j := by
    intro e
    have v := congrArg D.o e
    unfold f at v
    rw [same,same,observable,observable] at v
    exact n v
  refine ⟨x,h,?_⟩
  intro y hy
  rcases cover x (f start) (f atB) (f atC) (sep _) (sep _) (sep _)
    (pair _ _ (by decide)) (pair _ _ (by decide)) (pair _ _ (by decide)) y with e|e|e|e
  · exact e
  all_goals subst y; exact (hy (live _)).elim
theorem recovery {X Y : Type} (D : Device X) (u : P) (tag : X → Y) :
    (∃ d : {y // ∃ i, (D.U u i, tag i) = y} → X,
      ∀ i, d ⟨(D.U u i,tag i),i,rfl⟩ = i) ↔ Function.Injective (fun i => (D.U u i,tag i)) := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun i => (D.U u i,tag i)) (fun i => i)]
  exact ⟨fun h _ _ e => h _ _ e,fun h _ _ e => h e⟩
end Core
#print axioms Core.uniqueLeaf
#print axioms Core.recovery
namespace Core
open Orbit Orbit.P
-- A single common comparison context per input suffices when translations descend.
theorem noThree (o : Reg → P) (onto : Function.Surjective o)
    (law : ∀ x y, o x = o y → ∀ t, o (other x t) = o (other y t)) : False := by
  obtain ⟨i,hi⟩ := onto a
  obtain ⟨j,hj⟩ := onto b
  obtain ⟨k,hk⟩ := onto c
  have h : ∀ x y z : Reg, 
      other x (other x y) = y ∧ other (other x (other y z)) (other x y) = z := by decide
  generalize he : other i (other j k) = l at *
  have r (x y z : Reg) 
      (e : l = other x (other y z)) (el : o l = o x) : o y = o z := by
    have d := law x l el.symm (other x y)
    rw [e,(h x y z).1,(h x y z).2] at d
    exact d
  have s : ∀ x y z : Reg, other x (other y z) = other y (other x z) ∧
      other x (other y z) = other z (other x y) := by decide
  cases e : o l with
  | a =>
    have d := r i j k he.symm (e.trans hi.symm)
    rw [hj,hk] at d; contradiction
  | b =>
    have d := r j i k (he.symm.trans (s i j k).1) (e.trans hj.symm)
    rw [hi,hk] at d; contradiction
  | c =>
    have d := r k i j (he.symm.trans (s i j k).2) (e.trans hk.symm)
    rw [hi,hj] at d; contradiction
end Core
#print axioms Core.noThree
namespace Core
open Orbit Orbit.P Orbit.W
noncomputable def mark (D : Device Reg) (x : Reg) : Bool :=
  decide (x = retractState D x)
theorem bit (D : Device Reg) : Function.Injective (fun x => (D.o x,mark D x)) := by
  obtain ⟨x,h⟩ := unavoidable D 2 (by decide)
  let f (i : W) := retractState D (rep D i)
  have live (i : W) : activeImage D (f i) := (image D _).mpr (retracts D _)
  have sep (i : W) : x ≠ f i := fun e => h (e.symm ▸ live i)
  have pair (i j : W) (n : endp i ≠ endp j) : f i ≠ f j := by
    intro e
    have v := congrArg D.o e
    unfold f at v
    rw [same,same,observable,observable] at v
    exact n v
  have cvr := cover x (f start) (f atB) (f atC) (sep _) (sep _) (sep _)
    (pair _ _ (by decide)) (pair _ _ (by decide)) (pair _ _ (by decide))
  have good (i : W) : mark D (f i) = true := by
    have s := (image D _).mp (live i)
    unfold mark
    apply decide_eq_true
    unfold retractState
    rw [s b,s a]
  have bad : mark D x = false := by
    obtain ⟨u,n⟩ := existsActor (D.o x)
    exact decide_eq_false (merger D h u n).1
  have view (i : W) : D.o (f i) = endp i := (same D _).trans (observable D _)
  intro y z e
  rcases cvr y with hy|hy|hy|hy <;> subst y <;> rcases cvr z with hz|hz|hz|hz <;> subst z <;>
    first | rfl | (simp [bad,good,view,endp] at e)
theorem repaired (D : Device Reg) (u : P) :
    Function.Injective (fun x => (D.U u x,mark D x)) := by
  intro x y e
  apply bit D
  have t := congrArg D.o (congrArg Prod.fst e)
  change D.o (D.U u x) = D.o (D.U u y) at t
  rw [D.view,D.view] at t
  exact Prod.ext ((inv u _).symm.trans ((congrArg (T u) t).trans (inv u _))) (congrArg (@Prod.snd Reg Bool) e)
#print axioms bit
#print axioms repaired
end Core
