import Obelisk
namespace Access
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

abbrev V := Fin 8
abbrev Net := V → V → Bool

def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x
theorem fibre {X Y Z : Type} (r : X → Y) (t : X → Z) :
    Rec r t ↔ ∀ x y, r x = r y → t x = t y :=
  Obelisk.recovery_iff_constant_on_fibres r t

def mask (b : Bool) (x : V) : Nat :=
  match x.val with
  | 0 => 30
  | 1 => 241
  | 2 => if b then 49 else 97
  | 3 => if b then 17 else 33
  | 4 => if b then 111 else 3
  | 5 => if b then 22 else 14
  | 6 => if b then 18 else 6
  | _ => 2
def net (b : Bool) (x y : V) : Bool := (mask b x).testBit y.val
def leN (r : Net) (x y : V) := ∀ z, r x z = true → r y z = true
def diagram (x y : V) : Prop :=
  x = y ∨ (x = 2 ∧ y = 1) ∨ (x = 3 ∧ (y = 1 ∨ y = 2)) ∨
  (x = 5 ∧ y = 0) ∨ (x = 6 ∧ (y = 0 ∨ y = 5)) ∨
  (x = 7 ∧ (y = 0 ∨ y = 4 ∨ y = 5 ∨ y = 6))
instance (x y : V) : Decidable (diagram x y) := by unfold diagram;infer_instance
instance (r : Net) (x y : V) : Decidable (leN r x y) := by unfold leN;infer_instance

def Simple (r : Net) := (∀ x, r x x = false) ∧ ∀ x y, r x y = r y x
theorem simple : ∀ b, Simple (net b) := by unfold Simple;decide +kernel
theorem same_order : ∀ b x y, leN (net b) x y ↔ diagram x y := by decide +kernel
theorem extensional : ∀ b x y, (∀ i, net b x i = net b y i) → x = y := by decide +kernel
theorem diagram_rigid (s : V → V) (inj : Function.Injective s)
    (h : ∀ x y, diagram x y → diagram (s x) (s y)) : ∀ x, s x = x := by
  have four : ∀ a b c d, a ≠ b → b ≠ c → c ≠ d → diagram a b → diagram b c →
      diagram c d → a = 7 ∧ b = 6 ∧ c = 5 ∧ d = 0 := by decide +kernel
  have ne : ∀ a b, a ≠ b → s a ≠ s b := fun _ _ k e => k (inj e)
  obtain ⟨e7,e6,e5,e0⟩ := four _ _ _ _ (ne 7 6 (by decide)) (ne 6 5 (by decide))
    (ne 5 0 (by decide)) (h _ _ (by decide)) (h _ _ (by decide)) (h _ _ (by decide))
  have rest (x : V) (u : x ≠ 0 ∧ x ≠ 5 ∧ x ≠ 6 ∧ x ≠ 7) :
      s x ≠ 0 ∧ s x ≠ 5 ∧ s x ≠ 6 ∧ s x ≠ 7 := by
    exact ⟨e0 ▸ ne x 0 u.1, e5 ▸ ne x 5 u.2.1,e6 ▸ ne x 6 u.2.2.1,e7 ▸ ne x 7 u.2.2.2⟩
  have three : ∀ a b c : V,
      (a ≠ 0 ∧ a ≠ 5 ∧ a ≠ 6 ∧ a ≠ 7) → (b ≠ 0 ∧ b ≠ 5 ∧ b ≠ 6 ∧ b ≠ 7) →
      (c ≠ 0 ∧ c ≠ 5 ∧ c ≠ 6 ∧ c ≠ 7) → a ≠ b → b ≠ c →
      diagram a b → diagram b c → a = 3 ∧ b = 2 ∧ c = 1 := by decide +kernel
  obtain ⟨e3,e2,e1⟩ := three _ _ _ (rest 3 (by decide)) (rest 2 (by decide))
    (rest 1 (by decide)) (ne _ _ (by decide)) (ne _ _ (by decide))
    (h _ _ (by decide)) (h _ _ (by decide))
  intro x
  have c : ∀ i : V, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 :=
    by decide +kernel
  have g := c x
  have k := c (s x)
  unfold Function.Injective at inj
  grind (splits := 30)

theorem cases8 : ∀ x : V, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 :=
  by decide +kernel

def sparse (r : Net) := (leN r 2 1) ∧
  (leN r 3 2) ∧
  (leN r 5 0) ∧
  (leN r 6 5) ∧
  (leN r 7 4) ∧
  (leN r 7 6) ∧
  (¬ leN r 7 1) ∧
  (¬ leN r 6 4) ∧
  (¬ leN r 0 5) ∧
  (¬ leN r 5 6) ∧
  (¬ leN r 3 4)

theorem sparse_of_order (r : Net) (h : ∀ x y, leN r x y ↔ diagram x y) : sparse r := by
  unfold sparse
  simp only [h]
  decide +kernel

theorem inverse (r : Net) (simpleR : Simple r) (hs : sparse r) :
    r = net (r 3 4) := by
  obtain ⟨ir,sy⟩ := simpleR
  obtain ⟨p21,p32,p50,p65,p74,p76,p71,p64,p05,p56,p34⟩ := hs
  have e210 := p21 0
  rw [sy 2 0, sy 1 0] at e210
  have e211 := p21 1
  rw [sy 2 1, ir 1] at e211
  have e212 := p21 2
  rw [ir 2] at e212
  have e213 := p21 3
  have e214 := p21 4
  have e215 := p21 5
  have e216 := p21 6
  have e217 := p21 7
  have e320 := p32 0
  rw [sy 3 0, sy 2 0] at e320
  have e321 := p32 1
  rw [sy 3 1, sy 2 1] at e321
  have e322 := p32 2
  rw [sy 3 2, ir 2] at e322
  have e323 := p32 3
  rw [ir 3] at e323
  have e324 := p32 4
  have e325 := p32 5
  have e326 := p32 6
  have e327 := p32 7
  have e500 := p50 0
  rw [sy 5 0, ir 0] at e500
  have e501 := p50 1
  rw [sy 5 1] at e501
  have e502 := p50 2
  rw [sy 5 2] at e502
  have e503 := p50 3
  rw [sy 5 3] at e503
  have e504 := p50 4
  rw [sy 5 4] at e504
  have e505 := p50 5
  rw [ir 5] at e505
  have e506 := p50 6
  have e507 := p50 7
  have e650 := p65 0
  rw [sy 6 0, sy 5 0] at e650
  have e651 := p65 1
  rw [sy 6 1, sy 5 1] at e651
  have e652 := p65 2
  rw [sy 6 2, sy 5 2] at e652
  have e653 := p65 3
  rw [sy 6 3, sy 5 3] at e653
  have e654 := p65 4
  rw [sy 6 4, sy 5 4] at e654
  have e655 := p65 5
  rw [sy 6 5, ir 5] at e655
  have e656 := p65 6
  rw [ir 6] at e656
  have e657 := p65 7
  have e740 := p74 0
  rw [sy 7 0, sy 4 0] at e740
  have e741 := p74 1
  rw [sy 7 1, sy 4 1] at e741
  have e742 := p74 2
  rw [sy 7 2, sy 4 2] at e742
  have e743 := p74 3
  rw [sy 7 3, sy 4 3] at e743
  have e744 := p74 4
  rw [sy 7 4, ir 4] at e744
  have e745 := p74 5
  rw [sy 7 5] at e745
  have e746 := p74 6
  rw [sy 7 6] at e746
  have e747 := p74 7
  rw [ir 7] at e747
  have e760 := p76 0
  rw [sy 7 0, sy 6 0] at e760
  have e761 := p76 1
  rw [sy 7 1, sy 6 1] at e761
  have e762 := p76 2
  rw [sy 7 2, sy 6 2] at e762
  have e763 := p76 3
  rw [sy 7 3, sy 6 3] at e763
  have e764 := p76 4
  rw [sy 7 4, sy 6 4] at e764
  have e765 := p76 5
  rw [sy 7 5, sy 6 5] at e765
  have e766 := p76 6
  rw [sy 7 6, ir 6] at e766
  have e767 := p76 7
  rw [ir 7] at e767
  have n71 : (r 0 7 = true ∧ r 0 1 = false) ∨
      (r 1 7 = true ∧ false = false) ∨
      (r 2 7 = true ∧ r 1 2 = false) ∨
      (r 3 7 = true ∧ r 1 3 = false) ∨
      (r 4 7 = true ∧ r 1 4 = false) ∨
      (r 5 7 = true ∧ r 1 5 = false) ∨
      (r 6 7 = true ∧ r 1 6 = false) ∨
      (false = true ∧ r 1 7 = false) := by
    apply Classical.byContradiction
    intro no
    apply p71
    intro k
    rcases cases8 k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · rw [sy 7 0, sy 1 0]
      grind only
    · rw [sy 7 1, ir 1]
      grind only
    · rw [sy 7 2]
      grind only
    · rw [sy 7 3]
      grind only
    · rw [sy 7 4]
      grind only
    · rw [sy 7 5]
      grind only
    · rw [sy 7 6]
      grind only
    · rw [ir 7]
      grind only
  have n64 : (r 0 6 = true ∧ r 0 4 = false) ∨
      (r 1 6 = true ∧ r 1 4 = false) ∨
      (r 2 6 = true ∧ r 2 4 = false) ∨
      (r 3 6 = true ∧ r 3 4 = false) ∨
      (r 4 6 = true ∧ false = false) ∨
      (r 5 6 = true ∧ r 4 5 = false) ∨
      (false = true ∧ r 4 6 = false) ∨
      (r 6 7 = true ∧ r 4 7 = false) := by
    apply Classical.byContradiction
    intro no
    apply p64
    intro k
    rcases cases8 k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · rw [sy 6 0, sy 4 0]
      grind only
    · rw [sy 6 1, sy 4 1]
      grind only
    · rw [sy 6 2, sy 4 2]
      grind only
    · rw [sy 6 3, sy 4 3]
      grind only
    · rw [sy 6 4, ir 4]
      grind only
    · rw [sy 6 5]
      grind only
    · rw [ir 6]
      grind only
    · grind only
  have n05 : (false = true ∧ r 0 5 = false) ∨
      (r 0 1 = true ∧ r 1 5 = false) ∨
      (r 0 2 = true ∧ r 2 5 = false) ∨
      (r 0 3 = true ∧ r 3 5 = false) ∨
      (r 0 4 = true ∧ r 4 5 = false) ∨
      (r 0 5 = true ∧ false = false) ∨
      (r 0 6 = true ∧ r 5 6 = false) ∨
      (r 0 7 = true ∧ r 5 7 = false) := by
    apply Classical.byContradiction
    intro no
    apply p05
    intro k
    rcases cases8 k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · rw [ir 0, sy 5 0]
      grind only
    · rw [sy 5 1]
      grind only
    · rw [sy 5 2]
      grind only
    · rw [sy 5 3]
      grind only
    · rw [sy 5 4]
      grind only
    · rw [ir 5]
      grind only
    · grind only
    · grind only
  have n56 : (r 0 5 = true ∧ r 0 6 = false) ∨
      (r 1 5 = true ∧ r 1 6 = false) ∨
      (r 2 5 = true ∧ r 2 6 = false) ∨
      (r 3 5 = true ∧ r 3 6 = false) ∨
      (r 4 5 = true ∧ r 4 6 = false) ∨
      (false = true ∧ r 5 6 = false) ∨
      (r 5 6 = true ∧ false = false) ∨
      (r 5 7 = true ∧ r 6 7 = false) := by
    apply Classical.byContradiction
    intro no
    apply p56
    intro k
    rcases cases8 k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · rw [sy 5 0, sy 6 0]
      grind only
    · rw [sy 5 1, sy 6 1]
      grind only
    · rw [sy 5 2, sy 6 2]
      grind only
    · rw [sy 5 3, sy 6 3]
      grind only
    · rw [sy 5 4, sy 6 4]
      grind only
    · rw [ir 5, sy 6 5]
      grind only
    · rw [ir 6]
      grind only
    · grind only
  have n34 : (r 0 3 = true ∧ r 0 4 = false) ∨
      (r 1 3 = true ∧ r 1 4 = false) ∨
      (r 2 3 = true ∧ r 2 4 = false) ∨
      (false = true ∧ r 3 4 = false) ∨
      (r 3 4 = true ∧ false = false) ∨
      (r 3 5 = true ∧ r 4 5 = false) ∨
      (r 3 6 = true ∧ r 4 6 = false) ∨
      (r 3 7 = true ∧ r 4 7 = false) := by
    apply Classical.byContradiction
    intro no
    apply p34
    intro k
    rcases cases8 k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · rw [sy 3 0, sy 4 0]
      grind only
    · rw [sy 3 1, sy 4 1]
      grind only
    · rw [sy 3 2, sy 4 2]
      grind only
    · rw [ir 3, sy 4 3]
      grind only
    · rw [ir 4]
      grind only
    · grind only
    · grind only
    · grind only
  have solved :
      r 0 1 = true ∧
      r 0 2 = true ∧
      r 0 3 = true ∧
      r 0 4 = true ∧
      r 0 5 = false ∧
      r 0 6 = false ∧
      r 0 7 = false ∧
      r 1 2 = false ∧
      r 1 3 = false ∧
      r 1 4 = true ∧
      r 1 5 = true ∧
      r 1 6 = true ∧
      r 1 7 = true ∧
      r 2 3 = false ∧
      r 2 4 = r 3 4 ∧
      r 2 5 = true ∧
      r 2 6 = (!r 3 4) ∧
      r 2 7 = false ∧
      r 3 5 = (!r 3 4) ∧
      r 3 6 = false ∧
      r 3 7 = false ∧
      r 4 5 = r 3 4 ∧
      r 4 6 = r 3 4 ∧
      r 4 7 = false ∧
      r 5 6 = false ∧
      r 5 7 = false ∧
      r 6 7 = false := by
    grind (splits := 80) only
  obtain ⟨h01,h02,h03,h04,h05,h06,h07,h12,h13,h14,h15,h16,h17,h23,h24,h25,h26,h27,h35,h36,h37,h45,h46,h47,h56,h57,h67⟩ := solved
  funext i j
  rcases cases8 i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rcases cases8 j with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rw [ir 0]
    cases r 3 4 <;> rfl
  · rw [h01]
    cases r 3 4 <;> rfl
  · rw [h02]
    cases r 3 4 <;> rfl
  · rw [h03]
    cases r 3 4 <;> rfl
  · rw [h04]
    cases r 3 4 <;> rfl
  · rw [h05]
    cases r 3 4 <;> rfl
  · rw [h06]
    cases r 3 4 <;> rfl
  · rw [h07]
    cases r 3 4 <;> rfl
  · rw [sy 1 0, h01]
    cases r 3 4 <;> rfl
  · rw [ir 1]
    cases r 3 4 <;> rfl
  · rw [h12]
    cases r 3 4 <;> rfl
  · rw [h13]
    cases r 3 4 <;> rfl
  · rw [h14]
    cases r 3 4 <;> rfl
  · rw [h15]
    cases r 3 4 <;> rfl
  · rw [h16]
    cases r 3 4 <;> rfl
  · rw [h17]
    cases r 3 4 <;> rfl
  · rw [sy 2 0, h02]
    cases r 3 4 <;> rfl
  · rw [sy 2 1, h12]
    cases r 3 4 <;> rfl
  · rw [ir 2]
    cases r 3 4 <;> rfl
  · rw [h23]
    cases r 3 4 <;> rfl
  · rw [h24]
    cases r 3 4 <;> rfl
  · rw [h25]
    cases r 3 4 <;> rfl
  · rw [h26]
    cases r 3 4 <;> rfl
  · rw [h27]
    cases r 3 4 <;> rfl
  · rw [sy 3 0, h03]
    cases r 3 4 <;> rfl
  · rw [sy 3 1, h13]
    cases r 3 4 <;> rfl
  · rw [sy 3 2, h23]
    cases r 3 4 <;> rfl
  · rw [ir 3]
    cases r 3 4 <;> rfl
  · cases r 3 4 <;> rfl
  · rw [h35]
    cases r 3 4 <;> rfl
  · rw [h36]
    cases r 3 4 <;> rfl
  · rw [h37]
    cases r 3 4 <;> rfl
  · rw [sy 4 0, h04]
    cases r 3 4 <;> rfl
  · rw [sy 4 1, h14]
    cases r 3 4 <;> rfl
  · rw [sy 4 2, h24]
    cases r 3 4 <;> rfl
  · rw [sy 4 3]
    cases r 3 4 <;> rfl
  · rw [ir 4]
    cases r 3 4 <;> rfl
  · rw [h45]
    cases r 3 4 <;> rfl
  · rw [h46]
    cases r 3 4 <;> rfl
  · rw [h47]
    cases r 3 4 <;> rfl
  · rw [sy 5 0, h05]
    cases r 3 4 <;> rfl
  · rw [sy 5 1, h15]
    cases r 3 4 <;> rfl
  · rw [sy 5 2, h25]
    cases r 3 4 <;> rfl
  · rw [sy 5 3, h35]
    cases r 3 4 <;> rfl
  · rw [sy 5 4, h45]
    cases r 3 4 <;> rfl
  · rw [ir 5]
    cases r 3 4 <;> rfl
  · rw [h56]
    cases r 3 4 <;> rfl
  · rw [h57]
    cases r 3 4 <;> rfl
  · rw [sy 6 0, h06]
    cases r 3 4 <;> rfl
  · rw [sy 6 1, h16]
    cases r 3 4 <;> rfl
  · rw [sy 6 2, h26]
    cases r 3 4 <;> rfl
  · rw [sy 6 3, h36]
    cases r 3 4 <;> rfl
  · rw [sy 6 4, h46]
    cases r 3 4 <;> rfl
  · rw [sy 6 5, h56]
    cases r 3 4 <;> rfl
  · rw [ir 6]
    cases r 3 4 <;> rfl
  · rw [h67]
    cases r 3 4 <;> rfl
  · rw [sy 7 0, h07]
    cases r 3 4 <;> rfl
  · rw [sy 7 1, h17]
    cases r 3 4 <;> rfl
  · rw [sy 7 2, h27]
    cases r 3 4 <;> rfl
  · rw [sy 7 3, h37]
    cases r 3 4 <;> rfl
  · rw [sy 7 4, h47]
    cases r 3 4 <;> rfl
  · rw [sy 7 5, h57]
    cases r 3 4 <;> rfl
  · rw [sy 7 6, h67]
    cases r 3 4 <;> rfl
  · rw [ir 7]
    cases r 3 4 <;> rfl

/-- The questions are the vertices themselves. There are no special probes. -/
def trace (r : Net) (a : V) (b : Bool → V) (c : Bool → Bool → V) (x : V) :=
  let i := r x a
  let j := r x (b i)
  (i,j,r x (c i j))
def Final (r : Net) (a : V) (i : Bool) (b : V) (j : Bool) (c : V) :=
  ∀ x y, r x a = i → r y a = i → r x b = j → r y b = j → r x c = r y c → x = y
instance (r : Net) (a : V) (i : Bool) (b : V) (j : Bool) (c : V) :
    Decidable (Final r a i b j c) := by unfold Final; infer_instance

theorem trace_iff (r : Net) (a : V) (b : Bool → V) (c : Bool → Bool → V) :
    Rec (trace r a b c) id ↔ ∀ i j, Final r a i (b i) j (c i j) := by
  rw [fibre]
  constructor
  · intro g i j x y u v w t e
    exact g x y (by simp only [trace,u,v,w,t,e])
  · intro g x y h
    simp only [trace,Prod.mk.injEq] at h
    obtain ⟨e,d,k⟩ := h
    rw [← e] at d k
    rw [← d] at k
    exact g _ _ x y rfl e.symm rfl d.symm k

def Next (r : Net) (a : V) (i : Bool) (b : V) := ∀ j, ∃ c, Final r a i b j c
instance (r : Net) (a : V) (i : Bool) (b : V) :
    Decidable (Next r a i b) := by unfold Next;infer_instance

def second (w i : Bool) : V := if i then 6 else if w then 2 else 3
theorem roots : ∀ w a, (∀ i, ∃ b, Next (net w) a i b) → a = 0 := by decide +kernel
theorem branches : ∀ w i b, Next (net w) 0 i b → b = second w i := by decide +kernel
theorem forced (w : Bool) (a : V) (b : Bool → V) (c : Bool → Bool → V)
    (ok : Rec (trace (net w) a b c) id) :
    a = 0 ∧ b = second w := by
  have f := (trace_iff _ _ _ _).mp ok
  have e := roots w a fun i => ⟨b i,fun j => ⟨c i j,f i j⟩⟩
  subst a
  exact ⟨rfl,funext fun i => branches w i _ (fun j => ⟨c i j,f i j⟩)⟩

def lastOK (w i j : Bool) (k : V) : Prop :=
  if i then
    if j then (if w then k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 7 else k = 4 ∨ k = 7)
    else (if w then k = 5 else k = 1 ∨ k = 5)
  else k = (if j then (if w then 3 else 4) else (if w then 4 else 2))
instance (w i j : Bool) (k : V) : Decidable (lastOK w i j k) := by
  unfold lastOK; infer_instance
theorem last_list : ∀ w i j k,
    Final (net w) 0 i (second w i) j k ↔ lastOK w i j k := by decide +kernel
theorem complete (w : Bool) (a : V) (b : Bool → V) (c : Bool → Bool → V) :
    Rec (trace (net w) a b c) id ↔
      a = 0 ∧ b = second w ∧ ∀ i j, lastOK w i j (c i j) := by
  constructor
  · intro h
    obtain ⟨rfl,rfl⟩ := forced _ _ _ _ h
    exact ⟨rfl,rfl,fun i j => (last_list _ _ _ _).mp ((trace_iff _ _ _ _).mp h i j)⟩
  · rintro ⟨rfl,rfl,h⟩
    exact (trace_iff _ _ _ _).mpr fun i j => (last_list _ _ _ _).mpr (h i j)

def third (w i j : Bool) : V :=
  if i then (if j then 7 else 5)
  else if j then (if w then 3 else 4) else (if w then 4 else 2)
theorem achieve (w : Bool) : Rec (trace (net w) 0 (second w) (third w)) id :=
  (complete _ _ _ _).mpr ⟨rfl,rfl,by cases w <;> decide +kernel⟩

theorem recover_row {Y : Type} (w : Bool) (read : V → Y) :
    Rec read (net w) ↔ Rec read id := by
  rw [fibre,fibre]
  constructor
  · exact fun h x y e => extensional w _ _ (congrFun (h x y e))
  · exact fun h x y e => congrArg (net w) (h x y e)

theorem no_two (w : Bool) (a : V) (b : Bool → V) :
    ¬ Rec (fun x => (net w x a,net w x (b (net w x a)))) id := by
  intro h
  have t : Rec (trace (net w) a b (fun _ _ => 0)) id := by
    rw [fibre] at h ⊢
    intro x y g
    simp only [trace,Prod.mk.injEq] at g
    exact h x y (Prod.ext g.1 g.2.1)
  have z := ((complete _ _ _ _).mp t).2.2 false false
  revert z
  cases w <;> decide +kernel

def fixed (a : V) (b : Bool → V) (c : Bool → Bool → V) (w : Bool) :=
  trace (net w) a b c
theorem no_common_tree (a : V) (b : Bool → V) (c : Bool → Bool → V) :
    ¬ ∀ w, Rec (fixed a b c w) id := by
  intro h
  have e := (forced false _ _ _ (h false)).2.symm.trans (forced true _ _ _ (h true)).2
  exact (by decide : second false false ≠ second true false) (congrFun e false)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms fibre
#print axioms simple
#print axioms same_order
#print axioms extensional
#print axioms diagram_rigid
#print axioms cases8
#print axioms sparse_of_order
#print axioms inverse
#print axioms trace_iff
#print axioms roots
#print axioms branches
#print axioms forced
#print axioms last_list
#print axioms complete
#print axioms achieve
#print axioms recover_row
#print axioms no_two
#print axioms no_common_tree
end Access
