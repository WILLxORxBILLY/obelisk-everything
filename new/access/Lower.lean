import Single
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Single
namespace Lower
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile

def height : Test n → Nat
  | .stop => 0
  | .ask _ next => max (height (next false)) (height (next true)) + 1

theorem depth (r : Bool → P n) (next : Bool → Test n) (b : Bool) :
    height (next b) < height (.ask r next) := by
  cases b <;> simp only [height] <;> omega

theorem fixedLength (w : List (P n)) : height (fixed w) = w.length := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [fixed,height,ih]

theorem one {xs : List (P n)} (nd : xs.Nodup)
    (uniq : ∀ x ∈ xs, ∀ y ∈ xs, x = y) : xs.length ≤ 1 := by
  match xs with
  | [] | [_] => simp
  | x::y::t =>
    have e := uniq x List.mem_cons_self y (List.mem_cons_of_mem _ List.mem_cons_self)
    exact ((List.nodup_cons.mp nd).1 (by rw [e];simp)).elim

theorem truth {b : Bool} (h : b ≠ false) : b = true := by cases b <;> simp_all

theorem drop {xs : List (P n)} (nd : xs.Nodup) (hit : P n → Bool)
    (uniq : ∀ x ∈ xs, hit x = false → ∀ y ∈ xs, hit y = false → x = y) :
    xs.length ≤ (xs.filter hit).length + 1 := by
  classical
  by_cases h : ∀ x ∈ xs, hit x = true
  · rw [List.filter_eq_self.mpr h]; omega
  obtain ⟨x,r⟩ := Classical.not_forall.mp h
  obtain ⟨m,b⟩ := Classical.not_imp.mp r
  have sub : xs.erase x ⊆ xs.filter hit := by
    intro y l
    obtain ⟨ne,mem⟩ := nd.mem_erase_iff.mp l
    exact List.mem_filter.mpr ⟨mem,truth (fun e =>
      ne (uniq y mem e x m (Bool.eq_false_iff.mpr b)))⟩
  have bd := (nd.erase x).length_le_of_subset sub
  rw [List.length_erase_of_mem m] at bd
  omega

-- Keep the original distinct labels while their current targets change.
-- Here the common bit can be zero, and a target may already be zero.
theorem bound (p : P n) (t : Test n) (xs : List (P n)) (nd : xs.Nodup)
    (state : P n → P n) (b : Bool) (flat : ∀ x ∈ xs, B p (state x) = b)
    (sep : separates (fun x => x ∈ xs) (fun x => tape D p t (state x))) :
    xs.length ≤ height t + 1 := by
  induction t generalizing xs state b with
  | stop =>
    apply one nd
    intro x m y l
    exact sep x m y l (by simp only [tape,flat x m,flat y l])
  | ask r next ih =>
    let a := r b
    let hit := fun x => B a (state x)
    let update := fun x => F a (state x)
    have step (x) (m : x ∈ xs) :
        tape D p (.ask r next) (state x) = b :: tape D p (next b) (update x) := by
      rw [tape,flat x m]
    have sub : separates (fun x => x ∈ xs) (fun x => tape D p (next b) (update x)) := by
      intro x m y l e
      apply sep x m y l
      dsimp only at e ⊢
      rw [step x m,step y l,e]
    have loss := drop nd hit (by
      intro x m hx y l hy
      apply sub x m y l
      unfold hit at hx hy
      simp [update,produceProfile,hx,hy])
    have keep (x) (m : x ∈ xs.filter hit) : B p (update x) = xor (B p a) b := by
      obtain ⟨j,u⟩ := List.mem_filter.mp m
      unfold hit at u
      simp [update,produceProfile,u,Routing.addR,flat x j]
    have size := ih b _ (List.filter_sublist.nodup nd) update _ keep
      (fun x m y l => sub x (List.mem_filter.mp m).1 y (List.mem_filter.mp l).1)
    have small := depth r next b
    omega

-- Every surviving candidate is a common translate of an original positive
-- input. If the counting bound is attained, they must keep reading one:
-- a silent post-read would rejoin all the survivors to the dropped input.
include sym diag
theorem tight (p : P n) (active : Activity.Active D p) (t : Test n)
    (xs : List (P n)) (nd : xs.Nodup) (positive : ∀ x ∈ xs, B p x = true)
    (z : P n) (quiet : B p z = false)
    (sep : separates (fun x => x ∈ xs) (fun x => tape D p t (z +ₒ x)))
    (len : xs.length = height t + 1) :
    ∃ s, B s p = true ∧ ∀ x ∈ xs, B s x = false := by
  induction t generalizing xs z with
  | stop =>
    obtain ⟨s,v⟩ := active
    obtain ⟨x,rfl⟩ := List.length_eq_one_iff.mp len
    refine ⟨Single.flip p s (B s x),?_,?_⟩
    · have e := (pairD_symm D sym s p).trans v
      cases b : B s x <;> simp [Single.flip,Routing.add,e,pairD_self D sym diag]
    · intro y m
      have eq := List.mem_singleton.mp m
      rw [flip_read D (positive y m),eq]
      simp
  | ask r next ih =>
    let a := r true
    let hit := fun x => B a (z +ₒ x)
    let update := fun x => F a (z +ₒ x)
    have top (x) (m : x ∈ xs) : B p (z +ₒ x) = true := by
      rw [Routing.addR,quiet,positive x m];rfl
    have step (x) (m : x ∈ xs) :
        tape D p (.ask r next) (z +ₒ x) = true :: tape D p (next true) (update x) := by
      rw [tape,top x m]
    have sub : separates (fun x => x ∈ xs) (fun x => tape D p (next true) (update x)) := by
      intro x m y l e
      apply sep x m y l
      dsimp only at e ⊢
      rw [step x m,step y l,e]
    have uniq : ∀ x ∈ xs, hit x = false → ∀ y ∈ xs, hit y = false → x = y := by
      intro x m hx y l hy
      apply sub x m y l
      unfold hit at hx hy
      simp [update,produceProfile,hx,hy]
    have small := depth r next true
    have silent : B p a = false := by
      apply Bool.eq_false_iff.mpr
      intro loud
      have all (x) (m : x ∈ xs) : B p (update x) = false := by
        unfold update produceProfile
        split
        · rw [Routing.addR,loud,top x m];rfl
        · exact zero_read D _
      have bd := bound D p _ xs nd update false all sub
      omega
    have keep (x) (m : x ∈ xs.filter hit) : update x = (a +ₒ z) +ₒ x := by
      have u := (List.mem_filter.mp m).2
      unfold hit at u
      unfold update
      rw [produceProfile,ite_eq_left u]
      funext j; exact (Bool.xor_assoc _ _ _).symm
    have ys : separates (fun x => x ∈ xs.filter hit)
        (fun x => tape D p (next true) ((a +ₒ z) +ₒ x)) := by
      intro x m y l e
      apply sub x (List.mem_filter.mp m).1 y (List.mem_filter.mp l).1
      dsimp only at e ⊢
      rw [keep x m,keep y l]; exact e
    have qz : B p (a +ₒ z) = false := by rw [Routing.addR,silent,quiet];rfl
    have pos (x) (m : x ∈ xs.filter hit) := positive x (List.mem_filter.mp m).1
    have lower := drop nd hit uniq
    have upper := bound D p _ (xs.filter hit) (List.filter_sublist.nodup nd)
      (fun x => (a +ₒ z) +ₒ x) true
      (fun x m => by rw [Routing.addR,qz,pos x m];rfl) ys
    obtain ⟨s,high,zeros⟩ := ih true _ (List.filter_sublist.nodup nd) pos _ qz ys (by omega)
    by_cases h : ∀ x ∈ xs, B s x = false
    · exact ⟨s,high,h⟩
    obtain ⟨x,hx⟩ := Classical.not_forall.mp h
    obtain ⟨m,v⟩ := Classical.not_imp.mp hx
    have miss : hit x = false := Bool.eq_false_iff.mpr
      (fun e => v (zeros x (List.mem_filter.mpr ⟨m,e⟩)))
    let q := Single.flip p a (B a z)
    have qp : B q p = false := by
      have e := (pairD_symm D sym a p).trans silent
      unfold q
      cases B a z <;> simp [Single.flip,Routing.add,e,pairD_self D sym diag]
    have row (y) (d : y ∈ xs) : B q y = hit y := by
      unfold hit q
      rw [flip_read D (positive y d),Routing.addR]
    refine ⟨s +ₒ (p +ₒ q),by simp [Routing.add,high,qp,pairD_self D sym diag],?_⟩
    intro y j
    rw [Routing.add,Routing.add,positive y j,row y j]
    cases k : hit y with
    | true => simp [zeros y (List.mem_filter.mpr ⟨j,k⟩)]
    | false => rw [uniq y j k x m miss,truth v];rfl

theorem sharp (p : P n) (active : Activity.Active D p) (t : Test n)
    (xs : List (P n)) (nd : xs.Nodup) (positive : ∀ x ∈ xs, B p x = true)
    (sep : separates (fun x => x ∈ xs) (tape D p t)) :
    xs.length ≤ height t + 1 ∧
    (xs.length = height t + 1 → free D (fun x => x ∈ p :: xs)) := by
  refine ⟨bound D p t xs nd id true positive sep,fun len => ?_⟩
  have e (x : P n) : (fun _ => false) +ₒ x = x := by funext j; simp [otherProfile]
  obtain ⟨s,high,low⟩ := tight D sym diag p active t xs nd positive (fun _ => false)
    (zero_read D p) (by simpa only [e] using sep) len
  intro f
  obtain ⟨u,h⟩ := Single.start D p t _ positive sep f
  by_cases b : B u p = f p
  · refine ⟨u,fun y m => ?_⟩
    rcases List.mem_cons.mp m with rfl|l
    · exact b
    · exact h y l
  refine ⟨u +ₒ s,fun y m => ?_⟩
  rw [Routing.add]
  rcases List.mem_cons.mp m with rfl|l
  · rw [high]; cases a : B u y <;> cases c : f y <;> grind
  · simp [low y l,h y l]

end Lower
#print axioms Lower.depth
#print axioms Lower.fixedLength
#print axioms Lower.one
#print axioms Lower.drop
#print axioms Lower.bound
#print axioms Lower.tight
#print axioms Lower.sharp
#print axioms Lower.truth
