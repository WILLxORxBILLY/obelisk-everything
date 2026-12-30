import Two
open Origin Motion
namespace Acquire
set_option autoImplicit false
variable {V : Type} (M : Rows V) (A : V → Prop)

-- A non-destructive comparison is provided after each effective step.
def scan (p : V) (x : V) : List V → List Bool
  | [] => []
  | a :: w => M.B (M.add x a) p :: scan p (M.add x a) w

def actors (p : V) (w : List V) := w.map fun a => M.B a p

theorem scan_iff (p x y : V) (h : M.B x p = M.B y p) (w t : List V) :
    scan M p x w = scan M p y t ↔ actors M p w = actors M p t := by
  induction w generalizing x y t with
  | nil => cases t <;> simp [scan,actors]
  | cons a w ih =>
    cases t with
    | nil => simp [scan,actors]
    | cons b t =>
      simp only [scan,actors,List.map_cons,List.cons.injEq]
      by_cases e : M.B a p = M.B b p
      · have r : M.B (M.add x a) p = M.B (M.add y b) p := by rw [M.lin,M.lin,e,h]
        exact and_congr (iff_of_true r e) (ih _ _ r _)
      · cases q : M.B y p <;> simp [M.lin,h,q,e]

def Complete := ∀ d, Quiet M A d → d = M.z

theorem inject (h : Complete M A) (u v : V) (e : Same M A u v) : u = v := by
  apply (cancel M u v).mp
  exact h _ fun a ha => by simp [M.lin,e a ha]

theorem readWord (h : Complete M A) (w t : List V) (x : V) (l : w.length = t.length)
    (r : ∀ a, A a → scan M a x w = scan M a x t) : w = t := by
  have eq (a : V) (ha : A a) := (scan_iff M a x x rfl w t).mp (r a ha)
  clear r
  induction w generalizing t with
  | nil => cases t <;> simp_all
  | cons u w ih =>
    cases t with
    | nil => simp at l
    | cons v t =>
      have e (a : V) (ha : A a) : M.B u a = M.B v a ∧ actors M a w = actors M a t := by
        simpa [actors] using eq a ha
      rw [inject M A h u v (fun a ha => (e a ha).1), ih t (by simpa using l) (fun a ha => (e a ha).2)]

theorem loop_effect (a d : V) (h : M.B a d = true) (x y : V) :
    Two.Graph M [a,d,M.add a d] x y ↔ M.B x a = true ∧ M.B x d = false ∧ x ≠ M.z ∧ y = x := by
  have ret : M.add (M.add (M.add x a) d) (M.add a d) = x := by
    apply M.sep
    intro p
    simp [M.lin]
  simp only [Two.Graph,ret,M.lin,right,h,M.alt,M.sym d a]
  cases M.B x a <;> cases M.B x d <;> simp

def Exact := ∀ w t : List V, w.length = t.length →
    (∃ x y, Two.Graph M w x y) →
    (∀ x y, Two.Graph M w x y ↔ Two.Graph M t x y) →
    (∀ x p, A p → scan M p x w = scan M p x t) → w = t

theorem panel : Exact M A ↔ Complete M A := by
  constructor
  · intro e d q
    apply Classical.byContradiction
    intro nd
    obtain ⟨a,h⟩ := hit M d nd
    let c := M.add a d
    have j : M.B c d = true := by simp [c,M.lin,h,M.alt]
    have k : M.add c d = a := by
      apply M.sep
      intro p
      simp [c,M.lin]
    have alt (x y : V) : Two.Graph M [a,d,c] x y ↔ Two.Graph M [c,d,a] x y := by
      have b := loop_effect M c d j x y
      rw [k] at b
      apply Iff.trans (loop_effect M a d h x y)
      apply Iff.trans _ b.symm
      cases u : M.B x d <;> simp [c,right,u]
    have ok : Two.Graph M [a,d,c] d d :=
      (loop_effect M a d h d d).mpr ⟨(M.sym d a).trans h,M.alt d,nd,rfl⟩
    have same (x p : V) (hp : A p) : scan M p x [a,d,c] = scan M p x [c,d,a] := by
      apply (scan_iff M p x x rfl _ _).mpr
      simp [actors,c,M.lin,q p hp]
    have eq := e [a,d,c] [c,d,a] rfl ⟨d,d,ok⟩ alt same
    have ac : a = c := (List.cons.inj eq).1
    have f := M.lin a d a
    change M.B c a = _ at f
    rw [← ac,M.alt,M.sym d a,h] at f
    contradiction
  · exact fun h w t l _ _ r => readWord M A h w t M.z l (r M.z)

theorem known (x : V) (nx : x ≠ M.z) :
    (∀ a b, M.B x a = true → M.B x b = true → Same M A a b → a = b) ↔
    (∀ d, Quiet M A d → M.B x d = false → d = M.z) := by
  constructor
  · intro k d q r
    obtain ⟨a,h⟩ := Two.sees M nx
    have u := k a (M.add a d) h (by simp [right,h,r])
      (fun p hp => by simp [M.lin,q p hp])
    apply M.sep
    intro p
    have v := M.lin a d p
    rw [← u] at v
    cases e : M.B a p <;> simp [e] at v <;> simp [v,M.empty]
  · intro k a b h j s
    apply (cancel M _ _).mp
    exact k _ (fun p hp => by simp [M.lin,s p hp]) (by simp [right,h,j])

end Acquire
#print axioms Acquire.scan_iff
#print axioms Acquire.inject
#print axioms Acquire.readWord
#print axioms Acquire.loop_effect
#print axioms Acquire.panel
#print axioms Acquire.known
