import Std
set_option autoImplicit false
namespace Price
variable {X : Type}
abbrev Read (X : Type) := X → Bool
abbrev Lib (X : Type) := Read X → Prop

structure Free (L : Lib X) : Prop where
  zero : L (fun _ => false)
  one : L (fun _ => true)
  xor : ∀ a b, L a → L b → L (fun x => a x ^^ b x)

-- All free XORs after adding the shared product a*b.
def plus (L : Lib X) (a b : Read X) : Lib X :=
  fun g => L g ∨ ∃ f, L f ∧ g = (fun x => f x ^^ (a x && b x))

theorem Free.extend {L : Lib X} (h : Free L) (a b : Read X) :
    Free (plus L a b) := by
  refine ⟨Or.inl h.zero, Or.inl h.one,?_⟩
  rintro p q (hp|⟨f,hf,rfl⟩) (hq|⟨g,hg,rfl⟩)
  · exact Or.inl (h.xor _ _ hp hq)
  · refine Or.inr ⟨_,h.xor _ _ hp hg,?_⟩
    funext x
    dsimp only
    cases p x <;> cases g x <;> cases a x <;> cases b x <;> rfl
  · refine Or.inr ⟨_,h.xor _ _ hf hq,?_⟩
    funext x
    dsimp only
    cases f x <;> cases q x <;> cases a x <;> cases b x <;> rfl
  · left
    have eq : (fun x => (f x ^^ (a x && b x)) ^^ (g x ^^ (a x && b x))) =
        (fun x => f x ^^ g x) := by
      funext x
      cases f x <;> cases g x <;> cases a x <;> cases b x <;> rfl
    rw [eq]
    exact h.xor _ _ hf hg

def Matches (l : List (Read X)) (y p : X) := ∀ f ∈ l, f y = f p

def Sep (L : Lib X) (r : Nat) (p : X) (Y : X → Prop) :=
  ∃ l : List (Read X), l.length ≤ r ∧ (∀ f ∈ l, L f) ∧ ∀ y, Y y → ¬ Matches l y p

inductive Can (r : Nat) (p : X) (Y : X → Prop) : Lib X → Nat → Prop where
  | out {L k} : Sep L r p Y → Can r p Y L k
  | pay {L k} (a b : Read X) : L a → L b → Can r p Y (plus L a b) k →
      Can r p Y L (k+1)

variable {L : Lib X} {p : X} {Y : X → Prop} {a b : Read X} {r k : Nat}

-- Fixing one input makes every use of this gate free on that slice.
theorem cut (h : Free L) (hb : L b) (p : X) (l : List (Read X))
    (valid : ∀ f ∈ l, plus L a b f) :
    ∃ t : List (Read X), t.length = l.length ∧ (∀ f ∈ t, L f) ∧
      ∀ y, a y = a p → Matches t y p → Matches l y p := by
  induction l with
  | nil => exact ⟨[],rfl,by simp,fun _ _ e => e⟩
  | cons f l ih =>
    obtain ⟨t,sz,ok,agree⟩ := ih (fun g eg => valid g (by simp [eg]))
    have localize : ∃ g, L g ∧ ∀ y, a y = a p → f y = g y := by
      rcases valid f (by simp) with hf | ⟨u,hu,rfl⟩
      · exact ⟨f,hf,fun _ _ => rfl⟩
      cases e : a p with
      | false => exact ⟨u,hu,fun y eq => by simp [eq]⟩
      | true => exact ⟨_,h.xor _ _ hu hb,fun y eq => by simp [eq]⟩
    obtain ⟨g,hg,rel⟩ := localize
    refine ⟨g::t,by simp [sz],by simp only [List.forall_mem_cons]; exact ⟨hg,ok⟩,?_⟩
    intro y eq same z mem
    rcases List.mem_cons.mp mem with rfl|mem
    · exact (rel y eq).trans ((same g (by simp)).trans (rel p rfl).symm)
    · exact agree y eq (fun u m => same u (List.mem_cons_of_mem _ m)) z mem

theorem lower (h : Free L) (ok : Can r p Y L k) : Sep L (r+k) p Y := by
  induction ok with
  | out v =>
    obtain ⟨l,s,t,w⟩ := v
    exact ⟨l,by omega,t,w⟩
  | pay a b ha hb _ ih =>
    obtain ⟨l,s,t,w⟩ := ih (h.extend a b)
    obtain ⟨v,e,g,d⟩ := cut h hb p l t
    refine ⟨a::v,by simp only [List.length_cons]; omega,?_,?_⟩
    · simp only [List.forall_mem_cons]; exact ⟨ha,g⟩
    intro y hy m
    exact w y hy (d y (m a (by simp)) (fun f hf => m f (List.mem_cons_of_mem _ hf)))

def checkAt (p : X) (a : Read X) : Read X := fun y => a y == a p

theorem check_ok (h : Free L) (ha : L a) : L (checkAt p a) := by
  unfold checkAt
  cases e : a p with
  | true => simpa [e] using ha
  | false => simpa [e] using h.xor a _ ha h.one

theorem upper (h : Free L) (pos : 1 ≤ r) (v : Sep L (r+k) p Y) : Can r p Y L k := by
  induction k generalizing L with
  | zero => exact .out v
  | succ k ih =>
    obtain ⟨l,sz,ok,sep⟩ := v
    match l with
    | [] => exact .out ⟨[],by simp,ok,sep⟩
    | [a] => exact .out ⟨[a],by simpa using pos,ok,sep⟩
    | a::b::t =>
      let u := checkAt p a
      let v := checkAt p b
      let g := fun y => u y && v y
      apply Can.pay u v (check_ok h (ok a (by simp))) (check_ok h (ok b (by simp)))
      apply ih (h.extend u v)
      refine ⟨g::t,?_,?_,?_⟩
      · simp only [List.length_cons] at sz ⊢
        omega
      · intro f hf
        rcases List.mem_cons.mp hf with rfl | hf
        · exact Or.inr ⟨_,h.zero,by simp [g]⟩
        · exact Or.inl (ok _ (by simp [hf]))
      · intro y hy eq
        have m := eq g (by simp)
        simp [g,u,v,checkAt] at m
        apply sep y hy
        intro f mem
        simp only [List.mem_cons] at mem
        rcases mem with rfl|rfl|mem
        · exact m.1
        · exact m.2
        · exact eq f (List.mem_cons_of_mem _ mem)

theorem price (h : Free L) (pos : 1 ≤ r) : Can r p Y L k ↔ Sep L (r+k) p Y :=
  ⟨lower h,upper h pos⟩
#print axioms price
end Price
