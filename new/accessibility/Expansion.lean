import Availability
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Availability
open Five Activity
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {r z : P n}
variable {w v : List (P n)} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
open Tree
variable {t l s : Tree n}
-- Block lists both concatenations at EVERY node. No convention picks one.
def Block : Tree n → List (P n) → Prop
  | leaf a,w => w = [a]
  | join l s,w => ∃ u v, Block l u ∧ Block s v ∧ (w = u ++ v ∨ w = v ++ u)

theorem amounts (h : Block t w) : w.Perm (leaves t) := by
  induction t generalizing w with
  | leaf a => rw [Block] at h;rw [h,leaves]
  | join l s i j =>
    obtain ⟨u,v,k,g,rfl|rfl⟩ := h
    · exact (i k).append (j g)
    · exact List.perm_append_comm.trans ((i k).append (j g))

theorem two_children (link : B b a = true) (u : B a x = true) :
    B b (T a x) = true ↔ B b x = false := by
  rw [turnProfile,ite_eq_left u,Routing.addR,link]
  cases B b x <;> decide

theorem whole (first : B a x = true) (second : B b (T a x) = true)
    (link : B b a = true) :
    B (a +ₒ b) x = true ∧ T b (T a x) = T (a +ₒ b) x := by
  have e : B (a +ₒ b) x = true := by
    rw [Routing.add,first,(two_children D link first).mp second];rfl
  refine ⟨e,?_⟩
  rw [turnProfile,ite_eq_left second,turnProfile,ite_eq_left first,turnProfile,ite_eq_left e]
  funext i;exact Bool.xor_assoc _ _ _

include sym
theorem sound (g : Good D M t) (k : Block t w) (p : Positive D x w) :
    B (val t) x = true ∧ run D x w = T (val t) x := by
  induction t generalizing x w with
  | leaf a => rw [Block] at k;subst w;exact ⟨p.1,rfl⟩
  | join l s i j =>
    obtain ⟨u,v,e,f,rfl|rfl⟩ := k
    · rw [Activity.positive_append] at p
      obtain ⟨a,b⟩ := i g.1 e p.1
      obtain ⟨c,d⟩ := j g.2.1 f p.2
      rw [b] at c
      rw [Activity.append,d,b]
      exact whole D a c ((pairD_symm D sym _ _).trans g.2.2)
    · rw [Activity.positive_append] at p
      obtain ⟨a,b⟩ := j g.2.1 f p.1
      obtain ⟨c,d⟩ := i g.1 e p.2
      rw [b] at c
      rw [Activity.append,d,b,val,Activity.comm (val l) (val s)]
      exact whole D a c g.2.2

-- Both child words are contiguous. They may be ordered either way.
theorem expand (g : Good D M t) (hit : B (val t) x = true) :
    ∃ w, Block t w ∧ Positive D x w := by
  induction t generalizing x with
  | leaf a => exact ⟨[a],rfl,hit,trivial⟩
  | join l s i j =>
    rw [val,Routing.add] at hit
    cases k : B (val l) x with
    | true =>
      have off : B (val s) x = false := by rw [k] at hit; simpa using hit
      obtain ⟨u,q,p⟩ := i g.1 k
      have h := (two_children D ((pairD_symm D sym _ _).trans g.2.2) k).mpr off
      obtain ⟨v,f,m⟩ := j g.2.1 h
      refine ⟨u ++ v,⟨u,v,q,f,.inl rfl⟩,?_⟩
      rw [Activity.positive_append,(sound D sym g.1 q p).2];exact ⟨p,m⟩
    | false =>
      rw [k,Bool.false_xor] at hit
      obtain ⟨v,f,m⟩ := j g.2.1 hit
      obtain ⟨u,q,p⟩ := i g.1 ((two_children D g.2.2 hit).mpr k)
      refine ⟨v ++ u,⟨u,v,q,f,.inr rfl⟩,?_⟩
      rw [Activity.positive_append,(sound D sym g.2.1 f m).2];exact ⟨m,p⟩

theorem unique (g : Good D M t) (h : Block t w) (p : Positive D x w)
    (k : Block t v) (q : Positive D x v) : w = v := by
  induction t generalizing x w v with
  | leaf a => rw [Block] at h k;exact h.trans k.symm
  | join l s i j =>
    have excluding (u v : List (P n)) (a : Block l u) (b : Block s v)
        (c : Positive D x u) (d : Positive D x v) : B (val (join l s)) x = false := by
      rw [val,Routing.add,(sound D sym g.1 a c).1,(sound D sym g.2.1 b d).1];rfl
    have on := (sound D sym g h p).1
    obtain ⟨u,v',a,b,rfl|rfl⟩ := h <;> obtain ⟨r,s',c,d,rfl|rfl⟩ := k <;>
      rw [Activity.positive_append] at p q
    · have e := i g.1 a p.1 c q.1
      subst r; rw [j g.2.1 b p.2 d q.2]
    · rw [excluding _ _ a d p.1 q.1] at on;contradiction
    · rw [excluding _ _ c b q.1 p.1] at on;contradiction
    · have e := j g.2.1 b p.1 d q.1
      subst s'; rw [i g.1 a p.2 c q.2]

end Availability
#print axioms Availability.amounts
#print axioms Availability.two_children
#print axioms Availability.whole
#print axioms Availability.sound
#print axioms Availability.expand
#print axioms Availability.unique
