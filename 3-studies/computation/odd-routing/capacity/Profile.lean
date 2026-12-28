import Assembly
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
set_option maxHeartbeats 5000000
variable {I : Type} {k : Law} {side : I → Bool}

def Live (side : I → Bool) (s : Board I) :=
  ∃ i j, Opp side i j ∧ (s i).1 ≠ 0 ∧ (s j).1 ≠ 0
def Mono (s : Board I) (a : V) := ∀ i, (s i).1 = 0 ∨ (s i).1 = a
def Allowed (s : Board I) (v : V) := v ≠ 0 ∧ ∀ a, Mono s a → v = a
def Same (side : I → Bool) (s t : Board I) :=
  Live side t ∧ ∀ a, Mono t a → Mono s a

-- A batch uses one old snapshot. No op or one productive mixed write per target.
def Batch (k : Law) (side : I → Bool) (s t : Board I) :=
  ∀ d, t d = s d ∨ ∃ i j, Opp side i j ∧ d ≠ i ∧ d ≠ j ∧
    cmd s i j ≠ 0 ∧ t d = k.add (s d) (cmd s i j)
inductive History (k : Law) (side : I → Bool) : Board I → Board I → Prop where
 | stay (s) : History k side s s
 | more {s t u} : History k side s t → Batch k side t u → History k side s u

theorem validValue {s : Board I} {i j : I} (h : cmd s i j ≠ 0) : Allowed s (cmd s i j) := by
  refine ⟨h,?_⟩
  intro a m
  have g : ∀ x y z : V, F x y ≠ 0 → (x = 0 ∨ x = z) → (y = 0 ∨ y = z) → F x y = z := by decide
  exact g _ _ _ h (m i) (m j)

theorem staysMono {s t : Board I} (b : Batch k side s t) {a : V} (h : Mono s a) : Mono t a := by
  intro d
  rcases b d with eq|⟨i,j,_,_,_,ok,eq⟩
  · rw [eq];exact h d
  · rw [eq,k.showAdd,(validValue ok).2 _ h]
    exact (by decide : ∀ x y : V, (x = 0 ∨ x = y) → xor x y = 0 ∨ xor x y = y) _ _ (h d)

theorem freeze {s t : Board I} (b : Batch k side s t) (off : ¬ Live side s) : t = s := by
  funext d
  rcases b d with eq|⟨i,j,o,_,_,ok,_⟩
  · exact eq
  · have z := (by decide : ∀ x y : V, F x y ≠ 0 → x ≠ 0 ∧ y ≠ 0) (s i).1 (s j).1 ok
    exact (off ⟨i,j,o,z⟩).elim

theorem forward {s t : Board I} (h : History k side s t) :
    (Live side t → Live side s) ∧ (∀ a, Mono s a → Mono t a) ∧ Compatible k (Allowed s) s t := by
  induction h with
  | stay => exact ⟨id,fun _ h => h,fun _ => .stay _⟩
  | @more t u _ b ih =>
    refine ⟨fun lt => ih.1 ?_,fun a ha => staysMono b (ih.2.1 a ha),?_⟩
    · apply Classical.byContradiction
      intro n
      rw [freeze b n] at lt
      exact n lt
    · intro d
      rcases b d with eq|⟨i,j,_,_,_,ok,eq⟩
      · rw [eq]; exact ih.2.2 d
      · rw [eq]
        exact .seq (ih.2.2 d) (.write _ _ ⟨ok,fun a m => (validValue ok).2 a (ih.2.1 a m)⟩)

theorem inside (s : Board I) : Inside (Allowed s) s := by
  intro i
  by_cases e : (s i).1 = 0
  · exact .inl e
  · exact .inr ⟨e,fun a h => (h i).resolve_left e⟩
theorem closed (s : Board I) : Closed (Allowed s) := by
  intro x y a b ne
  refine ⟨(by decide : ∀ i j : V, i ≠ j → xor i j ≠ 0) x y ne,?_⟩
  intro z m
  rcases a with rfl|a
  · rw [b.2 z m];exact (by decide : ∀ j : V, xor 0 j = j) _
  · exact (ne ((a.2 z m).trans (b.2 z m).symm)).elim

-- Any live board admits an opposite pair spanning all labels still possible.
theorem span {s : Board I} (live : Live side s) : Has side (Allowed s) s := by
  have distinct (i j : I) (o : Opp side i j) (a : (s i).1 ≠ 0) (b : (s j).1 ≠ 0)
      (diff : (s i).1 ≠ (s j).1) : Has side (Allowed s) s := by
    refine ⟨i,j,o,a,b,fun v hv => ?_⟩
    exact (by decide : ∀ x y z : V, x ≠ 0 → y ≠ 0 → x ≠ y → z ≠ 0 →
      z = x ∨ z = y ∨ z = F x y) _ _ _ a b diff hv.1
  obtain ⟨i,j,o,a,b⟩ := live
  by_cases m : Mono s (s i).1
  · exact ⟨i,j,o,a,b,fun v hv => .inl (hv.2 _ m)⟩
  by_cases eq : (s i).1 = (s j).1
  · unfold Mono at m
    obtain ⟨d,h⟩ := Classical.not_forall.mp m
    have hd := not_or.mp h
    by_cases u : side d = side i
    · exact distinct d j (by unfold Opp; rw [u];exact o) hd.1 b
        (fun q => hd.2 (q.trans eq.symm))
    · exact distinct d i u hd.1 a hd.2
  · exact distinct i j o a b eq

theorem available {s t : Board I} (h : Same side s t) : Has side (Allowed s) t := by
  obtain ⟨i,j,o,a,b,f⟩ := span h.1
  exact ⟨i,j,o,a,b,fun v ok => f v ⟨ok.1,fun c m => ok.2 c (h.2 c m)⟩⟩

variable [DecidableEq I]
theorem serialFacts {s t : Board I} (h : Walk k side s t) :
    (Live side t → Live side s) ∧ ∀ a, Mono s a → Mono t a := by
  induction h with
  | stay => exact ⟨id,fun _ m => m⟩
  | join _ _ a b => exact ⟨fun l => a.1 (b.1 l),fun v m => b.2 _ (a.2 v m)⟩
  | fire s i j d o _ _ =>
    have change (l : I) : (add k s d (cmd s i j) l).1 =
        if l = d then xor (s l).1 (cmd s i j) else (s l).1 := by
      by_cases e : l = d <;> simp [add,e,k.showAdd]
    constructor
    · intro hl
      by_cases z : cmd s i j = 0
      · have keep (l : I) : (add k s d (cmd s i j) l).1 = (s l).1 := by
          rw [change,z];simp [(by decide : ∀ x : V, xor x 0 = x)]
        obtain ⟨l,r,g,x,y⟩ := hl
        rw [keep] at x y
        exact ⟨l,r,g,x,y⟩
      · exact ⟨i,j,o,(by decide : ∀ x y : V, F x y ≠ 0 → x ≠ 0 ∧ y ≠ 0) _ _ z⟩
    · intro c m l
      rw [change]
      split
      · exact (by decide +kernel : ∀ a b c d : V, (a = 0 ∨ a = c) → (b = 0 ∨ b = c) →
          (d = 0 ∨ d = c) → xor d (F a b) = 0 ∨ xor d (F a b) = c)
          _ _ _ _ (m i) (m j) (m l)
      · exact m l

-- The complete criterion. The inverse is a finite legal word on the
-- actual registers. No clean or additional workspace is assumed.
theorem exactReturn (small : Small I) (room : Room side)
    {s t : Board I} (live : Live side s) (h : History k side s t) :
    Walk k side t s ↔ Same side s t := by
  constructor
  · intro w; exact ⟨(serialFacts w).1 live,(serialFacts w).2⟩
  · intro q
    exact reverse (assemble small room (closed s) (inside s) (span live) (available q) (forward h).2.2)

theorem singleBatch (small : Small I) (room : Room side)
    {s t : Board I} (live : Live side s) (h : Batch k side s t) :
    Walk k side t s ↔ Same side s t :=
  exactReturn small room live (.more (.stay _) h)
