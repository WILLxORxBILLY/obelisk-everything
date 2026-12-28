import SourcePeriod
import SourceSearch

/-! Link the branch search to every rule, with no bound on the length of the original run. The only Boolean rules giving both coverage and local prediction are three nontrivial graph tests and their complements. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {s : Key}

theorem listed (r : Rule) (x start : State) (n : Nat) (used : List G)
    (endAt : orbit r x n = start)
    (fresh : ∀ i, i < n → (orbit r x i).1 ∉ used)
    (sep : ∀ i j, i < j → j < n → (orbit r x i).1 ≠ (orbit r x j).1) :
    bits r x n ∈ tours start n x used := by
  induction n generalizing x used with
  | zero =>
    change x = start at endAt
    simp [bits,tours,endAt]
  | succ n ih =>
    have a : x.1 ∉ used := fresh 0 (by omega)
    have q : bits r (tick r x) n ∈ tours start n (tick r x) (x.1::used) := by
      apply ih
      · rwa [slide]
      · intro i e
        rw [slide,List.mem_cons]
        exact fun h => h.elim (fun y => sep 0 (i+1) (by omega) (by omega) y.symm)
          (fresh _ (by omega))
      · intro i j l m
        rw [slide,slide]
        exact sep _ _ (by omega) (by omega)
    rw [tours,ite_eq_right a,bits,List.mem_append]
    unfold tick at *
    cases d : r x.1
    · rw [d] at q
      exact .inl (List.mem_map.mpr ⟨_,q,rfl⟩)
    · rw [d] at q
      exact .inr (List.mem_map.mpr ⟨_,q,rfl⟩)

theorem read_bits (r t : Rule) (x : State) (n : Nat) (u : bits r x n = bits t x n) :
    ∀ i, i < n → r (orbit r x i).1 = t (orbit r x i).1 := by
  induction n generalizing x with
  | zero => intro i h; omega
  | succ n ih =>
    rw [bits,bits] at u
    obtain ⟨h,y⟩ := List.cons.inj u
    have d : tick r x = tick t x := congrArg (go x) h
    rw [← d] at y
    intro i l
    cases i with
    | zero => exact h
    | succ i => rw [← slide]; exact ih _ y _ (by omega)

theorem forced (c : Covers r s) (h : Local r s) :
    ∃ p, p ∈ modes ∧ r = gate p := by
  have e := listed r (seed s) (seed s) 16 [] (closes c h) (by simp) (distinct_before c h)
  have sub := (Bool.and_eq_true _ _).mp (exhaust s)
  have m : bits r (seed s) 16 ∈ schedules s :=
    List.contains_iff_mem.mp (List.all_eq_true.mp sub.2 _ e)
  obtain ⟨p,f,y⟩ := List.mem_map.mp m
  refine ⟨p,(List.mem_filter.mp f).1,?_⟩
  funext g
  obtain ⟨i,l,rfl⟩ := fills c h g
  exact read_bits r _ _ _ y.symm i l

def good (r : Rule) (s : Key) : Prop :=
  orbit r (seed s) 16 = seed s ∧
  (∀ g : G, ∃ i : Fin 16, point r s i.val = g) ∧
  (∀ i j : Fin 16, point r s i.val = point r s j.val → i = j)

theorem realizes (a : good r s) : Covers r s ∧ Local r s := by
  refine ⟨fun g => ?_,(current _ _).mpr (criterion.mpr ?_)⟩
  · obtain ⟨i,d⟩ := a.2.1 g
    exact ⟨_,d⟩
  intro i j h
  obtain ⟨u,l,x⟩ := reduce r _ (by decide) a.1 i
  obtain ⟨v,m,y⟩ := reduce r _ (by decide) a.1 j
  unfold point at h
  rw [x,y] at h ⊢
  have eq := a.2.2 ⟨u,l⟩ ⟨v,m⟩ h
  exact congrArg (orbit r (seed s)) (congrArg Fin.val eq)

theorem exists_start : ∀ i : Fin 4, ∀ d : Bool, i ≠ 0 → ∃ s,
    orbit (gate (i,d)) (seed s) 16 = seed s ∧
    (∀ g : G, ∃ n : Fin 16, point (gate (i,d)) s n.val = g) ∧
    (∀ a b : Fin 16, point (gate (i,d)) s a.val = point (gate (i,d)) s b.val → a = b) :=
  by decide +kernel

theorem classification (r : Rule) :
    Complete r ↔ ∃ i : Fin 4, i ≠ 0 ∧ ∃ d, r = orient d (graphBit i) := by
  constructor
  · rintro ⟨s,c,h⟩
    obtain ⟨p,u,e⟩ := forced c h
    exact ⟨p.1,(included _).mp u,p.2,e⟩
  · rintro ⟨i,n,d,rfl⟩
    obtain ⟨s,k⟩ := exists_start i d n
    exact ⟨s,realizes k⟩

#print axioms listed
#print axioms read_bits
#print axioms forced
#print axioms realizes
#print axioms exists_start
#print axioms classification
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
