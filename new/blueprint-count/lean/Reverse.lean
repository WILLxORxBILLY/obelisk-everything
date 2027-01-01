import Residual

/-!
Use initial colours throughout a predecessor computation. With k slots
remaining, the reverse-time comparison of an actor having j copies left
is its initial bit toggled k-j times. The actor's own allowed last payment
therefore leaves this comparison fixed, and flips every other comparison.
-/
namespace Residual27

def oddBit (k : Nat) := decide (k % 2 = 1)
def face (k : Nat) (a : Slot) : Slot :=
  (a.1, a.2 ^^ oddBit k ^^ oddBit a.1)

theorem guardEquation (k : Nat) (a : Slot) (h : a.1 ≤ k) :
    (face k a).2 = (a.2 ^^ oddBit (k - a.1)) := by
  simp only [face, Bool.xor_assoc]
  have e : (oddBit k ^^ oddBit a.1) = oddBit (k - a.1) := by
    by_cases x : k%2 = 1 <;> by_cases y : a.1%2 = 1 <;> simp [oddBit,x,y] <;> omega
  rw [e]

theorem faceInv (k : Nat) (a : Slot) : face k (face k a) = a := by
  rcases a with ⟨q,p⟩
  simp only [face]
  cases p <;> cases oddBit k <;> cases oddBit q <;> rfl

theorem nextOdd (k : Nat) : oddBit (k+1) = !oddBit k := by
  by_cases x : k%2 = 1 <;> simp [oddBit,x] <;> omega

theorem facePaid (k : Nat) (a : Slot) (h : active a = true) :
    paid (face (k+1) a) = face k (paid a) := by
  rcases a with ⟨q,p⟩
  cases q with
  | zero => contradiction
  | succ q =>
    simp only [face, paid, nextOdd, Nat.add_sub_cancel]
    cases p <;> cases oddBit k <;> cases oddBit q <;> rfl

theorem faceOther (k : Nat) (a : Slot) :
    toggle (face (k+1) a) = face k a := by
  simp only [face, toggle, nextOdd]
  cases a.2 <;> cases oddBit k <;> cases oddBit a.1 <;> rfl

theorem eraseMapPerm (f : Slot → Slot) (s : Panel) (a : Slot) (h : a ∈ s) :
    ((s.map f).erase (f a)).Perm ((s.erase a).map f) := by
  have p := (List.perm_cons_erase h).map f
  exact ((List.perm_cons_erase (List.mem_map_of_mem h)).symm.trans p).cons_inv

def predPanel (s : Panel) (a : Slot) :=
  clean [paid a] ++ s.erase a

theorem faceChild (k : Nat) (s : Panel) (a : Slot) (h : a ∈ s) :
    (child (s.map (face (k+1))) (face (k+1) a)).Perm
      ((predPanel s a).map (face k)) := by
  unfold child predPanel
  rw [List.map_append]
  apply List.Perm.append
  · cases b : active a with
    | true =>
      rw [facePaid k a b]
      change (clean ([paid a].map (face k))).Perm _
      rw [clean, List.filter_map]
      exact List.Perm.refl _
    | false =>
      simp [active] at b
      simp [clean, active, paid, face, b]
  · apply List.Perm.trans ((eraseMapPerm (face (k+1)) s a h).map toggle)
    rw [List.map_map]
    have e : toggle ∘ face (k+1) = face k := funext (faceOther k)
    rw [e]

theorem mapSum (s : Panel) (g f) :
    S (s.map g) f = S s (fun a => f (g a)) := by
  induction s <;> simp_all [S]

def grouped : Nat → Panel → Nat
  | 0, s => if s = [] then 1 else 0
  | k+1, s => S (support s) (fun a =>
      s.count a * if (face (k+1) a).2 then grouped k (sort (predPanel s a)) else 0)

theorem reversePaths (n : Nat) (s : Panel) :
    grouped n s = paths n (s.map (face n)) := by
  induction n generalizing s with
  | zero => simp [grouped, paths]
  | succ n ih =>
    rw [grouped, paths, groupBy _ _ _ (nodupSupport s) (fun a => (memSupport s a).mpr), mapSum]
    apply ext
    intro a h
    rw [branch, ih, pathsPerm n ((sortPerm (predPanel s a)).map (face n)),
      pathsPerm n (faceChild n s a h)]

theorem cleanFace (n : Nat) (s : Panel) :
    clean (s.map (face n)) = (clean s).map (face n) := by
  rw [clean, List.filter_map]
  rfl

theorem reverseTotal (n : Nat) (s : Panel) :
    grouped n (key s) = named n (s.map (face n)) := by
  rw [reversePaths, namedPaths, cleanFace]
  exact pathsPerm _ ((sortPerm _).map (face n))

/- Remaining proof: the reversed panel counts the original labelled paths.
   Interchange the first and last paid positions. Separate the same actor
   and two different occurrences, even if their descriptors agree. -/

def front (s : Panel) (a : Slot) := paid a :: (s.erase a).map toggle
def back (s : Panel) (a : Slot) := paid a :: s.erase a
def yes (a : Slot) := active a && a.2
def lastYes (k : Nat) (a : Slot) := active a && (face k a).2

def fromLeft (v : Panel → Nat) (s : Panel) :=
  S s (fun a => if yes a then v (front s a) else 0)
def fromRight (k : Nat) (v : Panel → Nat) (s : Panel) :=
  S s (fun a => if lastYes k a then v (back s a) else 0)

theorem cleanSum (s : Panel) (f : Slot → Nat) :
    S (clean s) f = S s (fun a => if active a then f a else 0) := by
  unfold clean
  induction s with
  | nil => rfl
  | cons a s ih => cases h : active a <;> simp [h, S, ih]

theorem stepLeft (n : Nat) (s : Panel) :
    named (n+1) s = fromLeft (named n) s := by
  rw [namedPaths, paths, cleanSum, fromLeft]
  apply ext
  intro a mem
  cases h : active a with
  | false => simp [h, yes]
  | true =>
    have q : (clean s).Perm (clean (a :: s.erase a)) :=
      (List.perm_cons_erase mem).filter active
    have e : clean (a :: s.erase a) = a :: clean (s.erase a) := by simp [clean, h]
    rw [e] at q
    have t : ((clean s).erase a).Perm (clean (s.erase a)) := by
      simpa using q.erase a
    have p : (child (clean s) a).Perm (clean (front s a)) := by
      change (child (clean s) a).Perm (clean ([paid a] ++ (s.erase a).map toggle))
      rw [cleanAppend, cleanToggle]
      exact List.Perm.append (List.Perm.refl _) (t.map toggle)
    simp only [branch, yes, h, Bool.true_and, ite_true, namedPaths, pathsPerm n p]

theorem namedPerm (n : Nat) {s t : Panel} (p : s.Perm t) :
    named n s = named n t := stable _ _ _ (p.filter active)

theorem stepRight (n : Nat) (s : Panel) :
    named (n+1) (s.map (face (n+1))) =
      fromRight (n+1) (fun t => named n (t.map (face n))) s := by
  rw [stepLeft, fromLeft, fromRight, mapSum]
  apply ext
  intro a h
  have e : yes (face (n+1) a) = lastYes (n+1) a := rfl
  rw [e]
  split
  next m =>
    apply namedPerm
    have u := facePaid n a (Bool.and_eq_true _ _ |>.mp m |>.1)
    rw [back, List.map_cons, front, u]
    apply List.Perm.cons
    apply List.Perm.trans ((eraseMapPerm (face (n+1)) s a h).map toggle)
    rw [List.map_map, show toggle ∘ face (n+1) = face n from funext (faceOther n)]
  rfl

theorem eraseUnder (b a : Slot) (s : Panel) (h : a ∈ s) :
    ((b::s).erase a).Perm (b::s.erase a) := by
  rw [List.erase_cons]
  split
  next e =>
    have eq := eq_of_beq e
    subst b
    exact List.perm_cons_erase h
  exact List.Perm.refl _

theorem swapDistinct (s : Panel) (v : Slot → Slot → Nat) :
    S s (fun a => S (s.erase a) (v a)) =
    S s (fun b => S (s.erase b) (fun a => v a b)) := by
  induction s with
  | nil => rfl
  | cons c s ih =>
    have expand (f : Slot → Slot → Nat) :
        S (c::s) (fun a => S ((c::s).erase a) (f a)) =
        S s (f c) + (S s (fun a => f a c) + S s (fun a => S (s.erase a) (f a))) := by
      rw [S, List.erase_cons_head, ← plus s (fun a => f a c) (fun a => S (s.erase a) (f a))]
      congr 1
      apply ext
      intro a h
      rw [sumPerm _ (eraseUnder c a s h), S]
    rw [expand v, expand (fun a b => v b a), ih]
    exact Nat.add_left_comm _ _ _

theorem sumIf (s : Panel) (b : Bool) (v : Slot → Nat) :
    (if b then S s v else 0) = S s (fun a => if b then v a else 0) := by
  cases b
  · simp only [Bool.false_eq_true, ↓reduceIte]
    induction s with
    | nil => rfl
    | cons a s ih => rw [S, Nat.zero_add, ← ih]
  · rfl

theorem sameGuard (k : Nat) (a : Slot) :
    (yes a && lastYes (k+1) (paid a)) = (lastYes (k+2) a && yes (paid a)) := by
  cases h : active a
  · simp [yes, lastYes, h]
  · have e := congrArg Prod.snd (facePaid (k+1) a h)
    change (face (k+2) a).2 = (face (k+1) (paid a)).2 at e
    simp only [yes,lastYes,h,Bool.true_and,e]
    change (a.2 && (active (paid a) && (face (k+1) (paid a)).2)) =
      ((face (k+1) (paid a)).2 && (active (paid a) && a.2))
    ac_rfl

theorem otherGuard (k : Nat) (b : Slot) :
    lastYes (k+1) (toggle b) = lastYes (k+2) b := by
  have e : face (k+1) (toggle b) = face (k+2) b := by
    simpa only [faceInv] using congrArg (face (k+1)) (faceOther (k+1) (face (k+2) b))
  unfold lastYes
  rw [e]
  rfl

theorem ifAdd (p : Bool) (x y : Nat) :
    (if p then x+y else 0) = (if p then x else 0) + (if p then y else 0) := by
  cases p <;> simp

theorem ifBoth (p q : Bool) (x : Nat) :
    (if p then (if q then x else 0) else 0) = (if p && q then x else 0) := by
  cases p <;> cases q <;> rfl

def diagonal (k : Nat) (v : Panel → Nat) (s : Panel) (a : Slot) :=
  if yes a && lastYes (k+1) (paid a)
    then v (paid (paid a) :: (s.erase a).map toggle) else 0
def off (k : Nat) (v : Panel → Nat) (s : Panel) (a b : Slot) :=
  if yes a && lastYes (k+2) b then
    v (paid a :: toggle (paid b) :: ((s.erase a).erase b).map toggle) else 0

theorem meetLeft (k : Nat) (s : Panel) (a : Slot)
    (v : Panel → Nat) (vp : ∀ x y, List.Perm x y → v x = v y) :
    (if yes a then fromRight (k+1) v (front s a) else 0) =
    diagonal k v s a + S (s.erase a) (off k v s a) := by
  unfold fromRight
  rw [front, S, ifAdd, ifBoth, mapSum, sumIf]
  congr 1
  · unfold diagonal back
    rw [List.erase_cons_head]
  apply ext
  intro b h
  rw [ifBoth, off, otherGuard]
  split
  next =>
    apply vp
    unfold back
    apply List.Perm.trans (List.Perm.cons _ (eraseUnder _ _ _ (List.mem_map_of_mem h)))
    apply List.Perm.trans (List.Perm.swap _ _ _)
    apply List.Perm.cons
    exact List.Perm.cons _ (eraseMapPerm toggle _ _ h)
  rfl

theorem meetRight (k : Nat) (s : Panel) (b : Slot)
    (v : Panel → Nat) (vp : ∀ x y, List.Perm x y → v x = v y) :
    (if lastYes (k+2) b then fromLeft v (back s b) else 0) =
    diagonal k v s b + S (s.erase b) (fun a => off k v s a b) := by
  unfold fromLeft
  rw [back, S, ifAdd, ifBoth, sumIf]
  congr 1
  · unfold diagonal front
    rw [List.erase_cons_head, sameGuard]
  apply ext
  intro a h
  rw [ifBoth, off, Bool.and_comm]
  split
  next =>
    apply vp
    unfold front
    rw [List.erase_comm a b]
    exact List.Perm.cons _ ((eraseUnder _ _ _ h).map toggle)
  rfl

theorem commuteEnds (k : Nat) (s : Panel)
    (v : Panel → Nat) (vp : ∀ x y, List.Perm x y → v x = v y) :
    fromLeft (fromRight (k+1) v) s = fromRight (k+2) (fromLeft v) s := by
  change S s (fun a => if yes a then fromRight (k+1) v (front s a) else 0) =
    S s (fun b => if lastYes (k+2) b then fromLeft v (back s b) else 0)
  simp only [meetLeft k s _ v vp, meetRight k s _ v vp]
  rw [plus, plus, swapDistinct s (off k v s)]

theorem endsOne (s : Panel) :
    fromLeft (named 0) s = fromRight 1 (named 0) s := by
  unfold fromLeft fromRight
  apply ext
  rintro ⟨q,p⟩ _
  match q with
  | 0 => rfl
  | 1 =>
    have eq : yes (1,p) = lastYes 1 (1,p) := by cases p <;> rfl
    rw [eq]
    simp only [named, done, front, back, mass, massToggle]
  | k+2 =>
    simp only [named, done, front, back, mass, massToggle, paid]
    simp

theorem lastStep (k : Nat) (s : Panel) :
    named (k+1) s = fromRight (k+1) (named k) s := by
  induction k generalizing s with
  | zero => rw [stepLeft, endsOne]
  | succ k ih =>
    rw [stepLeft]
    have h := funext ih
    rw [h, commuteEnds k s _ (fun _ _ p => namedPerm k p), ← funext (stepLeft k), h]

theorem reverseInvariant (k : Nat) (s : Panel) :
    named k (s.map (face k)) = named k s := by
  induction k generalizing s with
  | zero => simp [named, cleanFace]
  | succ k ih =>
    rw [stepRight, lastStep k s, funext ih]

-- The grouped predecessor recursion and the ordered forward reference
-- agree for every target quota vector. Neither class size is bounded.
theorem exactPredecessor (k : Nat) (s : Panel) :
    grouped k (key s) = named k s :=
  (reverseTotal k s).trans (reverseInvariant k s)

theorem groupedOriginal : grouped 8 (key fixture) = 44 :=
  (exactPredecessor 8 fixture).trans originalNamed

end Residual27

