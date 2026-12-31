-- Lean core 4.36. H has been cleared of the known initial margins.
namespace Acquisition
abbrev Grid := Nat → Nat → Rat
set_option maxHeartbeats 3000000

-- Unscaled Pascal evaluation on a single anti-diagonal.
def ray (F : Grid) : Nat → Grid
  | 0 => F
  | t+1 => fun a b => ray F t (a+1) b + ray F t a (b+1)

theorem next (F : Grid) (t i j : Nat) : ray F (t+1) i j = ray F t (i+1) j + ray F t i (j+1) := by rfl

theorem linear (F G : Grid) (c : Rat) (t i j : Nat) :
    ray (fun a b => F a b - c * G a b) t i j =
    ray F t i j - c * ray G t i j := by
  induction t generalizing i j with
  | zero => rfl
  | succ t ih => simp only [ray,ih]; grind

theorem diagEq (F G : Grid) (t i j : Nat)
    (h : ∀ a b, a+b=i+j+t → F a b = G a b) :
    ray F t i j = ray G t i j := by
  induction t generalizing i j with
  | zero => exact h i j rfl
  | succ t ih =>
    rw [next,next,ih (i+1) j (by intros;apply h;omega),ih i (j+1) (by intros;apply h;omega)]

theorem markX (F : Grid) (t i j : Nat) :
    ray (fun a b => (a:Rat)*F a b) (t+1) i j =
    i * ray F (t+1) i j + ((t:Rat)+1)*ray F t (i+1) j := by
  induction t generalizing i j with
  | zero => simp only [ray]; push_cast; grind
  | succ t ih =>
    rw [next,ih,ih,next F (t+1),next F t (i+1) j]
    push_cast; grind

theorem markY (F : Grid) (t i j : Nat) :
    ray (fun a b => (b:Rat)*F a b) (t+1) i j =
    j * ray F (t+1) i j + ((t:Rat)+1)*ray F t i (j+1) := by
  induction t generalizing i j with
  | zero => simp only [ray]; push_cast; grind
  | succ t ih =>
    rw [next,ih,ih,next F (t+1),next F t i (j+1)]
    push_cast; grind

theorem markXY (F : Grid) (t i : Nat) :
    ray (fun a b => (a:Rat)*((b:Rat)*F a b)) (t+2) i i =
    (i:Rat)*(i+t+2)*ray F (t+2) i i +
    ((t:Rat)+2)*(t+1)*ray F t (i+1) (i+1) := by
  rw [markX,markY,markY,next F (t+1)]
  push_cast; grind

-- Vanishing of a nonnegative ray forces every reached summand to vanish.
theorem positiveRay (F : Grid) (t i j : Nat)
    (h : ∀ a b, a+b=i+j+t → 0 ≤ F a b) :
    0 ≤ ray F t i j ∧ (ray F t i j = 0 →
    ∀ a b, a+b=i+j+t → i≤a → j≤b → F a b=0) := by
  induction t generalizing i j with
  | zero =>
    refine ⟨h i j rfl, ?_⟩
    intro eq a b hs ha hb
    have : a=i := by omega
    have : b=j := by omega
    subst a b
    exact eq
  | succ t ih =>
    have p := ih (i+1) j (by intros; apply h; omega)
    have q := ih i (j+1) (by intros; apply h; omega)
    rw [ray]
    constructor
    · grind
    intro hz a b hs ha hb
    by_cases u : i < a
    · exact p.2 (by grind) a b (by omega) u hb
    · exact q.2 (by grind) a b (by omega) ha (by omega)

theorem eliminate (F : Grid) (D L i k : Nat)
    (hi : i≤L) (hk : k + L = (D+1)/2)
    (sym : ∀ a b, F a b = F b a)
    (edge : ∀ a b, a+b=D → (a<L ∨ b<L ∨ a=b) → F a b = 0)
    (reads : ∀ j, i≤j → j<i+k → ray F (D-2*j) j j = 0) :
    ∀ a b, a+b=D → F a b=0 := by
  induction k generalizing F L with
  | zero =>
    intro a b h
    exact edge a b h (by omega)
  | succ k ih =>
    let c := (L:Rat)*((D-L:Nat):Rat)
    let G : Grid := fun a b => (a:Rat)*((b:Rat)*F a b)-c*F a b
    have gs : ∀ a b, G a b = G b a := by
      intro a b
      unfold G
      rw [sym a b]
      grind
    have ge : ∀ a b, a+b=D → (a<L+1 ∨ b<L+1 ∨ a=b) → G a b=0 := by
      intro a b hab h
      unfold G c
      by_cases u : a<L ∨ b<L ∨ a=b
      · rw [edge a b hab u]; grind
      rcases (show (a=L ∧ b=D-L) ∨ (b=L ∧ a=D-L) by omega) with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> grind
    have gr : ∀ j, i≤j → j<i+k → ray G (D-2*j) j j = 0 := by
      intro j hj hj'
      have p := reads j hj (by omega)
      have q := reads (j+1) (by omega) (by omega)
      have h : D-2*j = D-2*(j+1)+2 := by omega
      rw [h] at p
      unfold G
      rw [h,linear,markXY,p,q]
      grind
    have g0 := ih G (L+1) (by omega) (by omega) gs ge gr
    have inside : ∀ a b, a+b=D → a≠L → b≠L → F a b=0 := by
      intro a b hab ha hb
      have e := g0 a b hab
      unfold G c at e
      have s : D-L + L = a+b := by omega
      have sr := congrArg (fun x : Nat => (x:Rat)) s
      change ((D-L+L:Nat):Rat)=((a+b:Nat):Rat) at sr
      push_cast at sr
      have ne : (a:Rat) ≠ L := by exact_mod_cast ha
      have ne' : (b:Rat) ≠ L := by exact_mod_cast hb
      grind
    have h0 := reads i (by omega) (by omega)
    have main : F L (D-L) = 0 := by
      by_cases pos : 0 ≤ F L (D-L)
      · apply (positiveRay F (D-2*i) i i ?_).2 h0 L (D-L) (by omega) hi (by omega)
        intro a b hab
        by_cases e : a=L
        · have : b=D-L := by omega
          rwa [e,this]
        by_cases f : b=L
        · have : a=D-L := by omega
          rwa [sym,f,this]
        rw [inside a b (by omega) e f]; grind
      · let N : Grid := fun a b => 0 - 1 * F a b
        have z : ∀ t i j, ray (fun _ _ => 0) t i j = 0 := by
          intro t
          induction t with
          | zero => intros; rfl
          | succ t ht => intros; rw [next,ht,ht]; grind
        have n0 : ray N (D-2*i) i i = 0 := by
          unfold N; rw [linear,h0,z]; grind
        have p : ∀ a b, a+b=i+i+(D-2*i) → 0 ≤ N a b := by
          intro a b hab
          unfold N
          by_cases e : a=L
          · have : b=D-L := by omega
            rw [e,this]; grind
          by_cases f : b=L
          · have : a=D-L := by omega
            rw [sym,f,this]; grind
          rw [inside a b (by omega) e f]; grind
        have h := (positiveRay N _ _ _ p).2 n0 L (D-L) (by omega) hi (by omega)
        unfold N at h
        grind
    intro a b hab
    by_cases u : a=L
    · have : b=D-L := by omega
      rwa [u,this]
    by_cases w : b=L
    · have : a=D-L := by omega
      rwa [sym,w,this]
    exact inside a b hab u w

-- Zero-padded prefix dynamics. Four times a physical update is adjacency.
def tick (m : Nat) (F : Grid) (a b : Nat) : Rat :=
  if a<m ∧ b<m then
    (F (a+1) b + F a (b+1) + (if 0<a then F (a-1) b else 0)
      + (if 0<b then F a (b-1) else 0))/4
  else 0
def history (m : Nat) (F : Grid) : Nat → Grid
  | 0 => F
  | t+1 => tick m (history m F t)

theorem outside (m : Nat) (F : Grid)
    (pad : ∀ a b, m≤a ∨ m≤b → F a b=0)
    (t i j : Nat) (e : m≤i ∨ m≤j) : ray F t i j = 0 := by
  induction t generalizing i j with
  | zero => exact pad i j e
  | succ t ih =>
    rw [next,ih _ _ (by omega),ih _ _ (by omega)]
    grind

theorem frontier (m D : Nat) (F : Grid)
    (pad : ∀ a b, m≤a ∨ m≤b → F a b=0)
    (prev : ∀ a b, a+b<D → F a b=0)
    (t i j : Nat) (h : i+j+t≤D) :
    4^t * history m F t i j = ray F t i j := by
  induction t generalizing i j with
  | zero => simp [history,ray]
  | succ t ih =>
    have low : ∀ a b, a+b+t<D → history m F t a b = 0 := by
      intro a b l
      have er : ray F t a b = 0 := by
        have z : ∀ k u v, ray (fun _ _ => 0) k u v=0 := by
          intro k
          induction k with
          | zero => intros; rfl
          | succ k hk => intros; rw [next,hk,hk];grind
        rw [diagEq F (fun _ _ => 0) t a b (by intros;apply prev;omega),z]
      have ee := ih a b (by omega)
      have nz : (4:Rat)^t ≠ 0 := by
        clear ee er l h ih
        induction t with
        | zero => decide
        | succ t ht => rw [Rat.pow_succ];grind
      grind
    rw [history]
    unfold tick
    split
    · rw [next,← ih (i+1) j (by omega),← ih i (j+1) (by omega),Rat.pow_succ]
      have a : (if 0<i then history m F t (i-1) j else 0) = 0 := by
        split
        · apply low; omega
        · rfl
      have b : (if 0<j then history m F t i (j-1) else 0) = 0 := by
        split
        · apply low; omega
        · rfl
      rw [a,b]
      grind
    · rw [outside m F pad (t+1) i j (by omega)]
      grind

def sampled (m t i : Nat) : Prop :=
  1≤t ∧ t<m ∧ 2*i<m ∧ (t%2=1 ∨ 2*i+1<m)

theorem acquire (m : Nat) (F : Grid)
    (sym : ∀ a b, F a b = F b a)
    (pad : ∀ a b, m≤a ∨ m≤b → F a b=0)
    (diag : ∀ a, F a a = 0)
    (zero : ∀ t i, sampled m t i → history m F t i i = 0) :
    ∀ a b, F a b = 0 := by
  suffices H : ∀ D a b, a+b=D → F a b=0 by
    exact fun a b => H (a+b) a b rfl
  intro D
  induction D using Nat.strongRecOn with
  | ind D ih =>
    by_cases hi : 2*m≤D+2
    · intro a b h
      by_cases hab : a=b
      · subst b;exact diag a
      apply pad;omega
    let L := D+1-m
    let i := (L+1)/2
    let k := (D+1)/2-L
    apply eliminate F D L i k (by unfold i;omega) (by unfold k L;omega) sym
    · intro a b h e
      by_cases hab : a=b
      · subst b;exact diag a
      apply pad;unfold L at e;omega
    intro j hj hj'
    have use : sampled m (D-2*j) j := by
      unfold sampled
      unfold k i at *
      unfold L at *
      omega
    have eq := frontier m D F pad (fun a b lt => ih (a+b) lt a b rfl)
      (D-2*j) j j (by omega)
    rw [zero _ _ use] at eq
    grind
#print axioms eliminate
#print axioms acquire
end Acquisition

namespace Acquisition
def width (m t : Nat) := if t%2=1 then (m+1)/2 else m/2
def reads (m : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => reads m t + width m (t+1)

theorem exactly (m t i : Nat) :
    sampled m t i ↔ 1≤t ∧ t<m ∧ i<width m t := by
  unfold sampled width
  split <;> omega

theorem paired (m t : Nat) : reads m (2*t) = m*t := by
  induction t with
  | zero => simp [reads]
  | succ t ih =>
    rw [Nat.mul_succ,reads,reads,ih,Nat.mul_succ]
    unfold width
    split <;> split <;> omega

theorem count (m : Nat) : 2*reads m (m-1) = m*(m-1) := by
  by_cases h : (m-1)%2=0
  · obtain ⟨k,hk⟩ : ∃ k, m-1=2*k := ⟨(m-1)/2,by omega⟩
    rw [hk, paired]; grind
  · obtain ⟨k,hk⟩ : ∃ k, m-1=2*k+1 := ⟨(m-1)/2,by omega⟩
    rw [hk, reads, paired]
    have w : 2*width m (2*k+1)=m := by unfold width; split <;> omega
    grind

theorem capacity (m sensors : Nat) (hm : 2≤m)
    (h : reads m (m-1) ≤ (m-1)*sensors) : (m+1)/2≤sensors := by
  have c := count m
  by_cases e : 2*sensors<m
  · have u := Nat.mul_le_mul_left (m-1) (show 2*sensors+1 ≤ m by omega)
    grind
  omega

theorem difference (m : Nat) (F G : Grid) (t a b : Nat) :
    history m (fun x y => F x y-G x y) t a b =
    history m F t a b - history m G t a b := by
  induction t generalizing a b with
  | zero => rfl
  | succ t ih =>
    simp only [history,tick,ih]
    grind

theorem unique (m : Nat) (F G : Grid)
    (sym : ∀ a b, F a b = F b a ∧ G a b = G b a)
    (pad : ∀ a b, m≤a ∨ m≤b → F a b=0 ∧ G a b=0)
    (diag : ∀ a, F a a = G a a)
    (equal : ∀ t i, sampled m t i → history m F t i i = history m G t i i) :
    F = G := by
  have h := acquire m (fun a b => F a b-G a b)
    (by intro a b; rw [(sym a b).1,(sym a b).2])
    (by intro a b h; rw [(pad a b h).1,(pad a b h).2];grind)
    (by intro a; rw [diag];grind)
    (by intro t i e; rw [difference,equal t i e];grind)
  funext a b
  have r := h a b
  grind
#print axioms exactly
#print axioms count
#print axioms capacity
#print axioms unique
end Acquisition
