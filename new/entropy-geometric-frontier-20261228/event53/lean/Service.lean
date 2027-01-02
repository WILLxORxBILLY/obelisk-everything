import Mathlib.Tactic

/- If actual use has an unavoidable future cost, a second log is redundant for
   that cost. No access, invocation or coincidence with a second event is inferred. -/
namespace Service53
variable {X S C : Type*}

/-- May completion suffices at every real reachable cut. All successful suffixes
    must account for the total. Even one common suffix identifies the old cost. -/
theorem balance {G : Type*} [AddRightCancelSemigroup G] (spent : X → G)
    (can : X → C → Prop) (remaining : C → G) (total : G)
    (honest : ∀ x c, can x c → spent x + remaining c = total)
    {x y : X} (meet : ∃ c, can x c ∧ can y c) : spent x = spent y := by
  obtain ⟨c, hx, hy⟩ := meet
  exact add_right_cancel ((honest x c hx).trans (honest y c hy).symm)

/-- Up to a terminal total that may vary, the exact test with a common
    suffix is equality of completed totals. -/
theorem relative {G : Type*} [AddRightCancelSemigroup G] (a b r : G) :
    a + r = b + r ↔ a = b := by
  exact ⟨add_right_cancel, fun e => by rw [e]⟩

theorem carrier (view : X → S) (need : X → Set C) (can : S → Set C)
    (finish : ∀ x, ∃ c, c ∈ can (view x))
    (sound : ∀ x c, c ∈ can (view x) → c ∈ need x)
    (disjoint : ∀ x y c, c ∈ need x → c ∈ need y → x = y) :
    Function.Injective view := by
  intro x y e
  obtain ⟨c,h⟩ := finish x
  exact disjoint x y c (sound x c h) (sound y c (e ▸ h))

/-- If a fresh occurrence can always be used eventually and a spent one
    can never be used again, actual possible futures recover the used set. -/
theorem recovery (spent : X → Set C) (view : X → S) (mayUse : S → C → Prop)
    (safety : ∀ x c, mayUse (view x) c → c ∉ spent x)
    (live : ∀ x c, c ∉ spent x → mayUse (view x) c) (x : X) :
    spent x = {c | ¬ mayUse (view x) c} := by
  ext c
  exact ⟨fun hc hm => safety x c hm hc, fun hn => by
    by_contra h
    exact hn (live x c h)⟩

/-- Guarded consumption of the actual carrier. There is no second write. -/
def useOne (A : Set C) (c : C) : Set C := insert c A

theorem recheck (A : Set C) (c : C) :
    useOne (useOne A c) c = useOne A c ∧ c ∈ useOne A c := by
  simp [useOne]

theorem later (A : Set C) (c d : C) :
    useOne (useOne A c) d = useOne (useOne A d) c := by
  ext x
  simp only [useOne,Set.mem_insert_iff]
  tauto

#print axioms balance
#print axioms relative
#print axioms carrier
#print axioms recovery
#print axioms recheck
#print axioms later
end Service53
