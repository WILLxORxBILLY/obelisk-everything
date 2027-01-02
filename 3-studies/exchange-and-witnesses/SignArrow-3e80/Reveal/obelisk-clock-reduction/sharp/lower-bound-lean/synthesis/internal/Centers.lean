import Scalar
open ConfinementClock ConfinementClock.ClockDevice Seven
namespace Centers
abbrev Triple := Bool × Bool × Bool
def update (s : Triple) (b : Bool) : Triple :=
  if b then (s.2.2,false,s.1) else (false,s.2.2,s.2.1)
def full : Triple := (true,true,true)
def record (l : List Bool) := l.foldl update full
def any (s : Triple) := s.1 || s.2.1 || s.2.2
def holds (s : Triple) (i c : V) :=
  (s.1 = true ∧ c = step i true) ∨ (s.2.1 = true ∧ c = step i false) ∨
  (s.2.2 = true ∧ c = i)
instance (s : Triple) (i c : V) : Decidable (holds s i c) := by unfold holds; infer_instance
theorem intersect : ∀ s i c b, holds (update s b) (step i b) c ↔
    holds s i c ∧ arc c (step i b) := by decide +kernel
theorem centers (l : List Bool) (i c : V) (s : Triple) :
    holds (l.foldl update s) (l.foldl step i) c ↔ holds s i c ∧ walk c i l := by
  induction l generalizing i s with
  | nil =>
    have k : ∀ s i c, holds s i c → arc c i := by decide +kernel
    simp [walk];exact k s i c
  | cons b l ih =>
    have k : ∀ s i c, holds s i c → arc c i := by decide +kernel
    have q (j : V) : walk c j l → arc c j := by
      cases l <;> simp [walk];exact fun f _ => f
    rw [List.foldl_cons,List.foldl_cons,ih,intersect,walk]
    exact ⟨fun h => ⟨h.1.1,k s i c h.1.1,h.2⟩,fun h => ⟨⟨h.1,q _ h.2.2⟩,h.2.2⟩⟩
theorem native (l : List Bool) (i c : V) :
    holds (record l) (l.foldl step i) c ↔ walk c i l := by
  rw [record,centers]
  have a : ∀ i c, arc c i → holds full i c := by decide +kernel
  exact ⟨And.right,fun h => ⟨a i c (by cases l <;> simp [walk] at h <;> first | exact h | exact h.1),h⟩⟩
def tests (l : List Bool) : Triple :=
  (read7 (live (l++[true,false])),read7 (live (l++[false,true])),
    read7 (live (l++[true,true,false])))
def view (s : Q) : Triple :=
  (read7 (step7 (step7 s true) false),read7 (step7 (step7 s false) true),
    read7 (step7 (step7 (step7 s true) true) false))
lemma action : ∀ s b, view (step7 s b) = update (view s) b := by decide +kernel
theorem predict (l : List Bool) : record l = view (live l) := by
  induction l using List.reverseRecOn with
  | nil => rfl
  | append_singleton l b ih =>
    unfold record live at *
    simp only [List.foldl_append,List.foldl_cons,List.foldl_nil,ih,action]
theorem threeProbes (l : List Bool) : record l = tests l := by
  rw [predict]
  unfold tests live
  simp only [List.foldl_append,List.foldl_cons,List.foldl_nil]
  rfl
theorem detection (l : List Bool) : any (record l) = true ↔ covered l := by
  rw [predict,(by decide +kernel : ∀ s, any (view s) = read7 s) (live l),monitor]
theorem image (s : Triple) : (∃ l, record l = s) ↔ s ≠ (true,true,false) := by
  have k : ∀ t, (∃ i, view i = t) ↔ t ≠ (true,true,false) := by decide +kernel
  rw [← k]
  constructor
  · rintro ⟨l,rfl⟩
    exact ⟨live l,(predict l).symm⟩
  · rintro ⟨i,rfl⟩
    exact ⟨words i,by rw [predict,reached]⟩
theorem repair {R : Type} (tag : List Bool → R) :
    (∃ decode : {y // ∃ l, tag l = y} → (List Bool → Bool),
      ∀ l, decode ⟨tag l,l,rfl⟩ = Live.demand l) ↔
    ∀ l v, tag l = tag v → record l = record v := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h l v eq
    rw [threeProbes,threeProbes]
    exact Prod.ext (congrFun (h l v eq) _) (Prod.ext (congrFun (h l v eq) _) (congrFun (h l v eq) _))
  · intro h l v eq
    have k : ∀ i j, view i = view j → i = j := by decide +kernel
    have g := h l v eq
    rw [predict,predict] at g
    have f := k _ _ g
    funext t
    unfold Live.demand live
    rw [List.foldl_append,List.foldl_append]
    unfold live at f
    rw [f]
#print axioms intersect
#print axioms centers
#print axioms native
#print axioms action
#print axioms predict
#print axioms threeProbes
#print axioms detection
#print axioms image
#print axioms repair
