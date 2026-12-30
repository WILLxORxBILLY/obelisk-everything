import Independent

/- Constant list covers and certified traces. Time bounds for verifiers and
   the fixed-size lookup are external to these combinatorial claims. -/
namespace Passage.Promise.Trace
open Cap Wrap Independent
set_option autoImplicit false
variable {m c r k : Nat} {R X : Type}
abbrev Raw := Σ l : Nat, CNF 0 l

def accepts (F : Raw) (b : Bool) := Extends F.2 (fun _ => b)

theorem only (F : Domain 0) (b : Bool) :
    accepts ⟨F.1,F.2.val⟩ b ↔ b = Y F 0 := by
  constructor
  · intro h
    exact (congrFun (answer_eq F.2 h) 0).symm
  · rintro rfl
    have e : (fun _ : Fin 1 => Y F 0) = answer F.2 := by
      funext j
      rw [show j = 0 by omega]
      rfl
    unfold accepts
    rw [e]
    exact Classical.choose_spec F.2.property.exists

/-- Off the true path a query need not satisfy any promise. -/
def Causal (q : Fin m → Word m → Raw) :=
  ∀ i u v, (∀ j, j < i → u j = v j) → q i u = q i v

def Certified (q : Fin m → Word m → Raw) (u : Word m) :=
  ∀ i, accepts (q i u) (u i)

theorem transcript (q : Fin m → Word m → Raw) (past : Causal q)
    (h : Word m) (ok : ∀ i, Promised (q i h).2) (good : Certified q h)
    (u : Word m) : Certified q u ↔ u = h := by
  refine ⟨fun a => ?_,fun e => e.symm ▸ good⟩
  funext i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have p := a i
    rw [past i u h ih] at p
    exact congrFun ((ok i).unique p (good i)) 0

abbrev Record (r m : Nat) (R : Type) := (Fin (r+1) → Fin (m+1)) → R

noncomputable def menu (P : Row r → R) (d : Record r m R) : Finset (Alphabet m) := by
  classical
  exact Finset.univ.filter (fun y => ∃ z : Row m, array P z = d ∧ labels z = y)

theorem mem (P : Row r → R) (d : Record r m R) (y : Alphabet m) :
    y ∈ menu P d ↔ ∃ z : Row m, array P z = d ∧ labels z = y := by
  classical
  simp [menu]

theorem small {P : Row r → R} (bound : Limit P m c) (d : Record r m R) :
    (menu P d).card ≤ c := by
  classical
  by_contra! h
  obtain ⟨v⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin (c+1)) ≤ Fintype.card (menu P d) by
      rw [Fintype.card_fin,Fintype.card_coe]
      omega)
  choose g hg using fun i => (mem P d (v i).val).mp (v i).property
  apply bound g (fun i j => (hg i).1.trans (hg j).1.symm)
  intro i j eq
  exact v.injective (Subtype.ext (((hg i).2.symm.trans eq).trans (hg j).2))

/-- Pullback to any fixed total language represented on the promise. -/
theorem total (Q : Domain k → R) (bound : ¬Big Q (r+2)) (room : r+2 ≤ 2^(k+1))
    (e : X → Domain 0) (L : X → Bool) (spec : ∀ x, Y (e x) 0 = L x)
    (a : Fin (m+1) → X) :
    let d := array (Independent.test r Q) (e ∘ a)
    let S := menu (Independent.test r Q) d
    (L ∘ a) ∈ S ∧ S.card ≤ r+1 := by
  refine ⟨(mem ..).mpr ⟨e ∘ a,rfl,funext fun i => spec (a i)⟩,?_⟩
  exact small (independent Q bound room _) _

/-- All vectors passing each fixed tuple's support bound have bounded
    cardinality, whether or not a common realizing list exists. -/
def Compatible (P : Row r → R) (d : Record r m R) (y : Alphabet m) :=
  ∀ f, ∃ z : Row r, P z = d f ∧ labels z = y ∘ f

theorem local_limit {P : Row r → R}
    (h : ∀ g : Fin (r+2) → Row r, (∀ i j, P (g i) = P (g j)) →
      ¬ Function.Injective (fun i => labels (g i)))
    (d : Record r m R) (v : Fin (r+2) → Alphabet m)
    (good : ∀ i, Compatible P d (v i)) : ¬ Function.Injective v := by
  intro inj
  obtain ⟨f,sep⟩ := Packet.project (m:=m) (r:=r) ⟨v,inj⟩
  choose g a using fun i => good i f
  apply h g (fun i j => (a i).1.trans (a j).1.symm)
  intro i j e
  exact sep (((a i).2.symm.trans e).trans (a j).2)

#print axioms only
#print axioms transcript
#print axioms mem
#print axioms small
#print axioms total
#print axioms local_limit
end Passage.Promise.Trace
