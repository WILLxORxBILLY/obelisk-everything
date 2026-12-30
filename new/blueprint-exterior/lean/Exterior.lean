import Init

/-!
A finite-horizon exterior register, priced conditionally on time and state.
A reverse-chronological list represents the *specification* of an ordered
history. The machine step uses the incoming code, time, state and new letter.
Its inverse takes just the updated code, time and state.

At each time the supplied incoming table lists all legal predecessor edges
exactly once. There is no need to enumerate the words themselves.
-/
namespace Exterior
set_option autoImplicit false

section Blocks
variable {E : Type} [DecidableEq E] (w : E → Nat)

def total : List E → Nat
  | [] => 0
  | p::ps => w p + total ps

def base (p : E) : List E → Nat
  | [] => 0
  | q::qs => if p = q then 0 else w q + base p qs

def unpack : List E → Nat → Option (E × Nat)
  | [], _ => none
  | q::qs, i => if i < w q then some (q,i) else unpack qs (i - w q)

theorem forward {ps : List E} {p : E} {j : Nat} (hm : p ∈ ps) (hj : j < w p) :
    base w p ps + j < total w ps ∧
    unpack w ps (base w p ps + j) = some (p,j) := by
  induction ps with
  | nil => simp at hm
  | cons q qs ih =>
    by_cases e : p = q
    · subst q
      simp [base, total, unpack, hj]
      omega
    have h : p ∈ qs := (List.mem_cons.mp hm).resolve_left e
    obtain ⟨lt,ok⟩ := ih h
    simp only [base, ite_eq_right e, total, unpack]
    rw [ite_eq_right (by omega), show w q + base w p qs + j - w q = base w p qs + j by omega]
    exact ⟨by omega,ok⟩

theorem backward {ps : List E} (nd : ps.Nodup) {i : Nat} (hi : i < total w ps) :
    ∃ p ∈ ps, ∃ j < w p, base w p ps + j = i ∧ unpack w ps i = some (p,j) := by
  induction ps generalizing i with
  | nil => simp [total] at hi
  | cons q qs ih =>
    by_cases hj : i < w q
    · exact ⟨q,by simp,i,hj,by simp [base],by simp [unpack,hj]⟩
    obtain ⟨fresh,nd'⟩ := List.nodup_cons.mp nd
    rw [total] at hi
    obtain ⟨p,hp,j,hj',eq,ok⟩ := ih nd' (i := i - w q) (by omega)
    have ne : p ≠ q := fun h => fresh (h ▸ hp)
    refine ⟨p, List.mem_cons_of_mem q hp,j,hj',?_,?_⟩
    · simp only [base, ite_eq_right ne]
      omega
    · simp only [unpack, ite_eq_right hj,ok]

omit [DecidableEq E] in
theorem reject {ps : List E} {i : Nat} (hi : total w ps ≤ i) :
    unpack w ps i = none := by
  induction ps generalizing i with
  | nil => rfl
  | cons q qs ih =>
    rw [total] at hi
    rw [unpack, ite_eq_right (by omega)]
    exact ih (by omega)

end Blocks

/-- n is the time before the edge. The successor is partial and deterministic.
The tables may order the edges in any agreed way. -/
structure Graph (S A : Type) where
  root : S
  step : Nat → S → A → Option S
  incoming : Nat → S → List (S × A)
  complete : ∀ n s a t, (s,a) ∈ incoming n t ↔ step n s a = some t
  distinct : ∀ n t, (incoming n t).Nodup

namespace Graph
variable {S A : Type} [DecidableEq S] [DecidableEq A] (G : Graph S A)

/-- Number of paths to this boundary. -/
def count : Nat → S → Nat
  | 0, t => if t = G.root then 1 else 0
  | n+1, t => total (fun p : S × A => count n p.1) (G.incoming n t)

def width (n : Nat) (p : S × A) : Nat := G.count n p.1

def rank (n : Nat) (t : S) (p : S × A) (j : Nat) : Nat :=
  base (G.width n) p (G.incoming n t) + j

/-- New call on an actual arriving code. Padding and disabled calls fail. -/
def push (n : Nat) (s : S) (j : Nat) (a : A) : Option (S × Nat) :=
  if j < G.count n s then
    (G.step n s a).map fun t => (t, G.rank n t (s,a) j)
  else none

/-- Undo from boundary n+1 returns both the old code and the last letter. -/
def pop (n : Nat) (t : S) (i : Nat) : Option ((S × A) × Nat) :=
  unpack (G.width n) (G.incoming n t) i

theorem push_pop {n j : Nat} {s t : S} {a : A}
    (leg : G.step n s a = some t) (hj : j < G.count n s) :
    let i := G.rank n t (s,a) j
    i < G.count (n+1) t ∧ G.push n s j a = some (t,i) ∧ G.pop n t i = some ((s,a),j) := by
  obtain ⟨lt,ok⟩ := forward (G.width n) ((G.complete n s a t).mpr leg) (j := j) hj
  refine ⟨?_,?_,ok⟩
  · rw [count]
    exact lt
  · simp [push,hj,leg]

theorem pop_push {n i : Nat} {t : S} (hi : i < G.count (n+1) t) :
    ∃ s a j, j < G.count n s ∧ G.step n s a = some t ∧
      G.rank n t (s,a) j = i ∧ G.pop n t i = some ((s,a),j) ∧
      G.push n s j a = some (t,i) := by
  rw [count] at hi
  obtain ⟨⟨s,a⟩,hm,j,hj,eq,ok⟩ := backward (G.width n) (G.distinct n t) hi
  have leg := (G.complete n s a t).mp hm
  have h := (G.push_pop leg hj).2.1
  change G.rank n t (s,a) j = i at eq
  rw [eq] at h
  exact ⟨s,a,j,hj,leg,eq,ok,h⟩

omit [DecidableEq A] in
theorem padding {n i : Nat} {t : S} (hi : G.count (n+1) t ≤ i) : G.pop n t i = none := by
  rw [count] at hi
  exact reject (G.width n) hi

def run : List A → Option S
  | [] => some G.root
  | a::u => (run u).bind fun s => G.step u.length s a

def install : List A → Option (S × Nat)
  | [] => some (G.root,0)
  | a::u => (install u).bind fun p => G.push u.length p.1 p.2 a

def restore : Nat → S → Nat → Option (List A)
  | 0,t,i => if t = G.root ∧ i = 0 then some [] else none
  | n+1,t,i => (G.pop n t i).bind fun p =>
      (restore n p.1.1 p.2).map fun u => p.1.2 :: u

theorem exact_word {u : List A} {t : S} (h : G.run u = some t) :
    ∃ i < G.count u.length t,
      G.install u = some (t,i) ∧ G.restore u.length t i = some u := by
  induction u generalizing t with
  | nil =>
    simp only [run,Option.some.injEq] at h
    subst t
    exact ⟨0,by simp [count],rfl,by simp [restore]⟩
  | cons a u ih =>
    rw [run] at h
    obtain ⟨s,hpre,leg⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨j,hj,old,back⟩ := ih hpre
    obtain ⟨lt,f,b⟩ := G.push_pop leg hj
    refine ⟨_,lt,?_,?_⟩
    · simp [install,old,f]
    · simp [restore,b,back]

theorem every_code {n i : Nat} {t : S} (hi : i < G.count n t) :
    ∃ u : List A, u.length = n ∧ G.run u = some t ∧
      G.install u = some (t,i) ∧ G.restore n t i = some u := by
  induction n generalizing t i with
  | zero =>
    rw [count] at hi
    by_cases e : t = G.root
    · rw [ite_eq_left e] at hi
      subst t
      have : i = 0 := by omega
      subst i
      exact ⟨[],rfl,rfl,rfl,by simp [restore]⟩
    · rw [ite_eq_right e] at hi
      exact False.elim (Nat.not_lt_zero _ hi)
  | succ n ih =>
    obtain ⟨s,a,j,hj,leg,_,ok,f⟩ := G.pop_push hi
    obtain ⟨u,hu,r,l,b⟩ := ih hj
    exact ⟨a::u,by simp [hu],by simp [run,r,hu,leg],by simp [install,l,hu,f],
      by simp [restore,ok,b]⟩

/-- The physical slot and decoder may depend on the supplied target and time.
Only the decoder receives the slot. It gets no letter or side receipt. -/
def fits (n : Nat) (t : S) (k : Nat) : Prop :=
  ∃ encode : List A → Nat, ∃ decode : Nat → Option (List A),
    ∀ u : List A, u.length = n → G.run u = some t →
      encode u < k ∧ decode (encode u) = some u

private theorem bounded_map {m k : Nat} (f : Nat → Nat)
    (small : ∀ i < m, f i < k)
    (distinct : ∀ i < m, ∀ j < m, f i = f j → i = j) : m ≤ k := by
  induction m generalizing k f with
  | zero => exact Nat.zero_le k
  | succ m ih =>
    have last := small m (by omega)
    cases k with
    | zero => omega
    | succ k =>
      have diff : ∀ i < m, f i ≠ f m := by
        intro i h e
        have eq := distinct i (by omega) m (by omega) e
        omega
      let g := fun i => if f i = k then f m else f i
      apply Nat.succ_le_succ
      apply ih g
      · intro i hi
        have neq := diff i hi
        have lt := small i (by omega)
        by_cases h : f i = k
        · rw [show g i = f m by simp [g,h]]
          omega
        · rw [show g i = f i by simp [g,h]]
          omega
      · intro i hi j hj e
        apply distinct i (by omega) j (by omega)
        have d1 := diff i hi
        have d2 := diff j hj
        change (if f i = k then f m else f i) = (if f j = k then f m else f j) at e
        by_cases x : f i = k
        · rw [ite_eq_left x] at e
          by_cases y : f j = k
          · exact x.trans y.symm
          · rw [ite_eq_right y] at e
            exact False.elim (d2 e.symm)
        · rw [ite_eq_right x] at e
          by_cases y : f j = k
          · rw [ite_eq_left y] at e
            exact False.elim (d1 e)
          · rw [ite_eq_right y] at e
            exact e

/-- Sharp even among all mathematical decoders, since each slot in our
construction yields a different legal word ending in the required state. -/
theorem minimum (n k : Nat) (t : S) : G.fits n t k ↔ G.count n t ≤ k := by
  constructor
  · rintro ⟨enc,dec,good⟩
    let f (i : Nat) := enc ((G.restore n t i).getD [])
    apply bounded_map f
    · intro i hi
      obtain ⟨u,hu,r,_,b⟩ := G.every_code hi
      simpa [f,b] using (good u hu r).1
    · intro i hi j hj e
      obtain ⟨u,hu,r,l,b⟩ := G.every_code hi
      obtain ⟨v,hv,r',l',b'⟩ := G.every_code hj
      have eq : enc u = enc v := by simpa [f,b,b'] using e
      have same : u = v := Option.some.inj <|
        (good u hu r).2.symm.trans ((congrArg dec eq).trans (good v hv r').2)
      subst v
      exact congrArg Prod.snd (Option.some.inj (l.symm.trans l'))
  · intro hk
    refine ⟨fun u => ((G.install u).getD (t,0)).2,G.restore n t,?_⟩
    intro u hu r
    obtain ⟨i,lt,l,b⟩ := G.exact_word r
    rw [hu] at lt b
    simpa [l] using And.intro (Nat.lt_of_lt_of_le lt hk) b

/-- A common bit budget is enough at every prefix exactly at the maximum
fibre threshold. push_pop and pop_push witness compatible updates. -/
theorem bit_budget (h b : Nat) :
    (∀ n ≤ h, ∀ t, G.fits n t (2^b)) ↔
    (∀ n ≤ h, ∀ t, G.count n t ≤ 2^b) := by
  simp only [minimum]
end Graph

end Exterior

/-! Concrete plane control. Contrary to the reversed induction list above,
the input tuple u,v,w lists directions in chronological order. -/
namespace Exterior.Plane
set_option autoImplicit false

abbrev V := Bool × Bool
abbrev Trip := Bool × Bool × Bool
def A : V := (true,false)
def B : V := (false,true)
def C : V := (true,true)
def zero : V := (false,false)

def action (x a : V) : V :=
  let hit := xor (x.1 && a.2) (x.2 && a.1)
  (hit && xor x.1 a.1, hit && xor x.2 a.2)

def E2 (a b : V) (x : V) := action (action x a) b
def E3 (a b c : V) (x : V) := action (E2 a b x) c

def actor (x : V) (d : Bool) : V :=
  let p := xor x.1 x.2
  (if d then x.2 else p, if d then p else x.1)

def push1 (u : Bool) : Bool := (action C (u,!u)).1

def push2 (r1 v : Bool) : V :=
  let x := (r1,!r1)
  let a := actor x v
  let t := action x a
  (t.1 && t.2, xor r1 (xor a.1 a.2))

def unpack2 (m : V) : V :=
  (if m.1 then true else !m.2, if m.1 then true else m.2)

def push3 (m : V) (w : Bool) : Trip :=
  let x := unpack2 m
  let a := actor x w
  let t := action x a
  let q := m.1 && !(xor a.1 m.2)
  let r := xor m.2 (xor a.1 a.2)
  (!q && t.1,!q && t.2,r)

def encode (u v w : Bool) : Trip := push3 (push2 (push1 u) v) w

def unpack3 (m : Trip) : V :=
  if !m.1 && !m.2.1 then (m.2.2,!m.2.2) else (m.1,m.2.1)

def decode (m : Trip) : Trip :=
  let x := unpack3 m
  let u := xor m.2.2 (xor x.1 x.2)
  let e := xor m.1 m.2.1
  let v := if !m.1 && !m.2.1 then !u else if e then m.2.1 else u
  (u,v,xor u e)

def old2 (m : Trip) : V :=
  let h := decode m
  let q := xor h.1 h.2.1
  (q,xor h.1 (!q))

def pop3 (m : Trip) : V × Bool := (old2 m,(decode m).2.2)
def pop2 (m : V) : Bool × Bool := (xor m.2 m.1,!m.2)

/-- The same complete partial effect on all four targets, including failure. -/
theorem collision :
    E3 A A B = E3 B C C ∧ E3 A A B C = A ∧
    E3 A A B A = zero ∧ E3 A A B B = zero ∧ A ≠ B := by
  refine ⟨?_,by decide,by decide,by decide,by decide⟩
  funext x
  rcases x with ⟨x,y⟩
  cases x <;> cases y <;> decide

def letters (u v w : Bool) : V × V × V :=
  let a := actor C u
  let b := actor (action C a) v
  (a,b,actor (E2 a b C) w)

/-- The two witnesses in the concrete eight-row direction interface. -/
theorem mark_needed :
    letters true false false = (A,A,B) ∧ letters false false true = (B,C,C) ∧
    (encode true false false).1 = (encode false false true).1 ∧
    (encode true false false).2.1 = (encode false false true).2.1 ∧
    (encode true false false).2.2 ≠ (encode false false true).2.2 := by decide

theorem no_effect_decoder :
    ¬ ∃ f : (V → V) → Trip, ∀ u v w,
      let a := letters u v w
      f (E3 a.1 a.2.1 a.2.2) = (u,v,w) := by
  rintro ⟨f,h⟩
  have one := h true false false
  have other := h false false true
  simp only [mark_needed.1, mark_needed.2.1,collision.1] at one other
  have bad := one.symm.trans other
  contradiction

/-- Direct verification of all three incoming updates and the physical target. -/
theorem moves (u v w : Bool) :
    let h := letters u v w
    actor C u = (u,!u) ∧
    action C h.1 ≠ zero ∧ E2 h.1 h.2.1 C ≠ zero ∧ E3 h.1 h.2.1 h.2.2 C ≠ zero ∧
    unpack2 (push2 (push1 u) v) = E2 h.1 h.2.1 C ∧
    unpack3 (encode u v w) = E3 h.1 h.2.1 h.2.2 C := by
  cases u <;> cases v <;> cases w <;> decide

theorem inverse (u v w : Bool) :
    decode (encode u v w) = (u,v,w) ∧
    pop3 (encode u v w) = (push2 (push1 u) v,w) ∧
    pop2 (push2 (push1 u) v) = (push1 u,v) ∧
    !(push1 u) = u := by
  cases u <;> cases v <;> cases w <;> decide

theorem onto (m : Trip) :
    let h := decode m
    encode h.1 h.2.1 h.2.2 = m := by
  rcases m with ⟨s,t,r⟩
  cases s <;> cases t <;> cases r <;> decide
end Exterior.Plane

namespace Exterior.Plane
set_option autoImplicit false

/-- Only public effect information. A second surviving input marks the pure case. -/
def coarse (f : V → V) : V :=
  if f A = zero ∧ f B = zero then f C else zero

def recover (f : V → V) (flag : Bool) : Trip :=
  let v := coarse f
  decode (v.1,v.2,flag)

theorem one_bit (u v w : Bool) :
    let h := letters u v w
    recover (E3 h.1 h.2.1 h.2.2) (encode u v w).2.2 = (u,v,w) := by
  cases u <;> cases v <;> cases w <;> decide

/-- The only two directions at a live input give distinct effective actors.
Conversely every effective actor is one of them. -/
def direction (x a : V) : Bool := decide (a = actor x true)

theorem all_hits (x a : V) (hx : x ≠ zero) (ha : action x a ≠ zero) :
    actor x (direction x a) = a := by
  rcases x with ⟨u,v⟩
  rcases a with ⟨s,t⟩
  revert hx ha
  cases u <;> cases v <;> cases s <;> cases t <;> decide

theorem each_hit (x : V) (d : Bool) (hx : x ≠ zero) :
    action x (actor x d) ≠ zero ∧ direction x (actor x d) = d := by
  rcases x with ⟨u,v⟩
  revert hx
  cases u <;> cases v <;> cases d <;> decide

theorem complete (a b c : V) (ok : E3 a b c C ≠ zero) :
    ∃ u v w, letters u v w = (a,b,c) := by
  have hb : E2 a b C ≠ zero := by
    intro e
    apply ok
    unfold E3
    rw [e]
    rfl
  have ha : action C a ≠ zero := by
    intro e
    apply hb
    unfold E2
    rw [e]
    rfl
  refine ⟨direction C a,direction (action C a) b,direction (E2 a b C) c,?_⟩
  simp only [letters, all_hits C a (by decide) ha, all_hits _ b ha hb, all_hits _ c hb ok]

def toNat (u : Trip) :=
  (if u.1 then 4 else 0) + (if u.2.1 then 2 else 0) + (if u.2.2 then 1 else 0)

def ofNat (i : Nat) : Trip :=
  (decide (i ≥ 4),decide (i % 4 ≥ 2),decide (i % 2 = 1))

theorem small_index (i : Nat) (hi : i < 8) : toNat (ofNat i) = i := by
  have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by omega
  rcases this with h|h|h|h|h|h|h|h <;> subst i <;> decide

/-- No boundary map is supplied to this decoder. -/
def fullFits (k : Nat) : Prop :=
  ∃ enc : Trip → Nat, ∃ dec : Nat → Trip,
    ∀ h, enc h < k ∧ dec (enc h) = h

theorem packed_minimum (k : Nat) : fullFits k ↔ 8 ≤ k := by
  constructor
  · rintro ⟨enc,dec,good⟩
    apply Graph.bounded_map (fun i => enc (ofNat i)) (fun _ _ => (good _).1)
    intro i hi j hj e
    have same : ofNat i = ofNat j :=
      (good _).2.symm.trans ((congrArg dec e).trans (good _).2)
    exact (small_index i hi).symm.trans ((congrArg toNat same).trans (small_index j hj))
  · intro hk
    refine ⟨fun h => toNat (encode h.1 h.2.1 h.2.2),fun z => decode (ofNat z),?_⟩
    rintro ⟨u,v,w⟩
    refine ⟨Nat.lt_of_lt_of_le ?_ hk,?_⟩ <;>
      cases u <;> cases v <;> cases w <;> decide

/-- From C a one- or two-call effective prefix needs no supplemental bit.
In two calls the other survivor, if any, identifies the doubled actor. -/
def early (f : V → V) : Bool × Bool :=
  if f C = C then
    (decide (f A = zero),decide (f B = zero))
  else
    (decide (f C = A),decide (f C = A))

theorem short (u v : Bool) :
    let a := actor C u
    let b := actor (action C a) v
    decide (action C a = B) = u ∧ early (E2 a b) = (u,v) := by
  cases u <;> cases v <;> decide

end Exterior.Plane

namespace Exterior.Join
set_option autoImplicit false

/-- Each side is already indexed inside its own disclosed boundary.
Only the actually admitted joint indices are required to round-trip. -/
def fits (D : Nat → Nat → Prop) (k : Nat) : Prop :=
  ∃ enc : Nat → Nat → Nat, ∃ dec : Nat → Nat × Nat,
    ∀ i j, D i j → enc i j < k ∧ dec (enc i j) = (i,j)

/-- One declared occurrence fed to two readers. -/
theorem diagonal (m k : Nat) :
    fits (fun i j => i < m ∧ j = i) k ↔ m ≤ k := by
  constructor
  · rintro ⟨enc,dec,h⟩
    apply Graph.bounded_map (fun i => enc i i) (fun _ hi => (h _ _ ⟨hi,rfl⟩).1)
    intro i hi j hj eq
    have e : (i,i) = (j,j) := (h i i ⟨hi,rfl⟩).2.symm.trans <|
      (congrArg dec eq).trans (h j j ⟨hj,rfl⟩).2
    exact congrArg Prod.fst e
  · intro hk
    refine ⟨fun i _ => i,fun i => (i,i),?_⟩
    rintro i j ⟨hi,rfl⟩
    exact ⟨Nat.lt_of_lt_of_le hi hk,rfl⟩

/-- Two independently variable occurrences, including the case of empty support. -/
theorem product (m n k : Nat) :
    fits (fun i j => i < m ∧ j < n) k ↔ m * n ≤ k := by
  by_cases hn : n = 0
  · subst n
    refine ⟨fun _ => by simp,fun _ => ⟨fun _ _ => 0,fun _ => (0,0),?_⟩⟩
    rintro i j ⟨_,hj⟩
    omega
  have pos : 0 < n := by omega
  constructor
  · rintro ⟨enc,dec,h⟩
    have good : ∀ x < m*n, enc (x/n) (x%n) < k ∧ dec (enc (x/n) (x%n)) = (x/n,x%n) :=
      fun x hx => h _ _ ⟨(Nat.div_lt_iff_lt_mul pos).mpr hx,Nat.mod_lt x pos⟩
    apply Graph.bounded_map (fun x => enc (x/n) (x%n)) (fun _ hx => (good _ hx).1)
    intro x hx y hy eq
    have e : (x/n,x%n) = (y/n,y%n) :=
      (good x hx).2.symm.trans ((congrArg dec eq).trans (good y hy).2)
    exact (Nat.div_add_mod x n).symm.trans <|
      (congrArg (fun p : Nat × Nat => n*p.1 + p.2) e).trans (Nat.div_add_mod y n)
  · intro hk
    refine ⟨fun i j => j+n*i,fun x => (x/n,x%n),?_⟩
    rintro i j ⟨hi,hj⟩
    have le := Nat.mul_le_mul_left n hi
    rw [Nat.mul_succ] at le
    rw [Nat.mul_comm m n] at hk
    refine ⟨by change j+n*i < k; omega,?_⟩
    simp [Nat.add_mul_div_left j i pos,Nat.div_eq_of_lt hj,Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt hj]

/-- AB and BC equalities, CA opposition. Every pair table can have both
one-bit margins uniform with one occurrence per allowed pair. -/
def pair (flip x y : Bool) : Prop := y = xor x flip

theorem pairwise (flip : Bool) :
    (∀ x, ∃ y, pair flip x y) ∧ (∀ y, ∃ x, pair flip x y) := by
  constructor
  · exact fun x => ⟨xor x flip,rfl⟩
  · intro y
    exact ⟨xor y flip,by unfold pair; cases flip <;> cases y <;> decide⟩

/-- Equality of the three local parity flags to an even XOR is necessary and
sufficient. Every compatible sign choice lifts both starting bit values.
Changing any one flag repairs the odd triangle. -/
theorem triangle (a b c : Bool) :
    (∀ x : Bool, ∃ y z, pair a x y ∧ pair b y z ∧ pair c z x) ↔
      xor (xor a b) c = false := by
  constructor
  · intro h
    obtain ⟨y,z,h1,h2,h3⟩ := h false
    unfold pair at *
    subst y z
    simpa using h3.symm
  · intro h x
    refine ⟨xor x a, xor (xor x a) b,rfl,rfl,?_⟩
    unfold pair
    revert h
    cases a <;> cases b <;> cases c <;> cases x <;> decide

theorem impossible {x y z : Bool} (ab : pair false x y) (bc : pair false y z)
    (ca : pair true z x) : False := by
  unfold pair at *
  subst y z
  cases x <;> contradiction

end Exterior.Join

namespace Exterior.Plane

def decodeActors (h : V × V × V) : Trip :=
  let x := action C h.1
  (direction C h.1,direction x h.2.1,direction (action x h.2.1) h.2.2)

theorem chronology (u v w : Bool) : decodeActors (letters u v w) = (u,v,w) := by
  cases u <;> cases v <;> cases w <;> decide

def fromCode (m : Trip) (x : V) : V :=
  let pure := !m.1 && !m.2.1
  let out := unpack3 m
  if x = C then out else if pure && decide (x = out) then C else zero

theorem all_targets (u v w : Bool) :
    let h := letters u v w
    fromCode (encode u v w) = E3 h.1 h.2.1 h.2.2 := by
  funext x
  rcases x with ⟨p,q⟩
  cases u <;> cases v <;> cases w <;> cases p <;> cases q <;> decide
end Exterior.Plane

namespace Exterior.Four
set_option autoImplicit false
abbrev V := Plane.V × Plane.V

def cross (x y : Plane.V) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def plus (x y : Plane.V) : Plane.V := (xor x.1 y.1,xor x.2 y.2)
def zero : V := (Plane.zero, Plane.zero)
def act (x a : V) : V :=
  if xor (cross x.1 a.1) (cross x.2 a.2) then (plus x.1 a.1,plus x.2 a.2) else zero

def B : V := (Plane.B,Plane.zero)
def D : V := (Plane.zero,Plane.A)
def E : V := (Plane.zero,Plane.B)
def BE : V := (Plane.B,Plane.B)
def BDE : V := (Plane.B,Plane.C)

/-- First actor A or C, then B, then A+D or C+D, then E. -/
def effect (u w : Bool) (x : V) :=
  act (act (act (act x ((true,u),Plane.zero)) B) ((true,w),Plane.A)) E

def output (g : Bool) (x : V) :=
  if g then (if x = B then BDE else zero)
  else (if x = BE then D else zero)

def step2 (r1 : Bool) := !r1
def step3 (r2 w : Bool) :=
  let mismatch := xor (!r2) w
  (mismatch,xor r2 mismatch)
def step4 (p : Bool × Bool) := (p.1,!p.2)
def encode (u w : Bool) := step4 (step3 (step2 u) w)
def reverse (p : Bool × Bool) :=
  let r3 := !p.2
  let r2 := xor r3 p.1
  let r1 := !r2
  (r1,xor p.1 r1)

theorem physical (u w : Bool) :
    effect u w = output (encode u w).1 := by
  funext x
  rcases x with ⟨⟨i,j⟩,⟨k,l⟩⟩
  cases u <;> cases w <;> cases i <;> cases j <;> cases k <;> cases l <;> decide

theorem invert (u w : Bool) :
    encode u w = (xor u w,w) ∧ reverse (encode u w) = (u,w) ∧
    step4 (encode u w) = step3 (step2 u) w := by
  cases u <;> cases w <;> decide

theorem equality (u w s t : Bool) :
    effect u w = effect s t ↔ xor u w = xor s t := by
  rw [physical u w, physical s t,(invert u w).1,(invert s t).1]
  constructor
  · intro h
    have test := congrFun h B
    revert test
    cases u <;> cases w <;> cases s <;> cases t <;> decide
  · intro h
    exact congrArg output h

/-- The effect at time four exposes the parity flag by probing at B.
The independent bit kept alongside that effect restores the spelling. -/
theorem supplemental (u w : Bool) :
    reverse (decide (effect u w B ≠ zero),(encode u w).2) = (u,w) := by
  cases u <;> cases w <;> decide

theorem need_bit :
    ¬ ∃ f : (V → V) → Bool × Bool, ∀ u w, f (effect u w) = (u,w) := by
  rintro ⟨f,h⟩
  have eq := (equality false false true true).mpr (by decide)
  have e := (h false false).symm.trans ((congrArg f eq).trans (h true true))
  contradiction

end Exterior.Four

#print axioms Exterior.forward
#print axioms Exterior.backward
#print axioms Exterior.reject
#print axioms Exterior.Graph.push_pop
#print axioms Exterior.Graph.pop_push
#print axioms Exterior.Graph.padding
#print axioms Exterior.Graph.exact_word
#print axioms Exterior.Graph.every_code
#print axioms Exterior.Graph.minimum
#print axioms Exterior.Graph.bit_budget
#print axioms Exterior.Plane.collision
#print axioms Exterior.Plane.mark_needed
#print axioms Exterior.Plane.no_effect_decoder
#print axioms Exterior.Plane.moves
#print axioms Exterior.Plane.inverse
#print axioms Exterior.Plane.onto
#print axioms Exterior.Plane.one_bit
#print axioms Exterior.Plane.all_hits
#print axioms Exterior.Plane.each_hit
#print axioms Exterior.Plane.complete
#print axioms Exterior.Plane.small_index
#print axioms Exterior.Plane.packed_minimum
#print axioms Exterior.Plane.short
#print axioms Exterior.Plane.chronology
#print axioms Exterior.Plane.all_targets
#print axioms Exterior.Join.diagonal
#print axioms Exterior.Join.product
#print axioms Exterior.Join.pairwise
#print axioms Exterior.Join.triangle
#print axioms Exterior.Join.impossible
#print axioms Exterior.Four.physical
#print axioms Exterior.Four.invert
#print axioms Exterior.Four.equality
#print axioms Exterior.Four.supplemental
#print axioms Exterior.Four.need_bit
