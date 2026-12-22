import Cost
/-! A choice of seven fixed activity probes on the existing five-site interface.
Only the last one reads from the reporting site. The lower bound on the
number of such probes is a separate counting proof in the study. -/
namespace OneReport
open Retained Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}

def w0 : Word := [⟨some 2,none,some 0,by decide,by decide⟩,
  ⟨some 3,none,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩]
def b0 (a x y z : V) : Bool :=
  let r0 := (x : V) ^^^ F y a
  let r1 := (r0 : V) ^^^ F z a
  let r2 := (0 : V) ^^^ F r1 a
  flag r2
theorem eval0 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w0 =
      b0 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w0,execute,gate,sent,q,b0]

def w1 : Word := [⟨some 2,none,some 0,by decide,by decide⟩,
  ⟨some 3,none,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩]
def b1 (a x y z : V) : Bool :=
  let r0 := (x : V) ^^^ F y a
  let r1 := (r0 : V) ^^^ F z a
  let r2 := (0 : V) ^^^ F r1 a
  let r3 := (r2 : V) ^^^ F z a
  flag r3
theorem eval1 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w1 =
      b1 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w1,execute,gate,sent,q,b1]

def w2 : Word := [⟨some 0,none,some 3,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 3,none,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩]
def b2 (a x _y z : V) : Bool :=
  let r0 := (z : V) ^^^ F x a
  let r1 := (0 : V) ^^^ F x a
  let r2 := (x : V) ^^^ F r0 a
  let r3 := (r1 : V) ^^^ F r2 a
  let r4 := (r3 : V) ^^^ F r0 a
  flag r4
theorem eval2 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w2 =
      b2 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w2,execute,gate,sent,q,b2]

def w3 : Word := [⟨some 0,none,some 2,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 2,none,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩]
def b3 (a x y _z : V) : Bool :=
  let r0 := (y : V) ^^^ F x a
  let r1 := (0 : V) ^^^ F x a
  let r2 := (x : V) ^^^ F r0 a
  let r3 := (r1 : V) ^^^ F r2 a
  let r4 := (r3 : V) ^^^ F r0 a
  flag r4
theorem eval3 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w3 =
      b3 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w3,execute,gate,sent,q,b3]

def w4 : Word := [⟨some 0,none,some 2,by decide,by decide⟩,
  ⟨some 2,none,some 3,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩]
def b4 (a x y z : V) : Bool :=
  let r0 := (y : V) ^^^ F x a
  let r1 := (z : V) ^^^ F r0 a
  let r2 := (0 : V) ^^^ F r0 a
  let r3 := (r2 : V) ^^^ F r1 a
  flag r3
theorem eval4 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w4 =
      b4 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w4,execute,gate,sent,q,b4]

def w5 : Word := [⟨some 0,none,some 2,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 2,none,some 3,by decide,by decide⟩,
  ⟨some 3,none,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩]
def b5 (a x y z : V) : Bool :=
  let r0 := (y : V) ^^^ F x a
  let r1 := (0 : V) ^^^ F x a
  let r2 := (z : V) ^^^ F r0 a
  let r3 := (x : V) ^^^ F r2 a
  let r4 := (r1 : V) ^^^ F r3 a
  let r5 := (r4 : V) ^^^ F r2 a
  flag r5
theorem eval5 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w5 =
      b5 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w5,execute,gate,sent,q,b5]

def w6 : Word := [⟨some 3,none,some 1,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 0,none,some 2,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 3,some 1,some 0,by decide,by decide⟩,
  ⟨some 2,some 1,some 3,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 3,some 1,some 2,by decide,by decide⟩,
  ⟨some 0,some 1,some 3,by decide,by decide⟩,
  ⟨some 3,none,some 2,by decide,by decide⟩,
  ⟨some 2,some 1,some 0,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩]
def b6 (a x y z : V) : Bool :=
  let r0 := (0 : V) ^^^ F z a
  let r1 := (r0 : V) ^^^ F y a
  let r2 := (r1 : V) ^^^ F x a
  let r3 := (y : V) ^^^ F x a
  let r4 := (r2 : V) ^^^ F r3 a
  let r5 := (x : V) ^^^ F z r4
  let r6 := (z : V) ^^^ F r3 r4
  let r7 := (r4 : V) ^^^ F r3 a
  let r8 := (r3 : V) ^^^ F r6 r7
  let r9 := (r6 : V) ^^^ F r5 r7
  let r10 := (r8 : V) ^^^ F r9 a
  let r11 := (r5 : V) ^^^ F r10 r7
  let r12 := (r7 : V) ^^^ F r10 a
  let r13 := (r12 : V) ^^^ F r11 a
  flag r13
theorem eval6 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b w6 =
      b6 (Retained.view m b none) (Retained.view m b (some 0)) (Retained.view m b (some 2)) (Retained.view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,Retained.view,w6,execute,gate,sent,q,b6]

def decode : (B3 × B3) × Bool → Nine
  | (((false,false,false),(false,false,false)),false) => ((false,false,false),(false,false,false),(false,false,false))
  | (((false,false,false),(false,false,false)),true) => ((false,false,false),(true,true,false),(false,true,true))
  | (((false,false,true),(false,false,false)),true) => ((true,true,false),(true,true,false),(true,true,true))
  | (((false,true,false),(false,true,false)),false) => ((false,false,false),(false,true,true),(true,true,false))
  | (((false,true,false),(false,true,false)),true) => ((false,false,false),(true,false,true),(true,false,true))
  | (((false,true,false),(true,true,false)),false) => ((true,false,true),(true,true,true),(true,false,true))
  | (((false,true,false),(true,true,false)),true) => ((true,false,true),(true,false,true),(true,true,true))
  | (((false,true,true),(false,true,false)),true) => ((true,true,false),(true,true,true),(false,true,true))
  | (((false,true,true),(true,true,false)),false) => ((false,true,true),(true,true,true),(true,true,true))
  | (((false,true,true),(true,true,false)),true) => ((false,true,true),(false,true,true),(true,true,false))
  | (((true,false,false),(false,true,false)),false) => ((false,false,false),(false,false,true),(false,true,true))
  | (((true,false,false),(false,true,false)),true) => ((false,false,false),(true,true,true),(false,false,false))
  | (((true,false,false),(false,true,true)),false) => ((true,true,true),(true,true,true),(false,true,true))
  | (((true,false,false),(false,true,true)),true) => ((true,true,true),(true,true,true),(false,false,false))
  | (((true,false,true),(false,true,false)),true) => ((true,true,false),(true,true,true),(true,true,true))
  | (((true,false,true),(false,true,true)),false) => ((false,false,true),(false,true,true),(true,true,true))
  | (((true,false,true),(false,true,true)),true) => ((false,false,true),(true,false,true),(true,true,true))
  | (((true,true,false),(false,false,false)),false) => ((false,false,false),(true,false,false),(true,true,false))
  | (((true,true,false),(false,false,false)),true) => ((false,false,false),(false,true,false),(true,false,true))
  | (((true,true,false),(false,true,true)),false) => ((true,true,true),(true,true,true),(true,true,false))
  | (((true,true,false),(false,true,true)),true) => ((true,true,true),(true,true,true),(true,false,true))
  | (((true,true,false),(true,false,true)),false) => ((false,true,false),(false,true,true),(true,true,true))
  | (((true,true,false),(true,false,true)),true) => ((false,true,false),(true,true,true),(true,false,true))
  | (((true,true,false),(true,true,false)),false) => ((true,false,true),(true,true,true),(true,true,true))
  | (((true,true,false),(true,true,false)),true) => ((true,false,true),(true,false,true),(true,false,true))
  | (((true,true,false),(true,true,true)),false) => ((false,true,false),(true,true,false),(true,true,true))
  | (((true,true,false),(true,true,true)),true) => ((false,true,false),(false,true,false),(true,false,true))
  | (((true,true,true),(false,false,false)),true) => ((true,true,false),(true,true,false),(false,true,true))
  | (((true,true,true),(false,true,true)),false) => ((false,false,true),(false,false,true),(false,true,true))
  | (((true,true,true),(false,true,true)),true) => ((false,false,true),(true,true,true),(false,true,true))
  | (((true,true,true),(true,false,true)),false) => ((true,false,false),(true,true,true),(true,true,false))
  | (((true,true,true),(true,false,true)),true) => ((true,false,false),(true,false,true),(true,true,true))
  | (((true,true,true),(true,true,false)),false) => ((false,true,true),(true,true,true),(true,true,false))
  | (((true,true,true),(true,true,false)),true) => ((false,true,true),(false,true,true),(true,true,true))
  | (((true,true,true),(true,true,true)),false) => ((true,false,false),(true,false,false),(true,true,false))
  | (((true,true,true),(true,true,true)),true) => ((true,false,false),(true,true,false),(true,true,true))
  | _ => ((false,false,false),(false,false,false),(false,false,false))

def seven (a x y z : V) : (B3 × B3) × Bool :=
  (((b0 a x y z,b1 a x y z,b2 a x y z),(b3 a x y z,b4 a x y z,b5 a x y z)),b6 a x y z)
theorem ok : ∀ a x y z : V, a ≠ 0 → decode (seven a x y z) = relations a x y z := by
  set_option maxHeartbeats 28000000 in decide +kernel
def report (m : Device X) (b : Board X) : (B3 × B3) × Bool :=
  (((blink m b w0,blink m b w1,blink m b w2),(blink m b w3,blink m b w4,blink m b w5)),blink m b w6)
theorem reads (m : Device X) (b : Board X) (e : ready m b) :
    decode (report m b) = aim m b := by
  unfold report
  rw [eval0 m b e,eval1 m b e,eval2 m b e,eval3 m b e,eval4 m b e,eval5 m b e,eval6 m b e]
  exact ok _ _ _ _ e.1
theorem recovery (m : Device X) :
    Decode (fun b : {z // ready m z} => report m b.val) (fun b => aim m b.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  exact (reads m _ i.property).symm.trans ((congrArg decode e).trans (reads m _ j.property))
def words := [w0,w1,w2,w3,w4,w5,w6]
def safe (w : Wire I) := mixed w && w.d != none
theorem shape :
    words.map pinned = [true,true,true,true,true,true,false] ∧
    words.map List.length = [3,4,5,5,4,6,14] ∧
    words.all (fun p => (p ++ Participation.reverse p).all safe) = true :=
  ⟨rfl,rfl,rfl⟩
theorem restoration (m : Device X) (h : Four m.step) (b : Board X) (w : Word) :
    execute m (execute m b w) (Participation.reverse w) = b := clean m h b w
#print axioms recovery
#print axioms shape
#print axioms restoration
end OneReport
