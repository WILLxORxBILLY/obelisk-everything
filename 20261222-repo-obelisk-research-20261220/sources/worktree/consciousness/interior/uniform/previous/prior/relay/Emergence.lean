import Frame
namespace Emergence
open Persistent Privilege Frame Arbitrary Reuse
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096

open Persistent.Op
def step (s : State) (op : Op) : State :=
  let (x,r,d,y) := s
  match op with
  | xrd => (xor x (F r d),r,d,y)
  | xry => (xor x (F r y),r,d,y)
  | rxd => (x,xor r (F x d),d,y)
  | rxy => (x,xor r (F x y),d,y)
  | dxy => (x,r,xor d (F x y),y)
  | dry => (x,r,xor d (F r y),y)

-- A label swap applied to every wire commutes with each of the six instructions.
def rename (t : V) (s : State) : State :=
  (route t s.1,route t s.2.1,route t s.2.2.1,route t s.2.2.2)
theorem gate (t : V) (s : State) (o : Op) :
    step (rename t s) o = rename t (step s o) := by
  cases o <;> simp only [step,rename,tables.2.1,tables.2.2.1]

-- Tests may branch on the full language from Privilege.lean.
def env (s : State) : Env := fun i =>
  if i=0 then s.1 else if i=1 then s.2.1 else if i=2 then s.2.2.1 else s.2.2.2
theorem envEq (s : State) (t : V) : env (rename t s) = route t ∘ env s := by
  funext i
  unfold env rename
  simp only [Function.comp_apply]
  split <;> first | rfl | (split <;> first | rfl | (split <;> rfl))

inductive Program where
  | stop
  | write (o : Op) (next : Program)
  | branch (q : Query) (yes no : Program)
open Classical in
noncomputable def exec (s : State) : Program → State
  | .stop => s
  | .write o k => exec (step s o) k
  | .branch q a b => if holds (env s) q then exec s a else exec s b

theorem circuit (w : Program) (s : State) (t : V) :
    exec (rename t s) w = rename t (exec s w) := by
  induction w generalizing s with
  | stop => rfl
  | write o k ih => simp only [exec,gate,ih]
  | branch q a b i j =>
    have e : holds (env (rename t s)) q ↔ holds (env s) q := by
      rw [envEq]; exact structural q (env s) t
    by_cases h : holds (env s) q
    · simp only [exec,ite_eq_left h,ite_eq_left (e.mpr h),i]
    · simp only [exec,ite_eq_right h,ite_eq_right (mt e.mp h),j]

-- No first asymmetric step can arise. Also covers a terminating adaptive
-- execution unrolled to any finite depth.
theorem noFirst (w : Program) (s : State) (t : V) (h : rename t s = s) :
    rename t (exec s w) = exec s w := by rw [← circuit,h]

-- For a single observed result t, the only possible output labels are 0,t.
theorem noSecond (w : Program) (s : State) (t : V) (ht : t ≠ 0)
    (h : rename t s = s) :
    (exec s w).1 = 0 ∨ (exec s w).1 = t := by
  have q : ∀ i j : V, i ≠ 0 → route i j = j → j = 0 ∨ j = i := by decide +kernel
  exact q t _ ht (congrArg Prod.fst (noFirst w s t h))

-- Even if the endpoints remain present as a set, choosing one uniformly
-- from the pair is impossible. 'choose' returns a label via a term in the
-- two supplied labels. Reversing the presentation must preserve the choice.
theorem noEndpoint (u : Term) (x y : V) (hx : x ≠ 0) (hy : y ≠ 0) (ne : x ≠ y)
    (unordered : val (triple x y (F x y)) u = val (triple y x (F x y)) u) :
    val (triple x y (F x y)) u ≠ x ∧ val (triple x y (F x y)) u ≠ y := by
  have data : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b →
      route (F a b) a = b ∧ route (F a b) b = a ∧
      route (F a b) (F a b) = F a b := by decide +kernel
  obtain ⟨i,j,k⟩ := data x y hx hy ne
  have r : route (F x y) ∘ triple x y (F x y) = triple y x (F x y) := by
    funext m
    by_cases e : m=0 <;> by_cases d : m=1 <;> simp [triple,e,d,i,j,k]
  have z := term (F x y) (triple x y (F x y)) u
  rw [r,← unordered] at z
  exact ⟨fun q => ne (by rw [q,i] at z; exact z),
    fun q => ne (by rw [q,j] at z; exact z.symm)⟩

-- A pair of overlapping encounters {x,y} then {y,z}, z=F(x,y).
def first (s : Seed) := F s.val.1 s.val.2
def second (s : Seed) := F s.val.2 (first s)
def third (s : Seed) := F (first s) s.val.1
theorem values (s : Seed) :
    first s ≠ 0 ∧ second s = s.val.1 ∧ third s = s.val.2 ∧
    first s ≠ second s ∧ xor (first s) (second s) = s.val.2 := by
  rcases s with ⟨⟨x,y⟩,h⟩
  change x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y at h
  simp only [first,second,third]
  revert x y
  decide +kernel

variable {X : Type} (M : Memory X)
def two (p : X) (s : Seed) := M.write (M.write p (first s)) (second s)
theorem recoverTwo (p : X) :
    ∃ d : {z // ∃ s, two M p s = z} → Seed,
      ∀ s, d ⟨two M p s,s,rfl⟩ = s := by
  apply (Obelisk.recovery_iff_constant_on_fibres (two M p) id).mpr
  intro s t e
  have vs := values s
  have vt := values t
  have visible := congrArg M.see e
  simp only [two,M.covers] at visible
  have cut : ∀ u a b c d : V, xor (xor u a) b = xor (xor u c) d →
      xor a b = xor c d := by decide +kernel
  have same := cut _ _ _ _ _ visible
  rw [vs.2.2.2.2,vt.2.2.2.2] at same
  have alt : ∀ x y u : V, x ≠ 0 → y ≠ 0 → x ≠ y → u ≠ 0 → u ≠ y →
      x = u ∨ (F x y = u ∧ F u y = x) := by decide +kernel
  rcases alt s.val.1 s.val.2 t.val.1 s.property.1 s.property.2.1 s.property.2.2
      t.property.1 (same.symm ▸ t.property.2.2) with h|⟨a,b⟩
  · exact Subtype.ext (Prod.ext h same)
  · unfold two first at e
    rw [vs.2.1,vt.2.1,← same,b,← a] at e
    exact (M.order p (first s) s.val.1 vs.1 s.property.1
      (by rw [← vs.2.1]; exact vs.2.2.2.1) e).elim

#print axioms noFirst
#print axioms noSecond
#print axioms noEndpoint
#print axioms recoverTwo
end Emergence

namespace Emergence
open Persistent

-- Ordered physical ports may be read differently. If the returned label
-- depends only on the unordered input, the program cannot pick one member.
theorem anonymous (w : Program) (x y : V) (hx : x ≠ 0) (hy : y ≠ 0) (ne : x ≠ y)
    (same : (exec (x,0,0,y) w).1 = (exec (y,0,0,x) w).1) :
    (exec (x,0,0,y) w).1 = 0 ∨ (exec (x,0,0,y) w).1 = F x y := by
  have data : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b →
      rename (F a b) (a,0,0,b) = (b,0,0,a) ∧ F a b ≠ 0 := by decide +kernel
  have z := congrArg Prod.fst (circuit w (x,0,0,y) (F x y))
  rw [(data x y hx hy ne).1] at z
  have q : ∀ i j : V, i ≠ 0 → route i j = j → j = 0 ∨ j = i := by decide +kernel
  exact q _ _ (data x y hx hy ne).2 (z.symm.trans same.symm)

theorem blank (w : Program) : exec (0,0,0,0) w = (0,0,0,0) := by
  induction w with
  | stop => rfl
  | write o k ih =>
    have idle : step (0,0,0,0) o = (0,0,0,0) := by cases o <;> decide +kernel
    rw [exec,idle,ih]
  | branch q a b i j => rw [exec]; split <;> assumption

#print axioms anonymous
#print axioms blank
end Emergence
