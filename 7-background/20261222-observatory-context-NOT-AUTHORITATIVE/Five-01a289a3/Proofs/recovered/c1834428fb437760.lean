import WittExtension
open Finset
namespace QB.Space
variable {V W : Type} [Fintype V] [Fintype W]

def frameSign (i j : Fin 6) : ℤ :=
  if i = j then 1 else if (i.val < 2 ↔ j.val < 2) then -1 else 1

namespace Witt
variable {I L : Type} [Fintype I] [Fintype L]

/-- Adjoin two lists of vectors to a subspace isometry. Dual witnesses test the
independence of each adjoining step, even when a vector has many neighbours. -/
theorem basis (A : Space V) (B : Space W) (g : V → ℤ) (k : W → ℤ)
    (q : ℤ) (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (f : I → V) (j : I → W) (inj : Function.Injective f) (jnj : Function.Injective j)
    (zero : ∃ i, f i = A.z ∧ j i = B.z)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i))
    (x : L → V) (y : L → W) (same : ∀ t, g (x t) = k (y t))
    (gram : ∀ t r, A.b (x t) (x r) = B.b (y t) (y r))
    (orth : ∀ t i, A.b (x t) (f i) = 1 ∧ B.b (y t) (j i) = 1)
    (da : ∀ t, ∃ p, (∀ i, A.b p (f i) = 1) ∧ A.b p (x t) = -1 ∧ ∀ u, u ≠ t → A.b p (x u) = 1)
    (db : ∀ t, ∃ p, (∀ i, B.b p (j i) = 1) ∧ B.b p (y t) = -1 ∧ ∀ u, u ≠ t → B.b p (y u) = 1) :
    ∃ F : V ≃ W, (∀ a b, F (A.add a b) = B.add (F a) (F b)) ∧
      (∀ a, g a = k (F a)) ∧ (∀ i, F (f i) = j i) ∧ ∀ t, F (x t) = y t := by
  classical
  have aux (U : Finset L) : ∃ (J : Type) (_ : Fintype J) (l : J → V) (m : J → W),
      Function.Injective l ∧ Function.Injective m ∧
      (∃ i, l i = A.z ∧ m i = B.z) ∧
      (∀ i u, ∃ v, l v = A.add (l i) (l u) ∧ m v = B.add (m i) (m u)) ∧
      (∀ i, g (l i) = k (m i)) ∧
      (∀ t i, A.b (x t) (l i) = B.b (y t) (m i)) ∧
      (∀ p, (∀ i, A.b p (f i) = 1) → (∀ u ∈ U, A.b p (x u) = 1) → ∀ i, A.b p (l i) = 1) ∧
      (∀ p, (∀ i, B.b p (j i) = 1) → (∀ u ∈ U, B.b p (y u) = 1) → ∀ i, B.b p (m i) = 1) ∧
      (∀ i, ∃ v, l v = f i ∧ m v = j i) ∧ (∀ t ∈ U, ∃ v, l v = x t ∧ m v = y t) := by
    induction U using Finset.induction_on with
    | empty =>
      exact ⟨I, inferInstance, f, j, inj, jnj, zero, add, quad,
        fun t i => (orth t i).1.trans (orth t i).2.symm, fun _ h _ => h, fun _ h _ => h,
        fun i => ⟨i,rfl,rfl⟩, by simp⟩
    | @insert a U ha ih =>
      obtain ⟨J, _, l, m, li, mi, ⟨o, lo, mo⟩, ad, qu, re, ort, ort', prev, old⟩ := ih
      have out : x a ∉ Set.range l := by
        rintro ⟨i, hi⟩
        obtain ⟨r,fo,ma,other⟩ := da a
        have prior := ort r fo (fun u hu => other u (by rintro rfl; contradiction))
        rw [← hi, prior i] at ma
        contradiction
      have out' : y a ∉ Set.range m := by
        rintro ⟨i, hi⟩
        obtain ⟨r,fo,ma,other⟩ := db a
        have prior := ort' r fo (fun u hu => other u (by rintro rfl; contradiction))
        rw [← hi, prior i] at ma
        contradiction
      refine ⟨J × Bool,inferInstance,extend A l (x a),extend B m (y a),
        extendInj A li (fun i u => (ad i u).imp (fun _ h => h.1)) _ out,
        extendInj B mi (fun i u => (ad i u).imp (fun _ h => h.2)) _ out',
        ⟨(o,false),lo,mo⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · intro i u
        obtain ⟨v,va,vb⟩ := ad i.1 u.1
        exact ⟨(v, i.2 != u.2), extendSum A va i.2 u.2, extendSum B vb i.2 u.2⟩
      · rintro ⟨i,b⟩
        cases b <;> simp [extend, bg.2.2.1 (x a) (l i), bk.2.2.1 (y a) (m i), same, re, qu]
      · rintro t ⟨i,b⟩
        cases b <;> simp [extend, A.mul, B.mul, gram, re]
      · rintro p po ht ⟨i,b⟩
        have ot := ort p po (fun u hu => ht u (mem_insert_of_mem hu))
        have oa := ht a (mem_insert_self a U)
        cases b <;> simp [extend, A.mul, ot, oa]
      · rintro p po ht ⟨i,b⟩
        have ot := ort' p po (fun u hu => ht u (mem_insert_of_mem hu))
        have oa := ht a (mem_insert_self a U)
        cases b <;> simp [extend, B.mul, ot, oa]
      · intro i
        obtain ⟨v,u,w⟩ := prev i
        exact ⟨(v,false),u,w⟩
      · intro t ht
        rcases mem_insert.mp ht with rfl | h
        · exact ⟨(o,true),by simp [extend,lo,A.zero],by simp [extend,mo,B.zero]⟩
        obtain ⟨v,u,w⟩ := old t h
        exact ⟨(v,false),u,w⟩
  obtain ⟨J, _, l, m, li, mi, z, ad, qu, _, _, _, prev, old⟩ := aux univ
  obtain ⟨F, ap, qp, keep⟩ := A.witt B g k q bg bk size l m li mi z ad qu
  refine ⟨F, ap, qp, ?_, ?_⟩
  · intro i
    obtain ⟨v,u,w⟩ := prev i
    rw [←u, keep, w]
  · intro t
    obtain ⟨v,u,w⟩ := old t (mem_univ _)
    rw [←u, keep, w]

/-- The inverse of the sign Gram matrix uses the opposite member of the first
pair and the other three members of the four-vertex clique. -/
theorem dualIndices : ∀ i : Fin 6, ∃ a b c : Fin 6, ∀ t : Fin 6,
    frameSign a t * (frameSign b t * frameSign c t) = if t = i then -1 else 1 := by
  let a := fun i : Fin 6 => (if i = 0 then 1 else if i = 1 then 0 else if i = 2 then 3 else 2 : Fin 6)
  let b := fun i : Fin 6 => (if i.val < 2 then 0 else if i.val < 4 then 4 else 3 : Fin 6)
  let c := fun i : Fin 6 => (if i.val < 2 then 0 else if i = 5 then 4 else 5 : Fin 6)
  have h : ∀ i t : Fin 6,
      frameSign (a i) t * (frameSign (b i) t * frameSign (c i) t) =
        if t = i then -1 else 1 := by
    unfold a b c
    decide
  exact fun i => ⟨a i, b i, c i, h i⟩

omit [Fintype I] [Fintype V] in
theorem dual (A : Space V) (f : I → V) (x : Fin 6 → V)
    (ax : ∀ i j, A.b (x i) (x j) = frameSign i j)
    (ox : ∀ t i, A.b (x t) (f i) = 1) (t : Fin 6) :
    ∃ p, (∀ i, A.b p (f i) = 1) ∧ A.b p (x t) = -1 ∧ ∀ u, u ≠ t → A.b p (x u) = 1 := by
  obtain ⟨a,b,c,h⟩ := dualIndices t
  let p := A.add (x a) (A.add (x b) (x c))
  have rule (v : V) : A.b p v = A.b (x a) v * (A.b (x b) v * A.b (x c) v) := by
    unfold p
    rw [A.sym, A.mul, A.mul, A.sym v (x a), A.sym v (x b), A.sym v (x c)]
  refine ⟨p, fun i => ?_, ?_, fun u ne => ?_⟩
  · rw [rule, ox, ox, ox, one_mul, one_mul]
  · rw [rule, ax, ax, ax, h, ite_eq_left rfl]
  · rw [rule, ax, ax, ax, h, ite_eq_right ne]
end Witt

/-- Extend an isomorphism on S and any pair of matched six-vector frames
with the prescribed Gram matrix to the full ambient space. -/
theorem extendFrame (A : Space V) (B : Space W) (g : V → ℤ) (k : W → ℤ) (q : ℤ)
    (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (S : Finset V) (T : Finset W) (sz : A.z ∈ S)
    (sc : ∀ a b, a ∈ S → b ∈ S → A.add a b ∈ S)
    (gs : ∀ a, a ∈ S → g a = 1) (kt : ∀ b, b ∈ T → k b = 1)
    (f : V → W) (fz : f A.z = B.z) (fi : Set.InjOn f ↑S) (ft : ∀ a, a ∈ S → f a ∈ T)
    (fa : ∀ a b, a ∈ S → b ∈ S → f (A.add a b) = B.add (f a) (f b))
    (x : Fin 6 → V) (y : Fin 6 → W) (same : ∀ i, g (x i) = k (y i))
    (ax : ∀ i j, A.b (x i) (x j) = frameSign i j)
    (by' : ∀ i j, B.b (y i) (y j) = frameSign i j)
    (ox : ∀ i a, a ∈ S → A.b (x i) a = 1) (oy : ∀ i b, b ∈ T → B.b (y i) b = 1) :
    ∃ F : V ≃ W, (∀ a b, F (A.add a b) = B.add (F a) (F b)) ∧
      (∀ a, g a = k (F a)) ∧ (∀ a, a ∈ S → F a = f a) ∧ ∀ i, F (x i) = y i := by
  classical
  let l : ↥S → V := fun s => s.1
  let m : ↥S → W := fun s => f s.1
  have li : Function.Injective l := fun _ _ h => Subtype.ext h
  have mi : Function.Injective m := fun s t h => Subtype.ext (fi s.2 t.2 h)
  have z : ∃ i, l i = A.z ∧ m i = B.z := ⟨⟨A.z,sz⟩,rfl,fz⟩
  have ad (s t : ↥S) : ∃ u, l u = A.add (l s) (l t) ∧ m u = B.add (m s) (m t) :=
    ⟨⟨_,sc _ _ s.2 t.2⟩,rfl,fa _ _ s.2 t.2⟩
  have qu (s : ↥S) : g (l s) = k (m s) := (gs _ s.2).trans (kt _ (ft _ s.2)).symm
  have gram (i j : Fin 6) := (ax i j).trans (by' i j).symm
  have ort (i : Fin 6) (s : ↥S) : A.b (x i) (l s) = 1 ∧ B.b (y i) (m s) = 1 :=
    ⟨ox _ _ s.2,oy _ _ (ft _ s.2)⟩
  obtain ⟨F,ap,qp,old,h⟩ := Witt.basis A B g k q bg bk size l m li mi z ad qu x y same gram ort
    (Witt.dual A l x ax (fun i s => (ort i s).1)) (Witt.dual B m y by' (fun i s => (ort i s).2))
  exact ⟨F,ap,qp,fun a ha => old ⟨a,ha⟩,h⟩
end QB.Space

#print axioms QB.Space.Witt.basis
#print axioms QB.Space.Witt.dualIndices
#print axioms QB.Space.Witt.dual
#print axioms QB.Space.extendFrame
