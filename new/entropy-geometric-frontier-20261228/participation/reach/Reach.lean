import Std

/-! Deletion witnesses for arbitrary directed command systems carrying
the binary discrepancy update of a transvection. The head of a list
is the LAST command. The empty sublist is allowed. -/
set_option autoImplicit false

namespace Participation
variable {A X : Type}
structure System (A X : Type) where
  tick : A → X → X
  read : X → A → Bool
  edge : A → A → Bool
  rule : ∀ a x s, read (tick a x) s = (read x s ^^ (read x a && edge a s))

variable (P : System A X) (x y : X)

def heard (w : List A) (s : A) : Bool :=
  P.read (w.foldr P.tick x) s ^^ P.read (w.foldr P.tick y) s

def path : List A → A → Prop
  | [], s => (P.read x s ^^ P.read y s) = true
  | a::w, s => P.edge a s = true ∧ path w a

private theorem flip (b c d e f : Bool) :
    ((b ^^ (c && f)) ^^ (d ^^ (e && f))) = ((b ^^ d) ^^ ((c ^^ e) && f)) := by
  cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem propagate (a s : A) (w : List A) :
    heard P x y (a::w) s =
      (heard P x y w s ^^ (heard P x y w a && P.edge a s)) := by
  simp only [heard, List.foldr_cons, P.rule]
  exact flip _ _ _ _ _

theorem extract (w : List A) (s : A) (h : heard P x y w s = true) :
    ∃ u, u.Sublist w ∧ path P x y u s := by
  induction w generalizing s with
  | nil => exact ⟨[],List.Sublist.refl _,h⟩
  | cons a w ih =>
    rw [propagate] at h
    cases es : heard P x y w s with
    | true =>
      obtain ⟨u,hu,e⟩ := ih s es
      exact ⟨u,hu.cons a,e⟩
    | false =>
      simp [es] at h
      obtain ⟨u,hu,e⟩ := ih a h.1
      exact ⟨a::u,hu.cons_cons a,h.2,e⟩

theorem realize (w : List A) (s : A) (h : path P x y w s) :
    ∃ u, u.Sublist w ∧ heard P x y u s = true := by
  induction w generalizing s with
  | nil => exact ⟨[],List.Sublist.refl _,h⟩
  | cons a w ih =>
    rw [path] at h
    obtain ⟨u,hu,e⟩ := ih a h.2
    cases es : heard P x y u s with
    | true => exact ⟨u,hu.cons a,es⟩
    | false =>
      refine ⟨a::u,hu.cons_cons a,?_⟩
      rw [propagate,e,es,h.1]
      rfl

theorem window (w : List A) (s : A) :
    (∃ u, u.Sublist w ∧ heard P x y u s = true) ↔
      ∃ u, u.Sublist w ∧ path P x y u s := by
  constructor
  · rintro ⟨u,h,p⟩
    obtain ⟨v,k,q⟩ := extract P x y u s p
    exact ⟨v,k.trans h,q⟩
  · rintro ⟨u,h,p⟩
    obtain ⟨v,k,q⟩ := realize P x y u s p
    exact ⟨v,k.trans h,q⟩

theorem admission (allowed : List A → Prop)
    (down : ∀ u w : List A, u.Sublist w → allowed w → allowed u) (s : A) :
    (∃ w, allowed w ∧ heard P x y w s = true) ↔
      ∃ w, allowed w ∧ path P x y w s := by
  constructor
  · rintro ⟨w,h,p⟩
    obtain ⟨u,k,q⟩ := extract P x y w s p
    exact ⟨u,down u w k h,q⟩
  · rintro ⟨w,h,p⟩
    obtain ⟨u,k,q⟩ := realize P x y w s p
    exact ⟨u,down u w k h,q⟩

theorem horizon (use : A → Prop) (n : Nat) (s : A) :
    (∃ w : List A, (w.length ≤ n ∧ ∀ a ∈ w, use a) ∧ heard P x y w s = true) ↔
      ∃ w : List A, (w.length ≤ n ∧ ∀ a ∈ w, use a) ∧ path P x y w s := by
  apply admission
  intro u w k h
  exact ⟨Nat.le_trans k.length_le h.1,fun a ha => h.2 a (k.subset ha)⟩

/-- At first possible length there is no cancellation. -/
theorem first (w : List A) (s : A)
    (short : ∀ u : List A, u.Sublist w → path P x y u s → w.length ≤ u.length) :
    heard P x y w s = true ↔ path P x y w s := by
  constructor
  · intro h
    obtain ⟨u,k,q⟩ := extract P x y w s h
    exact k.eq_of_length_le (short u k q) ▸ q
  · intro h
    obtain ⟨u,k,q⟩ := realize P x y w s h
    obtain ⟨v,l,e⟩ := extract P x y u s q
    have b := short v (l.trans k) e
    exact k.eq_of_length_le (Nat.le_trans b l.length_le) ▸ q

/-- For the sequential diagnostic walk only, commands are listed
    in chronological order. Log the pre-command activeness bit on
    the selected boundary and nothing for all other commands. -/
def log (atCut : A → Bool) : X → List A → List Bool
  | _, [] => []
  | z, a::w =>
    let later := log atCut (P.tick a z) w
    if atCut a then P.read z a :: later else later

def agree (inside : A → Prop) : Prop :=
  ∀ i, inside i → P.read x i = P.read y i

/-- Equal initial inner readings plus the same boundary bits
    determine the inner readings after every prefix. -/
theorem boundary (inside : A → Prop) (atCut : A → Bool)
    (split : ∀ a i, inside i → P.edge a i = true → inside a ∨ atCut a = true)
    (w : List A) (h : agree P x y inside)
    (bits : log P atCut x w = log P atCut y w) :
    ∀ u : List A, u <+: w →
       agree P (u.foldl (fun z a => P.tick a z) x)
         (u.foldl (fun z a => P.tick a z) y) inside := by
  induction w generalizing x y with
  | nil =>
    intro u hu
    have e : u = [] := by simpa using hu
    subst u
    exact h
  | cons a w ih =>
    have tail : log P atCut (P.tick a x) w = log P atCut (P.tick a y) w := by
      cases f : atCut a <;> simp [log,f] at bits <;> first | exact bits | exact bits.2
    have step : agree P (P.tick a x) (P.tick a y) inside := by
      intro i hi
      rw [P.rule,P.rule,h i hi]
      cases e : P.edge a i with
      | false => simp
      | true =>
        rcases split a i hi e with yes|cut
        · rw [h a yes]
        · simp [log,cut] at bits
          rw [bits.1]
    intro u hu
    cases u with
    | nil => exact h
    | cons b t =>
      obtain ⟨v,hv⟩ := hu
      have z : b = a ∧ t ++ v = w := by simpa using hv
      have eb := z.1
      subst b
      exact ih _ _ step tail t ⟨v,z.2⟩

#print axioms first
#print axioms boundary
#print axioms propagate
#print axioms extract
#print axioms realize
#print axioms window
#print axioms admission
#print axioms horizon
end Participation
