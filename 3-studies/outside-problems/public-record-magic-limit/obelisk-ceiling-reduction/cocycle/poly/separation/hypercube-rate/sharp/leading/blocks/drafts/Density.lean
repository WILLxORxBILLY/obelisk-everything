import Counts
open Finset
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

def twoStep (x : X D) := (hood x).biUnion hood
def mass2 (s t : Finset (X D)) := ∑ x ∈ s, (t ∩ twoStep x).card
lemma stepSym (x z : X D) : z ∈ twoStep x ↔ x ∈ twoStep z := by
  simp only [twoStep,mem_biUnion]
  exact ⟨fun ⟨y,a,b⟩ => ⟨y,revH b,revH a⟩,fun ⟨y,a,b⟩ => ⟨y,revH b,revH a⟩⟩

lemma massSym (s t : Finset (X D)) : mass2 s t = mass2 t s := by
  unfold mass2
  have q (a : Finset (X D)) (x : X D) : (a ∩ twoStep x).card =
      ∑ z ∈ a, if z ∈ twoStep x then (1:ℕ) else 0 := by simp
  simp only [q]
  rw [sum_comm]
  exact sum_congr rfl fun x _ => sum_congr rfl fun z _ => by simp only [stepSym z x]

lemma cutMass (s t : Finset (X D)) (i : D) (h : ∀ x ∈ s, ∀ z ∈ t, x i ≠ z i) :
    mass2 s t ≤ s.card * Fintype.card D := by
  unfold mass2
  rw [← smul_eq_mul,← sum_const]
  refine sum_le_sum fun x hx => ?_
  rw [← deg (flip x i)]
  apply card_le_card
  intro z hz
  obtain ⟨hz,w⟩ := mem_inter.mp hz
  obtain ⟨y,hy,hz'⟩ := mem_biUnion.mp w
  obtain ⟨a,_,rfl⟩ := mem_image.mp hy
  obtain ⟨b,_,rfl⟩ := mem_image.mp hz'
  have ne := h x hx _ hz
  by_cases e : a = i
  · subst a; exact mem_image.mpr ⟨b,mem_univ _,rfl⟩
  by_cases d : b = i
  · subst b; exact mem_image.mpr ⟨a,mem_univ _,swap _ _ _⟩
  simp [flip,e,d] at ne

lemma splitMass (s t : Finset (X D)) (h : Disjoint s t) :
    mass2 (s ∪ t) (s ∪ t) = mass2 s s + mass2 t t + 2*mass2 s t := by
  have e (x : X D) : ((s ∪ t) ∩ twoStep x).card =
      (s ∩ twoStep x).card + (t ∩ twoStep x).card := by
    rw [union_inter_distrib_right,card_union_of_disjoint (h.mono inter_subset_left inter_subset_left)]
  have z : mass2 (s ∪ t) (s ∪ t) = mass2 s s + mass2 s t + (mass2 t s + mass2 t t) := by
    simp only [mass2,sum_union h,e,sum_add_distrib]
  rw [z,massSym t s]; omega

omit [DecidableEq D] in
lemma bisect (s : Finset (X D)) (h : 1 < s.card) :
    ∃ a b : Finset (X D), ∃ i : D, a ∪ b = s ∧ Disjoint a b ∧
      0 < a.card ∧ a.card ≤ b.card ∧ (∀ x ∈ a, ∀ z ∈ b, x i ≠ z i) := by
  obtain ⟨x,hx,z,hz,ne⟩ := one_lt_card.mp h
  obtain ⟨i,hi⟩ := Function.ne_iff.mp ne
  let a := s.filter (fun w => w i = x i)
  let b := s.filter (fun w => w i ≠ x i)
  have u : a ∪ b = s := by ext w; by_cases t : w i = x i <;> simp [a,b,t]
  have d : Disjoint a b := by exact disjoint_left.mpr (fun _ v w => (mem_filter.mp w).2 (mem_filter.mp v).2)
  have p : 0 < a.card := card_pos.mpr ⟨x,mem_filter.mpr ⟨hx,rfl⟩⟩
  have q : 0 < b.card := card_pos.mpr ⟨z,mem_filter.mpr ⟨hz,Ne.symm hi⟩⟩
  have r (v) (hv : v ∈ a) (w) (hw : w ∈ b) : v i ≠ w i := by
    rw [(mem_filter.mp hv).2]
    exact Ne.symm (mem_filter.mp hw).2
  rcases le_total a.card b.card with e|e
  · exact ⟨a,b,i,u,d,p,e,r⟩
  · exact ⟨b,a,i,(union_comm _ _).trans u,d.symm,q,e,fun v hv w hw => Ne.symm (r w hw v hv)⟩

theorem density (s : Finset (X D)) (k : ℕ) (h : s.card ≤ 2^k) :
    mass2 s s ≤ s.card * (1+2*k*Fintype.card D) := by
  induction s using Finset.strongInductionOn generalizing k with
  | _ s ih =>
    by_cases hs : s.card ≤ 1
    · unfold mass2
      rw [← smul_eq_mul,← sum_const]
      exact sum_le_sum fun x _ => (card_le_card inter_subset_left).trans (by omega)
    obtain ⟨a,b,i,u,d,p,l,r⟩ := bisect s (by omega)
    have c := card_union_of_disjoint d
    rw [u] at c
    cases k with
    | zero => simp at h; omega
    | succ k =>
      rw [pow_succ] at h
      have ha : a ⊂ s := ssubset_iff_of_subset (by rw [← u]; exact subset_union_left) |>.mpr (by
        obtain ⟨x,hx⟩ := card_pos.mp (show 0 < b.card by omega)
        exact ⟨x,by rw [← u]; exact mem_union_right _ hx,disjoint_left.mp d.symm hx⟩)
      have hb : b ⊂ s := ssubset_iff_of_subset (by rw [← u]; exact subset_union_right) |>.mpr (by
        obtain ⟨x,hx⟩ := card_pos.mp p
        exact ⟨x,by rw [← u]; exact mem_union_left _ hx,disjoint_left.mp d hx⟩)
      have A := ih a ha k (by omega)
      have B := ih b hb (k+1) (by rw [pow_succ]; omega)
      have T := cutMass _ _ _ r
      rw [← u,splitMass _ _ d,card_union_of_disjoint d]
      nlinarith only [A,B,T]

variable {B : Type} [Fintype B] [DecidableEq B]

def budget (f : X D → B) (K : ℕ) : Prop :=
  (∑ x, (friends f x ∩ twoStep x).card) ≤ K * Fintype.card (X D)

omit [Fintype B] in
theorem sizeBudget (f : X D → B) (K : ℕ) (h : ∀ x, (friends f x).card ≤ K) :
    budget f K := by
  unfold budget
  rw [mul_comm,← card_univ,← smul_eq_mul,← sum_const]
  exact sum_le_sum fun x _ => (card_le_card inter_subset_left).trans (h x)

theorem logBudget (f : X D → B) (k : ℕ) (h : ∀ x, (friends f x).card ≤ 2^k) :
    budget f (1+2*k*Fintype.card D) := by
  let S := fun j => univ.filter (fun x => f x = j)
  let c := 1+2*k*Fintype.card D
  have b (j : B) : (∑ x ∈ S j, (friends f x ∩ twoStep x).card) ≤ ∑ _x ∈ S j, c := by
    by_cases z : (S j).Nonempty
    · obtain ⟨x,hx⟩ := z
      have a (i) (hi : i ∈ S j) : friends f i = S j := by
        unfold friends
        rw [(mem_filter.mp hi).2]
      have e := h x
      rw [a _ hx] at e
      rw [sum_const,smul_eq_mul]
      refine le_trans (le_of_eq ?_) (density (S j) k e)
      exact sum_congr rfl fun i hi => by rw [a i hi]
    · simp [not_nonempty_iff_eq_empty.mp z]
  have p := sum_le_sum (s := univ) fun j _ => b j
  unfold S at p
  rw [sum_fiberwise,sum_fiberwise,sum_const,smul_eq_mul,card_univ,mul_comm] at p
  exact p
