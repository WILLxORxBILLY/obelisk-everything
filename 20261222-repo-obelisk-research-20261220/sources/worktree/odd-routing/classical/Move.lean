import Origin
namespace Birth
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
open Wire

-- w and a are on one field. b is on the other. Moving the vacancy is
-- a physical consequence of the two writes, without testing equality.
def exchange (k : Law) (w a b : X) : X × X :=
  let u := k.add w (F a.1 b.1)
  (u,k.add a (F u.1 b.1))

theorem transport (k : Law) (w a b : X) (live : b.1 ≠ 0) :
    (exchange k w a b).2.1 = F w.1 b.1 ∧
    ((exchange k w a b).2.1 = 0 ↔ w.1 = 0) := by
  simp only [exchange,k.showAdd]
  exact (by decide : ∀ x y z : V, z ≠ 0 →
    xor y (F (xor x (F y z)) z) = F x z ∧
      (xor y (F (xor x (F y z)) z) = 0 ↔ x = 0)) _ _ _ live

-- Third write removes the old value of w from the new w. On a vacant
-- control all three visible updates are zero. No register is inspected.
def shift (k : Law) (w a b : X) : X × X :=
  let (u,v) := exchange k w a b
  (k.add u (F v.1 b.1),v)

theorem swapLive (k : Law) (w a b : X) (live : b.1 ≠ 0) :
    ((shift k w a b).1.1,(shift k w a b).2.1) = (F a.1 b.1,F w.1 b.1) := by
  simp only [shift,exchange,k.showAdd]
  exact (by decide : ∀ x y z : V, z ≠ 0 →
    let u := xor x (F y z)
    let v := xor y (F u z)
    (xor u (F v z),v) = (F y z,F x z)) _ _ _ live

-- Exchange both same-field pairs. With one vacancy the control for the
-- pair containing it is necessarily active. The other pair stays full.
def march : List Wire := [bac,abc,bac,dac,cad,dac]
def flipped {A : Type} (x : Quad A) : Quad A := (x.2.1,x.1,x.2.2.2,x.2.2.1)
def holes (x : Quad V) := map (fun v => v == 0) x
theorem moves (k : Law) (x : Quad X) (h : zeros (view x) = 1) :
    zeros (view (run k march x)) = 1 ∧
    holes (view (run k march x)) = flipped (holes (view x)) := by
  rw [projected]
  obtain ⟨a,b,c,d⟩ := x
  exact (by decide +kernel : ∀ a b c d : V, zeros (a,b,c,d) = 1 →
    zeros (scan march (a,b,c,d)) = 1 ∧
      holes (scan march (a,b,c,d)) = flipped (holes (a,b,c,d))) _ _ _ _ h

def laps : Nat → List Wire
  | 0 => []
  | n+1 => laps n ++ march

theorem ongoing (k : Law) (s : Quad X) (h : full (view s)) (n : Nat) :
    let w := route ++ laps n
    let t := run k w s
    zeros (view t) = 1 ∧ holes (view (run k march t)) = flipped (holes (view t)) ∧
      run k (undo w) t = s := by
  have active (m : Nat) : zeros (view (run k (route ++ laps m) s)) = 1 := by
    induction m with
    | zero => simpa [laps] using (oneVacancy k s h).1
    | succ m ih =>
      have u := (moves k _ ih).1
      simpa only [laps,run,List.foldl_append] using u
  exact ⟨active n,(moves k _ (active n)).2,back _ _ _⟩
