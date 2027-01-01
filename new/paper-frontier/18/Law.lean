import Std
namespace Transit
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 80000000

-- Each overtake consumes one delay in each direction, except one possible old survivor.
theorem account (m k old young I S : Int)
    (age : I ≤ old + k) (future : I ≤ young)
    (deadline : old + young ≤ k*(k-2*m+1))
    (order : k*(m-1) ≤ S+I) :
    k*(4*m-2-k) ≤ 2*(S+k) := by
  have h : k*(4*m-2-k) = 2*k*(m-1) - k*(k-2*m+1)+k := by grind
  rw [h,show 2*k*(m-1)=2*(k*(m-1)) by grind]
  omega

theorem step (m k S : Int) (_hm : 2 ≤ m) (hk : 2*m-1 ≤ k)
    (ih : 3*(m-2)^2 ≤ 2*S) (hs : k*(4*m-2-k) ≤ 2*(S+k)) :
    3*(m-1)^2 ≤ 2*(S+k) := by
  by_cases big : 6*m-9 ≤ 2*k
  · rw [show 3*(m-1)^2 = 3*(m-2)^2 + (6*m-9) by grind]
    omega
  · have a : 0 ≤ k-(2*m-1) := by omega
    have c : 0 ≤ (m-4-(k-(2*m-1)))*(m-4+(k-(2*m-1))) :=
      Int.mul_nonneg (by omega) (by omega)
    have e : k*(4*m-2-k) =
        3*(m-1)^2 + (10*m-18) + (m-4-(k-(2*m-1)))*(m-4+(k-(2*m-1))) := by grind
    omega

theorem curved (S : Nat → Int) (base : 0 ≤ S 2)
    (cause : ∀ n : Nat, 2 ≤ n → ∃ k a b I : Int,
      S (n+1) = S n + k ∧ 2*(n:Int)-1 ≤ k ∧ I ≤ a+k ∧ I ≤ b ∧
      a+b ≤ k*(k-2*(n:Int)+1) ∧ k*((n:Int)-1) ≤ S n + I)
    (n : Nat) (hn : 2 ≤ n) : 3*((n:Int)-2)^2 ≤ 2*S n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=1
    · subst n
      change 0 ≤ 2*S 2
      omega
    have hn' : 2 ≤ n := by omega
    obtain ⟨k,a,b,I,e,hk,ha,hb,d,o⟩ := cause n hn'
    rw [e,show ((↑(n+1) : Int)-2) = (n:Int)-1 by omega]
    exact step n k (S n) (by omega) hk (ih hn') (account n k a b I (S n) ha hb d o)
#print axioms curved

def parity (x : Nat) : Nat :=
  let x := x ^^^ (x >>> 8)
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def act (gamma : List Nat) (h : Nat) (t : Nat × Nat) (i : Nat) : Nat × Nat :=
  let z := t.1 &&& gamma[i]!
  if ((h >>> i) % 2) = parity z then t
  else (t.1 ^^^ (1 <<< i), t.2 ^^^ parity (z >>> (i+1)))


def word := [3, 7, 8, 9, 10, 1, 3, 7, 8, 9, 4, 1, 3, 7, 8, 0, 2, 1, 3, 5, 2, 1, 4, 6, 2, 1, 3, 7, 3, 1, 2, 6, 4, 1, 2, 5, 3, 1, 2, 0, 8, 7, 3, 1, 4, 9, 8, 7, 3, 1, 10, 9, 8, 7, 3, 7, 8, 9, 10, 2, 1, 3, 1, 2, 7, 8, 9, 4, 2, 1, 3, 1, 2, 7, 8, 3, 5, 2, 1, 4, 6, 2, 1, 3, 7, 3, 1, 2, 6, 4, 1, 2, 5, 3, 0, 1, 3, 5, 2, 1, 4, 6, 2, 1, 3, 7, 3, 1, 2, 6, 4, 1, 2, 5, 3, 1, 0, 8, 7, 2, 1, 3, 1, 2, 4, 9, 8, 7, 2, 1, 3, 1, 2, 10, 9, 8, 7, 0, 1, 4, 0, 1, 2, 3, 1, 4, 1, 3, 2, 1, 0, 4, 2, 1, 3, 1, 2]
def gamma := [16, 28, 98, 130, 3, 68, 36, 264, 640, 1280, 512]
def probes : List Nat := [16, 3, 31, 113, 157, 53, 85, 405, 789, 1045, 1557]
def result (h : Nat) := word.foldl (act gamma h) (0,0)
def broken (h : Nat) := word.dropLast.foldl (act gamma h) (0,0)
theorem panel : word.length = 157 ∧ probes.map result =
    [(0, 0), (0, 0), (0, 0), (0, 1), (0, 1), (0, 0), (0, 0), (0, 0), (0, 1), (0, 0), (0, 0)] ∧
    (List.range 11).map (fun i => probes.foldl
      (fun a h => if h >>> i % 2 = 1 then a ^^^ h else a) 0) = gamma := by decide +kernel
theorem silent : probes.map (fun h => (result h).2) =
    probes.map (fun h => (broken h).2) ∧
    (probes.filter (fun h => (broken h).1 != 0)).length = 8 := by decide +kernel
theorem columns : (List.range 11).map (fun i => (result (1 <<< i)).1) =
    [0, 0, 1388, 1388, 0, 1388, 1388, 0, 1388, 0, 1388] := by decide +kernel
#print axioms panel
#print axioms silent
#print axioms columns
end Transit
