import Gates

/- Simultaneously expand the product of any output list of a shared program.
   The same tree works for every test function on X. -/
namespace Passage
open ForkBeal
set_option autoImplicit false
variable {X I : Type} {A : Bank X} {u v p f h : Wire X} {s w : Nat}

def wireXor (a b : Wire X) : Wire X := fun x => a x ^^ b x
def mask : List (Wire X) → Wire X
  | [] => fun _ => true
  | a::l => change a (mask l)
def Ready (A : Bank X) (l : List (Wire X)) := ∀ a ∈ l, Free A a

theorem pushReady {l : List (Wire X)} (a : Free A u) (b : Ready A l) :
    Ready A (u::l) := by
  intro v hv
  rcases List.mem_cons.mp hv with rfl|hv
  · exact a
  · exact b v hv

theorem eliminate (q : Free (adjoin A p) f) :
    Free A f ∨ ∃ a, Free A a ∧ f = wireXor p a := by
  induction q with
  | raw h =>
    rcases h with h|rfl
    · exact .inl (.raw h)
    · exact .inr ⟨_,.bit false,by funext x; simp [wireXor]⟩
  | bit b => exact .inl (.bit b)
  | @other u v _ _ l r =>
    rcases l with l|⟨a,ha,rfl⟩ <;> rcases r with r|⟨b,hb,rfl⟩
    · exact .inl (l.other r)
    · refine .inr ⟨_,l.other hb,?_⟩
      funext x; simp only [wireXor]; cases u x <;> cases p x <;> cases b x <;> rfl
    · refine .inr ⟨_,ha.other r,?_⟩
      funext x; simp only [wireXor]; cases v x <;> cases p x <;> cases a x <;> rfl
    · left
      have e : (fun x => wireXor p a x ^^ wireXor p b x) = wireXor a b := by
        funext x; simp only [wireXor]; cases a x <;> cases b x <;> cases p x <;> rfl
      rw [e]; exact ha.other hb

theorem pivot {l : List (Wire X)} (r : Ready (adjoin A p) l) :
    Ready A l ∨ ∃ a t, Free A a ∧ Ready A t ∧ t.length + 1 = l.length ∧
      mask l = change (wireXor p a) (mask t) := by
  induction l with
  | nil => exact .inl (by simp [Ready])
  | cons b l ih =>
    have left := eliminate (r b (by simp))
    have right := ih (fun c h => r c (List.mem_cons_of_mem _ h))
    rcases right with ok|⟨a,t,ha,ht,len,eq⟩
    · rcases left with hb|⟨a,ha,rfl⟩
      · exact .inl (pushReady hb ok)
      · exact .inr ⟨a,l,ha,ok,rfl,rfl⟩
    · right
      rcases left with hb|⟨c,hc,rfl⟩
      · refine ⟨a,b::t,ha,pushReady hb ht,by simp [len],?_⟩
        rw [mask,eq,mask]
        funext x; exact Bool.and_left_comm _ _ _
      · refine ⟨a,wireXor (wireXor a c) (fun _ => true)::t,ha,
          pushReady ((ha.other hc).other (.bit true)) ht,by simp [len],?_⟩
        rw [mask,eq,mask]
        funext x; simp only [change,wireXor]
        cases p x <;> cases a x <;> cases c x <;> cases mask t x <;> rfl

/-- The long child has one additional factor. The short child has none extra. -/
theorem unpay (hu : Free A u) (hv : Free A v) {l : List (Wire X)}
    (r : Ready (adjoin A (change u v)) l) :
    ∃ a b, Ready A a ∧ Ready A b ∧ a.length = l.length + 1 ∧ b.length = l.length ∧
      mask l = wireXor (mask a) (mask b) := by
  rcases pivot r with ok|⟨c,t,hc,ht,len,eq⟩
  · refine ⟨(fun _ => false)::l,l,pushReady (.bit false) ok,ok,rfl,rfl,?_⟩
    funext x; simp [wireXor,mask,change]
  · refine ⟨u::v::t,c::t,pushReady hu (pushReady hv ht),pushReady hc ht,
      by simp [len],len,?_⟩
    rw [eq]
    funext x; simp only [wireXor,mask,change]
    cases u x <;> cases v x <;> cases c x <;> cases mask t x <;> rfl

inductive Expansion (A : Bank X) : Nat → Nat → Wire X → Prop where
  | leaf {l : List (Wire X)} (r : Ready A l) : Expansion A 0 l.length (mask l)
  | node {s w : Nat} {f h : Wire X} (a : Expansion A s (w+1) f)
    (b : Expansion A s w h) : Expansion A (s+1) w (wireXor f h)

theorem prepend (hu : Free A u) (hv : Free A v)
    (e : Expansion (adjoin A (change u v)) s w f) : Expansion A (s+1) w f := by
  induction e with
  | leaf r =>
    obtain ⟨a,b,ra,rb,la,lb,eq⟩ := unpay hu hv r
    rw [eq]
    exact .node (la ▸ Expansion.leaf ra) (lb ▸ Expansion.leaf rb)
  | node _ _ l r => exact .node l r

theorem tree {O : I → Wire X} (prog : Can A s O) (js : List I) :
    Expansion A s js.length (mask (js.map O)) := by
  induction prog with
  | @done A O m =>
    have r : Ready A (js.map O) := by
      intro u hu
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp hu
      exact m i
    simpa only [List.length_map] using Expansion.leaf r
  | pay a b _ ih => exact prepend a b ih

variable [Fintype X]
def answer (g : X → K) (u : Wire X) : K := ∑ x, cut g u x

theorem plus (g : X → K) (u v : Wire X) :
    answer g (wireXor u v) = answer g u + answer g v := by
  have e (a b : Bool) : value (a ^^ b) = value a + value b := by decide +revert
  simp only [answer,cut,wireXor,e,mul_add,Finset.sum_add_distrib]

theorem gone {l : List (Wire X)} (r : Ready A l) {g : X → K}
    (p : Silent A l.length g) : answer g (mask l) = 0 := by
  induction l generalizing g with
  | nil => simpa [answer,mask,cut,value] using (show ∑ x, g x = 0 from p)
  | cons u l ih =>
    have q := cutFree p (r u (by simp))
    unfold answer
    rw [mask,pairCut]
    exact ih (fun a ha => r a (List.mem_cons_of_mem _ ha)) q

theorem vanished (e : Expansion A s w f) {g : X → K}
    (p : Silent A (w+s) g) : answer g f = 0 := by
  induction e with
  | leaf r => exact gone r p
  | @node s w _ _ _ _ ih jh =>
    rw [plus,ih (by rw [Nat.add_right_comm w 1 s]; exact p),jh (reduce p),add_zero]

/-- A single list, independent of the test g. -/
theorem frontier (e : Expansion A s w f) :
    ∃ l, Ready A l ∧ l.length = w+s ∧ ∀ g, (∀ d < w+s, Silent A d g) →
      answer g f = answer g (mask l) := by
  induction e with
  | @leaf l r => exact ⟨l,r,rfl,fun _ _ => rfl⟩
  | @node s w _ _ _ b ih _ =>
    obtain ⟨l,r,len,eq⟩ := ih
    refine ⟨l,r,by omega,?_⟩
    intro g p
    rw [plus,vanished b (p _ (by omega)),add_zero]
    exact eq _ (fun d h => p d (by omega))

#print axioms pivot
#print axioms unpay
#print axioms tree
#print axioms vanished
#print axioms frontier
end Passage
