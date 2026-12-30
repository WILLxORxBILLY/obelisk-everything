import Guard
open Origin Guard
namespace Respelling
variable {V : Type} (M : Rows V)

def out (w : List V) (x : V) := w.foldl (fun v a => prod M a v) x

theorem append (w t : List V) (x : V) :
    out M (w ++ t) x = out M t (out M w x) := by
  simp [out]

theorem exchange (a b : V) (h : M.B a b = false) (x : V) :
    prod M b (prod M a x) = prod M a (prod M b x) := by
  apply M.sep
  intro z
  cases g : M.B x a <;> cases f : M.B x b <;>
    simp [prod, M.lin, M.empty, g,f,h,M.sym b a]
  cases M.B x z <;> cases M.B a z <;> cases M.B b z <;> decide

theorem twice (a x : V) :
    prod M a (prod M a x) = if M.B x a then x else M.z := by
  apply M.sep
  intro u
  cases g : M.B x a <;> simp [prod,M.lin,M.empty,M.alt,g]

theorem slide (a b x : V) :
    prod M b (prod M a (prod M a x)) =
    prod M (turn M b a) (prod M (turn M b a) (prod M b x)) := by
  rw [twice, twice]
  have eq : M.B (prod M b x) (turn M b a) = (M.B x b && M.B x a) := by
    cases e : M.B x b with
    | false => simp [prod,e,M.empty]
    | true =>
      have g : prod M b x = turn M b x := by simp [prod, turn,e]
      rw [g,preserves]
      simp
  rw [eq]
  cases e : M.B x b <;> cases f : M.B x a <;> simp [prod,e,M.empty]

theorem middle (a b c x : V) (h : M.B a b = true) (g : M.B b c = true) :
    prod M c (prod M b (prod M a x)) =
    prod M (M.add c b) (prod M b (prod M (M.add a b) x)) := by
  apply M.sep
  intro z
  cases xa : M.B x a <;> cases xb : M.B x b <;> cases xc : M.B x c <;>
    cases ac : M.B a c <;>
    simp [prod, M.lin, right,M.alt, M.empty, xa, xb, xc, h, g, ac]
  all_goals cases M.B x z <;> cases M.B a z <;> cases M.B b z <;> cases M.B c z <;> decide

theorem again (a b c : V) (mixed : ¬(a=b ∧ b=c)) :
    ∃ d e f, [d,e,f] ≠ [a,b,c] ∧ ∀ x, out M [a,b,c] x = out M [d,e,f] x := by
  by_cases ab : a=b
  · subst a
    have ne : b ≠ c := fun h => mixed ⟨rfl,h⟩
    exact ⟨c,turn M c b,turn M c b,by simp [Ne.symm ne],slide M b c⟩
  by_cases bc : b=c
  · subst c
    refine ⟨turn M a b,turn M a b,a,by simp [ab],?_⟩
    intro x
    have h : turn M a (turn M a b) = b := Occurrence.double_turn M _ _
    have s := slide M (turn M a b) a x
    rw [h] at s
    exact s.symm
  cases h : M.B a b with
  | false =>
    exact ⟨b,a,c,by simp [ab],fun x => congrArg (prod M c) (exchange M a b h x)⟩
  | true =>
    cases g : M.B b c with
    | false =>
      exact ⟨a,c,b,by simp [bc],fun x => exchange M b c g (prod M a x)⟩
    | true =>
      have ne : M.add a b ≠ a := by
        intro e
        have u := M.lin a b a
        rw [e,M.alt,M.sym b a,h] at u
        contradiction
      exact ⟨M.add a b,b,M.add c b,by simp [ne],fun x => middle M a b c x h g⟩

theorem in_context (s t w u : List V) (e : ∀ x, out M w x = out M u x) (x : V) :
    out M (s ++ w ++ t) x = out M (s ++ u ++ t) x := by
  simp only [append,e]

#print axioms again
#print axioms in_context
end Respelling
