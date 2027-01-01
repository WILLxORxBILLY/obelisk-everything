import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Nodup
import Mathlib.Tactic

/-! Charged directed walks. The vertex type can be the subtype of states
reachable from the given start. Charges may be vectors of arbitrary size. -/
namespace R44
variable {X M : Type*} [AddCommGroup M]

/-- The list records departures only. Different charges on parallel edges
are permitted. No edge is selected by the definition. -/
inductive Walk (E : X → X → M → Prop) (x : X) : List X → X → M → Prop
  | nil : Walk E x [] x 0
  | snoc {y z : X} {l : List X} {a b : M} :
      Walk E x l y a → E y z b → Walk E x (l ++ [y]) z (a+b)

variable {E : X → X → M → Prop} {x y z : X} {l r : List X} {a b : M}

theorem one (h : E x y a) : Walk E x [x] y a := by
  simpa using (Walk.nil (E:=E) (x:=x)).snoc h

theorem join (h : Walk E x l y a) (g : Walk E y r z b) :
    Walk E x (l ++ r) z (a+b) := by
  induction g with
  | nil => simpa using h
  | snoc _ e ih => simpa [add_assoc] using ih.snoc e

theorem repeat_cycle (h : Walk E x l x a) (k : ℕ) :
    ∃ w, w.length = k * l.length ∧ Walk E x w x (k • a) := by
  induction k with
  | zero => exact ⟨[], by simp, by simpa using (Walk.nil (E:=E) (x:=x))⟩
  | succ k ih =>
    obtain ⟨w, hw, hq⟩ := ih
    exact ⟨w ++ l, by simp [hw, Nat.succ_mul], by simpa [succ_nsmul] using join hq h⟩

/-- Cut immediately before one departure from z, leaving the part before z
free of repetitions of z. -/
theorem split (h : Walk E x l y a) (hz : z ∈ l) :
    ∃ p q u v, l = p ++ q ∧ a = u + v ∧ z ∉ p ∧ Walk E x p z u ∧ Walk E z q y v := by
  induction h with
  | nil => simp at hz
  | @snoc y t l a b w e ih =>
    by_cases g : z ∈ l
    · obtain ⟨p,q,u,v,hl,ha,hp,h₁,h₂⟩ := ih g
      exact ⟨p,q ++ [y],u,v+b,by simp [hl],by simp [ha, add_assoc],hp,h₁,h₂.snoc e⟩
    · have hz' : z = y := by simpa [g] using hz
      subst z
      exact ⟨l,[y],a,b,rfl,rfl,g,w,one e⟩

def Closed (E : X → X → M → Prop) := ∀ x l a, Walk E x l x a → a = 0

def Simple (E : X → X → M → Prop) := ∀ x l a, Walk E x l x a → l.Nodup → a = 0

/-- Erasing simple zero cycles preserves the endpoints and the entire charge. -/
theorem erase (hs : Simple E) (h : Walk E x l y a) :
    ∃ p, Walk E x p y a ∧ p.Nodup ∧ y ∉ p := by
  induction h with
  | nil => exact ⟨[], .nil, by simp⟩
  | @snoc y t l a b _ e ih =>
    obtain ⟨p,hp,hnd,hfresh⟩ := ih
    have hn : (p ++ [y]).Nodup := by
      rw [List.nodup_append_comm]
      simpa using And.intro hfresh hnd
    by_cases g : t ∈ (p ++ [y])
    · obtain ⟨u,v,c,d,hl,ha,ht,h₁,h₂⟩ := split (hp.snoc e) g
      rw [hl] at hn
      rw [ha,hs t v d h₂ hn.of_append_right, add_zero]
      exact ⟨u,h₁,hn.of_append_left,ht⟩
    · exact ⟨p ++ [y],hp.snoc e,hn,g⟩

theorem zero_if_no_departure (h : Walk E x l x a) (g : x ∉ l) : a = 0 := by
  cases h with
  | nil => rfl
  | @snoc y _ l _ _ w e =>
    exfalso
    apply g
    rw [List.mem_append]
    clear g e
    suffices x ∈ l ∨ x = y by simpa
    induction w with
    | nil => exact Or.inr rfl
    | snoc _ _ ih => exact Or.inl (by simpa using ih)

theorem simple_test : Closed E ↔ Simple E := by
  refine ⟨fun h x l a w _ => h x l a w, fun h x l a w => ?_⟩
  obtain ⟨_,v,_,hn⟩ := erase h w
  exact zero_if_no_departure v hn

theorem finite_test [Fintype X] :
    Closed E ↔ ∀ x l a, Walk E x l x a → l.length ≤ Fintype.card X → a = 0 := by
  refine ⟨fun h x l a w _ => h x l a w, fun h => simple_test.mpr ?_⟩
  exact fun x l a w hn => h x l a w hn.length_le_card

def Reaches (E : X → X → M → Prop) (x y : X) := ∃ l a, Walk E x l y a

theorem reaches_self (E : X → X → M → Prop) (x : X) : Reaches E x x :=
  ⟨[],0,.nil⟩

theorem unique_return (h : Closed E) (w : Walk E x l y a)
    (v : Walk E x r y b) (g : Reaches E y x) : a = b := by
  obtain ⟨_,c,u⟩ := g
  exact add_right_cancel ((h _ _ _ (join w u)).trans (h _ _ _ (join v u)).symm)

/-- A root potential prices only edges internal to the root's SCC. -/
def Potential (E : X → X → M → Prop) (o : X) (f : X → M) :=
  ∀ x y a, Reaches E o x → E x y a → Reaches E y o → f y = f x + a

theorem price (h : Closed E) (o : X) : ∃ f, Potential E o f := by
  classical
  have ex : ∀ x, ∃ c, Reaches E o x → ∃ l, Walk E o l x c := by
    intro x
    by_cases hox : Reaches E o x
    · obtain ⟨l,c,w⟩ := hox
      exact ⟨c,fun _ => ⟨l,w⟩⟩
    · exact ⟨0,fun t => (hox t).elim⟩
  choose f hf using ex
  refine ⟨f,fun x y a g e r => ?_⟩
  obtain ⟨l,w⟩ := hf x g
  obtain ⟨_,v⟩ := hf y ⟨_,_,w.snoc e⟩
  exact unique_return h v (w.snoc e) r

theorem telescope {f : X → M} (p : Potential E x f) (h : Walk E x l y a)
    (g : Reaches E y x) : f y = f x + a := by
  induction h with
  | nil => simp
  | snoc w e ih =>
    rw [p _ _ _ ⟨_,_,w⟩ e g, ih, add_assoc]
    obtain ⟨_,_,u⟩ := g
    exact ⟨_,_,join (one e) u⟩

theorem potential_test : Closed E ↔ ∀ o, ∃ f, Potential E o f := by
  refine ⟨price, fun h x l a w => ?_⟩
  obtain ⟨f,hf⟩ := h x
  have e := telescope hf w (reaches_self E x)
  exact add_left_cancel (e.symm.trans (add_zero _).symm)

end R44

#print axioms R44.one
#print axioms R44.join
#print axioms R44.repeat_cycle
#print axioms R44.split
#print axioms R44.erase
#print axioms R44.zero_if_no_departure
#print axioms R44.simple_test
#print axioms R44.finite_test
#print axioms R44.reaches_self
#print axioms R44.unique_return
#print axioms R44.price
#print axioms R44.telescope
#print axioms R44.potential_test
