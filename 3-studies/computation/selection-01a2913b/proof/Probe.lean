import Obelisk
namespace Carry
-- Label words are in latest-first order, so the first mismatch has a common physical suffix.
def sum : List Bool → Nat
  | [] => 0
  | b :: h => b.toNat + sum h

theorem add (p x : List Bool) : sum (p ++ x) = sum p + sum x := by
  induction p with
  | nil => simp [sum]
  | cons b p ih => simp only [List.cons_append, sum, ih]; omega

-- Equality of Gram blocks up to a scalar preserves zero entries. This is the
-- abstract support consequence of the single-use swap identity in Report.md.
def Matches (x y : List Bool) (a b : Nat) :=
  (sum x + a) % 4 = (sum y + b) % 4

theorem split (x y : List Bool) (len : x.length = y.length) (ne : x ≠ y) :
    ∃ p r s i j, x = p ++ i :: r ∧ y = p ++ j :: s ∧ i ≠ j := by
  induction x generalizing y with
  | nil => cases y <;> simp_all
  | cons a x ih =>
    cases y with
    | nil => simp at len
    | cons b y =>
      by_cases h : a = b
      · subst b
        simp only [List.length_cons, Nat.succ.injEq] at len
        obtain ⟨p,r,s,i,j,hx,hy,hn⟩ := ih y len (by intro k; exact ne (by rw [k]))
        exact ⟨a::p,r,s,i,j,by simp [hx],by simp [hy],hn⟩
      · exact ⟨[],x,y,a,b,rfl,rfl,h⟩

theorem zeroBlock {R : Type} [Zero R] (env : List Bool → List Bool → R)
    (swap : ∀ p r s i j a b,
      Matches (p ++ i :: r) (p ++ j :: s) a b →
      ¬ Matches (p ++ j :: r) (p ++ i :: s) a b →
      env (p ++ i :: r) (p ++ j :: s) = 0)
    (x y : List Bool) (len : x.length = y.length) (ne : x ≠ y) : env x y = 0 := by
  obtain ⟨p,r,s,i,j,hx,hy,hn⟩ := split x y len ne
  subst x; subst y
  apply swap p r s i j (sum (p ++ j :: s)) (sum (p ++ i :: r))
  · unfold Matches; rw [Nat.add_comm]
  · unfold Matches
    simp only [add, sum]
    cases i <;> cases j <;> simp_all [Bool.toNat] <;> omega

def sector (u v : Bool) : Nat := u.toNat + 2*v.toNat
theorem update (u v e z : Bool) :
    sector (u ^^ e) (v ^^ z ^^ (u && e)) =
    (sector u v + sector e z) % 4 := by
  cases u <;> cases v <;> cases e <;> cases z <;> rfl

theorem necessary {X : Type} (read : Bool × Bool → X)
    (same : ∀ a b, read a = read b → (2 * sector a.1 a.2) % 4 = (2 * sector b.1 b.2) % 4) :
    ∃ d : {x // ∃ y, read y = x} → Bool, ∀ y, d ⟨read y,y,rfl⟩ = y.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres read Prod.fst]
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  have eq := same (a,b) (c,d) h
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [sector,Bool.toNat]

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Carry.add
#print axioms Carry.split
#print axioms Carry.zeroBlock
#print axioms Carry.update
#print axioms Carry.necessary
end Carry
