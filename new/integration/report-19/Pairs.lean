import Std

namespace Pairs19

def tri (a b c : Bool) := ((a && b) ^^ (b && c)) ^^ (c && a)
def query (a b c : Bool) := tri a b c ^^ a ^^ b ^^ c

theorem derivative (a b c : Bool) :
    tri (!a) (!b) (!c) = !(tri a b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem triangle (a b c : Bool) :
    query a b c = false ↔ a = b ∧ b = c := by
  cases a <;> cases b <;> cases c <;> decide

theorem propagate (b c : Bool) :
    query false b c = false ↔ b = false ∧ c = false := by
  cases b <;> cases c <;> decide

/-- Parity on the binary cube, splitting off the last bit. -/
def parity : (n : Nat) → (Vector Bool n → Bool) → Bool
  | 0, f => f #v[]
  | n+1, f => parity n (fun v => f (v.push false)) ^^
              parity n (fun v => f (v.push true))

theorem parity_sum (n : Nat) (f g : Vector Bool n → Bool) :
    parity n (fun v => f v ^^ g v) = (parity n f ^^ parity n g) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [parity]
    rw [ih (fun v => f (v.push false)) (fun v => g (v.push false)),
        ih (fun v => f (v.push true)) (fun v => g (v.push true))]
    generalize parity n (fun v => f (v.push false)) = a
    generalize parity n (fun v => g (v.push false)) = b
    generalize parity n (fun v => f (v.push true)) = c
    generalize parity n (fun v => g (v.push true)) = d
    cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem parity_indep_last (n : Nat) (f : Vector Bool (n+1) → Bool)
    (h : ∀ v : Vector Bool n, f (v.push false) = f (v.push true)) :
    parity (n+1) f = false := by
  rw [parity, show (fun v : Vector Bool n => f (v.push false)) =
    (fun v => f (v.push true)) from funext h]
  simp

theorem price (k q : Nat) (hk : 0 < k) (hq : 0 < q) (h : k-1 ≤ 2*(q-1)) :
    1+k/2 ≤ q := by omega

theorem extension (m k : Nat) :
    1+(k+(4*m+6))/2 = 1+k/2+(4*m+6)/2 := by omega

theorem last_rival (q h t : Nat) (hp : h > 0)
    (long : h-1+2*t < q) : 2*t+h ≤ q := by omega

#print axioms triangle
#print axioms parity_sum
#print axioms parity_indep_last
#print axioms price

end Pairs19
