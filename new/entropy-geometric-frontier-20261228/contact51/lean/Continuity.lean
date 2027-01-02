import Mathlib.Tactic

/- Statements about supplied observation and transition systems.
   A state may include a complete physical history. Neither a firing law
   nor a bound on reachable physical states is inferred from an expression. -/
namespace Continuity51

section Contact
variable {S T A O D I M : Type*}

/-- The state contains the last observable outcome, including any reply,
    refusal, path address and clock that the experiment actually exposes. -/
structure Port (X A O D : Type*) where
  see : X → O
  advance : X → A → D → X

/-- Arbitrary adaptive deterministic selection on the full received history,
    newest observation first. d is an external disturbance path. -/
def trial (P : Port S A O D) (choose : List O → A) (d : ℕ → D) (x : S) :
    ℕ → S × List O
  | 0 => (x, [P.see x])
  | n+1 =>
    let t := trial P choose d x n
    let y := P.advance t.1 (choose t.2) (d n)
    (y, P.see y :: t.2)

/-- A coupled execution suffices to obstruct a guarantee over both worlds. -/
theorem sameTrace (P : Port S A O D) (Q : Port T A O D)
    (R : S → T → Prop) (read : ∀ x y, R x y → P.see x = Q.see y)
    (move : ∀ x y a e, R x y → R (P.advance x a e) (Q.advance y a e))
    (choose : List O → A) (d : ℕ → D) (s : S) (t : T) (start : R s t) (n : ℕ) :
    R (trial P choose d s n).1 (trial Q choose d t n).1 ∧
      (trial P choose d s n).2 = (trial Q choose d t n).2 := by
  induction n with
  | zero => exact ⟨start, congrArg (fun z => [z]) (read s t start)⟩
  | succ n ih =>
    dsimp only [trial]
    rw [ih.2]
    have h := move _ _ (choose (trial Q choose d t n).2) (d n) ih.1
    exact ⟨h, congrArg (fun z => z :: (trial Q choose d t n).2) (read _ _ h)⟩

/-- A hidden occurrence index is allowed to evolve; it has no edge into
    public observations or value evolution in this countermodel. -/
def fibre (P : Port S A O D) (f : S → I → A → D → I) : Port (S × I) A O D where
  see x := P.see x.1
  advance x a e := (P.advance x.1 a e, f x.1 x.2 a e)

theorem fibreTrace (P : Port S A O D) (f : S → I → A → D → I)
    (choose : List O → A) (d : ℕ → D) (x : S) (i j : I) :
    (fun n => (trial (fibre P f) choose d (x,i) n).2) =
    (fun n => (trial (fibre P f) choose d (x,j) n).2) := by
  funext n
  have h := sameTrace (fibre P f) (fibre P f) (fun u v => u.1 = v.1)
    (by intro u v h; exact congrArg P.see h)
    (by intro u v a e h; exact congrArg (fun z => P.advance z a e) h)
    choose d (x,i) (x,j) rfl n
  exact h.2

theorem noOrigin (P : Port S A O D) (f : S → I → A → D → I)
    (choose : List O → A) (d : ℕ → D) (x : S) (i j : I)
    (goal : I → Bool) (diff : goal i ≠ goal j) :
    ¬ ∃ read : (ℕ → List O) → Bool, ∀ k,
      read (fun n => (trial (fibre P f) choose d (x,k) n).2) = goal k := by
  rintro ⟨read, h⟩
  apply diff
  rw [← h i, ← h j, fibreTrace P f choose d x i j]

/-- A helper that recovers all hidden histories from this transcript must
    itself separate them, even if it also knows the full public future. -/
theorem receiptInjection (P : Port S A O D) (f : S → I → A → D → I)
    (choose : List O → A) (d : ℕ → D) (x : S) (save : I → M)
    (read : (ℕ → List O) → M → I)
    (ok : ∀ i, read (fun n => (trial (fibre P f) choose d (x,i) n).2) (save i) = i) :
    Function.Injective save := by
  intro i j h
  exact (ok i).symm.trans ((congrArg₂ read (fibreTrace P f choose d x i j) h).trans (ok j))

theorem binaryBudget [Fintype M] (n : ℕ) (save : (Fin n → Bool) → M)
    (hinj : Function.Injective save) : 2^n ≤ Fintype.card M := by
  simpa using Fintype.card_le_of_injective save hinj

end Contact

section Progress
open Relation
variable {S : Type*}

/-- All states considered here are reachable cuts, including any private
    controller memory. A length-zero path does not form a bad cycle. -/
def LoopFree (R : S → S → Prop) : Prop := ∀ x, ¬ TransGen R x x

def Avoids (R : S → S → Prop) (path : ℕ → S) : Prop :=
  ∀ n, R (path n) (path (n+1))

theorem loopRun (R : S → S → Prop) (a : S) (cycle : TransGen R a a) :
    ∃ p : ℕ → S, p 0 = a ∧ Avoids R p := by
  let U := {x : S // ReflTransGen R x a}
  have move : ∀ u : U, ∃ v : U, R u.val v.val := by
    intro u
    have h : TransGen R u.val a := TransGen.trans_right u.property cycle
    obtain ⟨b, hab, hba⟩ := TransGen.head'_iff.mp h
    exact ⟨⟨b, hba⟩, hab⟩
  choose next hnext using move
  let init : U := ⟨a, ReflTransGen.refl⟩
  refine ⟨fun n => (next^[n] init).val, rfl, ?_⟩
  intro n
  simp only [Function.iterate_succ_apply']
  exact hnext _

theorem loopRank [Fintype S] (R : S → S → Prop) (h : LoopFree R) :
    ∃ r : S → ℕ, (∀ x, r x < Fintype.card S) ∧ ∀ x y, R x y → r y < r x := by
  classical
  let cone (x : S) := Finset.univ.filter (TransGen R x)
  have mem (x y : S) : y ∈ cone x ↔ TransGen R x y := by simp [cone]
  refine ⟨fun x => (cone x).card, ?_, ?_⟩
  · intro x
    have g : cone x ⊂ Finset.univ := by
      refine ⟨Finset.subset_univ _, ?_⟩
      intro sub
      exact h x ((mem x x).mp (sub (Finset.mem_univ x)))
    simpa using Finset.card_lt_card g
  · intro x y xy
    apply Finset.card_lt_card
    constructor
    · intro z hz
      exact (mem x z).mpr (TransGen.head xy ((mem y z).mp hz))
    · intro sub
      exact h y ((mem y y).mp (sub ((mem x y).mpr (TransGen.single xy))))

theorem rankLimit (R : S → S → Prop) (r : S → ℕ)
    (drop : ∀ x y, R x y → r y < r x)
    (p : ℕ → S) (k : ℕ) (bad : ∀ i < k, R (p i) (p (i+1))) :
    r (p k) + k ≤ r (p 0) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := ih (fun i hi => bad i (by omega))
    have h' := drop _ _ (bad k (by omega))
    omega

theorem longPathLoop [Fintype S] (R : S → S → Prop) (p : ℕ → S)
    (bad : ∀ i < Fintype.card S, R (p i) (p (i+1))) :
    ∃ a, TransGen R a a := by
  by_contra! h
  obtain ⟨r, b, d⟩ := loopRank R h
  have hl := rankLimit R r d p _ bad
  have hu := b (p 0)
  omega

theorem noPathIff [Fintype S] (R : S → S → Prop) :
    (¬ ∃ p, Avoids R p) ↔ LoopFree R := by
  constructor
  · intro no x cyc
    obtain ⟨p, _, hp⟩ := loopRun R x cyc
    exact no ⟨p, hp⟩
  · rintro h ⟨p, hp⟩
    obtain ⟨a, ha⟩ := longPathLoop R p (fun i _ => hp i)
    exact h a ha

/-- True labels represent genuine completed service, not mere public assent.
    Seriality is a supplied exclusion of dead ends. An execution can also
    be suspended at a cut if there is no maximal-execution requirement. -/
def Ready (E : S → Bool → S → Prop) : Prop := ∀ x, ∃ b y, E x b y

def FairFree (E : S → Bool → S → Prop) : Prop :=
  Ready E ∧ ∀ (p : ℕ → S) (b : ℕ → Bool), (∀ i, E (p i) (b i) (p (i+1))) →
     ∀ n, ∃ i, n ≤ i ∧ b i = true

theorem progressIff [Fintype S] (E : S → Bool → S → Prop) :
    FairFree E ↔ Ready E ∧ LoopFree (fun x y => E x false y) := by
  constructor
  · rintro ⟨total, h⟩
    refine ⟨total, fun x cyc => ?_⟩
    obtain ⟨p, _, hp⟩ := loopRun _ x cyc
    obtain ⟨i, _, hi⟩ := h p (fun _ => false) hp 0
    contradiction
  · rintro ⟨total, h⟩
    refine ⟨total, fun p b steps n => ?_⟩
    by_contra! no
    apply (noPathIff _).mpr h
    refine ⟨fun i => p (n+i), ?_⟩
    intro i
    have hi := steps (n+i)
    have hb : b (n+i) = false := by
      have hn := no (n+i) (by omega)
      simpa using hn
    rw [hb] at hi
    exact hi

theorem forcedWindow [Fintype S] (E : S → Bool → S → Prop) (h : FairFree E)
    (p : ℕ → S) (b : ℕ → Bool) (steps : ∀ i, E (p i) (b i) (p (i+1))) (n : ℕ) :
    ∃ i, n ≤ i ∧ i < n + Fintype.card S ∧ b i = true := by
  by_contra! no
  obtain ⟨x, hx⟩ := longPathLoop (fun u v => E u false v) (fun i => p (n+i)) (by
    intro i hi
    have s := steps (n+i)
    have hn := no (n+i) (by omega) (by omega)
    have hb : b (n+i) = false := by simpa using hn
    rw [hb] at s
    exact s)
  exact ((progressIff E).mp h).2 x hx

theorem waitDefeats (E : S → Bool → S → Prop) (x : S) (stall : E x false x) :
    ¬ FairFree E := by
  intro h
  obtain ⟨i, _, he⟩ := h.2 (fun _ => x) (fun _ => false) (fun _ => stall) 0
  contradiction

end Progress
end Continuity51
#print axioms Continuity51.sameTrace
#print axioms Continuity51.fibreTrace
#print axioms Continuity51.noOrigin
#print axioms Continuity51.receiptInjection
#print axioms Continuity51.binaryBudget
#print axioms Continuity51.loopRun
#print axioms Continuity51.loopRank
#print axioms Continuity51.rankLimit
#print axioms Continuity51.longPathLoop
#print axioms Continuity51.noPathIff
#print axioms Continuity51.progressIff
#print axioms Continuity51.forcedWindow
#print axioms Continuity51.waitDefeats
