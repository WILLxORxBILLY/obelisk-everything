import SingleOrder
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Five
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Activity
variable {r : P n}
-- r is a fixed reading. A route contains at least one actor.
def Flip (x r : P n) (w : List (P n)) := B r (run D x w) ≠ B r x

def Through (x r : P n) : List (P n) → Prop
  | [] => B r x = true
  | a::w => B a x = true ∧ Through a r w
def Route (x r : P n) (w : List (P n)) := w ≠ [] ∧ Through D x r w

-- Filter the supplied word using the actual successive turn targets.
def hits (x : P n) : List (P n) → List (P n)
  | [] => []
  | a::w => if B a x then a :: hits (T a x) w else hits (T a x) w

theorem filter_sub : (hits D x w).Sublist w := by
  induction w generalizing x with
  | nil => exact .refl _
  | cons a w ih =>
    rw [hits]
    split
    · exact .cons_cons a (ih (x:=T a x))
    · exact .cons a (ih (x:=T a x))

theorem single (h : B a x = true) (e : B r a = true) :
    Positive D x [a] ∧ Flip D x r [a] := by
  refine ⟨⟨h,trivial⟩,?_⟩
  rw [Flip,run,run,turnProfile,ite_eq_left h,Routing.addR,e]
  cases B r x <;> decide

-- A changed bit certifies a chain of positive occurrences, in order,
-- within the very history in which the change was observed.
theorem evidence (f : Flip D x r w) :
    ∃ v, v.Sublist (hits D x w) ∧ Route D x r v := by
  induction w generalizing x with
  | nil => exact (f rfl).elim
  | cons a w ih =>
    rw [Flip,run] at f
    rw [hits]
    cases h : B a x with
    | false =>
      have eq : T a x = x := by simp [turnProfile,h]
      rw [eq] at f
      simpa only [eq,Bool.false_eq_true,↓reduceIte] using ih (x:=x) f
    | true =>
      simp only [↓reduceIte]
      cases e : B r a with
      | true => exact ⟨[a],.cons_cons _ (List.nil_sublist _),by simp, h,e⟩
      | false =>
        have eq : B r (T a x) = B r x := by
          rw [turnProfile,ite_eq_left h,Routing.addR,e,Bool.xor_false]
        obtain ⟨v,m,l,k⟩ := ih (x:=T a x) (by rw [Flip,eq];exact f)
        cases v with
        | nil => contradiction
        | cons b v =>
          rw [Through] at k
          cases g : B b x with
          | true => exact ⟨b::v,.cons _ m,by simp,g,k.2⟩
          | false =>
            rw [turnProfile,ite_eq_left h,Routing.addR,g,Bool.false_xor] at k
            exact ⟨a::b::v,.cons_cons _ m,by simp,h,k⟩

-- Conversely an abstract route can always be pruned to a working
-- sequence of strictly positive turns. The whole route need not work.
theorem prune (h : Route D x r w) :
    ∃ v, v.Sublist w ∧ Positive D x v ∧ Flip D x r v := by
  induction w generalizing x with
  | nil => exact (h.1 rfl).elim
  | cons a w ih =>
    obtain ⟨_,u⟩ := h
    rw [Through] at u
    cases e : B r a with
    | true => exact ⟨[a],.cons_cons _ (List.nil_sublist _),single D u.1 e⟩
    | false =>
      cases w with
      | nil =>
        have g : B r a = true := u.2
        rw [e] at g; contradiction
      | cons b w =>
        obtain ⟨g,j,k⟩ := u
        cases d : B b x with
        | true =>
          obtain ⟨v,m,t⟩ := ih (x:=x) ⟨by simp,d,k⟩
          exact ⟨v,.cons _ m,t⟩
        | false =>
          have next : B b (T a x) = true := by
            rw [turnProfile,ite_eq_left g,Routing.addR,d,j]; rfl
          obtain ⟨v,m,p,f⟩ := ih (x:=T a x) ⟨by simp,next,k⟩
          refine ⟨a::v,.cons_cons _ m,⟨g,p⟩,?_⟩
          have eq : B r (T a x) = B r x := by
            rw [turnProfile,ite_eq_left g,Routing.addR,e,Bool.xor_false]
          rw [Flip,eq] at f
          exact f

theorem within :
    (∃ v, v.Sublist w ∧ Positive D x v ∧ Flip D x r v) ↔
    (∃ v, v.Sublist w ∧ Route D x r v) := by
  constructor
  · rintro ⟨u,m,_,f⟩
    obtain ⟨v,l,h⟩ := evidence D f
    exact ⟨v,l.trans ((filter_sub D).trans m),h⟩
  · rintro ⟨u,m,h⟩
    obtain ⟨v,l,k⟩ := prune D h
    exact ⟨v,l.trans m,k⟩

def Uses (M : P n → Prop) (w : List (P n)) := ∀ a ∈ w, M a
variable {M : P n → Prop}

theorem reach :
    (∃ w, Uses M w ∧ Positive D x w ∧ Flip D x r w) ↔
    (∃ w, Uses M w ∧ Route D x r w) := by
  constructor
  · rintro ⟨w,m,_,f⟩
    obtain ⟨v,l,h⟩ := evidence D f
    exact ⟨v,fun a i => m a (filter_sub D |>.subset (l.subset i)),h⟩
  · rintro ⟨w,m,h⟩
    obtain ⟨v,l,k⟩ := prune D h
    exact ⟨v,fun a i => m a (l.subset i),k⟩

-- Includes silent turns, repeats, detours, and arbitrary finite lengths.
-- C may specify one actor, one comparison row, or a collection of actors.
theorem cut (C : P n → Prop) :
    (∀ w, Uses M w → Flip D x r w → ∃ a ∈ hits D x w, C a) ↔
    (∀ w, Uses M w → Route D x r w → ∃ a ∈ w, C a) := by
  constructor
  · intro wip w m h
    obtain ⟨v,l,_,f⟩ := prune D h
    obtain ⟨a,i,e⟩ := wip v (fun a i => m a (l.subset i)) f
    exact ⟨a,l.subset ((filter_sub D).subset i),e⟩
  · intro routes w m h
    obtain ⟨v,l,f⟩ := evidence D h
    obtain ⟨a,i,e⟩ := routes v
      (fun a i => m a ((filter_sub D).subset (l.subset i))) f
    exact ⟨a,l.subset i,e⟩

end Five
#print axioms Five.filter_sub
#print axioms Five.single
#print axioms Five.evidence
#print axioms Five.prune
#print axioms Five.within
#print axioms Five.reach
#print axioms Five.cut
