import Fifth

/-! Count observable futures using only changes wholly inside a continuation.
The number of hidden states, and the order used to number the questions, are free. -/
namespace ChangeQuestion.Three
open Return Record Layer
set_option autoImplicit false
abbrev Q := Fin 3
variable {S : Type} {M : Machine Q S} {s : S} {i j k : Q}

def AtMost (M : Machine Q S) (s : S) : Prop :=
  ∃ a b c : S, ∀ w, Same M (go M s w) a ∨ Same M (go M s w) b ∨ Same M (go M s w) c

def Covers (M : Machine Q S) (s a b c : S) : Prop :=
  ∀ w, Same M (go M s w) a ∨ Same M (go M s w) b ∨ Same M (go M s w) c

theorem disjoint {u v r : S} (h : ¬ Same M u v) (a : Same M u r) (b : Same M v r) : False :=
  h (same_trans M a (same_symm M b))

theorem enumerate {a b c : List Q} (h : AtMost M s)
    (ab : ¬ Same M (go M s a) (go M s b))
    (ac : ¬ Same M (go M s a) (go M s c))
    (bc : ¬ Same M (go M s b) (go M s c)) :
    Covers M s (go M s a) (go M s b) (go M s c) := by
  obtain ⟨p,q,r,t⟩ := h
  intro w
  have transport {u : List Q} {d : S} (e : Same M (go M s w) d) (g : Same M (go M s u) d) :
      Same M (go M s w) (go M s u) := same_trans M e (same_symm M g)
  rcases t a with e|e|e <;> rcases t b with f|f|f <;> rcases t c with g|g|g
    <;> first | exact (disjoint ab e f).elim | exact (disjoint ac e g).elim |
      exact (disjoint bc f g).elim | skip
  all_goals
    rcases t w with d|d|d <;> first
      | exact .inl (transport d e)
      | exact .inr (.inl (transport d f))
      | exact .inr (.inr (transport d g))

theorem spare (i j : Q) : ∃ k, i ≠ k ∧ j ≠ k :=
  Layer.outside (x := (0 : Q)) (y := 1) (z := 2) (by decide) (by decide) (by decide) i j

theorem different {a b : S} {p q : Q} (e : diff M a p q = true)
    (f : diff M b p q = false) : ¬ Same M a b := by
  intro same
  have g : diff M a p q = diff M b p q := same [p,q] [] p q [] rfl
  rw [e,f] at g
  contradiction

variable (d : Data M s)
include d

theorem first (i : Q) : ¬ Same M s (one M s i) := by
  obtain ⟨j,a,_⟩ := spare i i
  obtain ⟨k,c,b⟩ := spare i j
  intro e
  exact different (d.cycle j k i b c.symm a.symm).2.1 (d.cycle i j k a b c).2.2
    (stable M e [j])

theorem second (a : i ≠ j) : ¬ Same M s (two M s i j) := by
  obtain ⟨k,c,b⟩ := spare i j
  exact different (d.cycle k i j c.symm a b.symm).1 (d.cycle i j k a b c).2.2

theorem apart (a : i ≠ j) : ¬ Same M (one M s j) (two M s i j) := by
  obtain ⟨k,c,b⟩ := spare i j
  exact different (d.cycle j k i b c.symm a.symm).2.1 (d.cycle i j k a b c).2.2

theorem lower (a : i ≠ j) :
    ¬ Same M s (one M s j) ∧ ¬ Same M s (two M s i j) ∧
      ¬ Same M (one M s j) (two M s i j) := ⟨first d j,second d a,apart d a⟩

theorem full (h : AtMost M s) (a : i ≠ j) : Covers M s s (one M s j) (two M s i j) :=
  enumerate (a := []) (b := [j]) (c := [i,j]) h (first d j) (second d a) (apart d a)

theorem ordered_collision (h : AtMost M s) :
    ∃ x y z : Q, x ≠ y ∧ y ≠ z ∧ x ≠ z ∧ Same M (one M s x) (one M s y) := by
  by_cases e : Same M (one M s 0) (one M s 1)
  · exact ⟨0,1,2,by decide,by decide,by decide,e⟩
  have all := enumerate (a := []) (b := [0]) (c := [1]) h (first d 0) (first d 1) e
  rcases all [2] with f|f|f
  · exact (first d 2 (same_symm M f)).elim
  · exact ⟨2,0,1,by decide,by decide,by decide,f⟩
  · exact ⟨2,1,0,by decide,by decide,by decide,f⟩

theorem collision (h : AtMost M s) :
    ∃ i j : Q, i ≠ j ∧ Same M (one M s i) (one M s j) := by
  obtain ⟨i,j,_,a,_,_,e⟩ := ordered_collision d h
  exact ⟨i,j,a,e⟩

theorem failed_replay (h : AtMost M s) : ∃ x, ¬ Same M s (two M s x x) := by
  obtain ⟨x,y,_,a,_,_,e⟩ := ordered_collision d h
  exact ⟨x,fun g => second d a.symm (same_trans M g (stable M e [x]))⟩

theorem incomplete (h : AtMost M s) : ¬ Cut.Separates M s := by
  obtain ⟨x,no⟩ := failed_replay d h
  exact fun sep => no (same_symm M (Cut.inevitable sep [] [x]))

omit d

def Uniform (M : Machine Q S) (s b c : S) : Prop :=
  Covers M s s b c ∧ ¬ Same M s b ∧ ¬ Same M s c ∧ ¬ Same M b c ∧
  (∀ i, Same M (one M s i) b) ∧ (∀ i, Same M (M.step i b) c) ∧
  (∀ i j, i ≠ j → diff M b i j = true ∧ diff M c i j = false)

structure Paired (M : Machine Q S) (s : S) (x y z : Q) : Prop where
  xy : x ≠ y
  yz : y ≠ z
  xz : x ≠ z
  covers : Covers M s s (one M s x) (one M s z)
  pair : Same M (one M s x) (one M s y)
  distinct : ¬ Same M (one M s x) (one M s z)
  bx : Same M (two M s x x) (one M s z)
  by' : Same M (two M s x y) (one M s z)
  bz : Same M (two M s x z) (one M s x)
  cx : Same M (two M s z x) (one M s z)
  cy : Same M (two M s z y) (one M s z)

theorem test {p t : S} (e : Same M p t) (i j : Q) : diff M p i j = diff M t i j :=
  e [i,j] [] i j [] rfl

include d
theorem uniform (h : AtMost M s)
    (same : ∀ i j, Same M (one M s i) (one M s j)) :
    Uniform M s (one M s 0) (two M s 1 0) := by
  have a : (1 : Q) ≠ 0 := by decide
  have c := full d h a
  have branch (u v : Q) (n : u ≠ v) :
      Same M (two M s u v) (two M s 1 0) := by
    rcases c [u,v] with f|f|f
    · exact (second d n (same_symm M f)).elim
    · exact (apart d n (same_trans M (same v 0) (same_symm M f))).elim
    · exact f
  refine ⟨c,first d 0,second d a,apart d a,fun i => same i 0,?_,?_⟩
  · intro j
    obtain ⟨i,r,_⟩ := spare j j
    exact same_trans M (stable M (same 0 i) [j]) (branch i j r.symm)
  · intro i j ij
    obtain ⟨k,ik,jk⟩ := spare i j
    constructor
    · rw [test (same 0 k)]
      exact (d.cycle k i j ik.symm ij jk.symm).2.1
    · rw [← test (branch j k jk)]
      exact (d.cycle j k i jk ik.symm ij.symm).2.2

omit d in
theorem third (a : i ≠ j) (b : j ≠ k) (c : i ≠ k) (t : Q) :
    t = i ∨ t = j ∨ t = k := by
  revert t
  revert i j k
  decide +kernel

theorem structure_of_three (h : AtMost M s) :
    Uniform M s (one M s 0) (two M s 1 0) ∨ ∃ x y z, Paired M s x y z := by
  obtain ⟨x,y,z,a,b,c,e⟩ := ordered_collision d h
  by_cases n : Same M (one M s x) (one M s z)
  · left
    have all (t : Q) : Same M (one M s x) (one M s t) := by
      rcases third a b c t with hx|hy|hz
      · rw [hx]; exact same_refl _ _
      · rw [hy]; exact e
      · rw [hz]; exact n
    exact uniform d h (fun i j => same_trans M (same_symm M (all i)) (all j))
  right
  have all : Covers M s s (one M s x) (one M s z) :=
    enumerate (a := []) (b := [x]) (c := [z]) h (first d x) (first d z) n
  have toC {u v : Q} (r : u ≠ v) (t : Same M (one M s x) (one M s v)) :
      Same M (two M s u v) (one M s z) := by
    rcases all [u,v] with f|f|f
    · exact (second d r (same_symm M f)).elim
    · exact (apart d r (same_symm M (same_trans M f t))).elim
    · exact f
  refine ⟨x,y,z,a,b,c,all,e,n,?_,toC a e,?_,toC c.symm (same_refl M _),toC b.symm e⟩
  · exact same_trans M (stable M e [x]) (toC a.symm (same_refl M _))
  · rcases all [x,z] with f|f|f
    · exact (second d c (same_symm M f)).elim
    · exact f
    · exact (apart d c (same_symm M f)).elim

omit d in
theorem reset (p : Paired M s i j k) (w : List Q) :
    Same M (go M s (w ++ [i,i])) (one M s k) := by
  rw [Return.append]
  rcases p.covers w with f|f|f
  · exact same_trans M (stable M f [i,i]) p.bx
  · exact same_trans M (stable M f [i,i]) (same_trans M (stable M p.bx [i]) p.cx)
  · exact same_trans M (stable M f [i,i]) (same_trans M (stable M p.cx [i]) p.cx)

omit d
open Cut Triangle
variable {b c : S}
theorem paired_loss (p : Paired M s i j k) : Fifth.Loss M s := by
  exact ⟨[i],[k],[i,i],p.distinct,same_trans M (reset p _) (same_symm M (reset p _))⟩

theorem paired_zero (p : Paired M s i j k) (D : Test Q) (law : Law M s D) (u v : List Q) :
    D u v = false := by
  cases e : D u v with
  | false => rfl
  | true =>
    exact ((Persistence.apart_iff _ _).mp (Persistence.bound D law u v e) [i,i]
      (same_trans M (reset p _) (same_symm M (reset p _)))).elim

theorem orbit (h : Uniform M s b c) (i j : Q) : Same M (two M s i j) c :=
  same_trans M (stable M (h.2.2.2.2.1 i) [j]) (h.2.2.2.2.2.1 j)

theorem cyclic (h : Uniform M s b c) :
    ¬ Fifth.Loss M s ↔ ∀ q, Same M (M.step q c) s := by
  have orig := h
  obtain ⟨all,ab,_,bc,first,second,_⟩ := orig
  constructor
  · intro no q
    have e := orbit h q q
    have f : Same M (go M s [q,q,q]) (M.step q c) := stable M e [q]
    rcases all [q,q,q] with a|a|a
    · exact same_trans M (same_symm M f) a
    · exact (no ⟨[q,q],[],[q],fun g => h.2.2.1 (same_trans M (same_symm M g) e),
        same_trans M a (same_symm M (first q))⟩).elim
    · exact (no ⟨[q,q],[q],[q],fun g => bc (same_trans M (same_symm M (first q))
        (same_trans M (same_symm M g) e)),same_trans M a (same_symm M e)⟩).elim
  intro close
  have loop (w : List Q) (i : Q) : Same M (go M s w) (go M (go M s w) [i,i,i]) := by
    have a : Same M (go M s [i,i,i]) s :=
      same_trans M (stable M (orbit h i i) [i]) (close i)
    have f : Same M (go M b [i,i,i]) b :=
      same_trans M (stable M (second i) [i,i])
        (same_trans M (stable M (close i) [i]) (first i))
    have g : Same M (go M c [i,i,i]) c :=
      same_trans M (stable M (close i) [i,i]) (orbit h i i)
    rcases all w with p|p|p
    · exact same_trans M p (same_symm M (same_trans M (stable M p _) a))
    · exact same_trans M p (same_symm M (same_trans M (stable M p _) f))
    · exact same_trans M p (same_symm M (same_trans M (stable M p _) g))
  have cancel (w u v : List Q) (eq : Same M (go M s (u ++ w)) (go M s (v ++ w))) :
      Same M (go M s u) (go M s v) := by
    induction w generalizing u v with
    | nil => simpa using eq
    | cons i w ih =>
      have e := ih (u ++ [i]) (v ++ [i]) (by simpa using eq)
      rw [Return.append,Return.append] at e
      exact same_trans M (loop u i)
        (same_trans M (stable M e [i,i]) (same_symm M (loop v i)))
  rintro ⟨u,v,w,ne,same⟩
  exact ne (cancel w u v same)

private theorem rev {motive : List Q → Prop} (w : List Q)
    (nil : motive []) (append_singleton : ∀ u i, motive u → motive (u ++ [i])) : motive w := by
  have step (u : List Q) : motive u.reverse := by
    induction u with
    | nil => exact nil
    | cons i u ih => rw [List.reverse_cons]; exact append_singleton _ _ ih
  simpa using step w.reverse

theorem uniform_readable (h : Uniform M s b c) (f : Q → Bool) :
    readable M s f ↔ (∀ i, f i = false) ∨ ((∀ i, f i = true) ∧ ∀ i, Same M (M.step i c) b) := by
  have orig := h
  obtain ⟨all,ab,_,bc,g,jump,_⟩ := orig
  constructor
  · intro read
    have same (i : Q) : f i = f 0 := by
      simpa [parity] using read [i] [0] (same_trans M (g i) (same_symm M (g 0)))
    cases z : f 0 with
    | false => exact .inl (fun i => (same i).trans z)
    | true =>
      have on (i : Q) := (same i).trans z
      refine .inr ⟨on,fun i => ?_⟩
      have e := orbit h i i
      have t : Same M (go M s [i,i,i]) (M.step i c) := stable M e [i]
      rcases all [i,i,i] with a|a|a
      · have bad := read [i,i,i] [] a
        simp [parity,on] at bad
      · exact same_trans M (same_symm M t) a
      · have bad := read [i,i,i] [i,i] (same_trans M a (same_symm M e))
        simp [parity,on] at bad
  rintro (off | ⟨on,back⟩)
  · have constant (w : List Q) : parity f w = false := by
      induction w with
      | nil => rfl
      | cons i w ih => simp [parity,off,ih]
    intro u v _
    rw [constant,constant]
  have color (w : List Q) : parity f w = true ↔ Same M (go M s w) b := by
    induction w using rev with
    | nil => exact ⟨fun t => Bool.noConfusion t,fun t => (ab t).elim⟩
    | append_singleton u i ih =>
      rw [parity_append,Return.append]
      simp only [parity,on,Bool.xor_false]
      rcases all u with e|e|e
      · have no : parity f u ≠ true := fun t => ab (same_trans M (same_symm M e) (ih.mp t))
        rw [Bool.eq_false_iff.mpr no]
        exact ⟨fun _ => same_trans M (stable M e [i]) (g i),fun _ => rfl⟩
      · rw [ih.mpr e]
        exact ⟨fun t => Bool.noConfusion t,fun t =>
          (bc (same_trans M (same_symm M t) (same_trans M (stable M e [i]) (jump i)))).elim⟩
      · have no : parity f u ≠ true := fun t => bc (same_trans M (same_symm M (ih.mp t)) e)
        rw [Bool.eq_false_iff.mpr no]
        exact ⟨fun _ => same_trans M (stable M e [i]) (back i),fun _ => rfl⟩
  intro u v eq
  have iff : parity f u = true ↔ parity f v = true := by
    rw [color,color]
    exact ⟨fun e => same_trans M (same_symm M eq) e,fun e => same_trans M eq e⟩
  revert iff
  cases parity f u <;> cases parity f v <;> decide

end ChangeQuestion.Three
#print axioms ChangeQuestion.Three.disjoint
#print axioms ChangeQuestion.Three.enumerate
#print axioms ChangeQuestion.Three.spare
#print axioms ChangeQuestion.Three.different
#print axioms ChangeQuestion.Three.first
#print axioms ChangeQuestion.Three.second
#print axioms ChangeQuestion.Three.apart
#print axioms ChangeQuestion.Three.lower
#print axioms ChangeQuestion.Three.full
#print axioms ChangeQuestion.Three.ordered_collision
#print axioms ChangeQuestion.Three.collision
#print axioms ChangeQuestion.Three.failed_replay
#print axioms ChangeQuestion.Three.incomplete
#print axioms ChangeQuestion.Three.test
#print axioms ChangeQuestion.Three.uniform
#print axioms ChangeQuestion.Three.third
#print axioms ChangeQuestion.Three.structure_of_three
#print axioms ChangeQuestion.Three.reset
#print axioms ChangeQuestion.Three.paired_loss
#print axioms ChangeQuestion.Three.paired_zero
#print axioms ChangeQuestion.Three.orbit
#print axioms ChangeQuestion.Three.cyclic
#print axioms ChangeQuestion.Three.uniform_readable
