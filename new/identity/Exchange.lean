import Limit
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace SelfView
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable (p : P n) (H : P n → Prop)
variable {a t x y z w : P n}

-- Row span of only the first slot p and fixed marks. An element can be
-- realized in both worlds by the same expression using only 'other'.
inductive Made : P n → Prop where
  | self : Made p
  | mark {m : P n} : H m → Made m
  | plus {u v : P n} : Made u → Made v → Made (u +ₒ v)
  | byRow {u v : P n} : Made u → Row D u v → Made v

theorem build (m : Made D p H z) (a y : P n) :
    ∃ b, Built D p H p a p y b b ∧ Row D b z := by
  induction m with
  | self => exact ⟨_,.first,fun _ => rfl⟩
  | mark i => exact ⟨_,.mark i,fun _ => rfl⟩
  | plus _ _ i j =>
    obtain ⟨u,k,r⟩ := i
    obtain ⟨v,l,s⟩ := j
    exact ⟨_,.other k l,fun m => by rw [Routing.addR,Routing.addR,r,s]⟩
  | byRow _ e i =>
    obtain ⟨u,k,r⟩ := i
    exact ⟨u,k,fun m => (r m).trans (e m)⟩

-- Finite elimination, adapted from Ledger.separate in ../order/Residual.lean.
include sym
theorem outside (xs : List (P n)) (xsW : ∀ w ∈ xs, Made D p H w)
    (miss : ¬ Made D p H a) : ∃ z, B a z = true ∧ ∀ w ∈ xs, B w z = false := by
  induction xs generalizing a with
  | nil =>
    have zero : Made D p H Z := .byRow (.plus .self .self)
      (fun r => by rw [Routing.addR,Bool.xor_self,zero_read])
    have ne : ¬ Row D Z a := fun e => miss (.byRow zero e)
    obtain ⟨z,e⟩ := Classical.not_forall.mp ne
    rw [zero_read,pairD_symm D sym z a] at e
    exact ⟨z,by cases i : B a z <;> simp [i] at e ⊢,by simp⟩
  | cons w t ih =>
    have i := xsW w List.mem_cons_self
    have j : ∀ y ∈ t, Made D p H y := fun _ l => xsW _ (List.mem_cons_of_mem _ l)
    have m : ¬ Made D p H (w +ₒ a) := by
      intro h
      have z := Made.plus i h
      rw [Activity.cancel] at z
      exact miss z
    obtain ⟨r,l,g⟩ := ih j miss
    obtain ⟨s,q,f⟩ := ih j m
    rw [Routing.add] at q
    cases b : B w r with
    | false => exact ⟨r,l,by simpa using And.intro b g⟩
    | true =>
      cases v : B w s with
      | false => exact ⟨s,by simpa [v] using q,by simpa using And.intro v f⟩
      | true =>
        have e : B a s = false := by simpa [v] using q
        refine ⟨r +ₒ s,by rw [Routing.addR,l,e];rfl,?_⟩
        intro c z
        rcases List.mem_cons.mp z with rfl|z
        · rw [Routing.addR,b,v];rfl
        · rw [Routing.addR,g _ z,f _ z];rfl

include diag
theorem makeDirection (hit : B p a = true) (id : Identity D p H a)
    (q : Quiet D p H z) (e : B a z = true) : Made D p H z := by
  classical
  apply Classical.byContradiction
  intro miss
  obtain ⟨xs,all⟩ := all_profiles n
  obtain ⟨w,h,i⟩ := outside D sym p H (xs.filter (fun v => decide (v = p ∨ H v)))
    (by
      intro v l
      have r := of_decide_eq_true (List.mem_filter.mp l).2
      rcases r with rfl|r
      · exact .self
      · exact .mark r) miss
  have j : Quiet D p H w :=
    ⟨i p (by simp [all]),fun m k => i m (by simp [all,k])⟩
  have s := (identify D sym diag p H hit).mp id
  cases b : B a w with
  | false => rw [s _ j b,zero_read] at h;contradiction
  | true => rw [oneBit D p H s j q (b.trans e.symm),pairD_self D sym diag] at h;contradiction

-- Even when y is not a name, one common term effects the exchange.
theorem canSwap (hit : B p a = true) (id : Identity D p H a)
    (v : SameView D p H p a p y) (diff : ¬ Row D y a) :
    ∃ b, Built D p H p a p y b b ∧ Row D b (a +ₒ y) ∧
        B b a = true ∧ B b y = true ∧ Row D (T b a) y ∧ Row D (T b y) a := by
  obtain ⟨_,e,q,_⟩ := forced D sym diag p H hit id v diff
  have j : B a (a +ₒ y) = true := by rw [Routing.addR,pairD_self D sym diag,e];rfl
  obtain ⟨b,l,r⟩ := build D p H (makeDirection D sym diag p H hit id q j) a y
  have k : B b a = true := by rw [pairD_symm D sym b a,r]; exact j
  have g : B b y = true := by rw [side D sym r,Routing.add,e,pairD_self D sym diag];rfl
  refine ⟨b,l,r,k,g,?_,?_⟩
  · intro m; simp only [turnProfile,k,ite_true]
    rw [Routing.addR,r,← Routing.addR,Activity.cancel]
  · intro m; simp only [turnProfile,g,ite_true]
    rw [Routing.addR,r,← Routing.addR,Activity.comm a y,Activity.cancel]

-- A single common update whose output stays in this class can only
-- fix both alternatives or swap them. In particular it cannot reset them.
theorem permutation (hit : B p a = true) (id : Identity D p H a)
    (v : SameView D p H p a p y) (diff : ¬ Row D y a)
    {u u' w w'} (m : Built D p H p a p y u u') (l : Built D p H p a p y w w')
    (stays : SameView D p H p a u w) :
    Row D u p ∧ Row D u' p ∧
    ((Row D w a ∧ Row D w' y) ∨ (Row D w y ∧ Row D w' a)) := by
  obtain ⟨_,e,_,_,twoCases⟩ := forced D sym diag p H hit id v diff
  have f := future D sym diag p H v m l
  have g : SameView D p H p a u' w' := by
    have i := (exact D sym diag p H).mp stays
    have j := (exact D sym diag p H).mp f
    have tr {r s t} (k : Marks D p H r s) (b : Marks D p H s t) : Marks D p H r t :=
      ⟨k.1.trans b.1,fun m h => (k.2 m h).trans (b.2 m h)⟩
    exact (exact D sym diag p H).mpr
      ⟨i.1.trans j.1,tr i.2.1 j.2.1,tr i.2.2 j.2.2⟩
  have first {x z} (b : SameView D p H p a x z) : Row D x p :=
    id x z ((b _ _ _ _ .first .second).symm.trans hit) b
  refine ⟨first stays,first g,?_⟩
  have s : B a w = B y w' := v _ _ _ _ .second l
  rcases twoCases _ _ stays with i|i <;> rcases twoCases _ _ g with j|j
  · rw [i,j,pairD_self D sym diag,pairD_symm D sym y a,e] at s;contradiction
  · exact .inl ⟨i,j⟩
  · exact .inr ⟨i,j⟩
  · rw [i,j,pairD_self D sym diag,e] at s;contradiction

end SelfView
#print axioms SelfView.build
#print axioms SelfView.outside
#print axioms SelfView.makeDirection
#print axioms SelfView.canSwap
#print axioms SelfView.permutation
