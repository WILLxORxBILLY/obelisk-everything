import HistoryFacts
/-! The six triangle words live in three nonidle slots. Two local
decoders leave just two patterns. One of them contradicts reuse. -/
namespace TwistStudy.Memory.Privilege
open Return Joint Circuit
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
set_option synthInstance.maxSize 4096
variable {m : Machine} {i j k : Key}
theorem perm.turn (h : perm i j k) : perm j k i := ⟨h.2.2,Ne.symm h.1,Ne.symm h.2.1⟩
theorem perm.swap (h : perm i j k) : perm j i k := ⟨Ne.symm h.1,h.2.2,h.2.1⟩

def Good (A B C : Move) := ∀ x, Origin A B C x
theorem Good.rev {A B C : Move} (h : Good A B C) : Good A C B := fun x => (h x).symm

-- a,b,c,d,e,f denote ABC, ACB, BAC, BCA, CAB, CBA.
def Pattern {Y : Type} (p q a b c d e f : Y) :=
  (p = q ∧ a = d ∧ d = e ∧ b = c ∧ c = f) ∨
  (p ≠ q ∧ a = q ∧ f = q ∧ c = p ∧ e = p ∧ b = d)

theorem slots : ∀ o p q a b c d e f : V, p ≠ o → q ≠ o →
    a ≠ o → b ≠ o → c ≠ o → d ≠ o → e ≠ o → f ≠ o →
    p ≠ a → p ≠ b → p ≠ d → p ≠ f → q ≠ b → q ≠ e → q ≠ c → q ≠ d →
    a ≠ b → a ≠ c → c ≠ d → d ≠ f → e ≠ b → e ≠ f →
    Pattern p q a b c d e f := by
  intro o p q a b c d e f po qo ao bo co d₀ eo fo pa pb pd pf qb qe qc qd ab ac cd df eb ef
  have cover (v : V) (n : v ≠ o) : v = a ∨ v = b ∨ v = p := by
    by_cases l : v = a
    · exact .inl l
    by_cases r : v = b
    · exact .inr (.inl r)
    exact .inr (.inr (WithoutRenaming.shared o a b v p (Ne.symm ao) (Ne.symm bo) ab
      ⟨n,l,r⟩ ⟨po,pa,pb⟩))
  have := cover q qo
  have hc := cover c co
  have hd := cover d d₀
  have he := cover e eo
  have hf := cover f fo
  unfold Pattern; grind

theorem shapes (h : perm i j k)
    (left : Good (step m i) (step m j) (step m k))
    (right : Good (step m j) (step m i) (step m k)) (x : X) :
    let A := step m i; let B := step m j; let C := step m k
    Pattern (A (A x)) (B (B x)) (A (B (C x))) (A (C (B x)))
      (B (A (C x))) (B (C (A x))) (C (A (B x))) (C (B (A x))) := by
  intro A B C
  let p := A (A x); let q := B (B x)
  let a := A (B (C x)); let b := A (C (B x)); let c := B (A (C x))
  let d := B (C (A x)); let e := C (A (B x)); let f := C (B (A x))
  have hp : p.1 = x.1 := closedSq m i x
  have hq : q.1 = x.1 := closedSq m j x
  have ha : a.1 = x.1 := closedTri m h x
  have hb : b.1 = x.1 := closedTri m h.swap.turn x
  have hc : c.1 = x.1 := closedTri m h.swap x
  have hd : d.1 = x.1 := closedTri m h.turn x
  have he : e.1 = x.1 := closedTri m h.turn.turn x
  have hf : f.1 = x.1 := closedTri m h.swap.turn.turn x
  have diff {u v : X} (l : u.1 = x.1) (r : v.1 = x.1) (n : u ≠ v) :
      u.2 ≠ v.2 := fun eq => n (Prod.ext (l.trans r.symm) eq)
  have z := slots x.2 p.2 q.2 a.2 b.2 c.2 d.2 e.2 f.2
    (diff hp rfl (square m i x)) (diff hq rfl (square m j x))
    (diff ha rfl (triangle m h x)) (diff hb rfl (triangle m h.swap.turn x))
    (diff hc rfl (triangle m h.swap x)) (diff hd rfl (triangle m h.turn x))
    (diff he rfl (triangle m h.turn.turn x)) (diff hf rfl (triangle m h.swap.turn.turn x))
    (diff hp ha (fun r => (left x).1 (inj m i _ _ r)))
    (diff hp hb (fun r => (left x).2 (inj m i _ _ r)))
    (diff hp hd (left (A x)).1) (diff hp hf (left (A x)).2)
    (diff hq hb (right (B x)).1) (diff hq he (right (B x)).2)
    (diff hq hc (fun r => (right x).1 (inj m j _ _ r)))
    (diff hq hd (fun r => (right x).2 (inj m j _ _ r)))
    (diff ha hb (fun r => order m h.turn x (inj m i _ _ r)))
    (diff ha hc (order m h (C x)))
    (diff hc hd (fun r => order m h.swap.turn x (inj m j _ _ r)))
    (diff hd hf (order m h.turn (A x)))
    (diff he hb (order m h.turn.turn (B x)))
    (diff he hf (fun r => order m h x (inj m k _ _ r)))
  change Pattern p q a b c d e f
  simp only [Pattern,ne_eq,Prod.ext_iff,hp,hq,ha,hb,hc,hd,he,hf,true_and]
  exact z

theorem equal_squares (un : Uniform m) (h : perm i j k)
    (left : Good (step m i) (step m j) (step m k))
    (right : Good (step m j) (step m i) (step m k)) (x : X) :
    step m i (step m i x) = step m j (step m j x) := by
  apply Classical.byContradiction; intro ne
  let A := step m i; let B := step m j; let C := step m k
  let P := fun y => A (A y); let Q := fun y => B (B y)
  let K := fun y => A (C (B y))
  have pat (y : X) : A (B (C y)) = Q y ∧ C (B (A y)) = Q y ∧
      B (A (C y)) = P y ∧ C (A (B y)) = P y ∧ K y = B (C (A y)) := by
    rcases shapes h left right y with l|r
    · exact False.elim (ne (un [i,i] [j,j] y l.1 x))
    · exact r.2
  have pb (y) : P (B y) = B (K y) := (pat (B y)).2.2.1.symm
  have kb (y) : K (B y) = B (P y) :=
    (pat (B y)).2.2.2.2.trans (congrArg B (pat y).2.2.2.1)
  have pq (y) : P (Q y) = Q (P y) := (pb (B y)).trans (congrArg B (kb y))
  have qc (y) : Q (C y) = C (P y) :=
    (pat (C y)).2.1.symm.trans (congrArg C (pat y).2.2.1)
  have e : A (B (K (C x))) = A (B (Q (C x))) := calc
    _ = P (A (B (C x))) := congrArg A (pb (C x)).symm
    _ = P (Q x) := congrArg P (pat x).1
    _ = Q (P x) := pq x
    _ = A (B (C (P x))) := (pat (P x)).1.symm
    _ = _ := congrArg (fun y => A (B y)) (qc x).symm
  exact (right (B (C x))).1 (inj m j _ _ (inj m i _ _ e)).symm

#print axioms slots
#print axioms shapes
#print axioms equal_squares
end TwistStudy.Memory.Privilege
