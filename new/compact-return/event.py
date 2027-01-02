from adaptive import *
def basis(seq):
 rows=[];sub={0}
 for x in seq:
  if x not in sub:rows.append(x);sub|={x^i for i in sub}
 return rows
def frame(a):
 pairs=[(t,a)]
 for j in range(3):
  L=[x for x in X[1:] if not q(x) and all(not B(x,h) for uv in pairs for h in uv)]
  pairs.append(next((x,y) for x in L for y in L if B(x,y)))
 assert len(span(sum((list(p)for p in pairs),[])))==256
 return pairs
def make_event(a):
 (u,b),(e,f),(g,h),(z,w)=frame(a)
 # A hidden subspace obtained by gluing two restrictions whose charged sets miss.
 K=[enc(p)for p in [(u,b),(e,e),(g,g),(z,z),(f,f^e),(h,h^e^g)]]
 assert len(span(K))==64
 # A basis of its annihilator, pulled back to real comparison rows.
 P=basis([m for m in range(1,65536) if not any(ask(m,divmod(k,256)) for k in K)])
 assert len(P)==10
 return K,P
def view(P,v):return sum(ask(m,v)<<i for i,m in enumerate(P))
def run():
 a=json.load(open(out/'paths.json'))['a']
 K,P=make_event(a)
 sx=256*t+a
 ext=basis(P+[m for m in range(1,65536) if not ask(m,(t,a))])
 assert len(ext)==15 and sx in span(K)
 moves=[(0,0)]+[(x,0) for x in U+[t]]+[(0,x) for x in U+[t]]
 labels=[view(P,v)for v in moves]
 assert len(set(labels))==len(moves)==243
 # Compute all forbidden same-rail differences, including exceptional actions.
 assert {x^y for x in U for y in U}==set(X)
 cols={f'p{i}':[ask(m,v)for v in moves] for i,m in enumerate(P)}
 names=list(cols)
 cols['event']=list(range(len(moves)))
 native('Event',cols,[(True,'covers('+vec(names)+',event)')]+[(False,'covers('+vec([p for p in names if p!=n])+',event)')for n in names])
 c=core('event',[0]*len(moves),cols['event'],probes=[cols[p]for p in names])
 assert c['repair']['minimum']==10
 # Derive the event on each actual firing, not merely a precomputed word.
 actual=[(x,y) for x in U+[t] for y in [next(y for y in U if B(x,y))]]
 L=head+['case before = '+vec(expr(y) for x,y in actual),
  'case after = '+vec('turn('+expr(x)+','+expr(y)+')'for x,y in actual),
  'read zero = '+vec([0]*len(actual))]
 for i,m in enumerate(P):
  for j,u in enumerate(divmod(m,256)):
   if not u:continue
   name='code'+str(i)+'b'+str(j)
   L+=['read '+name+' = other(compare('+expr(u)+',before),compare('+expr(u)+',after))',
      'read req'+name+' = '+vec(B(u,x)for x,y in actual),
      'read bad'+name+' = other('+name+',req'+name+')','prove force(zero,0,bad'+name+',0)']
 call('Contact',L)
 # Compare the actual event-only price with the resume kernel.
 twin=[(t,0),(0,t)]
 R=basis([m for m in range(1,65536) if not ask(m,(t,t))])
 assert len(R)==15 and len({view(R,v) for v in moves})==242
 native('Side',dict(visible=[view(R,v) for v in twin],role=[0,1],extra=[B(a,v[0]) for v in twin]),
        [(False,'covers(visible,role)'),(True,'covers([visible,extra],role)')])
 save('event.json',dict(frame=frame(a),K=K,panel=P,source=ext,resume=R,entries=list(zip(moves,labels))))
 print('event panel',P,'extension',ext[10:])
if __name__=='__main__':run()
