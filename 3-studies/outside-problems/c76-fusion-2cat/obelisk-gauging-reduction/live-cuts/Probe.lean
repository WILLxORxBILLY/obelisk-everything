import Obelisk
import Mathlib.Tactic

set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace Live
abbrev B := ZMod 2
variable {G : Type} [AddCommGroup G]

def diff (f : G → B) (a x : G) := f (x+a) - f x
def Low : ℕ → (G → B) → Prop
  | 0, f => ∀ x y, f x = f y
  | n+1, f => ∀ a, Low n (diff f a)

theorem constant (c : B) (n : ℕ) : Low n (fun _ : G => c) := by
  induction n generalizing c with
  | zero => exact fun _ _ => rfl
  | succ n ih =>
    intro a
    have e : diff (fun _ : G => c) a = fun _ => 0 := by funext x; simp [diff]
    rw [e]; exact ih 0

theorem plus {n : ℕ} {f g : G → B} (h : Low n f) (k : Low n g) :
    Low n (fun x => f x + g x) := by
  induction n generalizing f g with
  | zero => exact fun x y => congrArg₂ (· + ·) (h x y) (k x y)
  | succ n ih =>
    intro a
    have e : diff (fun x => f x + g x) a = fun x => diff f a x + diff g a x := by
      funext x
      simp only [diff]
      ring
    rw [e]
    exact ih (h a) (k a)

theorem shift {n : ℕ} {f : G → B} (h : Low n f) (a : G) :
    Low n (fun x => f (x+a)) := by
  induction n generalizing f with
  | zero => exact fun x y => h (x+a) (y+a)
  | succ n ih =>
    intro b
    have e : diff (fun x => f (x+a)) b = fun x => diff f b (x+a) := by
      funext x; simp only [diff,add_right_comm _ a b]
    rw [e]; exact ih (h b)

theorem times {m n : ℕ} {f g : G → B} (h : Low m f) (k : Low n g) :
    Low (m+n) (fun x => f x * g x) := by
  induction m generalizing f n g with
  | zero =>
    rw [zero_add]
    induction n generalizing g with
    | zero => exact fun x y => congrArg₂ (· * ·) (h x y) (k x y)
    | succ n ih =>
      intro a
      have e : diff (fun x => f x * g x) a = fun x => f x * diff g a x := by
        funext x
        simp only [diff,h (x+a) x,mul_sub]
      rw [e]
      exact ih (k a)
  | succ m ih =>
    induction n generalizing g with
    | zero =>
      rw [Nat.add_zero]
      intro a
      have e : diff (fun x => f x * g x) a = fun x => diff f a x * g x := by
        funext x
        simp only [diff,k (x+a) x,sub_mul]
      rw [e]
      exact ih (h a) k
    | succ n j =>
      rw [Nat.succ_add]
      intro a
      have e : diff (fun x => f x * g x) a =
          fun x => diff f a x * g (x+a) + f x * diff g a x := by
        funext x
        simp only [diff]
        ring
      rw [e]
      exact plus (ih (h a) (shift k a)) (by rw [Nat.add_succ, ← Nat.succ_add]; exact j (k a))

theorem linear (f : G →+ B) : Low 1 (fun x => f x) := by
  intro a x y
  simp [diff]

variable [Fintype G]
def wt (f : G → B) : ℕ := ∑ x : G, if f x = 0 then 0 else 1

theorem weightDiff (f : G → B) (a : G) : wt (diff f a) ≤ wt f + wt f := by
  let score := fun x : G => if f x = 0 then (0 : ℕ) else 1
  calc
    _ ≤ ∑ x : G, (score (x+a) + score x) := by
      apply Finset.sum_le_sum
      intro x _
      simp only [score,diff]
      by_cases u : f x = 0 <;> by_cases v : f (x+a) = 0 <;> simp [u,v]
      by_cases h : f (x+a) - f x = 0 <;> simp [h]
    _ = _ := by
      rw [Finset.sum_add_distrib]
      exact congrArg (· + wt f) (Equiv.sum_comp (Equiv.addRight a) score)

theorem density {n : ℕ} {f : G → B} (h : Low n f) (u : ∃ x, f x ≠ 0) :
    Fintype.card G ≤ 2^n * wt f := by
  induction n generalizing f with
  | zero =>
    obtain ⟨x,hx⟩ := u
    have k : ∀ y, f y ≠ 0 := fun y => by rw [h y x]; exact hx
    simp [wt,k]
  | succ n ih =>
    by_cases v : ∀ x, f x ≠ 0
    · simp only [wt,ite_eq_right (v _),Finset.sum_const,Finset.card_univ,smul_eq_mul,mul_one]
      exact Nat.le_mul_of_pos_left _ (by positivity)
    push Not at v
    obtain ⟨x,hx⟩ := v
    obtain ⟨y,hy⟩ := u
    have e : diff f (y-x) x ≠ 0 := by simp [diff,hx,hy]
    calc
      _ ≤ _ := ih (h (y-x)) ⟨x,e⟩
      _ ≤ 2^n * (wt f + wt f) := Nat.mul_le_mul_left _ (weightDiff _ _)
      _ = _ := by ring
end Live
namespace Live
structure Total (G : Type) where
  x : G → B
  z : G → B
  carry : G → B

def empty (G : Type) : Total G := ⟨fun _ => 0,fun _ => 0,fun _ => 0⟩
variable {G : Type} [AddCommGroup G]
def advance (t : Total G) (a b : G →+ B) : Total G :=
  ⟨fun u => t.x u + a u, fun u => t.z u + b u,fun u => t.carry u + t.x u * a u⟩

structure Good (t : Total G) : Prop where
  lx : Low 1 t.x
  lz : Low 1 t.z
  lc : Low 2 t.carry
  zero : t.x 0 = 0 ∧ t.z 0 = 0 ∧ t.carry 0 = 0

def total (w : List ((G →+ B) × (G →+ B))) : Total G :=
  w.foldr (fun ab t => advance t ab.1 ab.2) (empty G)

theorem good (w : List ((G →+ B) × (G →+ B))) : Good (total w) := by
  induction w with
  | nil => exact ⟨constant _ _,constant _ _,constant _ _,by simp [total,empty]⟩
  | cons p w ih =>
    change Good (advance (total w) p.1 p.2)
    refine ⟨plus ih.lx (linear _),plus ih.lz (linear _),
      plus ih.lc (times ih.lx (linear _)),?_⟩
    simp [advance,ih.zero.1,ih.zero.2.1,ih.zero.2.2]

def same (s t : Total G) (u : G) : B :=
  (1 + (s.x u + t.x u)) * (1 + (s.z u + t.z u)) * (1 + (s.carry u + t.carry u))
theorem four {s t : Total G} (a : Good s) (b : Good t) : Low 4 (same s t) :=
  times (times (plus (constant _ _) (plus a.lx b.lx))
    (plus (constant _ _) (plus a.lz b.lz))) (plus (constant _ _) (plus a.lc b.lc))

theorem eqBit : ∀ a b : B, 1 + (a+b) ≠ 0 ↔ a = b := by decide +kernel
omit [AddCommGroup G] in
theorem same_iff (s t : Total G) (u : G) : same s t u ≠ 0 ↔
    (s.x u = t.x u ∧ s.z u = t.z u) ∧ s.carry u = t.carry u := by
  simp only [same,mul_ne_zero_iff,eqBit]

abbrev Route (G : Type) [AddCommGroup G] := List ((G →+ B) × (G →+ B))
def aligned (a b c d : Route G) (u : G) : B :=
  same (total a) (total b) u * same (total a) (total c) u * same (total a) (total d) u

theorem alignDensity [Fintype G] (a b c d : Route G) :
    Fintype.card G ≤ 4096 * wt (aligned a b c d) := by
  have h : Low 12 (aligned a b c d) := times (times (four (good a) (good b))
    (four (good a) (good c))) (four (good a) (good d))
  refine density h ⟨0,?_⟩
  simp only [aligned,mul_ne_zero_iff,same_iff]
  simp [(good a).zero,(good b).zero,(good c).zero,(good d).zero]
end Live

namespace Live
def records : Array (Int × Int) := #[(15872,-7680),(-15872,7680),(-59520,28800),(-63488,30720),(1984,-960),(-1984,960),(59520,-28800),(63488,-30720),(-7440,3600),(-7936,3840),(248,-120),(-248,120),(7440,-3600),(7936,-3840),(0,-30720),(0,30720),(-3968,-28800),(3968,28800),(131072,115200),(131072,122880),(0,-3840),(0,3840),(145952,108000),(146944,115200),(-496,-3600),(496,3600),(16384,14400),(16384,15360),(0,-480),(0,480),(18244,13500),(18368,14400),(-62,-450),(62,450),(-930,450),(-992,480),(31,-15),(-31,15),(930,-450),(992,-480),(4592,3600),(4096,3840),(0,115200),(0,122880),(14880,108000),(15872,115200),(0,14400),(0,15360),(1860,13500),(1984,14400),(-960,0),(-960,960),(900,-900),(1024,0)]
def energy (p : Int × Int) := p.1^2 + p.2^2
theorem certificate : ∀ j : Fin 54, 1186 ≤ energy records[j.val]! := by decide +kernel
def controls : Array (Nat × Nat × Nat × Nat × Nat) := #[(0, 0, 8, 0, 1),(1, 1, 8, 1, 0),(2, 0, 1, 4, 3),(2, 2, 8, 2, 6),(3, 1, 1, 5, 2),(3, 3, 8, 3, 7),(4, 0, 1, 4, 5),(4, 4, 8, 4, 5),(5, 1, 1, 5, 4),(5, 5, 8, 5, 4),(6, 6, 8, 6, 2),(7, 7, 8, 7, 3),(8, 2, 1, 8, 12),(8, 4, 1, 10, 9),(8, 8, 8, 8, 12),(9, 3, 1, 9, 13),(9, 5, 1, 11, 8),(9, 9, 8, 9, 13),(10, 4, 1, 10, 11),(10, 10, 8, 10, 11),(11, 5, 1, 11, 10),(11, 11, 8, 11, 10),(12, 6, 1, 12, 8),(12, 12, 8, 12, 8),(13, 7, 1, 13, 9),(13, 13, 8, 13, 9),(14, 0, 1, 4, 16),(14, 14, 8, 14, 15),(15, 1, 1, 5, 17),(15, 15, 8, 15, 14),(16, 1, 1, 5, 14),(17, 0, 1, 4, 15),(18, 2, 1, 8, 22),(18, 14, 1, 20, 19),(19, 3, 1, 9, 23),(19, 15, 1, 21, 18),(20, 4, 1, 10, 24),(20, 14, 1, 20, 21),(20, 20, 8, 20, 21),(21, 5, 1, 11, 25),(21, 15, 1, 21, 20),(21, 21, 8, 21, 20),(22, 6, 1, 12, 18),(23, 7, 1, 13, 19),(24, 5, 1, 11, 20),(25, 4, 1, 10, 21),(26, 8, 1, 34, 30),(26, 20, 1, 28, 27),(27, 9, 1, 35, 31),(27, 21, 1, 29, 26),(28, 10, 1, 36, 32),(28, 20, 1, 28, 29),(29, 11, 1, 37, 33),(30, 12, 1, 38, 26),(31, 13, 1, 39, 27),(32, 11, 1, 37, 28),(33, 10, 1, 36, 29),(34, 8, 1, 34, 38),(35, 9, 1, 35, 39),(36, 10, 1, 36, 37),(37, 11, 1, 37, 36),(40, 4, 1, 10, 41),(41, 5, 1, 11, 40),(42, 2, 1, 8, 44),(42, 14, 1, 20, 43),(43, 3, 1, 9, 45),(43, 15, 1, 21, 42),(44, 6, 1, 12, 42),(45, 7, 1, 13, 43),(46, 8, 1, 34, 48),(46, 20, 1, 28, 47),(47, 9, 1, 35, 49),(47, 21, 1, 29, 46),(48, 12, 1, 38, 46),(49, 13, 1, 39, 47),(50, 8, 1, 34, 52),(50, 20, 1, 28, 51),(51, 9, 1, 35, 53),(51, 21, 1, 29, 50),(52, 12, 1, 38, 50),(53, 13, 1, 39, 51)]
def consistent (e : Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (i,j,k,u,v) := e
  let a := records[i]!
  let b := records[j]!
  let c := records[u]!
  let d := records[v]!
  decide (8*c.1 = k*b.1 ∧ 8*c.2 = k*b.2 ∧ d.1 = a.1-2*c.1 ∧ d.2 = a.2-2*c.2)
theorem allLinks : controls.all consistent = true := by decide +kernel
theorem witnesses : (∃ i : Fin 54, (records[i.val]!).1 = 0) ∧
    (∃ i : Fin 54, (records[i.val]!).2 = 0) ∧
    (∃ i : Fin 54, energy records[i.val]! = 1186) := by decide +kernel
end Live
namespace Live

-- x is the parity of the number of i translations. c is its next bit.
-- z is the independent parity of central signs.
def leg (x z c a b e t : B) := (x+a, z+c+b+x*a, t*e*(x*a+c))
theorem addLeg : ∀ x z c a b e t u v : B,
    let (r,s,p) := leg x z c a b e t
    let (f,g,h) := leg u v 0 r s e t
    (f,g,p+h) = leg (x+u) (z+v) (c+x*u) a b e t := by decide +kernel
theorem matched : ∀ x z c a b e t a' b' : B,
    let (r,s,p) := leg x z c a b e t
    let (r',s',p') := leg x z c a' b' e t
    ((r = r' ∧ s = s') ↔ (a = a' ∧ b = b')) ∧ (a = a' → p+p' = 0) := by
  decide +kernel


-- The cut list is in execution order. At a pullback, the last acts first.
abbrev State := Fin 72
def maps : Array (Array State) := #[#[0,1,2,3,4,17,32,28,18,37,47,21,15,34,14,15,16,17,18,19,20,21,22,23,54,55,54,27,28,56,30,31,32,57,34,35,58,37,59,39,60,41,66,59,60,65,69,47,55,56,50,58,57,53,54,55,56,57,58,59,60,61,71,71,64,65,66,67,71,69,71,71],#[0,1,19,20,16,5,6,29,18,38,24,21,15,51,14,15,16,17,18,19,20,21,53,23,24,55,54,27,56,29,30,31,32,33,58,35,58,59,38,39,62,61,42,59,70,65,62,54,55,56,53,51,52,53,54,55,56,57,58,59,71,61,62,71,64,65,66,67,71,71,70,71],#[0,1,18,21,15,17,32,30,19,39,27,20,16,35,14,16,15,17,19,18,21,20,55,31,27,53,27,54,30,30,56,23,32,57,35,58,35,39,39,59,64,65,67,39,64,61,64,27,53,30,55,35,57,55,27,53,30,57,35,39,64,65,64,64,71,61,67,66,64,64,64,64],#[0,14,2,22,16,5,33,7,8,40,24,48,15,34,14,15,16,17,18,19,53,55,22,23,24,55,54,27,28,29,30,31,57,33,34,35,58,60,62,64,40,41,42,68,60,65,62,54,48,49,53,58,57,53,54,55,56,57,58,71,60,61,62,71,64,65,66,67,68,71,71,71],#[0,15,18,23,14,2,34,28,17,41,22,27,16,35,15,16,14,19,17,18,23,27,23,54,22,27,53,31,56,28,30,55,58,34,35,57,35,61,41,67,41,66,60,61,61,64,41,53,27,56,23,35,58,23,53,27,56,58,35,61,61,66,41,61,67,64,71,65,61,61,61,61],#[0,16,5,24,15,18,35,29,19,42,23,31,14,33,16,14,15,18,19,17,54,31,24,53,23,31,23,55,29,56,30,27,35,35,33,58,57,42,66,65,42,62,61,66,42,67,66,23,31,56,54,57,35,54,23,31,56,35,57,66,42,71,66,66,65,67,61,64,66,66,66,66],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71],#[0,15,1,21,18,2,34,3,4,37,28,47,17,32,15,17,18,19,16,14,55,54,21,27,28,54,56,30,20,22,31,23,58,34,32,35,57,59,60,65,37,39,41,69,59,66,60,56,47,50,55,57,58,55,56,54,53,58,57,71,59,64,60,71,65,66,61,67,69,71,71,71],#[0,5,15,24,16,1,6,21,18,38,20,29,19,51,17,19,16,14,18,15,24,29,54,30,20,56,53,31,55,21,23,27,33,32,58,35,58,62,38,42,59,65,39,62,70,61,59,53,56,55,54,51,52,54,53,56,55,57,58,62,71,65,59,71,66,61,64,67,71,71,70,71],#[0,2,5,7,8,15,34,24,16,40,48,22,14,33,19,14,18,15,16,17,28,22,29,31,55,53,55,23,24,54,27,30,34,58,33,35,57,40,60,41,62,42,65,60,62,64,68,48,53,54,49,57,58,56,55,53,54,58,57,60,62,66,71,71,61,64,65,67,71,68,71,71],#[0,12,1,11,8,19,36,20,16,43,49,26,17,32,15,17,18,19,16,14,25,26,21,27,56,54,56,30,20,53,31,23,36,58,32,35,57,43,63,45,59,39,61,63,59,66,68,49,54,53,48,57,58,55,56,54,53,58,57,63,59,64,71,71,65,66,61,67,71,68,71,71],#[0,12,14,25,18,2,13,22,16,44,28,26,17,52,15,17,18,19,16,14,25,26,55,27,28,54,56,30,53,22,31,23,36,34,57,35,57,63,44,45,60,64,41,63,70,66,60,56,54,53,55,52,51,55,56,54,53,58,57,63,71,64,60,71,65,66,61,67,71,71,70,71],#[0,12,16,26,17,19,36,31,14,45,30,25,18,35,15,18,17,19,14,16,26,25,54,23,30,55,30,56,31,31,53,27,36,58,35,57,35,45,45,63,65,66,67,45,65,64,65,30,55,31,54,35,58,54,30,55,31,58,35,45,65,66,65,65,71,64,67,61,65,65,65,65],#[0,17,16,27,15,1,32,20,19,39,21,30,18,35,17,18,15,14,19,16,27,30,27,56,21,30,55,23,53,20,31,54,57,32,35,58,35,64,39,67,39,61,59,64,64,65,39,55,30,53,27,35,57,27,55,30,53,57,35,64,64,61,39,64,67,65,71,66,64,64,64,64],#[0,18,2,28,17,16,35,22,14,41,27,23,15,34,18,15,17,16,14,19,56,23,28,55,27,23,27,54,22,53,31,30,35,35,34,57,58,41,61,66,41,60,64,61,41,67,61,27,23,53,56,58,35,56,27,23,53,35,58,61,41,71,61,61,66,67,64,65,61,61,61,61],#[0,12,1,11,8,2,13,3,4,9,7,10,5,6,15,17,18,19,16,14,25,26,21,27,28,24,29,30,20,22,31,23,36,34,32,35,33,43,44,45,37,39,41,46,38,42,40,49,47,50,48,52,51,55,56,54,53,58,57,63,59,64,60,62,65,66,61,67,69,68,70,71],#[0,17,12,26,16,1,32,11,8,43,20,49,19,36,17,19,16,14,18,15,54,56,26,30,20,56,53,31,25,21,23,27,57,32,36,35,58,63,59,66,43,45,39,68,63,61,59,53,49,48,54,58,57,54,53,56,55,57,58,71,63,65,59,71,66,61,64,67,68,71,71,71],#[0,2,17,28,18,12,13,26,16,44,25,22,14,52,19,14,18,15,16,17,28,22,56,31,25,53,55,23,54,26,27,30,34,36,57,35,57,60,44,41,63,66,45,60,70,64,63,55,53,54,56,52,51,56,55,53,54,58,57,60,71,66,63,71,61,64,65,67,71,71,70,71],#[0,5,12,10,4,14,33,25,18,46,50,29,19,36,17,19,16,14,18,15,24,29,26,30,53,56,53,31,25,55,23,27,33,57,36,35,58,46,62,42,63,45,64,62,63,61,69,50,56,55,47,58,57,54,53,56,55,57,58,62,63,65,71,71,66,61,64,67,71,69,71,71],#[0,5,18,29,19,14,33,23,15,42,31,24,16,35,17,16,19,14,15,18,29,24,56,27,31,54,31,53,23,23,55,30,33,57,35,58,35,42,42,62,66,61,67,42,66,65,66,31,54,23,56,35,57,56,31,54,23,57,35,42,66,61,66,66,71,65,67,64,66,66,66,66],#[0,19,18,30,17,12,36,25,14,45,26,31,16,35,19,16,17,15,14,18,30,31,30,53,26,31,54,27,55,25,23,56,58,36,35,57,35,65,45,67,45,64,63,65,65,66,45,54,31,55,30,35,58,30,54,31,55,58,35,65,65,64,45,65,67,66,71,61,65,65,65,65],#[0,16,1,20,19,18,35,21,15,39,30,27,17,32,16,17,19,18,15,14,53,27,20,54,30,27,30,56,21,55,23,31,35,35,32,58,57,39,64,61,39,59,65,64,39,67,64,30,27,55,53,57,35,53,30,27,55,35,57,64,39,71,64,64,61,67,65,66,64,64,64,64],#[0,5,12,10,4,1,6,11,8,9,3,7,2,13,17,19,16,14,18,15,24,29,26,30,20,28,22,31,25,21,23,27,33,32,36,35,34,46,38,42,43,45,39,40,44,41,37,50,49,48,47,51,52,54,53,56,55,57,58,62,63,65,59,60,66,61,64,67,68,69,70,71],#[0,19,5,29,18,12,36,10,4,46,25,50,14,33,19,14,18,15,16,17,56,53,29,31,25,53,55,23,24,26,27,30,58,36,33,35,57,62,63,61,46,42,45,69,62,64,63,55,50,47,56,57,58,56,55,53,54,58,57,71,62,66,63,71,61,64,65,67,69,71,71,71],#[0,2,16,22,14,15,34,27,17,41,23,28,18,35,19,18,14,15,17,16,22,28,53,30,23,56,23,55,27,27,54,31,34,58,35,57,35,41,41,60,61,64,67,41,61,66,61,23,56,27,53,35,58,53,23,56,27,58,35,41,61,64,61,61,71,66,67,65,61,61,61,61],#[0,14,16,31,19,5,33,24,15,42,29,23,18,35,14,18,19,17,15,16,31,23,31,55,29,23,56,30,54,24,27,53,57,33,35,58,35,66,42,67,42,65,62,66,66,61,42,56,23,54,31,35,57,31,56,23,54,57,35,66,66,65,42,66,67,61,71,64,66,66,66,66],#[0,18,12,25,14,16,35,26,17,45,31,30,19,36,18,19,14,16,17,15,55,30,25,56,31,30,31,53,26,54,27,23,35,35,36,57,58,45,65,64,45,63,66,65,45,67,65,31,30,54,55,58,35,55,31,30,54,35,58,65,45,71,65,65,64,67,66,61,65,65,65,65],#[0,2,5,7,8,12,13,10,4,9,11,3,1,6,19,14,18,15,16,17,28,22,29,31,25,20,21,23,24,26,27,30,34,36,33,35,32,40,44,41,46,42,45,37,38,39,43,48,50,47,49,52,51,56,55,53,54,58,57,60,62,66,63,59,61,64,65,67,69,68,70,71]]
def moves : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,7,13,14,15,16,17,0,18,8,19,16,20,21,22,23,1,10,9,17,24,23,25,26,27,3,11,18]
def back (c : Fin 40) (s : State) : State := (maps[moves[c.val]!]!)[s.val]!
def panel : Array (Array (Fin 54)) := #[#[0,2,4,8,4,14,18,20,4,26,20,8,4,40,2,4,4,14,4,4,8,8,8,8,20,8,20,20,20,20,20,8,42,42,25,25,25,46,26,46,46,50,46,46,26,50,46,20,8,20,8,40,18,8,20,8,20,42,25,46,46,50,46,46,46,50,46,46,46,46,26,46],#[1,3,5,9,5,15,19,21,5,27,21,9,5,41,3,5,5,15,5,5,9,9,9,9,21,9,21,21,21,21,21,9,43,43,21,21,21,47,27,47,47,51,47,47,27,51,47,21,9,21,9,41,19,9,21,9,21,43,21,47,47,51,47,47,47,51,47,47,47,47,27,47],#[0,4,4,10,4,14,20,20,4,28,20,10,4,10,4,4,4,14,4,4,10,10,10,10,20,10,20,20,20,20,20,10,20,20,10,10,10,28,28,28,28,28,28,28,28,28,28,20,10,20,10,10,20,10,20,10,20,20,10,28,28,28,28,28,28,28,28,28,28,28,28,28],#[1,5,5,11,5,15,21,21,5,29,21,11,5,11,5,5,5,15,5,5,11,11,11,11,21,11,21,21,21,21,21,11,21,21,11,11,11,29,29,29,29,29,29,29,29,29,29,21,11,21,11,11,21,11,21,11,21,21,11,29,29,29,29,29,29,29,29,29,29,29,29,29],#[1,6,5,12,5,16,22,24,5,30,24,12,5,41,6,5,5,16,5,5,12,12,12,12,24,12,24,24,24,24,24,12,44,44,21,21,21,48,30,48,48,52,48,48,30,52,48,24,12,24,12,41,22,12,24,12,24,44,21,48,48,52,48,48,48,52,48,48,48,48,30,48],#[0,7,4,13,4,17,23,25,4,31,25,13,4,40,7,4,4,17,4,4,13,13,13,13,25,13,25,25,25,25,25,13,45,45,25,25,25,49,31,49,49,53,49,49,31,53,49,25,13,25,13,40,23,13,25,13,25,45,25,49,49,53,49,49,49,53,49,49,49,49,31,49],#[1,5,5,11,5,16,24,24,5,32,24,11,5,11,5,5,5,16,5,5,11,11,11,11,24,11,24,24,24,24,24,11,24,24,11,11,11,32,32,32,32,32,32,32,32,32,32,24,11,24,11,11,24,11,24,11,24,24,11,32,32,32,32,32,32,32,32,32,32,32,32,32],#[0,4,4,10,4,17,25,25,4,33,25,10,4,10,4,4,4,17,4,4,10,10,10,10,25,10,25,25,25,25,25,10,25,25,10,10,10,33,33,33,33,33,33,33,33,33,33,25,10,25,10,10,25,10,25,10,25,25,10,33,33,33,33,33,33,33,33,33,33,33,33,33],#[0,2,4,8,4,4,8,10,4,34,10,8,4,10,2,4,4,4,4,4,8,8,8,8,10,8,10,10,10,10,10,8,8,8,10,10,10,34,34,34,34,34,34,34,34,34,34,10,8,10,8,10,8,8,10,8,10,8,10,34,34,34,34,34,34,34,34,34,34,34,34,34],#[1,3,5,9,5,5,9,11,5,35,11,9,5,11,3,5,5,5,5,5,9,9,9,9,11,9,11,11,11,11,11,9,9,9,11,11,11,35,35,35,35,35,35,35,35,35,35,11,9,11,9,11,9,9,11,9,11,9,11,35,35,35,35,35,35,35,35,35,35,35,35,35],#[0,4,4,10,4,4,10,10,4,36,10,10,4,10,4,4,4,4,4,4,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,36,36,36,36,36,36,36,36,36,36,10,10,10,10,10,10,10,10,10,10,10,10,36,36,36,36,36,36,36,36,36,36,36,36,36],#[1,5,5,11,5,5,11,11,5,37,11,11,5,11,5,5,5,5,5,5,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,37,37,37,37,37,37,37,37,37,37,11,11,11,11,11,11,11,11,11,11,11,11,37,37,37,37,37,37,37,37,37,37,37,37,37],#[1,6,5,12,5,5,12,11,5,38,11,12,5,11,6,5,5,5,5,5,12,12,12,12,11,12,11,11,11,11,11,12,12,12,11,11,11,38,38,38,38,38,38,38,38,38,38,11,12,11,12,11,12,12,11,12,11,12,11,38,38,38,38,38,38,38,38,38,38,38,38,38],#[0,7,4,13,4,4,13,10,4,39,10,13,4,10,7,4,4,4,4,4,13,13,13,13,10,13,10,10,10,10,10,13,13,13,10,10,10,39,39,39,39,39,39,39,39,39,39,10,13,10,13,10,13,13,10,13,10,13,10,39,39,39,39,39,39,39,39,39,39,39,39,39]]
def settings : Array Nat := #[0,1,2,1,0,3,2,3,2,4,5,6,5,4,7,6,7,6,8,9,10,9,8,11,10,11,10,4,5,6,5,4,7,6,7,6,0,1,2,1,0,3,2,3,2,12,13,11,13,12,10,11,10,11,8,9,10,9,8,11,10,11,10,12,13,11,13,12,10,11,10,11,8,9,10,9,8,11,10,11,10]
def selectRow (cap : Fin 14) (cuts : List (Fin 40)) (ops : Fin 81) : Fin 54 :=
  let s := cuts.foldr back (⟨cap.val,by omega⟩ : State)
  (panel[settings[ops.val]!]!)[s.val]!

theorem extremal :
    energy records[(selectRow 9 [] 20).val]! = 1186 ∧
    (records[(selectRow 5 [] 0).val]!).1 = 0 ∧
    (records[(selectRow 9 [4] 0).val]!).2 = 0 := by decide +kernel

-- A finite trial. The two disjoint prefix rows and the aligned continuations
-- are included in its probability. Other successful rows are unrestricted.
structure Trial where
  n : ℕ
  a : Route (Fin (2*n) → B)
  b : Route (Fin (2*n) → B)
  c : Route (Fin (2*n) → B)
  d : Route (Fin (2*n) → B)
  cap : Fin 14
  cuts : List (Fin 40)
  count : cuts.length = n
  ops : Fin 81
  amp : Bool → (Fin (2*n) → B) → Int × Int
  onAligned : ∀ t u, aligned a b c d u ≠ 0 →
    energy (amp t u) = energy records[(selectRow cap cuts ops).val]!
  click : Bool → ℝ
  pool : ∀ t, (∑ u, (energy (amp t u) : ℝ)) ≤
    Fintype.card (Fin (2*n) → B) * (2:ℝ)^42 * click t
  rejection : ∀ t, click t ≤ 1/2

def Trial.j (p : Trial) := selectRow p.cap p.cuts p.ops

theorem subset (p : Trial) (t : Bool) :
    (wt (aligned p.a p.b p.c p.d) : ℝ) * (energy records[p.j.val]! : ℝ) ≤
    Fintype.card (Fin (2*p.n) → B) * (2:ℝ)^42 * p.click t := by
  apply le_trans _ (p.pool t)
  unfold wt
  rw [Nat.cast_sum,Finset.sum_mul]
  apply Finset.sum_le_sum
  intro u _
  by_cases h : aligned p.a p.b p.c p.d u = 0
  · simp only [h,↓reduceIte,Nat.cast_zero,zero_mul,energy,Int.cast_add,Int.cast_pow]
    positivity
  · rw [p.onAligned t u h]
    simp [h,Trial.j]

theorem floor (p : Trial) (t : Bool) : (593:ℝ)/2^53 ≤ p.click t := by
  have h : (Fintype.card (Fin (2*p.n) → B) : ℝ) ≤
      4096 * (wt (aligned p.a p.b p.c p.d) : ℝ) := by
    exact_mod_cast alignDensity p.a p.b p.c p.d
  have k : (1186:ℝ) ≤ (energy records[p.j.val]! : ℝ) := by
    exact_mod_cast certificate p.j
  have z := mul_le_mul_of_nonneg_left k (Nat.cast_nonneg (α := ℝ)
    (wt (aligned p.a p.b p.c p.d)))
  have pos : (0:ℝ) < Fintype.card (Fin (2*p.n) → B) := by exact_mod_cast Fintype.card_pos
  apply le_of_mul_le_mul_left _ pos
  linarith only [h,z,subset p t]

def out (p : Trial) (t r : Bool) := if r then p.click t else 1-p.click t
theorem bit (p : Trial) (t r : Bool) : 0 < out p t r := by
  cases r <;> simp only [out,Bool.false_eq_true,↓reduceIte] <;>
    linarith [floor p t,p.rejection t]

abbrev Path := List (Trial × Bool)
def mass (t : Bool) : Path → ℝ
  | [] => 1
  | (p,r)::w => out p t r * mass t w
theorem positive (t : Bool) (w : Path) : 0 < mass t w := by
  induction w with
  | nil => exact zero_lt_one
  | cons a w h => exact mul_pos (bit _ _ _) h

def read (w : {x : Bool × Path // 0 < mass x.1 x.2}) := w.val.2
def target (w : {x : Bool × Path // 0 < mass x.1 x.2}) := w.val.1
theorem collision (w : Path) :
    ¬ ∃ f : {y // ∃ x, read x = y} → Bool, ∀ x, f ⟨read x,x,rfl⟩ = target x := by
  intro e
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres read target).mp e
    ⟨(false,w),positive false w⟩ ⟨(true,w),positive true w⟩ rfl)
theorem abstain (answer : Path → Option Bool)
    (safe : ∀ w t r, 0 < mass t w → answer w = some r → r = t) (w : Path) :
    answer w = none := by
  cases h : answer w with
  | none => rfl
  | some r => exact False.elim (Bool.false_ne_true
      ((safe w false r (positive false w) h).symm.trans (safe w true r (positive true w) h)))
end Live
#print axioms Live.density
#print axioms Live.alignDensity
#print axioms Live.addLeg
#print axioms Live.matched
#print axioms Live.certificate
#print axioms Live.allLinks
#print axioms Live.witnesses
#print axioms Live.floor
#print axioms Live.collision
#print axioms Live.abstain
#print axioms Live.extremal
#print axioms Live.subset

namespace Live
-- The comparison here allows linear combinations across four planar slots.
def columns : Array (Nat × Nat × Nat) := #[(7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 7880401239278895842455808020028722760992789436245626094504944483847406772728856181823109325861784286281229325775667, 0),(31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 31521244226479181998269340882408861073598956112800550109770033289869515669576056331294062807696987071840225545958195, 0),(31521123982933714874418050334922512224235321266171731897479103446913988596109155037340155979592351315793965732344627, 1708770073489744643542086601250289103966351713224841688736352784388609317956718325061385817174835, 31521123982933714872709280261432767580693234664921442793512751733689146907372802252951546661635632990732579915169792),(7880280995733428718604517472542373911629154589616807882214014640891879699261954887869202497757148530234969512162099, 427197407184182016455845923386447183835826707469592972418754324631315832348240282551824533369651, 7880280995733428718177320065358191895173308666230360698378187933422286726843200563237886665408908247683144978792448)]
def col (i j : Nat) (t : Bool) : Int :=
  let (u,p,n) := columns[j]!
  if t then (p.testBit i).toInt - (n.testBit i).toInt else (u.testBit i).toInt

def contrast (i : Nat) (t : Bool) :=
  col i 1 t - col i 0 t + col i 3 t - col i 2 t

theorem formal : (∀ i : Fin 512, contrast i.val false = 0) ∧ contrast 80 true ≠ 0 := by
  decide +kernel

theorem noThree {I : Type} (u v w : I → Bool) (i : I)
    (root : u i = true ∧ v i = true ∧ w i = true)
    (a b c : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (h : ∀ j, (if u j then a else 0) + (if v j then b else 0) +
      (if w j then c else 0) = 0) : ∀ j, u j = v j ∧ v j = w j := by
  have e := h i
  simp [root] at e
  intro j
  have g := h j
  cases hu : u j <;> cases hv : v j <;> cases hw : w j <;>
    simp [hu,hv,hw] at g ⊢ <;> (first | exact ha (by linarith) | exact hb (by linarith) | exact hc (by linarith))
end Live
#print axioms Live.formal
#print axioms Live.noThree
