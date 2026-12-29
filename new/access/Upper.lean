import Single
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Single
namespace Upper
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "O" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

def full (xs : List (P n)) := free D (fun x => x ∈ xs)

theorem head (p x y : P n) (w : List (P n))
    (e : tape D p (fixed w) x = tape D p (fixed w) y) : B p x = B p y := by
  cases w <;> simp only [fixed,tape,List.cons.injEq] at e <;> exact e.1

-- A probe hitting p can always be made silent on all except one
-- of the independent candidates. This also covers p outside their span.
theorem sparse {p : P n} (hp : ∃ a, B a p = true)
    (xs : List (P n)) (h : full D xs) :
    ∃ a v, B a p = true ∧ ∀ y ∈ xs, y ≠ v → B a y = false := by
  classical
  induction xs with
  | nil => obtain ⟨a,e⟩ := hp; exact ⟨a,p,e,by simp⟩
  | cons x xs ih =>
    obtain ⟨r,v,e,z⟩ := ih (fun f => by
      obtain ⟨b,w⟩ := h f
      exact ⟨b,fun y m => w y (List.mem_cons_of_mem _ m)⟩)
    obtain ⟨s,u⟩ := h (fun y => decide (y = x))
    cases j : B s p with
    | true => exact ⟨s,x,j,fun y m ne => by simp [u y m,ne]⟩
    | false =>
      cases i : B r x with
      | false =>
        refine ⟨r,v,e,fun y m ne => ?_⟩
        rcases List.mem_cons.mp m with rfl|k
        · exact i
        · exact z y k ne
      | true =>
        refine ⟨r +ₒ s,v,by rw [Routing.add,e,j];rfl,fun y m ne => ?_⟩
        rw [Routing.add,u y m]
        by_cases t : y = x
        · simp [t,i]
        · simp [z y ((List.mem_cons.mp m).resolve_left t) ne,t]

open scoped Classical in
theorem augment {p : P n} (hp : ∃ a, B a p = true) (xs : List (P n))
    (h : full D xs) (u : xs.Nodup) (nonempty : xs ≠ []) :
    ∃ v ∈ xs, full D (p :: xs.erase v) := by
  classical
  obtain ⟨a,v,e,z⟩ := sparse D hp xs h
  obtain ⟨x,m⟩ := List.exists_mem_of_ne_nil xs nonempty
  have ex : ∃ y ∈ xs, ∀ t ∈ xs.erase y, B a t = false := by
    by_cases q : v ∈ xs
    · exact ⟨v,q,fun t l => z t (List.mem_of_mem_erase l)
        (by intro eq; subst t; exact u.not_mem_erase l)⟩
    · exact ⟨x,m,fun t l => z t (List.mem_of_mem_erase l)
        (fun eq => q (eq ▸ List.mem_of_mem_erase l))⟩
  obtain ⟨y,k,j⟩ := ex
  refine ⟨y,k,fun f => ?_⟩
  obtain ⟨r,b⟩ := h f
  by_cases d : B r p = f p
  · refine ⟨r,fun w l => ?_⟩
    rcases List.mem_cons.mp l with rfl|g
    · exact d
    · exact b w (List.mem_of_mem_erase g)
  · refine ⟨r +ₒ a,fun w l => ?_⟩
    rw [Routing.add]
    rcases List.mem_cons.mp l with g|g
    · rw [g,e]
      cases i : B r p <;> cases o : f p <;> simp [i,o] at d ⊢
    · simp [j w g,b w (List.mem_of_mem_erase g)]

include sym diag
-- Preserve the common bit on every survivor. Work on the original
-- names throughout, translating their current values by z.
theorem fast (p : P n) (xs : List (P n)) (h : full D (p::xs)) (u : xs.Nodup)
    (positive : ∀ x ∈ xs, B p x = true) (z : P n) (quiet : B p z = false) :
    ∃ w, w.length = xs.length - 1 ∧
      separates (fun x => x ∈ xs) (fun x => tape D p (fixed w) (z +ₒ x)) := by
  classical
  induction xs generalizing z with
  | nil => exact ⟨[],rfl,fun x j => (List.not_mem_nil j).elim⟩
  | cons x xs ih =>
    by_cases e : xs = []
    · subst xs
      exact ⟨[],rfl,fun y j t k _ => (List.mem_singleton.mp j).trans
        (List.mem_singleton.mp k).symm⟩
    obtain ⟨s,w⟩ := h (fun y => decide (y ≠ p ∧ y ≠ x))
    let a := Single.flip p s (B s z)
    have q : B p a = false := by
      have b : B s p = false := by simp [w p List.mem_cons_self]
      rw [pairD_symm D sym]
      unfold a Single.flip
      split
      · simp [Routing.add,b,pairD_self D sym diag]
      · exact b
    have hit (y) (i : y ∈ x::xs) : B a (z +ₒ y) = decide (y ≠ x) := by
      have ne : y ≠ p := by
        intro g
        have k := positive y i
        rw [g,pairD_self D sym diag] at k
        contradiction
      have m : B p (z +ₒ y) = true := by rw [Routing.addR,quiet,positive y i]; rfl
      unfold a
      rw [flip_read D m,Routing.addR,w y (List.mem_cons_of_mem _ i)]
      simp [ne]
    have rest : full D (p::xs) := fun f => by
      obtain ⟨b,v⟩ := h f
      refine ⟨b,fun y i => v y ?_⟩
      simp only [List.mem_cons] at i ⊢
      exact i.imp_right Or.inr
    have pos : ∀ y ∈ xs, B p y = true :=
      fun y i => positive y (List.mem_cons_of_mem _ i)
    have silent : B p (a +ₒ z) = false := by rw [Routing.addR,q,quiet]; rfl
    obtain ⟨word,len,ok⟩ := ih rest (List.nodup_cons.mp u).2 pos (a +ₒ z) silent
    have keep (y) (i : y ∈ x::xs) (d : y ≠ x) :
        F a (z +ₒ y) = (a +ₒ z) +ₒ y := by
      rw [produceProfile,hit y i,decide_eq_true d,ite_eq_left rfl]
      funext j; exact (Bool.xor_assoc _ _ _).symm
    have kill : F a (z +ₒ x) = O := by simp [produceProfile,hit x List.mem_cons_self]
    refine ⟨a::word,?_,?_⟩
    · have := List.length_pos_iff.mpr e
      simp only [List.length_cons]; omega
    intro y i t j same
    simp only [fixed,tape,List.cons.injEq] at same
    have g := same.2
    by_cases b : y = x <;> by_cases d : t = x
    · exact b.trans d.symm
    · rw [b,kill,keep t j d] at g
      have m := head D _ _ _ _ g
      rw [zero_read,Routing.addR,silent,positive t j] at m
      contradiction
    · rw [d,kill,keep y i b] at g
      have m := head D _ _ _ _ g
      rw [zero_read,Routing.addR,silent,positive y i] at m
      contradiction
    · rw [keep y i b,keep t j d] at g
      exact ok y ((List.mem_cons.mp i).resolve_left b) t ((List.mem_cons.mp j).resolve_left d) g

theorem short (p : P n) (xs : List (P n)) (h : full D (p::xs)) (u : xs.Nodup)
    (pos : ∀ x ∈ xs, B p x = true) :
    ∃ w, w.length = xs.length - 1 ∧
      separates (fun x => x ∈ xs) (tape D p (fixed w)) := by
  obtain ⟨w,l,e⟩ := fast D sym diag p xs h u pos O (zero_read D p)
  have z (x : P n) : O +ₒ x = x := by funext i; simp [otherProfile]
  exact ⟨w,l,by simpa only [z] using e⟩

-- If adding p costs independence, remove one candidate and use two
-- identical gates to isolate it. The remaining problem takes k-2 steps.
theorem extra (p : P n) (xs : List (P n)) (h : full D xs) (u : xs.Nodup)
    (pos : ∀ x ∈ xs, B p x = true) (big : 2 ≤ xs.length) :
    ∃ w, w.length = xs.length ∧
      separates (fun x => x ∈ xs) (tape D p (fixed w)) := by
  classical
  have ne : xs ≠ [] := fun e => by simp [e] at big
  obtain ⟨x,m⟩ := List.exists_mem_of_ne_nil xs ne
  have hp : ∃ a, B a p = true := ⟨x,(pairD_symm D sym _ _).trans (pos x m)⟩
  obtain ⟨v,k,s⟩ := augment D hp xs h u ne
  obtain ⟨w,l,ok⟩ := short D sym diag p _ s (u.erase v)
    (fun y i => pos y (List.mem_of_mem_erase i))
  obtain ⟨a,hit⟩ := h (fun y => decide (y ≠ v))
  refine ⟨a::a::w,?_,?_⟩
  · rw [List.length_erase_of_mem k] at l
    simp only [List.length_cons]; omega
  intro y j z t e
  simp only [fixed,tape,List.cons.injEq] at e
  have g := e.2.2
  rw [twice D sym diag,twice D sym diag,hit y j,hit z t] at g
  by_cases d : y = v <;> by_cases b : z = v
  · exact d.trans b.symm
  · simp [d,b] at g
    have q := head D _ _ _ _ g
    rw [zero_read,pos z t] at q
    contradiction
  · simp [b,d] at g
    have q := head D _ _ _ _ g
    rw [zero_read,pos y j] at q
    contradiction
  · simp [b,d] at g
    exact ok y ((List.mem_erase_of_ne d).mpr j) z ((List.mem_erase_of_ne b).mpr t) g
end Upper
#print axioms Upper.head
#print axioms Upper.sparse
#print axioms Upper.augment
#print axioms Upper.fast
#print axioms Upper.short
#print axioms Upper.extra
