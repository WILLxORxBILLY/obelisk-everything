import Bearer
namespace SelfBearing
variable {I : Type} (B : I → I → Bool)
def mark (x y t : I) := B x t ^^ B y t
-- Flat four-entry predicate. One exceptional entry among the four.
def odd4 (a b c d : Bool) := (a && b && c && !d) || (a && b && !c && d) ||
  (a && !b && c && d) || (!a && b && c && d) ||
  (!a && !b && !c && d) || (!a && !b && c && !d) ||
  (!a && b && !c && !d) || (a && !b && !c && !d)
def trace (x y u v : I) := B u v && odd4 (B x u) (B y u) (B x v) (B y v)
theorem four (x y u v : I) :
    trace B x y u v = (B u v && (mark B x y u ^^ mark B x y v)) := by
  unfold trace mark
  cases B u v <;> cases B x u <;> cases B y u <;> cases B x v <;> cases B y v <;> rfl

variable {x y a b t : I}
theorem spread (e : trace B x y = trace B a b) {u v : I}
    (p : B u v = true) (h : mark B x y u = mark B a b u) :
    mark B x y v = mark B a b v := by
  have g := congrFun (congrFun e u) v
  rw [four,four,p,h] at g
  cases m : mark B a b u <;> simp [m] at g <;> exact g

theorem cover (s : ∀ u v, B u v = B v u)
    (p : B x y = true) (e : trace B x y = trace B a b)
    (h : mark B x y t = mark B a b t) (k : mark B x y t = true) :
    ∀ v, mark B x y v = true → mark B x y v = mark B a b v := by
  have hit : ∀ v, mark B x y v = true → B x v = true ∨ B y v = true := by
    intro v
    unfold mark
    cases B x v <;> cases B y v <;> decide
  have l : mark B x y x = mark B a b x := by
    rcases hit t k with m|m
    · exact spread B e ((s t x).trans m) h
    · exact spread B e ((s y x).trans p) (spread B e ((s t y).trans m) h)
  intro v g
  rcases hit v g with m|m
  · exact spread B e m l
  · exact spread B e m (spread B e p l)

theorem overlap (s : ∀ u v, B u v = B v u)
    (p : B x y = true) (q : B a b = true) (e : trace B x y = trace B a b)
    (k : mark B x y t = true) (l : mark B a b t = true) :
    mark B x y = mark B a b := by
  funext v
  have u := cover B s p e (k.trans l.symm) k v
  have w := cover B s q e.symm (l.trans k.symm) l v
  revert u w
  cases mark B x y v <;> cases mark B a b v <;> decide

theorem anchor (s : ∀ u v, B u v = B v u) (d : ∀ u, B u u = false)
    (p : B x y = true) : mark B x y x = true := by
  unfold mark
  rw [d,s y x,p]
  rfl

theorem represented (s : ∀ u v, B u v = B v u) (d : ∀ u, B u u = false)
    (p : B x y = true) (q : B a b = true) (e : trace B x y = trace B a b)
    {z : I} (h : Bearer.Bears B x y z) : mark B x y = mark B a b := by
  have k : mark B x y z = false := (h z).symm.trans (d z)
  have r : mark B a b z = false := by
    unfold mark
    rw [s a z,s b z,h a,h b]
    have w : mark B a b a = mark B a b b := by
      unfold mark
      rw [d,d,s b a,q]
      rfl
    have v := congrFun (congrFun e a) b
    rw [four,four,q,w] at v
    change (mark B x y a ^^ mark B x y b) = false
    simpa using v
  have c := (Bearer.triangle B s d p h).1
  have m := spread B e ((s z x).trans c) (k.trans r.symm)
  exact overlap B s p q e (anchor B s d p) (m.symm.trans (anchor B s d p))

-- A subtype indexes instances of the theorem. B is never applied to a pair.
abbrev Case := {p : I × I // B p.1 p.2 = true}
def dataOf (i : Case B) := trace B i.val.1 i.val.2
def goalOf (i : Case B) := mark B i.val.1 i.val.2
def Rec {X Y Z : Type} (r : X → Y) (g : X → Z) :=
  ∃ f : {v // ∃ x, r x = v} → Z, ∀ x, f ⟨r x,x,rfl⟩ = g x

theorem criterion (s : ∀ u v, B u v = B v u) (d : ∀ u, B u u = false) :
    Rec (dataOf B) (goalOf B) ↔ ∀ i j, dataOf B i = dataOf B j →
      ∃ t, goalOf B i t = true ∧ goalOf B j t = true := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    rw [h i j e]
    exact ⟨_,anchor B s d j.property,anchor B s d j.property⟩
  · intro h i j e
    obtain ⟨_,k,l⟩ := h i j e
    exact overlap B s i.property j.property e k l

theorem closed (s : ∀ u v, B u v = B v u) (d : ∀ u, B u u = false)
    (h : Outside.Closed B) : Rec (dataOf B) (goalOf B) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  obtain ⟨_,k⟩ := h _ _ i.property
  exact represented B s d i.property j.property e k

abbrev Live (u v : I) := {i : Case B // dataOf B i u v = true}
theorem oneBit (s : ∀ u v, B u v = B v u) (u v : I) :
    Rec (fun i : Live B u v => (dataOf B i.val,goalOf B i.val u))
      (fun i => goalOf B i.val) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  have a := congrArg Prod.fst e
  have b : goalOf B i.val u = goalOf B j.val u := congrArg Prod.snd e
  have both (w : Live B u v) (n : goalOf B w.val u = false) :
      goalOf B w.val v = true := by
    have g := w.property
    unfold dataOf at g
    unfold goalOf at *
    rw [four,n] at g
    exact (show B u v = true ∧ _ from by simpa using g).2
  cases k : goalOf B i.val u with
  | true => exact overlap B s i.val.property j.val.property a k (b.symm.trans k)
  | false => exact overlap B s i.val.property j.val.property a (both i k) (both j (b.symm.trans k))

def complete (i j : Fin 4) := decide (i ≠ j)
def left : Case complete := ⟨(0,1),rfl⟩
def right : Case complete := ⟨(2,3),rfl⟩
theorem collision :
    ¬ Rec (fun i : Live complete 0 2 => dataOf complete i.val)
      (fun i => goalOf complete i.val) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e : dataOf complete left = dataOf complete right := by
    funext u v
    exact (show ∀ a b, dataOf complete left a b = dataOf complete right a b by decide) u v
  have g := congrFun (h ⟨left,rfl⟩ ⟨right,rfl⟩ e) 0
  exact Bool.false_ne_true g.symm
end SelfBearing
#print axioms SelfBearing.criterion
#print axioms SelfBearing.closed
#print axioms SelfBearing.oneBit
#print axioms SelfBearing.collision

namespace SelfBearing
-- Arbitrarily large silent fibres, with all individual rows different.
variable {I : Type} [DecidableEq I]
def matching (a b : I × Bool) := decide (a.1 = b.1) && (a.2 ^^ b.2)
def sample (i : I) : Case (matching (I := I)) :=
  ⟨((i,false),(i,true)),by simp [matching]⟩
theorem answer (i j : I) (b : Bool) :
    goalOf matching (sample i) (j,b) = decide (i = j) := by
  cases b <;> simp [goalOf,mark,sample,matching] <;> rfl
theorem blank (i : I) : dataOf matching (sample i) = fun _ _ => false := by
  funext ⟨j,b⟩ ⟨k,c⟩
  change trace matching (i,false) (i,true) (j,b) (k,c) = false
  rw [four]
  change (matching (j,b) (k,c) && (goalOf matching (sample i) (j,b) ^^
    goalOf matching (sample i) (k,c))) = false
  rw [answer,answer]
  by_cases e : j = k <;> simp [matching,e]
theorem exactRepair {Y : Type} (r : I → Y) :
    Rec (fun i => (dataOf matching (sample i), r i))
        (fun i => goalOf matching (sample i)) ↔ ∀ i j, r i = r j → i = j := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have a := congrFun (h i j (by simp [blank,e])) (i,false)
    rw [answer,answer] at a
    exact (of_decide_eq_true (a.symm.trans (by simp))).symm
  · intro h i j e
    rw [h i j (congrArg Prod.snd e)]
end SelfBearing
#print axioms SelfBearing.exactRepair
