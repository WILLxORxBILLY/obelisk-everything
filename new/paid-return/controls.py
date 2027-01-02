from service import *
from math import isclose
def main():
 # Recompute via bit signatures instead of firing-list construction.
 store={}
 for tag in ['','Wide']:
  arms=json.load(open(out/('arms'+tag+'.json')))['arms']
  counts=[0]*256
  defects=[]
  for i,a in enumerate(arms):
   u=a['actor'];z=a['z']
   assert B(u,z)
   for x in X:
    if not B(x,u):continue
    wrong=[k for k,(p,b) in enumerate(a['guards']) if B(p,x)!=b]
    if not wrong:
     counts[x]+=1
     assert x in a['states'] and x not in (0,t,z,z^u)
     assert len(paths[x])==1+len(paths[x^u])
     assert q(x^u)==q(x)^(u==t)
    if len(wrong)==1:defects.append((i,wrong[0],x))
  assert counts==[int(x not in (0,t)) for x in X]
  witnesses={(i,j):x for i,j,x in defects}
  assert len(witnesses)==sum(len(a['guards']) for a in arms)
  store['lost'+tag]=[[i,j,x] for (i,j),x in sorted(witnesses.items())]
 # Every nonzero blind direction breaks the actor selector.
 store['blind']=[[h,next(x for x in X if policy.get(x)!=policy.get(x^h))] for h in X[1:]]
 # Both parities for one subject can be acquired but deletion of the tap breaks decoding.
 assert B(P,T[0])!=B(P,T[1])
 assert word([0,2,0],(1,0,1))==(target((1,0,1)),[0,0,0])
 # All 36 ordered role pairs and all reference and contact error corners.
 n=0
 for i,j,c,d,e,f in it.product(range(6),range(6),*[(lo,hi)]*4):
  ref=[K.scale(v**(j%2),u) for v,u in zip([c,d],held[j])]
  raw=[K.scale(v,K.K(K.S[i],u)) for v,u in zip([e,f],ref)]
  for radius in (F(1,8),F(1,2),F(1)):
   cand=[K.scale(radius,z) for z in raw]
   good=[z for z in cand if 0<sum(z) and sum(z)**2<=K.r(z)<=K.r(K.S[i])]
   assert bool(good)==(K.phase(i,j)>=0)
   if good:assert 64*K.r(good[0])>K.r(K.S[i])
   n+=1
 store['cornerTests']=n
 # Exact rational threshold comparison around every cycle, for all fault lengths 1..13.
 # Enumerate cyclic fault words up to 16, including wrap-around and no failures.
 curves=[]
 for Kmin in range(1,14):
  gap=Kmin+(Kmin%2)
  for ret in (F(1),F(999,1000),F(1,2)):
   a,b=[g[0]/g[2]/ret**(2+2*i)for i,g in enumerate(gains)]
   # max candidate per-step penalty, as a rational numerator and a root degree
   val,period=(b,gap) if Kmin%2==0 or b**(2*Kmin)>=(a*b)**gap else (a*b,2*Kmin)
   for length,even,odd in schedules:
    if schedules[length,even,odd]<Kmin:continue
    assert (a**even*b**odd)**period<=val**length
   curves.append([Kmin,str(ret),period])
 store['cycles']=curves
 store['hist']=[]
 for n in range(1,16):
  for r in range(n+1):
   even,odd=1,0
   for k in range(n):
    even,odd=(135*even+120*odd,120*even+135*odd) if k<r else (255*even,255*odd)
   assert even+odd==255**n and even-odd==15**r*255**(n-r)
   store['hist'].append([n,r,str(even),str(odd)])
 print('literal removals',len(store['lost']),len(store['lostWide']),'corner tests',store['cornerTests'])
 save('controls.json',store)
if __name__=='__main__':
 schedules=Counter()
 for length in range(2,17,2):
  for m in range(1,1<<length):
   ix=[k for k in range(length) if m>>k&1]
   period=min(j-i for i,j in zip(ix,ix[1:]+[ix[0]+length]))
   odd=sum(i%2 for i in ix);k=length,len(ix)-odd,odd
   schedules[k]=max(period,schedules[k])
 main()

def ack():
 # Record includes resident grades and controls. At cut j the target is
 # which of the three attempts must be acknowledged next, or release.
 for flag in [0,1]:
  cases=[(u,k,tuple(word([0,2,0][:k],u)[0])) for u in rows if u[1]==flag for k in range(4)]
  cols={'resident':ids([z for u,k,z in cases]),'stage':[k for u,k,z in cases],
        'firstbit':[int(k>=2) for u,k,z in cases],
        'secondbit':[k%2 for u,k,z in cases]}
  res=core('ack'+str(flag),cols['resident'],cols['stage'],probes=[cols['firstbit'],cols['secondbit']])
  assert res['repair']['minimum']==2-flag
  native('Progress'+str(flag),cols,[(False,'covers([resident],stage)'),
   (bool(flag),'covers([resident,firstbit],stage)'),(True,'covers([resident,firstbit,secondbit],stage)')])
if __name__=='__main__':ack()
