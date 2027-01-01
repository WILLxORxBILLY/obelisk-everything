import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Protected

namespace ForkBeal.Fives
open Module Submodule
abbrev K := ZMod 2
variable {V : Type} [AddCommGroup V] [Module K V] [FiniteDimensional K V]

def sumSet : List (Set V) → Set V
  | [] => {0}
  | s :: L => {z | ∃ x ∈ s, ∃ y ∈ sumSet L, x+y=z}

omit [Module K V] [FiniteDimensional K V] in
theorem zeroSum {L : List (Set V)} (h : ∀ s ∈ L, 0 ∈ s) : 0 ∈ sumSet L := by
  induction L with
  | nil => exact rfl
  | cons s L ih =>
    simp only [List.forall_mem_cons] at h
    exact ⟨0,h.1,0,ih h.2,zero_add _⟩

theorem transversal (e : V) (L : List (Set V)) (A : Submodule K V)
    (h : ∀ s ∈ L, 0 ∈ s ∧ e ∈ span K s)
    (enough : finrank K V ≤ finrank K A + L.length) :
    ∃ z ∈ sumSet L, e-z ∈ A := by
  induction L generalizing A with
  | nil =>
    have ht : A = ⊤ := Submodule.eq_of_le_of_finrank_le le_top (by simpa using enough)
    exact ⟨0,rfl, by rw [ht]; exact mem_top⟩
  | cons s L ih =>
    by_cases he : e ∈ A
    · exact ⟨0,zeroSum (fun t ht => (h t ht).1),by simpa⟩
    simp only [List.forall_mem_cons] at h
    obtain ⟨x,hx,hout⟩ : ∃ x ∈ s, x ∉ A := by
      by_contra! no
      exact he ((span_le.mpr no) h.1.2)
    have ha : A < A ⊔ K ∙ x := by
      refine lt_of_le_not_ge le_sup_left (fun le => hout ?_)
      exact (le_sup_right.trans le) (mem_span_singleton_self _)
    have hi := Submodule.finrank_lt_finrank_of_lt ha
    rw [List.length_cons] at enough
    obtain ⟨z,hz,hw⟩ := ih _ h.2 (by omega : finrank K V ≤ finrank K ↥(A ⊔ K ∙ x) + L.length)
    obtain ⟨a,ha',y,hy,eq⟩ := mem_sup.mp hw
    obtain ⟨t,rfl⟩ := mem_span_singleton.mp hy
    have hn : t=0 ∨ t=1 := by exact (show ∀ a : K, a=0 ∨ a=1 from by decide +kernel) t
    rcases hn with rfl|rfl
    · simp only [zero_smul,add_zero] at eq
      exact ⟨z,⟨0,h.1.1,z,hz,zero_add _⟩,eq ▸ ha'⟩
    · simp only [one_smul] at eq
      exact ⟨x+z,⟨x,hx,z,hz,rfl⟩,by rw [add_comm x z, ← sub_sub, ← eq,add_sub_cancel_right]; exact ha'⟩

theorem sliceRank (e : V) (L : List (Set V))
    (h : ∀ s ∈ L, 0 ∈ s ∧ e ∈ span K s)
    (missing : e ∉ sumSet L) : L.length < finrank K V := by
  by_contra! le
  obtain ⟨z,hz,eq⟩ := transversal e L ⊥ h (by simpa)
  have eq0 : e-z = 0 := eq
  rw [sub_eq_zero.mp eq0] at missing
  exact missing hz
#print axioms zeroSum
#print axioms transversal
#print axioms sliceRank

variable {X I : Type} {A B : Bank X} {n : Nat} {O : I → Wire X}

def agree (p : X) (L : List (Wire X)) (x : X) := ∀ u ∈ L, u x = u p

def liftable (A B : Bank X) (S : X → Prop) :=
  ∀ f, A f → ∃ w, Free B w ∧ ∀ x, S x → f x = w x

theorem liftFree {S : X → Prop} {u : Wire X} (h : liftable A B S) (hu : Free A u) :
    ∃ w, Free B w ∧ ∀ x, S x → u x = w x := by
  induction hu with
  | raw f => exact h _ f
  | bit b => exact ⟨_,.bit b,fun _ _ => rfl⟩
  | other _ _ a b =>
    obtain ⟨w,hw,ew⟩ := a
    obtain ⟨v,hv,ev⟩ := b
    exact ⟨_,hw.other hv,fun x hx => by simp only [ew x hx,ev x hx]⟩

theorem charge (p : X) (C : Can A n O) (B : Bank X) (S : X → Prop)
    (h : liftable A B S) :
    ∃ L : List (Wire X), L.length=n ∧ (∀ f ∈ L, Free B f) ∧
    ∀ i, ∃ w, Free B w ∧ ∀ x, S x → agree p L x → O i x = w x := by
  induction C generalizing S with
  | done g =>
    refine ⟨[],rfl,by simp,fun i => ?_⟩
    obtain ⟨w,hw,ew⟩ := liftFree h (g i)
    exact ⟨w,hw,fun x hx _ => ew x hx⟩
  | @pay A O n u v gu gv _ ih =>
    obtain ⟨a,ha,ea⟩ := liftFree h gu
    obtain ⟨b,hb,eb⟩ := liftFree h gv
    have hd : liftable (adjoin A (change u v)) B (fun x => S x ∧ a x = a p) := by
      rintro f (raw|rfl)
      · obtain ⟨w,hw,ew⟩ := h f raw
        exact ⟨w,hw,fun x hx => ew x hx.1⟩
      · cases hpa : a p with
        | false =>
          refine ⟨_,.bit false,fun x hx => ?_⟩
          simp [change, ea x hx.1,hx.2]
        | true =>
          refine ⟨_,hb,fun x hx => ?_⟩
          simp [change, ea x hx.1,hx.2,eb x hx.1]
    obtain ⟨L,hl,gl,g⟩ := ih _ hd
    refine ⟨a::L,by simp [hl],List.forall_mem_cons.mpr ⟨ha,gl⟩,fun i => ?_⟩
    obtain ⟨w,hw,ew⟩ := g i
    exact ⟨w,hw,fun x hx e => ew x ⟨hx,e _ List.mem_cons_self⟩
      (fun u hu => e u (List.mem_cons_of_mem _ hu))⟩

theorem obstruction (p : X) (C : Can A n O) (i : I) (F : Wire X)
    (E : List (Wire X)) (he : ∀ u ∈ E, Free A u)
    (ok : ∀ x, agree p E x → O i x = F x)
    (k : Nat)
    (hard : ∀ (L : List (Wire X)), (∀ u ∈ L, Free A u) →
      ∀ w, Free A w → (∀ x, agree p L x → F x = w x) → k ≤ L.length) :
    k ≤ E.length + n := by
  obtain ⟨L,h,hl,g⟩ := charge p C A (fun _ => True) (fun u hu => ⟨u,.raw hu,fun _ _ => rfl⟩)
  obtain ⟨w,hw,ew⟩ := g i
  rw [← h, ← List.length_append]
  refine hard (E++L) (fun u hu => (List.mem_append.mp hu).elim (he u) (hl u)) w hw (fun x hx => ?_)
  have a : agree p E x := fun u hu => hx u (List.mem_append_left _ hu)
  have b : agree p L x := fun u hu => hx u (List.mem_append_right _ hu)
  exact (ok x a).symm.trans (ew x trivial b)

theorem rankSix (r n : Nat) (rank : 5 ≤ r) (kernel : r < n) (budget : n ≤ 7)
    (saturated : r = 5 → 5 ≤ 2 * (n-5)) : r = 6 ∧ n = 7 := by omega

#print axioms liftFree
#print axioms charge
#print axioms obstruction
#print axioms rankSix
end ForkBeal.Fives
