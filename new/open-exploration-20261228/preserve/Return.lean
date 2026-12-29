import Std
set_option autoImplicit false
/- Apply D4/F15 to the very same continuations in F21.
   Only the attained answers are finite. No bound on states or histories. -/
namespace Return
variable {A Y : Type}

def shift (q : List A → Y) (w t : List A) := q (w ++ t)

def keeps (q : List A → Y) (w : List A) : Prop :=
  ∀ u v, shift q w u = shift q w v → q u = q v

def power (w : List A) : Nat → List A
  | 0 => []
  | n+1 => w ++ power w n

theorem plus (w : List A) (i j : Nat) :
    power w (i+j) = power w i ++ power w j := by
  induction i with
  | zero => simp [power]
  | succ i ih => rw [Nat.succ_add, power, ih, power, List.append_assoc]

def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*fac k

theorem positive (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos _) ih

theorem divides {p : Nat} (hp : 0 < p) (n : Nat) (le : p ≤ n) : p ∣ fac n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [fac]
    by_cases e : p=n+1
    · exact e ▸ Nat.dvd_mul_right (n+1) (fac n)
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_left _ _)

theorem collision (ys : List Y) (f : Nat → Y) (inside : ∀ i, f i ∈ ys) :
    ∃ i j, i < j ∧ j ≤ ys.length ∧ f i = f j := by
  apply Classical.byContradiction
  intro bad
  let l := (List.range (ys.length+1)).map f
  have nd : l.Nodup := by
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj lt
    change l[i] ≠ l[j]
    simp [l] at hi hj ⊢
    exact fun e => bad ⟨i,j,lt,by omega,e⟩
  have sub : l ⊆ ys := by
    intro y hy
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hy
    exact inside i
  have := nd.length_le_of_subset sub
  simp [l] at this
  omega

variable {q : List A → Y} {w : List A}

theorem repeated (safe : keeps q w) (i : Nat) : keeps q (power w i) := by
  induction i with
  | zero => exact fun _ _ h => h
  | succ i ih =>
    intro u v e
    simp only [shift,power,List.append_assoc] at e
    exact ih u v (safe _ _ e)

/-- A collision far enough along the orbit propagates backwards
    by D4, so the factorial is a common period for every suffix. -/
theorem cyclic (safe : keeps q w) (ys : List Y) (finite : ∀ t, q t ∈ ys) :
    shift q (power w (fac ys.length)) = q := by
  funext t
  let N := fac ys.length
  let f := fun n => q (power w n ++ t)
  obtain ⟨i,j,lt,le,e⟩ := collision ys (fun n => f (N+n)) (fun _ => finite _)
  obtain ⟨p,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt lt)
  have period : ∀ r, r ≤ N → f r = f (r+p) := by
    intro r hr
    have z : N+i = (N+i-r)+r := by omega
    rw [← Nat.add_assoc,z,Nat.add_assoc (N+i-r) r p] at e
    unfold f at e
    rw [plus,plus w (N+i-r),List.append_assoc,List.append_assoc] at e
    exact repeated safe (N+i-r) _ _ e
  have many : ∀ k, p*k ≤ N → f (p*k) = f 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.mul_succ]
      intro h
      rw [← period _ (by omega)]
      exact ih (by omega)
  obtain ⟨k,hk⟩ : p ∣ N := divides (by omega) _ (by omega)
  have eq : f N = f 0 := by rw [hk]; exact many k (by omega)
  exact eq

theorem same_partition (safe : keeps q w) (ys : List Y) (finite : ∀ t, q t ∈ ys)
    (u v : List A) : shift q w u = shift q w v ↔ q u = q v := by
  refine ⟨safe u v,fun eq => ?_⟩
  obtain ⟨k,hk⟩ : ∃ k, fac ys.length = k + 1 := ⟨fac ys.length - 1, by have := positive ys.length; omega⟩
  have ret := cyclic safe ys finite
  rw [hk,plus] at ret
  apply repeated safe k
  have e : shift q (power w k ++ power w 1) u = shift q (power w k ++ power w 1) v := by
    rw [ret,eq]
  simpa [power,shift] using e

theorem same_menu (safe : keeps q w) (ys : List Y) (finite : ∀ t, q t ∈ ys)
    (b : List A) : keeps (shift q w) b ↔ keeps q b := by
  unfold keeps
  simp only [show ∀ v, shift (shift q w) b v = shift q w (b ++ v) from fun _ => rfl,
    same_partition safe ys finite]
  rfl

def reachable (q r : List A → Y) := ∃ w, shift q w = r

theorem back_iff (q : List A → Y) (w : List A) :
    reachable (shift q w) q ↔ ∀ r, reachable q r ↔ reachable (shift q w) r := by
  have join : ∀ q r s : List A → Y, reachable q r → reachable r s → reachable q s := by
    rintro f _ _ ⟨u,rfl⟩ ⟨v,rfl⟩
    exact ⟨u++v,by funext t; simp [shift]⟩
  constructor
  · exact fun h _ => ⟨join _ _ _ h,join _ _ _ ⟨w,rfl⟩⟩
  · exact fun h => (h q).mp ⟨[],rfl⟩

#print axioms cyclic
#print axioms same_partition
#print axioms same_menu
#print axioms back_iff
end Return
