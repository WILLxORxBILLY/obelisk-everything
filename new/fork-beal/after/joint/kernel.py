"""Generate packed 512-lane kernel arithmetic. Trust Python for the transcription, not the Boolean verdicts."""
import sys,ast,re
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from emit import U,G,A,D,lin,axes,P,SLOTS,save
obl=Path('Seam.obl').read_text()
doc=['''import Std
set_option maxHeartbeats 0
set_option maxRecDepth 65536
namespace Joint19
def allRows : Nat := (1 <<< 512) - 1
def spin (w k : Nat) := (w >>> k) ||| ((w <<< (512-k)) &&& allRows)
def split (cells : List Nat) (a : Nat) : List Nat :=
  cells.flatMap fun c => [c &&& a, c &&& (allRows ^^^ a)].filter (· != 0)
def covers (p q : List Nat) : Bool :=
  (p.foldl split [allRows]).all fun c => q.all fun a => (c &&& a == 0) || (c &&& a == c)
-- 0,1 forced; 2 free; 3 infeasible.
def force (a b y : Nat) : Nat :=
  let c := if b == 1 then a else allRows ^^^ a
  if c == 0 then 3 else if c &&& y == 0 then 0 else if c &&& y == c then 1 else 2
''']
def put(w,expr):
    doc.append(f'def {w} : Nat := {expr}');return w
def add(items):return '('+' ^^^ '.join(items)+')'if items else '0'
def linear(mask,z):return add([a for i,a in enumerate(z) if mask>>i&1])
def move(w,z,a):
    hit=put(w+'h',linear(lin(G,a),z))
    return [put(w+'c'+str(i),add([k,hit])) if a>>i&1 else k for i,k in enumerate(z)]
def steps(z,actors,p):
    for j,a in enumerate(actors):z=move(p+str(j),z,a)
    return z
def pack(ints):return hex(sum(int(b)<<i for i,b in enumerate(ints)))
def theorem(name,statement):
    doc.append(f'theorem {name} : {statement} := by decide +kernel\n#print axioms {name}')
def vec(a):return '['+', '.join(a)+']'
def same(w,a,b):theorem(w,vec(a)+' = '+vec(b))
put('tape',pack(P['trace']))
zero=['0']*10
x=[put('tap'+str(i),'spin tape '+str(k))for i,k in enumerate(SLOTS)]+zero[6:]
same('registered',x[:6],[pack(a>>k&1 for a in P['X'])for k in range(6)])
domains={'xs':x,'origin':[('allRows' if k==2 else '0')for k in range(10)],
         'nextPhase':['(spin '+a+' 1)'for a in x]}
y=x
for j,a in enumerate(A):
    y=move('lifted'+str(j),y,a)
    domains['f'+str(j)+'as']=y
same('graph',y,[linear(i,x)for i in D+[3,4,8,48]])
for k,frame in [('pools',U),('nesteds',[v for v in U if v&1])]:
    # d_v = B(v,y) v. Second factor B(v,96) is v_0.
    hits=[put(k+'h'+str(v),linear(lin(G,v),y))for v in frame]
    domains[k]=[add([h for h,v in zip(hits,frame)if v>>i&1]) for i in range(10)]
copies=[move('cl'+str(a),y,a)for a in (64,128,448,704,960)]
proj=[put('pr'+str(i),add([b[i] for b in copies]))for i in range(10)]
domains['projs']=proj
domains['seconds']=steps(proj,A,'more')
domains['backs']=steps(domains['seconds'],A[::-1],'back')
domains['undos']=steps(y,A[::-1],'undo')
domains['damages']=steps(proj,A[::-1],'miss')
same('actualInverse',domains['undos'],x)
same('reusedInverse',domains['backs'],proj)
theorem('erasureIsDifferent',vec(domains['damages'])+' ≠ '+vec(x))
def term(t):
    if isinstance(t,ast.Name):return 'w_'+t.id
    if isinstance(t,ast.Constant):return str({'free':2,'infeasible':3}.get(t.value,t.value))
    if isinstance(t,ast.List):return vec(list(map(term,t.elts)))
    a,b=t.args;op=t.func.id
    if op=='compare':
        v=int(a.id[1:]) if a.id[0]=='a' else axes[int(a.id[1:])]
        return linear(lin(G,v),domains[b.id])
    return '('+term(a)+{'other':' ^^^ ','change':' &&& '}[op]+term(b)+')'
def lis(t):return term(t) if isinstance(t,ast.List) else vec([term(t)])
n=0
for l in obl.splitlines():
    if l.startswith('read '):
        k,v=l[5:].split(' = ');put('w_'+k,term(ast.parse(v,mode='eval').body))
    if l.startswith(('prove ','refute ')):
        m,v=l.split(' ',1);e=ast.parse(v,mode='eval').body
        if e.func.id=='covers':
            a,b=e.args
            s='covers '+lis(a)+' '+lis(b)+' = '+str(m=='prove').lower()
        else:
            a,b,c,d=map(term,e.args)
            s='force '+a+' '+b+' '+c+(' = 'if m=='prove'else ' ≠ ')+d
        theorem('claim'+str(n),s);n+=1
for j,r in enumerate(P['records'][:17],1):
    q=(len(r['action'])-1).bit_length()
    same('label'+str(j),[f'w_at{j}b{k}' for k in range(q)],
        [pack(r['labels'][a]>>k&1 for a in P['X']) for k in range(q)])
doc.append('end Joint19')
save('Seam.lean','\n'.join(doc)+'\n')
print(n,'translated claims,',len(P['records'][:17]),'encoded labels, 512 lanes')
