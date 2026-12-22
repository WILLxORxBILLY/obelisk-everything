namespace Binary
open Alignment RationalPorts
noncomputable section
variable {A B : Set Pt} {n k : ℕ}

structure Family (A B : Set Pt) (n : ℕ) where
  f : Fin n → State A B
  inj : Function.Injective f
  a : Pt
  b : Pt
  diff : a ≠ b
  fst : ∀ i j, image a (f i) = image a (f j)
  snd : ∀ i j, image b (f i) = image b (f j)

theorem existsFamily (l : A.Finite) (r : B.Finite) (s : State A B)
    {a b : Pt} (ab : a ≠ b) (n : ℕ) : Nonempty (Family A B n) := by
  obtain ⟨f,u,v⟩ := abundant l r s ab
  exact ⟨⟨fun i => f i.val,u.comp Fin.val_injective,a,b,ab,
    fun i j => (v i.val).1.trans (v j.val).1.symm,
    fun i j => (v i.val).2.trans (v j.val).2.symm⟩⟩

inductive Plan : ℕ → Type where
  | stop : Plan 0
  | ask {k : ℕ} (x y : Pt) (yes no : Plan k) : Plan (k+1)
def run (v : State A B) : {k : ℕ} → Plan k → List Bool
  | _, .stop => []
  | _, .ask x y yes no => if image x v = y then true :: run v yes else false :: run v no

variable (F : Family A B n)
theorem point {x : Pt} (a : F.a ≠ x) (b : F.b ≠ x) :
    Function.Injective (fun i => image x (F.f i)) :=
  fun i j e => F.inj (determine F.diff a b (F.fst i j) (F.snd i j) e)
theorem needle (x y : Pt) :
    (∀ i, image x (F.f i) = y) ∨
    (∀ i j, image x (F.f i) = y → image x (F.f j) = y → i=j) := by
  by_cases h : ∀ i, image x (F.f i) = y
  · exact Or.inl h
  right;intro i j u v
  by_cases a : F.a = x
  · subst x;exact (h fun k => (F.fst k i).trans u).elim
  by_cases b : F.b = x
  · subst x;exact (h fun k => (F.snd k i).trans u).elim
  exact point F a b (u.trans v.symm)

theorem residual (q : Plan k) :
    ∃ S : Finset (Fin n), S.card ≤ k ∧ ∃ w, ∀ i ∉ S, run (F.f i) q = w := by
  induction q with
  | stop => exact ⟨∅,by simp,[],fun _ _ => rfl⟩
  | @ask k x y yes no ih jh =>
    rcases needle F x y with all|few
    · obtain ⟨S,t,w,p⟩ := ih
      exact ⟨S,by omega,true::w,fun i u => by simp [run,all,p i u]⟩
    obtain ⟨S,t,w,p⟩ := jh
    by_cases k' : ∃ i, image x (F.f i) = y
    · obtain ⟨j,l⟩ := k'
      refine ⟨insert j S,(Finset.card_insert_le _ _).trans (by omega),false::w,?_⟩
      intro i g
      have u : image x (F.f i) ≠ y := fun e => g (by rw [few i j e l];simp)
      have z : i ∉ S := fun r => g (Finset.mem_insert_of_mem r)
      simp [run,u,p _ z]
    · push Not at k'
      exact ⟨S,by omega,false::w, fun i u => by simp [run,k',p i u]⟩

def goal (i : Fin n) := answers (F.f i)
def read {Y : Type} (q : Plan k) (tag : Fin n → Y) (i : Fin n) := (run (F.f i) q,tag i)
theorem lower {Y : Type} [Fintype Y] (q : Plan k) (tag : Fin n → Y)
    (u : Return.solve (read F q tag) (goal F)) : n ≤ k + Fintype.card Y := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u
  obtain ⟨S,t,w,p⟩ := residual F q
  have eq : (Finset.univ \ S).card + S.card = n := by
    simpa using Finset.card_sdiff_add_card_eq_card (Finset.subset_univ S)
  have d : (Finset.univ \ S).card ≤ (Finset.univ : Finset Y).card := by
    apply Finset.card_le_card_of_injOn tag (fun _ _ => Finset.mem_univ _)
    intro a ha b hb e
    exact F.inj (identifies (u a b (Prod.ext ((p a (Finset.mem_sdiff.mp ha).2).trans
      (p b (Finset.mem_sdiff.mp hb).2).symm) e)))
  rw [Finset.card_univ] at d
  omega

def scan (x : Pt) : (j : ℕ) → j ≤ n → Plan j
  | 0, _ => .stop
  | j+1, t => .ask x (image x (F.f ⟨j,t⟩)) (scan x j (by omega)) (scan x j (by omega))
theorem resolves {x : Pt} (a : F.a ≠ x) (b : F.b ≠ x) (t : k ≤ n) (i j : Fin n)
    (e : run (F.f i) (scan F x k t) = run (F.f j) (scan F x k t)) :
    i=j ∨ k ≤ i.val ∧ k ≤ j.val := by
  induction k with
  | zero => exact Or.inr ⟨Nat.zero_le _,Nat.zero_le _⟩
  | succ k ih =>
    have m := point F a b
    simp only [scan,run,show ∀ r l, image x (F.f r) = image x (F.f l) ↔ r=l from
        fun _ _ => m.eq_iff] at e
    split at e <;> split at e
    · left;exact Eq.trans (by assumption) (Eq.symm (by assumption))
    · simp at e
    · simp at e
    · rename_i hi hj
      have di : i.val ≠ k := fun q => hi (Fin.ext q)
      have dj : j.val ≠ k := fun q => hj (Fin.ext q)
      rcases ih (by omega) (List.cons.inj e).2 with h|⟨u,v⟩
      · exact Or.inl h
      · right;constructor <;> omega

theorem exactPrice (pos : 0 < n) (t : k ≤ n) (m : ℕ) :
    (∃ (q : Plan k) (tag : Fin n → Fin m), Return.solve (read F q tag) (goal F)) ↔
      0 < m ∧ n ≤ k+m := by
  constructor
  · rintro ⟨q,tag,e⟩
    have z := (tag ⟨0,pos⟩).isLt
    have j := lower F q tag e
    rw [Fintype.card_fin] at j;omega
  · rintro ⟨p,u⟩
    obtain ⟨x,a,b⟩ := Concrete.roomPt _ _ F.diff
    let tag : Fin n → Fin m := fun i => ⟨i.val-k,by omega⟩
    refine ⟨scan F x k t,tag,?_⟩
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro i j e
    have v : tag i = tag j := (Prod.mk.inj e).2
    have w : i.val-k = j.val-k := congrArg Fin.val v
    apply congrArg (goal F)
    rcases resolves F a b t i j (Prod.mk.inj e).1 with h|⟨l,r⟩
    · exact h
    · omega
end
end Binary
