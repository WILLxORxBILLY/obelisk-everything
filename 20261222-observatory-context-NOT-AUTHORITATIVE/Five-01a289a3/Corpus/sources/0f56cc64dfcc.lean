import FirstContact
namespace Direction
variable {X : Type} (P : X → Prop)
def safe (g : X → X) := ∀ x, P x → P (g x)
def writes (g : X → X) := ∃ x, ¬P x ∧ P (g x)
def arrow (g : X → X) := safe P g ∧ writes P g
def resets (j : X → X) (x : X) := P x ∧ ¬P (j x)
lemma powers {g : X → X} (h : safe P g) (n : ℕ) : safe P (g^[n]) := by
  induction n with
  | zero => exact fun _ p => p
  | succ n ih =>
    intro x e
    rw [Function.iterate_succ_apply'];exact h _ (ih x e)
lemma free (g : X → X) (bij : Function.Bijective g) (y : X)
    (np : ∀ n : ℕ, 0 < n → g^[n] y ≠ y) :
    Function.Injective (fun n : ℕ => g^[n] y) := by
  have e (i k : ℕ) (a : i < k) : g^[i] y ≠ g^[k] y := by
    intro h
    apply np (k-i) (by omega)
    apply bij.1.iterate i
    rw [← Function.iterate_add_apply,show i+(k-i)=k by omega,h]
  intro i k h
  exact le_antisymm (le_of_not_gt (fun a => e k i a h.symm))
    (le_of_not_gt (fun a => e i k a h))
-- The obstruction is uniform over every reversor, including both atomic pairings.
theorem infinity (g J : X → X) (bij : Function.Bijective g)
    (inv : Function.Involutive J) (mirror : ∀ x, g (J (g x)) = J x)
    (a : arrow P g) :
    ∃ y, Function.Injective (fun n : ℕ => g^[n] y) ∧
      ∀ n : ℕ, resets P J (g^[n] y) := by
  obtain ⟨h,x,old,new⟩ := a
  have flip (n : ℕ) (u : X) : g^[n] (J (g^[n] u)) = J u := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply',mirror,ih]
  have used (n : ℕ) (pos : 0 < n) : P (g^[n] x) := by
    cases n with
    | zero => omega
    | succ i => rw [Function.iterate_succ_apply];exact powers P h i _ new
  have once (n : ℕ) (pos : 0 < n) : g^[n] x ≠ x := fun e => old (e ▸ used n pos)
  by_cases v : P (J x)
  · refine ⟨J x,free g bij _ ?_,?_⟩
    · intro n hn r
      have k := flip n (J x)
      rw [r,inv] at k;exact once n hn k
    · intro n
      refine ⟨powers P h n _ v,?_⟩
      intro b
      have q := powers P h n _ b
      rw [flip,inv] at q;exact old q
  · refine ⟨g x,free g bij _ ?_,?_⟩
    · intro n hn r
      apply once n hn
      apply bij.1
      rw [← Function.iterate_succ_apply' (f:=g),Function.iterate_succ_apply,r]
    · intro n
      rw [← Function.iterate_succ_apply]
      refine ⟨used _ (by omega),?_⟩
      intro b
      have q := powers P h (n+1) _ b
      rw [flip] at q;exact v q
theorem pairings (F : Bool → X → X) (h : Return.involutions F)
    (a : arrow P (Encounter.turn F)) (b : Bool) :
    ∃ y, Function.Injective (fun n : ℕ => (Encounter.turn F)^[n] y) ∧
      ∀ n, resets P (F b) ((Encounter.turn F)^[n] y) :=
  infinity P _ _ (Encounter.bijective F h) (h b) (fun x => Encounter.reflect F h x b) a
-- No reset as a consequence of robustness against a declared set of continuations.
variable (A : (X → X) → Prop)
def core (x : X) := ∀ f, A f → P (f x)
theorem invariant (close : ∀ f g, A f → A g → A (f ∘ g)) (u : X → X) (h : A u) :
    safe (core P A) u :=
  fun _ a f b => a _ (close f u b h)
theorem largest (has : A id) (Q : X → Prop) (contained : ∀ x, Q x → P x)
    (keep : ∀ f, A f → safe Q f) :
    (∀ x, Q x → core P A x) ∧ (∀ x, core P A x → P x) :=
  ⟨fun x a f b => contained _ (keep f b x a),fun _ a => a id has⟩
theorem asymmetric (close : ∀ f g, A f → A g → A (f ∘ g)) (has : A id)
    (f : X → X) (_hf : A f) (x : X) :
    (∃ Q, (∀ g, A g → safe Q g) ∧ ¬Q x ∧ Q (f x)) ↔
      ¬∃ g, A g ∧ g (f x) = x := by
  constructor
  · rintro ⟨Q,h,b,c⟩ ⟨g,a,e⟩
    exact b (e ▸ h g a _ c)
  · intro ne
    let Q (z : X) := ∃ g, A g ∧ g (f x) = z
    refine ⟨Q,?_,ne,⟨id,has,rfl⟩⟩
    rintro g a z ⟨k,b,rfl⟩
    exact ⟨g ∘ k,close _ _ a b,rfl⟩
