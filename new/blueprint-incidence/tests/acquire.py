"""Finite Core, native program and raw spelling controls. Run after discover.py."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'compiler'))
from route import *
from emit import emit,oracle,ideals
from math import prod
def simulate(columns):
    # Small direct check with literal late rows, independent of rank or block prices.
    assert 1<=len(columns)<=5
    m=len(columns)
    Xs=list(product(range(4),repeat=m))
    table,weight=local['table'],local['weights']
    seen={}
    for x in Xs:
        key=bytes(X(columns[i]*table[a][b] for i,(a,b) in enumerate(zip(x,y))) for y in Xs)
        z=seen.setdefault(key,[0]*len(Xs))
        for j,y in enumerate(Xs):
            z[j]+=prod(weight[a][b] for a,b in zip(x,y))
    assert sum(map(sum,seen.values()))==44**m
    return len(seen),max(map(max,seen.values()))
def validate():
    old=json.loads((root/'pins/derived.json').read_text())
    assert old['histories']==[w['word'] for w in words]
    for k,f in zip(['rows','types','multiplicity'],['table','types','weights']):assert old[k]==local[f]
    assert [[local['taps'][i][0],{'AB':68,'AC':103}[local['taps'][i][1]]] for i in local['chosen']]==old['chosen']
    assert [local['chosen']]==[list(t) for t in combinations(range(7),4) if 1 not in collisions(sum(1<<j for j in t))]
    t=relations()
    reps=[t.index(i) for i in sorted(set(t))]
    print('Reference match, unique four-tap repair, raw populations',len(words))
    print('Local relation, representative, number of masks',[(t[r],r,t.count(t[r])) for r in reps])
    print('Maximal equality masks',list(map(len,ideals())))
    for j,masks in enumerate(([0,0],[106,0],[0,106],[106,106],[1128,1128],[2107,2169])):
        transcripts=[];dual=[]
        for i,k in product(range(44),repeat=2):
            p,q=words[i]['q'],words[k]['q']
            transcripts.append((readouts[i]&masks[0],(readouts[k]^(one*p))&masks[1],p^q))
            dual.append((p,q,p^q))
        for b in range(3):
            # Core has a bounded array interface. Erase exact duplicates of (record,target).
            raw=list(dict.fromkeys((r,x[b]) for r,x in zip(transcripts,dual)))
            ids=classes(r for r,x in raw)
            hit=False
            for r in range(0,max(ids)+1,128):
                piece=[v for v,i in zip(raw,ids) if r<=i<r+128]
                c=core(f'pair{j}dir{b}chunk{r}',records=classes(t for t,x in piece),targets=[x for t,x in piece])['current']
                if 'collision' in c:
                    hit=True
                    l,h=c['collision'];assert piece[l][0]==piece[h][0] and piece[l][1]!=piece[h][1]
            assert hit==bool(separate(masks,[(b!=1),(b!=0)]))
        print('Core 44²',masks,'visible records',len(set(transcripts)),'blocks',partition([t[x] for x in masks]))
    schedules=[list(x) for x in product(reps,repeat=2)]
    extended=[[0,0,0,0],[106]*4,[0,106,0,0],[0,128,0,106],[0,106,128,0]]
    extended+=[[a,b,c,d] for a,b,c,d in zip(reps,reps[::-1],reps[4:]+reps[:4],reps)]
    general=[]
    for m,d in [(2,schedules),(4,extended)]:
        net,cost,width=emit(d,True)
        raw,bare,w=emit(d)
        assert width==w
        for suff,text in [('Raw',raw),('Test',net)]:
            key=f'Path{m}'+suff
            v=lang(key,text)
            for i,col in enumerate(zip(*map(oracle,d))):assert list(col)==v['output'+str(i)]
        print('Native mask compiler',m,'sites',len(d),'lanes',width,'output wires','bare',dict(bare),'instrumented',dict(cost))
        general.append(dict(m=m,panel=d,expected=list(map(oracle,d)),gates=bare,instrumented=cost))
    save('evidence/panels.json',general)
def routing():
    graphs={'Triangle':[(0,1),(1,2),(2,0)],'Square':[(i,(i+1)%4) for i in range(4)],
            'Parallel':[(0,1),(1,0),(0,1)],'Clique':list(combinations(range(4),2))}
    routes={}
    for g,edges in graphs.items():
        for j in (range(3) if g=='Triangle' else [0]):
            name=g+str(j);s=route(edges,j)
            e=discover_outputs(name+'E',s,'E',True,g=='Triangle' and j==0)
            u=discover_outputs(name+'U',s,'U')
            cols=e['columns']
            assert cols==u['columns']
            # Only now check independently against the source graph.
            top=1<<(e['outputs']-1)
            assert cols==[top^(1<<v)^(1<<w) for v,w in edges]+[top]*j
            if len(cols)<=5:e['price']=simulate(cols)
            print(name,'impulse columns',cols,'direct prices',e.get('price'),'swaps',e['swaps'])
            routes[name]=dict(cube=e,impulse=u)
    lo,hi=[routes['Triangle'+str(i)]['cube']['price'][0] for i in [1,2]]
    plain=simulate([x&7 for x in routes['Triangle0']['cube']['columns']])
    assert (hi-2*lo)==6*plain[0]
    print('Triangle folds alone',plain,'with terminal identity',hi,'− 2 ×',lo,'= 6 ×',plain[0])
    for bad in ('','1100','10000','1001?','1010110','11101000',encode(2,[3],[0,1,0])):
        try:parse(bad)
        except ValueError:pass
        else:raise AssertionError(bad)
    a=routes['Triangle0']['cube']['program']
    m,p,c=parse(a)
    b=encode(m,[0]*len(p),c[:-1])
    sub=discover_outputs('Substitute',b,'E',True)
    assert sub['columns']==[8]*3 and sub['columns']!=routes['Triangle0']['cube']['columns']
    sub['price']=simulate(sub['columns']);routes['Substitute']=sub
    print('Same-length switch substitution',sub['columns'],sub['price'])
    save('evidence/routing.json',routes)
if __name__=='__main__':
    validate();routing()
    save('evidence/joint-core.json',corelog)
    save('evidence/joint-native.json',native)
    print(len(native),'programs',sum(len(v['flips']) for v in native.values()),'flips')
