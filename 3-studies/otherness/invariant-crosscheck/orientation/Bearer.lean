import Outside
namespace Bearer
open Classical
variable {I : Type} (B : I → I → Bool)

def Bears (x y z : I) := ∀ t, B z t = (B x t ^^ B y t)
def Local (x y : I) := ∀ L : List I, ∃ z, ∀ t ∈ L, B z t = (B x t ^^ B y t)
def Rich := ∀ (L : List I) (f : I → Bool), ∃ z, z ∉ L ∧ ∀ t ∈ L, B z t = f t

-- Each place is a finite tree. Only direct child incidence counts.
inductive Place where
  | node : List Place → Place
open Place
def kids : Place → List Place | node l => l
noncomputable def edge (x y : Place) : Bool := decide (x ∈ kids y ∨ y ∈ kids x)

theorem small {x y : Place} (h : x ∈ kids y) : sizeOf x < sizeOf y := by
  cases y with
  | node l =>
    exact Nat.lt_trans (List.sizeOf_lt_of_mem h)
      (show sizeOf (kids (node l)) < sizeOf (node l) by simp [kids])

theorem silent (x : Place) : edge x x = false := by
  have n : x ∉ kids x := fun a => Nat.lt_irrefl _ (small a)
  simp [edge,n]

theorem symmetric (x y : Place) : edge x y = edge y x := by
  simp [edge, or_comm]

theorem rich : Rich edge := by
  intro L f
  let p := node L
  let z := node (p :: L.filter f)
  have pz : sizeOf p < sizeOf z := small (x := p) (y := z) (by simp [z,kids])
  have lt : ∀ t ∈ L, sizeOf t < sizeOf p := fun t h => small (y := p) h
  refine ⟨z,fun h => Nat.lt_asymm pz (lt z h),?_⟩
  intro t ht
  have ne : t ≠ p := fun e => Nat.ne_of_lt (lt t ht) (congrArg sizeOf e)
  have no : z ∉ kids t := fun h => Nat.lt_asymm (Nat.lt_trans (lt t ht) pz) (small h)
  unfold edge
  simp only [no,false_or]
  simp [z,kids,ne,ht]

theorem localAll (h : Rich B) (x y : I) : Local B x y := by
  intro L
  obtain ⟨z,_,e⟩ := h L (fun t => B x t ^^ B y t)
  exact ⟨z,e⟩

theorem never (s : ∀ x y, B x y = B y x) (h : Rich B) (x y z : I) :
    ¬ Bears B x y z := by
  obtain ⟨t,_,e⟩ := h [x,y,z] (fun _ => true)
  intro a
  have b := a t
  rw [s z t,s x t,s y t,e z (by simp),e x (by simp),e y (by simp)] at b
  contradiction

theorem separated (s : ∀ x y, B x y = B y x) (h : Rich B)
    {x y : I} (n : x ≠ y) : B x ≠ B y := by
  obtain ⟨t,_,e⟩ := h [x,y] (fun u => decide (u = x))
  intro g
  have a := congrFun g t
  rw [s x t,s y t,e x (by simp),e y (by simp)] at a
  simp [Ne.symm n] at a

theorem outside (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    (h : Rich B) : Outside.Third B := by
  intro x y p
  have n : x ≠ y := by intro e; rw [e,d] at p; contradiction
  obtain ⟨t,k,e⟩ := h [x,y] (fun u => decide (u = x))
  simp at k
  refine ⟨t,separated B s h k.1,separated B s h k.2,?_⟩
  rw [s x t,s y t,e x (by simp),e y (by simp)]
  simp [Ne.symm n]

theorem counter :
    (∃ x y, edge x y = true) ∧ Outside.Third edge ∧
    Outside.K (Outside.K edge) = edge ∧
    (∀ x y, Local edge x y) ∧ (∀ x y z, ¬ Bears edge x y z) ∧ ¬ Outside.Closed edge := by
  let a := node []
  obtain ⟨b,_,e⟩ := rich [a] (fun _ => true)
  have p : edge b a = true := e a (by simp)
  have o := outside edge symmetric silent rich
  refine ⟨⟨b,a,p⟩,o,(Outside.roundtrip edge symmetric silent).mpr o,
    localAll edge rich,never edge symmetric rich,?_⟩
  intro c
  obtain ⟨z,h⟩ := c b a p
  exact never edge symmetric rich b a z h
end Bearer
#print axioms Bearer.counter

namespace Bearer
variable {I : Type} (B : I → I → Bool)
def Together (x y z : I) := B x z = true ∧ B y z = true
def UniqueProfile := ∀ a b, B a b = true → ∀ c d,
  Together B a b c → Together B a b d → B c = B d

theorem triangle (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    {x y z : I} (p : B x y = true) (a : Bears B x y z) : Together B x y z := by
  unfold Together
  rw [s x z,s y z,a x,a y,d x,d y,s y x,p]
  exact ⟨rfl,rfl⟩

theorem overlap (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    {x y z t : I} (p : B x y = true) (a : Bears B x y z)
    (n : B x t ≠ B y t) :
    (Together B x z y ∧ Together B x z t) ∨ (Together B y z x ∧ Together B y z t) := by
  obtain ⟨u,v⟩ := triangle B s d p a
  have r : B z t = true := by
    rw [a]
    revert n
    cases B x t <;> cases B y t <;> decide
  cases e : B x t with
  | true => exact Or.inl ⟨⟨p,(s z y).trans v⟩,e,r⟩
  | false =>
    have g : B y t = true := by cases f : B y t with
      | true => rfl
      | false => exact False.elim (n (e.trans f.symm))
    exact Or.inr ⟨⟨(s y x).trans p,(s z x).trans u⟩,g,r⟩

theorem impossible (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    (u : UniqueProfile B) (o : Outside.Third B) {x y : I} (p : B x y = true)
    (z : I) : ¬ Bears B x y z := by
  intro a
  obtain ⟨t,m,n,g⟩ := o x y p
  obtain ⟨r,v⟩ := triangle B s d p a
  rcases overlap B s d p a g with k|k
  · exact n (u x z r t y k.2 k.1)
  · exact m (u y z v t x k.2 k.1)

-- Logical identity of the whole profile only. Positions need not coincide.
theorem unique {x y z w : I} (a : Bears B x y z) (b : Bears B x y w) :
    ∀ t, B z t = B w t := fun t => (a t).trans (b t).symm

-- A local match can avoid every profile on a prescribed finite list.
theorem escape {x y : I} (l : Local B x y) (n : ∀ z, ¬ Bears B x y z)
    (C L : List I) : ∃ z, (∀ t ∈ L, B z t = (B x t ^^ B y t)) ∧
      ∀ c ∈ C, B z ≠ B c := by
  classical
  induction C generalizing L with
  | nil =>
    obtain ⟨z,g⟩ := l L
    exact ⟨z,g,by simp⟩
  | cons c cs ih =>
    have h : ∃ t, B c t ≠ (B x t ^^ B y t) := by
      apply Classical.byContradiction
      intro bad
      exact n c (fun t => Classical.byContradiction fun e => bad ⟨t,e⟩)
    obtain ⟨t,k⟩ := h
    obtain ⟨z,a,b⟩ := ih (t::L)
    refine ⟨z,fun u m => a u (by simp [m]),?_⟩
    intro w e
    rcases List.mem_cons.mp e with rfl|r
    · intro eq
      exact k ((congrFun eq t).symm.trans (a t (by simp)))
    · exact b w r
end Bearer
#print axioms Bearer.impossible
#print axioms Bearer.escape

namespace Bearer
variable {I : Type} (B : I → I → Bool)
theorem boundary (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false)
    (u : UniqueProfile B) {x y z : I} (p : B x y = true) (c : Together B x y z) :
    Bears B x y z ↔ ∀ t, B t ≠ B x → B t ≠ B y → B t ≠ B z →
      B x t = false ∧ B y t = false ∧ B z t = false := by
  constructor
  · intro a t m n o
    have e : B x t = B y t := by
      apply Classical.byContradiction
      intro g
      rcases overlap B s d p a g with k|k
      · exact n (u x z c.1 t y k.2 k.1)
      · exact m (u y z c.2 t x k.2 k.1)
    rw [a t,← e]
    cases f : B x t with
    | false => exact ⟨rfl,rfl,rfl⟩
    | true => exact False.elim (o (u x y p t z ⟨f,e.symm.trans f⟩ c))
  · intro h t
    by_cases m : B t = B x
    · rw [s z t,s x t,s y t,m,d x,p,c.1]
      rfl
    by_cases n : B t = B y
    · rw [s z t,s x t,s y t,n,d y,s y x,p,c.2]
      rfl
    by_cases o : B t = B z
    · rw [s z t,s x t,s y t,o,d z,s z x,s z y,c.1,c.2]
      rfl
    obtain ⟨a,b,k⟩ := h t m n o
    rw [a,b,k]
    rfl
end Bearer
#print axioms Bearer.boundary
