# builds NearRule.lean from its parts
awk '/^abbrev Net :=/{exit} {print}' NearRule.head
echo '/-- the same with the repeated links put together: even places, then odd -/'
echo 'def star (b : Bool) : List (ℤ × Pl × Pl) := if b then'
sed -n 2p star.txt; echo '  else'; sed -n 1p star.txt
cat <<'L'
/-- **2. It is the same net**: each link stands once in the short list, with the sum of its numbers, and a link that is not in it has the sum 0. -/
theorem star_is : ∀ b : Bool, (∀ t ∈ star b, (((near b).filter fun s => s.2 == t.2).map (·.1)).sum = t.1) ∧ (∀ s ∈ near b, (star b).all (fun t => t.2 != s.2) = true → (((near b).filter fun t => t.2 == s.2).map (·.1)).sum = 0) := by decide +kernel
L
sed -n '/^abbrev Net :=/,$p' NearRule.head | sed 's/near (odd p)/star (odd p)/'
cat data.txt
awk '/^\/-- the places the patch touches/{exit} {print}' NearRule.tail | sed 's/near (odd p)/star (odd p)/'
cat <<'L'
/-- a whole number for each place near the old link, and for each new link: only to let the kernel count fast -/
def code (q : Pl) : ℕ := ((q.1+16)*1024 + (q.2.1+16)*32 + (q.2.2+16)).toNat
def codeL (f : Pl × Pl) : ℕ := code f.1 * 32768 + code f.2
def codes : List (List (ℕ × ℤ)) := [
L
cat codes.txt
cat <<'L'
  ]
def fast (k : Kind) (f : Pl × Pl) : ℤ := (((codes.getD k []).lookup (codeL f)).getD 0)
theorem codes_are : ∀ k : Kind, codes.getD k [] = (patches.getD k default).2.map fun t => (codeL t.1, t.2) := by decide +kernel
def small (q : Pl) : Prop := (-16 ≤ q.1 ∧ q.1 < 16) ∧ (-16 ≤ q.2.1 ∧ q.2.1 < 16) ∧ (-16 ≤ q.2.2 ∧ q.2.2 < 16)
instance (q : Pl) : Decidable (small q) := by unfold small; infer_instance
theorem code_lt {q : Pl} (h : small q) : code q < 32768 := by unfold small at h; unfold code; omega
theorem code_inj {q r : Pl} (h : small q) (h' : small r) (e : code q = code r) : q = r := by
  unfold small at h h'; unfold code at e
  refine Prod.ext (by omega) (Prod.ext (by omega) (by omega))
theorem codeL_inj {f g : Pl × Pl} (h : small f.1 ∧ small f.2) (h' : small g.1 ∧ small g.2) (e : codeL f = codeL g) : f = g := by
  have a := code_lt h.2; have b := code_lt h'.2; unfold codeL at e
  exact Prod.ext (code_inj h.1 h'.1 (by omega)) (code_inj h.2 h'.2 (by omega))
theorem small_ends : ∀ k : Kind, ∀ t ∈ (patches.getD k default).2, small t.1.1 ∧ small t.1.2 := by decide +kernel
theorem fast_is (k : Kind) {f : Pl × Pl} (h : small f.1 ∧ small f.2) : fast k f = raw k f := by
  have key : ∀ l : List ((Pl × Pl) × ℤ), (∀ t ∈ l, small t.1.1 ∧ small t.1.2) → (l.map fun t => (codeL t.1, t.2)).lookup (codeL f) = l.lookup f := by
    intro l
    induction l with
    | nil => intro _; rfl
    | cons a t ih =>
      intro hl
      have ha := hl a (List.mem_cons_self _ _)
      have ht := ih fun x hx => hl x (List.mem_cons_of_mem _ hx)
      obtain ⟨a1, a2⟩ := a
      rw [List.map_cons, List.lookup_cons, List.lookup_cons, ht]
      have : (codeL f == codeL a1) = (f == a1) := by
        by_cases e : f = a1
        · subst e; simp
        · have e' : codeL f ≠ codeL a1 := fun c => e (codeL_inj h ha c)
          rw [beq_eq_false_iff_ne.2 e, beq_eq_false_iff_ne.2 e']
      rw [this]
  unfold fast raw
  rw [codes_are k, key _ (small_ends k)]
def fastLaw (k : Kind) (p : Pl) : ℤ := ((star (odd p)).map fun t => t.1 * fast k (p + t.2.1, p + t.2.2)).sum
L
sed -n '/^\/-- the places the patch touches/,$p' NearRule.tail | sed 's/near (odd p)/star (odd p)/; s/near b/star b/' | awk '
/^\/-- \*\*2\. The twelve patches/{print "theorem counted : ∀ k : Kind, ∀ p ∈ box k, (fastLaw k p == 12 * want k p) = true := by decide +kernel"; print "theorem box_small : ∀ k : Kind, ∀ p ∈ box k, (-15 ≤ p.1 ∧ p.1 < 15) ∧ (-15 ≤ p.2.1 ∧ p.2.1 < 15) ∧ (-15 ≤ p.2.2 ∧ p.2.2 < 15) := by decide +kernel"; hold=$0; next}
/^theorem checked/{next}
/^theorem near_is_near/{print; 
print "theorem near_is_near2 : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.2.1 ∧ t.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.1 ∧ t.2.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.2 ∧ t.2.2.2.2 ≤ 1) := by decide +kernel";
print "/-- **3. The twelve patches, place by place**, in whole numbers, by the kernel. -/";
print "theorem checked (k : Kind) (p : Pl) (hp : p ∈ box k) : rawLaw k p = 12 * want k p := by";
print "  rw [← beq_iff_eq.1 (counted k p hp)]; unfold rawLaw fastLaw; congr 1";
print "  refine List.map_congr_left fun t ht => ?_";
print "  have a := near_is_near _ t ht; have b := near_is_near2 _ t ht; have c := box_small k p hp";
print "  rw [fast_is k]; unfold small; simp only [Prod.fst_add, Prod.snd_add]; omega"; next}
{print}' | sed 's/\*\*8\. The turn/**9. The turn/; s/\*\*7\. The old/**8. The old/; s/\*\*6\. It is near/**7. It is near/; s/\*\*5\. The near/**6. The near/; s/\*\*4\. Each old/**5. Each old/; s/\*\*3\. And at every/**4. And at every/' | sed 's/^#print axioms NearRule.table_is/&\n#print axioms NearRule.star_is/'
