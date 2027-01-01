import Std
namespace Fresh

-- Each list element denotes a history, so a repeated value counts repeatedly.
structure Op where
  start : Nat
  width : Nat
  mask : Nat
  value : Nat

def next (a : Op) (x j : Nat) := x ^^^ (((1 <<< j) - 1) <<< a.start)

def play : List Op → Nat → List Nat
  | [], x => [x]
  | a :: p, x => (List.range (a.width+1)).flatMap fun j =>
    let y := next a x j
    if (y &&& a.mask) = a.value then play p y else []

theorem compose (p q : List Op) (x : Nat) :
    play (p ++ q) x = (play p x).flatMap (play q) := by
  induction p generalizing x with
  | nil => simp [play]
  | cons a p ih =>
    simp only [List.cons_append, play, List.flatMap_assoc]
    congr 1
    funext j
    by_cases h : (next a x j &&& a.mask) = a.value <;> simp [h, ih]

theorem one (p q : List Op) (x y : Nat) (h : play p x = [y]) :
    play (p ++ q) x = play q y := by simp [compose, h]

theorem dead (p q : List Op) (x : Nat) (h : play p x = []) :
    play (p ++ q) x = [] := by simp [compose, h]

def rebase (k : Nat) (a : Op) : Op :=
  { a with value := a.value ^^^ (k &&& a.mask) }

theorem cancel (u v k : Nat) : (u ^^^ k = v ^^^ k) ↔ u = v := by
  constructor
  · intro h
    have a := congrArg (fun x => x ^^^ k) h
    simpa [Nat.xor_assoc] using a
  · intro h; rw [h]

theorem translate (k x : Nat) (p : List Op) :
    play (p.map (rebase k)) (x ^^^ k) = (play p x).map (fun y => y ^^^ k) := by
  induction p generalizing x with
  | nil => simp [play]
  | cons a p ih =>
    have step (j : Nat) : next (rebase k a) (x ^^^ k) j = next a x j ^^^ k := by
      unfold next
      simp only [rebase, Nat.xor_assoc]
      rw [Nat.xor_comm k]
    simp only [List.map_cons, play, List.map_flatMap, step]
    change List.flatMap _ (List.range (a.width+1)) = List.flatMap _ _
    congr 1
    funext j
    simp only [show (rebase k a).mask = a.mask by rfl, Nat.and_xor_distrib_right,
      show (rebase k a).value = a.value ^^^ (k &&& a.mask) by rfl, cancel]
    by_cases h : (next a x j &&& a.mask) = a.value <;> simp [h, ih]

def pair (i j : Nat) (x y : Bool) : Nat := (x.toNat <<< i) ^^^ (y.toNat <<< j)

set_option maxRecDepth 12000
set_option maxHeartbeats 12000000

def locate (d : Nat) (a : Op) : Op :=
  ⟨a.start+d, a.width, a.mask <<< d, a.value <<< d⟩

theorem shiftCancel (u v d : Nat) : (u <<< d = v <<< d) ↔ u = v := by
  constructor
  · intro h
    have a := congrArg (fun x => x >>> d) h
    simpa using a
  · intro h; rw [h]

theorem place (d x : Nat) (p : List Op) :
    play (p.map (locate d)) (x <<< d) = (play p x).map (fun y => y <<< d) := by
  induction p generalizing x with
  | nil => simp [play]
  | cons a p ih =>
    have step (j : Nat) : next (locate d a) (x <<< d) j = next a x j <<< d := by
      simp only [next, locate, Nat.shiftLeft_xor_distrib, Nat.shiftLeft_add]
    simp only [List.map_cons, play, List.map_flatMap, step]
    change List.flatMap _ (List.range (a.width+1)) = List.flatMap _ _
    congr 1
    funext j
    simp only [show (locate d a).mask = (a.mask <<< d) by rfl,
      show (locate d a).value = (a.value <<< d) by rfl, ← Nat.shiftLeft_and_distrib, shiftCancel]
    by_cases h : (next a x j &&& a.mask) = a.value <;> simp [h, ih]

theorem spectator (z x : Nat) (p : List Op) (outside : ∀ a ∈ p, z &&& a.mask = 0) :
    play p (x ^^^ z) = (play p x).map (fun y => y ^^^ z) := by
  have base : p.map (rebase z) = p := by
    refine Eq.trans (List.map_congr_left (g := id) (f := rebase z) (l := p) ?_) ?_
    · intro a h; simp [rebase, outside a h]
    · simp
  have h := translate z x p
  rw [base] at h
  exact h

theorem insertPulse (p : List Op) (x y z d k : Nat)
    (done : play p x = [y])
    (hidden : ∀ a ∈ p.map (locate d), z &&& a.mask = 0) :
    play ((p.map (locate d)).map (rebase k)) (((x <<< d) ^^^ z) ^^^ k) =
      [((y <<< d) ^^^ z) ^^^ k] := by
  rw [translate, spectator _ _ _ hidden, place, done]
  rfl

#print axioms shiftCancel
#print axioms place
#print axioms spectator
#print axioms insertPulse

def slide : List Op :=
  [⟨2, 4, 20, 4⟩,
   ⟨2, 4, 40, 40⟩,
   ⟨2, 4, 52, 48⟩]

theorem slide_exact : ∀ x y : Bool,
    play slide (pair 1 4 x y) = [pair 1 3 x y ^^^ 56] := by decide +kernel
#print axioms slide_exact

def slideBack : List Op :=
  [⟨2, 4, 40, 40⟩,
   ⟨2, 4, 20, 4⟩,
   ⟨2, 4, 45, 0⟩]

theorem slideBack_exact : ∀ x y : Bool,
    play slideBack (pair 1 3 x y ^^^ 56) = [pair 1 4 x y] := by decide +kernel
#print axioms slideBack_exact

def dock : List Op :=
  [⟨2, 4, 8, 0⟩,
   ⟨0, 4, 12, 0⟩,
   ⟨3, 2, 0, 0⟩,
   ⟨0, 4, 57, 17⟩]

theorem dock_exact : ∀ x y : Bool,
    play dock (pair 1 3 x y) = [pair 1 2 x y ^^^ 23] := by decide +kernel
#print axioms dock_exact

def dockBack : List Op :=
  [⟨0, 4, 0, 0⟩,
   ⟨3, 2, 12, 0⟩,
   ⟨0, 4, 8, 0⟩,
   ⟨2, 4, 53, 0⟩]

theorem dockBack_exact : ∀ x y : Bool,
    play dockBack (pair 1 2 x y ^^^ 23) = [pair 1 3 x y] := by decide +kernel
#print axioms dockBack_exact

def cx : List Op :=
  [⟨3, 2, 0, 0⟩,
   ⟨0, 4, 2, 2⟩,
   ⟨0, 2, 9, 1⟩,
   ⟨0, 4, 3, 2⟩,
   ⟨0, 4, 8, 8⟩,
   ⟨1, 4, 2, 0⟩,
   ⟨0, 4, 25, 25⟩]

theorem cx_exact : ∀ x y : Bool,
    play cx (pair 1 2 x y) = [pair 1 2 x (xor x y) ^^^ 25] := by decide +kernel
#print axioms cx_exact

def cxBack : List Op :=
  [⟨0, 4, 2, 0⟩,
   ⟨1, 4, 8, 8⟩,
   ⟨0, 4, 3, 2⟩,
   ⟨0, 4, 9, 1⟩,
   ⟨0, 2, 2, 2⟩,
   ⟨0, 4, 0, 0⟩,
   ⟨3, 2, 25, 0⟩]

theorem cxBack_exact : ∀ x y : Bool,
    play cxBack (pair 1 2 x (xor x y) ^^^ 25) = [pair 1 2 x y] := by decide +kernel
#print axioms cxBack_exact

def jointRight : List Op :=
  [⟨3, 4, 40, 8⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 104, 96⟩,
   ⟨3, 4, 16, 16⟩,
   ⟨1, 4, 24, 16⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 114, 82⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 4, 0⟩,
   ⟨1, 2, 18, 16⟩,
   ⟨1, 4, 6, 2⟩,
   ⟨1, 4, 16, 0⟩,
   ⟨2, 4, 4, 4⟩,
   ⟨1, 4, 50, 32⟩,
   ⟨1, 4, 0, 0⟩,
   ⟨4, 2, 24, 0⟩,
   ⟨1, 4, 16, 0⟩,
   ⟨3, 4, 106, 66⟩,
   ⟨3, 4, 80, 64⟩,
   ⟨3, 4, 40, 40⟩,
   ⟨3, 4, 90, 18⟩]

theorem jointRight_exact : ∀ x y : Bool,
    play jointRight (pair 2 5 x y) = [pair 2 5 x (xor x y) ^^^ 50] := by decide +kernel
#print axioms jointRight_exact

def jointLeft : List Op :=
  [⟨3, 4, 40, 8⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 104, 96⟩,
   ⟨3, 4, 16, 16⟩,
   ⟨1, 4, 24, 16⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 114, 82⟩,
   ⟨0, 2, 0, 0⟩,
   ⟨1, 4, 8, 8⟩,
   ⟨3, 2, 18, 2⟩,
   ⟨1, 4, 24, 8⟩,
   ⟨1, 4, 2, 0⟩,
   ⟨0, 4, 8, 0⟩,
   ⟨1, 4, 19, 17⟩,
   ⟨1, 4, 0, 0⟩,
   ⟨4, 2, 24, 16⟩,
   ⟨1, 4, 16, 16⟩,
   ⟨3, 4, 106, 98⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 40, 8⟩,
   ⟨3, 4, 90, 2⟩]

theorem jointLeft_exact : ∀ x y : Bool,
    play jointLeft (pair 2 5 x y) = [pair 2 5 (xor x y) y ^^^ 7] := by decide +kernel
#print axioms jointLeft_exact

def jointSwap : List Op :=
  [⟨3, 4, 40, 8⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 104, 96⟩,
   ⟨3, 4, 16, 16⟩,
   ⟨1, 4, 24, 16⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 114, 82⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 4, 0⟩,
   ⟨1, 2, 18, 16⟩,
   ⟨1, 4, 6, 2⟩,
   ⟨1, 4, 16, 0⟩,
   ⟨2, 4, 4, 4⟩,
   ⟨1, 4, 50, 32⟩,
   ⟨0, 2, 0, 0⟩,
   ⟨1, 4, 8, 8⟩,
   ⟨3, 2, 18, 16⟩,
   ⟨1, 4, 24, 24⟩,
   ⟨1, 4, 2, 2⟩,
   ⟨0, 4, 8, 0⟩,
   ⟨1, 4, 19, 3⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 4, 4⟩,
   ⟨1, 2, 18, 0⟩,
   ⟨1, 4, 6, 6⟩,
   ⟨1, 4, 16, 16⟩,
   ⟨2, 4, 4, 0⟩,
   ⟨1, 4, 50, 16⟩,
   ⟨1, 4, 0, 0⟩,
   ⟨4, 2, 24, 16⟩,
   ⟨1, 4, 16, 16⟩,
   ⟨3, 4, 106, 98⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 40, 8⟩,
   ⟨3, 4, 90, 2⟩]

theorem jointSwap_exact : ∀ x y : Bool,
    play jointSwap (pair 2 5 x y) = [pair 2 5 y x ^^^ 7] := by decide +kernel
#print axioms jointSwap_exact

def jointOrder : List Op :=
  [⟨3, 4, 40, 8⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 104, 96⟩,
   ⟨3, 4, 16, 16⟩,
   ⟨1, 4, 24, 16⟩,
   ⟨4, 2, 0, 0⟩,
   ⟨1, 4, 114, 82⟩,
   ⟨2, 2, 12, 12⟩]

theorem jointOrder_exact : ∀ x y : Bool,
    play jointOrder (pair 2 5 x y) = (if (!x && y) then [] else [94]) := by decide +kernel
#print axioms jointOrder_exact

def strictRight : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨5, 4, 160, 160⟩,
   ⟨5, 4, 320, 64⟩,
   ⟨5, 4, 416, 0⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨3, 4, 96, 64⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨3, 4, 456, 200⟩,
   ⟨6, 4, 256, 0⟩,
   ⟨3, 4, 16, 16⟩,
   ⟨1, 4, 76, 68⟩,
   ⟨3, 4, 24, 24⟩,
   ⟨3, 4, 64, 0⟩,
   ⟨4, 4, 16, 0⟩,
   ⟨3, 4, 200, 0⟩,
   ⟨3, 4, 32, 32⟩,
   ⟨4, 4, 96, 0⟩,
   ⟨3, 4, 64, 0⟩,
   ⟨5, 4, 424, 136⟩,
   ⟨5, 4, 320, 0⟩,
   ⟨5, 4, 160, 32⟩,
   ⟨5, 4, 360, 328⟩,
   ⟨6, 4, 640, 512⟩,
   ⟨6, 4, 320, 0⟩,
   ⟨6, 4, 704, 192⟩]

theorem strictRight_exact : ∀ x y : Bool,
    play strictRight (pair 4 8 x y) = [pair 4 8 x (xor x y) ^^^ 206] := by decide +kernel
#print axioms strictRight_exact

def strictLeft : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨5, 4, 160, 160⟩,
   ⟨5, 4, 320, 64⟩,
   ⟨5, 4, 416, 0⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨3, 4, 96, 64⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨3, 4, 456, 200⟩,
   ⟨0, 4, 2, 2⟩,
   ⟨3, 4, 32, 0⟩,
   ⟨5, 4, 200, 136⟩,
   ⟨3, 4, 96, 0⟩,
   ⟨3, 4, 8, 0⟩,
   ⟨2, 4, 32, 32⟩,
   ⟨3, 4, 76, 68⟩,
   ⟨3, 4, 32, 32⟩,
   ⟨4, 4, 96, 64⟩,
   ⟨3, 4, 64, 64⟩,
   ⟨5, 4, 424, 8⟩,
   ⟨5, 4, 320, 64⟩,
   ⟨5, 4, 160, 160⟩,
   ⟨5, 4, 360, 264⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 320, 64⟩,
   ⟨6, 4, 704, 0⟩]

theorem strictLeft_exact : ∀ x y : Bool,
    play strictLeft (pair 4 8 x y) = [pair 4 8 (xor x y) y ^^^ 31] := by decide +kernel
#print axioms strictLeft_exact

def strictSwap : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨5, 4, 160, 160⟩,
   ⟨5, 4, 320, 64⟩,
   ⟨5, 4, 416, 0⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨3, 4, 96, 64⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨3, 4, 456, 200⟩,
   ⟨6, 4, 256, 0⟩,
   ⟨3, 4, 16, 16⟩,
   ⟨1, 4, 76, 68⟩,
   ⟨3, 4, 24, 24⟩,
   ⟨3, 4, 64, 0⟩,
   ⟨4, 4, 16, 0⟩,
   ⟨3, 4, 200, 0⟩,
   ⟨0, 4, 2, 0⟩,
   ⟨3, 4, 32, 0⟩,
   ⟨5, 4, 200, 64⟩,
   ⟨3, 4, 96, 64⟩,
   ⟨3, 4, 8, 8⟩,
   ⟨2, 4, 32, 32⟩,
   ⟨3, 4, 76, 8⟩,
   ⟨6, 4, 256, 0⟩,
   ⟨3, 4, 16, 0⟩,
   ⟨1, 4, 76, 4⟩,
   ⟨3, 4, 24, 8⟩,
   ⟨3, 4, 64, 64⟩,
   ⟨4, 4, 16, 16⟩,
   ⟨3, 4, 200, 192⟩,
   ⟨3, 4, 32, 32⟩,
   ⟨4, 4, 96, 64⟩,
   ⟨3, 4, 64, 64⟩,
   ⟨5, 4, 424, 8⟩,
   ⟨5, 4, 320, 64⟩,
   ⟨5, 4, 160, 160⟩,
   ⟨5, 4, 360, 264⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 320, 64⟩,
   ⟨6, 4, 704, 0⟩]

theorem strictSwap_exact : ∀ x y : Bool,
    play strictSwap (pair 4 8 x y) = [pair 4 8 y x ^^^ 31] := by decide +kernel
#print axioms strictSwap_exact

def strictOrder : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨5, 4, 160, 160⟩,
   ⟨5, 4, 320, 64⟩,
   ⟨5, 4, 416, 0⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨3, 4, 96, 64⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨3, 4, 456, 200⟩,
   ⟨4, 4, 112, 64⟩]

theorem strictOrder_exact : ∀ x y : Bool,
    play strictOrder (pair 4 8 x y) = (if (!x && y) then [] else [712]) := by decide +kernel
#print axioms strictOrder_exact

def compactRight : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨6, 4, 128, 128⟩,
   ⟨4, 4, 192, 128⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨4, 4, 912, 656⟩,
   ⟨7, 4, 512, 512⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨2, 4, 152, 136⟩,
   ⟨4, 4, 48, 48⟩,
   ⟨4, 4, 128, 0⟩,
   ⟨5, 4, 32, 0⟩,
   ⟨4, 4, 400, 256⟩,
   ⟨4, 4, 64, 64⟩,
   ⟨5, 4, 192, 0⟩,
   ⟨4, 4, 128, 0⟩,
   ⟨6, 4, 848, 528⟩,
   ⟨6, 4, 640, 512⟩,
   ⟨6, 4, 320, 320⟩,
   ⟨6, 4, 720, 144⟩]

theorem compactRight_exact : ∀ x y : Bool,
    play compactRight (pair 5 8 x y) = [pair 5 8 x (xor x y) ^^^ 412] := by decide +kernel
#print axioms compactRight_exact

def compactLeft : List Op :=
  [⟨4, 4, 160, 32⟩,
   ⟨4, 4, 80, 80⟩,
   ⟨4, 4, 176, 128⟩,
   ⟨4, 4, 64, 64⟩,
   ⟨6, 4, 192, 128⟩,
   ⟨5, 4, 128, 128⟩,
   ⟨6, 4, 624, 560⟩,
   ⟨3, 4, 16, 0⟩,
   ⟨6, 4, 256, 256⟩,
   ⟨8, 4, 1600, 0⟩,
   ⟨6, 4, 768, 256⟩,
   ⟨6, 4, 64, 64⟩,
   ⟨5, 4, 256, 0⟩,
   ⟨6, 4, 608, 576⟩,
   ⟨6, 4, 128, 0⟩,
   ⟨5, 4, 192, 64⟩,
   ⟨6, 4, 64, 0⟩,
   ⟨4, 4, 688, 48⟩,
   ⟨4, 4, 80, 0⟩,
   ⟨4, 4, 160, 128⟩,
   ⟨4, 4, 720, 208⟩]

theorem compactLeft_exact : ∀ x y : Bool,
    play compactLeft (pair 5 8 x y) = [pair 5 8 (xor x y) y ^^^ 248] := by decide +kernel
#print axioms compactLeft_exact

def compactSwap : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨6, 4, 128, 128⟩,
   ⟨4, 4, 192, 128⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨4, 4, 912, 656⟩,
   ⟨7, 4, 512, 512⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨2, 4, 152, 136⟩,
   ⟨4, 4, 48, 48⟩,
   ⟨4, 4, 128, 0⟩,
   ⟨5, 4, 32, 0⟩,
   ⟨4, 4, 400, 256⟩,
   ⟨1, 4, 4, 0⟩,
   ⟨4, 4, 64, 0⟩,
   ⟨6, 4, 400, 384⟩,
   ⟨4, 4, 192, 128⟩,
   ⟨4, 4, 16, 16⟩,
   ⟨3, 4, 64, 64⟩,
   ⟨4, 4, 152, 16⟩,
   ⟨7, 4, 512, 512⟩,
   ⟨4, 4, 32, 0⟩,
   ⟨2, 4, 152, 8⟩,
   ⟨4, 4, 48, 16⟩,
   ⟨4, 4, 128, 128⟩,
   ⟨5, 4, 32, 32⟩,
   ⟨4, 4, 400, 128⟩,
   ⟨4, 4, 64, 64⟩,
   ⟨5, 4, 192, 128⟩,
   ⟨4, 4, 128, 128⟩,
   ⟨6, 4, 848, 784⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 320, 64⟩,
   ⟨6, 4, 720, 16⟩]

theorem compactSwap_exact : ∀ x y : Bool,
    play compactSwap (pair 5 8 x y) = [pair 5 8 y x ^^^ 62] := by decide +kernel
#print axioms compactSwap_exact

def compactOrder : List Op :=
  [⟨6, 4, 320, 64⟩,
   ⟨6, 4, 640, 640⟩,
   ⟨6, 4, 832, 768⟩,
   ⟨6, 4, 128, 128⟩,
   ⟨4, 4, 192, 128⟩,
   ⟨5, 4, 64, 64⟩,
   ⟨4, 4, 912, 656⟩,
   ⟨5, 4, 224, 128⟩]

theorem compactOrder_exact : ∀ x y : Bool,
    play compactOrder (pair 5 8 x y) = (if (!x && y) then [] else [656]) := by decide +kernel
#print axioms compactOrder_exact

def compactInner : List Op :=
  [⟨3, 4, 40, 8⟩,
   ⟨3, 4, 80, 80⟩,
   ⟨3, 4, 104, 96⟩,
   ⟨9, 4, 2560, 512⟩,
   ⟨9, 4, 5120, 5120⟩,
   ⟨9, 4, 6656, 6144⟩,
   ⟨9, 4, 1024, 1024⟩,
   ⟨7, 4, 1536, 1024⟩,
   ⟨8, 4, 512, 512⟩,
   ⟨7, 4, 7296, 5248⟩,
   ⟨10, 4, 4096, 4096⟩,
   ⟨7, 4, 256, 256⟩,
   ⟨5, 4, 1216, 1024⟩,
   ⟨7, 4, 384, 384⟩,
   ⟨7, 4, 1024, 0⟩,
   ⟨8, 4, 256, 0⟩,
   ⟨7, 4, 3200, 2048⟩,
   ⟨4, 4, 32, 32⟩,
   ⟨7, 4, 512, 0⟩,
   ⟨9, 4, 3200, 3072⟩,
   ⟨7, 4, 1536, 1024⟩,
   ⟨7, 4, 128, 128⟩,
   ⟨6, 4, 512, 512⟩,
   ⟨7, 4, 1216, 192⟩,
   ⟨10, 4, 4096, 4096⟩,
   ⟨7, 4, 256, 0⟩,
   ⟨5, 4, 1216, 0⟩,
   ⟨7, 4, 384, 128⟩,
   ⟨7, 4, 1024, 1024⟩,
   ⟨8, 4, 256, 256⟩,
   ⟨7, 4, 3200, 1024⟩,
   ⟨7, 4, 512, 512⟩,
   ⟨8, 4, 1536, 1024⟩,
   ⟨7, 4, 1024, 1024⟩,
   ⟨9, 4, 6784, 6272⟩,
   ⟨9, 4, 5120, 5120⟩,
   ⟨9, 4, 2560, 512⟩,
   ⟨9, 4, 5760, 128⟩,
   ⟨3, 4, 80, 0⟩,
   ⟨3, 4, 40, 40⟩,
   ⟨3, 4, 88, 80⟩]

theorem compactInner_exact : ∀ x y q r : Bool,
    play compactInner (pair 8 11 x y ^^^ pair 5 14 q r) = [pair 8 11 y x ^^^ pair 5 14 q r ^^^ 496] := by decide +kernel
#print axioms compactInner_exact

-- A fresh binary input and its separately charged destructive clear.
theorem freeBit : play [⟨0, 2, 2, 0⟩] 0 = [0,1] := by decide +kernel

theorem clearBit : ∀ x : Bool, play [⟨0, 2, 3, 0⟩] x.toNat = [0] := by decide +kernel

def passes (a b : Bool) : Nat := (play jointOrder (pair 2 5 a b)).length

def meetCount (a b c : Bool) : Nat :=
  passes a c * passes b c * passes (!(xor a c)) (xor b c)

theorem uniqueAnd (a b c : Bool) :
    meetCount a b c = if c = (a && b) then 1 else 0 := by
  simp only [meetCount, passes, jointOrder_exact]
  cases a <;> cases b <;> cases c <;> decide

-- A preceding multiplicity and any continuation on the generated value.
theorem extension (n : Nat) (a b : Bool) (future : Bool → Nat) :
    n * meetCount a b false * future false + n * meetCount a b true * future true =
      n * future (a && b) := by
  simp only [uniqueAnd]
  cases a <;> cases b <;> simp

theorem free4 : play [⟨0, 4, 2, 0⟩] 0 = [0,1] := by decide +kernel

theorem clear4 : ∀ x : Bool, play [⟨0, 4, 3, 0⟩] x.toNat = [0] := by decide +kernel

#print axioms free4
#print axioms clear4
#print axioms freeBit
#print axioms clearBit
#print axioms uniqueAnd
#print axioms extension


#print axioms compose
#print axioms one
#print axioms dead
#print axioms cancel
#print axioms translate
end Fresh
