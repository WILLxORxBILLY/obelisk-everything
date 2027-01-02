import Choice
namespace PriceOfReturn
open BoundaryFoundation Relational Receiver FirstVisit
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 3600000
set_option maxRecDepth 24000

def input (w : W) := (expected w,phase w)
def side (w : W) := decide (C w=4)
def nextPair (w : W) := (expected (w++A),expected (w++B))
theorem responseAt (w : W) (c : Bool) :
    expected (w++[c]) = (expected w || side w || (c==phase w)) := by
  have x : ∀ q : Q, ∀ b a : Bool, response first (q,b) a =
    (b || decide (q=4) || (a==(q.val%4==1 || q.val%4==2))) := by decide +kernel
  rw [expected,snoc,← point]
  exact x _ _ _
theorem instant :
    Reads (fun w => (input w,side w)) nextPair ∧
    ∀ {Y : Type} (tag : W → Y), Reads (fun w => (input w,tag w)) nextPair → tag []≠tag baba := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v eq
    rcases Prod.mk.inj eq with ⟨h,k⟩
    obtain ⟨b,q⟩ := Prod.mk.inj h
    simp only [nextPair,A,B,responseAt,b,q,k]
  · intro Y tag h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    exact fun t => (by decide +kernel : nextPair [] ≠ nextPair baba)
      (h [] baba (Prod.ext (by decide +kernel : input []=input baba) t))

def tri (q : Q) : Fin 3 :=
  if q=0 ∨ q=2 then 0 else if q=4 then 2 else 1
def extra (w : W) := tri (C w)
def three (i : Fin 3) : W := if i=0 then [] else if i=1 then BA else baba
def six (i : Fin 6) : W :=
  match i.val with
  | 0 => [] | 1 => B | 2 => BA | 3 => BAB | 4 => baba | _ => A
theorem constOn (u : W) (k : expected u=true) (w : W) : expected (u++w)=true := by
  induction w using List.reverseRecOn with
  | nil => simpa only [List.append_nil] using k
  | append_singleton w c ih => rw [← List.append_assoc,responseAt,ih];rfl
theorem predictsMark (u v : W) (h : expected u=expected v)
    (d : expected u=false → C u=C v) : Future expected u=Future expected v := by
  cases k : expected u
  · have e : atWord first u=atWord first v := by rw [← point,← point];exact Prod.ext (d k) h
    exact congrArg (fun f : W → Point => fun w => (f w).2) ((predicts _ _ _).mpr e)
  · funext w
    exact (constOn u k w).trans (constOn v (h.symm.trans k) w).symm
theorem covered (u : W) (k : expected u=false) :
    C u=0 ∨ C u=1 ∨ C u=2 ∨ C u=4 ∨ C u=7 := by
  have a : ∀ i : CommonOnly.I, (Receiver.unit i).2=false →
      (Receiver.unit i).1=0 ∨ (Receiver.unit i).1=1 ∨ (Receiver.unit i).1=2 ∨
      (Receiver.unit i).1=4 ∨ (Receiver.unit i).1=7 := by decide +kernel
  have e := Receiver.trace u
  rw [← point] at e
  have h := a (CommonOnly.idx u)
  rw [← e] at h
  exact h k
theorem distinctThree : ∀ i j : Fin 3, input (three i)=input (three j) ∧
    ((expected (three i++B)=expected (three j++B) ∧
    expected (three i++BAB)=expected (three j++BAB)) → i=j) := by decide +kernel
theorem reusableCost :
    Reads (fun w => (input w,extra w)) (Future expected) ∧
    ∀ {Y : Type} (tag : W → Y), Reads (fun w => (input w,tag w)) (Future expected) →
      Function.Injective (tag ∘ three) := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    obtain ⟨e,t⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj e
    apply predictsMark _ _ a
    intro k
    have d : ∀ q r : Q, (q=0 ∨ q=1 ∨ q=2 ∨ q=4 ∨ q=7) →
        (r=0 ∨ r=1 ∨ r=2 ∨ r=4 ∨ r=7) →
        (q.val%4==1 || q.val%4==2)=(r.val%4==1 || r.val%4==2) →
        tri q=tri r → q=r := by decide +kernel
    exact d _ _ (covered u k) (covered v (a.symm.trans k)) b t
  · intro Y t h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    intro i j e
    have k := distinctThree i j
    have d := h (three i) (three j) (Prod.ext k.1 e)
    exact k.2 ⟨congrFun d B,congrFun d BAB⟩

def record6 (w : W) : Fin 6 :=
  if expected w then 5 else
    match (C w).val with
    | 0 => 0 | 2 => 1 | 7 => 2 | 1 => 3 | _ => 4
theorem sixCost :
    Reads record6 (Future expected) ∧
    ∀ {Y : Type} (tag : W → Y), Reads tag (Future expected) →
      Function.Injective (tag ∘ six) := by
  have dk : ∀ i j : CommonOnly.I,
      record6 (CommonOnly.rep i)=record6 (CommonOnly.rep j) →
      expected (CommonOnly.rep i)=expected (CommonOnly.rep j) ∧
      (expected (CommonOnly.rep i)=false → C (CommonOnly.rep i)=C (CommonOnly.rep j)) :=
    by decide +kernel
  have repr (u : W) : C u=C (CommonOnly.rep (CommonOnly.idx u)) ∧
      expected u=expected (CommonOnly.rep (CommonOnly.idx u)) :=
    ⟨BoundaryFoundation.now (CommonOnly.normal (triangle.mp instance8).1 u),
      FirstVisit.normal lawful.2.1 u⟩
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v h
    have a := repr u
    have b := repr v
    unfold record6 at h
    rw [a.1,a.2,b.1,b.2] at h
    have k := dk (CommonOnly.idx u) (CommonOnly.idx v) h
    exact predictsMark _ _ (a.2.trans (k.1.trans b.2.symm))
      (fun e => a.1.trans ((k.2 (a.2.symm.trans e)).trans b.1.symm))
  · intro Y t h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    have sep : ∀ i j : Fin 6, (∀ k : CommonOnly.I, expected (six i++CommonOnly.rep k)=expected (six j++CommonOnly.rep k)) →
        i=j := by decide +kernel
    intro i j e
    exact sep i j (fun k => congrFun (h _ _ e) (CommonOnly.rep k))
end PriceOfReturn
