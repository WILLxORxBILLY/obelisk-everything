"""Independent integer redraw and charge audit. Money and time have no implicit units here."""
import csv,json,sys
from fractions import Fraction as F
from collections import Counter,defaultdict
from math import sqrt
from pathlib import Path
sys.path.insert(0,'../floor48')
from charge import B,q,M,I,turn,signs
assert __debug__
rows=list(csv.DictReader(open('../marked/packet.csv')))
names=defaultdict(Counter);phases=Counter()
for z in rows:
 names[int(z['name'])][int(z['four_slide'])]+=int(z['weight'])
 if z['phase']:phases[int(z['phase'])]+=1
assert len(rows)==4382 and len(names)==294 and sorted(phases)==list(range(512)) and set(phases.values())=={8}
assert all(sum(n.values())==512 for n in names.values())
means=[F(names[i][1]-names[i][-1],512)for i in range(294)]
d=sum(means)/294;U=sum(1-x*x for x in means)/294;r2=d*d+U
assert (d,U,r2)==(F(6,7),F(4,147),F(16,21)) and 4*F(16,3)*U==r2*r2
print('Historical',len(rows),len(names),len(phases),d,U,r2,Counter(means))
Z=[[((q(d)*2-1)*(1-2*B(d,x)))for x in M]for d in range(1,256)]
assert set(map(sum,Z))=={8}and set(map(sum,zip(*Z)))=={17}
A=[[j for j,y in enumerate(M)if B(y,x)]for x in M]
p=[int(i in I)for i in M]
idx={i:j for j,i in enumerate(M)}
out=[]
for n in range(12):
 N=sum(p)
 assert N==8**(2**n)
 e=[120*x-N for x in p];v=[sum(e[j]for j in a)+4*x for a,x in zip(A,e)]
 e2=F(sum(x*x for x in e),(120*N)**2);v2=F(sum(x*x for x in v),(1440*N)**2)
 scores=[sum(c*x for c,x in zip(row,p))for row in Z]
 print(n,'bits',N.bit_length(),'norm, leading ≈',round(sqrt(e2),8),round(sqrt(v2),8),'worst ≈',round(min(scores)/N,8))
 out.append([str(N),list(map(str,p)),list(map(str,scores))])
 if n==3:assert (min(p),max(p),N)==(16128,579335,16777216)
 if n==11:break
 nxt=[0]*120
 for a,i in enumerate(M):
  for x,j in enumerate(M):nxt[idx[turn(i,j)]]+=p[a]*p[x]
 p=nxt
assert e2<F(1,500)**2 and v2>F(9,5000)**2
assert F(3,5)+16*F(1,500)<F(13,20) and 16*F(1,500)**2/(F(3,5)-F(13,20)**2)<F(9,5000)
assert next(i for i,(_,p,s)in enumerate(out)if min(map(int,s))>0)==6
assert all(min(map(int,s))>0 for _,p,s in out[6:])
lap=json.load(open('live.json'))['lap'];w=[r[4]*400 for r in lap]
assert sum(w)==153600 and w.count(2400)==8
windows=[]
for n in range(120):
 cost,start=max((sum((w+w)[i:i+n+1]),i)for i in range(120))
 windows.append([cost,start])
print('Max budget excess at criticality',max((c-1280*n,n,i)for n,(c,i)in enumerate(windows)))
full=json.load(open('../floor48/panel.json'))['rounds']
for N,p,s in full:
 assert int(N)==sum(map(int,p))
 assert [sum(c*int(x)for c,x in zip(row,p))for row in Z]==list(map(int,s))
Path('experiment.json').write_text(json.dumps(dict(M=M,redraw=out,complete=full,windows=windows,means=list(map(str,means))),separators=(',',':'))+'\n')
