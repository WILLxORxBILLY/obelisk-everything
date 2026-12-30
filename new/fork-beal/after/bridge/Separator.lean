import CoverSide
namespace Passage.Promise.Side
open Finset Wrap Cap Independent Trace
open scoped Classical
set_option autoImplicit false
variable {X R : Type} {r c k n : Nat} {A B : X → Prop} {M : Menu r X}

theorem shrink (g : Good M A B c) (room : 2*(c-1) ≤ r+1)
    (S : Finset X) (ne : S.Nonempty) (pos : ∀ x ∈ S, A x) :
    ∃ a : Fin r → X, (∀ j, a j ∈ S) ∧
      2 * (S.filter fun x => ¬ detects M (withHead x a)).card ≤ S.card := by
  let : Nonempty S := ⟨⟨ne.choose,ne.choose_spec⟩⟩
  let N : Menu r S := fun f => M (Subtype.val ∘ f)
  have many (f : T r S) : r+1 ≤ 2 * (univ.filter (fun i => Flip i ∉ N f)).card := by
    have ok := g (Subtype.val ∘ f) (fun _ => true) (fun i => pos _ (f i).2)
    have h := absent (N f) ok.1 ok.2
    omega
  obtain ⟨a,h⟩ := half N many
  let b : Fin r → X := Subtype.val ∘ a
  let D (x : X) := detects M (withHead x b)
  have eq (x : S) : detects N (withHead x a) = D x := by
    have same : Subtype.val ∘ withHead x a = withHead x.val b := by
      funext j
      cases j using Fin.cases <;> simp [withHead,b]
    unfold D detects N rearrange
    simp only [← Function.comp_assoc,same]
  have count : (univ.filter fun x : S => detects N (withHead x a)).card =
      (S.filter D).card := by
    rw [card_filter,card_filter,← sum_attach S]
    apply sum_congr
    · exact rfl
    intro x _
    by_cases h : detects N (withHead x a)
    · have hp : detects M (withHead x.val b) := (eq x).mp h
      simp only [h,hp,ite_true]
    · have hn : ¬ detects M (withHead x.val b) := fun u => h ((eq x).mpr u)
      simp only [h,hn,ite_false]
  rw [Fintype.card_coe,count] at h
  refine ⟨b,fun j => (a j).2,?_⟩
  have h' := card_filter_add_card_filter_not (s:=S) D
  change 2 * (S.filter fun x => ¬ D x).card ≤ S.card
  omega

theorem cover (g : Good M A B c) (room : 2*(c-1) ≤ r+1)
    (S : Finset X) (pos : ∀ x ∈ S, A x) (size : S.card < 2^n) :
    ∃ L : List (Fin r → X), L.length ≤ n ∧
      (∀ a ∈ L, ∀ j, a j ∈ S) ∧
      (∀ x ∈ S, ∃ a ∈ L, detects M (withHead x a)) := by
  induction n generalizing S with
  | zero =>
    have e : S = ∅ := card_eq_zero.mp (by simpa using size)
    exact ⟨[],by simp [e]⟩
  | succ n ih =>
    rcases S.eq_empty_or_nonempty with h|h
    · exact ⟨[],by simp [h]⟩
    obtain ⟨a,ha,sa⟩ := shrink g room S h pos
    let U := S.filter fun x => ¬ detects M (withHead x a)
    have sub : U ⊆ S := filter_subset ..
    have small : U.card < 2^n := by
      change 2 * U.card ≤ S.card at sa
      rw [pow_succ] at size
      omega
    obtain ⟨L,len,mem,all⟩ := ih U (fun x e => pos x (sub e)) small
    refine ⟨a :: L,by simpa using len,?_,?_⟩
    · intro b hb j
      rcases List.mem_cons.mp hb with rfl|t
      · exact ha j
      · exact sub (mem b t j)
    · intro x hx
      by_cases hit : detects M (withHead x a)
      · exact ⟨a,by simp,hit⟩
      obtain ⟨b,u,v⟩ := all x (mem_filter.mpr ⟨hx,hit⟩)
      exact ⟨b,List.mem_cons_of_mem _ u,v⟩

/-- One list serves all positives on the finite slice and excludes
    negatives throughout the domain, regardless of their lengths. -/
theorem separator (g : Good M A B c) (room : 2*(c-1) ≤ r+1)
    (S : Finset X) (pos : ∀ x ∈ S, A x) (size : S.card < 2^n) :
    ∃ L : List (Fin r → X), L.length ≤ n ∧ (∀ a ∈ L, ∀ j, a j ∈ S) ∧
      (∀ x ∈ S, ∃ a ∈ L, detects M (withHead x a)) ∧
      (∀ x, B x → ¬ ∃ a ∈ L, detects M (withHead x a)) := by
  obtain ⟨L,len,mem,p⟩ := cover g room S pos size
  refine ⟨L,len,mem,p,?_⟩
  rintro x b ⟨a,h,d⟩
  exact safe g a (fun j => pos _ (mem a h j)) x b d

#print axioms shrink
#print axioms cover
#print axioms separator
end Passage.Promise.Side
