import Diagram

/-! General two-bit test. The transfer is a coordinate description of
a reversible relation. We allow a change of origin and arbitrary permutations. -/
namespace TwistStudy.Bond
open Context Circuit Circuit.Routes
set_option maxHeartbeats 8000000

def graph (f : Rec → Rec) : Rel := fun x y => y = f x

theorem four_distinct : ∀ a b c d : Rec,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    plusR a b = plusR c d := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩ ⟨g,h⟩
  revert a b c d e f g h; decide +kernel

theorem difference (f : Rec → Rec) (h : ∀ a b, f a = f b → a = b) (x v : Rec) :
    plusR (f (plusR x v)) (f x) = plusR (f v) (f blank) := by
  by_cases hx : x = blank
  · rw [hx,(unit _).2]
  by_cases hv : v = blank
  · rw [hv,(unit _).1]; simp [plusR]
  by_cases he : x = v
  · rw [he,show plusR v v = blank by simp [plusR,blank],commR]
  have distinct : ∀ a b : Rec, a ≠ blank → b ≠ blank → a ≠ b →
      plusR a b ≠ a ∧ plusR a b ≠ b ∧ plusR a b ≠ blank := by
    rintro ⟨a,b⟩ ⟨c,d⟩; revert a b c d; decide
  obtain ⟨p,q,r⟩ := distinct x v hx hv he
  exact four_distinct _ _ _ _ (fun e => p (h _ _ e)) (fun e => q (h _ _ e))
    (fun e => r (h _ _ e)) (fun e => he (h _ _ e)) (fun e => hx (h _ _ e))
    (fun e => hv (h _ _ e))

theorem test_perm (f : Rec → Rec) (h : ∀ a b, f a = f b → a = b) (v : Rec) :
    compatible (join (graph f) (slip v)) (join (slip v) (graph f)) ↔
      f v = plusR (f blank) v := by
  simp only [compatible,join,graph,slip_law,exists_eq_left]
  constructor
  · rintro ⟨x,he⟩
    have e := difference f h x v
    rw [← he,show ∀ a b : Rec, plusR (plusR a b) a = b by rintro ⟨a,b⟩ ⟨c,d⟩; revert a b c d; decide] at e
    conv => rhs; rw [e,commR,assocR,show plusR (f blank) (f blank) = blank by simp [plusR,blank],(unit _).1]
  · intro e
    exact ⟨blank,by rw [(unit _).2,e]⟩

theorem invisible (f : Rec → Rec) (h : ∀ a b, f a = f b → a = b) :
    (∀ v, compatible (join (graph f) (slip v)) (join (slip v) (graph f))) ↔
    ∃ w, ∀ v, f v = plusR w v := by
  simp only [test_perm f h]
  constructor
  · exact fun e => ⟨_,e⟩
  · rintro ⟨w,e⟩ v
    rw [e,e blank,(unit _).1]

theorem double (y : V) : join (square y) (square y) = graph id := by
  funext x v; simp [join,square_law,invol,graph]

theorem double_control (y : V) (hy : y ≠ 0) :
    square y ≠ graph id ∧
    ∀ v, compatible (join (join (square y) (square y)) (slip v))
      (join (slip v) (join (square y) (square y))) := by
  constructor
  · intro h
    have he : square y markBit markBit := by rw [h]; rfl
    rw [square_law,show (y != 0) = true by simp [hy]] at he
    exact (by decide : markBit ≠ shear true markBit) he
  · intro v
    rw [double,test_perm id (fun _ _ e => e)]
    exact (unit _).2.symm

theorem no_selector (xs : List I) (choose : Rel → Bool) :
    choose (rev (chain xs)) ≠ !(choose (chain xs)) := by
  rw [show rev (chain xs) = _ from flip_chain xs]
  cases choose (chain xs) <;> decide

-- No permutation or coordinate axis is specified in the hypotheses.
def functional (P : Rel) := ∀ x y z, P x y → P x z → y = z

theorem neutral_test (P : Rel) (sym : symmetric P) (total : ∀ x, ∃ y, P x y)
    (unique : functional P) (neutral : P blank blank) :
    (∃ v, ¬ compatible (join P (slip v)) (join (slip v) P)) ↔ P ≠ graph id := by
  let f := fun x => Classical.choose (total x)
  have spec (x : Rec) : P x (f x) := Classical.choose_spec (total x)
  have flip (a b : Rec) (e : P a b) : P b a := by
    change rev P a b
    rw [show rev P = P from sym]; exact e
  have inj (a b : Rec) (e : f a = f b) : a = b := by
    have ha := flip _ _ (spec a)
    rw [e] at ha
    exact unique _ _ _ ha (flip _ _ (spec b))
  have eq : P = graph f := by
    funext a b; apply propext
    exact ⟨fun h => unique _ _ _ h (spec a),fun h => (show b = f a from h).symm ▸ spec a⟩
  have zero := unique _ _ _ (spec blank) neutral
  constructor
  · rintro ⟨v,h⟩ he
    rw [he,test_perm id (fun _ _ e => e)] at h
    exact h (unit _).2.symm
  · intro ne
    apply Classical.byContradiction
    intro hn
    apply ne
    have fixed (v : Rec) : f v = v := by
      have hk : compatible (join P (slip v)) (join (slip v) P) :=
        Classical.byContradiction (fun h => hn ⟨v,h⟩)
      rwa [eq,test_perm f inj,zero,(unit _).2] at hk
    rw [eq,show f = id from funext fixed]

#print axioms neutral_test
#print axioms difference
#print axioms test_perm
#print axioms invisible
#print axioms double_control
#print axioms no_selector
end TwistStudy.Bond
