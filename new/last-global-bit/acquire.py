"""Run the archived acquisition before naming any candidate actor."""
from swap import *
from source import charge
def prepare():
 g,r=acquire();Q=charge(g)
 B=lambda x,y:(r[x]&y).bit_count()%2
 V=range(256)
 assert all(Q[x^y]==Q[x]^Q[y]^B(x,y)for x in V for y in V)
 edges=[(a,b)for a,b in combinations(E,2)if B(a,b)]
 h=head(g)+['case bank = '+vec(f'a{x}'for x in V),
     'read live = '+vec(int(bool(x))for x in V),'read z = '+vec([0]*256)]
 names=[f'e{i}'for i in range(len(edges))]
 h += [f'read {k} = compare(produce(a{a},a{b}),bank)'for k,(a,b)in zip(names,edges)]
 q=f'covers({vec(names)},live)'
 witness=run('Find',h+['prove '+q],2)[0]['evidence']['collision']
 c=witness[0]^witness[1]
 R=[sum(B(a^b,x)<<j for j,(a,b)in enumerate(edges))for x in V]
 assert all((R[x]==R[y])==(x^y in (0,c)) for x in V for y in V)
 assert all(B(c,x)==x.bit_count()%2 for x in V)and not Q[c]
 h.append(f'read gateFlag = compare(a{c},bank)')
 # Recover the flag that gates the hidden turn from native edge readings.
 jd=checks('Flag',h,[(False,q),(True,f'derive({vec(names)},gateFlag)')])
 matching=next(J for J in combinations(range(len(edges)),4) if reduce(int.__xor__,[edges[j][0]^edges[j][1]for j in J])==c)
 h.append('read test = '+reduce(lambda x,y:f'other({x},{y})',[names[i]for i in matching]))
 h.append('case after = '+vec(f'turn(a{c},a{x})'for x in V))
 h.append('read priorQ = '+vec(Q))
 h.append('read nextQ = '+vec(Q[x^(c if B(c,x)else 0)]for x in V))
 ts=[(True,'force(z,0,other(test,gateFlag),0)'),(True,'force(z,0,other(other(priorQ,nextQ),gateFlag),0)')]
 for name,(a,b) in zip(names,edges):
  ts.append((True,f'force(z,0,other({name},compare(produce(a{a},a{b}),after)),0)'))
 checks('SameEdge',h,ts)
 print('native covers',witness,'edge fibres',len(set(R)),'gate matching',matching)
 # Four expansions: the compatible field is a separate object from the word.
 h=head(g)+['case field = [a0,a0,p0,p0]',f'case end = [p0,turn(a{c},p0),p0,turn(a{c},p0)]',
  'read same = [0,0,0,0]','read fieldBit = compare(p1,field)','read delta = compare(p0,end)']
 h+=[f'read e{i} = compare(produce(a{a},a{b}),end)'for i,(a,b)in enumerate(edges)]
 ts=[(False,f'force(fieldBit,{i},delta,{j})')for i in range(2)for j in range(2)]
 h.append('read actual = [0,1,0,1]')
 ts += [(False,f'covers({vec(names+["fieldBit"])},delta)'),(False,'covers([delta],fieldBit)'),
  (True,'force(same,0,other(actual,delta),0)')]
 checks('TwoBits',h,ts)
 save('input',dict(rows=r,edges=edges,c=c,matching=matching,record=R,charge=Q,formula=jd[1]['evidence']['formula']))
def load():
 D=json.loads((data/'input.json').read_text());r=D['rows']
 return D,D['c'],lambda x,y:(r[x]&y).bit_count()%2
if __name__=='__main__':prepare()
