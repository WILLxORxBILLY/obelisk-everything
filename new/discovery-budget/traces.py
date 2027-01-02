"""Produce a complete signed exemplar per warm support occurrence taking six turns."""
from check import *
data,trees,labels=parse('plan6')
charts=[start];seen={start}
for f in charts:
    for g in moves(f):
        if g not in seen:charts.append(g);seen.add(g)
candidate={charts[i] for i in map(int,(D/'possible.ids').read_text().splitlines())}
records=[]
def walk(r,node,s,h,t,steps):
    if node is None:
        if t==6:
            assert len(steps)<=24 and s.bit_count()==1
            g=L[s.bit_length()-1]
            states=G[g];a=states[0]
            frame=[(x,0) for x in data[r][2]];trace=[];known=set()
            turns=0
            for code in steps:
                if code<0:
                    turns+=1
                    if turns==6:
                        visible=known|({x for x,z in frame}&g)
                        twin=next((b for b in states if b!=a and all(A[x][a]==A[x][b] for x in visible)),None)
                        tag='Sign dispute' if twin is not None else ('Chosen exit' if tuple(sorted(x for x,z in frame)) in candidate else 'Required transfer')
                    frame=step(frame,-1-code)
                    trace.append(['Turn',-1-code,E[-1-code],0,0])
                else:
                    i=next(j for j,(x,z) in enumerate(frame) if x==code)
                    x,z=frame[i];y=A[x][a]
                    assert (y!=1)==(x in g)
                    if y!=1:known.add(x)
                    trace.append(['Read',i,x,z,2-y if z else y])
            assert len(span(known))==16
            if twin is not None:
                assert any(A[x][a]!=A[x][twin] for x in known)
            dest=labels[tuple(sorted(x for x,z in frame))]
            records.append([r,a,twin,tag,dest,trace])
        return
    x=node[0]
    if x<0:walk(r,node[1],s,h,t+1,steps+[x])
    else:
        p=s&hits[x]
        if s^p:walk(r,node[1],s^p,h,t,steps+[x])
        walk(r,node[2],p,grow(h,x),t,steps+[x])
for f,p in trees.items():
    if f:walk(f,p,allS,empty,0,[])
assert Counter(x[3] for x in records)=={'Sign dispute':251,'Required transfer':134,'Chosen exit':4}
records.sort(key=lambda x:(x[3]!='Sign dispute',-len(x[-1]),x[0],x[1]))
print('trace count',len(records),'first',records[0][:5])
(D/'traces.html').write_text(Path('traces.in').read_text().replace('@DATA@',json.dumps(records,separators=(',',':'))))
