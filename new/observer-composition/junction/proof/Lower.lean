import Std

/- A typed-independent SSA net, lowered to literal addressed F18 calls.
   The addresses are abstract, so a read twice is a read of one live wire.
   The field "b" of a copy can be set equal to "a". -/
namespace Live
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

def bit (x j : Nat) := x / 2^j % 2

def turn (a z : Nat) :=
  if (bit a 0 * bit z 1 + bit a 1 * bit z 0 + bit a 2 * bit z 3 + bit a 3 * bit z 2) % 2 = 1
  then z ^^^ a else z

def rail (b : Bool) := if b then 2 else 1

inductive Atom where
  | x | y | f | g | h
open Atom

def name (u v : Nat) : Atom → Nat
  | x => u
  | y => v
  | f => 3
  | g => 5
  | h => 8

inductive Op where
  | copy | xor2 | and2 | neg | xorOne | or2

def Op.eval (p : Op) (u v : Bool) : Bool :=
  match p with
  | .copy => u
  | .xor2 => u ^^ v
  | .and2 => u && v
  | .neg => true
  | .xorOne => !u
  | .or2 => u || v

def add (narrow : Bool) :=
  if narrow then [x,f,g,h,x,g,x,g,x,h,g,f,x,f]
  else [g,x,g,f,h,g,x,g,h,f,g,x,g,f]
def prod (narrow : Bool) :=
  if narrow then [x,g,x,g,f,h,x,f,g,h,y,g,x,h,g,f,y,h,f,g,y,g,y]
  else [x,g,h,x,f,y,g,x,f,y,g,y,f,x,h,g,x]

def words (narrow : Bool) : Op → List Atom
  | .copy => add narrow
  | .xor2 => (add narrow).map (fun a => match a with | x => y | z => z) ++ add narrow
  | .and2 => prod narrow
  | .neg => [f]
  | .xorOne => add narrow ++ [f]
  | .or2 => add narrow ++ (add narrow).map (fun a => match a with | x => y | z => z) ++ prod narrow

def orient {A : Type} (undo : Bool) (w : List A) := if undo then w.reverse else w
def value (u v t : Nat) (w : List Atom) :=
  w.foldl (fun z a => turn (name u v a) z) t

theorem word_correct (p : Op) (narrow undo a b t : Bool) :
    value (rail a) (rail b) (rail t) (orient undo (words narrow p)) =
      rail (t ^^ p.eval a b) := by
  cases p <;> cases narrow <;> cases undo <;> cases a <;> cases b <;> cases t <;> decide

theorem length_exact (p : Op) (narrow undo : Bool) :
    (orient undo (words narrow p)).length =
      match p with
      | .copy => 14
      | .xor2 => 28
      | .and2 => if narrow then 23 else 17
      | .xorOne => 15
      | .or2 => if narrow then 51 else 45
      | .neg => 1 := by
  cases p <;> cases narrow <;> cases undo <;> decide

variable {I : Type} [DecidableEq I]
abbrev Bits (I : Type) := I → Bool
abbrev Profiles (I : Type) := I → Nat
def pack (m : Bits I) : Profiles I := fun i => rail (m i)
def put {A : Type} (m : I → A) (t : I) (z : A) : I → A :=
  fun i => if i = t then z else m i
@[simp] theorem put_here {A : Type} (m : I → A) (t : I) (z : A) :
    put m t z t = z := by simp [put]
@[simp] theorem put_else {A : Type} (m : I → A) {t i : I} (z : A) (ne : i ≠ t) :
    put m t z i = m i := by simp [put,ne]
@[simp] theorem put_twice {A : Type} (m : I → A) (t : I) (u v : A) :
    put (put m t u) t v = put m t v := by
  funext i
  by_cases e : i = t <;> simp [e]
@[simp] theorem put_self {A : Type} (m : I → A) (t : I) :
    put m t (m t) = m := by
  funext i
  by_cases e : i = t <;> simp [e]
theorem pack_put (m : Bits I) (t : I) (z : Bool) :
    pack (put m t z) = put (pack m) t (rail z) := by
  funext i
  by_cases e : i = t <;> simp [pack,e]

structure Gate (I : Type) where
  op : Op
  a : I
  b : I
  t : I

namespace Gate

variable (k : Gate I)

def sep := k.a ≠ k.t ∧ k.b ≠ k.t
def query (m : Bits I) := k.op.eval (m k.a) (m k.b)
def overwrite (m : Bits I) := put m k.t (k.query m)
def toggle (m : Bits I) := put m k.t (m k.t ^^ k.query m)
def issue (m : Profiles I) (a : Atom) : Profiles I :=
  put m k.t (turn (name (m k.a) (m k.b) a) (m k.t))
def execute (narrow undo : Bool) (m : Profiles I) : Profiles I :=
  (orient undo (words narrow k.op)).foldl k.issue m

theorem live (hs : k.sep) (w : List Atom) (m : Profiles I) :
    w.foldl k.issue m = put m k.t (value (m k.a) (m k.b) (m k.t) w) := by
  induction w generalizing m with
  | nil => simp [value]
  | cons a w ih =>
    rw [List.foldl_cons, ih]
    simp [issue,hs.1,hs.2,value]

theorem sim (hs : k.sep) (narrow undo : Bool) (m : Bits I) :
    k.execute narrow undo (pack m) = pack (k.toggle m) := by
  unfold execute toggle
  rw [k.live hs, pack_put]
  unfold pack query
  rw [word_correct]

theorem cancel (hs : k.sep) (m : Bits I) :
    k.toggle (k.toggle m) = m := by
  unfold toggle query
  simp [hs.1,hs.2]
  all_goals
    have e (u v : Bool) : (u ^^ v ^^ v) = u := by cases u <;> cases v <;> decide
    rw [e, put_self]

end Gate


abbrev Net (I : Type) := List (Gate I)

def safe (G : Net I) := ∀ k ∈ G, k.sep
def unique (G : Net I) := (G.map Gate.t).Nodup
def clean (G : Net I) (m : Bits I) := ∀ k ∈ G, m k.t = false
def ideal (G : Net I) (m : Bits I) := G.foldl (fun z k => k.overwrite z) m
def run (G : Net I) (m : Bits I) := G.foldl (fun z k => k.toggle z) m
def physical (G : Net I) (narrow undo : Bool) (m : Profiles I) :=
  (orient undo G).foldl (fun z k => k.execute narrow undo z) m

omit [DecidableEq I] in
theorem sub_safe {g : Gate I} {gs : Net I} (hs : safe (g::gs)) :
    g.sep ∧ safe gs :=
  ⟨hs _ (by simp),fun k h => hs k (by simp [h])⟩

theorem physical_run (G : Net I) (hs : safe G) (narrow undo : Bool) (m : Bits I) :
    physical G narrow undo (pack m) = pack (run (orient undo G) m) := by
  have ht : safe (orient undo G) := by
    unfold safe orient at *
    cases undo <;> simpa using hs
  unfold physical run
  generalize orient undo G = H at *
  clear hs
  induction H generalizing m with
  | nil => rfl
  | cons k ks ih =>
    rw [List.foldl_cons, k.sim (sub_safe ht).1, ih _ (sub_safe ht).2, List.foldl_cons]

theorem run_cancel (G : Net I) (hs : safe G) (m : Bits I) :
    run G.reverse (run G m) = m := by
  induction G generalizing m with
  | nil => rfl
  | cons k ks ih =>
    have h := ih (sub_safe hs).2 (k.toggle m)
    unfold run at *
    rw [List.reverse_cons,List.foldl_append,List.foldl_cons,List.foldl_cons,h]
    exact k.cancel (sub_safe hs).1 m

theorem fresh (G : Net I) (hu : unique G) (m : Bits I) (hc : clean G m) :
    run G m = ideal G m := by
  induction G generalizing m with
  | nil => rfl
  | cons k ks ih =>
    simp only [unique,List.map_cons,List.nodup_cons] at hu
    have h : k.toggle m = k.overwrite m := by
      simp [Gate.toggle, Gate.overwrite,hc k (by simp)]
    change run ks (k.toggle m) = ideal ks (k.overwrite m)
    rw [h]
    apply ih hu.2
    intro l hl
    have ne : l.t ≠ k.t := fun e => hu.1 (List.mem_map.mpr ⟨l,hl,e⟩)
    simp [Gate.overwrite,ne,hc l (by simp [hl])]

theorem unmodified (G : Net I) (m : Bits I) (i : I) (h : ∀ k ∈ G, i ≠ k.t) :
    run G m i = m i := by
  induction G generalizing m with
  | nil => rfl
  | cons k ks ih =>
    change run ks (k.toggle m) i = m i
    rw [ih _ (fun l e => h _ (by simp [e]))]
    simp [Gate.toggle,h k (by simp)]

def agree (O : I → Bool) (u v : Bits I) := ∀ i, O i = false → u i = v i
def internal (O : I → Bool) (G : Net I) :=
  ∀ k ∈ G, O k.t = false ∧ O k.a = false ∧ O k.b = false
def isTap (O : I → Bool) (T : Net I) :=
  ∀ k ∈ T, O k.t = true ∧ O k.a = false ∧ k.b = k.a ∧ k.op = .copy

omit [DecidableEq I] in
theorem tap_safe (O : I → Bool) (T : Net I) (ht : isTap O T) : safe T := by
  intro k hk
  obtain ⟨a,b,c,_⟩ := ht k hk
  have h : k.a ≠ k.t := by intro h; rw [h,a] at b; contradiction
  exact ⟨h,c ▸ h⟩

theorem tap_keeps (O : I → Bool) (T : Net I) (ht : isTap O T) (m : Bits I) :
    agree O (run T m) m := by
  intro i hi
  apply unmodified
  intro k hk eq
  rw [eq,(ht _ hk).1] at hi
  contradiction

theorem tap_correct (O : I → Bool) (T : Net I) (ht : isTap O T) (hu : unique T)
    (m : Bits I) (j : Gate I) (hj : j ∈ T) :
    run T m j.t = (m j.t ^^ m j.a) := by
  induction T generalizing m with
  | nil => contradiction
  | cons k ks ih =>
    have ⟨a,_,_,p⟩ := ht k (by simp)
    simp only [unique,List.map_cons,List.nodup_cons] at hu
    change run ks (k.toggle m) j.t = (m j.t ^^ m j.a)
    rcases List.mem_cons.mp hj with e|e
    · subst j
      have h : ∀ l ∈ ks, k.t ≠ l.t :=
        fun l hl eq => hu.1 (List.mem_map.mpr ⟨l,hl,eq.symm⟩)
      rw [unmodified _ _ _ h]
      simp [Gate.toggle,Gate.query,p,Op.eval]
    · have S : isTap O ks := fun l hl => ht _ (by simp [hl])
      have ne : j.t ≠ k.t := fun q => hu.1 (List.mem_map.mpr ⟨j,e,q⟩)
      have na : j.a ≠ k.t := by
        have h := (S j e).2.1
        intro eq
        rw [eq,a] at h
        contradiction
      rw [ih S hu.2 _ e]
      simp [Gate.toggle,ne,na]

theorem independent (O : I → Bool) (G : Net I) (h : internal O G) (u v : Bits I)
    (eq : agree O u v) : agree O (run G u) (run G v) := by
  induction G generalizing u v with
  | nil => exact eq
  | cons k ks ih =>
    obtain ⟨a,b,c⟩ := h k (by simp)
    apply ih (fun l hl => h l (by simp [hl])) (k.toggle u) (k.toggle v)
    intro i hi
    simp [Gate.toggle,Gate.query,put,eq i hi,eq _ a,eq _ b,eq _ c]

def oracle (G T : Net I) (narrow : Bool) (m : Profiles I) :=
  physical G narrow true (physical T narrow false (physical G narrow false m))

theorem extract (O : I → Bool) (G T : Net I) (h : internal O G) (hs : safe G)
    (hu : unique G) (ht : isTap O T) (narrow : Bool) (m : Bits I) (hc : clean G m) :
    oracle G T narrow (pack m) =
      pack (fun i => if O i then run T (ideal G m) i else m i) := by
  unfold oracle
  rw [physical_run G hs, physical_run T (tap_safe O T ht), physical_run G hs]
  simp only [orient,Bool.false_eq_true,↓reduceIte]
  apply congrArg pack
  funext i
  have r : internal O G.reverse :=
    fun k hk => h k (List.mem_reverse.mp hk)
  cases hi : O i with
  | false =>
    have e := independent O G.reverse r _ _ (tap_keeps O T ht (run G m)) i hi
    rw [run_cancel G hs] at e
    simpa using e
  | true =>
    have no : ∀ k ∈ G.reverse, i ≠ k.t := by
      intro k hk eq
      rw [eq,(r k hk).1] at hi
      contradiction
    rw [unmodified _ _ _ no,fresh _ hu _ hc]
    simp

theorem extract_tap (O : I → Bool) (G T : Net I) (h : internal O G) (hs : safe G)
    (hu : unique G) (ht : isTap O T) (ut : unique T) (narrow : Bool)
    (m : Bits I) (hc : clean G m) (k : Gate I) (hk : k ∈ T) :
    oracle G T narrow (pack m) k.t = rail (m k.t ^^ ideal G m k.a) := by
  have no : ∀ l ∈ G, k.t ≠ l.t := by
    intro l hl eq
    have hh := (ht _ hk).1
    rw [eq,(h _ hl).1] at hh
    contradiction
  have e : ideal G m k.t = m k.t := by
    rw [← fresh _ hu _ hc,unmodified _ _ _ no]
  rw [extract O G T h hs hu ht narrow m hc]
  simp [pack,(ht _ hk).1,tap_correct O T ht ut _ k hk,e]


def cnot (a t : I) : Gate I := ⟨.copy,a,a,t⟩
def moveToBlank (a b : I) : Net I := [cnot a b, cnot b a]

theorem move_run (a b : I) (h : a ≠ b)
    (narrow : Bool) (m : Bits I) (blank : m b = false) :
    physical (moveToBlank a b) narrow false (pack m) =
      pack (put (put m a false) b (m a)) := by
  have hs : safe (moveToBlank a b) := by
    intro k hk
    simp only [moveToBlank,List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with e|e <;> subst k <;> simp [cnot,Gate.sep,h,Ne.symm h]
  rw [physical_run _ hs]
  apply congrArg pack
  funext i
  by_cases ia : i = a
  · simp [ia,run,orient,moveToBlank,cnot,Gate.toggle,Gate.query,Op.eval,h,blank]
  by_cases ib : i = b
  · simp [ib,run,orient,moveToBlank,cnot,Gate.toggle,Gate.query,Op.eval,h,Ne.symm h,blank]
  simp [run,orient,moveToBlank,cnot,Gate.toggle,ia,ib]

/- An unknown destination cannot in general be overwritten by a toggle oracle. -/
theorem dirty (b : Bool) : (true ^^ b) ≠ b := by cases b <;> decide


theorem cleanup (O : I → Bool) (G : Net I) (h : internal O G) (hs : safe G)
    (hu : unique G) (narrow : Bool) (m : Bits I) (hc : clean G m)
    (after : Bits I) (same : agree O after (ideal G m)) :
    physical G narrow true (pack after) =
      pack (fun i => if O i then after i else m i) := by
  rw [physical_run _ hs]
  apply congrArg pack
  funext i
  have r : internal O G.reverse :=
    fun k hk => h k (List.mem_reverse.mp hk)
  cases hi : O i with
  | false =>
    rw [← fresh _ hu _ hc] at same
    have e := independent O G.reverse r _ _ same i hi
    rw [run_cancel G hs] at e
    exact e
  | true =>
    have no : ∀ k ∈ G.reverse, i ≠ k.t := by
      intro k hk eq
      rw [eq,(r k hk).1] at hi
      contradiction
    exact unmodified _ _ _ no

def exchange (a b : I) : Net I := [cnot a b, cnot b a, cnot a b]

theorem swap_run (a b : I) (h : a ≠ b) (narrow : Bool) (m : Bits I) :
    physical (exchange a b) narrow false (pack m) =
      pack (put (put m a (m b)) b (m a)) := by
  have hs : safe (exchange a b) := by
    intro k hk
    simp only [exchange,List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with e|e|e <;> subst k <;> simp [cnot,Gate.sep,h,Ne.symm h]
  rw [physical_run _ hs]
  apply congrArg pack
  funext i
  by_cases ia : i = a
  · simp [ia,run,orient,exchange,cnot,Gate.toggle,Gate.query,Op.eval,h]
    all_goals cases m a <;> cases m b <;> decide
  by_cases ib : i = b
  · simp [ib,run,orient,exchange,cnot,Gate.toggle,Gate.query,Op.eval,h,Ne.symm h]
    all_goals cases m a <;> cases m b <;> decide
  simp [run,orient,exchange,cnot,Gate.toggle,ia,ib]

def controlled (a b t : I) : Gate I := ⟨.and2,a,b,t⟩
def writeCode (x z ok t : I) (narrow : Bool) (m : Profiles I) :=
  let y₁ := (cnot x t).execute narrow false m
  let y₂ := (cnot x z).execute narrow false y₁
  let y₃ := (controlled z ok t).execute narrow false y₂
  (cnot x z).execute narrow true y₃

theorem write_code (x z ok t : I) (xt : x ≠ t) (xz : x ≠ z)
    (zt : z ≠ t) (ot : ok ≠ t) (oz : ok ≠ z) (narrow : Bool) (m : Bits I) :
    writeCode x z ok t narrow (pack m) =
      pack (put m t (m t ^^ (m x ^^ (m ok && (m x ^^ m z))))) := by
  have one : (cnot x t).sep := ⟨xt,xt⟩
  have two : (cnot x z).sep := ⟨xz,xz⟩
  have three : (controlled z ok t).sep := ⟨zt,ot⟩
  simp only [writeCode]
  rw [Gate.sim _ one,Gate.sim _ two,Gate.sim _ three,Gate.sim _ two]
  apply congrArg pack
  funext i
  by_cases it : i = t
  · simp [it,cnot,controlled,Gate.toggle,Gate.query,Op.eval,xt,xz,zt,ot,oz,Ne.symm zt]
    all_goals cases m t <;> cases m x <;> cases m ok <;> cases m z <;> decide
  by_cases iz : i = z
  · simp [iz,cnot,controlled,Gate.toggle,Gate.query,Op.eval,xt,xz,zt]
    all_goals cases m z <;> cases m x <;> decide
  simp [Gate.toggle,cnot,controlled,iz,it]

theorem write_actor (a b ok t : I) (at' : a ≠ t) (bt : b ≠ t) (ot : ok ≠ t)
    (narrow : Bool) (m : Bits I) :
    (controlled ok b t).execute narrow false ((cnot a t).execute narrow false (pack m)) =
    pack (put m t (m t ^^ (m a ^^ (m ok && m b)))) := by
  rw [Gate.sim _ (show (cnot a t).sep from ⟨at',at'⟩),
      Gate.sim _ (show (controlled ok b t).sep from ⟨ot,bt⟩)]
  simp [Gate.toggle,cnot,controlled,Gate.query,Op.eval,ot,bt]

theorem write_cmd (a ok t : I) (at' : a ≠ t) (ot : ok ≠ t)
    (narrow : Bool) (m : Bits I) :
    (cnot ok t).execute narrow false ((cnot a t).execute narrow false (pack m)) =
    pack (put m t (m t ^^ (m a ^^ m ok))) := by
  rw [Gate.sim _ (show (cnot a t).sep from ⟨at',at'⟩),
      Gate.sim _ (show (cnot ok t).sep from ⟨ot,ot⟩)]
  simp [Gate.toggle,cnot,Gate.query,Op.eval,ot]

theorem palette_seed : turn 3 1 = 2 := by decide

def hit (a z : Nat) : Bool :=
  (bit a 0 * bit z 1 + bit a 1 * bit z 0 + bit a 2 * bit z 3 + bit a 3 * bit z 2) % 2 == 1
def trace4 (z : Nat) := [hit 1 z, hit 3 z, hit 5 z, hit 8 z]

theorem rail_test (p : Fin 16) (b : Bool) :
    trace4 p.val = [b,true,b,false] ↔ p.val = rail b := by
  have h : ∀ u : Fin 16, ∀ c : Bool, trace4 u.val = [c,true,c,false] ↔ u.val = rail c := by
    decide
  exact h p b

theorem split_forward (u v : Net I) (narrow : Bool) (m : Profiles I) :
    physical (u ++ v) narrow false m =
      physical v narrow false (physical u narrow false m) := by
  simp [physical,orient,List.foldl_append]

#print axioms palette_seed
#print axioms rail_test
#print axioms split_forward
#print axioms word_correct
#print axioms length_exact
#print axioms Gate.live
#print axioms Gate.sim
#print axioms Gate.cancel
#print axioms physical_run
#print axioms run_cancel
#print axioms fresh
#print axioms unmodified
#print axioms tap_safe
#print axioms tap_keeps
#print axioms tap_correct
#print axioms independent
#print axioms extract
#print axioms extract_tap
#print axioms move_run
#print axioms dirty
#print axioms cleanup
#print axioms swap_run
#print axioms write_code
#print axioms write_actor
#print axioms write_cmd
end Live
