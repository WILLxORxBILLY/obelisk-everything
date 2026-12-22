import MediationGauge

/-! Recovery from a specified menu of local comparisons. Calibration
here means knowing just the first difference is zero. -/
namespace Med
open Cross Cross.Phases Junction Lean.Grind
variable {M : Type} [IntModule M] (S : Scale M)

structure Trial (S : Scale M) where
  t : Fin 2
  F : Tri M
  admissible : Compatible S (exampleBox t) false false F
  stable : shift (shift F) = F

def query (x : Trial S) := look x.F
def allowed (cal : Bool) (x : Trial S) := cal = true → query S x 0 = 0
def data (cal : Bool) (menu : K4 → Prop) (x : {x // allowed S cal x}) :=
  fun i : {i // menu i} => query S x.val i.val

theorem signature (x : Trial S) :
    total (query S x) = S.f (8*(x.t.val : Int)) := by
  rw [query,readFan,forced S _ _ _ x.admissible]

theorem distinguish (x y : Trial S) :
    total (query S x) = total (query S y) ↔ x.t = y.t := by
  rw [signature,signature]
  constructor
  · intro e
    have h : x.t = 1 ↔ y.t = 1 := by
      rw [← detected S,← detected S,e]
    omega
  · intro e
    rw [e]

theorem nullTrial : ∃ x : Trial S, x.t = 0 ∧ query S x = fun _ => 0 := by
  obtain ⟨F,k,v,q⟩ := (possible S (exampleBox 0) false false (fun _ => 0)).mpr
    (by rw [value S rfl]; unfold total; grind)
  exact ⟨⟨0,F,k,v⟩,rfl,q⟩

theorem hidden (cal : Bool) (i : K4) (ok : cal = true → i ≠ 0) :
    ∃ x : Trial S, x.t = 1 ∧ allowed S cal x ∧ ∀ j, j ≠ i → query S x j = 0 := by
  obtain ⟨F,k,v,q⟩ := conceal S (exampleBox 1) false false i
  exact ⟨⟨1,F,k,v⟩,rfl,fun h => q 0 (Ne.symm (ok h)),q⟩

theorem recover (cal : Bool) (menu : K4 → Prop) :
    (∃ decode : {y // ∃ x, data S cal menu x = y} → Fin 2,
       ∀ x, decode ⟨data S cal menu x,x,rfl⟩ = x.val.t) ↔
      ∀ i, (cal = true → i ≠ 0) → menu i := by
  rw [Obelisk.recovery_iff_constant_on_fibres (data S cal menu) (fun x => x.val.t)]
  constructor
  · intro k i ok
    apply Classical.byContradiction
    intro absent
    obtain ⟨x,a,b⟩ := nullTrial S
    obtain ⟨y,c,d,e⟩ := hidden S cal i ok
    have r : allowed S cal x := fun _ => congrFun b 0
    have eq := k ⟨x,r⟩ ⟨y,d⟩ (by
      funext j
      exact (congrFun b j.val).trans (e j.val (fun g => absent (g ▸ j.property))).symm)
    change x.t = y.t at eq
    omega
  · intro complete x y e
    apply (distinguish S _ _).mp
    have h : query S x.val = query S y.val := by
      funext i
      by_cases z : cal = true ∧ i = 0
      · rw [z.2,x.property z.1,y.property z.1]
      · exact congrFun e ⟨i,complete i (by grind)⟩
    rw [h]

/-- Reference-free equality of the two sums is a single bit. -/
theorem oneBit (x : Trial S) : fan (shift x.F) ≠ fan x.F ↔ x.t = 1 := by
  have h := forced S _ _ _ x.admissible
  rw [← detected S,← h]
  grind

end Med
#print axioms Med.signature
#print axioms Med.distinguish
#print axioms Med.nullTrial
#print axioms Med.hidden
#print axioms Med.recover
#print axioms Med.oneBit
