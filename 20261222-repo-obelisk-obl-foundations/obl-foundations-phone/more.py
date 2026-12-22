def typeset(t):
 t=t.replace(r'\frac{A_{x,y}}{A_0}', 'A_(x,y) / A_0').replace(r'\frac{G(x)-G(y)}6','(G(x)-G(y)) / 6')
 t=re.sub(r'\\frac\{([^{}]*)\}\{([^{}]*)\}',r'(\1) / (\2)',t)
 t=re.sub(r'\\binom\{([^{}]*)\}\{([^{}]*)\}',r'C(\1, \2)',t)
 t=t.replace(r'\begin{pmatrix}','[[').replace(r'\end{pmatrix}',']]').replace(r'\begin{cases}','[').replace(r'\end{cases}',']').replace(r'flat},\\','flat}, ').replace('\\\\','], [').replace('&=', '=').replace('&',', ')
 t=t.replace(r'\{','〈').replace(r'\}','〉')
 for u in [r'\(',r'\)',r'\[',r'\]']:t=t.replace(u,' ')
 t=t.replace(r'\,',' ').replace(r'\!','').replace(r'\ ',' ')
 names={'oplus':' XOR ','Delta':'Δ','eta':'η','iff':' iff ','forall':'for every ','ne':' ≠ ','in':' ∈ ','perp':' perpendicular ','land':' AND ','rightarrow':' → ','vdash':' determines ','deg':'degree','partial':'∂','prod':'product ','psi':'ψ','Rightarrow':' implies ','subseteq':' ⊆ ','Vdash':' forces ','varnothing':'empty set','neg':' NOT ','vee':' OR ','neq':' ≠ ','exists':'there exists ','kappa':'κ','bmod':' mod ','circ':' composed with ','to':' → ','sim':' ~ ','ldots':'...','cdot':' · ','dagger':'†','sum':'sum ','infty':'∞','min':'min','delta':'δ','overline':'mean ','sqrt':'√','quad':' ','qquad':' '}
 t=re.sub(r'\\([a-zA-Z]+)',lambda m:names.get(m[1],''),t)
 t=re.sub(r'(?<![_^])\{([^{}]*)\}',r'\1',t)
 t=t.replace('〈','{').replace('〉','}').replace('| |','\n')
 t=re.sub(r'\|[-:| ]{4,}\|',' ',t)
 t=re.sub(' +',' ',t)
 return normal(t)
def pathways():
 global Y
 page('Decision evidence','roots','graph','Graph')
 title('Decision evidence')
 regs=list(csv.DictReader((R/'grounds.tsv').open(),delimiter='\t'))
 for i,d in enumerate(regs):
  x=i%2;y=i//2
  btn(M+x*171,113+y*49,165,44,d['decision']+'   '+d['topic'],'g'+str(i+1),2,13)
 ds=[s.strip().strip('|').split('|')for s in (D/'Decisions.md').read_text().splitlines()if re.match(r'^\| [0-9]{2} \|',s)]
 assert len(ds)==len(regs)==20
 notes={'reading.agent':'Private expression identity','reading.pair':'Two-party interaction','reading.plan':'Computation inside the expression','reading.withdrawal':'Withdrawal of later proposals','episode':'Recorded occurrence','pair-test':'Choice under a changing menu','decision-test':'Finite choice tests','basis.Gemini':'Gemini identity record','withdrawn':'F23 and F24 withdrawn','restore':'Restoration after interruptions','right6':'Authorized transfer','basis.Guard':'Guarded crossing theorem','basis.SourceAudit':'Compiler source audit','basis.Swift':'Frozen Swift reference','basis.Uniform':'Growing memory simulation','basis.Phase':'Coherent reference calculation','basis.Inquiry':'Inquiry experiment','continue':'Continuing a session','registry':'Historical interpretation registry','edition.engine':'Rust evaluator','edition.reader':'Independent finite translation','edition.release':'Audience and release rule','t63P':'Task 63 policy','t63K':'Task 63 check','fix69':'Controlled product proof','fix70':'NAND calculation'}
 for i,(d,row)in enumerate(zip(regs,ds)):
  links1=list(db.execute('select target,kind from operand join object on target=id where application=? order by pos',('decision'+d['decision'],)))
  assert set(x for x,k in links1)==set(d['dependency_ids'].split())
  page('Decision '+d['decision'],'g'+str(i+1),'roots','20 decisions')
  title(d['topic'],25);text(normal(row[1]),14.5);text(normal(row[2]),13.8,mut)
  sub('Recorded grounds')
  for label,kind in links1:
   if re.fullmatch(r'[DF]\d+',label):desc=(Path('/Users/will/ArkenOS/qntm-oblsk/obelisk/spec')/label/'text.md').read_text().splitlines()[0].split('.',1)[-1].strip()
   else:desc=notes.get(label,kind.capitalize())
   if Y>578:again()
   tx(M,Y+15,label,11.3,'Bold',sea,maxw=105);tx(M+113,Y+15,desc,12.7,'Body',ink,maxw=L-113);bar(M,Y+23,L);Y+=28
def details():
 for i in range(96):
  paths=PATH[i]['paths']
  if not paths:continue
  page('Inquiry '+str(i)+'    /    Trace','a'+str(i),'t'+str(i),'Inquiry '+str(i))
  title('Follow the requests',25)
  fixed(M,103,L,'Each pair of rows lists the requested contacts and the replies in order. A dot separates stages. After each stage, undo successful contacts in reverse order by repeating each twice.',13.3,mut,100)
  for j,r in enumerate(paths):
   y=192+51*j
   rect(M,y,L,47,light if j%2==0 else mint,5)
   tx(M+9,y+20,r['world'],14,'Bold');tx(M+9,y+36,'bit '+str(r['answer']),11.5,'Body',sea)
   for l,name in enumerate(['Ask','Reply']):
    tx(M+68,y+18+l*19,name,12,'Bold',mut)
    code='  ·  '.join(' '.join(str(a[l])for a in z['forward'])for z in r['path'])
    tx(M+115,y+18+l*19,code,13.5,'Body',ink,maxw=L-123)

