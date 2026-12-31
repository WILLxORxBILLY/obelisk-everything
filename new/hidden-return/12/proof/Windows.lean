import OneWait
namespace Windows

-- The centered even block multiplies an adjacent odd block plus a sign.
theorem parity_cost (x y b : Int) (e : ∃ z, x=2*z)
    (h : y=x+1 ∨ y=x-1) (hb : b=1 ∨ b= -1) : 0≤x*(y+b) := by
  obtain ⟨z,hz⟩ := e
  by_cases c : x=0
  · simp [c]
  by_cases q : 0<x
  · exact Int.mul_nonneg (by omega) (by omega)
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- X is the centered n-window, Y the centered (n+1)-window.
theorem split (x x' y a a' b b' : Int) (l : y=x+a') (r : y=x'+a) :
    (x+x'+b'-b)*y=x*(y+b')+x'*(y-b)+a'*b'-a*b := by grind

def total (f : Nat → Int) : Nat → Int
| 0 => 0
| n+1 => total f n+f n

theorem telescope (f d : Nat → Int) (n : Nat)
    (step : ∀ i, d (i+1) - d i ≤ f i) : d n - d 0 ≤ total f n := by
  induction n with
  | zero => rw [total];omega
  | succ n ih => have := step n;rw [total];omega

theorem windows (x y a b : Nat → Int) (n p : Nat)
    (pa : ∀ i, a (p+i)=a i) (pb : ∀ i, b (p+i)=b i)
    (sign : ∀ i, a i=1 ∨ a i= -1)
    (signB : ∀ i, b i=1 ∨ b i= -1)
    (step : ∀ i, y i=x i+a (i+n))
    (next : ∀ i, y i=x (i+1)+a i)
    (parity : (∀ i, ∃ z, x i=2*z) ∨ (∀ i, ∃ z, y i=2*z)) :
    0 ≤ total (fun i => (x i+x (i+1)+b (i+n)-b i)*y i) p := by
  let d := fun i => total (fun j => a (i+j)*b (i+j)) n
  have per : d p=d 0 := by
    unfold d
    congr 1
    funext i
    rw [pa,pb,Nat.zero_add]
  have delta : ∀ i, d (i+1)-d i=a (i+n)*b (i+n)-a i*b i := by
    intro i
    unfold d
    clear per
    generalize n = k
    induction k with
    | zero => rw [total,total,Nat.add_zero];omega
    | succ k ih =>
      rw [total,total,show i+1+k=i+(k+1) by omega]
      omega
  rcases parity with h|h
  · rw [show (0:Int)=d p-d 0 by omega]
    apply telescope
    intro i
    rw [delta]
    have u := step i
    have v := next i
    have z := sign (i+n)
    have w := sign i
    have g := signB (i+n)
    have k := signB i
    have p1 := parity_cost _ (y i) (b (i+n)) (h i) (by omega) g
    have p2 := parity_cost _ (y i) (-b i) (h (i+1)) (by omega) (by omega)
    rw [split _ _ _ _ _ _ _ u v]
    grind
  · rw [show (0:Int)=(fun _ : Nat => (0:Int)) p-(fun _ : Nat => (0:Int)) 0 by simp]
    apply telescope
    intro i
    have u := step i
    have v := next i
    have z := sign (i+n)
    have w := sign i
    have g := signB (i+n)
    have k := signB i
    have p1 := parity_cost _ (x i) (b (i+n)) (h i) (by omega) g
    have p2 := parity_cost _ (x (i+1)) (-b i) (h i) (by omega) (by omega)
    have t := Int.add_nonneg p1 p2
    grind

def cost (t h l c : Rat) := (1-2*t)*l*l-l*(1-2*h)+2*t*l*c

theorem plus (t h l : Rat) (_lo : 0<t) (hi : t<1/4)
    (m : 0≤h) (u : h≤1/2)
    (s : l= -2 ∨ l= -1 ∨ l=0 ∨ l=1 ∨ l=2) :
    0≤cost t h l 1 ∧ (cost t h l 1=0 → h=0 ∨ l=0) := by
  unfold cost
  rcases s with rfl|rfl|rfl|rfl|rfl <;> grind

theorem minus (t h l : Rat) (_lo : 0<t) (hi : t<1/4)
    (m : 0≤h) (u : h≤1/2)
    (s : l= -2 ∨ l= -1 ∨ l=0 ∨ l=1 ∨ l=2) :
    (h<2*t → 2*h-4*t≤cost t h l (-1) ∧ (cost t h l (-1)=2*h-4*t → l=1)) ∧
    (2*t≤h → 0≤cost t h l (-1)) := by
  unfold cost
  rcases s with rfl|rfl|rfl|rfl|rfl <;> grind

theorem square (t h : Rat) : h*(2*h-4*t)+2*t*t=2*(h-t)*(h-t) := by grind

theorem forbidden (n t : Rat) (a : n*t<1) (b : 1<(n+1)*t) :
    (n*t-1)*((n+1)*t-1)<0 := by
  have h := Rat.mul_pos (show 0<1-n*t by grind) (show 0<(n+1)*t-1 by grind)
  grind

theorem forced_three (n k : Nat) (h : 3*k=n) : 3 ∣ n := ⟨k,h.symm⟩
theorem common (p : Nat) (h : 4 ∣ p) (k : 3 ∣ p) (pos : 0<p)
    (f : p≠12) : 24≤p := by omega

#print axioms parity_cost
#print axioms split
#print axioms telescope
#print axioms windows
#print axioms plus
#print axioms minus
#print axioms square
#print axioms forbidden
#print axioms forced_three
#print axioms common
end Windows
