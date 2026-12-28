open Persistence
def request (a b : ℤ) (n : ℕ) (z : ℤ) (i : Budget.Window n) := read a b (z+i.val)
def classOf (a b : ℤ) (n : ℕ) (z : ℤ) := Budget.tag n (z-cap a b)
theorem minimum (a b : ℤ) (n : ℕ) {Y : Type} [Fintype Y] (r : ℤ → Y)
    (h : Return.solve (fun z => (read a b z,r z)) (request a b n)) :
    n+1 ≤ Fintype.card Y := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
  apply Budget.cost (n:=n) (fun t => r (t+cap a b))
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;obtain ⟨u,v⟩ := Prod.mk.inj e
  have g : read a b (x+cap a b) = read a b (y+cap a b) := by
    rw [labels];simpa [label] using u
  funext i
  have q := congrFun (h _ _ (Prod.ext g v)) i
  unfold request at q;rw [labels] at q
  unfold label at q;unfold Budget.requests
  rwa [show x+cap a b+i.val-cap a b=x+i.val by omega,
    show y+cap a b+i.val-cap a b=y+i.val by omega] at q
theorem attains (a b : ℤ) (n : ℕ) :
    Return.solve (fun z => (read a b z,classOf a b n z)) (request a b n) := by
  have h := Budget.exact n
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
  intro x y e;obtain ⟨u,v⟩ := Prod.mk.inj e
  rw [labels] at u;unfold label at u
  funext i
  have t := congrFun (h _ _ (Prod.ext u v)) i
  unfold request;rw [labels];unfold label
  unfold Budget.requests at t
  rwa [show x-cap a b+i.val=x+i.val-cap a b by omega,
    show y-cap a b+i.val=y+i.val-cap a b by omega] at t
theorem distributed (a b p q : ℤ) (n : ℕ) :
    Return.solve (read p q) (request a b n) ↔ cap a b+n ≤ cap p q := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have t : read p q (cap p q+1) = read p q (cap p q+2) := by
      rw [labels];unfold label Boundary.read;omega
    have g := congrFun (h _ _ t) (Budget.atLimit n)
    unfold request at g;rw [labels] at g
    unfold label Boundary.read Budget.atLimit at g;dsimp only at g;omega
  · intro h x y e;funext i;unfold request
    rw [labels] at e ⊢
    have := i.property
    unfold label Boundary.read at e ⊢;omega
theorem allocation (p q : ℤ) (n : ℕ) :
    Return.solve (read p q) (request 0 0 n) ↔ 2*(n:ℤ) ≤ p+q := by
  rw [distributed];unfold cap;omega
