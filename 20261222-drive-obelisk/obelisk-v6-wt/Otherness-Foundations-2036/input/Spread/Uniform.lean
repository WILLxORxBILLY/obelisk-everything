import Cover
set_option autoImplicit false
namespace Cover

def pool (k : Nat) : List Nat := (List.range' 1 255).flatMap fun x => List.replicate k x
def EqualDegrees (k : Nat) (l : Table) :=
  (points l).Perm (pool k) ∧ active l = l.length

theorem pool_length (k : Nat) : (pool k).length = 255 * k := by
  have same (l : List Nat) :
      (l.flatMap (fun x => List.replicate k x)).length = l.length * k := by
    induction l with
    | nil => simp
    | cons a l ih => simp [ih,Nat.add_mul,Nat.add_comm]
  rw [pool,same,List.length_range']

theorem unit_pool : pool 1 = List.range' 1 255 := by decide +kernel

theorem lower {l : Table} {k : Nat} (pos : 0 < k) (ok : EqualDegrees k l) :
    l.length = 85*k ∧ 170 ≤ l.length := by
  have n := (count l).1
  have h := ok.1.length_eq
  rw [pool_length] at h
  have num : l.length = 85*k := by omega
  refine ⟨num,?_⟩
  have ne : k ≠ 1 := by
    intro q
    subst k
    have p := ok.1
    rw [unit_pool] at p
    have a := necessary (k := l.length) ⟨l,p,ok.2⟩
    omega
  omega

def ordered (l : Table) :=
  l.all fun (x,y) => decide (x < y ∧ y < x ^^^ y)
def distinct (l : Table) := l.Nodup ∧ ordered l = true
theorem test2 (l : Table) (s : bucket 8 (points l) = pool 2) (a : active l = l.length) :
    EqualDegrees 2 l := ⟨s ▸ (bucket_perm (points l) 8).symm, a⟩
end Cover
#print axioms Cover.lower
