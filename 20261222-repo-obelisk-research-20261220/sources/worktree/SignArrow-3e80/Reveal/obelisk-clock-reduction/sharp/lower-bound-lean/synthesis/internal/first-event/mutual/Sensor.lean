import FirstEvent

namespace Sensor
open Line
abbrev S := Origin.Signal
abbrev Rule := X → X → S
def base : X := (0,false)
def rev (x : X) : X := ((if x.2 then 1 else 0)-x.1,x.2)
lemma back : Function.Involutive rev := by rintro ⟨m,c⟩;cases c <;> simp [rev]
lemma rename (x : X) (b : Bool) : rev (pair b x) = pair (!b) (rev x) := by
  rcases x with ⟨m,c⟩;cases c <;> cases b <;> simp [rev,pair]
lemma different (x : X) : pair false x ≠ pair true x := by simp [pair];omega
def emit (x y : X) : S :=
  if y = pair false x then some false else if y = pair true x then some true else none
lemma names (x y : X) (b : Bool) : emit x y = some b ↔ y = pair b x := by
  unfold emit
  have ne := different x
  cases b <;> split_ifs <;> simp_all
lemma options {s t : S} (e : ∀ b, s = some b ↔ t = some b) : s = t := by
  cases s with
  | some b => exact ((e b).mp rfl).symm
  | none => cases t with
    | none => rfl
    | some b => exact (e b).mpr rfl
theorem reciprocal (x y : X) : emit x y = emit y x := by
  apply options;intro b;rw [names,names]
  exact ⟨fun e => by rw [e,(perfect b).1 _],fun e => by rw [e,(perfect b).1 _]⟩
theorem independent {Y : Type} (f : X → X → Y)
    (g : ∀ u v, sym u → sym v → ∀ x y, f (u x) (v y) = f x y)
    (x y z w : X) : f x y = f z w := by
  have e : sym id := ⟨Function.bijective_id,fun _ _ => rfl⟩
  exact (noOrigin (fun t => f t y) (fun u h t => g u id h e t y) x z).trans
    (noOrigin (f z) (fun v h t => g id v e h z t) y w)
structure Valid (f : Rule) : Prop where
  sound : ∀ x y b, f x y = some b → y = pair b x
  natural : ∀ u, sym u → ∀ x y, f (u x) (u y) = f x y
  exchange : ∀ x y, f (rev x) (rev y) = Origin.Flip (f x y)
theorem ready : Valid emit := by
  refine ⟨fun x y b => (names x y b).mp,?_,?_⟩
  · intro u hu x y;apply options;intro b
    rw [names,names,← hu.2,hu.1.1.eq_iff]
  · intro x y;apply options;intro b
    have o : ∀ s, Origin.Flip s = some b ↔ s = some (!b) := by
      cases b <;> decide +kernel
    rw [names,o,names,← back.injective.eq_iff (a := y) (b := pair (!b) x),rename,Bool.not_not]
def off : Rule := fun _ _ => none
theorem muted : Valid off := ⟨by simp [off],fun _ _ _ _ => rfl,fun _ _ => rfl⟩
def active (f : Rule) := (f base (pair false base)).isSome
lemma uniform (f : Rule) (h : Valid f) (x : X) (b : Bool) :
    (f x (pair b x)).isSome = active f := by
  have same (a : Bool) (z w : X) : f z (pair a z) = f w (pair a w) :=
    noOrigin (fun t => f t (pair a t)) (by
      intro u hu t;rw [← hu.2];exact h.natural u hu t _) z w
  cases b
  · rw [same false x base];rfl
  · rw [same true x (rev base),← show rev (pair false base) = pair true (rev base)
       from rename base false,h.exchange]
    unfold active;cases f base (pair false base) <;> rfl
theorem dichotomy (f : Rule) (h : Valid f) : f = if active f then emit else off := by
  funext x y
  cases a : f x y with
  | some b =>
    have e := h.sound _ _ _ a
    have p := uniform f h x b
    rw [← e,a] at p
    rw [ite_eq_left (show active f = true from p.symm), (names _ _ _).mpr e]
  | none =>
    split
    · rename_i p
      cases t : emit x y with
      | none => rfl
      | some b =>
        have eq := uniform f h x b
        rw [← (names _ _ _).mp t,a,p] at eq
        contradiction
    · rfl
theorem compelled (f : Rule) (h : Valid f) (live : ∃ x y, f x y ≠ none) : f = emit := by
  obtain ⟨x,y,hx⟩ := live
  rw [dichotomy f h] at hx ⊢
  by_cases a : active f = true
  · rw [ite_eq_left a]
  · rw [ite_eq_right a] at hx;exact (hx rfl).elim
abbrev Policy := { f : Rule // Valid f }
def bit (f : Policy) := active f.1
def answer (f : Policy) : Rule := f.1
theorem cost {Y : Type} (tag : Policy → Y) :
    Return.solve (fun f => ((),tag f)) answer ↔ tag ⟨off,muted⟩ ≠ tag ⟨emit,ready⟩ := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have a := congrFun (congrFun (h ⟨off,muted⟩ ⟨emit,ready⟩ (by simp [e])) base)
      (pair false base)
    exact absurd a (by decide +kernel)
  · intro ne f g eq
    have classify (r : Policy) : r = (⟨off,muted⟩ : Policy) ∨ r = ⟨emit,ready⟩ := by
      have k := dichotomy r.val r.property
      split at k
      · exact Or.inr (Subtype.ext k)
      · exact Or.inl (Subtype.ext k)
    have e : tag f = tag g := congrArg Prod.snd eq
    rcases classify f with rfl|rfl <;> rcases classify g with rfl|rfl <;> first
      | rfl
      | exact (ne e).elim
      | exact (ne e.symm).elim
theorem oneBit : Return.solve (fun f => ((),bit f)) answer ∧
    ¬ Return.solve (fun _ : Policy => ((),())) answer := by
  rw [cost, cost (fun _ => ())]
  decide +kernel
-- audit lines
#print axioms back
#print axioms rename
#print axioms different
#print axioms names
#print axioms options
#print axioms reciprocal
#print axioms independent
#print axioms ready
#print axioms muted
#print axioms uniform
#print axioms dichotomy
#print axioms compelled
#print axioms cost
#print axioms oneBit
