-- Allowed refers to the final wire space, including constants and input wires.
-- R is an initial collection of readings. add is free, cross appends one result.
namespace Inside
variable {F : Type} (add cross : F → F → F) (R W : F → Prop)
inductive Free (add : F → F → F) (B : F → Prop) : F → Prop
| raw {x} : B x → Free add B x
| plus {x y} : Free add B x → Free add B y → Free add B (add x y)

inductive Gen (add cross : F → F → F) (R W : F → Prop) : F → Prop
| raw {x} : R x → Gen add cross R W x
| plus {x y} : Gen add cross R W x → Gen add cross R W y → Gen add cross R W (add x y)
| paid {x y} : Gen add cross R W x → Gen add cross R W y → W (cross x y) →
    Gen add cross R W (cross x y)

def Closed (B : F → Prop) :=
  (∀ x, R x → B x) ∧ (∀ x y, B x → B y → B (add x y)) ∧
  ∀ x y, B x → B y → W (cross x y) → B (cross x y)

theorem least (x : F) : Gen add cross R W x ↔ ∀ B, Closed add cross R W B → B x := by
  constructor
  · intro p B h
    induction p with
    | raw e => exact h.1 _ e
    | plus _ _ i j => exact h.2.1 _ _ i j
    | paid _ _ e i j => exact h.2.2 _ _ i j e
  · intro h
    exact h _ ⟨fun _ => Gen.raw, fun _ _ => Gen.plus, fun _ _ => Gen.paid⟩

inductive Run (add cross : F → F → F) (R W : F → Prop) : (F → Prop) → Prop
| start : Run add cross R W R
| step {B x y} : Run add cross R W B → Free add B x → Free add B y →
    W (cross x y) → Run add cross R W (fun z => B z ∨ z = cross x y)

theorem sound {B} (p : Run add cross R W B) :
    ∀ x, Free add B x → Gen add cross R W x := by
  induction p with
  | start =>
    intro x hx
    induction hx with
    | raw e => exact .raw e
    | plus _ _ i j => exact .plus i j
  | step _ a b h ih =>
    intro x hx
    induction hx with
    | raw e =>
      cases e with
      | inl e => exact ih _ (.raw e)
      | inr e => rw [e]; exact .paid (ih _ a) (ih _ b) h
    | plus _ _ i j => exact .plus i j

theorem extend {x} (hx : Gen add cross R W x) {B} (p : Run add cross R W B) :
    ∃ C, Run add cross R W C ∧ (∀ z, Free add B z → Free add C z) ∧ Free add C x := by
  have keep : ∀ {D}, Run add cross R W D → ∀ z, R z → D z := by
    intro D h
    induction h with
    | start => exact fun _ e => e
    | step _ _ _ _ ih => exact fun _ e => .inl (ih _ e)
  induction hx generalizing B with
  | raw e => exact ⟨B,p,fun _ u => u,.raw (keep p _ e)⟩
  | plus _ _ i j =>
    obtain ⟨C,hC,m,a⟩ := i p
    obtain ⟨D,hD,n,b⟩ := j hC
    exact ⟨D,hD,fun z e => n z (m z e),.plus (n _ a) b⟩
  | @paid x y _ _ h i j =>
    obtain ⟨C,hC,m,a⟩ := i p
    obtain ⟨D,hD,n,b⟩ := j hC
    refine ⟨_,.step hD (n _ a) b h,?_,.raw (.inr rfl)⟩
    intro z e
    have t := n z (m z e)
    clear e
    induction t with
    | raw u => exact .raw (.inl u)
    | plus _ _ l r => exact .plus l r

theorem simultaneous (ts : List F) : (∀ x ∈ ts, Gen add cross R W x) ↔
    ∃ B, Run add cross R W B ∧ ∀ x ∈ ts, Free add B x := by
  constructor
  · induction ts with
    | nil => exact fun _ => ⟨R,.start,by simp⟩
    | cons x xs ih =>
      intro h
      obtain ⟨B,p,hB⟩ := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
      obtain ⟨C,q,m,a⟩ := extend add cross R W (h x (by simp)) p
      refine ⟨C,q,?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl|u
      · exact a
      · exact m _ (hB _ u)
  · rintro ⟨B,p,h⟩ x hx
    exact sound add cross R W p _ (h _ hx)
#print axioms least
#print axioms simultaneous
end Inside
