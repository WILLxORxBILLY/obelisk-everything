import Short

/-! Remove the first-appearance convention and handle omitted questions.
A question transposition acts on the native hidden coordinates by the
same permutation of their three answers. -/
namespace ChangeQuestion.Short
open Return Reconstruction Reconstruction.Ask
open ObeliskV6.Cocycles.Z2xZ2
set_option autoImplicit false

private def Rival (w : List Ask) :=
  ∃ M : Machine Ask G, (∀ p, Agrees M After.core p p w) ∧ ¬ Calibrates M

private theorem missing (w : List Ask) (i : Ask) (absent : i ∉ w) : Rival w := by
  let M : Machine Ask G := ⟨fun q p => if q = i then p else After.core.step q p, After.core.answer⟩
  have atStart (p : G) (u : List Ask) (h : i ∉ u) : go M p u = go After.core p u := by
    induction u generalizing p with
    | nil => rfl
    | cons q u ih =>
      simp only [List.mem_cons,not_or] at h
      rw [go,go,ih _ h.2]
      simp only [M,ite_eq_right (Ne.symm h.1)]
  refine ⟨M,?_,?_⟩
  · intro p u q r v e
    subst w
    simp only [List.mem_append,List.mem_cons,not_or] at absent
    rw [atStart p u absent.1]
    simp only [diff,M,ite_eq_right (Ne.symm absent.2.1)]
  · rintro ⟨label,k,h⟩
    have e := (h i zero).2
    have no (p : G) : p ≠ After.core.step i p := by
      rcases p with ⟨a,b⟩
      cases i <;> cases a <;> cases b <;> decide
    exact no (label zero) (by simpa [M] using e)

private inductive Swap | keep | xz | xy | zy
open Swap

private def perm : Swap → Ask → Ask
  | xz,X => Z | xz,Z => X | xy,X => Y | xy,Y => X
  | zy,Z => Y | zy,Y => Z | _,q => q

private def act (t : Swap) (p : G) : G :=
  (After.core.answer (perm t X) p, After.core.answer (perm t Z) p)

private theorem twice (t : Swap) (p : G) : act t (act t p) = p := by
  rcases p with ⟨a,b⟩
  cases t <;> cases a <;> cases b <;> rfl

private theorem native (t : Swap) (q : Ask) (p : G) :
    After.core.answer (perm t q) (act t p) = After.core.answer q p ∧
    act t (After.core.step (perm t q) (act t p)) = After.core.step q p := by
  rcases p with ⟨a,b⟩
  cases t <;> cases q <;> cases a <;> cases b <;> decide

private def pull (t : Swap) (M : Machine Ask G) : Machine Ask G where
  answer q p := M.answer (perm t q) (act t p)
  step q p := act t (M.step (perm t q) (act t p))

private theorem pull_core (t : Swap) : pull t After.core = After.core := by
  have a := fun q p => (native t q p).1
  have b := fun q p => (native t q p).2
  unfold pull
  rw [funext (fun q => funext (a q)),funext (fun q => funext (b q))]

private theorem calibrate (t : Swap) (M : Machine Ask G) (h : Calibrates M) :
    Calibrates (pull t M) := by
  obtain ⟨l,k,e⟩ := h
  refine ⟨fun p => act t (l (act t p)),k,?_⟩
  intro q p
  obtain ⟨a,b⟩ := e (perm t q) (act t p)
  obtain ⟨i,j⟩ := native t q (act t (l (act t p)))
  simp only [twice] at i j
  simp only [pull,twice,a,b,i,j,and_self]

private theorem transport (t : Swap) (w : List Ask) (h : Rival (w.map (perm t))) :
    Rival w := by
  obtain ⟨M,e,bad⟩ := h
  refine ⟨pull t M,?_,?_⟩
  · intro p u q r v eq
    have key (N : Machine Ask G) :
        diff (pull t N) (go (pull t N) p u) q r =
          diff N (go N (act t p) (u.map (perm t))) (perm t q) (perm t r) := by
      clear eq
      induction u generalizing p with
      | nil => simp only [List.map_nil,go,diff,pull,twice]
      | cons a u ih =>
        rw [go,List.map_cons,go,ih]
        simp only [pull,twice]
    rw [key M]
    have ref := key After.core
    rw [pull_core] at ref
    rw [ref]
    exact e _ _ _ _ (v.map (perm t)) (by simp only [eq,List.map_append,List.map_cons])
  · intro c
    apply bad
    have back := calibrate t _ c
    have invol (q : Ask) : perm t (perm t q) = q := by cases t <;> cases q <;> rfl
    have round : pull t (pull t M) = M := by
      simp only [pull,twice,invol]
    rwa [round] at back

private def rank : Ask → Nat | X => 0 | Z => 1 | Y => 2
private def pick : Nat → Ask → Swap
  | 0, Z => xz | 0, Y => xy | 1, Y => zy | _,_ => keep

private theorem pick_ok (k : Nat) (q : Ask) :
    rank (perm (pick k q) q) ≤ k ∧ ∀ r, rank r < k → perm (pick k q) r = r := by
  match k with
  | 0 | 1 => cases q <;> constructor <;> first | decide | (intro r; cases r <;> decide)
  | k+2 =>
    have h : rank q ≤ 2 := by cases q <;> decide
    exact ⟨by change rank q ≤ k+2; omega,fun _ _ => rfl⟩

private theorem extend (n k : Nat) (p : List Ask) (q : Ask) (small : k ≤ 3)
    (ok : rank q ≤ k) (v : List Ask)
    (h : v ∈ generate n (p ++ [q]) (max (rank q + 1) k)) :
    v ∈ generate (n+1) p k := by
  rw [generate]
  simp only [List.mem_append]
  cases q with
  | X => exact .inl (.inl (.inr h))
  | Z => rw [ite_eq_left (show k ≥ 1 from ok)]; exact .inl (.inr h)
  | Y =>
    rw [ite_eq_left (show k ≥ 2 from ok)]
    have e : max (rank Y + 1) k = 3 := by change max 3 k = 3; omega
    rw [e] at h
    exact .inr h

/-- Relabel only letters that have not appeared yet, leaving the entire
prefix unchanged. The recursion follows exactly the certificate generator. -/
private theorem walk (n : Nat) (p w : List Ask) (k : Nat) (small : k ≤ 3)
    (prior : ∀ q ∈ p, rank q < k)
    (root : ∀ v ∈ generate n p k, Rival v) (len : w.length ≤ n) : Rival (p ++ w) := by
  induction n generalizing p w k with
  | zero =>
    have empty : w = [] := by simpa using len
    rw [empty,List.append_nil]
    by_cases e : k = 3
    · subst k
      exact root p (by simp [generate])
    · exact missing p Y (fun h => by have := prior Y h; change 2 < k at this; omega)
  | succ n ih =>
    cases w with
    | nil =>
      rw [List.append_nil]
      by_cases e : k = 3
      · subst k
        exact root p (by simp [generate])
      · exact missing p Y (fun h => by have := prior Y h; change 2 < k at this; omega)
    | cons q w =>
      let t := pick k q
      have eq : p.map (perm t) = p := List.map_congr_left (fun r hr =>
        (pick_ok k q).2 r (prior r hr)) |>.trans (List.map_id p)
      apply transport t
      rw [List.map_append,eq,List.map_cons,← List.singleton_append,← List.append_assoc]
      have l : rank (perm t q) ≤ 2 := by cases perm t q <;> decide
      refine ih (p ++ [perm t q]) (w.map (perm t)) (max (rank (perm t q)+1) k) (by omega)
        ?_ (fun v hv => root v (extend n k p _ small (pick_ok k q).1 v hv)) ?_
      · intro r hr
        simp only [List.mem_append,List.mem_singleton] at hr
        rcases hr with h|rfl
        · have := prior r h; omega
        · omega
      · simpa using len

theorem all_shorter (w : List Ask) (h : w.length ≤ 8) :
    ∃ M : Machine Ask G, (∀ p, Agrees M After.core p p w) ∧ ¬ Calibrates M :=
  walk 8 [] w 0 (by decide) (by simp) shorter h

end ChangeQuestion.Short
#print axioms ChangeQuestion.Short.all_shorter
