import pickle
C={k:v[0] for k,v in pickle.load(open('calls.pkl','rb')).items()}; B=open('bash.txt').read()
TB=lambda c:" ".join(q+r+c for q in 'ts' for r in ('00','01','10','11'))
op=lambda c,m,p:f"obtain ⟨{', '.join(TB(c).split())}, L{c}, R{c}, n{c}, m{c}, q{c}⟩ := opened Z {m} {p}"
se=lambda c,m,p,q:f"obtain ⟨{', '.join(TB(c).split())}, L{c}, R{c}, n{c}, m{c}, q{c}, bt01{c}, bt10{c}, bt11{c}, bs01{c}, bs10{c}, bs11{c}, _⟩ := sees W {m} {p} {q}"
no=lambda x,name:f"by cases {x} : D {x[1]} {x[2]} with | true => rfl | false => exact ({C[name]}).elim"
def nz(a,b,name): h=f"f{a}{b}"; return f"by cases {h} : D {a} {b} with | true => rfl | false => exact ({C[name]}).elim"
def tz(v,good,name): h="f"+v; bad="false" if good=="true" else "true"; return f"by cases {h} : {v} with | {good} => rfl | {bad} => exact ({C[name]}).elim"
hd=open('head.txt').read()
main=f'''/-- **Two that are other to each other.** They and what they make are other to each other, both ways, and the rule of the pair goes by the sum but perhaps for those silent to both. -/
theorem sees (W : World D) {{u v c : U}} (Mc : Made D u v c) (fuv : D u v = true) (fvu : D v u = true) : ∃ {TB('c')} : Bool, (∀ w, D c w = tab t00c t01c t10c t11c (D u w) (D v w)) ∧ (∀ w, D w c = tab s00c s01c s10c s11c (D w u) (D w v)) ∧
    (D c u || D c v) = true ∧ (xor (D c u) (D u u) || xor (D c v) (D u v)) = true ∧ (xor (D c u) (D v u) || xor (D c v) (D v v)) = true ∧
    t01c = true ∧ t10c = true ∧ t11c = false ∧ s01c = true ∧ s10c = true ∧ s11c = false ∧ D c u = true ∧ D c v = true ∧ D u c = true ∧ D v c = true := by
  have Z := self W
  {op('c','Mc','fuv')}
  have pc := fuv
  have hcu : D c u = true := {nz('c','u','a1')}
  have hcv : D c v = true := {nz('c','v','a2')}
  have fuc : D u c = true := by
    cases fuc : D u c with
    | true => rfl
    | false =>
      exfalso
      have pd := hcu
      obtain ⟨d, Md⟩ := W c u hcu
      {op('d','Md','hcu')}
      have pe : D d c = true := {nz('d','c','a3')}
      obtain ⟨e, Me⟩ := W d c pe
      {op('e','Me','pe')}
      exact {C['a4']}
  have fvc : D v c = true := {nz('v','c','a5')}
  have b1 : t01c = true := {tz('t01c','true','a6')}
  have b2 : t10c = true := {tz('t10c','true','a7')}
  have b3 : t11c = false := {tz('t11c','false','a8')}
  have b4 : s01c = true := {tz('s01c','true','a9')}
  have b5 : s10c = true := {tz('s10c','true','a10')}
  have b6 : s11c = false := {tz('s11c','false','a11')}
  exact ⟨{", ".join(TB('c').split())}, Lc, Rc, nc, mc, qc, b1, b2, b3, b4, b5, b6, hcu, hcv, fuc, fvc⟩
/-- **The sum, for a pair that is other both ways.** -/
theorem sum_two (W : World D) {{u v c : U}} (Mc : Made D u v c) (fuv : D u v = true) (fvu : D v u = true) : ∀ w, D c w = xor (D u w) (D v w) := by
  intro w
  have Z := self W
  obtain ⟨{", ".join(TB('c').split())}, Lc, Rc, nc, mc, qc, bt01c, bt10c, bt11c, bs01c, bs10c, bs11c, _, fcv, fuc, _⟩ := sees W Mc fuv fvu
  have pc := fuv
  have k := Lc w
  cases fuw : D u w <;> cases fvw : D v w <;> rw [fuw, fvw] at k
  · cases fcw : D c w with
    | false => rfl
    | true =>
      exfalso
      have hcu : D c u = true := by have := Lc u; rw [Z u, fvu] at this; exact this.trans bt01c
      have pd := fuc; have pe := fcw
      obtain ⟨d, Md⟩ := W u c fuc
      {se('d','Md','fuc','hcu')}
      obtain ⟨e, Me⟩ := W c w fcw
      {op('e','Me','fcw')}
      exact {C['b2']}
  · exact k.trans bt01c
  · exact k.trans bt10c
  · exact k.trans bt11c
/-- **Nothing goes one way at one of the two.** -/
theorem at_the_pair (W : World D) {{u v : U}} (fuv : D u v = true) (fvu : D v u = true) (w : U) : D w u = D u w := by
  have Z := self W
  obtain ⟨c, Mc⟩ := W u v fuv
  have Sc := sum_two W Mc fuv fvu
  have pc := fuv
  cases fwu : D w u <;> cases fuw : D u w
  · rfl
  · exfalso
    {se('c','Mc','fuv','fvu').replace("⟩ :=",", _, fuc, _⟩ :=",1)}
    have pd := fuc; have pe := fuw
    obtain ⟨d, Md⟩ := W u c fuc
    {op('d','Md','fuc')}
    obtain ⟨e, Me⟩ := W u w fuw
    {op('e','Me','fuw')}
    exact {C['b4']}
  · exfalso
    {se('c','Mc','fuv','fvu')}
    have pe := fwu
    obtain ⟨e, Me⟩ := W w u fwu
    {op('e','Me','fwu')}
    have pf : D w e = true := {nz('w','e','b3a')}
    obtain ⟨f, Mf⟩ := W w e pf
    {op('f','Mf','pf')}
    exact {C['b3']}
  · rfl
/-- **Nothing goes one way anywhere.** -/
theorem both_ways (W : World D) {{u v : U}} (fuv : D u v = true) (fvu : D v u = true) (a b : U) : D a b = D b a := by
  have Z := self W
  have key : ∀ y x, D y x = true → D x y = false → False := by
    intro y x fyx fxy
    -- if one of the two were other to u or v, it would be so both ways, and then nothing goes one way at it
    have far : ∀ p q, D p q = true → D q p = true → D p x = false ∧ D x p = false ∧ D p y = false ∧ D y p = false := by
      intro p q pq qp
      have px := at_the_pair W pq qp x; have py := at_the_pair W pq qp y
      have hx : D p x = false := by
        cases k : D p x with
        | false => rfl
        | true => have := at_the_pair W (px.trans k) k y; rw [fyx, fxy] at this; cases this
      have hy : D p y = false := by
        cases k : D p y with
        | false => rfl
        | true => have := at_the_pair W (py.trans k) k x; rw [fyx, fxy] at this; cases this
      exact ⟨hx, px.trans hx, hy, py.trans hy⟩
    obtain ⟨fux, fxu, fuy, fyu⟩ := far u v fuv fvu
    obtain ⟨fvx, fxv, fvy, fyv⟩ := far v u fvu fuv
    obtain ⟨c, Mc⟩ := W u v fuv
    have Sc := sum_two W Mc fuv fvu
    {se('c','Mc','fuv','fvu').replace("⟩ :=",", _, fuc, _⟩ :=",1)}
    have pc := fuv; have pd := fuc; have pg := fyx
    obtain ⟨d, Md⟩ := W u c fuc
    {op('d','Md','fuc')}
    obtain ⟨g, Mg⟩ := W y x fyx
    {op('g','Mg','fyx')}
    exact {C['b5']}
  cases h : D a b <;> cases k : D b a
  · rfl
  · exact (key b a k h).elim
  · exact (key a b h k).elim
  · rfl
'''
open('OwnRule.lean','w').write(hd+B+main+open('tail.txt').read())
