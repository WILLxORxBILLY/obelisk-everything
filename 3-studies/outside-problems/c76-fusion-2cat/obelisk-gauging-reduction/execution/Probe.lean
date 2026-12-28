import Obelisk
set_option autoImplicit false
set_option maxHeartbeats 4000000
namespace Execution
-- Histories are stored most recent first. The controller has arbitrary memory.
variable {A R : Type}
abbrev Policy (A R : Type) := List (A × R) → A → Prop
abbrev Support (A R : Type) := Bool → List (A × R) → A → R → Prop
def runs (k : Policy A R) (s : Support A R) (t : Bool) : List (A × R) → Prop
 | [] => True
 | (a,r)::h => runs k s t h ∧ k h a ∧ s t h a r

-- Necessary and sufficient criterion, including adaptive refusal and arbitrary stops.
theorem firstDifference (k : Policy A R) (s : Support A R) (t : Bool) :
    (∃ h, runs k s t h ∧ ¬ runs k s (!t) h) ↔
    ∃ h a r, runs k s t h ∧ runs k s (!t) h ∧ k h a ∧ s t h a r ∧ ¬ s (!t) h a r := by
  constructor
  · rintro ⟨h,h1,h2⟩
    induction h with
    | nil => exact (h2 trivial).elim
    | cons p h ih =>
      rcases p with ⟨a,r⟩
      rcases h1 with ⟨pre,allowed,y⟩
      by_cases old : runs k s (!t) h
      · exact ⟨h,a,r,pre,old,allowed,y,fun u => h2 ⟨old,allowed,u⟩⟩
      · exact ih pre old
  · rintro ⟨h,a,r,h1,_,ok,x,y⟩
    exact ⟨(a,r)::h,⟨h1,ok,x⟩,fun z => y z.2.2⟩

theorem sameAllDepth (k : Policy A R) (s : Support A R)
    (shared : ∀ h a r, k h a → (s false h a r ↔ s true h a r)) (h : List (A × R)) :
    runs k s false h ↔ runs k s true h := by
  induction h with
  | nil => exact Iff.rfl
  | cons p h ih =>
    rcases p with ⟨a,r⟩
    exact ⟨fun ⟨e,f,g⟩ => ⟨ih.mp e,f,(shared h a r f).mp g⟩,
           fun ⟨e,f,g⟩ => ⟨ih.mpr e,f,(shared h a r f).mpr g⟩⟩

-- An arbitrary common postprocessing, including a support-valued random report,
-- cannot manufacture the first asymmetric read from a full-support binary trial.
def pool (raw : Support A Bool) (send : List (A × Bool) → A → Bool → Bool → Prop) :
    Support A Bool := fun t h a r => ∃ b, raw t h a b ∧ send h a b r
theorem native (k : Policy A Bool) (raw : Support A Bool)
    (send : List (A × Bool) → A → Bool → Bool → Prop)
    (full : ∀ t h a b, k h a → raw t h a b) (h : List (A × Bool)) :
    runs k (pool raw send) false h ↔ runs k (pool raw send) true h := by
  apply sameAllDepth
  intro past a r ok
  exact ⟨fun ⟨b,_,y⟩ => ⟨b,full _ _ _ _ ok,y⟩,fun ⟨b,_,y⟩ => ⟨b,full _ _ _ _ ok,y⟩⟩

-- Positive permission (some possible continuation) and its selected section.
theorem uniformChoice {X Y : Type} (read : X → Y) (ok : X → A → Prop) :
    (∃ f : {y // ∃ x, read x = y} → A, ∀ x, ok x (f ⟨read x,x,rfl⟩)) ↔
    ∀ y : {y // ∃ x, read x = y}, ∃ a, ∀ x, read x = y.val → ok x a := by
  constructor
  · rintro ⟨f,h⟩ y
    refine ⟨f y,fun x e => ?_⟩
    have z : (⟨read x,x,rfl⟩ : {v // ∃ x, read x = v}) = y := Subtype.ext e
    rw [← z]
    exact h x
  · intro h
    exact ⟨fun y => Classical.choose (h y),fun x => Classical.choose_spec (h _) x rfl⟩

-- A completion has three independent switches. They are not axioms of the boundary.
abbrev Law := Bool × Bool × Bool
def report (l : Law) := l.1
def wire (l : Law) := l.2.1
def permit (l : Law) := l.2.2
def good (l : Law) := report l && wire l && permit l
abbrev Event := Option Bool
def signal (l : Law) (t : Bool) (e : Event) : Prop :=
  e = none ∨ (e = some t ∧ report l = true ∧ (t = true ∨ (wire l = true ∧ permit l = true)))
def trace (l : Law) (t : Bool) (w : List Event) := ∀ e ∈ w, signal l t e
def exclusive (l : Law) (t : Bool) := ∃ w, trace l t w ∧ ¬trace l (!t) w

theorem allDepth (l : Law) (t : Bool) :
    exclusive l t ↔ report l = true ∧ (t = true ∨ (wire l = true ∧ permit l = true)) := by
  constructor
  · rintro ⟨w,a,b⟩
    by_cases h : report l = true ∧ (t = true ∨ (wire l = true ∧ permit l = true))
    · exact h
    · exact (b (fun e m => (a e m).elim Or.inl (fun z => (h z.2).elim))).elim
  · intro h
    refine ⟨[some t], ?_, ?_⟩
    · intro e m
      have eq : e = some t := by simpa using m
      exact Or.inr ⟨eq,h⟩
    · intro f
      have u := f (some t) (by simp)
      cases t <;> simp [signal] at u

theorem joint (l : Law) : (∀ t, exclusive l t) ↔ good l = true := by
  simp only [allDepth, Bool.forall_bool, good, Bool.and_eq_true]
  simp [and_assoc]
  exact fun h _ _ => h

theorem noDeadline (l : Law) (n : Nat) :
    ∀ t, trace l t (List.replicate n none) := by
  intro t e h
  exact Or.inl (List.eq_of_mem_replicate h)

-- Any one-shot reporting map that preserves both exclusions has three distinct values.
def conclusive (f : Event → R) := ∀ t, ∃ r, (∃ e, signal (true,true,true) t e ∧ f e = r) ∧
    ¬∃ e, signal (true,true,true) (!t) e ∧ f e = r
theorem leastReport (f : Event → R) : conclusive f ↔ Function.Injective f := by
  have raw (t : Bool) (e : Event) : signal (true,true,true) t e ↔ e = none ∨ e = some t := by
    simp [signal, report, wire, permit]
  constructor
  · intro h
    have sep (t : Bool) (e : Event) (ne : some t ≠ e) : f (some t) ≠ f e := by
      obtain ⟨r,⟨z,live,hz⟩,no⟩ := h t
      rcases (raw _ _).mp live with eq|eq
      · exact (no ⟨z,Or.inl eq,hz⟩).elim
      · subst z
        intro w
        apply no
        refine ⟨e,(raw _ _).mpr ?_,w.symm.trans hz⟩
        cases t <;> cases e with
        | none => simp
        | some b => cases b <;> simp_all
    intro i j eq
    cases i with
    | some t => exact Classical.byContradiction (fun ne => sep t j ne eq)
    | none =>
      cases j with
      | none => rfl
      | some t => exact (sep t none (by simp) eq.symm).elim
  · intro inj t
    refine ⟨f (some t),⟨some t,(raw _ _).mpr (.inr rfl),rfl⟩,?_⟩
    rintro ⟨e,y,z⟩
    have ee := inj z
    subst e
    cases t <;> simp [raw] at y

def static (_ : Law) := ()
theorem noStatic : ¬∃ d : {y // ∃ l, static l = y} → Bool,
    ∀ l, d ⟨static l,l,rfl⟩ = good l := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad := h (true,true,true) (true,true,false) rfl
  contradiction

theorem independent : ∀ o c p : Bool, ∃ l : Law, report l = o ∧ wire l = c ∧ permit l = p :=
  fun o c p => ⟨(o,c,p),rfl,rfl,rfl⟩

-- Full future under repairs which enable specified resources (never disable).
def req (i : Fin 3) (a : Fin 3) := i = a
theorem irr : ObeliskSearch.Irredundant req := by
  intro i j h
  exact ⟨j,rfl,h⟩
theorem future (s t : Fin 3 → Prop) :
    ObeliskSearch.SameFuture req s t ↔ (∀ i, s i ↔ t i) := by
  rw [ObeliskSearch.memory_iff irr]
  simp [ObeliskSearch.Hit, req]
theorem repairMinimum {Y : Type} (r : (Fin 3 → Prop) → Y)
    (ok : ∀ s t, r s = r t → ObeliskSearch.SameFuture req s t) :
    Function.Injective r := fun _ _ e => funext (fun i => propext ((future _ _).mp (ok _ _ e) i))

-- Even if every permission is nonempty, no deterministic selector is natural
-- for a fixed input and the free exchange of two actions.
theorem noSymmetricChoice {X : Type} (flip : X → X) (seed : X) (fixed : flip seed = seed)
    (choose : X → Bool) (equiv : ∀ x, choose (flip x) = !(choose x)) : False := by
  have e := equiv seed
  rw [fixed] at e
  cases h : choose seed <;> simp [h] at e
theorem oriented (b : Bool) : id (!b) = !(id b) := rfl

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms firstDifference
#print axioms sameAllDepth
#print axioms native
#print axioms uniformChoice
#print axioms allDepth
#print axioms joint
#print axioms noDeadline
#print axioms leastReport
#print axioms noStatic
#print axioms independent
#print axioms future
#print axioms repairMinimum
#print axioms noSymmetricChoice
#print axioms oriented
end Execution
