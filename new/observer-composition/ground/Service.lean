import Std
set_option autoImplicit false
namespace Ground
-- A board contains all still possible concrete trials. 'again' is the observable,
-- independently justified boundary where one request has been completely discharged.
structure Arena (S A : Type) where
  legal : S → A → Prop
  step : S → A → Bool → S → Prop

variable {S A : Type}
namespace Arena
variable (g : Arena S A)
def drain (R : S → Prop) : Nat → S → Prop
| 0, _ => False
| n+1, s => ∃ a, g.legal s a ∧ (∀ t, g.step s a true t → R t) ∧
    (∀ t, g.step s a false t → drain R n t)
def live (s : S) : Prop :=
  ∃ R : S → Prop, R s ∧ ∀ u, R u → ∃ n, g.drain R n u

theorem mono {P Q : S → Prop} (sub : ∀ s, P s → Q s) (n : Nat) (s : S) :
    g.drain P n s → g.drain Q n s := by
  induction n generalizing s with
  | zero => simp [drain]
  | succ n ih =>
    simp only [drain]
    rintro ⟨a,h,u,v⟩
    exact ⟨a,h,fun t e => sub t (u t e), fun t e => ih t (v t e)⟩

theorem liftTime (n : Nat) (s : S) (P : S → Prop) :
    g.drain P n s → g.drain P (n+1) s := by
  induction n generalizing s with
  | zero => simp [drain]
  | succ n ih =>
    simp only [drain]
    rintro ⟨a,h,u,v⟩
    exact ⟨a,h,u,fun t e => ih t (v t e)⟩

theorem renewal (s : S) : g.live s ↔ ∃ n, g.drain g.live n s := by
  constructor
  · rintro ⟨R,h,r⟩
    obtain ⟨n,e⟩ := r s h
    exact ⟨n,g.mono (fun u z => ⟨R,z,r⟩) n s e⟩
  · rintro ⟨n,h⟩
    let T := fun v => g.live v ∨ v = s
    refine ⟨T,Or.inr rfl,?_⟩
    intro u hu
    rcases hu with ⟨R,f,r⟩|rfl
    · obtain ⟨m,q⟩ := r u f
      exact ⟨m,g.mono (fun v a => Or.inl ⟨R,a,r⟩) m u q⟩
    · exact ⟨n,g.mono (fun _ z => Or.inl z) n u h⟩

-- Least budget yields ONE policy on all winning information sets.
theorem least {P : Nat → Prop} (h : ∃ n, P n) : ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  classical
  obtain ⟨n,z⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases a : ∃ k, k < n ∧ P k
    · obtain ⟨k,b,c⟩ := a
      exact ih k b c
    · refine ⟨n,z,fun k b => ?_⟩
      exact Nat.le_of_not_lt fun l => a ⟨k,l,b⟩

noncomputable def fuel (s : S) :=
  open Classical in if h : g.live s then Classical.choose (least ((g.renewal s).mp h)) else 0

def descent (U : S → Prop) (r : S → Nat) (s : S) (a : A) :=
  g.legal s a ∧ (∀ t, g.step s a true t → U t) ∧
    (∀ t, g.step s a false t → U t ∧ r t < r s)

theorem select (s : S) (hs : g.live s) :
    ∃ a, g.descent g.live g.fuel s a := by
  classical
  have good : g.drain g.live (g.fuel s) s := by
    rw [fuel,dite_eq_left hs]
    exact (Classical.choose_spec (least ((g.renewal s).mp hs))).1
  cases eq : g.fuel s with
  | zero => rw [eq,drain] at good; contradiction
  | succ n =>
    rw [eq,drain] at good
    obtain ⟨a,ha,hb,hc⟩ := good
    refine ⟨a,ha,hb,?_⟩
    intro t e
    have ht := (g.renewal t).mpr ⟨n,hc t e⟩
    refine ⟨ht,?_⟩
    rw [eq,fuel,dite_eq_left ht]
    exact Nat.lt_succ_of_le ((Classical.choose_spec (least ((g.renewal t).mp ht))).2 n (hc t e))

theorem policy_iff (s : S) : g.live s ↔
    ∃ (U : S → Prop) (r : S → Nat) (f : {u // U u} → A),
      U s ∧ ∀ u, g.descent U r u.val (f u) := by
  classical
  constructor
  · intro h
    exact ⟨g.live,g.fuel,(fun u => Classical.choose (g.select u.val u.property)),h,
      fun u => Classical.choose_spec (g.select u.val u.property)⟩
  · rintro ⟨U,r,f,h,step⟩
    have aux (n : Nat) : ∀ u, U u → r u < n → g.drain U n u := by
      induction n with
      | zero => exact fun u _ hu => False.elim (Nat.not_lt_zero _ hu)
      | succ n ih =>
        intro u hu lt
        obtain ⟨ha,hb,hc⟩ := step ⟨u,hu⟩
        rw [drain]
        refine ⟨f ⟨u,hu⟩,ha,hb,?_⟩
        intro t e
        obtain ⟨ht,slt⟩ := hc t e
        exact ih t ht (Nat.lt_of_lt_of_le slt (Nat.le_of_lt_succ lt))
    exact ⟨U,h,fun u hu => ⟨r u+1,aux _ u hu (Nat.lt_succ_self _)⟩⟩
end Arena
-- A path of independent contact equalities transports a single root.
inductive Link (e : S → S → Prop) : S → S → Prop
 | refl (x) : Link e x x
 | cons {x y z} : e x y → Link e y z → Link e x z

theorem connected_iff (e : S → S → Prop) (sym : ∀ x y, e x y → e y x) (r s : S) :
    Link e r s ↔ ∀ f : S → Bool, (∀ x y, e x y → f x = f y) → f r = f s := by
  classical
  constructor
  · intro h f eq
    induction h with
    | refl => rfl
    | cons h _ ih => exact (eq _ _ h).trans ih
  · intro h
    let f := fun x => decide (Link e x s)
    have z : ∀ x y, e x y → f x = f y := by
      intro x y a
      have iff : Link e x s ↔ Link e y s :=
        ⟨fun p => .cons (sym x y a) p,fun p => .cons a p⟩
      simp [f,iff]
    have res := h f z
    have fs : f s = true := by simp [f,Link.refl]
    exact of_decide_eq_true (res.trans fs)

theorem mark (w c : Nat) :
    (13*w + c) % 13 = c % 13 ∧ (13*w + c - c) / 13 = w := by omega

#print axioms Arena.mono
#print axioms Arena.liftTime
#print axioms Arena.renewal
#print axioms Arena.select
#print axioms Arena.policy_iff
#print axioms connected_iff
#print axioms mark
end Ground
