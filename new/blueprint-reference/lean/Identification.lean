import Routing
namespace Identification
open Route
set_option autoImplicit false
set_option maxHeartbeats 2000000

theorem assoc (x y z : W) : add (add x y) z = add x (add y z) := by
  funext i;exact Bool.xor_assoc _ _ _
theorem crossOff (x y : W) (p : B x y = false) : T x y = y := by
  simp [T,p]
theorem crossOn (x y : W) (p : B x y = true) : T x y = add y x := by
  simp [T,p]
theorem diff (x y : W) : add x (add x y) = y := by
  rw [comm x (add x y),comm x y,cancel]

theorem transport (a b z : W) : T a (add z b) = add (T a z) (T a b) := by
  cases p : B a z <;> cases q : B a b <;>
    simp [T,linear,p,q,assoc,comm a b]
  rw [comm b a,diff]

theorem conj (a b z : W) : T (T a b) (T a z) = T a (T b z) := by
  cases p : B b z
  · rw [crossOff _ _ ((Bridge.both b z a).trans p),crossOff _ _ p]
  · rw [crossOn _ _ ((Bridge.both b z a).trans p),crossOn _ _ p,transport]

theorem exchange {a b : W} (silent : B a b = false) (z : W) :
    send a b z = send b a z := by
  have q := conj a b z
  rw [crossOff a b silent] at q
  exact q

/- One endpoint different from the initial point and silent to it
   forces both steps to hit. Their directions commute. -/
theorem silentClass {a b x j : W} (observed : send a b x = j)
    (changed : j ≠ x) (silent : B x j = false) :
    B a x = true ∧ B b (T a x) = true ∧ B b x = true ∧
    add x j = add a b ∧ B a b = false ∧ a ≠ b := by
  unfold send at observed
  cases p : B a x with
  | false =>
    rw [crossOff a x p] at observed
    cases q : B b x with
    | false => rw [crossOff b x q] at observed; exact absurd observed.symm changed
    | true =>
      rw [crossOn b x q] at observed
      rw [←observed,linear,alt,sym x b,q] at silent
      contradiction
  | true =>
    cases q : B b (T a x) with
    | false =>
      rw [crossOff _ _ q,crossOn _ _ p] at observed
      rw [←observed,linear,alt,sym x a,p] at silent
      contradiction
    | true =>
      rw [crossOn _ _ q,crossOn _ _ p] at observed
      have hb : B b x = true := by
        rw [←observed,linear,linear,alt,sym x a,p,sym x b] at silent
        cases h : B b x
        · rw [h] at silent; contradiction
        · rfl
      have d : add x j = add a b := by rw [←observed,assoc x a b,diff]
      have commute : B a b = false := by
        rw [crossOn _ _ p,linear,hb,sym b a] at q
        cases h : B a b
        · rfl
        · rw [h] at q; contradiction
      have ne : a ≠ b := by
        intro h;rw [h,cancel] at observed;exact changed observed.symm
      exact ⟨rfl,rfl,hb,d,commute,ne⟩

theorem probe {a b w d : W} (delta : d = add a b)
    (silent : B a b = false) (hits : B w d = true) :
    add w (send a b w) = a ∨ add w (send a b w) = b := by
  rw [delta,linear,sym w a,sym w b] at hits
  have hba := (sym b a).trans silent
  cases p : B a w <;> cases q : B b w <;>
    simp [p,q] at hits
  · right;rw [send,crossOff _ _ p,crossOn _ _ q,diff]
  · left;rw [send,crossOn _ _ p,crossOff,diff]
    simp [linear,q,hba]

theorem recover {a b x j w : W} (observed : send a b x = j)
    (changed : j ≠ x) (silent : B x j = false) (hit : B w (add x j) = true) :
    let d := add x j
    let s := add w (send a b w)
    (s = a ∨ s = b) ∧ (∀ z, send a b z = send s (add d s) z) ∧
    a ≠ b ∧ (∀ z, send a b z = send b a z) := by
  obtain ⟨_,_,_,e,g,n⟩ := silentClass observed changed silent
  have q := probe e g hit
  refine ⟨q,?_,n,exchange g⟩
  intro z
  rcases q with h|h
  · rw [h,e,comm a b,cancel]
  · rw [h,e,cancel,exchange g z]
#print axioms transport
#print axioms conj
#print axioms exchange
#print axioms silentClass
#print axioms probe
#print axioms recover
end Identification

namespace Identification
open Route
set_option autoImplicit false
/-- The observed hit endpoint determines a leading transvection T_d.
    The residual actor is orthogonal to the initial point. -/
theorem hitClass {a b x j : W} (observed : send a b x = j)
    (positive : B x j = true) :
    ∃ h, B x h = false ∧ ∀ z, send a b z = send h (add x j) z := by
  unfold send at observed
  cases p : B a x with
  | false =>
    rw [crossOff _ _ p] at observed
    cases q : B b x with
    | false =>
      rw [crossOff _ _ q] at observed
      rw [←observed,alt] at positive
      contradiction
    | true =>
      rw [crossOn _ _ q] at observed
      refine ⟨a,(sym x a).trans p,?_⟩
      intro z;rw [←observed,diff]
  | true =>
    cases q : B b (T a x) with
    | false =>
      rw [crossOff _ _ q,crossOn _ _ p] at observed
      have h : B x (T a b) = false := by
        rw [←Bridge.both x (T a b) a,undo,sym]
        exact q
      refine ⟨T a b,h,?_⟩
      intro z;rw [←observed,diff,send,send,←conj a (T a b) z,undo]
    | true =>
      rw [crossOn _ _ q,crossOn _ _ p] at observed
      have bx : B x b = false := by
        rw [←observed,linear,linear,alt,sym x a,p] at positive
        cases h : B x b
        · rfl
        · rw [h] at positive;contradiction
      have ba : B b a = true := by
        rw [crossOn _ _ p,linear,sym b x,bx] at q
        simpa using q
      refine ⟨b,bx,?_⟩
      intro z
      have h := conj b a z
      rw [crossOn _ _ ba] at h
      rw [←observed,assoc x a b,diff]
      exact h.symm

/-- Every such residual actor gives the disclosed first observation. -/
theorem hitConverse {x j h : W} (positive : B x j = true)
    (orthogonal : B x h = false) : send h (add x j) x = j := by
  rw [send,crossOff _ _ ((sym _ _).trans orthogonal),jump positive]

theorem actorUnique {a b : W} (agree : ∀ z, T a z = T b z) : a = b := by
  have nonzero {u v : W} (p : u ≠ zero) (e : ∀ z, T u z = T v z) : u = v := by
    obtain ⟨t,h⟩ := nondeg p
    have y := e t
    rw [crossOn _ _ h] at y
    cases q : B v t
    · rw [crossOff _ _ q] at y
      have g := congrArg (add t) y
      rw [diff,Dock.double] at g
      exact absurd g p
    · rw [crossOn _ _ q] at y
      have g := congrArg (add t) y
      rw [diff,diff] at g
      exact g
  by_cases p : a = zero
  · by_cases q : b = zero
    · rw [p,q]
    · exact (nonzero q (fun z => (agree z).symm)).symm
  · exact nonzero p agree

theorem hitUnique {d h k : W} (agree : ∀ z, send h d z = send k d z) : h = k := by
  apply actorUnique
  intro z
  have q := congrArg (T d) (agree z)
  rwa [send,send,undo,undo] at q

theorem strip {d h : W} (w : W) :
    T d (send h d w) = T h w ∧
    add w (T d (send h d w)) = (if B h w then h else zero) := by
  rw [send,undo]
  cases p : B h w <;> simp [T,p,diff,Dock.double]

#print axioms hitClass
#print axioms hitConverse
#print axioms actorUnique
#print axioms hitUnique
#print axioms strip
end Identification

namespace Identification
open Route
set_option autoImplicit false

theorem legalProbe {x j : W} (changed : j ≠ x) : ∃ w, B w (add x j) = true := by
  have p : add x j ≠ zero := by
    intro h
    have e := congrArg (add x) h
    rw [diff,Dock.emptyR] at e
    contradiction
  obtain ⟨w,q⟩ := nondeg p
  exact ⟨w,(sym _ _).trans q⟩

/-- Given the silent move, equality on one further requested profile
    is equivalent to equality of the entire action. -/
theorem silentAgreement {a b c d x j w : W}
    (one : send a b x = j) (two : send c d x = j) (changed : j ≠ x)
    (silent : B x j = false) (hit : B w (add x j) = true) :
    send a b w = send c d w ↔ ∀ z, send a b z = send c d z := by
  refine ⟨?_,fun h => h w⟩
  intro h z
  have p := (recover one changed silent hit).2.1 z
  rw [h] at p
  exact p.trans ((recover two changed silent hit).2.1 z).symm

theorem orderOnly {a b c d x j : W} (one : send a b x = j)
    (changed : j ≠ x) (silent : B x j = false) :
    (∀ z, send a b z = send c d z) ↔ ((a = c ∧ b = d) ∨ (a = d ∧ b = c)) := by
  obtain ⟨w,h⟩ := legalProbe changed
  have rec1 := recover one changed silent h
  constructor
  · intro agree
    have two := (agree x).symm.trans one
    have r := (recover two changed silent h).1
    rw [←agree w] at r
    have m := (silentClass one changed silent).2.2.2.1
    have n := (silentClass two changed silent).2.2.2.1
    have e := m.symm.trans n
    rcases rec1.1 with u|u <;> rcases r with v|v <;> rw [u] at v
    · subst c
      have k := congrArg (add a) e
      rw [diff,diff] at k
      exact .inl ⟨rfl,k⟩
    · subst d
      rw [comm c a] at e
      have k := congrArg (add a) e
      rw [diff,diff] at k
      exact .inr ⟨rfl,k⟩
    · subst c
      rw [comm a b] at e
      have k := congrArg (add b) e
      rw [diff,diff] at k
      exact .inr ⟨k,rfl⟩
    · subst d
      rw [comm a b,comm c b] at e
      have k := congrArg (add b) e
      rw [diff,diff] at k
      exact .inl ⟨k,rfl⟩
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · exact fun _ => rfl
    · exact rec1.2.2.2

#print axioms legalProbe
#print axioms silentAgreement
#print axioms orderOnly
end Identification
