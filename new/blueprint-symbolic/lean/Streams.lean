/- A positive stream with code r needs r+1 more payments, alternating
   between phases. Two lists collect streams enabled now and on the
   opposite phase. Paying one shifts it to the opposite list and swaps
   the global phase. A list position may be selected anywhere. -/
namespace Stream26

def work : List Nat → Nat
 | [] => 0
 | r :: s => r + 1 + work s

def odd : List Nat → Nat
 | [] => 0
 | r :: s => ((r+1)%2) + odd s

def tail : Nat → List Nat → List Nat
 | 0,s => s
 | r+1,s => r::s

def balance (a b : List Nat) := odd a = odd b ∨ odd a = odd b + 1
def test (a b : List Nat) := balance a b ∧ (a = [] → b = [])

inductive Finish : List Nat → List Nat → Prop
 | done : Finish [] []
 | issue (l r : List Nat) (n : Nat) (b : List Nat) :
    Finish (tail n b) (l ++ r) → Finish (l ++ n::r) b

theorem workAdd (l r : List Nat) : work (l ++ r) = work l + work r := by
 induction l <;> simp_all [work, Nat.add_assoc]

theorem oddAdd (l r : List Nat) : odd (l ++ r) = odd l + odd r := by
 induction l <;> simp_all [odd, Nat.add_assoc]

theorem descent (l r : List Nat) (n : Nat) (b : List Nat) :
    work (tail n b) + work (l ++ r) + 1 = work (l ++ n::r) + work b := by
 cases n <;> simp only [workAdd, work, tail] <;> omega

theorem preserved (l r : List Nat) (n : Nat) (b : List Nat) :
    balance (tail n b) (l ++ r) ↔ balance (l ++ n::r) b := by
 cases n <;> simp only [balance, oddAdd, odd, tail] <;> omega

theorem workParity (l : List Nat) : work l % 2 = odd l % 2 := by
 induction l with
 | nil => rfl
 | cons n l ih => simp only [odd,work]; omega

theorem imbalance (a b : List Nat) :
    balance a b ↔ odd a = odd b + (work a + work b)%2 := by
 have p := workParity a
 have q := workParity b
 unfold balance
 omega

theorem only {a b : List Nat} (h : Finish a b) : test a b := by
 induction h with
 | done => exact ⟨Or.inl rfl, fun _ => rfl⟩
 | issue l r n b _ h => exact ⟨(preserved l r n b).mp h.1, by simp⟩

-- Any enabled action is safe if some other actor is waiting for the
-- opposite phase. At the boundary, preserve access to that phase by
-- paying a stream of length >= 2 before a lone final hit.
theorem safe {a b : List Nat} (ne : a ≠ []) (h : balance a b) :
    ∃ l r n, a = l ++ n::r ∧ (tail n b = [] → l ++ r = []) := by
 cases a with
 | nil => contradiction
 | cons n a =>
   cases b with
   | cons y ys =>
     exact ⟨[],a,n,rfl,by cases n <;> simp [tail]⟩
   | nil =>
     cases n with
     | succ n => exact ⟨[],a,n+1,rfl,by simp [tail]⟩
     | zero =>
       cases a with
       | nil => exact ⟨[],[],0,rfl,fun _ => rfl⟩
       | cons m l =>
         cases m with
         | zero => simp only [balance,odd] at h; omega
         | succ m => exact ⟨[0],l,m+1,rfl,by simp [tail]⟩

theorem enough {a b : List Nat} (h : test a b) : Finish a b := by
 by_cases z : a = []
 · rw [h.2 z,z]; exact .done
 obtain ⟨l,r,n,e,v⟩ := safe z h.1
 subst a
 exact .issue l r n b (enough ⟨(preserved l r n b).mpr h.1, v⟩)
termination_by work a + work b
decreasing_by rw [e]; have := descent l r n b; omega

theorem exactTest {a b : List Nat} : Finish a b ↔ test a b := ⟨only, enough⟩

-- Verify the physical parity guard on one stock. Each local hit swaps
-- the actor's requested phase. Every paid step flips the global phase.
def wants (initial : Bool) (count : Nat) : Bool :=
    (!initial) ^^ decide (count%2 = 1)

theorem guard (initial clock : Bool) (count : Nat) :
    (initial ^^ clock ^^ decide (count%2 = 1)) = true ↔
    wants initial count = clock := by
 unfold wants
 cases initial <;> cases clock <;> cases decide (count%2=1) <;> decide

theorem swap (initial : Bool) (count : Nat) :
    wants initial (count+1) = !wants initial count := by
 have h : decide ((count+1)%2=1) = !decide (count%2=1) := by
   by_cases b : count%2=1 <;>
      simp [b,show (count+1)%2 = if count%2 = 1 then 0 else 1 by split <;> omega]
 unfold wants
 rw [h]
 cases initial <;> cases decide (count%2=1) <;> rfl

end Stream26

#print axioms Stream26.descent
#print axioms Stream26.preserved
#print axioms Stream26.imbalance
#print axioms Stream26.only
#print axioms Stream26.safe
#print axioms Stream26.enough
#print axioms Stream26.exactTest
#print axioms Stream26.guard
#print axioms Stream26.swap
