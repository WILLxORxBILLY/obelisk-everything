import Return

/-! A monotone yes-or-no predicate marks an irreversible distinction.
It need not be computable or available through one finite experiment.
Observable identity here compares all future adjacent disagreements. -/
namespace ChangeQuestion.Record
open Return
set_option autoImplicit false

variable {S Q C : Type} (M : Machine Q S)

def Same (s t : S) := ∀ w, Agrees M M s t w
def Back (s : S) := ∀ w, ∃ v, Same M (go M s (w ++ v)) s
def Mark (b : S → Prop) := ∀ q s, b s → b (M.step q s)
def Visible (b : S → Prop) := ∀ s t, Same M s t → (b s ↔ b t)

theorem same_refl (s : S) : Same M s s := fun _ _ _ _ _ _ => rfl

theorem same_symm {s t : S} (h : Same M s t) : Same M t s :=
  fun w u i j v e => (h w u i j v e).symm

theorem same_trans {s t v : S} (a : Same M s t) (b : Same M t v) : Same M s v :=
  fun w u i j r e => (a w u i j r e).trans (b w u i j r e)

theorem stable {s t : S} (a : Same M s t) (w : List Q) :
    Same M (go M s w) (go M t w) := fun v => (cut w v (a (w ++ v))).2

theorem persists {b : S → Prop} (m : Mark M b) (w : List Q) {s : S} (on : b s) :
    b (go M s w) := by
  induction w generalizing s with
  | nil => exact on
  | cons q w ih => exact ih (m q _ on)

/-- No binary fact about the state can switch on permanently on a
path from s precisely when s can be restored after each path. -/
theorem exact_iff (s : S) : Returns M s ↔
    ∀ b, Mark M b → ∀ w, b (go M s w) → b s := by
  constructor
  · intro back b m w on
    obtain ⟨v,e⟩ := back w
    rw [Return.append] at e
    exact e ▸ persists M m v on
  · intro h w
    let b := fun t => ∃ v, go M (go M s w) v = t
    have m : Mark M b := by
      rintro q t ⟨v,rfl⟩
      exact ⟨v ++ [q],by rw [Return.append]; rfl⟩
    obtain ⟨v,hv⟩ := h b m w ⟨[],rfl⟩
    exact ⟨v,by rw [Return.append,hv]⟩

/-- Same statement for a fact of the complete response profile. -/
theorem observed_iff (s : S) : Back M s ↔
    ∀ b, Mark M b → Visible M b → ∀ w, b (go M s w) → b s := by
  constructor
  · intro back b m vis w on
    obtain ⟨v,e⟩ := back w
    rw [Return.append] at e
    exact (vis _ _ e).mp (persists M m v on)
  · intro h w
    let b := fun t => ∃ v, Same M (go M (go M s w) v) t
    have m : Mark M b := by
      rintro q t ⟨v,hv⟩
      exact ⟨v ++ [q],by rw [Return.append]; exact stable M hv [q]⟩
    have vis : Visible M b := by
      intro t u htu
      exact ⟨fun ⟨v,e⟩ => ⟨v,same_trans M e htu⟩,
        fun ⟨v,e⟩ => ⟨v,same_trans M e (same_symm M htu)⟩⟩
    obtain ⟨v,hv⟩ := h b m vis w ⟨[],same_refl M _⟩
    exact ⟨v,by rw [Return.append]; exact hv⟩

/-- The old common-representative proof only needs behavioral return. -/
theorem shared (B : Machine Q C) (s : S) (pool : List C)
    (back : Back M s)
    (closed : ∀ q c, c ∈ pool → B.step q c ∈ pool)
    (fits : ∀ w, ∃ c ∈ pool, Agrees M B s c w) :
    ∃ c ∈ pool, ∀ w, Agrees M B s c w := by
  apply finite_tests pool (Agrees M B s) _ fits
  intro w
  obtain ⟨r,e⟩ := back w
  refine ⟨fun c => go B c (w ++ r),fun v => (w ++ r) ++ v,?_,?_⟩
  · have stays (u : List Q) (c : C) (hc : c ∈ pool) : go B c u ∈ pool := by
      induction u generalizing c with
      | nil => exact hc
      | cons q u ih => exact ih _ (closed q c hc)
    exact stays _
  · intro c v h
    obtain ⟨front,tail⟩ := cut (w ++ r) v h
    exact ⟨(cut w r front).1,fun u i j t hv => (e v u i j t hv).symm.trans (tail u i j t hv)⟩

/-- If every profile is individually matched by a model already known
to return, then that profile returns even when the hidden state drifts. -/
theorem from_match (B : Machine Q C) (s : S) (c : C)
    (fits : ∀ w, Agrees M B s c w) (cycles : Returns B c) : Back M s := by
  intro w
  obtain ⟨r,hr⟩ := cycles w
  refine ⟨r,?_⟩
  intro v u i j t hv
  have e := (cut (w ++ r) v (fits ((w ++ r) ++ v))).2
  rw [hr] at e
  exact (e u i j t hv).trans (fits v u i j t hv).symm

theorem equivalence (B : Machine Q C) (s : S) (pool : List C)
    (closed : ∀ q c, c ∈ pool → B.step q c ∈ pool)
    (cycles : ∀ c ∈ pool, Returns B c)
    (fits : ∀ w, ∃ c ∈ pool, Agrees M B s c w) :
    Back M s ↔ ∃ c ∈ pool, ∀ w, Agrees M B s c w := by
  refine ⟨fun back => shared M B s pool back closed fits,?_⟩
  rintro ⟨c,hc,ok⟩
  exact from_match M B s c ok (cycles c hc)

end ChangeQuestion.Record
#print axioms ChangeQuestion.Record.stable
#print axioms ChangeQuestion.Record.exact_iff
#print axioms ChangeQuestion.Record.observed_iff
#print axioms ChangeQuestion.Record.shared
#print axioms ChangeQuestion.Record.from_match
#print axioms ChangeQuestion.Record.equivalence
