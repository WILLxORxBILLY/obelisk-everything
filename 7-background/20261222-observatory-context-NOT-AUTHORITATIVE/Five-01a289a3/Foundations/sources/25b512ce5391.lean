import AllDecorations
import Lifts

/-! Intrinsic table test, with arbitrary relabeling allowed. The scope
is permutation supports with rank-one rational equivariance maps. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory
open Circuit.Routes
set_option maxHeartbeats 12000000

abbrev Allowed (A : Dec) (e : Bool) := Split (delta A e)
def Table (A : Dec) (op : Law) := ∃ lab : Bool → T → E,
  (∀ a, ∃ e u, Allowed A e u ∧ lab e u = a) ∧
  (∀ e f u w, Allowed A e u → Allowed A f w →
    (lab e u = lab f w ↔ e = f ∧ Gauge u w)) ∧
  (∀ e f u w, Allowed A e u → Allowed A f w →
    Allowed A (e ^^ f) (composeT e u w) ∧
    lab (e ^^ f) (composeT e u w) = op (lab e u) (lab f w))

theorem classes {t e f : Bool} {u w : T} (p : Valid t e u) (q : Valid t f w)
    {a b : E} (hu : Represents t e u a) (hw : Represents t f w b) :
    a = b ↔ e = f ∧ Gauge u w := by
  have ca := canonical t a
  have cb := canonical t b
  rw [hu.1] at ca; rw [hw.1] at cb
  obtain ⟨m,hm⟩ := (gauge_iff p ca).mp hu.2
  obtain ⟨n,hn⟩ := (gauge_iff q cb).mp hw.2
  constructor
  · rintro rfl
    have eq := hu.1.symm.trans hw.1
    subst f
    refine ⟨rfl,(gauge_iff p q).mpr ⟨m-n,?_⟩⟩; push_cast; grind
  · rintro ⟨rfl,h⟩
    obtain ⟨r,hr⟩ := (gauge_iff p q).mp h
    refine unique p a b hu ⟨hw.1,(gauge_iff p cb).mpr ⟨r+n,?_⟩⟩
    push_cast; grind

theorem table_of {t : Bool} {A : Dec} (v : T)
    (red : ∀ e u, Allowed A e u ↔ Valid t e (adjust v e u)) : Table A (prod t) := by
  classical
  let lab := fun e u => if h : Allowed A e u then Classical.choose (complete ((red e u).mp h)) else 0
  have spec (e u) (p : Allowed A e u) : Represents t e (adjust v e u) (lab e u) := by
    simp only [lab,dite_eq_left p]
    exact Classical.choose_spec (complete ((red e u).mp p))
  refine ⟨lab,?_,?_,?_⟩
  · intro a
    let u : T := fun s g => canon t a s g + (v (s ^^ shift a) g - v s g)
    have eq : adjust v (shift a) u = canon t a := by funext s g; unfold adjust u; grind
    have p := (red (shift a) u).mpr (eq.symm ▸ canonical t a)
    refine ⟨shift a,u,p,unique ((red _ _).mp p) _ _ (spec _ _ p) ⟨rfl,?_⟩⟩
    rw [eq]
    exact ⟨fun _ => 0,fun _ _ => ⟨0,by grind⟩⟩
  · intro e f u w p q
    rw [classes ((red _ _).mp p) ((red _ _).mp q) (spec _ _ p) (spec _ _ q)]
    by_cases he : e = f
    · subst f; rw [faithful]
    · simp [he]
  · intro e f u w p q
    have pu := (red _ _).mp p
    have qw := (red _ _).mp q
    have r := (red _ _).mpr ((natural v e f u w).symm ▸ mul_valid pu qw)
    refine ⟨r,unique ((red _ _).mp r) _ _ (spec _ _ r) ?_⟩
    rw [natural]
    have a := spec _ _ p
    have b := spec _ _ q
    generalize lab e u = i at a ⊢
    generalize lab f w = j at b ⊢
    obtain ⟨rfl,ha⟩ := a
    obtain ⟨rfl,hb⟩ := b
    exact multiply i j pu qw ha hb

theorem incompatible (A : Dec) (d : Table A D) (h : Table A H) : False := by
  obtain ⟨p,onP,eqP,mulP⟩ := d
  obtain ⟨q,_,eqQ,mulQ⟩ := h
  let e := fun a => Classical.choose (onP a)
  let u := fun a => Classical.choose (Classical.choose_spec (onP a))
  have s (a) : Allowed A (e a) (u a) ∧ p (e a) (u a) = a :=
    Classical.choose_spec (Classical.choose_spec (onP a))
  let f := fun a => q (e a) (u a)
  have hom (a b) : f (D a b) = H (f a) (f b) := by
    obtain ⟨r,k⟩ := mulP _ _ _ _ (s a).1 (s b).1
    rw [(s a).2,(s b).2] at k
    exact ((eqQ _ _ _ _ (s _).1 r).mpr ((eqP _ _ _ _ (s _).1 r).mp
      ((s _).2.trans k.symm))).trans (mulQ _ _ _ _ (s a).1 (s b).1).2
  have eq := (eqP _ _ _ _ (s 2).1 (s 0).1).mpr
    ((eqQ _ _ _ _ (s 2).1 (s 0).1).mp (sign_lost f hom))
  rw [(s 2).2,(s 0).2] at eq
  exact (by decide : (2:E) ≠ 0) eq

theorem end_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) :
    (∃ A, Decorates f d i l A) ∧ ∀ A, Decorates f d i l A →
      (Table A D ↔ Matches f zero) ∧ (Table A H ↔ Matches f twist) ∧
      (Table A H ↔ Changes f d i) := by
  have branch (t : Bool) (h : Matches f (bulk t)) :
      (∃ A, Decorates f d i l A) ∧ ∀ A, Decorates f d i l A → Table A (prod t) := by
    obtain ⟨C,hc,_⟩ := change_bulk h d hd odd i l
    refine ⟨⟨C,hc⟩,fun A ha => ?_⟩
    obtain ⟨v,hv⟩ := reduce_all h d hd odd i l A ha
    exact table_of v hv
  have ex : ∃ A, Decorates f d i l A := (cases_bulk f hf).elim
    (fun h => (branch false h).1) (fun h => (branch true h).1)
  refine ⟨ex,fun A ha => ?_⟩
  have flat : Table A D ↔ Matches f zero :=
    ⟨fun p => (cases_bulk f hf).resolve_right (fun q => incompatible A p ((branch true q).2 A ha)),
      fun h => (branch false h).2 A ha⟩
  have twistH : Table A H ↔ Matches f twist :=
    ⟨fun p => (cases_bulk f hf).resolve_left (fun q => incompatible A ((branch false q).2 A ha) p),
      fun h => (branch true h).2 A ha⟩
  exact ⟨flat,twistH,by rw [detect f hf d hd i, and_iff_right odd]; exact twistH⟩

#print axioms table_of
#print axioms incompatible
#print axioms end_iff
end TwistStudy.Memory
