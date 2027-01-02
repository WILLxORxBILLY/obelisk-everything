"""Find the exceptional turn from a failed native covers query. No actor input."""
from cube import *
from source import charge
import subprocess,os
def main():
 D=json.loads((data/'cube.json').read_text())
 r=D['rows'];g=[r[e]for e in E];G=sym(g)
 B=lambda x,y:(r[x]&y).bit_count()%2
 V=range(256)
 Q=charge(g)
 assert all(Q[x^y]==Q[x]^Q[y]^B(x,y)for x in V for y in V)
 edges=[(a,b)for a,b in combinations(E,2)if B(a,b)]
 h=head(g)+['case bank = '+vec(f'a{i}'for i in V),'read live = '+vec(bool(i)*1 for i in V)]
 names=[f'd{i}' for i in range(len(edges))]
 h+= [f'read {k} = compare(produce(a{x},a{y}),bank)'for k,(x,y)in zip(names,edges)]
 u,v=checks('Find',h,[(False,f'covers({vec(names)},live)')])[0]['evidence']['collision']
 c=u^v;print('covers collision',u,v)
 assert [x for x in X if all(not B(x,a^b)for a,b in edges)]==[c]
 # All candidate images of a representative port come from the acquired group.
 updates=[]
 for y in X:
  L={f[E[0]]:f[y] for f in G}
  if any(L[f[E[0]]]!=f[y]for f in G):continue
  if not all(B(L[a],L[b])==B(a,b) for a in E for b in E):continue
  m=[reduce(int.__xor__,[L[a] for a in E if x&a],0)for x in V]
  assert all(m[m[x]]==x for x in V)
  assert all(m[f[x]]==f[m[x]]for f in G for x in V)
  updates.append(dict(image=y,m=m,moves=sum(m[x]!=x for x in V),
       fixesEdges=all(m[a^b]==a^b for a,b in edges),chargeFlips=sum(Q[m[x]]!=Q[x]for x in V)))
 t=[x^(c if B(c,x)else 0)for x in V]
 assert [a['m']for a in updates if a['fixesEdges']]==[list(V),t]
 assert len(updates)==8 and all([a['m'][b['m'][x]]for x in V] in [d['m']for d in updates]for a in updates for b in updates)
 assert all(Q[t[x]]==Q[x]^B(c,x)for x in V)
 ports=closure(E,B)
 assert set(ports)=={x for x in V if Q[x]}
 assert all(Q[x^(a if B(a,x)else 0)]==Q[x] for x in V for a in ports)
 print('anonymous isometries',[(a['image'],a['moves'],a['chargeFlips'])for a in updates])
 h+=['case moved = '+vec(f'turn(a{c},a{i})'for i in V),
     'case shifted = '+vec(f'other(a{c},a{i})'for i in V),
     'read blank = '+vec([0]*256),'read ch = '+vec(Q),'read after = '+vec(Q[i]for i in t),
     f'read hot = compare(a{c},bank)']
 tests=[(True,'force(blank,0,other(other(ch,after),hot),0)'),(False,'covers('+vec(names)+',ch)')]
 for j,(a,b) in enumerate(edges):
  for mode in ['moved','shifted']:
   tests.append((True,f'force(blank,0,other(d{j},compare(produce(a{a},a{b}),{mode})),0)'))
 # Verify each column of each anonymous update and reject an everywhere moving translation.
 for i,a in enumerate(updates):
  m=a['m']
  h+= [f'case f{i} = '+vec(f'a{m[x]}'for x in E)]
  for x in E:tests.append((True,f'force(zero,0,other(compare(a{m[x]},f{i}),compare(a{x},basis)),0)'))
 for x in E:
  tests+=[(True,f'force(blank,0,other(compare(a{t[x]},moved),compare(a{x},bank)),0)'),
          (False,f'force(blank,0,other(compare(a{x^c},shifted),compare(a{x},bank)),0)')]
 checks('Invisible',h,tests)
 # Query each possible actor for invisibility to the whole edge bank.
 h=head(g)+['case edges = '+vec(f'produce(a{a},a{b})'for a,b in edges),
            'read quiet = '+vec([0]*len(edges))]
 qs=[f'force(quiet,0,compare(a{x},edges),0)' for x in V]
 res=run('AskSilent',h+['prove '+q for q in qs],2)
 assert [x for x,z in enumerate(res)if z['satisfied']]==[0,c]
 checks('Silent',h,[(x in (0,c),q)for x,q in enumerate(qs)])
 O=D['Full']['orbits']
 L=D['Full']['rules'][O.index([c])]
 assert sorted(p['size'] for p in L)==[8,8,24,24]
 h=head(g);tests=[]
 for p in L:
  for x,y in p['pairs']:
   tests.extend([(True,eq(f'produce(a{x},a{y})',f'a{c}')),
                 (True,eq(f'turn(a{x},a{y})',f'a{c}')),(True,eq(f'turn(a{y},a{x})',f'a{c}')),
                 (False,eq(f'turn(a{x},a{y})',f'a{y}'))])
 checks('Parents',h,tests)
 # Four partitions of the eight port-complement explanations.
 blocks=[[list(E)],[[e for e in E if (r[1]&e or e==128)],[e for e in E if not(r[1]&e or e==128)]],
         [[e,128//e]for e in E[:4]],[[e]for e in E]]
 for P in blocks:
  assert sorted(sum(P,[]))==E
  assert all(sorted(f[e]for e in C)in P for f in G for C in P)
  assert all(B(e,c^e)for e in E)
 # Independent bit cost for identifying one of the eight port routes.
 cols=[[i>>j&1 for i in range(8)]for j in range(3)]
 req=dict(op='finite',input=dict(records=[0]*8,targets=list(range(8)),probes=cols))
 res=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()))
 assert res['repair']['minimum']==3
 save('IdentifyCore',dict(request=req,reply=res))
 h=['model Menu { case 8 }','read label = '+vec(E)]+[f'read r{i} = '+vec(v) for i,v in enumerate(cols)]
 checks('Route',h,[(True,'covers([r0,r1,r2],label)')]+[(False,f'covers([r{i},r{j}],label)')for i,j in combinations(range(3),2)])
 save('hinge',dict(c=c,charge=Q,updates=updates,blocks=blocks))
if __name__=='__main__':main()
