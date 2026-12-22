import FiveReplies
import Mathlib.Data.Fintype.Card

/-! The Four-Cell Theorem. The same decoder is used for every rectangle.
Its only input is a list. It sees no row separators or dimensions. -/
namespace Obelisk.Transfer.Rigidity
open Obelisk.Grouping Obelisk.Grouping.Orbit Obelisk.Transfer.Words
open Obelisk.Transfer.FiveReplies (reply sample)
open Obelisk.Grouping.CountFromContrast (count)

abbrev Key := Fin 5
abbrev Table := Atom → Atom → Key
def grid (f : Table) (p w : Word) := p.flatMap (fun i => w.map (f i))
def Correct (f : Table) (read : List Key → Prop) : Prop :=
  ∀ p w : Word, p.length * w.length ≤ 4 →
    (read (grid f p w) ↔ count (bag p) (bag w) = 0)

abbrev a := rep .a
abbrev b := rep .b
abbrev s := rep .s
abbrev t := rep .t

def wt (k : Key) := reply [sample k]
def opp : Key → Key := ![0,2,1,4,3]
def total : List Key → ℤ × ℤ
  | [] => 0
  | i :: l => wt i + total l

theorem append_sample (p : Atom) (w : Word) :
    reply (p :: w) = reply [p] + reply w := FiveReplies.add [p] w

theorem totals (l : List Key) : reply (l.map sample) = total l := by
  induction l with
  | nil => rfl
  | cons k l ih => rw [List.map_cons,append_sample,ih]; rfl

def names (f : Table) (k : Key) := f a (sample k)
theorem test {f : Table} {read : List Key → Prop} (h : Correct f read)
    (l : List Key) (sz : l.length ≤ 4) :
    read (l.map (names f)) ↔ total l = 0 := by
  have e := h [a] (l.map sample) (by simpa using sz)
  have g : grid f [a] (l.map sample) = l.map (names f) := by
    simp [grid,List.map_map,names,Function.comp_def]
  rw [g] at e
  exact e.trans ((FiveReplies.silent _).trans (by rw [totals]))

theorem cancel (i j : Key) : total [i,j] = 0 ↔ j = opp i := by
  fin_cases i <;> fin_cases j <;> decide

theorem twice (i : Key) : opp (opp i) = i := by fin_cases i <;> decide

theorem calibrate {f : Table} {read : List Key → Prop} (h : Correct f read) :
    Function.Injective (names f) := by
  intro i j eq
  have yes := (test h [i,opp i] (by simp)).mpr ((cancel i _).mpr rfl)
  change read [names f i, names f (opp i)] at yes
  rw [eq] at yes
  have q := (cancel j _).mp ((test h [j,opp i] (by simp)).mp yes)
  simpa only [twice] using congrArg opp q

def Normal (g : Table) : Prop :=
  (∀ k, g a (sample k) = k) ∧
  ∀ p w : Word, p.length * w.length ≤ 4 →
    (total (grid g p w) = 0 ↔ count (bag p) (bag w) = 0)

theorem normalize {f : Table} {read : List Key → Prop} (h : Correct f read) :
    ∃ e : Equiv.Perm Key, Normal (fun i j => e.symm (f i j)) := by
  let e := Equiv.ofBijective (names f) ⟨calibrate h, Finite.surjective_of_injective (calibrate h)⟩
  let g : Table := fun i j => e.symm (f i j)
  refine ⟨e,fun k => e.symm_apply_apply k,?_⟩
  intro p w sz
  have len : (grid g p w).length = p.length * w.length := by
    clear sz
    induction p with
    | nil => simp [grid]
    | cons i p ih =>
      simp only [grid,List.flatMap_cons,List.length_append,List.length_map,List.length_cons] at *
      rw [ih,Nat.succ_mul,Nat.add_comm]
  have eq : (grid g p w).map (names f) = grid f p w := by
    change (grid g p w).map e = grid f p w
    simp [grid,List.map_flatMap,List.map_map,Function.comp_def,g]
  have law := test h (grid g p w) (len.trans_le sz)
  rw [eq] at law
  exact law.symm.trans (h p w sz)

variable {g : Table}

theorem single (h : Normal g) (i j : Atom) :
    g i j = 0 ↔ count (bag [i]) (bag [j]) = 0 := by
  have z (k : Key) : k = 0 ↔ total [k] = 0 := by fin_cases k <;> decide
  exact (z _).trans (h.2 [i] [j] (by simp))

theorem row (h : Normal g) (i j k : Atom) :
    g i k = opp (g i j) ↔ count (bag [i]) (bag [j,k]) = 0 :=
  (cancel _ _).symm.trans (h.2 [i] [j,k] (by simp))

theorem col (h : Normal g) (i j k : Atom) :
    g k j = opp (g i j) ↔ count (bag [i,k]) (bag [j]) = 0 :=
  (cancel _ _).symm.trans (h.2 [i,k] [j] (by simp))

theorem flip_bag (i : Atom) : bag [i,C i] = 0 := by
  obtain ⟨j,k⟩ := i
  cases k <;> simp [bag,Bags.record,C]

theorem negR (h : Normal g) (i j : Atom) : g i (C j) = opp (g i j) := by
  apply (row h i j (C j)).mpr
  rw [flip_bag]
  simp [count, CountFromContrast.dot_raw]

theorem negL (h : Normal g) (i j : Atom) : g (C i) j = opp (g i j) := by
  apply (col h i j (C i)).mpr
  rw [flip_bag]
  simp [count, CountFromContrast.dot_raw,CountFromContrast.flipPair,H]

theorem diagonal (i : Atom) : count (bag [i]) (bag [i]) = 0 := by
  obtain ⟨j,k⟩ := i
  cases j <;> cases k <;> decide

theorem square (h : Normal g) (i j : Atom)
    (zero : count (bag [i,j]) (bag [i,j]) = 0) : g j i = opp (g i j) := by
  have eq : total [g i i, g i j, g j i, g j j] = 0 :=
    (h.2 [i,j] [i,j] (by simp)).mpr zero
  rw [(single h i i).mpr (diagonal i), (single h j j).mpr (diagonal j)] at eq
  have cross (u v : Key) : total [0,u,v,0] = 0 ↔ v = opp u := by
    fin_cases u <;> fin_cases v <;> decide
  exact (cross _ _).mp eq

/-- All five possibilities for the last free unsigned entry. -/
theorem last_key (k : Key) (nz : k ≠ 0) (n₁ : k ≠ opp 1) (n₂ : k ≠ opp 2)
    (ne : total [3,2,1,k] ≠ 0) : k = 3 := by
  fin_cases k
  · exact (nz rfl).elim
  · exact (n₂ rfl).elim
  · exact (n₁ rfl).elim
  · rfl
  · exact (ne (by decide)).elim

def unsigned : Basis → Basis → Key
  | .a => fun j => match j with | .a => 0 | .b => 3 | .s => 1 | .t => 2
  | .b => fun j => match j with | .a => 4 | .b => 0 | .s => 2 | .t => 2
  | .s => fun j => match j with | .a => 2 | .b => 1 | .s => 0 | .t => 3
  | .t => fun j => match j with | .a => 1 | .b => 1 | .s => 4 | .t => 0

def key (i j : Atom) : Key :=
  if i.2 == j.2 then unsigned i.1 j.1 else opp (unsigned i.1 j.1)


set_option maxHeartbeats 1500000 in
theorem first_quadrant (h : Normal g) (i j : Basis) :
    g (rep i) (rep j) = unsigned i j := by
  have aa : g a a = 0 := h.1 0
  have ab : g a b = 3 := h.1 3
  have as' : g a s = 1 := h.1 1
  have at' : g a t = 2 := ((row h a s t).mpr (by decide)).trans (congrArg opp as')
  have ba : g b a = 4 := (square h a b (by decide)).trans (congrArg opp ab)
  have sa : g s a = 2 := (square h a s (by decide)).trans (congrArg opp as')
  have ta : g t a = 1 := (square h a t (by decide)).trans (congrArg opp at')
  have bb := (single h b b).mpr (diagonal b)
  have ss := (single h s s).mpr (diagonal s)
  have tt := (single h t t).mpr (diagonal t)
  have sb : g s b = 1 := ((row h s a b).mpr (by decide)).trans (congrArg opp sa)
  have bs : g b s = 2 := (square h s b (by decide)).trans (congrArg opp sb)
  have bt : g b t = 2 := by
    rw [(row h b (C s) t).mpr (by decide),negR h,twice,bs]
  have tb : g t b = 1 := (square h b t (by decide)).trans (congrArg opp bt)
  have st : g s t = 3 := by
    apply last_key
    · exact mt (single h s t).mp (by decide)
    · rw [← sb]
      exact mt (row h s b t).mp (by decide)
    · rw [← sa]
      exact mt (row h s a t).mp (by decide)
    · have eq : total [g a b,g a t,g s b,g s t] = 0 ↔ count (bag [a,s]) (bag [b,t]) = 0 :=
        h.2 [a,s] [b,t] (by simp)
      rw [ab,at',sb] at eq
      exact mt eq.mp (by decide)
  have ts : g t s = 4 := (square h s t (by decide)).trans (congrArg opp st)
  cases i <;> cases j <;> assumption

theorem signed (h : Normal g) (i j : Atom) : g i j = key i j := by
  obtain ⟨i,_|_⟩ := i
  all_goals obtain ⟨j,_|_⟩ := j
  · exact first_quadrant h i j
  · exact (negR h (rep i) (rep j)).trans (congrArg opp (first_quadrant h i j))
  · exact (negL h (rep i) (rep j)).trans (congrArg opp (first_quadrant h i j))
  · change g (C (rep i)) (C (rep j)) = unsigned i j
    rw [negL h,negR h,twice,first_quadrant h]

/-- One permutation, independent of both letters and the rectangle. -/
theorem four_cells (f : Table) (read : List Key → Prop) (h : Correct f read) :
    ∃ e : Equiv.Perm Key, ∀ i j, f i j = e (key i j) := by
  obtain ⟨e,q⟩ := normalize h
  exact ⟨e,fun i j => e.symm_apply_eq.mp (signed q i j)⟩

theorem agrees (i j : Atom) :
    ColumnWords.entry i j = ColumnWords.entry a (sample (key i j)) := by
  obtain ⟨u,k⟩ := i
  obtain ⟨v,l⟩ := j
  cases u <;> cases v <;> cases k <;> cases l <;> rfl

/- A matching decoder that uses only the flattened label word. -/
def decode : List Key → ColumnWords.Plan
  | [] => ([],[])
  | k :: l => ColumnWords.join (ColumnWords.entry a (sample k)) (decode l)

theorem decode_append (l r : List Key) :
    decode (l ++ r) = ColumnWords.join (decode l) (decode r) := by
  induction l with
  | nil => simp [decode, ColumnWords.join]
  | cons k l ih => simp [decode, ih, ColumnWords.join, List.append_assoc]

theorem decode_row (i : Atom) (w : Word) :
    decode (w.map (key i)) = ColumnWords.row i w := by
  induction w with
  | nil => rfl
  | cons j w ih => rw [List.map_cons,decode,← agrees,ih,ColumnWords.row]

theorem flatten (p w : Word) : decode (grid key p w) = ColumnWords.compile p w := by
  induction p with
  | nil => rfl
  | cons i p ih =>
    change decode (w.map (key i) ++ grid key p w) = _
    rw [decode_append,decode_row,ih,ColumnWords.compile]

def answer (l : List Key) : ℤ :=
  let r := ColumnWords.execute (decode l)
  (Shears.K r.1 r.2).c

theorem all_sizes (p w : Word) :
    answer (grid key p w) = count (bag p) (bag w) := by
  unfold answer
  rw [flatten]
  exact congrArg Shears.Form.c (ColumnWords.quadratic p w)

theorem attainable : Correct key (fun l => answer l = 0) :=
  fun p w _ => iff_of_eq (congrArg (fun x => x = 0) (all_sizes p w))

end Obelisk.Transfer.Rigidity
#print axioms Obelisk.Transfer.Rigidity.four_cells
#print axioms Obelisk.Transfer.Rigidity.agrees
#print axioms Obelisk.Transfer.Rigidity.all_sizes
#print axioms Obelisk.Transfer.Rigidity.attainable
