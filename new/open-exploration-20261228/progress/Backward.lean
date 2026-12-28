import Futures
set_option autoImplicit false
/- Keep inconsistent requirements as both signs. This avoids a second
   state-validity assumption for the backwards calculation. -/
namespace Backward
open Futures
variable {V : Type} (W : SBil V) (Cr : V → Prop)
  (add : ∀ a b, Cr a → Cr b → Cr (W.add a b))

abbrev Req (V : Type) := V → Bool → Prop
def fits (s : St V) (t : Req V) := ∀ v b, t v b → s.F v → s.σ v = b
def supp (t : Req V) (v : V) := ∃ b, t v b
def seed : Req V := fun v b => v = W.zero ∧ b = false
def pull (c : V) (r : Bool) (t : Req V) : Req V :=
  fun v b => W.bil.B v c = false ∧
    (t v b ∨ t (W.add v c) ((b ^^ r) ^^ W.β v c))

theorem bit (x y z : Bool) : (((x ^^ y) ^^ z ^^ y) ^^ z) = x := by
  cases x <;> cases y <;> cases z <;> decide

theorem shift (x c : V) : W.bil.B (W.add x c) c = W.bil.B x c := by
  change W.bil.B (W.bil.add x c) c = _
  rw [W.bil.B_add]
  simp [SBil.bil]

theorem pull_supp (t : Req V) (c : V) (r : Bool) :
    supp (pull W c r t) = ask W.bil (supp t) c := by
  funext v
  change (∃ b, pull W c r t v b) =
    ((supp t v ∧ W.bil.B v c = false) ∨
      (supp t (W.add v c) ∧ W.bil.B (W.add v c) c = false))
  rw [shift]
  apply propext
  constructor
  · rintro ⟨b,h,p|p⟩
    · exact Or.inl ⟨⟨_,p⟩,h⟩
    · exact Or.inr ⟨⟨_,p⟩,h⟩
  · rintro (⟨⟨b,p⟩,h⟩|⟨⟨b,p⟩,h⟩)
    · exact ⟨b,h,Or.inl p⟩
    · exact ⟨b ^^ r ^^ W.β v c,h,Or.inr (by rw [bit]; exact p)⟩

theorem silent_add (F : V → Prop) (x c : V) (h : F x) (e : W.bil.B x c = false) :
    ask W.bil F c (W.add x c) := by
  have k : W.add (W.add x c) c = x := add_cancel W.bil x c
  exact Or.inr (by change F (W.add (W.add x c) c) ∧ W.bil.B (W.add (W.add x c) c) c = false
                   rw [k]; exact ⟨h,e⟩)

theorem zero_sign {s : St V} (hs : good W Cr s) (z : s.F W.zero) :
    s.σ W.zero = false := by
  have e := hs.2.2 _ _ z z
  have b := W.βl W.zero W.zero W.zero
  rw [W.zero_add] at b e
  simpa [show W.β W.zero W.zero = false by simpa using b] using e

include add in
theorem step {s : St V} (hs : good W Cr s) {c : V} (hc : W.own c = false)
    (r : Bool) {t : Req V} (z : t W.zero false) :
    fits s (pull W c r t) ↔ allowed s c r ∧ fits (Futures.next W s c r) t := by
  have e : W.bil.B c c = false := by simp [SBil.bil]
  change W.β c c = false at hc
  constructor
  · intro f
    have a : allowed s c r := by
      intro h
      exact (f c r ⟨e, Or.inr (by simp [W.add_self,hc,z])⟩ h).symm
    refine ⟨a,?_⟩
    intro v b p hv
    obtain ⟨x,hx,u,k⟩ := ask_char W.bil hv
    change v = x ∨ v = W.add x c at k
    rcases k with rfl | rfl
    · rw [next_A W hx]
      exact f _ _ ⟨u,Or.inl p⟩ hx
    · rw [next_B W Cr add hs a hx,
        f x (b ^^ r ^^ W.β x c) ⟨u,Or.inr (by rw [bit]; exact p)⟩ hx,bit]
  · rintro ⟨a,f⟩ v b ⟨u,p|p⟩ h
    · have k := f v b p (Or.inl ⟨h,u⟩)
      rwa [next_A W h] at k
    · have k := f _ _ p (silent_add W _ v c h u)
      rw [next_B W Cr add hs a h] at k
      simpa using k

abbrev Word (V : Type) := List (V × Bool)
def need : Word V → Req V
  | [] => seed W
  | (c,r)::w => pull W c r (need w)

theorem always (w : Word V) : need W w W.zero false := by
  induction w with
  | nil => exact ⟨rfl,rfl⟩
  | cons p w ih => exact ⟨B_zero W.bil p.1,Or.inl ih⟩

theorem ask_append (a b : List V) (F : V → Prop) :
    askL W.bil (a ++ b) F = askL W.bil b (askL W.bil a F) := by
  induction a generalizing F with
  | nil => rfl
  | cons c a ih => exact ih _

theorem tests (w : Word V) :
    supp (need W w) = askL W.bil (w.map Prod.fst).reverse (fun v => v = W.zero) := by
  induction w with
  | nil => funext v; simp [supp,need,seed,askL]
  | cons p w ih =>
    rw [need,pull_supp,ih,List.map_cons,List.reverse_cons,ask_append]
    rfl

include add in
theorem exact_test (w : Word V) (valid : ∀ p ∈ w, Cr p.1 ∧ W.own p.1 = false)
    {s : St V} (hs : good W Cr s) :
    fut W s (w.map Prod.fst) (w.map Prod.snd) ↔ fits s (need W w) := by
  induction w generalizing s with
  | nil =>
    simp only [List.map_nil,fut,need,true_iff]
    rintro v b ⟨rfl,rfl⟩ z
    exact zero_sign W Cr hs z
  | cons p w ih =>
    obtain ⟨ic,hc⟩ := valid p (by simp)
    rw [List.map_cons,List.map_cons,fut,need,step W Cr add hs hc _ (always W w)]
    exact and_congr_right fun a =>
      ih (fun q hq => valid q (by simp [hq])) (next_good W Cr add hs _ ic hc _ a)

#print axioms tests
#print axioms exact_test
end Backward
