import ReadingPath
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Five
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Activity
variable {r : P n} {M : P n → Prop}

-- Any property preserved by inserting additional occurrences.
-- For example, the appearance of a prescribed ordered subsequence.
theorem inevitable (Q : List (P n) → Prop)
    (up : ∀ {s t}, List.Sublist s t → Q s → Q t) :
    (∀ w, Uses M w → Flip D x r w → Q (hits D x w)) ↔
    (∀ w, Uses M w → Route D x r w → Q w) := by
  constructor
  · intro steps w m h
    obtain ⟨v,l,_,f⟩ := prune D h
    exact up ((filter_sub D).trans l) (steps v (fun a i => m a (l.subset i)) f)
  · intro paths w m f
    obtain ⟨v,l,h⟩ := evidence D f
    exact up l (paths v (fun a i => m a ((filter_sub D).subset (l.subset i))) h)

theorem ordered (s : List (P n)) :
    (∀ w, Uses M w → Flip D x r w → s.Sublist (hits D x w)) ↔
    (∀ w, Uses M w → Route D x r w → s.Sublist w) :=
  inevitable D (s.Sublist ·) (fun h e => e.trans h)

-- No obligation to perform the word is assumed here.
def Achieves (M : P n → Prop) (x : P n) (G : P n → Prop) (w : List (P n)) :=
  Uses M w ∧ Positive D x w ∧ G (run D x w)
variable {G : P n → Prop}

include sym diag
theorem two (h : B a x = true) :
    B a (T a x) = true ∧ T a (T a x) = x := by
  have t : T a x = x +ₒ a := by rw [turnProfile,ite_eq_left h]
  have g : B a (T a x) = true := by
    rw [t,Routing.addR,h,pairD_self D sym diag];rfl
  refine ⟨g,?_⟩
  rw [turnProfile,ite_eq_left g,t,comm (x +ₒ a) a,comm x a,cancel]

theorem detour (p : Achieves D M x G w) (m : M a) (h : B a x = true) :
    Achieves D M x G (a::a::w) := by
  obtain ⟨g,t⟩ := two D sym diag h
  refine ⟨?_,?_,?_⟩
  · intro b i
    rcases List.mem_cons.mp i with rfl|i
    · exact m
    rcases List.mem_cons.mp i with rfl|i
    · exact m
    exact p.1 b i
  · rw [Positive,Positive,t]
    exact ⟨h,g,p.2.1⟩
  · rw [run,run,t]
    exact p.2.2

-- For every reachable endpoint test, all positive first actors are compatible.
theorem can_start (reachG : ∃ w, Achieves D M x G w) :
    (∃ w, Achieves D M x G (a::w)) ↔ M a ∧ B a x = true := by
  constructor
  · rintro ⟨w,m,p,_⟩
    exact ⟨m a List.mem_cons_self,p.1⟩
  · rintro ⟨m,h⟩
    obtain ⟨w,p⟩ := reachG
    exact ⟨a::w,detour D sym diag p m h⟩

-- This quantifies over successful words including the empty one.
-- No assumption of reachability is needed for this equivalence.
omit sym diag in
theorem must_act :
    (∀ w, Achieves D M x G w → w ≠ []) ↔ ¬ G x := by
  constructor
  · intro h e
    exact h [] ⟨by simp [Uses],trivial,e⟩ rfl
  · rintro k _ p rfl
    exact k p.2.2

theorem must_start (reachG : ∃ w, Achieves D M x G w) (A : P n → Prop) :
    (∀ w, Achieves D M x G w → ∃ b v, w = b::v ∧ A b) ↔
    ¬ G x ∧ (∀ b, M b → B b x = true → A b) := by
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · intro yes
      obtain ⟨b,v,e,_⟩ := h [] ⟨by simp [Uses],trivial,yes⟩
      contradiction
    intro b m p
    obtain ⟨v,g⟩ := (can_start D sym diag (a:=b) reachG).mpr ⟨m,p⟩
    obtain ⟨a,w,e,k⟩ := h _ g
    exact (List.cons.inj e).1.symm ▸ k
  · rintro ⟨no,k⟩ (_|⟨b,v⟩) p
    · exact False.elim (no p.2.2)
    · exact ⟨b,v,rfl,k b (p.1 b List.mem_cons_self) p.2.1.1⟩

end Five
#print axioms Five.inevitable
#print axioms Five.ordered
#print axioms Five.two
#print axioms Five.detour
#print axioms Five.can_start
#print axioms Five.must_act
#print axioms Five.must_start
