from pathlib import Path
import itertools,json,sys
ROOT=Path(__file__).resolve().parent
E=[22,41,73,134,97,146,148,104]; U=[230,217,185,118,110,157,155,103]
PANEL=[12293,13573,14853,16389,47365,12298,28682,1328,1344,2694,37992,64616,6403,13062]
D=16; PAIRS=list(itertools.combinations(range(D),2))
def parity(x):return x.bit_count()&1
def mp(rows,x):
 z=0
 for i,r in enumerate(rows):
  if x>>i&1:z^=r
 return z
def cov_inv(rows,z):
 left=next(x for x in range(256) if mp(rows,x)==z>>8)
 right=next(x for x in range(256) if mp(rows,x)==z&255)
 return left|(right<<8)
def wedge(x,y):
 return sum((((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1)))<<k for k,(i,j) in enumerate(PAIRS))
def sigma(rows):
 return sum(parity((1<<i)&cov_inv(rows,1<<j))<<k for k,(i,j) in enumerate(PAIRS))
def pivots(rows,n=120):
 p={}
 for r in rows:
  while r:
   i=r.bit_length()-1
   if i in p:r^=p[i]
   else:p[i]=r; break
 return p
def null(rows,n=120):
 piv=pivots(rows,n); basis=[]
 for f in range(n):
  if f in piv:continue
  x=1<<f
  for i in sorted(piv):
   if parity(piv[i]&x):x^=1<<i
  assert all(not parity(x&r) for r in rows)
  basis.append(x)
 return basis
def qrows(xs):return [wedge(x,1<<j) for x in xs for j in range(D)]
def ls(names):return '['+','.join(names)+']'
def line(name,xs):return 'read '+name+' = '+str(xs)
def fixture(chart,rows,outdir):
 s=sigma(rows); bank=[0]+null([s]); assert len(bank)==120
 rs=qrows(PANEL)
 assert len(pivots([s]+rs))==120
 ranks=[len(pivots([s]+qrows(PANEL[:k])))-1 for k in range(15)]
 assert ranks==[0,15,29,42,54,65,75,84,92,99,105,110,114,117,119]
 lines=['# Host-generated exact center-form basis bank; dictionary statement evaluator only']
 ns=[]; qs=[]
 for j,r in enumerate(rs):
  n='r'+str(j); ns.append(n); lines.append(line(n,[parity(r&x) for x in bank]))
 for j in range(120):
  n='q'+str(j);qs.append(n);lines.append(line(n,[x>>j&1 for x in bank]))
 lines.append('prove covers('+ls(ns)+','+ls(qs)+')')
 lines.append('prove perp('+ls(ns)+')')
 # Actual Boolean derive, not a truth-table non-Boolean shortcut.
 for j in (0,37,71,119):
  lines.append('prove derive('+ls(ns)+',q'+str(j)+')')
 (outdir/(chart+'-basis.obl')).write_text('\n'.join(lines)+'\n')
 witnesses=[]
 for i,x in enumerate(PANEL):
  w=null([s]+qrows(PANEL[:i]+PANEL[i+1:]))[0]; assert w and parity(w&s)==0
  vals=[int(any(parity(w&r) for r in qrows([v]))) for v in PANEL]
  assert vals==[int(j==i) for j in range(14)]
  lines=['# Two exact cases: zero and a feasible nonzero residue; outputs are the indicator of any changed component on each full read.']
  names=['r'+str(j) for j in range(14)]
  for n,v in zip(names,vals):lines.append(line(n,[0,v]))
  lines.append(line('target',[0,1]))
  kept=ls(names[:i]+names[i+1:]); full=ls(names)
  lines+=['refute covers('+kept+',target)','prove covers('+full+',target)','refute force('+kept+',0,target,0)','prove force('+full+',0,target,0)','prove derive('+full+',target)']
  (outdir/(chart+'-drop-'+str(i+1)+'.obl')).write_text('\n'.join(lines)+'\n')
  witnesses.append({'drop':i+1,'form':hex(w),'outputs':vals})
 return {'chart':chart,'sigma':hex(s),'prefix_rank':ranks,'deletions':witnesses}
def main():
 out=ROOT/'fixtures'; out.mkdir(exist_ok=True)
 records=[fixture(c,r,out) for c,r in [('E',E),('U',U)]]
 (ROOT/'panel-receipt.json').write_text(json.dumps({'panel':PANEL,'charts':records},indent=2)+'\n')
 inv=ROOT/'inverted';inv.mkdir(exist_ok=True)
 for f in out.glob('*.obl'):
  lines=f.read_text().splitlines()
  (inv/f.name).write_text('\n'.join(('refute '+l[6:] if l.startswith('prove ') else 'prove '+l[7:] if l.startswith('refute ') else l) for l in lines)+'\n')
 print('exact rank profile',records[0]['prefix_rank'],'28 deletion witnesses')
if __name__=='__main__':main()
