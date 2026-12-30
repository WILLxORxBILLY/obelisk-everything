import Guard
open Origin Motion
namespace Two
set_option autoImplicit false
variable {V : Type} (M : Rows V)

/-- Graph of a word on nonzero profiles, with misses omitted. -/
def Graph : List V → V → V → Prop
  | [], x, y => x ≠ M.z ∧ y = x
  | a :: w, x, y => M.B x a = true ∧ Graph w (M.add x a) y

def Spot (w : List V) (a b : V) :=
  ∃ x y, Graph M w x y ∧ M.B x a = true ∧ M.B y b = true

theorem live {w : List V} {x y : V} (p : Graph M w x y) : x ≠ M.z ∧ y ≠ M.z := by
  induction w generalizing x with
  | nil => simp only [Graph] at p; exact ⟨p.1,p.2.symm ▸ p.1⟩
  | cons a w ih =>
    rw [Graph] at p
    exact ⟨by rintro rfl; simp [M.empty] at p, (ih p.2).2⟩

theorem sees {x : V} (p : x ≠ M.z) : ∃ a, M.B x a = true := by
  obtain ⟨a,h⟩ := hit M x p
  exact ⟨a,(M.sym x a).trans h⟩

theorem paired {a b : V} (p : a ≠ M.z) (q : b ≠ M.z) : ∃ x, M.B x a = true ∧ M.B x b = true := by
  obtain ⟨x,i⟩ := hit M a p
  obtain ⟨y,j⟩ := hit M b q
  cases u : M.B x b with
  | true => exact ⟨x,i,u⟩
  | false =>
    cases v : M.B y a with
    | true => exact ⟨y,v,j⟩
    | false => exact ⟨M.add x y,by simp [M.lin,i,v],by simp [M.lin,u,j]⟩

theorem shift (w : List V) (a : V) :
    ∃ d : Bool, ∀ x y, Graph M w x y → M.B y a = (M.B x a ^^ d) := by
  induction w with
  | nil => exact ⟨false, fun x y p => by simp only [Graph] at p; simp [p.2]⟩
  | cons b w ih =>
    obtain ⟨d,h⟩ := ih
    refine ⟨M.B b a ^^ d, fun x y p => ?_⟩
    rw [Graph] at p
    rw [h _ _ p.2, M.lin, Bool.xor_assoc]

theorem last (w : List V) (p : w ≠ []) :
    ∃ a, ∀ x y, Graph M w x y → M.B y a = true := by
  induction w with
  | nil => contradiction
  | cons a w ih =>
    by_cases z : w = []
    · subst w
      refine ⟨a, fun x y h => ?_⟩
      simp only [Graph] at h
      simp [h.2.2,M.lin,M.alt,h.1]
    obtain ⟨b,q⟩ := ih z
    exact ⟨b, fun x y h => by rw [Graph] at h; exact q _ _ h.2⟩

/-- A missing input fails one linear test that every surviving input passes. -/
theorem guard (w : List V) (x : V) (n : x ≠ M.z) (p : ¬ ∃ y, Graph M w x y) :
    ∃ a, M.B x a = false ∧ ∀ u v, Graph M w u v → M.B u a = true := by
  induction w generalizing x with
  | nil => exact False.elim (p ⟨x,n,rfl⟩)
  | cons a w ih =>
    cases e : M.B x a with
    | false => exact ⟨a,e,fun u v h => by rw [Graph] at h; exact h.1⟩
    | true =>
      obtain ⟨b,i,j⟩ := ih (M.add x a) (Guard.nonzero M a x e)
        (by rintro ⟨y,h⟩; exact p ⟨y,e,h⟩)
      have pass (u v : V) (h : Graph M (a::w) u v) :
          (M.B u b ^^ M.B a b) = true := by
        rw [Graph] at h
        rw [← M.lin]; exact j _ _ h.2
      rw [M.lin] at i
      cases f : M.B a b with
      | false => exact ⟨b,by simpa [f] using i,fun u v h => by simpa [f] using pass u v h⟩
      | true =>
        refine ⟨M.add b a, by simpa [right,e,f] using i, fun u v h => ?_⟩
        have k := pass u v h
        rw [Graph] at h
        simpa [right,h.1,f] using k

/-- On a nonempty word an output test can complement any input test. -/
theorem complement (w : List V) (n : w ≠ []) (a : V) :
    ∃ b, ∀ x y, Graph M w x y → M.B y b = (!M.B x a) := by
  obtain ⟨d,k⟩ := shift M w a
  obtain ⟨l,j⟩ := last M w n
  cases d with
  | true => exact ⟨a,fun x y h => by simpa using k _ _ h⟩
  | false => exact ⟨M.add a l,fun x y h => by simp [right,k _ _ h,j _ _ h]⟩

def SameTest (w t : List V) := ∀ a b, Spot M w a b ↔ Spot M t a b
variable {w t : List V} {x y z : V}

theorem nz {a b : V} (e : M.B a b = true) : b ≠ M.z := by
  rintro rfl
  simp [M.sym a M.z,M.empty] at e

theorem domain (h : SameTest M w t) (g : Graph M w x y) : ∃ z, Graph M t x z := by
  have n := (live M g).1
  by_cases nil : w = []
  · subst w
    by_cases nt : t = []
    · subst t; exact ⟨y,g⟩
    obtain ⟨a,i⟩ := sees M n
    obtain ⟨u,v,k,_,_⟩ := (h a a).mp ⟨x,x,⟨n,rfl⟩,i,i⟩
    obtain ⟨b,r⟩ := complement M t nt u
    have vb : M.B v b = true := by simp [r u v k,M.alt]
    obtain ⟨s,j,l⟩ := paired M (live M k).1 (nz M vb)
    have sn : s ≠ M.z := by rintro rfl; simp [M.empty] at j
    obtain ⟨p,q,o,e,f⟩ := (h u b).mp ⟨s,s,⟨sn,rfl⟩,j,l⟩
    simp [r p q o,e] at f
  apply Classical.byContradiction
  intro no
  obtain ⟨a,i,j⟩ := guard M t x n no
  obtain ⟨b,r⟩ := complement M w nil a
  have yb : M.B y b = true := by simp [r x y g,i]
  obtain ⟨c,e⟩ := sees M n
  obtain ⟨u,v,k,_,l⟩ := (h c b).mp ⟨x,y,g,e,yb⟩
  obtain ⟨p,q,o,d,f⟩ := (h a b).mpr ⟨u,v,k,j u v k,l⟩
  simp [r p q o,d] at f

theorem diagonal (g : Graph M w x y) (a : V) (e : M.B x a = true) :
    Spot M w a a ↔ M.B y a = true := by
  constructor
  · rintro ⟨u,v,h,i,j⟩
    obtain ⟨d,k⟩ := shift M w a
    simpa [k x y g,e,k u v h,i] using j
  · exact fun p => ⟨x,y,g,e,p⟩

theorem value (h : SameTest M w t) (g : Graph M w x y) (k : Graph M t x z) : y = z := by
  have eq (a : V) (e : M.B x a = true) : M.B y a = M.B z a := by
    have j := (diagonal M g a e).symm.trans ((h a a).trans (diagonal M k a e))
    cases i : M.B y a <;> cases l : M.B z a <;> simp_all
  apply M.sep
  intro a
  cases b : M.B x a with
  | true => exact eq a b
  | false =>
    obtain ⟨c,i⟩ := sees M (live M g).1
    have l := eq (M.add a c) (by simp [right,b,i])
    simp only [right, eq c i] at l
    cases e : M.B z c <;> simp [e] at l <;> exact l

theorem exact_graph (u v : List V) :
    SameTest M u v ↔ ∀ x y, Graph M u x y ↔ Graph M v x y := by
  constructor
  · intro h x y
    constructor
    · intro g
      obtain ⟨z,k⟩ := domain M h g
      rw [value M h g k]
      exact k
    · intro g
      have r : SameTest M v u := fun a b => (h a b).symm
      obtain ⟨z,k⟩ := domain M r g
      rw [value M r g k]
      exact k
  · intro e a b
    simp only [Spot,e]

theorem outside (a b : V) (w : List V) :
    Spot M w a b ↔ ∃ u v, Graph M (a :: (w ++ [b])) u v := by
  have endstep (t : List V) (x : V) :
      (∃ v, Graph M (t ++ [b]) x v) ↔ ∃ y, Graph M t x y ∧ M.B y b = true := by
    induction t generalizing x with
    | nil =>
      simp only [List.nil_append,Graph]
      constructor
      · rintro ⟨_,h,_⟩
        exact ⟨x,⟨by rintro rfl; simp [M.empty] at h,rfl⟩,h⟩
      · rintro ⟨y,⟨_,rfl⟩,i⟩
        exact ⟨_,i,Guard.nonzero M _ _ i,rfl⟩
    | cons c t ih =>
      simp only [List.cons_append,Graph,exists_and_left,ih,and_assoc]
  constructor
  · rintro ⟨x,y,g,i,j⟩
    let u := M.add x a
    have ua : M.B u a = true := by simp [u,M.lin,M.alt,i]
    have ux : M.add u a = x := by
      apply M.sep
      intro b
      simp [u,M.lin]
    obtain ⟨v,r⟩ := (endstep w (M.add u a)).mpr ⟨y,ux.symm ▸ g,j⟩
    exact ⟨u,v,ua,r⟩
  · rintro ⟨u,v,g⟩
    rw [Graph] at g
    obtain ⟨y,r,j⟩ := (endstep w _).mp ⟨v,g.2⟩
    exact ⟨_,y,r,by simp [M.lin,g.1,M.alt],j⟩

end Two
#print axioms Two.guard
#print axioms Two.complement
#print axioms Two.domain
#print axioms Two.value
#print axioms Two.exact_graph
#print axioms Two.outside
