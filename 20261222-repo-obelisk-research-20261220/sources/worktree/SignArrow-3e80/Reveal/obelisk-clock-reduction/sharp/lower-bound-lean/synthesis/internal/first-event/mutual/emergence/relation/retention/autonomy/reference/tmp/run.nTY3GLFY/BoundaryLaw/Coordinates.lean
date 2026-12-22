namespace Coordinates
open Obelisk.One Forcing.Progression
noncomputable section
-- Transfer and name adapted from the frozen forcing/axiom/Unbounded.lean.
variable {P Q : Type}

def transfer (E : Q ≃ P) (H : Op P) : Op Q :=
  fun a b x => E.symm (s H (E a) (E b) (E x))

theorem transfer_s (E : Q ≃ P) (H : Op P) (a b x) :
    E (s (transfer E H) a b x) = s H (E a) (E b) (E x) := by
  by_cases d : a = b
  · simp [d]
  rw [s,ite_eq_right d]
  exact E.apply_symm_apply _

def conjugated (E : Q ≃ P) (f : Q → Q) (u : P) := E (f (E.symm u))

@[simp] theorem at_image (E : Q ≃ P) (f : Q → Q) (u : Q) :
    conjugated E f (E u) = E (f u) := by simp [conjugated]

theorem transfer_law (E : Q ≃ P) {H : Op P} (h : Law H) : Law (transfer E H) := by
  have pair {a b : Q} {f} (k : atPair (transfer E H) a b f) :
      atPair H (E a) (E b) (conjugated E f) := by
    rcases k with rfl | rfl
    · left; funext x; simp [conjugated,transfer_s]
    · right; funext x; simp [conjugated,transfer_s]
  intro a b c ab ac f g hf hg p q hp hq x y z
  have read {w} (k : sample (transfer E H) a b f g w) :
      sample H (E a) (E b) (conjugated E f) (conjugated E g) (E w) := by
    rcases k with rfl | ⟨wa,t,ta,tb,rfl⟩
    · exact .inl rfl
    · exact .inr ⟨E.injective.ne wa,E t,E.injective.ne ta,E.injective.ne tb,
        by simp only [at_image,transfer_s]⟩
  have l : E (pull (transfer E H) a b p z) = pull H (E a) (E b) (E p) (E z) := by
    by_cases e : p = b <;> simp [pull,e,transfer_s]
  have r : E (push (transfer E H) a b q z) = push H (E a) (E b) (E q) (E z) := by
    by_cases e : q = b <;> simp [push,e,transfer_s]
  have v := h _ _ _ (E.injective.ne ab) (E.injective.ne ac) _ _
    (pair hf) (pair hg) _ _ (read hp) (read hq) (E x) (E y) (E z)
  rw [← l,← r,at_image,← transfer_s,at_image,at_image,at_image,← transfer_s] at v
  simpa only [E.injective.eq_iff] using v

/-- Name one arbitrary port by none. No enlargement of the carrier. -/
def name (a : P) : Option {x : P // x ≠ a} ≃ P := by
  classical
  refine ⟨fun x => match x with | none => a | some y => y.val,
    fun x => if h : x = a then none else some ⟨x,h⟩, ?_,?_⟩
  · rintro (_|⟨x,h⟩)
    · simp
    · simp [h]
  · intro x
    by_cases e : x = a <;> simp [e]

-- The increment is one finite word of the raw ternary exchange table.
def step (H : Op P) (a b c x : P) := s H a (s H b c a) (s H a b x)
def seq (H : Op P) (a b c : P) (n : ℕ) := (step H a b c)^[n] b
theorem covariant {H : Op P} (h : Axiom H) (u v a b c : P) (n : ℕ) :
    seq H (s H u v a) (s H u v b) (s H u v c) n = s H u v (seq H a b c n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih]
    simp only [step,((axiom_iff H).mp h).carry u v]

theorem transport (E : Q ≃ P) (H : Op P) (a b c : Q) (n : ℕ) :
    E (seq (transfer E H) a b c n) = seq H (E a) (E b) (E c) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    simp only [step,transfer_s,ih]

theorem expand {A : Type} [Zero A] {J : Op (Option A)} (k : Law J) {e : A}
    (he : e ≠ 0) (n : ℕ) :
    seq J none (some 0) (some e) n = some (N (k.exchange (room he)).T n e) := by
  let L := k.exchange (room he)
  have center : s J (some 0) (some e) none = some (L.mid e) := by
    apply L.reciprocal (show none ≠ some (L.mid e) by simp)
      (show some (0:A) ≠ some e from fun q => he (Option.some.inj q.symm))
    rw [L.point,L.mid_spec]
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold seq at ih ⊢
    rw [Function.iterate_succ_apply',ih,step,center]
    change L.U e (some (N L.T n e)) = some (N L.T (n+1) e)
    rw [L.up,Forcing.Progression.succ (T:=L.T)]

variable {H : Op P} {a b c : P}
theorem infinite (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Function.Injective (seq H a b c) ∧ seq H a b c 1 = c ∧ ∀ n, seq H a b c n ≠ a := by
  let A := {x : P // x ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let e : A := ⟨c,ac.symm⟩
  have ne : e ≠ 0 := fun j => bc (congrArg Subtype.val j.symm)
  let k := transfer_law (name a) ((axiom_iff H).mp h)
  let L := k.exchange (room ne)
  have f (n : ℕ) : seq H a b c n = (N L.T n e).val := by
    have r := transport (name a) H none (some (0:A)) (some e) n
    rw [expand k ne] at r
    exact r.symm
  refine ⟨fun i j t => ?_,?_,fun n => ?_⟩
  · rw [f,f] at t
    exact index_injective L.generated e (k.free e ne) (Subtype.ext t)
  · rw [f,Forcing.Progression.one L.generated]
  · rw [f];exact (N L.T n e).property

def far (H : Op P) (a b c : P) (n : ℕ) := seq H a b c (n+2)
def four (a b c d : P) := a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ a ≠ d ∧ b ≠ d ∧ c ≠ d
theorem disjoint (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (n : ℕ) :
    four a b c (far H a b c n) := by
  obtain ⟨j,u,v⟩ := infinite h ab ac bc
  refine ⟨ab,ac,bc,(v _).symm,?_,?_⟩
  · exact j.ne (show 0 ≠ n+2 by omega)
  · intro t;have q : 1=n+2 := j (u.trans t);omega

theorem farInjective (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Function.Injective (far H a b c) := by
  intro i j e
  have g : i+2 = j+2 := (infinite h ab ac bc).1 e
  omega

end
end Coordinates
