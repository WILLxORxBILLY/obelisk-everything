import Std

/- A conditional classification of proposals on the Blueprint 37 first-contact star.
   No theorem here converts a proposal into an invocation. -/
namespace Issuer38

variable {I : Type}

def Only (p : I → Prop) (c : I) : Prop := ∀ j, p j ↔ j = c
def One (p : I → Prop) : Prop := ∃ c, Only p c

theorem unique {p : I → Prop} (h : One p) {i j : I} (hi : p i) (hj : p j) :
    i = j := by
  obtain ⟨c, hc⟩ := h
  exact ((hc i).mp hi).trans ((hc j).mp hj).symm

theorem unchanged {p q : I → Prop} {i : I} (hp : One p) (hq : One q)
    (eq : ∀ j, j ≠ i → (p j ↔ q j)) : (p i ↔ q i) := by
  constructor
  · intro h
    obtain ⟨c, hc⟩ := hq
    have g := (hc c).mpr rfl
    by_cases k : c = i
    · exact k ▸ g
    · exact False.elim (k (unique hp ((eq c k).mpr g) h))
  · intro h
    obtain ⟨c, hc⟩ := hp
    have g := (hc c).mpr rfl
    by_cases k : c = i
    · exact k ▸ g
    · exact False.elim (k (unique hq ((eq c k).mp g) h))

-- f j is station j's launch proposal. s j is its proposal at its own tag.
def Row (f s : I → Prop) (i j : I) :=
  (j = i ∧ s i) ∨ (j ≠ i ∧ f j)

def Split (f s : I → Prop) := ∀ i, One (Row f s i)
def Third (I : Type) := ∀ i j : I, ∃ k, k ≠ i ∧ k ≠ j

theorem finThird {m : Nat} (n : 3 ≤ m) : Third (Fin m) := by
  intro i j
  suffices h : ∃ k : Nat, k < m ∧ k ≠ i.val ∧ k ≠ j.val by
    obtain ⟨k,u,v,w⟩ := h
    exact ⟨⟨k,u⟩, fun e => v (congrArg Fin.val e), fun e => w (congrArg Fin.val e)⟩
  by_cases h : i.val ≠ 0 ∧ j.val ≠ 0
  · exact ⟨0, by omega, by omega, by omega⟩
  by_cases g : i.val ≠ 1 ∧ j.val ≠ 1
  · exact ⟨1, by omega, by omega, by omega⟩
  exact ⟨2, by omega, by omega, by omega⟩

variable {f s : I → Prop}
theorem classify (n : Third I) : Split f s ↔
    ((∀ j, ¬ f j) ∧ (∀ j, s j)) ∨ (∃ c, Only f c ∧ Only s c) := by
  constructor
  · intro h
    by_cases e : ∃ c, f c
    · obtain ⟨c,hc⟩ := e
      have u : Only f c := by
        intro j
        obtain ⟨k,a,b⟩ := n j c
        exact ⟨fun hj => unique (h k) (Or.inr ⟨Ne.symm a,hj⟩)
          (Or.inr ⟨Ne.symm b,hc⟩), fun g => g.symm ▸ hc⟩
      refine Or.inr ⟨c,u,?_⟩
      intro i
      constructor
      · intro hi
        by_cases ne : i = c
        · exact ne
        · exact unique (h i) (Or.inl ⟨rfl,hi⟩) (Or.inr ⟨Ne.symm ne,hc⟩)
      · rintro rfl
        obtain ⟨k,hk⟩ := h i
        rcases (hk k).mpr rfl with r | r
        · exact r.2
        · exact False.elim (r.1 ((u k).mp r.2))
    · refine Or.inl ⟨fun j hj => e ⟨j,hj⟩,?_⟩
      intro i
      obtain ⟨k,hk⟩ := h i
      rcases (hk k).mpr rfl with r | r
      · exact r.2
      · exact False.elim (e ⟨k,r.2⟩)
  · intro h i
    rcases h with ⟨none,all⟩ | ⟨c,hf,hs⟩
    · exact ⟨i, fun j => ⟨fun g => g.elim And.left (fun y => (none j y.2).elim),
        fun eq => Or.inl ⟨eq,all i⟩⟩⟩
    · refine ⟨c,?_⟩
      intro j
      by_cases g : j = i
      · subst j
        simp [Row, hs i]
      · simp [Row, g, hf j]

-- Two distinct stations: each launch bit independently determines the other used bit.
theorem two {f s : Bool → Prop} :
    Split f s ↔ ∀ i, s i ↔ ¬ f (!i) := by
  classical
  simp only [Split, One, Only, Row, Bool.forall_bool, Bool.exists_bool]
  simp
  grind

theorem swap : Split (fun _ : Bool => True) (fun _ => False) := by
  rw [two]
  simp

-- Each possible first block M ⊆ I is represented by a predicate containing its first station i.
-- g i j is j's proposal at i's tag when j shares i's block.
def Panel (f : I → Prop) (g : I → I → Prop) (i : I) (M : I → Prop) (j : I) :=
  (M j ∧ g i j) ∨ (¬ M j ∧ f j)

def Robust (f : I → Prop) (g : I → I → Prop) :=
  ∀ (i : I) (M : I → Prop), M i → One (Panel f g i M)

variable {g : I → I → Prop}

theorem offDiag (h : Robust f g) {i j : I} (ne : j ≠ i) : g i j ↔ f j := by
  have eq := unchanged (i := j) (h i (fun k => k = i ∨ k = j) (Or.inl rfl))
    (h i (fun k => k = i) rfl) (by
      intro k nk
      simp [Panel,nk])
  simpa [Panel,ne] using eq

theorem panelEq (a : ∀ i j, j ≠ i → (g i j ↔ f j)) (i : I) (M : I → Prop) (w : M i) :
    Panel f g i M = Row f (fun k => g k k) i := by
  funext j
  apply propext
  by_cases e : j = i
  · subst j
    simp [Panel, Row, w]
  · by_cases b : M j <;> simp [Panel,Row,e,b,a i j e]

theorem full : Robust f g ↔
    Split f (fun k => g k k) ∧ (∀ i j, j ≠ i → (g i j ↔ f j)) := by
  constructor
  · intro h
    have a : ∀ i j, j ≠ i → (g i j ↔ f j) := fun _ _ e => offDiag h e
    refine ⟨?_,a⟩
    intro i
    rw [← panelEq a i (fun _ => True) trivial]
    exact h i _ trivial
  · rintro ⟨h,a⟩ i M w
    rw [panelEq a i M w]
    exact h i

-- With all fresh proposals off, the seed station is the only possible proposal.
theorem allRepeat (h : Robust f g) (none : ∀ i, ¬ f i) (i : I) (M : I → Prop)
    (w : M i) : Only (Panel f g i M) i := by
  obtain ⟨r,a⟩ := full.mp h
  rw [panelEq a i M w]
  obtain ⟨k,hk⟩ := r i
  have eq : k = i := ((hk k).mpr rfl).elim And.left (fun h => (none k h.2).elim)
  exact eq ▸ hk

-- Even with site-specific settings, at least one seed always proposes itself, for every wiring.
theorem trap (n : Third I) (e : Nonempty I) (h : Robust f g) :
    ∃ c, ∀ M : I → Prop, M c → Only (Panel f g c M) c := by
  obtain ⟨r,a⟩ := full.mp h
  rcases (classify n).mp r with ⟨none,_⟩ | ⟨c,hf,hs⟩
  · obtain ⟨i⟩ := e
    exact ⟨i, allRepeat h none i⟩
  · refine ⟨c,?_⟩
    intro M hm j
    rw [panelEq a c M hm]
    by_cases z : j = c
    · subst j
      simp [Row,hs c]
    · simp [Row,z,hf j]

-- The first contact's own station is silent on its output tag.
-- Requiring only changing proposals is incompatible with exact-one robustness.
theorem noProductive (n : Third I) (e : Nonempty I)
    (silent : ∀ i, ¬g i i) : ¬Robust f g := by
  intro h
  obtain ⟨c,hc⟩ := trap n e h
  have proposal := (hc (fun _ => True) trivial c).mpr rfl
  exact silent c (by simpa [Panel] using proposal)

-- A constant solution for the next proposal is not an ignition rule.
-- Conditional on actual steps obeying the unique proposal and an unchanged
-- complete response state when that proposal is served, all actual steps repeat.
theorem repeatTrace {X : Type} (choose : X → I → Prop) (x : X) (i : I)
    (force : Only (choose x) i)
    (state : Nat → X) (step : Nat → I)
    (start : state 0 = x)
    (legal : ∀ k, choose (state k) (step k))
    (silent : ∀ k, state k = x → step k = i → state (k+1) = x) :
    ∀ k, state k = x ∧ step k = i := by
  have fixed (k : Nat) (e : state k = x) : step k = i :=
    (force _).mp (e ▸ legal k)
  intro k
  induction k with
  | zero => exact ⟨start, fixed 0 start⟩
  | succ k prev =>
    have u := silent k prev.1 prev.2
    exact ⟨u, fixed _ u⟩

-- Propagation bound. Blocks may store arbitrary local state, possibly entire histories.
-- A step can affect only its own block. Offer predicates are fixed throughout the run.
variable {B X : Type}
def Active (route : I → B) (on : I → X → Prop) (u : B → X) (b : B) :=
  ∃ j, route j = b ∧ on j (u b)

theorem noSpread (route : I → B) (on : I → X → Prop)
    (state : Nat → B → X) (step : Nat → I)
    (legal : ∀ k, on (step k) (state k (route (step k))))
    (locality : ∀ k b, route (step k) ≠ b → state (k+1) b = state k b) :
    ∀ k b, Active route on (state k) b → Active route on (state 0) b := by
  intro k
  induction k with
  | zero => exact fun _ a => a
  | succ k ih =>
    intro b a
    apply ih b
    by_cases h : route (step k) = b
    · subst b
      exact ⟨step k,rfl,legal k⟩
    · obtain ⟨j,r,l⟩ := a
      exact ⟨j,r,(locality k b h) ▸ l⟩

theorem confined (route : I → B) (on : I → X → Prop)
    (state : Nat → B → X) (step : Nat → I)
    (legal : ∀ k, on (step k) (state k (route (step k))))
    (locality : ∀ k b, route (step k) ≠ b → state (k+1) b = state k b)
    (c : I) (first : Only (fun j => on j (state 0 (route j))) c) :
    ∀ k, route (step k) = route c := by
  intro k
  obtain ⟨j,r,h⟩ := noSpread route on state step legal locality k (route (step k))
    ⟨step k,rfl,legal k⟩
  have hj := (first j).mp (by simpa [r] using h)
  rw [← r,hj]

-- Handle-level analogue. Edges describe the allowed direct influence on LOCAL
-- inputs used to decide proposals, which may include inter-station communication.
inductive From (edge : I → I → Prop) (starts : I → Prop) : I → Prop
| start {i} : starts i → From edge starts i
| via {i j} : From edge starts i → edge i j → From edge starts j

theorem spread (edge : I → I → Prop)
    (can : Nat → I → Prop) (step : Nat → I)
    (legal : ∀ k, can k (step k))
    (influence : ∀ k j, can (k+1) j → ¬can k j → edge (step k) j) :
    ∀ k j, can k j → From edge (can 0) j := by
  intro k
  induction k with
  | zero => exact fun j a => From.start a
  | succ k ih =>
    intro j hj
    by_cases h : can k j
    · exact ih j h
    · exact From.via (ih (step k) (legal k)) (influence k j hj h)


-- Count rigidity also rules out variable fixed-width shortlists at every interior width.
noncomputable def bit (b : Prop) : Nat := by
  classical
  exact if b then 1 else 0
noncomputable def weight (p : I → Prop) : List I → Nat
| [] => 0
| i :: tail => bit (p i) + weight p tail

theorem weightEq {a b : I → Prop} {L : List I}
    (h : ∀ i ∈ L, a i ↔ b i) : weight a L = weight b L := by
  induction L with
  | nil => rfl
  | cons i L ih =>
    have e := propext (h i (by simp))
    rw [weight,weight,e,ih (by intro j hj; exact h j (by simp [hj]))]

theorem flip {a b : I → Prop} {L : List I} {i : I}
    (nd : L.Nodup) (mem : i ∈ L)
    (h : ∀ j, j ≠ i → (a j ↔ b j)) :
    weight a L + bit (b i) = weight b L + bit (a i) := by
  induction L with
  | nil => simp at mem
  | cons j L ih =>
    rw [List.nodup_cons] at nd
    rw [weight,weight]
    by_cases u : j = i
    · subst j
      have e : weight a L = weight b L := weightEq (by
        intro k hk
        apply h
        intro w
        exact nd.1 (w ▸ hk))
      omega
    · have w : i ∈ L := (List.mem_cons.mp mem).resolve_left (Ne.symm u)
      have d := ih nd.2 w
      rw [propext (h j u)]
      omega

theorem bitEq {p q : Prop} (h : bit p = bit q) : p ↔ q := by
  by_cases a : p <;> by_cases b : q <;> simp_all [bit]

def Width (L : List I) (k : Nat) (f : I → Prop) (g : I → I → Prop) :=
  ∀ (i : I) (M : I → Prop), M i → weight (Panel f g i M) L = k

theorem widthOff {L : List I} {k : Nat} (nd : L.Nodup) (all : ∀ i, i ∈ L)
    (h : Width L k f g) {i j : I} (ne : j ≠ i) : g i j ↔ f j := by
  have e := flip (a := Panel f g i (fun y => y = i ∨ y = j))
    (b := Panel f g i (fun y => y = i)) nd (all j)
    (by intro y hy; simp [Panel,hy])
  rw [h i _ (Or.inl rfl),h i (fun y => y = i) rfl] at e
  simpa [Panel,ne] using (bitEq (Nat.add_left_cancel e)).symm

theorem widths {L : List I} {k : Nat} (nd : L.Nodup) (all : ∀ i, i ∈ L)
    (h : Width L k f g) :
    (∀ i j, j ≠ i → (g i j ↔ f j)) ∧
    ((weight f L = k ∧ (∀ i, g i i ↔ f i)) ∨
     ((∀ i, ¬f i) ∧ ∀ i, g i i) ∨
     ((∀ i, f i) ∧ ∀ i, ¬g i i)) := by
  have eq (i : I) : weight f L + bit (g i i) = k + bit (f i) := by
    have e := flip (a := f) (b := Panel f g i (fun y => y = i))
      nd (all i) (by intro y hy; simp [Panel,hy])
    rw [h i (fun y => y = i) rfl] at e
    simpa [Panel] using e
  refine ⟨fun _ _ w => widthOff nd all h w,?_⟩
  by_cases e : weight f L = k
  · exact Or.inl ⟨e, fun i => bitEq (by have w := eq i; omega)⟩
  by_cases u : weight f L < k
  · right; left
    have w (i : I) : ¬f i ∧ g i i := by
      have ex := eq i
      by_cases a : f i <;> by_cases b : g i i <;> simp [a,b,bit] at ex ⊢ <;> omega
    exact ⟨fun i => (w i).1,fun i => (w i).2⟩
  · right; right
    have w (i : I) : f i ∧ ¬g i i := by
      have ex := eq i
      by_cases a : f i <;> by_cases b : g i i <;> simp [a,b,bit] at ex ⊢ <;> omega
    exact ⟨fun i => (w i).1,fun i => (w i).2⟩

#print axioms unique
#print axioms unchanged
#print axioms finThird
#print axioms classify
#print axioms two
#print axioms swap
#print axioms offDiag
#print axioms panelEq
#print axioms full
#print axioms allRepeat
#print axioms trap
#print axioms noProductive
#print axioms repeatTrace
#print axioms noSpread
#print axioms confined
#print axioms spread
#print axioms weightEq
#print axioms flip
#print axioms bitEq
#print axioms widthOff
#print axioms widths
end Issuer38
