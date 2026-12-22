import Repeat
namespace LocalReturn
open Future
open Separate (Law)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
variable {I : Type} {side : I → Bool} {p : Plan side}
-- Each slot acts once. The two responses have distinct occupied destinations.
-- No choice of priority. If either parent is absent the fallback is forced.
abbrev Choice (I : Type) := I → Option Bool
def Seen (x : Choice I) (d : I) := x d ≠ none
def Takes (p : Plan side) (x : Choice I) (d : I) :=
  ∃ i j, p.src d = some (i,j) ∧ Seen x i ∧ Seen x j
def Commit (p : Plan side) (x y : Choice I) :=
  ∀ d, y d = x d ∨ (x d = none ∧ ∃ b : Bool, y d = some b ∧ (b = true ↔ Takes p x d))
inductive Built (p : Plan side) : Choice I → Prop where
 | empty : Built p (fun _ => none)
 | add {x y : Choice I} : Built p x → Commit p x y → Built p y
def Matches (x : Choice I) (b : I → Bool) := ∀ i, Seen x i → x i = some (b i)
def Selected (p : Plan side) (b : I → Bool) := Built p (fun i => some (b i))
def Real (p : Plan side) (b : I → Bool) := ∀ i, b i → p.src i ≠ none

theorem born {x : Choice I} (g : Built p x) {b : I → Bool} (h : Matches x b) :
    ∀ d, Seen x d → Settled (restrictPlan p b) d := by
  induction g with
  | empty => exact fun d e => (e rfl).elim
  | @add u v g m ih =>
    have old : Matches u b := by
      intro i a
      rcases m i with e|⟨e,_⟩
      · rw [← e];exact h i (fun n => a (e.symm.trans n))
      · exact (a e).elim
    intro d a
    rcases m d with e|⟨_,w,e,z⟩
    · exact ih old d (fun n => a (e.trans n))
    have same : w = b d := Option.some.inj (e.symm.trans (h d a))
    subst w
    cases f : b d with
    | false => exact .root d (by simp [restrictPlan,f])
    | true =>
      obtain ⟨i,j,r,m1,m2⟩ := z.mp f
      exact .via d i j (by simp [restrictPlan,f,r]) (ih old i m1) (ih old j m2)

theorem selectionSafe {b : I → Bool} (g : Selected p b) :
    Acyclic (restrictPlan p b) :=
  fun i => born g (fun _ _ => rfl) i (by simp [Seen])

-- Any nonempty set of still unformed sites can move together.
open Classical in
noncomputable def deliver (p : Plan side) (x : Choice I) (d : I) :=
  if Seen x d then x d else some (decide (Takes p x d))

theorem canFinish (p : Plan side) (x : Choice I) :
    Commit p x (deliver p x) ∧ ∀ d, Seen (deliver p x) d := by
  classical
  constructor
  · intro d
    by_cases a : Seen x d
    · exact .inl (by simp [deliver,a])
    · exact .inr ⟨Classical.byContradiction a,decide (Takes p x d),by simp [deliver,a],by simp⟩
  · intro d
    by_cases a : Seen x d
    · change deliver p x d ≠ none;rw [deliver,ite_eq_left a];exact a
    · unfold Seen; simp [deliver,a]

theorem seedCuts (p : Plan side) (b : I → Bool) :
    Built p (fun i => if b i then none else some false) := by
  apply Built.add .empty
  intro d
  cases h : b d with
  | true => exact .inl (by simp [h])
  | false => exact .inr ⟨rfl,false,by simp [h],by simp [Takes,Seen]⟩

variable [DecidableEq I] {b : I → Bool}
def Settable (x : Choice I) (b : I → Bool) :=
  Matches x b ∧ ∀ d, b d = false → Seen x d

theorem chooseOne (real : Real p b) {d : I} (f : Settled (restrictPlan p b) d)
    (x : Choice I) (g : Built p x) (a : Settable x b) :
    ∃ y, Built p y ∧ Settable y b ∧ Seen y d ∧ (∀ j, Seen x j → Seen y j) := by
  induction f generalizing x with
  | root d e =>
    have off : b d = false := by
      cases w : b d with
      | false => rfl
      | true => exact (real d w (by simpa [restrictPlan,w] using e)).elim
    exact ⟨x,g,a,a.2 d off,fun _ h => h⟩
  | via d i j e _ _ ih jh =>
    obtain ⟨u,gu,au,ui,mu⟩ := ih x g a
    obtain ⟨v,gv,av,vj,mv⟩ := jh u gu au
    have on : b d = true := by
      cases w : b d with
      | false => simp [restrictPlan,w] at e
      | true => rfl
    by_cases found : Seen v d
    · exact ⟨v,gv,av,found,fun _ h => mv _ (mu _ h)⟩
    let y : Choice I := fun z => if z = d then some true else v z
    have m : ∀ z, Seen v z → Seen y z := by
      intro z h
      by_cases eq : z = d
      · simp [Seen,y,eq]
      · simpa only [Seen,y,ite_eq_right eq] using h
    refine ⟨y,.add gv ?_,⟨?_,fun z no => m z (av.2 z no)⟩,by simp [Seen,y],fun _ h => m _ (mv _ (mu _ h))⟩
    · intro z
      by_cases eq : z = d
      · subst z
        exact .inr ⟨Classical.byContradiction found,true,by simp [y],
          iff_of_true rfl ⟨i,j,by simpa [restrictPlan,on] using e,mv _ ui,vj⟩⟩
      · exact .inl (by simp [y,eq])
    · intro z h
      by_cases eq : z = d
      · simp [y,eq,on]
      · simp only [Seen,y,ite_eq_right eq] at h ⊢
        exact av.1 z h

theorem realize (small : Small I) (real : Real p b) (ac : Acyclic (restrictPlan p b)) :
    Selected p b := by
  have aux (xs : List I) : ∃ x, Built p x ∧ Settable x b ∧ ∀ i ∈ xs, Seen x i := by
    induction xs with
    | nil =>
      refine ⟨_,seedCuts p b,⟨?_,?_⟩,by simp⟩
      · intro i h;cases w : b i <;> simp [Seen,w] at h ⊢
      · intro d w;simp [Seen,w]
    | cons d xs ih =>
      obtain ⟨x,g,a,v⟩ := ih
      obtain ⟨y,h,c,r,m⟩ := chooseOne real (ac d) x g a
      refine ⟨y,h,c,?_⟩
      intro i n;rcases List.mem_cons.mp n with rfl|q
      · exact r
      · exact m i (v i q)
  obtain ⟨xs,e⟩ := small
  obtain ⟨x,g,a,w⟩ := aux xs
  have eq : x = fun i => some (b i) := funext fun i => a.1 i (w _ (e _))
  rw [eq] at g;exact g

theorem selection (small : Small I) (real : Real p b) (k : Law) :
    Selected p b ↔ Reads (snap k (restrictPlan p b)) id :=
  (Iff.intro selectionSafe (realize small real)).trans (universal small k _).2.2
