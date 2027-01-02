import FirstEvent
namespace Collapse
open Sensor Cost
variable {n : ℕ}
abbrev State (n : ℕ) := Input n ⊕ Bool
def output : State n → S
  | .inl _ => none
  | .inr b => some b
def tick : State n → State n
  | .inl none => .inl none
  | .inl (some (b,k)) => if k.val = 0 then .inr b else .inl (some (b,⟨k.val-1,by omega⟩))
  | .inr b => .inr b
def forecast (s : State n) (i : ℕ) : S :=
  match s with
  | .inl p => display p i
  | .inr b => some b
lemma step (s : State n) (i : ℕ) : forecast (tick s) i = forecast s (i+1) := by
  rcases s with (_|⟨b,k⟩)|b
  · rfl
  · by_cases e : k.val=0
    · simp [tick,forecast,display,e]
    · simp [tick,e,forecast,display,show (k.val-1 < i) ↔ k.val < i+1 by omega]
  · rfl
theorem every (s : State n) (i : ℕ) : output (tick^[i] s) = forecast s i := by
  induction i generalizing s with
  | zero => rcases s with (_|⟨b,k⟩)|b <;> simp [output,forecast,display]
  | succ i ih => rw [Function.iterate_succ_apply,ih,step]
def behavior (s : State n) (i : Fin (n+2)) := future (forecast s i.val)
theorem distinguish : Function.Injective (behavior (n:=n)) := by
  intro s t e
  have eq (i : ℕ) (h : i ≤ n+1) : forecast s i = forecast t i := by
    by_contra ne
    obtain ⟨b,a⟩ := probes _ _ ne
    exact a (congrFun (congrFun e ⟨i,by omega⟩) [b,!b])
  have o : output s = output t := (every s 0).trans ((eq 0 (by omega)).trans (every t 0).symm)
  rcases s with p|b <;> rcases t with q|c
  · by_contra ne
    obtain ⟨i,h,a⟩ := separate p q (fun f => ne (by rw [f]))
    exact a (eq i h)
  · contradiction
  · contradiction
  · exact congrArg Sum.inr (Option.some.inj o)
theorem repair {Y : Type} (tag : State n → Y) :
    Return.solve (fun s => (output s,tag s)) behavior ↔
      Function.Injective (fun s => (output s,tag s)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => distinguish (h _ _ e),fun h _ _ e => congrArg _ (h e)⟩
structure Simulates (n : ℕ) {Y : Type} (T : Y → Y) (x : Input n → Y)
    (ask : Y → List Bool → Bool) : Prop where
  correct : ∀ p i, i ≤ n+1 → ask (T^[i] (x p)) = future (display p i)
theorem lower {Y : Type} [Fintype Y] {T : Y → Y} {x : Input n → Y}
    {ask : Y → List Bool → Bool} (h : Simulates n T x ask) :
    2*(n+1)+3 ≤ Fintype.card Y := by
  let u : State n → Y := Sum.elim x (fun b => T (x (fast b)))
  have idle (p : Input n) : ask (x p) = future none := by
    have a := h.correct p 0 (by omega)
    cases p <;> simpa [display] using a
  have post (b : Bool) : ask (T (x (fast b))) = future (some b) := by
    simpa [fast,display] using h.correct (fast b) 1 (by omega)
  have sep (s t : S) (e : future s = future t) : s = t := by
    by_contra ne
    obtain ⟨a,k⟩ := probes _ _ ne
    exact k (congrFun e [a,!a])
  have inj : Function.Injective u := by
    rintro (p|b) (q|c) e
    · apply distinguish;funext i
      change x p = x q at e
      change future (display p i.val) = future (display q i.val)
      rw [← h.correct p i.val (by omega),← h.correct q i.val (by omega),e]
    · have j := sep _ _ ((idle p).symm.trans ((congrArg ask e).trans (post c)))
      contradiction
    · have j := sep _ _ ((post b).symm.trans ((congrArg ask e).trans (idle q)))
      contradiction
    · have j := sep _ _ ((post b).symm.trans ((congrArg ask e).trans (post c)))
      rw [Option.some.inj j]
  have k := Fintype.card_le_of_injective u inj
  simp [State,Input,Arm] at k
  omega
theorem sharp (n : ℕ) :
    Simulates n tick (Sum.inl : Input n → State n) (fun s => future (output s)) ∧
      Fintype.card (State n) = 2*(n+1)+3 ∧ ¬ Function.Injective (tick (n:=n)) := by
  refine ⟨⟨?_⟩,by simp [State,Input,Arm],?_⟩
  · intro p i _;rw [every];rfl
  · intro h
    have g := h (show tick (n:=n) (.inl (fast false)) = tick (.inr false) by simp [tick,fast])
    contradiction
-- audit lines
#print axioms step
#print axioms every
#print axioms distinguish
#print axioms repair
#print axioms lower
#print axioms sharp
