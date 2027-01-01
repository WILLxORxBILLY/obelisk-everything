from cell import *
def bits(m):
 while m:
  b=m&-m;yield b.bit_length()-1;m^=b
def design():
 H=[sum(B(i,1<<j)<<j for j in range(8)) for i in range(256)]
 P=[(a,b) for a,b in it.combinations(range(1,256),2) if not (H[a]&H[b]) and min(weight(a),weight(b))>=2]
 def mask(I):return sum(1<<x for x in I)
 contain=[mask(j for j,S in enumerate(P) if a in S) for a in range(256)]
 near=[reduce(lambda a,b:a|b,[contain[i] for i in range(1,256) if weight(i^x)<3]) for x in range(256)]
 hit=[mask(i for i,(a,b) in enumerate(P) if B(x,a) and B(x,b))for x in range(256)]
 dis=[~(near[x]|near[y]) for x,y in P]
 adj=[hit[x]&hit[y]&dis[i] for i,(x,y) in enumerate(P)]
 for i,m in enumerate(adj):
  for j in bits(dis[i]&((1<<i)-1)):
   n=m&adj[j]
   for l in bits(n):
    if n&dis[l]:
     return [P[s] for s in (i,j,next(bits(n&dis[l])),l)]
S=[(9,41),(6,22),(195,207),(51,63)]
decode={z:j for j,c in enumerate(S) for z in noisy(c)}
def nextGrade(z,b,last=False):
 j=((decode[z]^2)&2)|b
 C=S[j]
 y=next(y for y in (C[::-1] if last else C) if B(z,y))
 return z^(B(z,z^y)*(z^y))
def rule(l,m,r):return (110>>(4*l+2*m+r))&1
def run():
 assert design()==S and len(decode)==64
 Z=sorted(decode)
 taps=[[B(z,1<<i) for z in Z] for i in range(8)]
 R=core('phase',[0]*64,[decode[z] for z in Z],probes=taps)['repair']
 lines=head+['case raw = '+vec(expr(z) for z in Z)]
 for i in range(8):lines+=['read q%d = compare(p%d,raw)'%(i,i)]
 for k,name in enumerate(['value','phase']):
  lines+=['read '+name+' = '+vec((decode[z]>>k)&1 for z in Z),
   'prove derive('+vec('q'+str(i) for i in R['probes'])+','+name+')']
 call('Phase',lines)
 jobs=[]
 for z in Z:
  for b in range(2):
   j=((decode[z]^2)&2)|b
   A=[y for y in S[j] if B(z,y)]
   for y in A:
    assert (z^((z^y)*B(z^y,z)))==y and z!=y
    assert all(decode[u]==j for u in noisy([y]))
   assert A and A[0]==nextGrade(z,b)
   jobs.append([z,b,j,A])
 for block in range(2):
  sub=jobs[block*64:(block+1)*64]
  L=head+['case before = '+vec(expr(z) for z,b,j,o in sub)]
  for a in range(2):
   L+=['case out%d = '%a+vec('turn(other('+expr(z)+','+expr(S[j][a])+'),'+expr(z)+')' for z,b,j,o in sub)]
  # A bit conditional selects the left candidate iff the comparison is positive.
  L+=['read one = '+vec([1]*64),'read zero = other(one,one)']
  for slot in range(4):
   L+=['read choose%d = compare(%s,before)'%(slot,expr(S[slot][0]))]
  L+=['read targetbit = '+vec(b for z,b,j,o in sub),'read phasebit = '+vec(j>>1 for z,b,j,o in sub),
      'read left = branch(phasebit,branch(targetbit,choose3,choose2),branch(targetbit,choose1,choose0))']
  for i in range(8):
   L+=['read actual%d = branch(left,compare(p%d,out0),compare(p%d,out1))'%(i,i,i),
       'read wanted%d = '%i+vec(B(1<<i,o[0]) for z,b,j,o in sub),
       'read residual%d = other(actual%d,wanted%d)'%(i,i,i),
       'prove force(zero,0,residual%d,0)'%i]
  call('Write'+str(block),L)
 # Local guard and payload on all 4^4 inputs. Bit 1 of a symbol is phase.
 rows=list(it.product(range(4),repeat=4))
 L=['model Local { case '+vec('r'+str(i) for i in range(256))+' }']
 for i,name in enumerate('xlmr'):
  L+=['read p'+name+' = '+vec(v[i]>>1 for v in rows),'read d'+name+' = '+vec(v[i]&1 for v in rows)]
 L+=['read one = '+vec([1]*256),'read z = other(one,one)',
     'read l = other(px,pl)','read m = other(px,pm)','read r = other(px,pr)',
     'read allowB = change(l,change(m,r))',
     'read allowA = change(other(one,l),change(other(one,m),other(one,r)))',
     'read answer = other(other(dm,dr),other(change(dm,dr),change(dl,change(dm,dr))))']
 for name,f in [('allowA',lambda x,l,m,r:x>>1==l>>1==m>>1==r>>1),
                ('allowB',lambda x,l,m,r:x>>1!=l>>1==m>>1==r>>1),
                ('answer',lambda x,l,m,r:rule(l&1,m&1,r&1))]:
  L+=['read expected'+name+' = '+vec(int(f(*v)) for v in rows),
      'read gap'+name+' = other(expected'+name+','+name+')','prove force(z,0,gap'+name+',0)']
 L+=['refute covers([px,pl,pm],allowB)','refute covers([dl,dm],answer)']
 call('Local',L)
 save('phase.json',dict(S=S,decoder=decode,requests=jobs,taps=R['probes']))
 print('phase code',S,'cases',len(Z),'taps',R['minimum'],R['probes'],'updates',len(jobs),'logic',len(rows))
if __name__=='__main__':run()
