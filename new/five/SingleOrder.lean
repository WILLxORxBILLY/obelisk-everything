import Depth
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Five
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Activity

-- An audit on a specified list of profiles. No scheduling operation.
def Unique (x : P n) (w : List (P n)) :=
  Positive D x w ∧ ∀ v, v.Perm w → Positive D x v → v = w

def Serial (x : P n) : List (P n) → Prop
  | [] => True
  | a::w => B a x = true ∧ (∀ b ∈ w, B b x = false) ∧ Serial (x +ₒ a) w

def OnlyHead (x : P n) : List (P n) → Prop
  | [] => True
  | a::w => B a x = true ∧ ∀ b ∈ w, B b x = false

def PathGraph : List (P n) → Prop
  | [] => True
  | a::w => OnlyHead D a w ∧ PathGraph w

theorem shape : Serial D x w ↔ OnlyHead D x w ∧ PathGraph D w := by
  induction w generalizing x with
  | nil => simp [Serial,OnlyHead,PathGraph]
  | cons a w ih =>
    rw [Serial,OnlyHead,PathGraph,ih]
    have eq (h : ∀ b ∈ w, B b x = false) : OnlyHead D (x +ₒ a) w ↔ OnlyHead D a w := by
      cases w with
      | nil => rfl
      | cons b w =>
        simp only [OnlyHead]
        have e (z) (m : z ∈ b::w) : B z (x +ₒ a) = B z a := by
          rw [Routing.addR,h z m,Bool.false_xor]
        rw [e b List.mem_cons_self]
        have f (z) (m : z ∈ w) := e z (List.mem_cons_of_mem _ m)
        exact and_congr_right' (forall_congr' fun z => forall_congr' fun m => by rw [f z m])
    exact ⟨fun ⟨u,k,r,s⟩ => ⟨⟨u,k⟩,(eq k).mp r,s⟩,
      fun ⟨⟨u,k⟩,r,s⟩ => ⟨u,k,(eq k).mpr r,s⟩⟩

theorem sufficient (s : Serial D x w) : Unique D x w := by
  induction w generalizing x with
  | nil =>
    refine ⟨trivial,fun v h _ => ?_⟩
    exact List.length_eq_zero_iff.mp h.length_eq
  | cons a w ih =>
    rw [Serial] at s
    obtain ⟨hit,only,tail⟩ := s
    have t : T a x = x +ₒ a := by rw [turnProfile,ite_eq_left hit]
    obtain ⟨pos,uniq⟩ := ih tail
    refine ⟨by rw [Positive,t]; exact ⟨hit,pos⟩,?_⟩
    rintro (_|⟨b,v⟩) h p
    · have z := h.length_eq; simp at z
    · rw [Positive] at p
      rcases List.mem_cons.mp (h.mem_iff.mp List.mem_cons_self) with rfl|m
      · rw [t] at p
        rw [uniq v h.cons_inv p.2]
      · have z := only b m; rw [p.1] at z; contradiction

-- Sum of readings on the indicated list. These are existing XORs.
def parity (r : P n) : List (P n) → Bool
  | [] => false
  | a::w => (B a r) ^^ parity r w

theorem rearrange (z p q t : Bool) :
    ((z ^^ p) ^^ (q ^^ t)) = ((z ^^ q) ^^ (p ^^ t)) := by
  cases z <;> cases p <;> cases q <;> cases t <;> rfl

theorem linear (x y : P n) (w : List (P n)) :
    parity D (x +ₒ y) w = (parity D x w ^^ parity D y w) := by
  induction w with
  | nil => rfl
  | cons a w ih => rw [parity,Routing.addR,ih,parity,parity,rearrange]

theorem silent (h : ∀ z ∈ w, B z x = false) : parity D x w = false := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [parity,h a List.mem_cons_self,ih (fun z m => h z (List.mem_cons_of_mem _ m))];rfl

theorem permute (r : P n) (h : w.Perm v) : parity D r w = parity D r v := by
  induction h with
  | nil => rfl
  | cons a _ ih => rw [parity,parity,ih]
  | swap a b w =>
    simp only [parity]
    rw [← Bool.xor_assoc,Bool.xor_comm (B b r) (B a r),Bool.xor_assoc]
  | trans _ _ i j => exact i.trans j

include sym
theorem output (r : P n) (pos : Positive D x w) :
    B r (run D x w) = (B r x ^^ parity D r w) := by
  induction w generalizing x with
  | nil => simp [run,parity]
  | cons a w ih =>
    rw [Positive] at pos
    rw [run,ih pos.2,turnProfile,ite_eq_left pos.1,Routing.addR,
      pairD_symm D sym r a,Bool.xor_assoc,parity]

theorem same_end (h : w.Perm v) (p : Positive D x w) (q : Positive D x v) :
    Row D (run D x w) (run D x v) := by
  intro r
  rw [output D sym r p,output D sym r q,permute D r h]

omit sym in
theorem transport (h : Row D x y) (p : Positive D x w) : Positive D y w := by
  induction w generalizing x y with
  | nil => trivial
  | cons a w ih =>
    rw [Positive] at p ⊢
    have e := (h a).symm.trans p.1
    refine ⟨e,ih ?_ p.2⟩
    intro r
    rw [turnProfile,ite_eq_left p.1,turnProfile,ite_eq_left e,Routing.addR,Routing.addR,h r]

-- If a serial suffix contains any actor that already hits an earlier x,
-- reverse through its first such actor. Both relevant parities are odd.
theorem reverse_prefix (s : Serial D y w) (op : ∃ a ∈ w, B a x = true) :
    ∃ p t, w = p ++ t ∧ p ≠ [] ∧ Positive D x p.reverse ∧
      parity D x p = true ∧ parity D y p = true := by
  induction w generalizing y with
  | nil => simp at op
  | cons b w ih =>
    rw [Serial] at s
    obtain ⟨hit,only,tail⟩ := s
    cases hx : B b x with
    | true =>
      exact ⟨[b],w,rfl,by simp,by simp [Positive,hx],by simp [parity,hx],by simp [parity,hit]⟩
    | false =>
      have o : ∃ a ∈ w, B a x = true := by
        obtain ⟨a,m,f⟩ := op
        rcases List.mem_cons.mp m with rfl|r
        · rw [hx] at f;contradiction
        exact ⟨a,r,f⟩
      obtain ⟨p,t,rfl,_,act,px,py⟩ := ih tail o
      have z := silent D (w:=p) (x:=y) (fun q m => only q (List.mem_append.mpr (.inl m)))
      rw [linear,z,Bool.false_xor] at py
      have step : B b (run D x p.reverse) = true := by
        rw [output D sym b act,hx,permute D b (List.reverse_perm _),py];rfl
      refine ⟨b::p,t,rfl,by simp,?_,by rw [parity,hx,px]; rfl,by rw [parity,hit,z]; rfl⟩
      rw [List.reverse_cons,positive_append]
      exact ⟨act,by simp [Positive,step]⟩

theorem switch (s : Serial D (x +ₒ a) w) (first : B a x = true)
    (fresh : a ∉ w) (op : ∃ b ∈ w, B b x = true) :
    ∃ v, v.Perm (a::w) ∧ Positive D x v ∧ v ≠ a::w := by
  obtain ⟨p,t,rfl,ne,act,px,py⟩ := reverse_prefix D sym s op
  rw [linear,px] at py
  have e : parity D a p = false := by
    cases h : parity D a p
    · rfl
    · rw [h] at py; contradiction
  have step : B a (run D x p.reverse) = true := by
    rw [output D sym a act,first,permute D a (List.reverse_perm _),e];rfl
  have r : Positive D x (a::(p ++ t)) := by
    rw [Positive,turnProfile,ite_eq_left first]
    exact ⟨first,(sufficient D s).1⟩
  rw [← List.cons_append,positive_append] at r
  have hp : Positive D x (a::p).reverse := by
    rw [List.reverse_cons,positive_append]
    exact ⟨act,by simp [Positive,step]⟩
  have perm := List.reverse_perm (a::p)
  refine ⟨(a::p).reverse ++ t,perm.append_right t,?_,?_⟩
  · rw [positive_append]
    exact ⟨hp,transport D (same_end D sym perm.symm r.1 hp) r.2⟩
  · rw [List.reverse_cons]
    have m : ∀ b ∈ p.reverse, b ≠ a := by
      intro b i eq
      apply fresh
      exact List.mem_append.mpr (.inl (eq ▸ List.mem_reverse.mp i))
    have non : p.reverse ≠ [] := by simpa using ne
    cases hr : p.reverse with
    | nil => contradiction
    | cons b v =>
      intro k
      apply m b (by rw [hr]; exact List.mem_cons_self)
      exact (List.cons.inj k).1

theorem necessary (nd : w.Nodup) (u : Unique D x w) : Serial D x w := by
  induction w generalizing x with
  | nil => trivial
  | cons a w ih =>
    rw [List.nodup_cons] at nd
    obtain ⟨p,uniq⟩ := u
    rw [Positive] at p
    have step : T a x = x +ₒ a := by rw [turnProfile,ite_eq_left p.1]
    have s : Serial D (x +ₒ a) w := by
      rw [← step]
      refine ih nd.2 ⟨p.2,?_⟩
      intro v h q
      exact (List.cons.inj (uniq (a::v) (.cons _ h) ⟨p.1,q⟩)).2
    rw [Serial]
    refine ⟨p.1,?_,s⟩
    intro b m
    cases e : B b x with
    | false => rfl
    | true =>
      obtain ⟨v,r,q,h⟩ := switch D sym s p.1 nd.1 ⟨b,m,e⟩
      exact False.elim (h (uniq v r q))

theorem exact_order (nd : w.Nodup) :
    Unique D x w ↔ OnlyHead D x w ∧ PathGraph D w :=
  (show Unique D x w ↔ Serial D x w from
    ⟨necessary D sym nd,sufficient D⟩).trans (shape D)

end Five
#print axioms Five.shape
#print axioms Five.sufficient
#print axioms Five.rearrange
#print axioms Five.linear
#print axioms Five.silent
#print axioms Five.permute
#print axioms Five.output
#print axioms Five.same_end
#print axioms Five.transport
#print axioms Five.reverse_prefix
#print axioms Five.switch
#print axioms Five.necessary
#print axioms Five.exact_order
